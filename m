Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9272.1797595361259026555
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:02:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WVujHWf9;
 spf=pass (domain: gmail.com, ip: 209.85.218.47, mailfrom: cristi.dutescu@gmail.com)
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5678b92ac1so273729266b.0
        for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 04:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797595360; x=1798200160; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k0wZVa0jxdaLoZ1YTPTEynzh4hpS5cfjLYSxARB/o0w=;
        b=WVujHWf9HwtixY3KuY0LhdyVuvltNqtrr/9GIJICTmFlYbrXdPEAp2yPj/KP+dg1Wm
         iDRYM1ZgBGus4bpbdVRzRJIJUiWrW0aGPreGTfCHsxd6psDDjZzHeh1nfdTeSVS8VRQZ
         BF9/pSnyxlLsxPtBV3i50deXVMNEF+VAZSZS6YCV3tdVbyw4ElFOQn+0+/Pr0/Z8MBy/
         Cdn6S2qNYI7pTlWpEMuhFkS3D7n+sMG0B2tdheVRs9avSZzN8ebjPtyFqB1zSOSBzddK
         sFDHxKoyeIbvjx7MX4ZMg3muS8qIO7E/0BjX+acdIV0bTyM5kaBI3XWkf+Q3GU+2QaXl
         5y9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595360; x=1798200160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k0wZVa0jxdaLoZ1YTPTEynzh4hpS5cfjLYSxARB/o0w=;
        b=msIfh6rdYLLZCNCleGk3e4GvClqU8Fhyzt2aNm07k02Be3QRkJPQHOyoDf8F1uhr4m
         6qe2ypU2QlMqflGo9NbGAFqmR5Nzymfuu+6Z13UVWa/SYgMEqCjd7T7URsUQfx9NLRg9
         pqDGHxPGVV0c3AAtv7GY0p7RIaFE6OslTx7/sDYHNtYgu6AmjGeRUA3PDhJRAoesXmaN
         74vRAKNq37mWUXTOwCAk/d0ZDQEBaAh5WkoDVWeZa5r/lEGAWVWuR/CogajQTDtw1ChE
         Qq3J81L/ZugotlffkJ5fV3fFlMFGiOarEpNkJCHZfniE87LdGUde8fYpGQLyw9d2ndi5
         lphg==
X-Gm-Message-State: AB4q+uErBdEDM+yFFKZE2lXWiZyXfpoczvUdcF+WkTd2QnocfJ7v1HxT
	ZrADZUonabpEqWp5doUSOz7ncA6hInxXtcwMkJUhnj3FSw0/GyJl0+UIverdjA==
X-Gm-Gg: AZFdTZd39QqmDst+XuGzbOsc//N04CAz+azESV4ri32TQyNeaWCO+qAMOTUD2wItAZu
	CKi2YuONK8LbbKSZj97jiJYamfaeN9JfusuRGgCXCsOYtA2+CGMnxo9yMjGrpVDLnpbmKy4xgy9
	KT7rGX+sa2J9C0qTHa8Ljj+m7bU/NP2SwhMxcjdIAO3K+7SL8a+7KYrnc21EGB/Qc1u+N3ZN2K6
	6T1gtQFB8BtxwkDwASDuW5+OQRzcw22l13zLPyFkNGoVs25d2vjSthHY/NtQTXsdI6MI89UGebT
	fduyNubx9guDmSsXKGkLpoAtL/05rMhlEuuESZAR4Vg3KRSCgmBHn3wG4y1clcIVN2y8atAbc62
	0afI8cHVf1oV1B1SxjNH9AV8D2INwpqiaCTLPz2p8D/nMkl2CAJG++1ybqWnySHCsCuUIYvzrIv
	vuq2G/KJdfKGMPYCg/ez1vR6rjKNYvRcT+5vdgIW6pNuuGw0AD/k34PEbawBFro+4hZN5fT9QUi
	3yURP7pqN54AOc3QgOiAOvBTpPv8efFyAwuH0ArZcWHjwa+gImKlMtcSYF4CxZBe3ykbsR5BZ4E
	aEHos0P/OPj1ZkK/4uwqiC1CoK0d1Jp+4nfHGcim6KHH//PvBLg1yHPWlkn/r6QTZftQkBfjMCk
	WWHbDLTxFz9963xL8bO6myfI9cZ6r
X-Received: by 2002:a17:907:94c3:b0:c2d:c739:30e1 with SMTP id a640c23a62f3a-c598d9fc0c0mr16571966b.32.1797595359490;
        Fri, 18 Dec 2026 04:02:39 -0800 (PST)
Return-Path: <cristi.dutescu@gmail.com>
Received: from LAPTOP-CRISTIAN.localdomain (86-87-155-140.fixed.kpn.net. [86.87.155.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe4dsm263784566b.15.2026.12.18.04.02.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:02:38 -0800 (PST)
From: Cristian Dutescu <cristi.dutescu@gmail.com>
To: bitbake-devel@lists.openembedded.org
Cc: Cristian Dutescu <cristi.dutescu@gmail.com>
Subject: [PATCH 1/1] fix/hashserver: Import bb.utils after setting the path variable
Date: Fri, 18 Dec 2026 13:02:34 +0100
Message-ID: <20261218120234.115279-2-cristi.dutescu@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218120234.115279-1-cristi.dutescu@gmail.com>
References: <20261218120234.115279-1-cristi.dutescu@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 12:02:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20614
Content-Type: text/plain; charset="utf-8"

---
 bin/bitbake-hashserv | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/bin/bitbake-hashserv b/bin/bitbake-hashserv
index 17812244c..6761b192c 100755
--- a/bin/bitbake-hashserv
+++ b/bin/bitbake-hashserv
@@ -13,14 +13,13 @@ import argparse
 import sqlite3
 import warnings
 
-import bb.utils
-
 __version__ = "2.21.0"
 
 warnings.simplefilter("default")
 
 sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(__file__)), "lib"))
 
+import bb.utils
 import hashserv
 from hashserv.server import DEFAULT_ANON_PERMS
 
-- 
2.25.1

