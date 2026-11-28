Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4378.1795903427579879130
 for <bitbake-devel@lists.openembedded.org>;
 Sat, 28 Nov 2026 14:03:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=YZdDj72U;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=hi3fk4th;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: ricardo.salveti@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASJBrfI3415871
	for <bitbake-devel@lists.openembedded.org>; Sat, 28 Nov 2026 22:03:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=kGn42ub/O3zGJqVHojlSkkeIom7adrnyTCa
	mdRGHrDY=; b=YZdDj72UzDAy3XRHHa6169/kuJVuwvKzzxI5vS0Y/KQ34dQKi2K
	3EQ2rpQmHDt05ce+KcenJjGJuXfkR5V6zlovc3gc04AT5uWCz2eaZasr7kJKG9/M
	2oGFclixeSoiYY2xn2sY4YO3OgrRViBy9YiZ8FJxoR44c9gZv0CK+VB+6AaDRtZf
	U7RuXev1q62HIpFStReAgKHhdxC9i7wotEbIkxQmAdiwhUfyucqZk2SvLhLL4cBB
	o901E7LObBvauIwJhPTI4kkMceXEjOqrZLrJTu8pzFhhM05NtduPMGHXTe3w6G0R
	73khzXhppDdIE4HvNvX2YYfi2pZcZSfQAXg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7pj2swwm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bitbake-devel@lists.openembedded.org>; Sat, 28 Nov 2026 22:03:46 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0a5868265so57952595ad.1
        for <bitbake-devel@lists.openembedded.org>; Sat, 28 Nov 2026 14:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795903425; x=1796508225; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kGn42ub/O3zGJqVHojlSkkeIom7adrnyTCamdRGHrDY=;
        b=hi3fk4thvOLy/lMa6/1AQWnSoLHZctmrzqlEl9FW+wNPGEHnavFFrFLQQeex+WRXv4
         c4D2znbe5R2TUmKe0sTfLBleP9hRkLJcSWoxs8jyAl1qAMxbGSFH8qvenOya8VgtIZdd
         7z2OLToFaQtj8rj8Sb62Cp7/3KeCHWBdJWhu19z811DXfku98x53DqJ8i+pwYFaBxhdz
         xwJjGoLOqx1d1S+dF8yxZuzYjFiYtYiEi+yC1k9X2TH+e7cyOc8Qfr+P4VBtqIlGXY+B
         3/49qo575ayQPs620QYYCAd08HJZYsQuDj0P37IblsD0SfZA5dzopnHqgvTyuBKCVmBp
         yEfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795903425; x=1796508225;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kGn42ub/O3zGJqVHojlSkkeIom7adrnyTCamdRGHrDY=;
        b=UxHjELKsJyNY+FHSxcm4D7yoBT/kfmhsrvyaTMH3AQ1sEJWZwcUz5aTrdliaHsab+5
         WmPIINR3Bx9YotMoIrXRvk5rvw+apbuqC3l+NdRgPXv4KVbmqmUsymJ1FGS9cosMT/U+
         NrJmh/qBNqjtsSutOxRqNaecK6YxqBQBuYpLVkYMT9OQoEjI5j9Xhep8S3yC3Sa8nXqh
         wBu1MdXKcAioaPoq3jABtqvHS6JBHxCXBgJITynrvjuQj2A1Dm43eAyyn/dRMRHY+xks
         vOcxR5NcGTl8btP3d5CpwAzQTTmpDhVlxc/RHTGRIWGSqnfblJqNxdmKLxP67+mVRYmJ
         kQ5A==
X-Gm-Message-State: APuU4Z8ILU6QMe4LIh9pp3AzJ+ZHgDiCS7NFfAYIeKK7i0rcVhJ++xCj
	LfUtjbFeRvOGluA1eB5+itDxlL1umDYQEudAAU60nszZFYGKItK4/sNh3fssO9zm0tePxrRWNg8
	IVGyyPLLAerSEBfZPHm8EW9CRsyaagx/rwzj/M8q7HwVzfV95IfJ8WkZ7mbOD+v2coMojA5fDQt
	wHchVghC106w==
X-Gm-Gg: AZFdTZftgiPGnoAxt61XK2Qvh+TFTVaKiidw7vhjCVSj0RukbwaaDCqllpG/7UNFSlw
	FlDdKEpRahOzlPOdIz/kSGOegIbHMklCLw6VrwYBE9ahtb0NfGCFkw+qkB3MkEZ++Lu3sVU4wx3
	drY65EWQJO11VAW+cjOWpVgmuykuLSRbGV0rVSCISBMw+spFE9U2TQd/3wW4hyq0dMaTE3wbfw1
	nzBAKb71feaooDwbSDdie3QTOXouI3pk32rdZUApMe2NeCwoETVt9GAMHHBd2XxHxBVIGEnCHC5
	bykee3Hk4e1SME1hEErfZaUdk2O6RFeuNu2GaEPB49ROCneO+GYHWK/LEhLAMUbzkncJcm2Ge+6
	WAhNR8CUrZU6cGnRrlN8QieJl/8Tkwkd8fT2nm94Vf9KlsNgUCfuLGrUhmMOnSEnYbdkKZpOYwV
	vCi4F0rvZpXoZnSVR3FiFtEjkJ+XV8UiPQjLHNDTGa5FITxm8wJZeFIPHJpAJcMjFQ8H/f+gQDp
	cANIBF3wuWpalA=
X-Received: by 2002:a17:90b:4b8b:b0:3b3:b9e4:e3ed with SMTP id 98e67ed59e1d1-3b41cb47a0cmr26659338a91.63.1795903424725;
        Sat, 28 Nov 2026 14:03:44 -0800 (PST)
X-Received: by 2002:a17:90b:4b8b:b0:3b3:b9e4:e3ed with SMTP id 98e67ed59e1d1-3b41cb47a0cmr26659315a91.63.1795903423940;
        Sat, 28 Nov 2026 14:03:43 -0800 (PST)
Received: from ip-172-31-25-255.us-west-2.compute.internal (ec2-35-83-207-173.us-west-2.compute.amazonaws.com. [35.83.207.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm47725800a91.7.2026.11.28.14.03.43
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 14:03:43 -0800 (PST)
From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH] fetch: Don't reuse the url data cached for a freed datastore
Date: Sat, 28 Nov 2026 22:03:33 +0000
Message-ID: <20261128220333.3995114-1-ricardo.salveti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: qvZY9WgOh9RyNoBP0qro7xQkuScvv4KL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX6F5Y6coMaek/
 2StRiYRir74T6CXP+DmvD5e1oY7UdXmcA24dCgjxNYualo3O0Qy5tiMoHqij+j3zo/++K/qoLkQ
 o4Qs/A1eXak8S6RDTM0V3CuWCF7SLer01NQZe5+Au9gu6W9Ye1BeDlqx/MeGDR2lrtlh8K7Sewd
 NIP4z3ixtqqF8chlT3L5ePIq7sQG/5sT0jVl7OXXFO6Jdlg7zDiMrhFAZZI6vhyFWCf/kUs4Xcy
 ldaM2qI8+DPRZeq0+RwMA1K9SRC+9MStF6jGBgIr0l/kWdXAicj9gqyDCT4sVQACuVVPaWOB4yX
 hPvwieTUg3mjpSy9b88eehIRxFe7cd5Aqyzgdhpyct+S6kM6eHZRB7m/H4rP1/rng/52KOquYpm
 JlPD98cjZ1V5e5VpA09WG7YBijMPNFdTaPEtq33ICxQ6miu1sm2cRTRGSByuCCqF/S/PoWwJF/k
 0Lh1QQQ4Mh1fsVJ1HZw==
X-Proofpoint-GUID: qvZY9WgOh9RyNoBP0qro7xQkuScvv4KL
X-Authority-Analysis: v=2.4 cv=VI5IDNPX c=1 sm=1 tr=0 ts=6b0b4fc2 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=P2/bgbqRawb6I1+7fxbs5g==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=NEAV23lmAAAA:8
 a=EUspDBNiAAAA:8 a=Q4-j1AaZAAAA:8 a=NeOlkyq4aSCmck8qHgEA:9
 a=1OuFwYUASf3TG4hYMiVC:22 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX62v8b/zpGB2T
 Eh22x2ZuoyCvR5Qjb+2vqmLWtXaQEKAXpIjSVQHRrDcTmIyZmMgWQU1UMBk2+eMCkPQYYH1Nh5U
 wnXo3dNWGCh8aYI1jFRAad4XeSt9dqs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-28_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 phishscore=0 bulkscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611280087
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sat, 28 Nov 2026 22:03:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20484
Content-Type: text/plain; charset="utf-8"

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
---
 lib/bb/fetch/__init__.py |  9 +++++++--
 lib/bb/tests/fetch.py    | 23 +++++++++++++++++++++++
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/lib/bb/fetch/__init__.py b/lib/bb/fetch/__init__.py
index 612336170..76e0778d1 100644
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
@@ -1863,7 +1864,11 @@ class Fetch(object):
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
@@ -1895,7 +1900,7 @@ class Fetch(object):
                         pass
 
         if key:
-            urldata_cache[key] = self.ud
+            urldata_cache[key] = (weakref.ref(d), self.ud)
 
     def localpath(self, url):
         if url not in self.urls:
diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
index 104ee1f68..23ec5ddc1 100644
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
2.43.0

