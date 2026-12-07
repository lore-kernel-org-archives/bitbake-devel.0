Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12280.1796633258225297193
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 00:47:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=Vsl9ZVh0;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 39EC24E418E6
	for <bitbake-devel@lists.openembedded.org>; Mon,  7 Dec 2026 08:47:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0F9E8602E2
	for <bitbake-devel@lists.openembedded.org>; Mon,  7 Dec 2026 08:47:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D065911EA1BD5;
	Mon, 07 Dec 2026 09:47:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796633255; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=oXARhSojdO4SQ78esN9+MxDAAFuScx0TrUjtzoHa1Xw=;
	b=Vsl9ZVh0Zux+jKedY1E72NKxabkOb8SNP6o1gETKygjOOKkHcaMZkKmGnvou4SmKU+qgoi
	tiilj5nJ8ISLHCY6BBk/JB5qDcOSy7V+GbkFhSvAUG+gybUhe3KgiFGON9gKwMp/mRAowH
	2UL6gkb8B0rMm6yjZZuO9BfRQkpqVmCW1eVM3rsUNpWA0k7NHrdNw1bftO0WCEACh/kFjp
	ufFZJyRRQcuDJErj9fptzZ7LYTvTKg8/4GhxF0xxE8nGHcX1R60I8qLR4GVvLQnCjp/Uid
	0YamEtqtQrn7OseVDEZLOxB+Wkzh8gV3SvInOhrMxYkQnR5HWzKLfu3HjKjmRA==
From: Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH 0/2] Add optional auto-completion support for bitbake
 programs
Date: Mon, 07 Dec 2026 09:47:20 +0100
Message-Id: <20261207-argcomplete-v1-0-f2a77c59d460@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqEMBBF0a1IjQ2kImTgVqQHSXzaJf5IbBHEv
 Rvb4Rnce1JCFCSqi5MidkmyzBlcFhS+bu6hpM0mo41loyvlYh+WaR2xQcFbx5Zb41lTLtaITo7
 /rfm8Tj8/IGzPgq7rBjESZulvAAAA
X-Change-ID: 20261203-argcomplete-eb6a161d2b10
To: bitbake-devel@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1365;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=W2ts891YJ23H3bWiwDloTl//+VnYKQClvQmOuX5JzK0=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrFnKd2iSzjVR02dqy6fPax1a8aKWzSR+uf0RI3
 bsysJfjPWaJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaxZynQAKCRDRgEFAKaOo
 NuqJEACg5S3TOiSmdMo0i8XnYKx3RUG0cKQAL/rw7GmAwzcC6DwD1Z+0k8u8X5lT/PtuzGY7UiP
 soUTyfIyp3qortsFT5FrvPYk95LP1hGXO1MeGrd6ObPolPDMiPl14Vgmq7BgQ2BSVLQnhdqtKg/
 /HdFVBh0huSvoucVGv8JUcboS7afH7RxaHkr+pJBvUUu5G7/II2KEfS62fSN3iLJtEAvwLi4kuf
 T0gWYKDvg0LHb/4u6YhzB/+uVkg4yKAbld1ojIWUEVYe8hipPAHCdBJVgfOdWx3l3kGQulQF2bx
 HR7dI85z96DWTw6SUag0J8a1be4zAQmdKJ3yGTuYc2nU4b50M2u4DXFf7B9t/+Kaw6b2nZ2JRfY
 Hels588QdL2lDJqMSTV+BK04jli3vfOrMFt9au5r1WLbi3d6q1FXU/9RwTXtLXarF087capbGYt
 B+y1Xl+qA6nnjJ0wLGP1lNIcRnZlfyEyflWYr0j4LhrboDjQ3jy5rrycwNRlG4f11jML4DMul/p
 cjFbVXo/qINsIknjLCkXDE9TNNDlCyKNDqDgVLzJagvSf/2gAm0reZPFilEnzTKa1FeQWQPdoWM
 DE6pbaBM9H/yCblmuHi1/KOKlr8s2Cx35pfM6ck/MBpbxmSWqeXbRBgZ1LcW4W+QjKmorkaGbqX
 SwH3pibo9OTZfwg==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 07 Dec 2026 08:47:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20541

This series:

1. adds a helper to make it possible for the bitbake programs in bin/ to
   offer auto-completion to users with argcomplete.
2. add a call to this helper to programs in bin/ that use argparse.

argcomplete[1] is a Python utility that can be installed on most systems[2]
and be enabled globally with:

 $ sudo activate-global-python-argcomplete

Or per-program by adding:

 eval "$(register-python-argcomplete my-python-app)"

to a .bashrc/.zshrc.

Users that don't have argcomplete are not affected by this change, the
helper quietly `pass`es and the program moves on.

[1]: https://pypi.org/project/argcomplete/
[2]: https://pkgs.org/search/?q=argcomplete

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
Antonin Godard (2):
      lib/bb/utils.py: add a helper for argcomplete
      bin: add argcomplete support for most bitbake programs

 bin/bitbake            | 5 ++++-
 bin/bitbake-diffsigs   | 4 ++++
 bin/bitbake-getvar     | 5 +++++
 bin/bitbake-hashclient | 4 ++++
 bin/bitbake-hashserv   | 5 +++++
 bin/bitbake-layers     | 3 +++
 bin/bitbake-prserv     | 3 +++
 bin/bitbake-setup      | 4 ++++
 lib/bb/utils.py        | 7 +++++++
 9 files changed, 39 insertions(+), 1 deletion(-)
---
base-commit: d9773f7a91b09d5ebe04549d300d0937bc626aff
change-id: 20261203-argcomplete-eb6a161d2b10

