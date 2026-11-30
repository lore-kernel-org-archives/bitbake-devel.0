Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34874.1796052550354978294
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 07:29:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=PYnJP9s1;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so9687253f8f.0
        for <bitbake-devel@lists.openembedded.org>; Mon, 30 Nov 2026 07:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796052548; x=1796657348; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f3JuzVdGAoPsJFdK7y2M4fybBw+HP4OJ8JPpmEb6dBQ=;
        b=PYnJP9s1al3ZlYIB0Vqz8YJhcnVuPSnxmqzlTVwnUiRD3cQudLqmlxCZo4a1rdzGAr
         G/PSDCHYpg5UwivwC8OsTdKnL3g8M+2NFV108MijkzRqPz4sZEEThwfkYVexJRv7py2s
         Hh8ps7CYdwek1D3eE5J8kIBXExjxp/xJp6vEc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052548; x=1796657348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f3JuzVdGAoPsJFdK7y2M4fybBw+HP4OJ8JPpmEb6dBQ=;
        b=v8ViKZFCpPt0ckqP6797yvp1k8UoUbArMVsc6FU7K0VhgIKUaGZfPVSqwd2MBmmAte
         4WnBA5E4JqP+HIA2t4bghFuu1tlEn2tFc4nJ9upG90cdKFY653PvvGAYSf3DFlD0qvwS
         lM1J2f1DTsoC+xO921duIxC0xHB+Pj026n5d+4QB+/lPd8KoLDIcD+ctJae435UeLuCN
         JLkupCM8SGTN+w+yh/3N4n5YKsJw7leQ/NC58CYuStGH6miE8yG72peVTiKUg0L+PbFw
         b7snpSe6I2/IUofe7fTeB9q412+ehD/Ebg84uW6QCEvhdpR9pCtEYYwL5NbkLeeMyn9E
         Q4bA==
X-Gm-Message-State: APuU4Z+Nv7CaX+IfufjAzIUNJ94lRIGqS5/Q1dDX00Y5W6DgzibCQUyL
	NndM5w7V9lp8xKzKdEKEjshM4sEPNXLyxmYabd8jjF8wX1ymZcS062QXPeLoldRexz1zEmEshZc
	p2aDdQKw=
X-Gm-Gg: AZFdTZf3fkGfdcfq6cdxuj9IhpnGX6083E3j1x0jqc3b7eN3QKcJq6eofEbcfypA9q8
	XXEO6mGlx/i9l43pCPmLPxeARDph37iMpkgEzhZGXzoR8JS6BtN6Mn6xpKA6UDBCTHPzLUTauDg
	dkcRX4o4ZVn3FYueAQiNxcptHYv81Wn1mm0+DOZvmrzu29184drraRFb07kCz0SjSOLSs7r3Kko
	MItUEwIhxTwtU0ZGLvLlxoznokkV+iaJTJHDtQu3KwPbyFgbLIBqpGWGQFJQGPPrhZMm9Icq/0Y
	KOF5Lh7u5vqi5JPr8omn0l+HxksAImIr2MXsRmrjPjbl/Z58mjw3ysEAZt8qf/jTg3XwqvSvEpG
	wMUwGOucMKwxBe++ZYlntxdTxP9kUZZFL4MAC6SQp8wQV6ESeL6lixzouU2WcycJXel7RpwyJpW
	mKNuydb2pOi3wLx6sjZxsGp5oOztMgujBomEkJPaKWPaIjoXoCZO/LiFh5wg9IRD9yZLAqczAHh
	oISgpA3/XEkJs11I0jMq2dUBHz18DLdSymu6seMlcDZ0gRUgo8G9uwls6IWRBvxUb5rF6Docpkd
	uNo08Fib8CnhVbSoiEs3X4nvqa0i2jpLcgi4khxdamUTGN1JsWScATZfqyo5/JEywHj30ZBPZ6/
	dP0E=
X-Received: by 2002:a5d:64ef:0:b0:4a7:5eea:fd1b with SMTP id ffacd0b85a97d-4abb954dafcmr65375899f8f.49.1796052548407;
        Mon, 30 Nov 2026 07:29:08 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:2444:81bb:2aff:8d84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm66033172f8f.48.2026.11.30.07.29.06
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:29:07 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 14/17] tests: Add tests for wildcard version comparisions
Date: Mon, 30 Nov 2026 15:28:44 +0000
Message-ID: <20261130152847.3472849-14-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130152847.3472849-1-richard.purdie@linuxfoundation.org>
References: <20261130152847.3472849-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 30 Nov 2026 15:29:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20503
Content-Type: text/plain; charset="utf-8"

Given the recent bug identified, add some tests for the
provider version wildcard handling.

AI-Generated: Uses Claude (Opus 5.5)
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 bin/bitbake-selftest      |   1 +
 lib/bb/tests/providers.py | 147 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 148 insertions(+)
 mode change 100755 => 100644 bin/bitbake-selftest
 create mode 100644 lib/bb/tests/providers.py

diff --git a/bin/bitbake-selftest b/bin/bitbake-selftest
old mode 100755
new mode 100644
index e5a68ba1db5..48820b6716b
--- a/bin/bitbake-selftest
+++ b/bin/bitbake-selftest
@@ -34,6 +34,7 @@ tests = ["bb.tests.codeparser",
          "bb.tests.fetch",
          "bb.tests.fetch_import",
          "bb.tests.parse",
+         "bb.tests.providers",
          "bb.tests.runqueue",
          "bb.tests.server",
          "bb.tests.setup",
diff --git a/lib/bb/tests/providers.py b/lib/bb/tests/providers.py
new file mode 100644
index 00000000000..614ee6aa4eb
--- /dev/null
+++ b/lib/bb/tests/providers.py
@@ -0,0 +1,147 @@
+#
+# BitBake Tests for the provider selection code (providers.py)
+#
+# SPDX-License-Identifier: GPL-2.0-only
+#
+
+import itertools
+import logging
+import unittest
+
+import bb
+import bb.data
+import bb.providers
+
+
+class FakeDataCache:
+    """
+    Minimal stand-in for the parsed recipe cache, holding only the fields
+    that bb.providers reads.
+    """
+    def __init__(self):
+        self.pkg_pn = {}
+        self.pkg_fn = {}
+        self.pkg_pepvpr = {}
+        self.pkg_dp = {}
+        self.preferred = {}
+
+    def add(self, pn, pv, pe=None, pr="r0", dp=0, fn=None):
+        if fn is None:
+            fn = "/layer/recipes/%s/%s_%s.bb" % (pn, pn, pv)
+        self.pkg_pn.setdefault(pn, []).append(fn)
+        self.pkg_fn[fn] = pn
+        self.pkg_pepvpr[fn] = (pe, pv, pr)
+        self.pkg_dp[fn] = dp
+        return fn
+
+
+class PreferredVersionWildcardTest(unittest.TestCase):
+    """
+    Regression tests for PREFERRED_VERSION/REQUIRED_VERSION values ending in
+    '%' which match more than one available version. The highest matching
+    version must be selected, independently of the order the recipes were
+    found in, rather than whichever matching file happened to come first.
+    """
+
+    def setUp(self):
+        self.d = bb.data.init()
+        # Silence the expected "not available" warnings in negative tests
+        self.logger = logging.getLogger("BitBake.Provider")
+        self.oldlevel = self.logger.level
+        self.logger.setLevel(logging.CRITICAL)
+
+    def tearDown(self):
+        self.logger.setLevel(self.oldlevel)
+
+    def make_cache(self, versions, pn="foo"):
+        cache = FakeDataCache()
+        files = {}
+        for pv in versions:
+            files[pv] = cache.add(pn, pv)
+        return cache, files
+
+    def best(self, cache, pn="foo"):
+        # Returns (latest, latest_f, preferred_ver, preferred_file, required)
+        return bb.providers.findBestProvider(pn, self.d, cache)
+
+    def test_wildcard_selects_highest_match(self):
+        self.d.setVar("PREFERRED_VERSION_foo", "1.%")
+        cache, files = self.make_cache(["1.0", "1.2", "2.0"])
+        _, _, pref_ver, pref_file, required = self.best(cache)
+        self.assertEqual(pref_file, files["1.2"])
+        self.assertEqual(pref_ver, (None, "1.2", "r0"))
+        self.assertFalse(required)
+
+    def test_wildcard_uses_version_ordering(self):
+        # 1.10 > 1.9 > 1.2 by version comparison, but not by string comparison
+        self.d.setVar("PREFERRED_VERSION_foo", "1.%")
+        cache, files = self.make_cache(["1.2", "1.10", "1.9", "2.0"])
+        _, _, _, pref_file, _ = self.best(cache)
+        self.assertEqual(pref_file, files["1.10"])
+
+    def test_wildcard_independent_of_recipe_order(self):
+        self.d.setVar("PREFERRED_VERSION_foo", "1.%")
+        versions = ["1.0", "1.1", "1.3", "2.0"]
+        for order in itertools.permutations(versions):
+            with self.subTest(order=order):
+                cache, files = self.make_cache(order)
+                _, _, pref_ver, pref_file, _ = self.best(cache)
+                self.assertEqual(pref_file, files["1.3"])
+                self.assertEqual(pref_ver, (None, "1.3", "r0"))
+
+    def test_wildcard_pn_override(self):
+        self.d.setVar("PREFERRED_VERSION:pn-foo", "1.%")
+        cache, files = self.make_cache(["1.0", "1.5", "2.0"])
+        _, _, _, pref_file, _ = self.best(cache)
+        self.assertEqual(pref_file, files["1.5"])
+
+    def test_wildcard_longer_prefix(self):
+        # "1.2%" matches 1.2 and 1.2.x (and also 1.20), the highest wins
+        self.d.setVar("PREFERRED_VERSION_foo", "1.2%")
+        cache, files = self.make_cache(["1.2", "1.2.3", "1.2.10", "1.3"])
+        _, _, _, pref_file, _ = self.best(cache)
+        self.assertEqual(pref_file, files["1.2.10"])
+
+    def test_wildcard_single_match(self):
+        self.d.setVar("PREFERRED_VERSION_foo", "1.%")
+        cache, files = self.make_cache(["1.4", "2.0", "3.0"])
+        _, _, _, pref_file, _ = self.best(cache)
+        self.assertEqual(pref_file, files["1.4"])
+
+    def test_exact_version_unaffected(self):
+        self.d.setVar("PREFERRED_VERSION_foo", "1.2")
+        cache, files = self.make_cache(["1.0", "1.2", "1.3", "2.0"])
+        _, _, _, pref_file, _ = self.best(cache)
+        self.assertEqual(pref_file, files["1.2"])
+
+    def test_wildcard_no_match_falls_back_to_latest(self):
+        self.d.setVar("PREFERRED_VERSION_foo", "3.%")
+        cache, files = self.make_cache(["1.0", "1.2", "2.0"])
+        latest, latest_f, pref_ver, pref_file, required = self.best(cache)
+        self.assertEqual(latest_f, files["2.0"])
+        self.assertEqual(pref_file, files["2.0"])
+        self.assertFalse(required)
+
+    def test_required_wildcard_selects_highest_match(self):
+        self.d.setVar("REQUIRED_VERSION_foo", "1.%")
+        cache, files = self.make_cache(["1.0", "1.7", "2.0"])
+        _, _, pref_ver, pref_file, required = self.best(cache)
+        self.assertEqual(pref_file, files["1.7"])
+        self.assertEqual(pref_ver, (None, "1.7", "r0"))
+        self.assertTrue(required)
+
+    def test_required_wildcard_no_match(self):
+        self.d.setVar("REQUIRED_VERSION_foo", "3.%")
+        cache, files = self.make_cache(["1.0", "2.0"])
+        _, _, pref_ver, pref_file, required = self.best(cache)
+        self.assertIsNone(pref_file)
+        self.assertIsNone(pref_ver)
+        self.assertTrue(required)
+
+    def test_filterproviders_wildcard(self):
+        # The same selection must be made through filterProviders(), which is
+        # the path taken when resolving a build dependency
+        self.d.setVar("PREFERRED_VERSION_foo", "1.%")
+        cache, files = self.make_cache(["1.0", "1.2", "1.10", "2.0"])
+        eligible, _ = bb.providers.filterProviders(list(files.values()), "foo", self.d, cache)
+        self.assertEqual(eligible[0], files["1.10"])
