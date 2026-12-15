Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.101237.1797345597250010003
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 06:39:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=ScpeMQ3T;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1E7F94E419CB
	for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:39:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E81C360080
	for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:39:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7EAD1103C1298;
	Tue, 15 Dec 2026 15:39:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797345590; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=UplVNQQ0c0D1NGQ87wmN6/M2lE7QNXoY+fokiHvFwjA=;
	b=ScpeMQ3T0lXCTCprgZBT4wVMYOq4jmeETUXmLD5fLFGhRPf2bTtP87UmE6ME08F6Udlbix
	Ui7s+f0rgaq/UuG1eI4hXDuBB3ITY6Sh6QHywympoRk0/BILFuMmvQPeSwXZs2NZwXA0qo
	lb/jVipwyc5wRf0duZ3ApRVfwL1qPP1UXDbCzsIL0vu434eP8pAlyxjOzxdjg8XcJl98q5
	JIYVhfbpMW/UhLQ5fJkZHKmNO1+umy6kMOK6HZh7ycziR9KcwIIZ6ltjiKZXno17n/ijvP
	QykgsrA+BJTf9OY8WfRG4N0c6qkg0CEm5hPZpiDCNtJbwt+dVROpEpPw0YZiqg==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Tue, 15 Dec 2026 15:39:41 +0100
Subject: [PATCH] lib: data_smart: differentiate booleans when emitting
 variable info
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-emit-boolean-v1-1-fbd7ef233e21@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3dTczBLdpPz8nNTEPF3TVCNjy8RkAwOLRHMloJaCotS0zAqwcdG
 xEH5xaVJWanIJyAyl2loA7BN8+XAAAAA=
X-Change-ID: 20261215-emit-boolean-5e239ac008a7
To: bitbake-devel@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3360;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=8MfH2AckM+Kbh8u9wgfU7qJ2R1ZbkkOb8xjEkNAw5m8=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrIVEt71VjHUQbDDGFIC5pZnd9H2ZSJje4stH11
 kqWkf60lVGJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayFRLQAKCRDRgEFAKaOo
 NuE4D/4jdr33wO8HwP1RxUwZnmZKg6p8b7Y+w3zOif/3ghFV7f7vuwOcpCu1Vp50RSVo3kQwxIv
 slrJhGEylaalDit49nHn5U5GryFE/1xcw48IA4xJe5TZf0YDzbKi5+MJ6038D/CJaHPLXQWjf00
 /CjbrD1Un1uPElWXLFNnIC7t72EaE/7qYL5ZbcCuYVoqRvoH88/R0g1RjtgboZbvg2aWoZxLTZG
 NIHW70giB26GuyEL9dr7kyII4zW05z3FsDeYR97ookPAqbBTBHNMYYPlI4QvxUaK2SiPo9e4Dkv
 KTK+J4nrV4D7fCliNANE0v2fARIcbqMdW3djVyJubcRxDDweqR16RUbabnzEaPkObgwIYc3pwum
 zD4rX0+ILwS6EP0UO9rP58hbDbgC1L0D8HTQQr6/vfvHE+ccndruFWQ4JwmI72NOYdUZQR5PV/1
 wYD8paZ+TVf1ukk4sL3/LrMIkSZDoSY1FTKiJ2JMPLInXT2fDDcgmqiZkIjJm5/3lzSKTFnYdCT
 qw+3N8NBEHPucmH4T/8wTmE3VospWBseODHWVIh3njpQsym3E1BVooiCtiCGtbojGwFi4VDq2+2
 D11+//IQeKKwqRBGEGBL4vCOiknCWyTHznDMYLgMKbKn42Py+AuVYF5gKJJFm90d3FwvZGYAdoq
 t1Q8+y/kKsCX//w==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:40:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20583

When emitting information about a variable, differentiate the case where
the value is a string and where it is a boolean. This makes the history
of assignments more accurate to what is set in the original file.

For example:

 $ bitbake-getvar -r example FOO
 #
 # $FOO [3 operations]
 #   set .../recipes-example/example/example_0.42.bb:16
 #     False
 #   set .../recipes-example/example/example_0.42.bb:17
 #     "foo"
 #   set .../recipes-example/example/example_0.42.bb:18
 #     True
 # pre-expansion type:
 #   bool
 # pre-expansion value:
 #   True
 FOO="True"

This shows that FOO was assigned to a boolean first (False, no quotes),
then a string ("foo", with quotes), then a boolean again (True, no
quotes).

The pre-expansion value also shows what the type of the variable is
before expansion, but "pre-expansion type:" makes it extra clear. The
pre-expansion value is still shown just before the actual value, to
avoid breaking habits.

The final value is still enquoted: as the emit_var() docstring says,
this is supposed to be sourced by a shell. Therefore we cannot remove
the quotes as it would otherwise break scripts depending on this output.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 lib/bb/data_smart.py | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/lib/bb/data_smart.py b/lib/bb/data_smart.py
index a44bbc003..9463312b7 100644
--- a/lib/bb/data_smart.py
+++ b/lib/bb/data_smart.py
@@ -332,6 +332,9 @@ class VariableHistory(object):
                     history.append(loginfo)
 
         commentVal = re.sub('\n', '\n#', str(oval))
+        if isinstance(oval, str):
+            commentVal = '"%s"' % (commentVal)
+
         if history:
             if len(history) == 1:
                 o.write("#\n# $%s\n" % var)
@@ -351,14 +354,20 @@ class VariableHistory(object):
                     flag = '[%s] ' % (event['flag'])
                 else:
                     flag = ''
-                o.write("#   %s %s:%s%s\n#     %s\"%s\"\n" % \
-                    (event['op'], event['file'], event['line'], display_func, flag, re.sub('\n', '\n#     ', str(event['detail']))))
-            if len(history) > 1:
-                o.write("# pre-expansion value:\n")
-                o.write('#   "%s"\n' % (commentVal))
+                val = str(event['detail'])
+                if isinstance(event['detail'], str):
+                    val = '"%s"' % (val)
+                o.write("#   %s %s:%s%s\n#     %s%s\n" % \
+                    (event['op'], event['file'], event['line'], display_func, flag, re.sub('\n', '\n#     ', val)))
         else:
             o.write("#\n# $%s\n#   [no history recorded]\n#\n" % var)
-            o.write('#   "%s"\n' % (commentVal))
+            o.write('#   %s\n' % (commentVal))
+
+        if oval is not None:
+            o.write('# pre-expansion type:\n#   %s\n' % (type(oval).__name__))
+            if len(history) > 1:
+                o.write("# pre-expansion value:\n")
+                o.write('#   %s\n' % (commentVal))
 
     def get_variable_files(self, var):
         """Get the files where operations are made on a variable"""

---
base-commit: 6631d5b75820c1988361fb7ffe4bdb953d262aad
change-id: 20261215-emit-boolean-5e239ac008a7

