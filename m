Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37216.1796221529532180723
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 06:25:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=aiUi0xEt;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 00896C01337;
	Wed,  2 Dec 2026 14:25:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 009CB6075F;
	Wed,  2 Dec 2026 14:25:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3B9FB11EA18CB;
	Wed, 02 Dec 2026 15:25:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796221526; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=EzL5vGEhfKBitTP1jC/sm/AllRNvHpwA4a6IMeu567w=;
	b=aiUi0xEtljd3FsExM3MShkqb9MoaEL67uuSBrUNWgObA4SimDGyoFWpmoA/gmjI+v3jTBo
	buz0CtSecTvWcKiQvbXD68gbLQt4EPaul+FVAUVn4YRrScr5h1ecKXyzM/pU8HixuD3Rq/
	AEwPfwA8J06FL7RI3pSdseQMSy4T2S+e2Dz6n4OujRbusaa8tOiM/xfylno8IoWvQTDOPh
	jewqewx6DOO58YQUlq6+fB/lvfonEAD3LoszMKrKLCkJMIsd3mZGNA1fCy9po22UE7WX1f
	2YPWyFJO9P7KE+f6IDTPq2gziXvVFNets4hayN+LNHQxYtaj+9jpJPCaULpoCg==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Wed, 02 Dec 2026 15:25:04 +0100
Subject: [PATCH 1/9] doc/bitbake-user-manual-ref-variables: document
 LAYERSERIES_CORENAMES
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-layer-conf-doc-changes-v1-1-266a5f5d51ad@bootlin.com>
References: <20261202-layer-conf-doc-changes-v1-0-266a5f5d51ad@bootlin.com>
In-Reply-To: <20261202-layer-conf-doc-changes-v1-0-266a5f5d51ad@bootlin.com>
To: bitbake-devel@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 docs@lists.yoctoproject.org, Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1310;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=zaAy+tgEx7tVBdzMzJpCyobCTzYPKQbCNFcee9x6SMo=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrECpJQOAmdgUZ1W/Ic/y9rZ2dFGic9cgLgoVWm
 Vmw5GZrHqKJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaxAqSQAKCRDRgEFAKaOo
 NojmD/9P5sBBu2R9DtWHsat73x9fpPG83l3rgvglEim0KwaMbvuIzGFRKENCy789y94Tj+2T4KM
 T/eLEgjPDJWSs/z0hHpGzs5m0q2pVAfBVGAleZQq6fdCG6LcRyMStwmJrQvbghWuDId6aJAc5f+
 fHQjOBDYOhXezJdgqzFhXJr3yF7GkzlInWDF5jI6u3rDvwKTS4+Dp0cJwvf+45r46k4C0sEhiKn
 XVNWWxba7GUIXsFY0wZjjCC2cujzZu08pCmQBBOFeYaBnAB0/egfcCyMyLodQ7nwnf4l4TptXic
 Fy9j8xFIFIfTIAUpqdRWVH2V/90B1W0B7WF5Td2FRVLdrTomb2pdsXYnM+Vba+iAX5dHpWrMr/n
 5RViOnHD46uYf48jJ88/7hb9L4AQbt56yX2pKtgZ4wzX4E++q6q/G+Q+BYaP2GmOvy7DS4wJFPI
 IUwWHjW+MhD31cWT5ze67Kkl642vtoP7epldyadAlnYCfWWpYrkLvwY9Wz8ymd0Oc39EHKYNBkK
 GhvBoHsWY2nlaTMVqJDWOtaq5Y6SKJXhjGbNkD5z8cTs/WJFdJqu+7BZCjUaq8OnExEvYsMyBhv
 /9XhZghnZXHFbbyUc2eTy7pMg7Rv/l9VO3M0HkInMS94Y7X6AywheHTpJBWY6t8mNT/vzI0HZNx
 e952VO0xJtbv52w==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 02 Dec 2026 14:25:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20515

This variable sets this list of versions the other layers in the build
should be compatible with. Add a definition for it.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
index 69bbf72d7..8dcda6431 100644
--- a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
+++ b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
@@ -1317,6 +1317,13 @@ overview of their function and contents.
       ":ref:`bitbake-user-manual/bitbake-user-manual-metadata:\`\`inherit\`\` configuration directive`"
       section.
 
+   :term:`LAYERSERIES_CORENAMES`
+      The :term:`LAYERSERIES_CORENAMES` variable sets a list of versions the
+      other layers enabled in the build should be compatible with. Only one
+      layer should set this variable.
+
+      In OpenEmbedded, the ``openembedded-core`` layer sets this variable.
+
    :term:`LAYERDEPENDS`
       Lists the layers, separated by spaces, upon which this recipe
       depends. Optionally, you can specify a specific layer version for a

-- 
2.56.0

