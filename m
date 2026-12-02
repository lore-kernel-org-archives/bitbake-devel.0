Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37213.1796221528998115871
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 06:25:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=MKcZ9g0k;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 9B05F4E41845
	for <bitbake-devel@lists.openembedded.org>; Wed,  2 Dec 2026 14:25:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6831E6075F;
	Wed,  2 Dec 2026 14:25:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CB34111EA1B47;
	Wed, 02 Dec 2026 15:25:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796221526; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=cQjHtVyAptllcU1Q9GTvkAgtW/jy/IHis16Al/gZNhc=;
	b=MKcZ9g0ky6vEza1QJVk+TSHlHeL/GvJ77Db9CdTPqnvj7VLWBtNb33015kRMpHg6Rvc8wg
	MV/e9pilKvKX9YrTwcmtM1HZs0Guae2pRVuCtumhjmaYVgOUTRYg2cATRkaxP4L1aRuz/h
	4mzJwBjMVhpVBcpW8Ii4JTZ5K9oLL3i1f3YDtxIhj5Ur5oZFmU1U/IfpDqQsMQszcj9vY3
	mYg93An7P9ibkvpSpTx4MaRYVBQbPU7WECnLLYNWPIt/dYUDUjvVZTFGjC4JuZyYr5uYDc
	n1MYZSn4UTq8LHsVAtUOXg664Bc39ur4X76E5fHuhQw6oqLPHUHrbmc9t3lxPw==
From: Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH 0/9] doc: refresh after layer configuration format changes
Date: Wed, 02 Dec 2026 15:25:03 +0100
Message-Id: <20261202-layer-conf-doc-changes-v1-0-266a5f5d51ad@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBCF4auUWTuQNFCiVxEXyWSiI5JIxopSe
 ndju/zgvX8B5SascBoWaPwWlVo67GEAuoVyZZTUDaMZJ2udwUf4ckOqJWOqhPtI0VufYzi6xOS
 gn5+Ns3y28PmyW+d4Z3r9a7CuPx3vLz56AAAA
X-Change-ID: 20261130-layer-conf-doc-changes-818fba93dec3
To: bitbake-devel@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 docs@lists.yoctoproject.org, Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1437;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=iuhOEjzFSJOt4lW1e+bjApKZgiODAMzo6symU0of/r4=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrECpIiuZEiE+oaXCGbmpKhitycKEEsntKQcEdP
 Tzqs6UoL6GJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaxAqSAAKCRDRgEFAKaOo
 NhQDEACvb0U3NvKlUndGWKTPfmtq8I8zVnA+Gna0oksVjbwCYBgZ4J+Aw2dmaZoxUf7f92vvKA3
 VQkykIcbXXGMiHGRUgxp56OL4tjJrQsGnoLI/BMU/5ZJ0vvcCrfthyNfgsPlf05tDuSoX23LEk1
 z4wELIJ2Yy6JX/WxEtz77iesAUfikUJ8pdtn+VuROhgAZo3d9tWOj7HIiOqpLRSiIWDZDAe+Bc5
 ZaNQFAl6NEAlYSR/Ji5wksT/lbX19aUFhftO7RmxpehbGeqSvW9rR7m0ll6J3lcv7Cr9nmYboBV
 3SLQ8bFOy7A0GueGQRH25BL52xgPDK2a9DR8i1xMid/gt9L8VNmsY+jA3i/iyEInmPPAcyfJMEu
 LQmH13hziYG9zMiK376py90eJs9Z1riMZcaBEqSq8L+MLyhUEJGiUZ399SQwnNSOjUs/ZIF3pZB
 2BsAEYGFpeNph5qnuVrsKG1/l5259+eYBpR5sKtbPiPVT6CXL/py7yQIJ5xcgxXFPjx16r9mTMe
 TF8JJn0Md8NqdWSZL3TmnfiMRCq7t1++rkg2sfPh2YGs7RkioP3CzQ7Sqco5/rLbO0qO2J6/bQs
 qiBz9iGTGpFL6s0mHTtVuZn6/l0ATNag+BWO9k5U29oLHjKHDZwP8sxq8i8WhHW+/T5ipuevgoC
 sNFbkvC69Vs+nmQ==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 02 Dec 2026 14:25:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20514

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
Antonin Godard (9):
      doc/bitbake-user-manual-ref-variables: document LAYERSERIES_CORENAMES
      doc/bitbake-user-manual-ref-variables: rework the DEFAULT_PREFERENCE definition
      doc/bitbake-user-manual-ref-variables: refresh LAYER* variables
      doc/bitbake-user-manual-ref-variables: BBMASK: refresh definition
      doc/bitbake-user-manual-ref-variables: drop documentation for BBFILES_DYNAMIC
      doc/bitbake-user-manual-hello: refresh the layer creation walkthrough
      doc/bitbake-user-manual-execution: refresh the Locating Recipes section
      doc/bitbake-user-manual-execution: add a Dynamic Recipes section
      doc/bitbake-user-manual-execution: add a Parsing Order and Priorities section

 .../bitbake-user-manual-execution.rst              | 149 ++++++++++++++++----
 .../bitbake-user-manual-hello.rst                  |  26 ++--
 .../bitbake-user-manual-ref-variables.rst          | 152 ++++++++++-----------
 .../svg/layer-dependencies-1.mmd                   |  14 ++
 .../svg/layer-dependencies-1.svg                   |   1 +
 .../svg/layer-dependencies-2.mmd                   |  15 ++
 .../svg/layer-dependencies-2.svg                   |   1 +
 7 files changed, 236 insertions(+), 122 deletions(-)
---
base-commit: 4a1b464811e14dd8ad311e86d7299c8d98dd4428
change-id: 20261130-layer-conf-doc-changes-818fba93dec3

