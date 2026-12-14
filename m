Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.78855.1797264850207584891
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 08:14:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=nTrZg3Bv;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 180DBC0A2B9
	for <bitbake-devel@lists.openembedded.org>; Mon, 14 Dec 2026 16:14:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AF90260223;
	Mon, 14 Dec 2026 16:14:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6E433103C1824;
	Mon, 14 Dec 2026 17:14:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797264846; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=XcGiiy7+WsBQKFHLiWcW/5coWfZwdRpw05GvnTBmwYc=;
	b=nTrZg3BvYvrTdV72q+sHQIqyESnsPbZ1wq1nMWIPF7UyHgSsKMFhF1l2sU6me0+bpG1kuE
	wKqG9AQ8q4Uc3RX4hZQ6KgsoC3l1aXU3VruEOqzNysm15XWNNEkmfwub3LRpFj8/YOFr3d
	v06TGfmEmCdP4J3lmrvE6pNBAiZWEw9cck/2fJtPDaJ45Seec5N/M9J46PAL+3YkY7Pvm7
	tmqmwiiOhCajKbD4JeuexGheZB6ys7m0wxyTdN3qSYFI8hTBaiB0Xulq9SWgna87Up5wC4
	2E0YelUaPpDXaAzf2LZFkbIzSnfmoHRO9uvfESefmgEgzjwxT3dWewiW5teFFw==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Mon, 14 Dec 2026 17:13:57 +0100
Subject: [PATCH] doc/bitbake-user-manual-fetching: warn about exposed
 GITHUB_TOKEN
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-github-token-v1-1-6ac3c72a9612@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqAIBBA0avErBPSQrKrRAuzqabAQi2C8O5ZL
 d/i/xs8OkIPTXaDw5M8bTaB5xmYWdsJGQ3JIAohueAVmyjMR8/CtqJlUktVK1WPJZeQkt3hSNe
 3a7vf/ugXNOF9QIwPy8ku6HAAAAA=
X-Change-ID: 20261214-github-token-6a698998f316
To: bitbake-devel@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 docs@lists.yoctoproject.org, Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1807;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=coPByk3E3xYwzal+J3fkpPU3F9TjzMU6mQUBnWhZceY=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrIBXHlPsQVVy7v3RLSo1Rr0wX/ebBsgC4cs+Df
 oS/kmkuSKqJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayAVxwAKCRDRgEFAKaOo
 NsehEAC1rHQLk4aYdLgEn+AbS3la7K0lWCgRZ+KGMVq4w0m58W/9BZkjo3Lu1w4RG34svaqTU0y
 fr+U/ed+FIY+FvrOcagYBKKYVpYgF5wht1VU39eYa0chJiueAJsIktpZ17dEAe459zcmswThh6e
 UKFxuWgxJ5ZjUgWxseGOjLuAOLjMkxxCweDfqkeUUajFsj9z9yPJ3c1rKcm98yeD/XsZDNLWC16
 JzMStf4IerUAfyV02AAdPHNqJDYas7A5Tn6szTyex1+kcTw40xvMzJCKTlYNEugjIYZZpOkGXFF
 Y0dUIC9F6+7YRtxIkjNmDgxGQj3LDnxV27+IjU5kSIuQMXqW41IOKDu9abS0l4ldJtG/KdinRQv
 tfbYvUIcSKqFsXBqQWzKSmgq5/kuXLRo93CGhqAkBLGud69X/tQae99Q5V9eiXXiOS/ENph5t/R
 9mLU6tiB4xXxjK9cKGUgwaARZtQ5z0ngfCH0vw0XmWGwubjY/v90WhMgNkkVgKOQ25QzoyBwFJX
 ksNdeKRiMb/5PPXxf/sHY6IScxW0aAoQyiTr4Un2DRZotsAPSM5o1oebimd/cbc/VMkoLncKsHc
 zjkzPnNSfNM5zAImC6XgLEhKT+1CsmZVEky1uUquJVstuvJn9psXh1ONc9GW4GmmOLPk5SzB8aX
 +rjiMI/xXS9DJCQ==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 14 Dec 2026 16:14:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20572

After commit 71ca83bdd541 ("fetch2: add GitHub Codespaces support"), add
a warning note to GitHub codespace users regarding the value of
GITHUB_TOKEN being exposed in log files.

[YOCTO #16141]

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 doc/bitbake-user-manual/bitbake-user-manual-fetching.rst | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/doc/bitbake-user-manual/bitbake-user-manual-fetching.rst b/doc/bitbake-user-manual/bitbake-user-manual-fetching.rst
index 9f00545d1..59b84e8bb 100644
--- a/doc/bitbake-user-manual/bitbake-user-manual-fetching.rst
+++ b/doc/bitbake-user-manual/bitbake-user-manual-fetching.rst
@@ -448,6 +448,16 @@ Here are some example URLs::
    easy to share metadata without removing passwords. SSH keys, ``~/.netrc``
    and ``~/.ssh/config`` files can be used as alternatives.
 
+.. warning::
+
+   Using `GitHub Codespaces <https://docs.github.com/en/codespaces/about-codespaces/what-are-codespaces>`__
+   is supported and implies the use of a ``GITHUB_TOKEN`` environment variable.
+   The value of this variable is passed to the Git fetcher thanks to commit `71ca83bdd
+   <https://git.openembedded.org/bitbake/commit/?id=71ca83bdd541f70737a3a85f05e40c222611af2f>`__.
+   The content of this variable may be exposed in the log or run files when
+   executing BitBake. It is left to the user to redact these values where
+   appropriate.
+
 Using tags with the git fetcher may cause surprising behaviour. BitBake needs to
 resolve the tag to a specific revision and to do that, it has to connect to and use
 the upstream repository. This is because the revision the tags point at can change and

---
base-commit: a9571f6fb93022b699a4babbc02e8e5d5fa10df7
change-id: 20261214-github-token-6a698998f316

