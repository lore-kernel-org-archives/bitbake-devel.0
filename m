Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.62077.1797196282621903399
 for <bitbake-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 13:11:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=MkKYZjVs;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.226, mailfrom: fm-1329275-20261213211119fe9cc897d80002072f-e_1nzk@rts-flowmailer.siemens.com)
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 20261213211119fe9cc897d80002072f
        for <bitbake-devel@lists.openembedded.org>;
        Sun, 13 Dec 2026 22:11:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=B5PYRYMH6z9ajNL7UvvbfInkZghSmsK84VKG3TARQVg=;
 b=MkKYZjVszDn5VM9n0JfS2ZYpIw+pwWg5StCjhw0NAV2XtHnw0xIMDRjriQxbHt2lkqFnio
 6/UqJXkphIn8b3aBwoM0xENiqe3zqimAdMQfr47kO4QV3m/3cGkZeD1ysYog5tpvKtwsVR3J
 MV7H6eB4/uEMYbEVyvvnRFQ38WxJlJeI7TBDqFl4ufVI5osirlvuuX6o7IRD8AT1B5g1AL2l
 awdAxmxezdw1lY6Y6m6YTcQp3YQ0P6EVcyNMcyzFjlkSbXszKcAf5bi1wZrVZQBlqovh4HgC
 fL3+RCDsAUa3tQJ+9HXglbaPYycNz4v5Kzhsg30Izy/1xEM851SdzgiA==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: bitbake-devel@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH 1/1] cache: drop the stale entry of a recipe variant which became uncacheable
Date: Sun, 13 Dec 2026 22:10:45 +0100
Message-ID: <20261213211104.1103369-2-adrian.freihofer@siemens.com>
In-Reply-To: <20261213211104.1103369-1-adrian.freihofer@siemens.com>
References: <20261213211104.1103369-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sun, 13 Dec 2026 21:11:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20568
Content-Type: text/plain; charset="utf-8"

Re-parsed entries setting BB_DONT_CACHE were not added to the cache, but
their previous entries were kept, written back and loaded on the next run,
while the worker re-parses the recipe with the new data. remove() only
dropped the base entry, and is not called at all when the base recipe is
uncacheable itself. With externalsrc only setting BB_DONT_CACHE in the
variant using EXTERNALSRC, "devtool modify mtools-native" then failed with
"basehash value changed" errors for every task. Drop the old entry where
the uncacheable one is added instead.

Tested with the new bb.tests.cooker.CacheTest, which fails without the
fix, and the devtool reproducer above.

AI-Generated: Uses GitHub Copilot
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 lib/bb/cache.py        |  5 +++
 lib/bb/tests/cooker.py | 94 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 99 insertions(+)

diff --git a/lib/bb/cache.py b/lib/bb/cache.py
index 67c3f14cc..0a6f0e09a 100644
--- a/lib/bb/cache.py
+++ b/lib/bb/cache.py
@@ -730,6 +730,11 @@ class Cache(object):
             if parsed:
                 self.cacheclean = False
             self.depends_cache[filename] = info_array
+        elif parsed and filename in self.depends_cache:
+            # Became uncacheable (e.g. BB_DONT_CACHE), drop the stale entry
+            self.logger.debug("Removing %s from cache", filename)
+            self.cacheclean = False
+            del self.depends_cache[filename]
 
 class MulticonfigCache(Mapping):
     def __init__(self, databuilder, data_hash, caches_array):
diff --git a/lib/bb/tests/cooker.py b/lib/bb/tests/cooker.py
index 290dfc483..5355e6af9 100644
--- a/lib/bb/tests/cooker.py
+++ b/lib/bb/tests/cooker.py
@@ -352,6 +352,100 @@ addtask marker
                                  "bitbake -b did not apply the recipe's bbappend")
 
 
+class CacheTest(_BitbakeSubprocessTestCase):
+    """Tests for the recipe cache across bitbake invocations."""
+
+    def _write(self, path, content):
+        os.makedirs(os.path.dirname(path), exist_ok=True)
+        with open(path, "w") as f:
+            f.write(content)
+
+    def test_variants_changing_cacheability(self):
+        """A variant which sets BB_DONT_CACHE after a change must not be loaded from the cache.
+
+        The old cache entry of the variant has to be dropped when it is re-parsed,
+        otherwise its stale data is used on the next run. While any variant is
+        uncacheable, the whole recipe file is re-parsed on every run, and it is
+        cached again once all variants become cacheable again. This happens e.g.
+        if externalsrc is enabled and disabled for the target and native recipe.
+        """
+        with self._build_dir(prefix="cachetest") as builddir:
+            self._write(os.path.join(builddir, "conf", "bitbake.conf"), """\
+BBFILES = "${TOPDIR}/recipes/*.bb ${TOPDIR}/recipes/*.bbappend"
+CACHE = "${TOPDIR}/cache"
+PN = "${@bb.parse.vars_from_file(d.getVar('FILE', False), d)[0]}"
+OVERRIDES = "pn-${PN}"
+""")
+            # At least one task is required for bitbake to parse
+            self._write(os.path.join(builddir, "classes", "base.bbclass"), """\
+do_build() {
+    :
+}
+addtask build
+
+# Like externalsrc.bbclass in OE-Core
+python () {
+    externalsrc = d.getVar("EXTERNALSRC")
+    if externalsrc:
+        d.setVar("BB_DONT_CACHE", "1")
+}
+""")
+            self._write(os.path.join(builddir, "classes", "native.bbclass"), "")
+            self._write(os.path.join(builddir, "recipes", "cachetest.bb"), """\
+PV = "1.0"
+BBCLASSEXTEND = "native"
+""")
+            bbappend = os.path.join(builddir, "recipes", "cachetest.bbappend")
+            env = dict(os.environ, BBPATH=builddir)
+
+            def show_versions(reparsed, version):
+                output = self._run_subprocess(["bitbake", "-s"], env, builddir)
+                if reparsed:
+                    self.assertIn("(0 cached, 1 parsed)", output)
+                else:
+                    self.assertNotIn("Parsing recipes", output)
+                for pn in ("cachetest", "cachetest-native"):
+                    self.assertRegex(output, r"(?m)^%s\s+:%s-" % (pn, re.escape(version)))
+
+            show_versions(reparsed=True, version="1.0")
+            show_versions(reparsed=False, version="1.0")
+
+            self._write(bbappend, """\
+PV = "2.0"
+EXTERNALSRC:pn-cachetest-native = "${TOPDIR}/src"
+""")
+            show_versions(reparsed=True, version="2.0")
+            # The uncacheable native variant forces a re-parse of the recipe file
+            show_versions(reparsed=True, version="2.0")
+
+            os.remove(bbappend)
+            show_versions(reparsed=True, version="1.0")
+            show_versions(reparsed=False, version="1.0")
+
+            # The native variant becomes uncacheable while the target recipe is
+            # uncacheable too, then the target recipe becomes cacheable again
+            self._write(bbappend, """\
+PV = "3.0"
+EXTERNALSRC:pn-cachetest = "${TOPDIR}/src"
+""")
+            show_versions(reparsed=True, version="3.0")
+            self._write(bbappend, """\
+PV = "4.0"
+EXTERNALSRC = "${TOPDIR}/src"
+""")
+            show_versions(reparsed=True, version="4.0")
+            self._write(bbappend, """\
+PV = "5.0"
+EXTERNALSRC:pn-cachetest-native = "${TOPDIR}/src"
+""")
+            show_versions(reparsed=True, version="5.0")
+            show_versions(reparsed=True, version="5.0")
+
+            os.remove(bbappend)
+            show_versions(reparsed=True, version="1.0")
+            show_versions(reparsed=False, version="1.0")
+
+
 class EventLogTest(_BitbakeSubprocessTestCase):
     """Tests for the event log ("bitbake -w" and BB_DEFAULT_EVENTLOG)."""
 
-- 
2.56.1

