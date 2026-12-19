Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17304.1797696440800234102
 for <bitbake-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 08:07:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=bGmZDskk;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.43, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so25388875e9.2
        for <bitbake-devel@lists.openembedded.org>; Sat, 19 Dec 2026 08:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797696439; x=1798301239; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hK1uq+oDrV/miMnelaRA5tfRidCU+hX0swClhkKfMjw=;
        b=bGmZDskkZAc+uwSe+oRC5S7vnpWaHOXEySH0Q+OcqEGYYqSq9sTKgHIxX26j6YQQ8h
         TDdI7bP75PPLNnDIz1oARTJDXBxV8NED6TpnVauQ0OubYqFfGYcgDch1q1PziaXDaYhQ
         sKGIOIMnzuKOdr8rvGaaHB4ZkW9frZOAv8zfU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696439; x=1798301239;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hK1uq+oDrV/miMnelaRA5tfRidCU+hX0swClhkKfMjw=;
        b=r5Hp/LKyxHoZXozA4dAzbY+uxpBXUZSQWmciPoOXGQK9mtr3RCbxwhlQ7t0l8YUdOj
         Vnz0Rr3/S+o73eiawkH4tEnuGdMCCAd+xMUJEJBtSLbHbGg4UDDWlW0oxUj19FA2EkOX
         J/Q3hszM+VPiyI4D3OJPKGIDqKeO0+qkNIlEb1C8dVF8aT3aFXbN9WFaSAi9gaNWJILg
         2AryjqiSizUJn0PxiSpUXOkDJTOlVKnbALvvEqF1TGU9EogXJGpPNu7tYBVKAAN+Af6M
         qslBwKy3RyQ+JYBUcgdiW7Jrry4Kkq6Wa/V5vPlsKA9GjB4Qo6tVwj8S0a6UJcUdVGzM
         BVVA==
X-Gm-Message-State: AB4q+uFDWHweUEJOmmVJCMKE54LUCI6icegnRrqfV8wQtVSleHx4b5U9
	fgGrWI6WoXGzBC3IF/QyVfKYAwX4+P424xE6jE/I17KDOTGR0TfZ8VZvX5YBMNP2V2frZwyb1xB
	DlzK1OUI=
X-Gm-Gg: AZFdTZdx2ZQ+Ee1VBz0ziOTYdtWHf+P/AifrKzcqT1RQtGRYTnoTApbRv0Snl3Pev3l
	97g92Wk+yemhQeel9NhAXkQMkRUaODiPYV2qFkmjMjVuR+PpSpWZ5/cY3i/8EqDJBOnMlV0ag9S
	cxLIkoq4O93p33fC9QwX6p5+6IALWc+WkLpBDNzuA/m6br67l77FTTWzVWgEzdXts3THGxbFaqf
	Kd2blcbr7f/lJhwhCKsKYDOReIvi5KZ2ohPNPHIji/bi3nmq0KR8yA76/t7I6AsgrnnTOy+gJaI
	12Wd0Zug9Z1T8xtTFkpK10CBzEtGQDJGZxC6vzKvF6tZOOVfsbbS6WgNWj0GTsu8PWGGja316mR
	V6+vP8oc0FCWqnsuvywW9VR/oQ3qUZOyjBIAd2ylVwEx94Wh1YseSoiffy2P6ItUDzXljD7cXOm
	wviw5l/G5ny9R/ZlX99oFLRHaesvfSMpcab6bv0aj95MEz3Pm1gLlfJ/Kskn+ncWFiUwKZ7S0Ko
	GWPqrpdlaLfq/mP0At3sPOIdrm8xdmEAzkiPlYcnqABDYJAxuEFP03KyJfc2APpNj0D417uvIDJ
	MbA7hgZR2uFlZmh8AuEoi/utPYYHLoaVC2OzdFe+QmjE3LKjkAJ0BTrTAAGBOTdMtvuSGjXrZxC
	T0NQ=
X-Received: by 2002:a05:600c:c165:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bdb2568101mr33521505e9.20.1797696439315;
        Sat, 19 Dec 2026 08:07:19 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:aa24:2824:70de:decf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm81110335e9.5.2026.12.19.08.07.17
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:07:17 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 6/7] runqueue/bitbake-worker: Send the configuration data last
Date: Sat, 19 Dec 2026 16:07:11 +0000
Message-ID: <20261219160712.4115535-6-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219160712.4115535-1-richard.purdie@linuxfoundation.org>
References: <20261219160712.4115535-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sat, 19 Dec 2026 16:07:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20630
Content-Type: text/plain; charset="utf-8"

The configuration data triggers a base config parse in the worker which
is slow. Send all the other data first so the workers can be starting
up and the cooker can move on to other things whilst they do it.

To make that work, some misplaced looking config needs to be
tweaked in the worker.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 bin/bitbake-worker | 8 ++++----
 lib/bb/runqueue.py | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/bin/bitbake-worker b/bin/bitbake-worker
index 6af030b96d9..b54dfaef470 100755
--- a/bin/bitbake-worker
+++ b/bin/bitbake-worker
@@ -487,6 +487,10 @@ class BitbakeWorker(object):
         self.databuilder = bb.cookerdata.CookerDataBuilder(self.cookercfg, worker=True)
         self.databuilder.parseBaseConfiguration(worker=True)
         self.data = self.databuilder.data
+        for mc in self.databuilder.mcdata:
+            self.databuilder.mcdata[mc].setVar("PRSERV_HOST", self.workerdata["prhost"])
+            self.databuilder.mcdata[mc].setVar("BB_HASHSERVE", self.workerdata["hashservaddr"])
+            self.databuilder.mcdata[mc].setVar("__bbclasstype", "recipe")
 
     def handle_extraconfigdata(self, data):
         self.extraconfigdata = pickle.loads(data)
@@ -497,10 +501,6 @@ class BitbakeWorker(object):
         bb.build.verboseStdoutLogging = self.workerdata["build_verbose_stdout"]
         bb.msg.loggerDefaultLogLevel = self.workerdata["logdefaultlevel"]
         bb.msg.loggerDefaultDomains = self.workerdata["logdefaultdomain"]
-        for mc in self.databuilder.mcdata:
-            self.databuilder.mcdata[mc].setVar("PRSERV_HOST", self.workerdata["prhost"])
-            self.databuilder.mcdata[mc].setVar("BB_HASHSERVE", self.workerdata["hashservaddr"])
-            self.databuilder.mcdata[mc].setVar("__bbclasstype", "recipe")
 
     def handle_newtaskhashes(self, data):
         self.workerdata["newhashes"] = pickle.loads(data)
diff --git a/lib/bb/runqueue.py b/lib/bb/runqueue.py
index 3b7b87ebc47..b2cfdb552cd 100644
--- a/lib/bb/runqueue.py
+++ b/lib/bb/runqueue.py
@@ -1425,9 +1425,9 @@ class RunQueue:
             "umask" : self.cfgData.getVar("BB_DEFAULT_UMASK"),
         }
 
-        RunQueue.send_pickled_data(worker, self.cooker.configuration, "cookerconfig")
         RunQueue.send_pickled_data(worker, self.cooker.extraconfigdata, "extraconfigdata")
         RunQueue.send_pickled_data(worker, workerdata, "workerdata")
+        RunQueue.send_pickled_data(worker, self.cooker.configuration, "cookerconfig")
         worker.stdin.flush()
 
         return RunQueueWorker(worker, workerpipe)
