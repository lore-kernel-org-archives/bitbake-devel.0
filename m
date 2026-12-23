Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14147.1798044128055985551
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 08:42:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=hbusCspE;
 spf=pass (domain: konsulko.com, ip: 209.85.128.51, mailfrom: filipe.pires@konsulko.com)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so18963885e9.3
        for <bitbake-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798044126; x=1798648926; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iWZPxe0cejTLDfKTEF/iIMbCCDcQ2y9pbMWF6wAAncA=;
        b=hbusCspE91pFpJxvH24yr0DNH02SZCT/TKyDgiHnOuZGhFMbR/ZyCZCioF73Z/CmDH
         7Pb/7Cwx53siNHc+IP+Sz42tpN6GbgQwR6vJbRkB57HkHkLHp4DVWrKwt/NokpmgAv4N
         MH+fLyEDZuMS76XgF6F11MvbiDPGLfblYMaIc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798044126; x=1798648926;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iWZPxe0cejTLDfKTEF/iIMbCCDcQ2y9pbMWF6wAAncA=;
        b=h3hkDILZtnVDD1swVoO6FutZQYws9RWR844tBlAXG8/ToGQzpGL4vFWPLQO5BMEfto
         vWayCsSU/OynPFjOiCZ49qMoX3geUPGg7wDOXSO3dRwFSNMqmI9gJs32N34uZKJ1Vo3C
         awMnR+ZjPimNzwyA4xsHMQ83sbxJM4slll7+Ka8Gp6TylMZ/uJRxwaoZ2Emuxa7iJgQ/
         Rj5W6rh9N8SWcFCvDPGNdTn0/LQvrLOZm1wIg3nX/ozjuwm3rOhZU4yvlbn1Y8nn+x47
         WPf/wyC769LnCAb6sDtCDZEx6G3XTfDP9xqvITWsl4enyHO556Zb8Hxvqr/wnw16TFEs
         rJIQ==
X-Gm-Message-State: AB4q+uHLF3YtfdfQ+LSfVOYpSQC2zfWzwQY654nxKLwWrhTEs2m8s4CK
	Dp3p4AYI83GksHRyznNodlQrV38psunkmF+XZM2Mi7sW5UEIlRq5dIh1Ze6jYR3wOC5jh+Sn5MX
	ACKkt7R41UA==
X-Gm-Gg: AZFdTZex6hHPKocjGUkL5WLWLCi0cxqsKWQ4j3A/Ek+rsL9AmAn881h1SoizCA0ZePx
	vmatS0A49SzXw5lO0d991H+gVs5uiOp2pSbClGmFacxPaYOAFc26QDo9yXFeJk5R4zZYAdFdIkz
	5z9AmaMJ0Lvij4O5bAmwSLsYq0wAYkyTgF2OvrTS1l4gQ+KxQW0IpIQ5nGymBMyrtDPmMwJEEmU
	8jk9scVboJYalBKnkJ3dl+4pcohzEug/hM8bOGVTDP5EfD+vcNNh3xtAL/9pR6zHss7IHBpadCh
	01TQQGW5iwkr1h53m/X/G7IY1MP+9yEGfXU+2Nah0s5qwUJJd/fpRTCtrMlXolW18peK16YcwWJ
	lljqGU5oRUHYEkHx43MhfffeQoWotMDoqoGfv88Q4X2S+qYIeQiIcISQBOuH2xvaP+FvopkTtT4
	++/mG8brc1MkeeG9w8cTHRq5HevkggDXOqyYus328qib3QHSFyZOHCLHjv9WrsbTrEGvSbX+1gZ
	xVeOl1p1KxIpneL+zDNaPP+OSLncmV387tZsU/A2x1LaVQOu2X6B5ZOmLvenPcmk2yuwmV5C4Zh
	uLu5bfPzfknrcHPYABRvm9m1wbm6oY6yrRYxslub6GrzCXCH5R+lRHr3OImXNicbJPjWbxiD3wP
	1msXXaQWzdWfTqQ3Pp4C9mA==
X-Received: by 2002:a05:600c:83c4:b0:4bd:cf7e:566e with SMTP id 5b1f17b1804b1-4bdcf8c03e3mr104200445e9.15.1798044126643;
        Wed, 23 Dec 2026 08:42:06 -0800 (PST)
Return-Path: <filipe.pires@konsulko.com>
Received: from thinkpad.lan ([2001:818:c3da:6c00:a4e3:eb54:80ab:d9ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm180189355e9.2.2026.12.23.08.42.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:42:06 -0800 (PST)
From: "fpires96" <filipe.pires@konsulko.com>
To: bitbake-devel@lists.openembedded.org
Cc: yoann.congal@smile.fr,
	ricardo.salveti@oss.qualcomm.com,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Filipe Pires <filipe.pires@konsulko.com>
Subject: [2.8][PATCH] fetch: Don't reuse the url data cached for a freed datastore
Date: Wed, 23 Dec 2026 16:42:04 +0000
Message-ID: <20261223164204.496160-1-filipe.pires@konsulko.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 23 Dec 2026 20:53:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20657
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
 lib/bb/fetch2/__init__.py |  9 +++++++--
 lib/bb/tests/fetch.py     | 23 +++++++++++++++++++++++
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/lib/bb/fetch2/__init__.py b/lib/bb/fetch2/__init__.py
index e89f5be2a..13f7c3ad4 100644
--- a/lib/bb/fetch2/__init__.py
+++ b/lib/bb/fetch2/__init__.py
@@ -24,6 +24,7 @@ import subprocess
 import pickle
 import errno
 import shlex
+import weakref
 import bb.persist_data, bb.utils
 import bb.checksum
 import bb.process
@@ -1775,7 +1776,11 @@ class Fetch(object):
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
@@ -1807,7 +1812,7 @@ class Fetch(object):
                         pass
 
         if key:
-            urldata_cache[key] = self.ud
+            urldata_cache[key] = (weakref.ref(d), self.ud)
 
     def localpath(self, url):
         if url not in self.urls:
diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
index a62fa16a7..7efb3f6bf 100644
--- a/lib/bb/tests/fetch.py
+++ b/lib/bb/tests/fetch.py
@@ -460,6 +460,29 @@ class FetcherTest(unittest.TestCase):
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

