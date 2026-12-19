Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17302.1797696438111889696
 for <bitbake-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 08:07:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=HY83NBCm;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.41, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd84544573so22039715e9.0
        for <bitbake-devel@lists.openembedded.org>; Sat, 19 Dec 2026 08:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797696437; x=1798301237; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=klOLJscaP6TVYlGj9pIKNyT/7ekKFQpf8ArV9ZplEhE=;
        b=HY83NBCmUEpoXuaHQUpyJGVgBQRGFN3tWCnoW0p/IH4X8tA5OztrC1SUdQutBGzivZ
         u3BbfgaZX8O5K0YQim8DHp6FWZ8QhkHhK3gDfmvX6fNySCSihCqIz7CkTilE/4UEqY34
         U8Kvtt3Gm7cmAJI/xj27PibIkgsKO5oE+mgR0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696437; x=1798301237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=klOLJscaP6TVYlGj9pIKNyT/7ekKFQpf8ArV9ZplEhE=;
        b=Rve42kTkxvwxP7oVQjXQ2bY/jaNe7yrc1v7q4hkPmLVh4t10fqDVRm2eHUfMZuC1pn
         tNYNBS4rHyrCnF7iP+hz8MsQ7iaXUCf3Uk9nQ82IQBpEMT871GZ4/N963VTyykRiGi67
         gHHb/QJ7ruCMz8+lyP9W8CxTAoRgQFi5UAOKpHUMS9VAs5nS2gzS0XNKStBU+YHpYhBZ
         7DhZ/vIff2aYUPH1HufSduemJeUcp5mDIUSDmgJg/dfXzXwgy++wStG5WozeAkt/8xbx
         zr4jeaZGXJl9zglvZzggxCn+8PaChQZctF3p4lX/iVgoyu2DW6+YnfEJujMC2Vco2UFh
         +VJA==
X-Gm-Message-State: AB4q+uHN972QLppZoYVSCc7jo1YlNzsSH3EKAFKHTCB2k7eAGj6GHjEa
	nbwDYBf4aVqvXnDwYEUMLJbkLSQ8WE9RRO0roeVMLygWOLfzNBictsRpa/qzxaBf6MZnQQLFQ2s
	NtiITWr4=
X-Gm-Gg: AZFdTZekLTUO4p/m8EiChmZyDQaZcww7m3H+1llT6x4YzrMBMKA3fSZuMsaeWrrnOnh
	6orSk3jYXihNWZ9hcZcuFIfENuNpKDPxySgPf1t9MJ68duvJNNSg4V7CO4/g3AnysY6he3blZmS
	9HwJJV82FyJL4lW24S3ShJZruvKV5Xz07xzKkPyq4mwpPR9Gvaf8MGLRPdqk49v0O8YMIT4r1Rn
	0q0YkY09ASMSPE0T0hKC/p070rBYDD+CDD724h7Gf+9TiUSUYv0vbK1RqTI2HlW8OSb5u+wmiPu
	CXo0frfPOcvsfJ35qEBHulgpy7A3Ki7MkHAm72gBOi+BEP5e/aQvXk7amqbN39nAlrVY2H/vEz7
	kAIY/PUqm/EpHmHqaC0br2Aa8sDZIKkZkW81yMJm3c554apmXbSvzbXQqTyKAYdoyb9KgHI4gQn
	H6Me0JFzh7ek1vgzKJMTZ6pMi0+dw+2BBIHCBAGR03/OBwvHaF7sD2ytI4+EANI1pjTvEDP4uBr
	b0GN7OrNt16VbIziWKjWOWlVhTTbhK1I2bB6Z5iwaHWQQmciJ7ya4EL0uE1bY1KMGLXqT/OcrRK
	c2Sv06Q5+CqVwC53FZ99mHJ55juTiQIrPbKXSAD5TlFDJuKezvm78S3w/LwTdAlrSWrEJGxfjFO
	cNzg=
X-Received: by 2002:a05:600d:82e8:b0:4bc:9068:fc4f with SMTP id 5b1f17b1804b1-4bdb2552e1emr33693075e9.17.1797696436324;
        Sat, 19 Dec 2026 08:07:16 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:aa24:2824:70de:decf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm81110335e9.5.2026.12.19.08.07.15
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:07:15 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 4/7] runqueue: Also update hash for BB_TASKDEPDATA
Date: Sat, 19 Dec 2026 16:07:09 +0000
Message-ID: <20261219160712.4115535-4-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219160712.4115535-1-richard.purdie@linuxfoundation.org>
References: <20261219160712.4115535-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sat, 19 Dec 2026 16:07:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20628
Content-Type: text/plain; charset="utf-8"

The code can change hash as well as unihash so ensure that change makes it
through to BB_TASKDEPDATA.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 lib/bb/runqueue.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/bb/runqueue.py b/lib/bb/runqueue.py
index 72a6bdd62c6..929e5e1282a 100644
--- a/lib/bb/runqueue.py
+++ b/lib/bb/runqueue.py
@@ -2677,6 +2677,7 @@ class RunQueueExecute:
         for tid in toprocess | changed:
             entry = self.taskdepdata_cache.get(tid)
             if entry:
+                entry.taskhash = self.rqdata.runtaskentries[tid].hash
                 entry.unihash = self.rqdata.runtaskentries[tid].unihash
 
         if changed:
