Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9543.1797597457118551423
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:37:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mNbmZ7IC;
 spf=pass (domain: gmail.com, ip: 209.85.218.44, mailfrom: cristi.dutescu@gmail.com)
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c526cd606f0so294136966b.3
        for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 04:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797597455; x=1798202255; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=++8vnqNZ+qeP5398kY22Ov2hPX8CB9wP/EAhkLo+ug8=;
        b=mNbmZ7IC0REYx5mxfRHivvZ132+mEDy9fQ0Mue8s/45jB4tHnD4ih+gbPFSYLIYYMa
         pnzUmHK/IL3b1S/QQTLYbmhKegsIM4RsxeswLCVNpvikxvnWNeI1c1OQZJNf28djDRaO
         TeG6b8TMQ7cipMNfC6eGqN+hKpxjaExR6KGv7BKDhNxZ0duph1DQ+GDv86d5Wz8CSjRQ
         UIrdJkz39RMCno6Ejk5eKkAWUZxGNi1BT8lTPCiDckay74yxMw5JAOdtZMe2igoBXqBC
         szU+YiubbakGw6kdEYsl4Qaw3haukNzBqJyClI7uj6VSb3s64kMN4Qe8Ze9AyCCyy7lb
         lQ7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597455; x=1798202255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++8vnqNZ+qeP5398kY22Ov2hPX8CB9wP/EAhkLo+ug8=;
        b=20zxUuw+g8hvF0MDw5di2jT6Fe5PK8R67NXMhT4jxBKqjXSdUuI2g5en5yGM+//olH
         RCd/HKB/1dn4PqYoUA0akSfMVq8X+FlDkakjJL8VypEYq9vXlOS6jVLRsUFeGLKjaRQy
         RkqPGkS4ZSZYIjSjylYh9GuouMpAIAs27dJhh870jQTblzVwO//xjBV2PjMH6/FVrqCu
         oUP3Wl4/JpD6DqVWdJ05tcBmP48n6eMokdWrPRR3I92Lyt6FCFcH1d9VwHRlbadxINAe
         lxNo57Q7fNShUMZbddo/0bBxydA9FiVOAjvYRsaE8TBWYwvdPWGddY1kzn6tIJ3n366P
         iqNw==
X-Gm-Message-State: AB4q+uFv5aaaiRCQEFecAaSnqPrw9PTE7u1rLl7kk8xkOG5AzvT94KE9
	FSH/6e0FpuEUzMgYtq17UqRPreqUMZI7IHl2j/wBB18PsAn/p8kA3J81ug1WR2bF
X-Gm-Gg: AZFdTZczHxc1DHR+lewapfFeGSpFqlvF/j/YmIkQz9a99DHEP251PTDqjy8FU2V3aj5
	401MjdDjsltvGyDJ15dtO8Dw41WnKjY9B5FPoxz4gIOX/W+UaxH3TOmTrH+pfkOfhArzas7sTBk
	N+aHMVbAQdaEeO3Feuz4unxZaXK4k+bn61dlyOTwUeUK07s61YLPID/pq+ZwN7E239KJRE5Ul/k
	4KudhO7NY5JR7iPKI16TjIdmzQAXXZXdpyelglNE3C8UuQQhGYXTCdSY/57AQVCQaWTY8aieeYT
	ggc+HeEypOGmiSKoyixpuC4wIIzmepPOUsAHWbSLXWP6HyHsajQ74P4e2GFeGdgf9YQzrYJ+uIm
	OHpEykEbazZ9MItuQZjHXMPW6J1eh+avzEQVmvalWwIKXk4htixBMMmitkahU+zB2+/6Ikr5L97
	X7AiDNVQDg5hZ4ggvNaA85ViPocxcOU0TKS4OjPVD0rp2na/Kkzy+mglwuRhXqUoZtEItj41XRo
	qrqIzrDngiVCxTwzultBygagNoYwv8feJJpd4Emwc7tlM9GWr5dxtGO0CnkQSWv1A+pZGu7lcQ3
	dSdClCtSHsrYD1oBvmTCHs3iLdwqBwoeugZ/P9AEPjqgzwZxbDBpqLFyRApwTxZ8Z/1vWzFm+8v
	5uF8lJhYaOuHPKOlmU0OCwoZS8WmXR0FlL4wdmqim/VzRwSrAvw==
X-Received: by 2002:a17:907:8e87:b0:c55:61d3:379 with SMTP id a640c23a62f3a-c56a35c5d66mr410441066b.30.1797597455366;
        Fri, 18 Dec 2026 04:37:35 -0800 (PST)
Return-Path: <cristi.dutescu@gmail.com>
Received: from LAPTOP-CRISTIAN.localdomain (86-87-155-140.fixed.kpn.net. [86.87.155.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598f0e9987sm535366b.63.2026.12.18.04.37.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:37:35 -0800 (PST)
From: Cristian Dutescu <cristi.dutescu@gmail.com>
To: bitbake-devel@lists.openembedded.org
Cc: Cristian Dutescu <cristi.dutescu@gmail.com>
Subject: [PATCH] bitbake-hashserv: Import bb.utils after setting the path variable
Date: Fri, 18 Dec 2026 13:37:31 +0100
Message-ID: <20261218123731.131658-1-cristi.dutescu@gmail.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 12:37:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20617
Content-Type: text/plain; charset="utf-8"

Commit a9571f6fb ("bin: add argcomplete support for most bitbake
programs") added "import bb.utils" before lib/ is inserted into
sys.path, so bitbake-hashserv fails with ModuleNotFoundError
I moved the import below the
path setup.

Signed-off-by: Cristian Dutescu <cristi.dutescu@gmail.com>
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
2.50.1

