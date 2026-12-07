Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12496.1796633258904290105
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 00:47:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=STHZlcUf;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 705F64E418F1
	for <bitbake-devel@lists.openembedded.org>; Mon,  7 Dec 2026 08:47:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3F4DA602E2
	for <bitbake-devel@lists.openembedded.org>; Mon,  7 Dec 2026 08:47:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7C3B011EA1BF6;
	Mon, 07 Dec 2026 09:47:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796633256; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=e7aYcQkV7Ufx1hzDegE06UiOvxEzOrfYmiFlQ/+ZZCE=;
	b=STHZlcUfbFMniprE1NypT8KT807mUSuBzzk27jxC8Zb4PNtm0wcXR167OKiB2deL1Gryva
	bY/JCwN9X6sA+tboeM0ZxFrDcME9+8ShOTYYMONS+h0233jPT3tE3fVxfIGYoNrS9TC5OM
	kixKPgEs+HaS0E6bTal+m1lWKUBubDjkTfZH0E4wj5sPTRWLgBbDeL8D2XPNqlZONItLHT
	JpuBVIDMjcpptdiTXX4W249vqDuhxLxkJQ3bh8ayBWH97+uwSen42horh/fo455j/iKcIG
	93jpvKJHNojmfBWJtNXTCicAHPXhzTARxDKPrLAmrvJBXDBm4TCUm1PEywa/Xw==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Mon, 07 Dec 2026 09:47:22 +0100
Subject: [PATCH 2/2] bin: add argcomplete support for most bitbake programs
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-argcomplete-v1-2-f2a77c59d460@bootlin.com>
References: <20261207-argcomplete-v1-0-f2a77c59d460@bootlin.com>
In-Reply-To: <20261207-argcomplete-v1-0-f2a77c59d460@bootlin.com>
To: bitbake-devel@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7567;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=h+gjwjjrvN6BrVYwLdwWpMOLPk7jqkmElU4ug38Lnms=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrFnKd6K6pKMLwPw91MbOqf67VI6ITf4pxwjewR
 /LAw/2pYIaJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaxZynQAKCRDRgEFAKaOo
 NujqEACq65RdnoFgjXfn0FPoG9FL5+XIIA7ine3P0nX0EN3YHB82Mu6pwS9k7JqGOp6X87G3Ht5
 GTzMkEvow5VElJiXwkHp03DKF7V+fKj4gsceAjOQXdH6P/QUIiMdqBZurmwmoSm+ISw0PwVFsZw
 AzFVBkNwy2CVABskcM8ra2rJ4IJeAEwpnV18IqWUr22hb2jKHJyh+ErI7WO65EPImcm7NcZfx/m
 +6XBp6pxpHX49feIq+vpFwWgINlvE9pwIytj9SjNCDrNVU2dJAOREZo3Sw0fsqhEQItjQ8TCjH/
 dDxmlLSfThRMt0F4C1PZ6lIxF9LDnuRVfKWKKYkrvNhPhiC1ztFGVtiCin7GovmquaRtRscYr6j
 m4Qu4u/vtMKIOd5OhPYxhFI7fkfYTBSiYN4KhR4uWSQO3jpLd/y//w+nxhTbUmtdVViIdwxngOW
 6xgEFmFJtUeB19grecqwj+5/Ss/EsZ3a9nOFhhdXFkISyZpV5qTStS4+RjzM7maI9q5m9GcG88Z
 xIa2BtMmofCvCoKN+6pf9NdD1e92B4tuyNZH5RFY3WiyBHfCwZ/Hsh6Pu4Ub+qQu23TB9Ng2Kva
 20iD+GexksxQtpWupp7A4gstMNo8TMS+M1J2wVyox7xVWH/+CT0sEU8o9Y1U2SLdgQcPBclUmDO
 rqQW4yNY+sdkk6Q==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 07 Dec 2026 08:47:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20542

Use bb.utils.try_autocomplete() to provide users with completion support
when they have argcomplete installed and configured on their host. This
is added for programs that use the argparse Python module for parsing
arguments, which is the only backend supported by this module.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 bin/bitbake            | 5 ++++-
 bin/bitbake-diffsigs   | 4 ++++
 bin/bitbake-getvar     | 5 +++++
 bin/bitbake-hashclient | 4 ++++
 bin/bitbake-hashserv   | 5 +++++
 bin/bitbake-layers     | 3 +++
 bin/bitbake-prserv     | 3 +++
 bin/bitbake-setup      | 4 ++++
 8 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/bin/bitbake b/bin/bitbake
index 71bc3791a..a2ad9b2d8 100755
--- a/bin/bitbake
+++ b/bin/bitbake
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # Copyright (C) 2003, 2004  Chris Larson
 # Copyright (C) 2003, 2004  Phil Blundell
@@ -22,8 +23,9 @@ try:
 except RuntimeError as exc:
     sys.exit(str(exc))
 
+import bb.utils
 from bb import cookerdata
-from bb.main import bitbake_main, BitBakeConfigParameters, BBMainException
+from bb.main import bitbake_main, BitBakeConfigParameters, BBMainException, create_bitbake_parser
 
 bb.utils.check_system_locale()
 
@@ -33,6 +35,7 @@ if __name__ == "__main__":
     if __version__ != bb.__version__:
         sys.exit("Bitbake core library version and program version mismatch!")
     try:
+        bb.utils.try_autocomplete(create_bitbake_parser())
         sys.exit(bitbake_main(BitBakeConfigParameters(sys.argv),
                               cookerdata.CookerConfiguration()))
     except BBMainException as err:
diff --git a/bin/bitbake-diffsigs b/bin/bitbake-diffsigs
index 99660d5cc..516036f8b 100755
--- a/bin/bitbake-diffsigs
+++ b/bin/bitbake-diffsigs
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 
 # bitbake-diffsigs / bitbake-dumpsig
 # BitBake task signature data dump and comparison utility
@@ -22,6 +23,7 @@ sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(sys.argv[0])), '
 import bb.tinfoil
 import bb.siggen
 import bb.msg
+import bb.utils
 from bb import __version__ as libbb_version
 
 __version__ = "2.20.0"
@@ -155,6 +157,8 @@ else:
                         help="Second signature file to compare",
                         action="store", nargs='?')
 
+bb.utils.try_autocomplete(parser)
+
 options = parser.parse_args()
 if is_dump:
     options.color = 'never'
diff --git a/bin/bitbake-getvar b/bin/bitbake-getvar
index 7f4d37456..71a417a69 100755
--- a/bin/bitbake-getvar
+++ b/bin/bitbake-getvar
@@ -1,4 +1,5 @@
 #! /usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # Copyright (C) 2021 Richard Purdie
 #
@@ -19,6 +20,7 @@ sys.path[0:0] = [os.path.join(topdir, 'lib')]
 
 import bb.providers
 import bb.tinfoil
+import bb.utils
 from bb import __version__ as libbb_version
 
 __version__ = "2.20.0"
@@ -35,6 +37,9 @@ if __name__ == "__main__":
     parser.add_argument('--value', help='Only report the value, no history and no variable name', action="store_true")
     parser.add_argument('-q', '--quiet', help='Silence bitbake server logging', action="store_true")
     parser.add_argument('--ignore-undefined', help='Suppress any errors related to undefined variables', action="store_true")
+
+    bb.utils.try_autocomplete(parser)
+
     args = parser.parse_args()
 
     if not args.value:
diff --git a/bin/bitbake-hashclient b/bin/bitbake-hashclient
index ce5fd173f..553eb0a5d 100755
--- a/bin/bitbake-hashclient
+++ b/bin/bitbake-hashclient
@@ -1,4 +1,5 @@
 #! /usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # Copyright (C) 2019 Garmin Ltd.
 #
@@ -43,6 +44,7 @@ sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(__file__)), 'lib
 
 import hashserv
 import bb.asyncrpc
+import bb.utils
 from bb import __version__ as libbb_version
 
 if __version__ != libbb_version:
@@ -419,6 +421,8 @@ def main():
     ping_parser.add_argument("-q", "--quiet", action="store_true", help="Don't print each ping; only print results")
     ping_parser.set_defaults(func=handle_ping)
 
+    bb.utils.try_autocomplete(parser)
+
     args = parser.parse_args()
 
     logger = logging.getLogger('hashserv')
diff --git a/bin/bitbake-hashserv b/bin/bitbake-hashserv
index 3e68b6a20..9d8e8e68d 100755
--- a/bin/bitbake-hashserv
+++ b/bin/bitbake-hashserv
@@ -1,4 +1,5 @@
 #! /usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # Copyright (C) 2018 Garmin Ltd.
 #
@@ -12,6 +13,8 @@ import argparse
 import sqlite3
 import warnings
 
+import bb.utils
+
 __version__ = "2.20.0"
 
 warnings.simplefilter("default")
@@ -134,6 +137,8 @@ The following permissions are supported by the server:
         help="Enable SO_REUSEPORT, allowing multiple servers to bind to the same port for load balancing",
     )
 
+    bb.utils.try_autocomplete(parser)
+
     args = parser.parse_args()
 
     logger = logging.getLogger("hashserv")
diff --git a/bin/bitbake-layers b/bin/bitbake-layers
index c1eafb22c..da2d166d6 100755
--- a/bin/bitbake-layers
+++ b/bin/bitbake-layers
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 
 # This script has subcommands which operate against your bitbake layers, either
 # displaying useful information, or acting against them.
@@ -27,6 +28,7 @@ sys.path[0:0] = [os.path.join(topdir, 'lib')]
 import bb.tinfoil
 import bb.cooker
 import bb.msg
+import bb.utils
 from bb import __version__ as libbb_version
 
 if __version__ != libbb_version:
@@ -100,6 +102,7 @@ def main():
             logger.error("No commands registered - missing plugins?")
             sys.exit(1)
 
+        bb.utils.try_autocomplete(parser)
         args = parser.parse_args(unparsed_args, namespace=global_args)
 
         if getattr(args, 'parserecipes', False):
diff --git a/bin/bitbake-prserv b/bin/bitbake-prserv
index 8ba246c07..183554d56 100755
--- a/bin/bitbake-prserv
+++ b/bin/bitbake-prserv
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # Copyright BitBake Contributors
 #
@@ -15,6 +16,7 @@ __version__ = "2.20.0"
 
 sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(__file__)), "lib"))
 
+import bb.utils
 import prserv
 import prserv.serv
  
@@ -88,6 +90,7 @@ def main():
         help="Upstream PR service (host:port)",
     )
 
+    bb.utils.try_autocomplete(parser)
     args = parser.parse_args()
     init_logger(os.path.abspath(args.log), args.loglevel)
 
diff --git a/bin/bitbake-setup b/bin/bitbake-setup
index 6b02558cc..8336ef11c 100755
--- a/bin/bitbake-setup
+++ b/bin/bitbake-setup
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 
 #
 # SPDX-License-Identifier: GPL-2.0-only
@@ -29,6 +30,7 @@ sys.path[0:0] = [os.path.join(os.path.dirname(bindir), 'lib')]
 import bb.msg  # noqa: E402
 import bb.fetch  # noqa: E402
 import bb.process  # noqa: E402
+import bb.utils  # noqa: E402
 from bb import __version__ as libbb_version # noqa: E402
 
 if __name__ == "__main__":
@@ -1404,6 +1406,8 @@ def main():
     parser_settings_unset.add_argument("section", metavar="<section>", help="Section in a settings file, typically 'default'")
     parser_settings_unset.add_argument("setting", metavar="<setting>", help="The setting to remove")
 
+    bb.utils.try_autocomplete(parser)
+
     args = parser.parse_args()
 
     if args.debug:

-- 
2.56.0

