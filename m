Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34866.1796052533927980834
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 07:28:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=MnssLw1+;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.41, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so7232126f8f.3
        for <bitbake-devel@lists.openembedded.org>; Mon, 30 Nov 2026 07:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796052532; x=1796657332; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SmF15p76j2OKYR0xfMtR/46BVu9lv0MucyqiKNLRlsY=;
        b=MnssLw1+xF2T9Wn+hFG5abWiafsTW9/PO3bhl+IX4dxLpQz4FXLxXi8jJWcE6MxDdP
         cQekRquomLlBbMHwNtLm2AVgqtBYGDHhOivDRuez745tJxNM6LgMt9FGdHGxJ9DYiffq
         T8URavBLx83dsi4hjFsrxWv/VonUmoeWcjfHM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052532; x=1796657332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SmF15p76j2OKYR0xfMtR/46BVu9lv0MucyqiKNLRlsY=;
        b=sS2T1yxO0adX2VhVF7/8qCBDbTnRDuA78CBXh5NzwewpDETWFQZlEfh1JyBSp3vkHk
         mu3QdHoABAvOq3AqdNbPkOSksvwz3UdM9eva+9HUK1L7moGNhpSgA2FvvIz6xSZ5cNB6
         IlPRk9s4FmZk/3F40VpB94wVZAd9OoHNHLGX5Qh/QaOMLMNM8HRZtF6ny81areFXjrcm
         +Cbce52GbFcxeqAKIaZLeruyeVsQnG6CTVTT0hidJiyvEOPnrhsull7RJc5LOjrjFEvN
         d/oIgh3nxdxM6SAwBTnFZk2IjJXkzbqiOrBH1iCRT8V/I4uCogdk87wxDr0TgO/TZKHD
         rvQg==
X-Gm-Message-State: APuU4Z+PHpApc2HospzFyk6FnlHYcLA0wz1KSadKSyTNKQ39e4L3HKEj
	CF3oEsKJNq+FyeaBksvTIuaFpYmGsVjyJsOCNq5oqcA4FTHoejzEshzIneAOxvV5njFAs2jZFsy
	t2Cmrw8c=
X-Gm-Gg: AZFdTZfFZ5Me9pZUgqyAuQ98sLEKMU3SB6HPDqQbGQ/VUyS/k7nmvN+T3vAt9KGIMZA
	msklZCvn5cbZiQb6z82mb5OOk1W269d8pteFFA/oCRAd7Im7dmBz/JgUnegSHHps5NdGm4BlDXh
	azJIZlmQFlygi6pK4Pg0M4ZlmQH7l0qPNmNSV+UC6CxTv53tSblNNr9M9Mu98D4XwJIqEQPuKeF
	ElhWGu+Oem/MtV2b5E48e6O7Zj6a7tS3cgpuPhO+xcp4V/AC6qhFlcyBo7YlxmAZ28FlfI+wtl5
	2TU+fC2PDD8vWnMsAGshiTdh6Bch1Nyb9ZDE2Hh0sGGEMcSfOZ5u2h2SC+6GJJEGBjoYng+nVXc
	/Z2HLPgR3JsQ/GSJ1X0/MQ5W7m9taTyBflsX9cwUsnyvd5z5n3wuSAwq5q99JBN1zGYbfyukLRG
	Fnf9blHWh9hg1dZmi12Bo0BgGr7nzs04r348SotoZSzBdf/EpZPGsny8E/8ZulWoCqaJf8Vrz1Y
	YedPoARWesZlH0SnjBDLiVCdZu5EV0pQb5+48oF5A0vKq3XpXMMDnVpEcZXbetP8fYOlB2RDjCJ
	PirBANyRlY0WGrXFXbGKr5zX8TnfMOyN0t5YbSM7yghITELHZg89qWLgVw==
X-Received: by 2002:a05:6000:4024:b0:491:f150:caa7 with SMTP id ffacd0b85a97d-4abb5eac4fdmr68947898f8f.54.1796052532141;
        Mon, 30 Nov 2026 07:28:52 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:2444:81bb:2aff:8d84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm66033172f8f.48.2026.11.30.07.28.51
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:28:51 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 04/17] providers: Drop support for changing preference level based upon layer priority
Date: Mon, 30 Nov 2026 15:28:34 +0000
Message-ID: <20261130152847.3472849-4-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130152847.3472849-1-richard.purdie@linuxfoundation.org>
References: <20261130152847.3472849-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 30 Nov 2026 15:29:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20493
Content-Type: text/plain; charset="utf-8"

Layer priority overriding preference levels like default preference creates
sigificant confusion. Drop that concept and simplify the code accordingly.

This prepares for bigger layer.conf changes.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 lib/bb/providers.py | 19 +------------------
 1 file changed, 1 insertion(+), 18 deletions(-)

diff --git a/lib/bb/providers.py b/lib/bb/providers.py
index 51f61b6e1d0..9654a42ce00 100644
--- a/lib/bb/providers.py
+++ b/lib/bb/providers.py
@@ -68,24 +68,7 @@ def sortPriorities(pn, dataCache, pkg_pn = None):
     if not pkg_pn:
         pkg_pn = dataCache.pkg_pn
 
-    files = pkg_pn[pn]
-    priorities = {}
-    for f in files:
-        priority = dataCache.bbfile_priority[f]
-        preference = dataCache.pkg_dp[f]
-        if priority not in priorities:
-            priorities[priority] = {}
-        if preference not in priorities[priority]:
-            priorities[priority][preference] = []
-        priorities[priority][preference].append(f)
-    tmp_pn = []
-    for pri in sorted(priorities):
-        tmp_pref = []
-        for pref in sorted(priorities[pri]):
-            tmp_pref.extend(priorities[pri][pref])
-        tmp_pn = [tmp_pref] + tmp_pn
-
-    return tmp_pn
+    return [sorted(pkg_pn[pn], key=dataCache.pkg_dp.__getitem__)]
 
 def versionVariableMatch(cfgData, keyword, pn):
     """
