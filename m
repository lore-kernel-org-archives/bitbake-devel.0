Received: from drive300.trustyservers.com (drive300.trustyservers.com [64.118.86.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.174.1797534358044248046
 for <bitbake-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 11:05:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@beroset.com header.s=default header.b=Ti8VJ5dI;
 spf=softfail (domain: ieee.org, ip: 64.118.86.28, mailfrom: beroset@ieee.org)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=beroset.com
	; s=default; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject
	:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=gKm9lag34XAqQa4UvMe3AuSbZJQYPB15fkJ3QdTK73w=; b=Ti8VJ5dIQy82iWUQuwC2YB1Pgo
	m7wndrs782Nb+yraDTXL8KwIQTKJOQlKb5nh1O35dInCGZ3zvT7aUsq2p401e6+5JW/ogfW+sS8ZH
	WBZMvzviA3olTfU0DZgUFM66YldDlLscxRqEm3fwb220xUQCMlXRT643dAkzPm1kIW42Sc0BGO8OC
	P+JNAXi9lLHq7uSEZT9boaYwy673R26eQBQsmWgGI510Ghlyyb/rhe73yIRrIiTuwk1Adz0/P1P9E
	PvubSMA78JW6sK9pj2ho77B8SgLpbnZA6R/qOXPziH1NVsFYJymIDF8Zc9YlTlytTeLwojceeLkPv
	Cik/A9AQ==;
Received: from 104-185-76-86.lightspeed.rlghnc.sbcglobal.net ([104.185.76.86]:60988 helo=flash.attlocal.net)
	by drive300.trustyservers.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <beroset@ieee.org>)
	id 1xeGne-0000000Ebo0-1XVN;
	Thu, 17 Dec 2026 14:05:56 -0500
From: beroset@ieee.org
To: bitbake-devel@lists.openembedded.org
Cc: Ed Beroset <beroset@ieee.org>
Subject: [PATCH 1/2] toaster: start clock when build runs, not when queued
Date: Thu, 17 Dec 2026 14:04:57 -0500
Message-ID: <20261217190458.2090786-1-beroset@ieee.org>
X-Mailer: git-send-email 2.49.0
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
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20605
Content-Type: text/plain; charset="utf-8"

From: Ed Beroset <beroset@ieee.org>

Each build started from Toaster gets a Build object when queued.  When
the build runs, get_or_create_build_object() reuses that object but
only sets the start time for new objects (command line builds), so the
build's start time stays the time it was queued.  The duration Toaster
shows therefore includes all the time spent waiting in the queue; with
many builds queued at once, a build that restores everything from sstate
and runs a few tasks in minutes is shown as taking hours.

Set started_on on the reused object too, to the event time where there
is one, otherwise to now, as for new objects.

Add a test for a queued build to test_build_time.py.

Signed-off-by: Ed Beroset <beroset@ieee.org>
---
 lib/bb/ui/buildinfohelper.py                  |  6 +++--
 .../tests/buildinfohelper/test_build_time.py  | 26 ++++++++++++++++++-
 2 files changed, 29 insertions(+), 3 deletions(-)

diff --git a/lib/bb/ui/buildinfohelper.py b/lib/bb/ui/buildinfohelper.py
index 1e4c856e6..0b754587d 100644
--- a/lib/bb/ui/buildinfohelper.py
+++ b/lib/bb/ui/buildinfohelper.py
@@ -148,7 +148,7 @@ class ORMWrapper(object):
         """
         project_name: for command line builds, the project to put the build
         into (created if needed); None or empty for the default project
-        started_on: start time of a new Build object; defaults to now
+        started_on: start time of the build; defaults to now
         """
         project_name = project_name.strip() if project_name else None
         prj = None
@@ -171,9 +171,11 @@ class ORMWrapper(object):
             logger.debug("buildinfohelper: project is not specified, defaulting to %s" % prj)
 
         if buildrequest is not None:
-            # reuse existing Build object
+            # reuse existing Build object, created when the build was queued;
+            # the build itself starts now
             build = buildrequest.build
             build.project = prj
+            build.started_on = started_on or timezone.now()
             build.save()
         else:
             # create new Build object
diff --git a/lib/toaster/tests/buildinfohelper/test_build_time.py b/lib/toaster/tests/buildinfohelper/test_build_time.py
index 363eeeee3..14f4c431d 100644
--- a/lib/toaster/tests/buildinfohelper/test_build_time.py
+++ b/lib/toaster/tests/buildinfohelper/test_build_time.py
@@ -17,7 +17,8 @@ from django.test import TransactionTestCase
 
 from bb.ui.buildinfohelper import BuildInfoHelper
 from bb.ui.eventreplay import EventPlayer
-from orm.models import Build
+from bldcontrol.models import BuildEnvironment, BuildRequest
+from orm.models import Build, Project
 
 START = 1700000000.5
 END = 1700001500.25
@@ -60,3 +61,26 @@ class BuildTimeTests(TransactionTestCase):
         self.helper.update_event_time(bb.event.BuildStarted('build', []))
         self.helper.store_started_build()
         self.assertGreaterEqual(Build.objects.get().started_on, before)
+
+    def test_queued_build_starts_when_it_runs(self):
+        """A build started from Toaster gets its Build object when it is
+        queued; its start time is when it runs, not when it was queued"""
+        project = Project.objects.create(name='queued')
+        queued = Build.objects.create(project=project,
+                                      started_on=utc(START - 9 * 3600),
+                                      completed_on=utc(START - 9 * 3600))
+        env = BuildEnvironment.objects.create(betype=0)
+        request = BuildRequest.objects.create(project=project, build=queued,
+                                              environment=env,
+                                              state=BuildRequest.REQ_INPROGRESS)
+        self.helper.brbe = '%d:%d' % (request.pk, env.pk)
+
+        record = logging.LogRecord('BitBake', logging.INFO, '', 0, 'msg',
+                                   None, None)
+        record.created = START
+        self.helper.update_event_time(record)
+        self.helper.store_started_build()
+
+        build = Build.objects.get()
+        self.assertEqual(build.pk, queued.pk)
+        self.assertEqual(build.started_on, utc(START))
