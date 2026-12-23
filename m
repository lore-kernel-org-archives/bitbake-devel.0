Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4867.1798005149436473415
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 21:52:30 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@axis.com header.s=selector1 header.b=eGvbmmtq;
 spf=pass (domain: axis.com, ip: 40.107.159.13, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iQIxT+hfMCKy8yyeVbNDYVsSH/3Frh7TKhaYob4q6jp5bkZrlGkZnvWQgozfn7M+BnzZpi2CPi/W5eLc5ZXc+6EL44t+/3O9ghrKh0O3/eE9Ti2TtGfcWx0VYROGjmg7bFjr1Eckt9T2w6TuOknxd3MIlo5PuzesY8TNX4owbEQcuMlZICycpe+dsBsXSJ6Jg6yaIotPCF4CYeZMT0R8FJOXfwldsjqLv2NscuNHhtDc0bbLOZHlSqnN/DtgkfwUhGMhBQHXoAfiTvKF+gILqzhtnE/HEfFzL5+LFM1xo/dsl8iDm01PXCmVsxVCeUtsgYLXFSM9KXfLp/dXQWWSOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KG3XQ9rcS8aa8zInG4Xju+9UuH/yv0xue49R3lbC79k=;
 b=B4kSnwrVJVQPZHX7lTRayJeubvLZlZuwkW0oyaoGTX6rKph9zzerpwqpCuQhBePGhTowvpoI6Hsy5rawklVIYAO6sgdVkCwBIl+noQWgU9AS8qxaTaDGW+UfCHnLejotO7CyNnAjkOqOb7Acj2U+IN7FZ5JELRckFr8g3pb3GFlNCsmzKAq5pw+A58jpUNbYHnURfDPnR7BoEGXa8ZL0pk4KFAW2CR0zXkzsE9gdnG3CZBbk900/TRe1o+C+2ApMLmR7Hq2huDtSJMWC33fs49RfjLfeyTq7aZdJoIr1LftBZYt8S1KjLs9bRhLIByZylztQJ60fmQ1RIHylf2tJGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KG3XQ9rcS8aa8zInG4Xju+9UuH/yv0xue49R3lbC79k=;
 b=eGvbmmtq+AmID4wmgicu17ZyDoI9cZ+0OXYL2jSdWtlQg2o8gYbj9T0Pv63yPENWc0wF03JlqaB/AEgNxz5nKrqvMN321l3eZ5YHjhvl4jB0eF8nD0FiJZbMN1qfciIi3NF/BgzdocFQW1DIGEV8KBJGRupzGCeOCr+U/7Djp3I=
Received: from PA2PEPF000851CB.FRAP264.PROD.OUTLOOK.COM (2603:10a6:108:1::85a)
 by DU0PR02MB7851.eurprd02.prod.outlook.com (2603:10a6:10:343::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 05:52:23 +0000
Received: from MAD0EPF000008A8.eurprd04.prod.outlook.com (2603:10b6:140::1b4)
 by PA2PEPF000851CB.outlook.office365.com (2603:10a6:108:1::85a) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Wed, 23 Dec 2026 05:52:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MAD0EPF000008A8.mail.protection.outlook.com (10.167.241.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 05:52:21 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Wed, 23 Dec
 2026 06:52:21 +0100
Received: from se-mail10w.axis.com (10.20.40.10) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Wed, 23 Dec
 2026 06:52:21 +0100
Received: from se-intmail01x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 23 Dec 2026 06:52:21 +0100
Received: from pc56063-2339.se.axis.com (pc56063-2339.se.axis.com [10.92.3.2])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id 413FC2116
	for <bitbake-devel@lists.openembedded.org>; Wed, 23 Dec 2026 06:52:21 +0100 (CET)
Received: by pc56063-2339.se.axis.com (Postfix, from userid 14323)
	id 3905912B074; Wed, 23 Dec 2026 06:52:21 +0100 (CET)
From: Peter Kjellerstedt <pkj@axis.com>
To: <bitbake-devel@lists.openembedded.org>
Subject: [PATCH] tinfoil: Respect the client logger level for server events
Date: Wed, 23 Dec 2026 06:52:19 +0100
Message-ID: <20261223055219.1598511-1-pkj@axis.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Return-Path: peter.kjellerstedt@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008A8:EE_|DU0PR02MB7851:EE_
X-MS-Office365-Filtering-Correlation-Id: ed04850b-7816-4106-b095-08df60b8e9a4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|56012099006|11063799006|6133799003|261009223027099003|3023799007|18002099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: ptCLmH/aRGrM6YME/NYz8EtiV2wB6GiJoEtkLJGDpSVCQQJo4PLA8fp05Rd4qwWdh1GCI49NrtASynbb9JX5mxVKhYF94vqQpsKQpW8OIp8hXOp8/jIeCRf6ogUlwTZVsZ1nXi+kvi/XrIZk5+Z1hNUlubHHqYV1PgioyiaVdXwZmmNtIhRx83UHQoa78robZpot6kGXpe223zsatiisQJ8JzEBLz+I22UiJToveuO8XgCEAETPhoGAc8V9v/tId8bpRV0z3ErCDRjqSrUp8sGXLzP95AdL3wWE00HP6nn8HskDK8GiStFutMeqhRicO4WGA67Y8Lt/K9/iCQojlGPC/Q7ghiwSwOExBybrXWfBh+s26VA+UVOR+kdy/HxMDcqcPnMbfp6F+Vn4/tcSWm/3u72aTUNjwKdmZtSSl9kKiLU0MaCtNz90DxAgM5AnalxHaxeuOCe9jK5levmeSnLXDZShwXmCc3hFtIewxPZ2wufizHEGAzyoj0xOxEXVZH0s/SX4An1S6JBXq+fKVq2nmn02O4O7ZKilRkVT62dA+8mSPMrT250CtgROxjgPzUrGfsMKMd2koXS3ueFpnvMcmuNsYP46HxqOd2vlst7+jETpJpOkJRkFGUnoSUYtDXvQ8VJygrsF3bSam57+/Ph4lvriNEzsuAi8Sa7MZV70qd1fJPlGZByQXByz6lZ9rV95++YvGnWlv6udkJN6CYQ==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(56012099006)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6dMbm1Uj+8GR2msCRq94zTj/Je2CnkRx9hHCMFJ/qs1c00Wh+h4bRiDryE1udL3IhLnBT+D6xSjuGvTPQtWtxeRY9vYoQB94L127hOi8BwD5M1OlqQ6BblSqFkXb6l8ZLNzS+Ya92mtFFVINXs7FiuXa8lLKcW9YH6D+geHy97Bt4EEWvIXPdZCA9P7pJhmOCZgpBeOtuDY68zEqNAlAueFjYA7fKthDLSTrGMWu6qYspeaMO/1GTiggt6tTFs7864UCsX4W3EH34ACC4KM+qMCCkm4Z75uRbAAj4G3enxMdiCihF61H6tey1PPUGlsDpe0w+e9y/V7eINjiK+jOwZXNxXYmQHZKc41k1PnuaxyJa6KM04tipifckRAq3dY3UIHNuHA4Y3sU7hoUhcIHZ2NZJpCcKQsH4cTItg91WT03NtPfi9S2zY8V6LPWAR/d
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 05:52:21.9147
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ed04850b-7816-4106-b095-08df60b8e9a4
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008A8.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR02MB7851
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 23 Dec 2026 05:52:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20650
Content-Type: text/plain; charset="utf-8"

Filter server log records by the client logger level so, e.g.,
`bitbake-layers --quiet ...` suppresses all warnings while retaining
errors.

AI-Generated: Copilot, GPT-6.1 Terra
Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
---

I noticed this problem when I ran
`bitbake-config-build --quiet list-fragments --enabled` and despite
the use of the --quiet option it still output a warning (about a=20
HOSTTOOLS_NONFATAL that I still have to fix), which messed up the
output.

The proposed solution and test case are all AI-generated, and I can
only confirm that the warning no longer shows when the --quiet option
is used.

 lib/bb/tests/cooker.py | 38 +++++++++++++++++++++++++++++++++++++-
 lib/bb/tinfoil.py      |  6 +++---
 2 files changed, 40 insertions(+), 4 deletions(-)

diff --git a/lib/bb/tests/cooker.py b/lib/bb/tests/cooker.py
index 290dfc483..9db514fd6 100644
--- a/lib/bb/tests/cooker.py
+++ b/lib/bb/tests/cooker.py
@@ -8,14 +8,50 @@
=20
 import unittest
 import contextlib
+import io
 import os
 import subprocess
 import sys
 import tempfile
 import time
-import bb, bb.cooker
+import bb, bb.cooker, bb.tinfoil
 import re
 import logging
+from unittest.mock import Mock
+
+
+class TinfoilLoggingTests(unittest.TestCase):
+    def test_server_log_records_respect_logger_level(self):
+        output =3D io.StringIO()
+        logger =3D logging.getLogger("BitBake.TinfoilLoggingTests")
+        previous_level, previous_propagate =3D logger.level, logger.propag=
ate
+        handler =3D logging.StreamHandler(output)
+        logger.addHandler(handler)
+        logger.propagate =3D False
+        self.addCleanup(logger.removeHandler, handler)
+        self.addCleanup(logger.setLevel, previous_level)
+        self.addCleanup(setattr, logger, "propagate", previous_propagate)
+        tinfoil =3D bb.tinfoil.Tinfoil.__new__(bb.tinfoil.Tinfoil)
+        tinfoil.logger =3D logger
+        tinfoil.server_connection =3D Mock()
+        tinfoil.server_connection.connection.runCommand.return_value =3D (=
None, None)
+
+        def run_with_level(level):
+            logger.setLevel(level)
+            records =3D []
+            for record_level, message in ((logging.WARNING, "warning"), (l=
ogging.ERROR, "error")):
+                record =3D logging.LogRecord("BitBake", record_level, "", =
0, message, (), None)
+                record.taskpid =3D 0
+                records.append(record)
+            tinfoil.wait_event =3D Mock(side_effect=3Drecords + [None])
+            tinfoil.run_command("test")
+            value =3D output.getvalue()
+            output.seek(0)
+            output.truncate()
+            return value
+
+        self.assertEqual(run_with_level(logging.ERROR), "error\n")
+        self.assertEqual(run_with_level(logging.INFO), "warning\nerror\n")
=20
=20
 class _BitbakeSubprocessTestCase(unittest.TestCase):
diff --git a/lib/bb/tinfoil.py b/lib/bb/tinfoil.py
index e37cf88ef..8b257cac7 100644
--- a/lib/bb/tinfoil.py
+++ b/lib/bb/tinfoil.py
@@ -116,7 +116,7 @@ def wait_for(f):
                                 result =3D False
                                 break
                             if isinstance(event, logging.LogRecord):
-                                if event.taskpid =3D=3D 0 or event.levelno=
 > logging.INFO:
+                                if (event.taskpid =3D=3D 0 or event.leveln=
o > logging.INFO) and self.logger.isEnabledFor(event.levelno):
                                     self.logger.handle(event)
                                 continue
                             if isinstance(event, bb.event.NoProvider):
@@ -606,7 +606,7 @@ class Tinfoil:
                 if not event:
                     break
                 if isinstance(event, logging.LogRecord):
-                    if event.taskpid =3D=3D 0 or event.levelno > logging.I=
NFO:
+                    if (event.taskpid =3D=3D 0 or event.levelno > logging.=
INFO) and self.logger.isEnabledFor(event.levelno):
                         self.logger.handle(event)
         if result[1]:
             raise TinfoilCommandFailed(result[1])
@@ -963,7 +963,7 @@ class Tinfoil:
                                 result =3D False
                                 break
                             if isinstance(event, logging.LogRecord):
-                                if event.taskpid =3D=3D 0 or event.levelno=
 > logging.INFO:
+                                if (event.taskpid =3D=3D 0 or event.leveln=
o > logging.INFO) and self.logger.isEnabledFor(event.levelno):
                                     self.logger.handle(event)
                                 continue
                             if isinstance(event, bb.event.NoProvider):
