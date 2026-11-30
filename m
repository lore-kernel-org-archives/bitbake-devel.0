Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34870.1796052543285083418
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 07:29:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=N1aXgcDS;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.48, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so82582975e9.2
        for <bitbake-devel@lists.openembedded.org>; Mon, 30 Nov 2026 07:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796052541; x=1796657341; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7rtkDg+PBZkO7l31NeOxyrptaF/lWdzdQRyNHhXKDyQ=;
        b=N1aXgcDS2beQIGnTpeEdoSS5zxE83UOrA+l94Wd8IoM6XN5J3LuIPiIglTSpM8PFEg
         X1xi/JUQTHRA6kc1nTjNKXxnZm6JAlY5yKrF9UOY2fQkaHUX5LWPfUkLle4PJJ3+xEuU
         G6tXAT0YDgnCMnXfDgZL+U6bZtKP0hVISxSRo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052541; x=1796657341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7rtkDg+PBZkO7l31NeOxyrptaF/lWdzdQRyNHhXKDyQ=;
        b=KYh9HeiH6vpnR25IAGf9kJi/ppPbX2YOLKppeMeq6M9QU7Irrx7/59XkhNdoJ3shpx
         jKiiAB/dnAXbH5cRhg/mnvJcJB0vOPlNNO7Tc4Z2On7w+Kne0F2dct/dLNk3dvw92U3o
         GedIQTxIWkjlOdbIZGBlLiP3rUSdDR4yHeOsuD3AdCY1H5VPOm8/WR1bS++x8eXm6eEj
         uUUTXqE2cHTwNvK99u4JPUgH4EwnBh2p//NcYJw78DSnYHUpEU9n3l64HwFGG9f0XTBt
         Sj+wUQbRWbrtqNRfEsjtYvhLTRA7SdvUMqeL9h65PSu7Y7zeHH6KV20DmXA//e7Yv/re
         5Qaw==
X-Gm-Message-State: APuU4Z/SZictq0yEwLYZ9Iu8D5L0i9+4rHiI8FZ4Gh+MBR+NqKJiFjot
	sn4BguSpSBObK09Z5m51n88IY/xEc6LqSIGMw/XQSVUsM19Jfz5BIslxbO/LKubHR+ZIk8JEvQA
	6IPHFv7E=
X-Gm-Gg: AZFdTZfSEeqQSo367K43l57r93ob3o1UBipY4KmOqt2xYgoNQG7RR9ujF8d/AURlocn
	l/h0ZhBOpfSKlBokqCqD0+1Kc3mokgTw1SPwBgyvxtKJtKguooume57y3HvKkRSu2+gJeU/bReW
	fVFcUrpVxWDw5jpoPOpYDdCFOk5ZypOjjJaL6ffTZV/ukd+ZvnTvWYxOebldlouR4eYdZSMKVJt
	TzK5mYp2iS/zZz5YsPGm7qldtE7nX8lOFyff+rFZDrfoHImQWLCJzindFlQ7wiLb1i6QuUjs18s
	QQTThw7ANhSr08N0ePS/hUxW6r08A2SgYJSV2eO3lTCuxHZnL7qD+4ITD1ji9t/d0+MxpKae9z3
	SXQBYBNvsCPaXq37BLzn2A5+ZIV9nxduA5Jk9ghbKh5hrIiwi9Mak/uQ+VUrCDCG0hBq5HW4koC
	PQ33TrxI88e0pB5XGrGyXEcHDuhhJsr0Ve2+mmPZk3sbrbf9k1JviIR9hfYDnPTyR78/sfeZzpI
	2+xhHrMxi9YOOOO3sgDDwHSujEchf09lf4QWWEMvX6Ipkg5Dc082zDFY8Ee0SNyLUbYvAla4lzJ
	WCNQVnJtzTu71jWDqOznhTmSR2iJMTCTN7jmGEQDqT0E0SEGX3aXatEnQg==
X-Received: by 2002:a05:600c:3b1a:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bb8881d4damr722663775e9.28.1796052541536;
        Mon, 30 Nov 2026 07:29:01 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:2444:81bb:2aff:8d84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm66033172f8f.48.2026.11.30.07.28.59
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:28:59 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 10/17] utils: Add bb.utils.have_layer() to simplify metadata layer checks
Date: Mon, 30 Nov 2026 15:28:40 +0000
Message-ID: <20261130152847.3472849-10-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130152847.3472849-1-richard.purdie@linuxfoundation.org>
References: <20261130152847.3472849-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 30 Nov 2026 15:29:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20499
Content-Type: text/plain; charset="utf-8"

Rather than repeat this pattern in many layers, have a simple helper
function in case we ever need to change internals and to make the
code clearer/simpler.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 lib/bb/utils.py | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/bb/utils.py b/lib/bb/utils.py
index 94e27dcaa52..e4e50072135 100644
--- a/lib/bb/utils.py
+++ b/lib/bb/utils.py
@@ -1913,6 +1913,10 @@ def get_file_layer(filename, d):
     """
     return get_file_layer_from_layerdata(filename, d.getVar('layerdata', False) or {})
 
+def have_layer(layer, d, trueval=True, falseval=False):
+   if layer in d.getVar('layerdata', False):
+       return trueval
+   return falseval
 
 # Constant taken from http://linux.die.net/include/linux/prctl.h
 PR_SET_PDEATHSIG = 1
