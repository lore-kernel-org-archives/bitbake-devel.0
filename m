Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1185.1796252130326088946
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 14:55:30 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=ffe1ROrH;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C09D71516
	for <bitbake-devel@lists.openembedded.org>; Wed,  2 Dec 2026 14:55:26 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 2961E3F86F
	for <bitbake-devel@lists.openembedded.org>; Wed,  2 Dec 2026 14:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796252129; bh=EMTEw9qe8DMKXQLSv08ttZ0HepOkaKrEbN83Z/rr9l0=;
	h=From:To:Subject:Date:From;
	b=ffe1ROrHuQLgt0KM3/hK2UYLXZvv86KyAkgHf6EOdYk4niCGszbyhUMGmjgtOKR+h
	 fk/yp8fu4/BTVWKiwNsFa/CewJnr/DNL3PlhFDGDAGLzxBsG+YHbleGUt0H70tTdCb
	 V0l6j5E5ZuI5nx8WHrDXBIO1ZbhBuQ4p0LT4fVY8=
From: Ross Burton <ross.burton@arm.com>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH] bb/fetch/__init__: remove redundant imports
Date: Wed,  2 Dec 2026 22:55:26 +0000
Message-ID: <20261202225526.577721-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 02 Dec 2026 22:55:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20524
Content-Type: text/plain; charset="utf-8"

These imports are no longer used, so remove them.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 lib/bb/fetch/__init__.py | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/lib/bb/fetch/__init__.py b/lib/bb/fetch/__init__.py
index 76e0778d1c..f67955a674 100644
--- a/lib/bb/fetch/__init__.py
+++ b/lib/bb/fetch/__init__.py
@@ -14,15 +14,13 @@ BitBake build tools.
=20
 import os, re
 import logging
-import urllib.request, urllib.parse, urllib.error
+import urllib.parse
 if 'git' not in urllib.parse.uses_netloc:
     urllib.parse.uses_netloc.append('git')
-import operator
 import collections
 import dataclasses
 import subprocess
 import pickle
-import errno
 import shlex
 import weakref
 import bb.utils
--=20
2.43.0

