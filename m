Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14141.1798044124996501496
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 08:42:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=ij0spE+j;
 spf=pass (domain: konsulko.com, ip: 209.85.128.41, mailfrom: filipe.pires@konsulko.com)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso17300305e9.1
        for <bitbake-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:42:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798044123; x=1798648923; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HeCYyQdlEqIJHWwXmy1oKZxZlDtjPV579RUMPbuNL5E=;
        b=ij0spE+jIQTxGRr8lNBBmUt0rrtL210PQ7NwuvTMTNgMvmlS8eE9dJ8PiaAUEwMSU+
         4WyelebPA929hB290VeyMusJ2rUgAGFkit/F06vYu/B43N9FAxbjTDTm46IVVxrqmQcP
         Ytum+H+9eIfnxgIpMuTfFi4cjuEx9beQp96Hk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798044123; x=1798648923;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HeCYyQdlEqIJHWwXmy1oKZxZlDtjPV579RUMPbuNL5E=;
        b=yLEYX38lFqhHWFu23gnnZ99H8MTNEEMikav2Dl+B1r17m3Ck+QmSnOAh4MtI4JFVCu
         ye7/mRKjBYjoSB8n7TdpE+5tVMA9ADD050SbGQZ4k1zKjaHGMRR7jgwPuKZGetnLUGvB
         St24u4UrOdIeVK7yJdfNQ19ikOJQu93RBmimQDs4kS6SUbVwwcGrt8f5PyLqY1tSdhMw
         u6jwa2Qlsld8bY2+rMVgieaLW9CxKDGbmPQhRN2i60h/g55CIE3UcJ2399tl+QJs/UoV
         QPbUSW8fQVri66bdojpoavYOZn/oXb8iq9VZJGj6BJoEN8QGL0XBT+UaIa/j5k8eR5al
         iqmA==
X-Gm-Message-State: AB4q+uEasE4XesOtn5XmsavInx8lQJ4TRUndIWr+AobcPO+zS2I01yd7
	bzK/Tao6mDBHKJ+aEsiP9awbYeGc8nQ8htpKDDghEsxx0rlPbGIXh+Zo2lE8r+kay0FfQsoUs4I
	F3Lihayk3ig==
X-Gm-Gg: AZFdTZebCOKOP2KQmiv+tnZ2Y255qj1pli9Hy5b17ViBzBNT/Pd0jfICjpOIc7GCbOs
	qbQRN8qBjZ/O3qM0KBlhVwZWbReOAT7bkA+5oF4ci1aUMvOF4p0u9hBxuJvvvxT7X2M7D1+4oUb
	ure13mzGSTGq14QFlQX8HYpMIX8PWMpzrpArGgvmgD+NqHzjkmlQrBcz1gG2TygtYkTiMLc8O8G
	sKN8UUm3357DIZYcIFk3DM8VmRNZnVQciE3RF/GhzLzAiprgyEpvSXq9VIyVdrOvZstdKXvR13U
	z/fiSGoyyV3j9jP+dyzn1vpneu7C6VYv/osUYRalHAtWmkJCX7/zr/iWHtzh+DLTr+og0+zwVik
	KhF5Ae1aqKOx1X70tZaVlT9qUmdD7yWmfH7Aju6BqCg4z5ZP4hLKEzTTGJBd1IYKeenUrv3lW1F
	QqdUjpKDw14RsPi6WZxLwppc9gccyNVn+ZsN895lsDrvAYkd5KDFcRxfN49zahxG2gLIvSBNkOU
	f73UzEeEbdkhDFO0QhHhnhtTYCszLONk/I0LEeXcxZBipIBPZBvUFxDLAQVMlfG/kJMjhjkBpai
	3mRasI7XGGfS2Ji1IRK3716jrA6JZSeF9RNSob70/0w9moiNjz+x2QRV9c8LmYlUTX4t5uXStUP
	ZZmWczscgZ5EiR5n+jjtGqQ==
X-Received: by 2002:a05:600c:83c8:b0:4bd:c650:f6c4 with SMTP id 5b1f17b1804b1-4bdcf8c6e6bmr109096285e9.14.1798044123111;
        Wed, 23 Dec 2026 08:42:03 -0800 (PST)
Return-Path: <filipe.pires@konsulko.com>
Received: from thinkpad.lan ([2001:818:c3da:6c00:a4e3:eb54:80ab:d9ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm383401465e9.12.2026.12.23.08.42.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:42:02 -0800 (PST)
From: "fpires96" <filipe.pires@konsulko.com>
To: bitbake-devel@lists.openembedded.org
Cc: yoann.congal@smile.fr,
	ricardo.salveti@oss.qualcomm.com,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Filipe Pires <filipe.pires@konsulko.com>
Subject: [2.20][PATCH] fetch: Don't reuse the url data cached for a freed datastore
Date: Wed, 23 Dec 2026 16:42:01 +0000
Message-ID: <20261223164201.496126-1-filipe.pires@konsulko.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 23 Dec 2026 20:53:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20655
Content-Type: text/plain; charset="utf-8"

From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>

The url data cache is keyed by the recipe file and id(d), and an entry
stays after its datastore is freed. Python reuses the id of a freed
object, so a new datastore of the same recipe can get the freed one's
url data: its urls on top of the new ones, or silently its SRCREV.

meta-qcom's oe-selftest has been flaky since oe-core 4746cd7138bc
("oeqa/utils/commands: use tinfoil in get_bb_vars"): back-to-back
tinfoil sessions reuse one server, each parses a recipe in it, and the
parsers forked later inherit its cache. A recipe whose BBCLASSEXTEND
variants use different git urls then sometimes fails to parse:

  The SRCREV_FORMAT variable must be set when multiple SCMs are used.
  The SCMs are:
  git://github.com/qualcomm-linux/kernel.git;nobranch=1;protocol=https
  git://github.com/qualcomm-linux/kernel.git;branch=qcom-next;protocol=https

Keep a weak reference to the datastore with each entry and only use the
entry for that datastore. Dead entries stay in the cache, as before.

A new test gives two datastores the same id and fails without this.

Fixes: 9a5dd1be6339 ("fetch2: Fix urldata_cache key issues")
AI-Generated: Uses Claude Code (Claude Fable 5.2)
Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit c53d66a5616529710e1d1f3e13501f3e38458c0d)
Signed-off-by: Filipe Pires <filipe.pires@konsulko.com>
---
 lib/bb/fetch/__init__.py |  9 +++++++--
 lib/bb/tests/fetch.py    | 23 +++++++++++++++++++++++
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/lib/bb/fetch/__init__.py b/lib/bb/fetch/__init__.py
index fb6278439..633a93199 100644
--- a/lib/bb/fetch/__init__.py
+++ b/lib/bb/fetch/__init__.py
@@ -24,6 +24,7 @@ import subprocess
 import pickle
 import errno
 import shlex
+import weakref
 import bb.utils
 import bb.checksum
 import bb.process
@@ -1830,7 +1831,11 @@ class Fetch(object):
         if cache and fn:
             key = mc + fn + str(id(d))
         if key in urldata_cache:
-            self.ud = urldata_cache[key]
+            # id() values get reused once a datastore is freed, so check the
+            # entry was stored for this datastore
+            cached_d, cached_ud = urldata_cache[key]
+            if cached_d() is d:
+                self.ud = cached_ud
 
         # the unpack_tracer object needs to be made available to possible nested
         # Fetch instances (when those are created by gitsm and npmsw fetchers)
@@ -1862,7 +1867,7 @@ class Fetch(object):
                         pass
 
         if key:
-            urldata_cache[key] = self.ud
+            urldata_cache[key] = (weakref.ref(d), self.ud)
 
     def localpath(self, url):
         if url not in self.urls:
diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
index 71b0a63fe..83eda423a 100644
--- a/lib/bb/tests/fetch.py
+++ b/lib/bb/tests/fetch.py
@@ -454,6 +454,29 @@ class FetcherTest(unittest.TestCase):
         except bb.process.ExecutionError:
             self.git(['config', 'user.name', 'Your Name'], cwd=cwd)
 
+class UrldataCacheTest(FetcherTest):
+    def recipe(self, branch):
+        d = self.d.createCopy()
+        d.setVar("FILE", "/recipes/foo_git.bb")
+        d.setVar("SRCREV", "82ea737a0b42a8b53e11c9cde141e9e9c0bd8c40")
+        d.setVar("SRC_URI", "git://git.openembedded.org/bitbake;%s;protocol=https" % branch)
+        return d
+
+    def test_same_datastore(self):
+        d = self.recipe("branch=master")
+        self.assertIs(bb.fetch.Fetch([], d).ud, bb.fetch.Fetch([], d).ud)
+
+    def test_reused_datastore_id(self):
+        # The cache key uses id(d) and Python reuses the id of a freed object,
+        # so give two datastores of one recipe the same id
+        with unittest.mock.patch.object(bb.fetch, "id", create=True, return_value=0) as fake_id:
+            d1 = self.recipe("nobranch=1")
+            bb.fetch.Fetch([], d1)
+            d2 = self.recipe("branch=master")
+            fetcher = bb.fetch.Fetch([], d2)
+        self.assertTrue(fake_id.called)
+        self.assertEqual(list(fetcher.ud), d2.getVar("SRC_URI").split())
+
 class MirrorUriTest(FetcherTest):
 
     replaceuris = {
-- 
2.49.0

