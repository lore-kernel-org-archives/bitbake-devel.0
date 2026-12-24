Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.447.1798073130019861459
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 16:45:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@axis.com header.s=selector1 header.b=YwgBxHvO;
 spf=pass (domain: axis.com, ip: 52.101.70.31, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nlds8AJNs5RKHqIdRbV/+RgJEZjKszqjy4olkNr/PA9mZ7OvDCHU0fpvXp7cSJopXFIlMmyUpDih8kfDSmQHLSlfrxySXKmKtAHAJ3vfOzOPkD+QGZSA+MtQFEuDTbY4lyyFQJVRb7sq8ZaBaEix/jRNgECvOrotEXbYDmjYhyFT2rnEsjTWFIWxWb4685WHFHDMW0Xu+VgJfa1wTYZlp89Z+5sX63D37NmMmd8wdqfhBmUct1vbigsXQavtWRmky+gwxP9JI7UIxfigC4K53yvOu2TS19SPbYEp8YXMspuLhLrfOen1B6SNeUaKzLr8cfZ7WkgwhOGI5Mubr72VAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vL/JGKxj0V8y27tsRNYQE8Sgk5KcCuogzfB3NF/CCD4=;
 b=u63Ng4NWs9Ecm2OvUHzJbXsgnGoizW+n/PZ8tqvOw4QWlkfE8CGML5+fFFtsZGII0J6jXJEFY/JqofNv/wwI3AqAV5Mucih2xUycn0MYPYrxhYoaV2GE8dXwWersGdXoOY8z1vRGuqjNhM1dqHV+7JRO5sN8r5rTeIPs6nwtVz7IUWaiYR/6jCVN3Ppx4e3Ygfe6q3Oej5N2aIu0u+kz9sr5Gp0rsPA7e6XTeREZHEacltaTct8hVpLnwcQrlbCCbK7WupVlmPV+PUyPZd7hgD88nQATkkCd2laYeHvEA2OidoAculh3CA2PnHIyE8WSbMZDDZldB1TLEfanxZQcxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vL/JGKxj0V8y27tsRNYQE8Sgk5KcCuogzfB3NF/CCD4=;
 b=YwgBxHvOsDJnw8OrNQnrMX5gRu2NcxxTZk2/P5FEHQ+18u2Wfj0mvDlsXVVzi8KshcEuzkRm/jZO0aF32Z94+MIruV/m4VtJInp1zjyAg+IsJZ0P2mwlJBamDeTHtihgvNHVBuwFkIoyqyL9pTfXVCWObEbXM2y6uPFKG7Z0R7c=
Received: from DU2P251CA0018.EURP251.PROD.OUTLOOK.COM (2603:10a6:10:230::21)
 by GV2PPFACFA55D3C.eurprd02.prod.outlook.com (2603:10a6:158:401::5dd) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 00:45:20 +0000
Received: from DB3PEPF0000885E.eurprd02.prod.outlook.com
 (2603:10a6:10:230:cafe::40) by DU2P251CA0018.outlook.office365.com
 (2603:10a6:10:230::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 00:45:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 DB3PEPF0000885E.mail.protection.outlook.com (10.167.242.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Thu, 24 Dec 2026 00:45:19 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Thu, 24 Dec
 2026 01:45:19 +0100
Received: from se-mail10w.axis.com (10.20.40.10) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Thu, 24 Dec
 2026 01:45:19 +0100
Received: from se-intmail01x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Thu, 24 Dec 2026 01:45:19 +0100
Received: from pc56063-2339.se.axis.com (pc56063-2339.se.axis.com [10.92.3.2])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id 1D80F20C1
	for <bitbake-devel@lists.openembedded.org>; Thu, 24 Dec 2026 01:45:19 +0100 (CET)
Received: by pc56063-2339.se.axis.com (Postfix, from userid 14323)
	id 14CC412AF96; Thu, 24 Dec 2026 01:45:19 +0100 (CET)
From: Peter Kjellerstedt <pkj@axis.com>
To: <bitbake-devel@lists.openembedded.org>
Subject: [PATCHv2] bitbake-layers: Sort subcommands in help output
Date: Thu, 24 Dec 2026 01:45:02 +0100
Message-ID: <20261224004502.1684871-1-pkj@axis.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: peter.kjellerstedt@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB3PEPF0000885E:EE_|GV2PPFACFA55D3C:EE_
X-MS-Office365-Filtering-Correlation-Id: 00a0b8d0-5668-4df9-b482-08df61572f8b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|82310400026|36860700016|18002099003|10067099003|261009223027099003|261021121427099003|261102123227099003|261021123027099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|261022113327099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: k2i+Rr+eVntoYr4TmCGMdA0v+kjsjQUSl4Yzhyf7IDwsvpzeH6hN0JLPJnIxtl68f8Rynd9nOJ/D55XRuX2GvOMXFBLlmO3XKcb9IjsIdKUkmevoegdfVpTNoGdyLfOC7tsCxQ8KIKTHRKi3+JZBaHhEnoyfFkWqUMATv4U1t//ksm1c7Q17OYcsaA8bV8zq4POJWpUEAotIg24iy8UBS36fSPla7ijE+Kwb2lLLnFO/4sXfib8mcoUh1emNpD+54qnOB5zPCcq0Q0CUCDJzbMZfAvX0lgEiNZlhTBonDYLPoPhoHXe6eHqjboWqdsuJsODiM2VZ+OSiHP7miT3ESuUAvDQfKcxTdCZOZJFEarXW0LQvr65xNq+ti1kyrhixEi7SoMW7Vpq6dYGrZl6l6whJtoldeN2DhjQJmnzJOP6tSMSmMBgFBaPE+3uAyoe1m0XEBxg1o+JnAXdgmByBn9xqKeRm2exOORX7/y7lp+O80n6qmyCQmjq0yayavOpC+LIrsVEWSKOuqEgHURYSYS5ni5DnxtbmxW60l4ItyaBowf6VzE+3snG0vYpSg9ACLJsoqaCIlxQGT70uxPvbrAQboZFUjSc9IDfjX1yjhVn2zQsFiRa7sj7Q4glAZucdGeZPjlz16kPfWKkWAdCbnc6QcQhrLzSUw31Fj7dhj729I7SErKsopk1zklTi27Oz3HMiM/QojRG/Aw55l+8SBQ==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(82310400026)(36860700016)(18002099003)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022113327099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +k7EXUGlvqNnSXpjWKowbn/R94jPVUBpoXjZQje/GkgWgWj4Z0gJwkFjFccW9kb5AYn0feRMj5mfTGwPlRlroxckB6arhvSUsf535jYKHhdDtBHKuwIn+WxXb6gJVB3VbWsgnkkH1nE6AxI95SBtFKuaHTMouKBqxt1ZSlF6raWY7yAQ8eH1psL99Kn4rcoX237PoAFJeDg8z+dFXekdzePJSxn5LdpuZkG4r39W7wemxe6pgeYrh8MlnHgDC8l0R+CgKzG6E5+wbW+kMP3PU4PpcDAS2VpL1KEtFR4JbOJQwPYtmKoy7HHbXyM/UcYpYbkLJkCdqKNTRjznjXRLqv3pikNnZea8gSL7sFFvbS14I6+SwOxYNzUi0dJVsPtHrDyyWXjHTvMzQMBAXxRkii51R5hLQEV+qVyyDIWLPa5hFKdfaslnHrV/Q54c6wVk
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 00:45:19.7127
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 00a0b8d0-5668-4df9-b482-08df61572f8b
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: DB3PEPF0000885E.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PPFACFA55D3C
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Thu, 24 Dec 2026 00:45:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20659
Content-Type: text/plain; charset="utf-8"

Register plugin-configured parsers in name order so that the help output
is stable.

AI-Generated: Copilot, GPT-6.1 Terra
Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
---

PATCHv2: A more extensive change, but it no longer uses an internal
         argparse variable.

 bin/bitbake-layers     | 30 ++++++++++++++++++++++++++++--
 lib/bb/tests/layers.py | 42 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 70 insertions(+), 2 deletions(-)

diff --git a/bin/bitbake-layers b/bin/bitbake-layers
index 671cfe47e..8efec0a96 100755
--- a/bin/bitbake-layers
+++ b/bin/bitbake-layers
@@ -36,6 +36,32 @@ if __version__ != libbb_version:
 
 logger = bb.msg.logger_create(toolname, sys.stdout)
 
+class SortedSubparsers:
+    def __init__(self, parser):
+        self.commands = []
+        self.current_parser = None
+        self.subparsers = parser.add_subparsers(
+            title='subcommands', metavar='<subcommand>',
+            parser_class=lambda **kwargs: self.current_parser)
+        self.subparsers.required = True
+        temporary = argparse.ArgumentParser(prog=parser.prog, add_help=False)
+        self.pending = temporary.add_subparsers(metavar='<subcommand>')
+
+    def add_parser(self, name, **kwargs):
+        child = self.pending.add_parser(name, **kwargs)
+        self.commands.append((name, kwargs, child))
+        return child
+
+    def __getattr__(self, name):
+        return getattr(self.pending, name)
+
+    def register(self):
+        # Reuse the parsers configured by the plugins, in sorted order.
+        for name, kwargs, child in sorted(self.commands, key=lambda command: command[0]):
+            self.current_parser = child
+            self.subparsers.add_parser(name, **kwargs)
+        self.current_parser = None
+
 def main():
     parser = argparse.ArgumentParser(
         description={"bitbake-layers":"BitBake layers utility", "bitbake-config-build":"BitBake build configuration utility"}[toolname],
@@ -57,8 +83,7 @@ def main():
     # be handled by parse_known_args()
     parser.add_argument('-h', '--help', action='help', default=argparse.SUPPRESS,
                         help='show this help message and exit')
-    subparsers = parser.add_subparsers(title='subcommands', metavar='<subcommand>')
-    subparsers.required = True
+    subparsers = SortedSubparsers(parser)
 
     if global_args.debug:
         logger.setLevel(logging.DEBUG)
@@ -102,6 +127,7 @@ def main():
             logger.error("No commands registered - missing plugins?")
             sys.exit(1)
 
+        subparsers.register()
         bb.utils.try_autocomplete(parser)
         args = parser.parse_args(unparsed_args, namespace=global_args)
 
diff --git a/lib/bb/tests/layers.py b/lib/bb/tests/layers.py
index 98dcdcab2..d6649b71f 100644
--- a/lib/bb/tests/layers.py
+++ b/lib/bb/tests/layers.py
@@ -4,8 +4,11 @@
 # SPDX-License-Identifier: GPL-2.0-only
 #
 
+import argparse
 import logging
 import os
+import re
+import runpy
 import subprocess
 import tempfile
 import time
@@ -18,6 +21,45 @@ import bb.siggen
 import bb.utils
 
 
+class LayerCommandTest(unittest.TestCase):
+    @classmethod
+    def setUpClass(cls):
+        script = os.path.join(os.path.dirname(bb.__file__), '..', '..', 'bin', 'bitbake-layers')
+        cls.sorted_subparsers = runpy.run_path(script)['SortedSubparsers']
+
+    def test_sorted_subcommands_keep_parser_configuration(self):
+        parser = argparse.ArgumentParser(prog='layers')
+        commands = self.sorted_subparsers(parser)
+        zebra = commands.add_parser('zebra', help='last command', aliases=['z'])
+        zebra.add_argument('--value', required=True)
+        zebra.set_defaults(func='zebra')
+        alpha = commands.add_parser('alpha', help='first command')
+        alpha.set_defaults(func='alpha')
+        self.assertIs(commands.choices['z'], zebra)
+        commands.register()
+
+        help_text = parser.format_help()
+        self.assertLess(help_text.index('first command'), help_text.index('last command'))
+        self.assertEqual(parser.parse_args(['alpha']).func, 'alpha')
+        args = parser.parse_args(['z', '--value', 'test'])
+        self.assertEqual((args.func, args.value), ('zebra', 'test'))
+        self.assertIn('layers zebra', zebra.format_help())
+
+    def test_duplicate_subcommand_rejected(self):
+        commands = self.sorted_subparsers(argparse.ArgumentParser())
+        commands.add_parser('same')
+        with self.assertRaises(argparse.ArgumentError):
+            commands.add_parser('same')
+
+    def test_bitbake_layers_help_is_sorted(self):
+        script = os.path.join(os.path.dirname(bb.__file__), '..', '..', 'bin', 'bitbake-layers')
+        output = subprocess.check_output([script, '-FF', '--help'], text=True)
+        names = re.findall(r'^    (\S+)', output, re.MULTILINE)
+        self.assertIn('add-layer', names)
+        self.assertIn('show-recipes', names)
+        self.assertEqual(names, sorted(names))
+
+
 class _LayerBuilder(bb.cookerdata.CookerDataBuilder):
     def __init__(self, topdir, skip_fragments=True):
         cfg = types.SimpleNamespace(prefile=[], postfile=[], tracking=False,
