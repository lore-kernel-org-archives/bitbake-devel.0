Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17303.1797696438759143034
 for <bitbake-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 08:07:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=FAtjoHTl;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.42, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so11009925e9.1
        for <bitbake-devel@lists.openembedded.org>; Sat, 19 Dec 2026 08:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797696437; x=1798301237; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tDh33EdLWJyaORhEDrl1JXzv1ql+eHQfsvT/+iFdt30=;
        b=FAtjoHTlPJb2DXbbYI5dfKz9pYuSFWyzZymQ39P9juhf8qfdM3z1K1MCJR54qxf+fX
         oH+Oasux7bHzo5CuyJWmnYS1LyRs/DDZbhNcVu+g6+6RL+Qp1lVDer0jiRrrlfhXtp6o
         VLr+U/xhhQSeFVTGZijZPPEpYEVH6XdwuuLNY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696437; x=1798301237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tDh33EdLWJyaORhEDrl1JXzv1ql+eHQfsvT/+iFdt30=;
        b=f8RiHbs8T8Eu3SPCJam7T3RdNQJ1eo45lT0tY7Z059feEgtuZz0jS/XFGFnrq5Pv1t
         /74CEeq2dFn24gwKXFmdebfsusmOPvcIwZWf9IQLhpTye4l6SM/G2wG3h5RBswxvUYcg
         7pB0sJoiSHfKb19egJiVQAYg5fEgLMziWBLf4Aylq2/qKGkiH+MHJxm02AW69QPufYWB
         hVrlf3pks9k26JkJv5fR0Sp36NCwo6KmPQSCvPUxox5NKQ0XdROW8lN6Edjb/Ew6uzyc
         2ycCBXZe9tctdGObdtJCXo0iJNJdCOYBhj3HtYubITq9GUeqZIkRYS7YryLKZ1meclXQ
         kk+w==
X-Gm-Message-State: AB4q+uEehr3PjvJy6nGYnmEwhIcbW69+KiXwuTn15s/7FsFf8kY95GLB
	lJNw/+jrJdNYK6dWetAWNOSVadml/CmNP+hG1YoSb/+7hkgFvZXSiLZdjTAZhwikxVLu9DHsr1R
	lWXFUnW4=
X-Gm-Gg: AZFdTZd5mcWc453DJY6t/gaDslx+ub+jgMlyz2jgKMLCux+O6dicAV+4F8nTLbvDP8G
	/q9ZjiLNusaDCezdZPAXysyexNGpGdWxJUsP6eO61+AHEmkrbnF1BvGuoxmxkI3EcW5DoUQ+h0r
	EEWa4Tdc3zEOe6ZfVQZ5D4WqfFOrYu6T2C3dL6vb2YDeq6u7uiV0Pac5Gk4JPOYlNqVhGWSTeW5
	JfoXcrPHZWWpOCZP2GexJuh6SdGVlACMA5MjZGw/SEwLU4W1d1OCdiQZ+hFp8q4apLKqaIhWAoP
	LUauZnUR6qPlc/K2Eh5Xw1VAvuDmCREbLIgnlOSfJvNQE2adfVUxe6QpwpL+NQL9U+CatNcE9R/
	IbSNU1iCLZ61BndbFnXyUExgU8wt7oYG6KHIDgUsRuJC1fZD9WMDj8Cp9mRp4PpI6pzsA5t6n7/
	Ux4LsqYria2wLta3rouHuULdk8IvKDgN1AhopqU3hynV09g3lU0syN4X+ZXkWAJnjCV8zkCmLj5
	2Dcn6vYuAmNrcw/iuCj8IMn3QCLLtYObpUvSEOUPYXvjFH3Akn5QyjrcgKLQYjFnWG6E1Fdmxgx
	K/7LvvG+nC1eA+SkKF2nKuLIa4l3Q5ROKhmMtyB9Pz3vDa0sVKQ8sJTv7f3k3HcYMlm7GVrJOze
	PFsJVlODo4pBireOYvzDCVQDK
X-Received: by 2002:a05:600c:5248:b0:4bd:999d:9a99 with SMTP id 5b1f17b1804b1-4bdb2575f87mr39444685e9.8.1797696437323;
        Sat, 19 Dec 2026 08:07:17 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:aa24:2824:70de:decf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm81110335e9.5.2026.12.19.08.07.16
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:07:16 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 5/7] runqueue: Tweak build_taskdepdata for performance
Date: Sat, 19 Dec 2026 16:07:10 +0000
Message-ID: <20261219160712.4115535-5-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219160712.4115535-1-richard.purdie@linuxfoundation.org>
References: <20261219160712.4115535-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sat, 19 Dec 2026 16:07:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20629
Content-Type: text/plain; charset="utf-8"

Remove the extra data copies and use sets to move the data
around which doubles the performance of the funciton.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 lib/bb/runqueue.py | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/lib/bb/runqueue.py b/lib/bb/runqueue.py
index 929e5e1282a..3b7b87ebc47 100644
--- a/lib/bb/runqueue.py
+++ b/lib/bb/runqueue.py
@@ -2523,16 +2523,16 @@ class RunQueueExecute:
     def build_taskdepdata(self, task):
         taskdepdata = {}
         mc = mc_from_tid(task)
-        next = self.rqdata.runtaskentries[task].depends.copy()
+        next = self.filtermcdeps(task, mc, self.rqdata.runtaskentries[task].depends)
         next.add(task)
-        next = self.filtermcdeps(task, mc, next)
+        seen = set()
         while next:
-            additional = []
-            for revdep in next:
-                taskdepdata[revdep] = self.taskdepdata_cache[revdep]
-                for revdep2 in self.taskdepdata_cache[revdep].deps:
-                    if revdep2 not in taskdepdata:
-                        additional.append(revdep2)
+            additional = set()
+            for tid in next:
+                entry = self.taskdepdata_cache[tid]
+                taskdepdata[tid] = entry
+                seen.add(tid)
+                additional.update(entry.deps - seen)
             next = additional
 
         #bb.note("Task %s: " % task + str(taskdepdata).replace("], ", "],\n"))
