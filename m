Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8952.1797422305952990449
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 03:58:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=dcX3tzxd;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.45, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so15942685e9.1
        for <bitbake-devel@lists.openembedded.org>; Wed, 16 Dec 2026 03:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797422304; x=1798027104; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D47J6W+j8RxtQW3FEsuVw7pajgMmiqxeHz2owgobKMg=;
        b=dcX3tzxdEX1FlksKTNg8tuM7RTtI4D1fOgrZtxIxyZ797wwlIUznpL03aZFmwyrnvS
         JJJhxXydI8g8fuR9Gufgf4lTcCG7MknCyDl0f2t6s2a3vXWGxTmoykQtvmyVZ7MKHbjK
         J1vHb0MEECHCz8k4gmc0D4reMfE26Ln20gO2w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422304; x=1798027104;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D47J6W+j8RxtQW3FEsuVw7pajgMmiqxeHz2owgobKMg=;
        b=11OyVfw/gE1sh/rxAEZSDSK6DHvLd9YIcuzR6eAPcCOLs3H+DfIg7Efiqive6IE+H5
         DXLHJffG+QtrylJM6m05rRxPaq0r8E/JV06FBgK0nlO9JHGHF0lJc/oiM1v/2SOeI7CU
         2TbcSyYWs6vwUo5ht5T1iPd7JCbTqNjsEqq1qv08xD53Vrmik1mcAwMDtH7yHNg9dF0i
         t/TedxzVeiP1GwMFqfmhhadzreSP/mcr7QzUo7o8bHJDIXFSn+wgjuG2ZKO0vI7HhEfi
         Q74+uQHvKMEJ9NqdHb8FPN16V+xbpIDn5RAkxk4SggA516vR6AxoFsvVXCIEz+A6suV0
         GF+g==
X-Gm-Message-State: AB4q+uGbYendn8tn5OfNBdjHlqhkqWDXlQx0JoKyOlA4Al/O1aetGebt
	1TDU4zqXQpCZmsattcPVTVe9VEzqrDy9KXedb/qX5LTriX2WzXoYupumsYBNydyWGXTbNdhMxVw
	F8LlCbBA=
X-Gm-Gg: AZFdTZfPhan4Aw7MvYsqm7tScxbfPCml1R+RlQmJr+HME8Hb1Ev0uU3mAH2XTfkr4m3
	mk3UeE8DwbCYOz/Dq/gAaJlTvJuYOXEQAmXwT4PC6WHet56ymPPE1If6HJfJ8Co9HE0KHiG68Wb
	HpTl9A/iJh2rSwuf8g/bg6+DtHLPieyFZV6QNO2sl4hkKklqI4DB/SYNAfZ4u91CHw5QwmlLc4N
	at9d/ol3UES4p2G/q5PYpObSjLIz6eFz4CdsgdL0DNaJzFvYRja4AamlBE8RAaEtph79HO1qNtT
	v3c4fJow87CGQ2pJ3ttUSV5WUCgQH7yB4/MlDXjBn9x+jFBvbVLaAjH7yCMUf9fcEVMeqLmXzCM
	1hy038VDF/1ZIb64FCLN7w4r5AgM61LD8m+wUs24Nw+RbVEVYOx8S/3gSecSpe62U3lG9uew7V6
	KKp3GvirtO1aPls4v3tfZsmgaqciH/2HBTe+1YCoE5ViLeNr2Gg2pKkHCB1YuPLXQVclFcRKvAJ
	ecR+6bOK8CMPyzPgkYmHjxIWIbkHYv0fcIBFlLmZ35bxL363FyjyZS4yumO8qyulvNLas48kaTq
	mFD6GAqLsRPQEcZIRa0z+njp1paLA7DQbUqbnJt73AmN4PH84A03GMulKWnE1mmbA1xA1GjYw7b
	sAwQ=
X-Received: by 2002:a05:600c:310e:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bd936bf32dmr38633035e9.9.1797422303982;
        Wed, 16 Dec 2026 03:58:23 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5e11:811e:ed6a:deef])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm5225055f8f.35.2026.12.16.03.58.22
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:58:23 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 1/3] siggen: Use bb.utils.to_boolean() for SSTATE_HASHEQUIV_REPORT_TASKDATA
Date: Wed, 16 Dec 2026 11:58:20 +0000
Message-ID: <20261216115822.1130911-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 16 Dec 2026 11:58:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20593
Content-Type: text/plain; charset="utf-8"

SSTATE_HASHEQUIV_REPORT_TASKDATA is compared against "1". Read it with
bb.utils.to_boolean() instead so it accepts the usual boolean strings
as well as True and False, which allows the settings to be converted
to booleans.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 lib/bb/siggen.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/bb/siggen.py b/lib/bb/siggen.py
index e07f2323620..8c9d49955d3 100644
--- a/lib/bb/siggen.py
+++ b/lib/bb/siggen.py
@@ -754,7 +754,7 @@ class SignatureGeneratorUniHashMixIn(object):
 
         taskhash = d.getVar('BB_TASKHASH')
         unihash = d.getVar('BB_UNIHASH', expand=False)
-        report_taskdata = d.getVar('SSTATE_HASHEQUIV_REPORT_TASKDATA') == '1'
+        report_taskdata = bb.utils.to_boolean(d.getVar('SSTATE_HASHEQUIV_REPORT_TASKDATA'), False)
         tempdir = d.getVar('T')
         mcfn = d.getVar('BB_FILENAME')
         tid = mcfn + ':do_' + task
