Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12495.1796633258355322376
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 00:47:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=x4CkBneH;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C2C8F4E418EF
	for <bitbake-devel@lists.openembedded.org>; Mon,  7 Dec 2026 08:47:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9912A602E2
	for <bitbake-devel@lists.openembedded.org>; Mon,  7 Dec 2026 08:47:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EB1DB11EA1BF0;
	Mon, 07 Dec 2026 09:47:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796633256; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=LgRKX12QbWsDy3fkqvhe5xAcQJlsoBEzBA5bdnDyDBM=;
	b=x4CkBneHufgRnXUzHQekFoy8TtlisU/JUDypCyEvoMhNtIszhMXfSnbjqsK/0r3rsN3iJ+
	pPI1B6L+77GgJnhG5alBOV91h620iIPsja5KdUGXXchmIFS656wUr0Khn4nID4mttkUJry
	+BDiiQN/K8K1z7KYA6e+YNxTZbVeeVkKHz1CYtXRc5WCRzjfTUyJesseR8uT4Zs9cTo9Tt
	JWGR0WCgm7CmVn8PT9UscNhiZiTrBJ6knEZoD6gBez1COCtGUCGMo3Eb5fpTbdnwXuyUy0
	blq+FQY4Q8lw7ThRF9aAZRnj+0R2lfJfXXj0gUADjwtOixxuRWSFIFSKc+u2nA==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Mon, 07 Dec 2026 09:47:21 +0100
Subject: [PATCH 1/2] lib/bb/utils.py: add a helper for argcomplete
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-argcomplete-v1-1-f2a77c59d460@bootlin.com>
References: <20261207-argcomplete-v1-0-f2a77c59d460@bootlin.com>
In-Reply-To: <20261207-argcomplete-v1-0-f2a77c59d460@bootlin.com>
To: bitbake-devel@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1062;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=guAhY938oeAjZWc+k+YIvKiAYRa1Emse9W/es//MJc8=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrFnKdumpzJQhEtMH8jntFz2YVE05qkeE0F1nIX
 zvji6PjQP2JAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaxZynQAKCRDRgEFAKaOo
 NlKlD/9lwwJB8Et9eGkROu1X7fARCf1cCPCrk1R3tORr6Hgbt2hypda21zuM6CaDAXSeyvvYjGf
 sD3I4hrNgzWvwBR4gemQKsOODfmLbuhj+l6BrXM4PjDF9zHc2JUsUtvMtLAWbzuulUNXM0RZ9io
 XfvBAJdEN5fhRSU5CIisWqcQ/ouylfn0HF2JEfj1z0hc6Xg5FaE+BlhPH+fhjmowFP1CbxraLV3
 cOSNrPMjiyUzyhZu/7+v0h39SFcdJcufjr0tKw8EdyNkoZd0KfKSgm+tZBFZgqO8hwfaSuzHaMV
 Yfd4YVFi6fCMxMFEPVcgV3HT4Jixh+4ok8kx3ZhDVdOPnxV3JZ2sMfpRZndrhO8FnXpiTF97TQc
 MqYrWCGMXYL8WmgUcJ0+/c9PLy30YrfZi+L7T5tmhyTmi+6aLZqcIwKa+rkWjrAbFxhsjJF/pll
 hfVPjqJEC6cFuCFqTeOZ4/2YiBexkqG3eiWGWEUcTsWfR9DoHNfE7iEC7nqYROlSOdpbVQpF6Bd
 SHSNja4Aq4430nfklm+GHMm9eHmKegdPiZSiVggZZoo2G1Vop3Rsg0bQQ3ur/MdY9CIqHXN6rgb
 KZfGxCTIep13ujSVywtodmG/OXwHGIRZ+GRL75a/eNzCl2nkbndEHTcsY1ErvAbOvoIvpgdin8H
 UiMkWi68T5KsUlQ==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 07 Dec 2026 08:47:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20543

Add bb.utils.try_autocomplete(parser), a helper for providing
auto-completion with argcomplete. argcomplete[1] provides a completion
hook that dynamically pulls the completion out of the program itself (if
the parser comes from Python's argparse), and provides it to bash or
zsh. This hook is only run when the user has argcomplete installed and
enabled on its host.

This helper is user in a later commit.

[1]: https://pypi.org/project/argcomplete/

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 lib/bb/utils.py | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/bb/utils.py b/lib/bb/utils.py
index 7a8ed606d..b38a03b8c 100644
--- a/lib/bb/utils.py
+++ b/lib/bb/utils.py
@@ -2360,3 +2360,10 @@ def split_file_checksums(filelist):
             words.append("")
         return words
     return _file_checksums_regex.split(filelist)
+
+def try_autocomplete(parser):
+    try:
+        import argcomplete
+        argcomplete.autocomplete(parser)
+    except ImportError:
+        pass

-- 
2.56.0

