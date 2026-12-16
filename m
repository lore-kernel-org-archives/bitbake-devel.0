Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9224.1797423398817978613
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 04:16:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=wvHT7T+3;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 5A11AC0728F
	for <bitbake-devel@lists.openembedded.org>; Wed, 16 Dec 2026 12:16:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4232360887
	for <bitbake-devel@lists.openembedded.org>; Wed, 16 Dec 2026 12:16:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CE2E7103C125E;
	Wed, 16 Dec 2026 13:16:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797423391; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=uwnlxMu0RsU3Sreq5bZ663kVB4M2guUherqVGBkJJ3I=;
	b=wvHT7T+3XmO3NYwbFrf5mXX5AkcjBTS0SAX4JgQXv4W6tEg18NKgjhIk3U+uBxY9VVxRj0
	aEd/xTnOWqCYvyBfWz0o72XIrR3TtMxHbXwckeG00kyTU3zo90hPSug2zhSdbbCLYZBcfE
	rfXi08SMpDblk2fVWEbTCFR7Azcw4O5EEcfYd6WwgrIMqOqKGVRajEqF3N4pBlHMWEJLIb
	wGaek5Mi+t5UGpzeCntGRtzBQQ9tzTUbwgEamZEQMfQB+JiQaGpmJBmBTmTAjTcWVqe7Xb
	KQK4cP1Ws8PTUQgXuYm/nWAVQwFQJbcm/5q30eMxC0m8p3ORepUe4ULWzCE/hg==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Wed, 16 Dec 2026 13:16:22 +0100
Subject: [PATCH] cookerdata: Only show suggested fragments warning during
 builds
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-mathieu-b16549-v1-1-c1471a6c21ce@bootlin.com>
X-B4-Tracking: v=1; b=H4sIABWBImsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Mz3dzEkozM1FLdJEMzUxNLXQuTRPM08zRDQxMjMyWgpoKi1LTMCrC
 B0bG1tQAu5AL9YAAAAA==
X-Change-ID: 20261216-mathieu-b16549-84a7f7f11426
To: bitbake-devel@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797423390; l=4712;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=bT8X3gS/pWr9ssixaoFw03xvhIRVSQICgsN6/CRXszk=;
 b=h/BlhqtXi/RCH/g9D68y25lPcZqgv8+JQnuLbRwhxdpq2r0eOTCSydHDGfo47pUSucrrVels/
 0viCSQbTl6YDVwSEPz2zc2CE9YznbujFC0LTTq8IOj8V+tto87ULZB3
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 16 Dec 2026 12:16:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20596

Do not show suggested fragment warnings during setup phases,
particularly during the add-layer/remove-layer commands.

[YOCTO #16549]

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
 lib/bb/cooker.py       |  6 ++++++
 lib/bb/cookerdata.py   |  2 --
 lib/bb/tests/layers.py | 13 ++++++++++---
 3 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/lib/bb/cooker.py b/lib/bb/cooker.py
index 1be94bc4871c..2eb1c87e597a 100644
--- a/lib/bb/cooker.py
+++ b/lib/bb/cooker.py
@@ -1277,6 +1277,9 @@ You can also remove the BB_HASHSERVE_UPSTREAM setting, but this may result in si
         self.buildSetVars()
         self.reset_mtime_caches()
 
+        for mc in self.multiconfigs:
+            bb.cookerdata.check_fragment_recommendations(self.databuilder.mcdata[mc])
+
         bb_caches = bb.cache.MulticonfigCache(self.databuilder, self.databuilder.data_hash, self.caches_array)
 
         layername = self.collections[mc].get_layername(fn)
@@ -1447,6 +1450,9 @@ You can also remove the BB_HASHSERVE_UPSTREAM setting, but this may result in si
         self.reset_mtime_caches()
         self.buildSetVars()
 
+        for mc in self.multiconfigs:
+            bb.cookerdata.check_fragment_recommendations(self.databuilder.mcdata[mc])
+
         # If we are told to do the None task then query the default task
         if task is None:
             task = self.configuration.cmd
diff --git a/lib/bb/cookerdata.py b/lib/bb/cookerdata.py
index 0078d0c03513..a4312d9cf35b 100644
--- a/lib/bb/cookerdata.py
+++ b/lib/bb/cookerdata.py
@@ -708,8 +708,6 @@ class CookerDataBuilder(object):
 
         data.setVar('BBINCLUDED',bb.parse.get_file_depends(data))
 
-        check_fragment_recommendations(data)
-
         return data, layerdata
 
     @staticmethod
diff --git a/lib/bb/tests/layers.py b/lib/bb/tests/layers.py
index 98dcdcab2ffa..985c1d7db578 100644
--- a/lib/bb/tests/layers.py
+++ b/lib/bb/tests/layers.py
@@ -410,15 +410,18 @@ addfragments conf/fragments FRAGMENTS FRAGS_METADATA_VARS FRAGS_BUILTIN
         self.simple_layer("other", 'LAYER_FRAGMENT_RECOMMENDS_ANY = "core/a"\n')
         self.bblayers_extra = 'DISTRO = "mydistro"\n'
         with self.assertNoLogs("BitBake", level="WARNING"):
-            self.parse()
+            d, _ = self.parse()
+            bb.cookerdata.check_fragment_recommendations(d)
 
     def test_recommendation_needs_fragment_from_that_layer(self):
         # core/a is enabled, but the recommendation is for other/a
         self.simple_layer("other", 'LAYER_FRAGMENT_RECOMMENDS_ANY = "other/a"\n')
         self.write("other/conf/fragments/a.conf", 'FRAG_OTHER_A = "set"\n')
         self.bblayers_extra = 'DISTRO = "mydistro"\n'
+        with self.assertNoLogs("BitBake", level="WARNING"):
+            d, _ = self.parse()
         with self.assertLogs("BitBake", level="WARNING") as logs:
-            self.parse()
+            bb.cookerdata.check_fragment_recommendations(d)
         self.assertTrue(any("recommends one of the fragments" in l for l in logs.output), logs.output)
 
     def test_recommendation_satisfied_by_require(self):
@@ -430,13 +433,16 @@ addfragments conf/fragments FRAGMENTS FRAGS_METADATA_VARS FRAGS_BUILTIN
         self.bblayers_extra = 'DISTRO = "mydistro"\n'
         with self.assertNoLogs("BitBake", level="WARNING"):
             d, _ = self.parse()
+            bb.cookerdata.check_fragment_recommendations(d)
         self.assertEqual(d.getVar("FRAG_B"), "set")
 
     def test_recommendation_warned_once(self):
         self.simple_layer("other", 'LAYER_FRAGMENT_RECOMMENDS_ANY = "core/b"\n')
         self.bblayers_extra = 'DISTRO = "mydistro"\n'
+        with self.assertNoLogs("BitBake", level="WARNING"):
+            d, _ = self.parse()
         with self.assertLogs("BitBake", level="WARNING") as logs:
-            self.parse()
+            bb.cookerdata.check_fragment_recommendations(d)
         warnings = [l for l in logs.output if "recommends one of the fragments" in l]
         self.assertEqual(len(warnings), 1, logs.output)
 
@@ -446,6 +452,7 @@ addfragments conf/fragments FRAGMENTS FRAGS_METADATA_VARS FRAGS_BUILTIN
         self.bblayers_extra = 'DISTRO = "mydistro"\n'
         with self.assertNoLogs("BitBake", level="WARNING"):
             d, _ = self.parse()
+            bb.cookerdata.check_fragment_recommendations(d)
         self.assertIsNone(d.getVar("FRAG_A"))
 
 

---
base-commit: 4115d8448437395688ea4dc26495425468bea83e
change-id: 20261216-mathieu-b16549-84a7f7f11426

Best regards,
-- 
Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>

