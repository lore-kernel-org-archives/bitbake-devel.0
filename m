Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6671.1797583570845924834
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 00:46:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=SBKeqqY7;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C4C1BC0A29E;
	Fri, 18 Dec 2026 08:46:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DB7496054E;
	Fri, 18 Dec 2026 08:46:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D0187103C1BFB;
	Fri, 18 Dec 2026 09:46:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797583567; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=tIQkCl76OY+4lBOgcij3oI5k+ghYxMtSvNwNO5d3HZM=;
	b=SBKeqqY7qMraRfgTOfQpzKm5Vv9bFgGTFHGyU4zIEp1nKyY8C4cZ6llALmYFZesuUYB1W0
	/YqgL9haJypki/thrqR4DbQTnkJH4j8gY4zqvCzLTb2qYQ5IBu3IL1Vw95aOQTiDxnI/xa
	dkAz6eoErSpxbd2ije6GP0DifyeHYZJOwiyVKvh0ZdT4EoBS3uwEK/Yoy70K4wCYs3yUcR
	BYz/96eGU+Hc/bf3P8w1jX/gmScf+rvKOCEu5NwmKrsZ1ado9JJImRkSkTvMaxSmS/nDIy
	8QWacpoqkzObSShCaBGWPxfpTpdV4WTnoji05xs56JpWOBzMfs8+9nzo977DBg==
From: Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH 0/3] Refresh docs to mention boolean variables
Date: Fri, 18 Dec 2026 09:45:51 +0100
Message-Id: <20261218-booleans-changes-v1-0-31fd83290bf8@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSwqAMAwFryJZW2jrB/Qq4sLWqBFppVERxLtbd
 fUYHjMXMAZChjq5IOBBTN5FUGkCdurciIL6yKClLpVWhTDeL9g5Fv8dt88HWdlMyjyDqK0BBzq
 /ZNP+zLuZ0W5vB+77AQa4Bz10AAAA
X-Change-ID: 20261215-booleans-changes-cd4f09c30043
To: bitbake-devel@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 docs@lists.yoctoproject.org, Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=580;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=+sdYEycfuI/eT7QPT9DG8fgn3b1VzxNyZFSn5GSa+sA=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrJPLBmWAGHI/NgBtuhjLxak7yJi+o2G5mAXkjB
 giscvGWCh2JAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayTywQAKCRDRgEFAKaOo
 NuH2D/9KLEMg4y3vUCiQKcw2Ei0VZKJEZehQpmS9fKgRjquyt/w0Z6LlzDz7Px7v+qzeje/LYGX
 2BCJgFpGKtUZq2Xz+NZ0elyYcSiYazlOx4/qrdfLYqyFkThVEnUk1XBmoJuHpBviI+VbqMrWgng
 GWUNAfPgdRuIkbU1i2JwcYF4s7emr1p72t4RsWRYXyJP7EpENigFPQdbkibY4ktrH96MN6Drun9
 squ9Lx9BbTLcGFZjks1L2mLZ0XAjSTB+1CZGHLTJ6wYekMh/G1Ivx3SoIzOXAbmeDdAaDnJ+wXH
 aJAA4NSachD80t7DWOeKyIaBTmLScmX20bAtxT5Sknuo+4HindGc55gh72bbq9ojeieFWDeovqz
 +wnrM45335tdrElPQw2xpKVBEUYUL2zwLPs+zXkI9Hlt6Ve82+whLLGZFg13tn85NHkC5zvISAl
 T/qFArjbvCJqNJB1IXch02Qqks957c77XEpABQQtv3PS5zsU+xxhhgYeV0aKqS2UuXANgxDvony
 CMHwB5enlJFo//ESq5wK7b05LMg/nn8m23l9rjz36rWcPZ+iz/Zrx3Vu6qzfOL+EX9ZhpGiiq1l
 CzN8K3nSf/gnnxHN3ATSJjnUSk+IAV+zTX+EC0hs1Q+bcqHSRz6r9mKw3DV5xSrT5IvF8JVm0ry
 FvbbtzxqBRKQW0w==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 08:46:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20608

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
Antonin Godard (3):
      doc/bitbake-user-manual-metadata: show bitbake-getvar to get variable values
      doc/bitbake-user-manual-metadata: introduce booleans next to string variables
      doc/bitbake-user-manual-metadata: rework the datastore functions table

 .../bitbake-user-manual-metadata.rst               | 199 ++++++++++++++++-----
 1 file changed, 159 insertions(+), 40 deletions(-)
---
base-commit: cad2891a2564f2481ebc5b862035968a5d775679
change-id: 20261215-booleans-changes-cd4f09c30043

