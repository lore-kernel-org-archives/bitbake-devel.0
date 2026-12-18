Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9084.1797595361001394983
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:02:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=L+uDYrdg;
 spf=pass (domain: gmail.com, ip: 209.85.218.45, mailfrom: cristi.dutescu@gmail.com)
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55abbe80d3so300418666b.3
        for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 04:02:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797595359; x=1798200159; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T/xWTnOBnnM/vma9T0DXpE71exUJlm2QXV2R9DN8u9A=;
        b=L+uDYrdggUE2KqmSJx6N72Mflg1MLwPc6cqrrcIMRTC3UlcceQwz2IAdl9GMBkMQ8n
         ogSAve73U/OckSyHlCFND43utcn2OjsXOKOwx1mziJC8Ydh9mNmVGap6JrIk9upwC8yJ
         NOoETcHwAJfPwdYN1QzxlOmrhBICkFv+bw1nwUmgLQ9dhCd/FvH9bAi6lwGMraezydjs
         yKgNZdrS6hjzFFBV0agN3N7s4NYZ2/qZ6ZuP/PXMlA7Bg2ZT1P8lJnQOO0f3JSZ45caN
         ojiitRnqnMvIjFJkN+v5X+sS5cVn9KRJA9N8Bwk6KEk5eHV0DnJgXq/GxHUL9+RI6FMx
         r3ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595359; x=1798200159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T/xWTnOBnnM/vma9T0DXpE71exUJlm2QXV2R9DN8u9A=;
        b=JZoKQqdRrcYmKZbASoNcN21NdOKZm3IoG1OOYuwoJvTPNcALzf6nAS/ZJBc4au8Csr
         Jn69s/9KjIcOiGeoX6RuJn6QCqyhks5GfIWaTVkSCDyGxgtsDc8EWT4XgEi2djs/Y3zV
         M3gG6IvzRiYg6xrvIsNsb0XZMl+WCPJ+1YmIh31nyzZYERJUioJAvLUQhEq49H2CX7SV
         UAu0ZQL7zjRqkhRuPwcojCL8x7SAVFurfqNysM3Dc2d+2MXxh0gnkj1Zu4qG6N33O1Qk
         OGwl8X1HBRLUnOyaC5Q/ov6Jmd4DZkFljm1PGyrI1U3gJcO5P/31RYHpnkJifbwHZ3Qo
         yc5Q==
X-Gm-Message-State: AB4q+uHHEfJ/8eUfvYWFFZgH0VmLPdX342pR6Tg9cfuWKGJo5LMgQZqU
	hGjzOqCebbGysjo1Pz4Q4CGbKQJwhEuT1bdDC6gU2G21qKmwmLV7xN8c0M7lAA==
X-Gm-Gg: AZFdTZcfAh36usUc/grQRlgYP+ypM3mJaXYGMwkHDdPcF8y8TGuF+OjlMTbCOtjPY3c
	2CKaRL3aMAcBUxyLBVu+2ERf5vXSu32/Q1KxqIwe+N5me7QopevLL+O+K0frS3Fn0xsKWMUwO7e
	1IbhIQ/kpeiTbB44aGtWEmn+FkD3c35E3vLJ2E2zYHdW/kB/x9bKCKrajKpR60ykzJg9tnPkHVH
	2BMW8KuV3vIIoY58hEWrvL2PyoS4JcXCGHweNwCqdXZSMAV33MIMp6REWZUAzSEtYtNHy4WzTx1
	fTxsuYX7t/cVndU2zfV/xYtt83dIwqNR/P6iFpA2/+n3RiT6abLXVaaKntvTXUvolb63BpU/KvG
	JSfuEcYJJBeZnLXsPEDTlIMIpLvTmh0etSWduhWG2adrWWeE/NksrTLzFDHQCBI2zR6tH/asKYK
	SyIoic1hb7us5oPhLMOWZZCJAPV5gFiVnp3/MKK+iMyKoN5tnCO3HjV+RtJv1YE2MEZeBMaA+RA
	tw2i/JuvjoMCTnkbk9NNQDsPBqIyXm5vXtglRwSFnqoRn/Gr1Xp2U5LUXexCFSDrGV5sF2E8yDu
	6O9OZ5A5PwwAjKzt57snMcpCS/Y8vG+kWVfl9pgJTSCAfLI36OrzzxfqOjrB1EjKMeA656+eOIV
	T/tUYY0IozogVgSq9hDuDeByVC/VT
X-Received: by 2002:a17:907:1c8d:b0:c55:5645:dd03 with SMTP id a640c23a62f3a-c56a3755d8emr394960966b.37.1797595358820;
        Fri, 18 Dec 2026 04:02:38 -0800 (PST)
Return-Path: <cristi.dutescu@gmail.com>
Received: from LAPTOP-CRISTIAN.localdomain (86-87-155-140.fixed.kpn.net. [86.87.155.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe4dsm263784566b.15.2026.12.18.04.02.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:02:38 -0800 (PST)
From: Cristian Dutescu <cristi.dutescu@gmail.com>
To: bitbake-devel@lists.openembedded.org
Cc: Cristian Dutescu <cristi.dutescu@gmail.com>
Subject: [PATCH 0/1] bitbake-hashserv: import bb.utils after setting up sys.path
Date: Fri, 18 Dec 2026 13:02:33 +0100
Message-ID: <20261218120234.115279-1-cristi.dutescu@gmail.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 12:02:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20613
Content-Type: text/plain; charset="utf-8"

Commit a9571f6fb ("bin: add argcomplete support for most bitbake
programs") added "import bb.utils" before lib/ is inserted into
sys.path, so bitbake-hashserv fails with ModuleNotFoundError
I moved the import below the
path setup.

Signed-off-by: Cristian Dutescu <cristi.dutescu@gmail.com>

Cristian Dutescu (1):
  fix/hashserver: Import bb.utils after setting the path variable

 bin/bitbake-hashserv | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

-- 
2.25.1

