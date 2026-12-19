Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17305.1797696442305533269
 for <bitbake-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 08:07:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=TqTHoLI5;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.41, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1117781f8f.3
        for <bitbake-devel@lists.openembedded.org>; Sat, 19 Dec 2026 08:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797696441; x=1798301241; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S+sZiCNt6/Euybzo8Z4RVruxzy0APu/mcIAlAQS8Cro=;
        b=TqTHoLI5JWPJGG5AIp1NZL3kgbp4jzCk4xXSCATMga6GDWMD73Gr/l4B6G00xzwyyy
         3jWfUlSenxP7NrbYmtCNwrm07f/9agIFSX2n5hL9NbPQAPDtvnIJU7hL/dQH5Fba3sLN
         alI7y9pXlY7+pzkes7AIlwpLX2n3V3ibF51Gc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696441; x=1798301241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=S+sZiCNt6/Euybzo8Z4RVruxzy0APu/mcIAlAQS8Cro=;
        b=b5qS4LCQHjIApE14okCG6l4KP1mAQWAge0yQ1ClCowEANUdtMcN3yEbO79lOjhv6UA
         N64RmNnwjx2y21jvJkcgrSU3SzbqC27TQJU1wZTr/ICcVkvofFfXt+ab9VGvF6Mzo+p5
         8cCg7KlrB12zT3kIULzu1kkrn1KmUHDNBgBOJ0uVsDPKxqrr+FrXNcGczg80EU64Aq4/
         bXo5Nx0NxQ+64SDFR2JdzjczFKnMIBiUGlPDhHtIceu0j1G3aJlz/+8h4ZVS0jy/0M/q
         Yqo0eRqnppTgyG400BPqPDQ2G/o0FUJp6Vj+YDIQpXg+jn4GhuzYIu3djtXPO9CHeH7n
         EJqw==
X-Gm-Message-State: AB4q+uHKZzi92CSuWXIRO9b+zRZk4BNOYZSYYJDWPhs8/QYREb4MXjjc
	nFAymJqwO6i+ktutt5V302YDlWv1ERbO5i/dyjeOSc7UTTMit+n+atnIDbUefXRG2fM1cwEwigs
	/0xor/To=
X-Gm-Gg: AZFdTZfeOLlKpt2ogr3bM2cLUiihqLijWApauYJHlumbDwFbuWCVu07XEpOCdA03twv
	oHNqYksQ6LDGWEQj4I2D2r3iw/Fg2Czbxwvxz8S60fNt4tP07Cm0LahAgtMQZq4T5rPnqgnUwdO
	xDS3uLuWcpVjqIRQNGngS9lGeB0EY60jGzimF3bz4JW/j5yeF8v9AqqlFZ44zNM7JdE4J7fSpgl
	Hoo+FeXwjlH5zC9ZUbkUGBuKa2DWfx4fVrR9kNx+EEQ5PFr6iJdUly9F+1LxBOsPCg9bMJbkrhk
	Ca6TE/92PrDnE34qK9oWrzTD3qnCCNGMmaxX2bYokRFUUEv72YEOSrLh0WPs8w7ZR4OlBPTZ4V4
	vXdMhvQQmUpmj3PuitRtDNt1I991HI+QdwSt1BTroKMbv7ur1Y0tTeDzAHkaggfSAsVrOkLHG8r
	bbsewM+p76XDh8G1qJlzTTBkFul4vHsDZm0Bb5JUJnDiphb+KItrOLEoIgzUPN83kTyjf93IJ6c
	Bee62PQMB/pSWogW6LPwPtsU7rXc50QvHSkiAnkZgQF8/i4/RrHQdav8UaAXjza+C+lH6eFnIxO
	wfr1artkwqOPN0Qv+ddkLwBdAG/JJr82foIEj3ZW625H88NvtZQ0mECG2NzvKfjuT5zBfIBUPbr
	N7AA=
X-Received: by 2002:a05:600c:19c9:b0:4bd:9417:6a0 with SMTP id 5b1f17b1804b1-4bdb2556cf5mr35584585e9.20.1797696440708;
        Sat, 19 Dec 2026 08:07:20 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:aa24:2824:70de:decf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm81110335e9.5.2026.12.19.08.07.19
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:07:19 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 7/7] runqueue: Optimize worker polling
Date: Sat, 19 Dec 2026 16:07:12 +0000
Message-ID: <20261219160712.4115535-7-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219160712.4115535-1-richard.purdie@linuxfoundation.org>
References: <20261219160712.4115535-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sat, 19 Dec 2026 16:07:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20631
Content-Type: text/plain; charset="utf-8"

Currently the workers are being polled too frequently as each read() call
polls each worker. Move that polling outside the read looping.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 lib/bb/runqueue.py | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/lib/bb/runqueue.py b/lib/bb/runqueue.py
index b2cfdb552cd..5c99bf49500 100644
--- a/lib/bb/runqueue.py
+++ b/lib/bb/runqueue.py
@@ -1460,6 +1460,15 @@ class RunQueue:
         if not mc in self.fakeworker:
             self.fakeworker[mc] = self._start_worker(mc, True, rqexec)
 
+    def poll_workers(self):
+        # Check whether the workers have exitted and error/exit if so
+        for workers, name in [(self.worker, "Worker"), (self.fakeworker, "Fakeroot")]:
+            for worker in workers.values():
+                worker.process.poll()
+                if worker.process.returncode is not None and not self.teardown:
+                    bb.error("%s process (%s) exited unexpectedly (%s), shutting down..." % (name, worker.process.pid, str(worker.process.returncode)))
+                    self.finish_runqueue(True)
+
     def teardown_workers(self):
         self.teardown = True
         for mc in self.worker:
@@ -1470,6 +1479,7 @@ class RunQueue:
         self.fakeworker = {}
 
     def read_workers(self):
+        self.poll_workers()
         for mc in self.worker:
             self.worker[mc].pipe.read()
         for mc in self.fakeworker:
@@ -3356,13 +3366,6 @@ class runQueuePipe():
         self.fakerootlogs = fakerootlogs
 
     def read(self):
-        for workers, name in [(self.rq.worker, "Worker"), (self.rq.fakeworker, "Fakeroot")]:
-            for worker in workers.values():
-                worker.process.poll()
-                if worker.process.returncode is not None and not self.rq.teardown:
-                    bb.error("%s process (%s) exited unexpectedly (%s), shutting down..." % (name, worker.process.pid, str(worker.process.returncode)))
-                    self.rq.finish_runqueue(True)
-
         start = len(self.queue)
         try:
             self.queue.extend(self.input.read(512 * 1024) or b"")
