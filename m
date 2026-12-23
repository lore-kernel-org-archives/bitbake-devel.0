Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14143.1798044126076478559
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 08:42:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=kc9/o0Zw;
 spf=pass (domain: konsulko.com, ip: 209.85.221.45, mailfrom: filipe.pires@konsulko.com)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efce145bdbso1172936f8f.0
        for <bitbake-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798044124; x=1798648924; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GEVbEdYz5nEgXfFSde1SSfvhtlxluj6HvIqrExc99dc=;
        b=kc9/o0Zw/4N5d5vnTaqxrPaxGmT/Xs+B9NAAzqW73M90+ePiReqhuuPZDYEylHUkK5
         4YONUnaeISI5hQPM2tbbu1jHwELAMwlUQw5XNxD1TkWcqRjffsG37QpfcigdMOZDt+Qe
         CqRVD5M9imtD5RJurwBDlVM+GwMCyALn0Ezvs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798044124; x=1798648924;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GEVbEdYz5nEgXfFSde1SSfvhtlxluj6HvIqrExc99dc=;
        b=HSEm0GfVsErHLrFLrrhCqv1ts6NNczmucK+ARmCSHhQpM6vNHTTA9BzusX6QCr0X4a
         uCeMuOqZA6ZUYYd4IYCYj/Fj22zb7Gx68TJFOs3BemfljgxlF+a5gOMOgB/F0XOUeuHB
         AnfkdL2G02uxcNdzYjSeHkC6eyV+K1Cj6lM7UWymtarG058mk1K2S8l5GKqk6AADsHTM
         vOxJ3JOI7LnZsiBI2fhD3h6jSlB1bmhrJc6pgN+nllyTwz3nA2dOoVM9avkFfADuRhtZ
         MCY7iXB4cynxNyYU704ZccG34HJABa6Br/3SdC4hAUUhzv6TS+TNDJSv84x0laIw57ta
         uS9g==
X-Gm-Message-State: AB4q+uHBXeYURsM2zeewgj4/wpphr5qacrBC99wbthzrT0f0rK3gPx63
	dzO/77iNeApXE8cTHeLihkxOAOmPM0nBdNY9dIgN08l23DTjR75/sr9hxDFiQ734T4f/bIfOWXn
	uWFBoY6lZ1g==
X-Gm-Gg: AZFdTZcu2XO3QBj5xbSFUjTatXO33Q7bJI9FbTHMaCTIvu9w/R0ETU0qD/d9Lsmqz+/
	uyCBNYy2u5UxeF/R+yUE7SkC3DZo9odykzN45Z1A43Ddv9JaOQxmj2lckribi/B9YWPK+XUELDT
	xVxWOsxsvYjp90qqfK60KIfVKVN+P/yON7XvelbhOUS1ZeqR01dHOlf9Vi5H9u1nXybelQ2bFBD
	SeYHCSNNu0/thTW2e6qwljvhSkLSHTe/KpS7CmDuZU4mO+JR2R96sFh9sSP9UAiAoj7A3jh7O8G
	2+z70xiCezT0Be44uAuyKkJxgMy63uXPhLErpNhjHHxJFAyYNwsEecrls4mBkTRWWUrSj3CKc3i
	yStGgrv3BLQwt05GxRw9Sr/mvGx4HYfXS/S6ZDfQRlKiU2skyXYAvj7kAbux17h4zlNWi55RcnT
	oTu0Sc1saCj81I89SBH0vBzyCoAHLb6JFQHVytGNgg36p50/KTejO4O3pqvsfNnA61kG9Gd2QnP
	CIpB3bJRvgXEhJ/Ln1gdR4eX3C3YgN6l27IuieDWXLWQ/RbiE7CZyn2xBXp9PZOdKwyVSgUqIfs
	eg7XzM4V4+47Fo7QOoxTFj45kab4ESpnymdUGzMzlaCcRJg0quRfVrSSEZplPAB/BPIOjMfyQYs
	mf+PrsCV9lWVpAutSK2rhY11Q5v//ZjN2srXI6RmriHY=
X-Received: by 2002:a05:6000:1868:b0:4e9:23ed:940a with SMTP id ffacd0b85a97d-4effb7a5b74mr12489529f8f.7.1798044124632;
        Wed, 23 Dec 2026 08:42:04 -0800 (PST)
Return-Path: <filipe.pires@konsulko.com>
Received: from thinkpad.lan ([2001:818:c3da:6c00:a4e3:eb54:80ab:d9ad])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm28042580f8f.12.2026.12.23.08.42.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:42:04 -0800 (PST)
From: "fpires96" <filipe.pires@konsulko.com>
To: bitbake-devel@lists.openembedded.org
Cc: yoann.congal@smile.fr,
	ricardo.salveti@oss.qualcomm.com,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Filipe Pires <filipe.pires@konsulko.com>
Subject: [2.18][PATCH] fetch: Don't reuse the url data cached for a freed datastore
Date: Wed, 23 Dec 2026 16:42:03 +0000
Message-ID: <20261223164203.496147-1-filipe.pires@konsulko.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 23 Dec 2026 20:53:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20656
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
index d5f9c7d8e..11b1092fb 100644
--- a/lib/bb/fetch2/__init__.py
+++ b/lib/bb/fetch2/__init__.py
@@ -24,6 +24,7 @@ import subprocess
 import pickle
 import errno
 import shlex
+import weakref
 import bb.utils
 import bb.checksum
 import bb.process
@@ -1825,7 +1826,11 @@ class Fetch(object):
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
@@ -1857,7 +1862,7 @@ class Fetch(object):
                         pass
 
         if key:
-            urldata_cache[key] = self.ud
+            urldata_cache[key] = (weakref.ref(d), self.ud)
 
     def localpath(self, url):
         if url not in self.urls:
diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
index 792ad1489..9451f0f17 100644
--- a/lib/bb/tests/fetch.py
+++ b/lib/bb/tests/fetch.py
@@ -456,6 +456,29 @@ class FetcherTest(unittest.TestCase):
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

