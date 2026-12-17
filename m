Received: from drive300.trustyservers.com (drive300.trustyservers.com [64.118.86.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.176.1797534360271744680
 for <bitbake-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 11:06:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@beroset.com header.s=default header.b=dULl1ZaO;
 spf=softfail (domain: ieee.org, ip: 64.118.86.28, mailfrom: beroset@ieee.org)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=beroset.com
	; s=default; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=zKFZD2X35z5KmwCDwb/k0KYRenQC4QC45GynHGBBc00=; b=dULl1ZaO5Xv/Dr9QIOk++8w877
	Uc478aCmjte0/HBMsoxSG8JuyS1De9cGXBYT1YmFuueXKQgBFMrv9ex0Ist9jU2TNsLfLsIhOsLzL
	UAq8VXi6849Jgtg4yYr+WUcN7HVhVtblRva3wlUBzAUaMgwMFInTVea9Fj8oZft1uUTEM51welwS9
	i1Q+NhDLsigRhl+jSKFQqryZF6SYc/401Rnbu460/0TyR/D/l1jzJbLnZ3gMj49FXK+SmLIXpEDYY
	BWo3MppWLOyNLBZ/KFGz9DhWh81GcTy4/vxoBVNM9veQQTEexTiDUg/BsAF8VUMtQmqumsLmajdNM
	6iuMJ4lw==;
Received: from 104-185-76-86.lightspeed.rlghnc.sbcglobal.net ([104.185.76.86]:60988 helo=flash.attlocal.net)
	by drive300.trustyservers.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <beroset@ieee.org>)
	id 1xeGng-0000000Ebo0-3fOT;
	Thu, 17 Dec 2026 14:05:59 -0500
From: beroset@ieee.org
To: bitbake-devel@lists.openembedded.org
Cc: Ed Beroset <beroset@ieee.org>
Subject: [PATCH 2/2] toaster: show how long a build waited in the queue
Date: Thu, 17 Dec 2026 14:04:58 -0500
Message-ID: <20261217190458.2090786-2-beroset@ieee.org>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261217190458.2090786-1-beroset@ieee.org>
References: <20261217190458.2090786-1-beroset@ieee.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - drive300.trustyservers.com
X-AntiAbuse: Original Domain - lists.openembedded.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - ieee.org
X-Get-Message-Sender-Via: drive300.trustyservers.com: authenticated_id: eddieieee@beroset.com
X-Authenticated-Sender: drive300.trustyservers.com: eddieieee@beroset.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Thu, 17 Dec 2026 19:06:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20606
Content-Type: text/plain; charset="utf-8"

From: Ed Beroset <beroset@ieee.org>

Toaster build can wait in the queue for a long time before running
as when many builds are queued at once.  The build dashboard only
shows the build time, from start to finish, so there is no way to
see that wait.

The time a build was queued is already recorded in its BuildRequest
(created).  Show the time from that to the start of the build next to
the build time on the build dashboard:

  Build time: 00:03:00 (after 09:00:00 in the queue)

Nothing is shown for builds that weren't queued, such as command line
builds, or that didn't wait.

Signed-off-by: Ed Beroset <beroset@ieee.org>
---
 lib/toaster/tests/views/test_queue_time.py    | 55 +++++++++++++++++++
 .../toastergui/templates/builddashboard.html  |  5 ++
 .../toastergui/templatetags/projecttags.py    |  8 +++
 3 files changed, 68 insertions(+)
 create mode 100644 lib/toaster/tests/views/test_queue_time.py

diff --git a/lib/toaster/tests/views/test_queue_time.py b/lib/toaster/tests/views/test_queue_time.py
new file mode 100644
index 000000000..814ce4c5e
--- /dev/null
+++ b/lib/toaster/tests/views/test_queue_time.py
@@ -0,0 +1,55 @@
+#! /usr/bin/env python3
+#
+# BitBake Toaster Implementation
+#
+# SPDX-License-Identifier: GPL-2.0-only
+#
+
+"""The time a build waited in the queue, on the build dashboard."""
+
+from datetime import timedelta
+
+from django.test import SimpleTestCase
+
+from bldcontrol.models import BuildEnvironment, BuildRequest
+from toastergui.templatetags.projecttags import secondsbetween
+from tests.views.test_nobuild import ProjectPagesBase
+
+
+class SecondsBetweenTests(SimpleTestCase):
+
+    def test_seconds_between(self):
+        start = self._time()
+        self.assertEqual(secondsbetween(start, start + timedelta(hours=9)),
+                         9 * 3600)
+
+    def test_never_negative(self):
+        start = self._time()
+        self.assertEqual(secondsbetween(start, start - timedelta(minutes=1)), 0)
+
+    def test_missing_time(self):
+        self.assertEqual(secondsbetween(None, self._time()), 0)
+        self.assertEqual(secondsbetween(self._time(), None), 0)
+
+    @staticmethod
+    def _time():
+        from django.utils import timezone
+        return timezone.now()
+
+
+class QueueTimeTests(ProjectPagesBase):
+
+    def test_queued_build_shows_wait(self):
+        env = BuildEnvironment.objects.create(betype=0)
+        request = BuildRequest.objects.create(
+            project=self.project, build=self.build, environment=env,
+            state=BuildRequest.REQ_COMPLETED)
+        BuildRequest.objects.filter(pk=request.pk).update(
+            created=self.build.started_on - timedelta(hours=9))
+        response = self.client.get(self.build_url)
+        self.assertContains(response, '(after 09:00:00 in the queue)')
+
+    def test_command_line_build_shows_no_wait(self):
+        response = self.client.get(self.build_url)
+        self.assertContains(response, 'Build time:')
+        self.assertNotContains(response, 'in the queue')
diff --git a/lib/toaster/toastergui/templates/builddashboard.html b/lib/toaster/toastergui/templates/builddashboard.html
index 02a29816a..4543873e5 100644
--- a/lib/toaster/toastergui/templates/builddashboard.html
+++ b/lib/toaster/toastergui/templates/builddashboard.html
@@ -45,6 +45,11 @@
             {{ build.timespent_seconds|sectohms }}
           {% endif %}
         </span>
+        {% with request=build.get_buildrequest %}{% if request %}
+          {% with wait=request.created|secondsbetween:build.started_on %}{% if wait %}
+            <span class="text-muted">(after {{ wait|sectohms }} in the queue)</span>
+          {% endif %}{% endwith %}
+        {% endif %}{% endwith %}
       </span>
 
 		{%endif%}
diff --git a/lib/toaster/toastergui/templatetags/projecttags.py b/lib/toaster/toastergui/templatetags/projecttags.py
index aee9bbcd1..04545b70f 100644
--- a/lib/toaster/toastergui/templatetags/projecttags.py
+++ b/lib/toaster/toastergui/templatetags/projecttags.py
@@ -30,6 +30,14 @@ def sectohms(time):
     hours = int(tdsec / 3600)
     return "%02d:%02d:%02d" % (hours, int((tdsec - (hours * 3600))/ 60), int(tdsec) % 60)
 
+@register.filter(name = 'secondsbetween')
+def secondsbetween(start, end):
+    """Seconds from datetime start to datetime end; 0 if either is missing"""
+    try:
+        return max((end - start).total_seconds(), 0)
+    except TypeError:
+        return 0
+
 
 @register.filter(name = 'get_tasks')
 def get_tasks(queryset):
