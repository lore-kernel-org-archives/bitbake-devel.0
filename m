Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17542.1797696436891697645
 for <bitbake-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 08:07:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=F4GrLW7X;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.50, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so26927465e9.1
        for <bitbake-devel@lists.openembedded.org>; Sat, 19 Dec 2026 08:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797696435; x=1798301235; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/oZwh1eY4losWNnVDb9TNblph2YPwXz7hQ+CKib41A8=;
        b=F4GrLW7XY8hHmhXqNj51EilaaveAEJBabAFrcVA3ARQo6vI+1r4hxfHt6RqGfi+eev
         7JlU3Vhy8Wc+QZQIBS9XqC67tyViB02weOJcYH7TDus708TNPWzr+MDBM9+5eGjzKBaY
         uESBiH489FKnJJXCoJMxpSvbTapKIbTS13rQU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696435; x=1798301235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/oZwh1eY4losWNnVDb9TNblph2YPwXz7hQ+CKib41A8=;
        b=L2CIP9b99kuQVhzr1boO3EPoPZbbh1hYz+eKcDeq3ldRoHFCdKBw4GSStm+RAIo6+Z
         ZfV0Rh+rtZQ9nsC7vvrT4OcJLQzmXMpHfVz103SZeb0pr+Myp9yrDZ/16NP2cjemwJ7e
         Byf82EaOMDFRiCnBDis7EfU3ec8/7YbzWAe+3vsiTYR4LGcPS+5+tmd14cqt5nmvsoF8
         67M3QvvSMm0/56jYoA/ehRZpoYDjsHPE8e3YgevySf4T7w9y+i/SouyhEdkG+yTy6oa4
         PYHkfUaonugehmhu7oxae9nKy0ff3T61KRUJwq9/ZVfw2hJw1vRDwMn2Li5EtcWsq7ZA
         Q7jw==
X-Gm-Message-State: AB4q+uEqa8sbjuCUIlFMOg3WwSpaDn5iaPBAr6qM0vEhf3bVEyzXH6Xh
	E5CDvcc1sriKZ6a/dFXbBUwAPzm+OmLdNVkIdocTlcZ/LoI9JL0zF6MIlK973T3M6ij3IYGuQnf
	sj8ZfLxk=
X-Gm-Gg: AZFdTZe6QwtVIK/0dEfgS+sCwsnAseoZM8o8aUAQAp6JMU7i2nFg0laJwvnaj5vF1da
	QMebxm2Fm4CcvRucwlW/d9WWNcO7zypWCVAmaDsNGzQFARpIpN6eilDUjoaAq8hB41BvErSKd9/
	3YqemOZkssjqrZhxmX9bORdYDd2nPoZlmJaN7b6oqzgIJQyGr8oqfoP3cbaeCzwVz3GPBX+6/m/
	9fEaFZucakgVGiwFg0/dP4ewEjscuiHz8z5Y+6IZyXH8rPXmBrNMWJjXrtgxZeOHXGICasktBL0
	kCz5XwZBTdQfVUkv9R4aAfzYVRqal4zimBMF/pYJ2jpNIzDnaVrHKAHdVvw34x51/uuLltn/EFs
	cVFntDpxPvaO4hIPPo1Nw7n/ei8RLIRwicsfpRtWaBMEAoY5JF9elu/hQdPt6d3/2stfyMp5/2y
	ZYbmLuwiDgcbwbdiu+WCTp+JEbwJZiGW8PsyDLmEb8QOyxEUKjsVCdNidqDbRAxhc/BR/qhFH/g
	2VQxXKxhsOKz+eVDp1xyFeXFTyI0qEo5XlFIMX4lYwGCI5Cj9rTOgMW1CM57jOpDAALmST6DmLn
	FBgcYln5NTfkXRIF/1EfrxgeOw4+aOSILFp2eX38WBvgcj8FjxGyGOOuOudCCZAttA/IDDqk81B
	L+d8=
X-Received: by 2002:a05:600c:8b17:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bdb2575384mr37041165e9.33.1797696435399;
        Sat, 19 Dec 2026 08:07:15 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:aa24:2824:70de:decf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm81110335e9.5.2026.12.19.08.07.14
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:07:14 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 3/7] runqueue: Move taskdepdata_cache handling to migration code
Date: Sat, 19 Dec 2026 16:07:08 +0000
Message-ID: <20261219160712.4115535-3-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219160712.4115535-1-richard.purdie@linuxfoundation.org>
References: <20261219160712.4115535-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sat, 19 Dec 2026 16:07:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20627
Content-Type: text/plain; charset="utf-8"

Rather than updating the unihash in the taskdepdata_cache code, handle
it in the migration code which is where unihash is changed.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 lib/bb/runqueue.py | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/bb/runqueue.py b/lib/bb/runqueue.py
index 62e23f2722c..72a6bdd62c6 100644
--- a/lib/bb/runqueue.py
+++ b/lib/bb/runqueue.py
@@ -2529,7 +2529,6 @@ class RunQueueExecute:
         while next:
             additional = []
             for revdep in next:
-                self.taskdepdata_cache[revdep].unihash = self.rqdata.runtaskentries[revdep].unihash
                 taskdepdata[revdep] = self.taskdepdata_cache[revdep]
                 for revdep2 in self.taskdepdata_cache[revdep].deps:
                     if revdep2 not in taskdepdata:
@@ -2674,6 +2673,12 @@ class RunQueueExecute:
         if (endtime-starttime > 60):
             hashequiv_logger.verbose("Rehash loop took more than 60s: %s" % (endtime-starttime))
 
+        # Need to keep self.taskdepdata_cache (BB_TASKDEPDATA) in sync
+        for tid in toprocess | changed:
+            entry = self.taskdepdata_cache.get(tid)
+            if entry:
+                entry.unihash = self.rqdata.runtaskentries[tid].unihash
+
         if changed:
             for mc in self.rq.worker:
                 RunQueue.send_pickled_data(self.rq.worker[mc].process, bb.parse.siggen.get_taskhashes(), "newtaskhashes")
