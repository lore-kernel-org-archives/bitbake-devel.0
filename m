Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6567.1798108110513286915
 for <bitbake-devel@lists.openembedded.org>;
 Thu, 24 Dec 2026 02:28:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@axis.com header.s=selector1 header.b=XpSKQwkL;
 spf=pass (domain: axis.com, ip: 52.101.70.41, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w4j8p4KH3Ha3/uyzb3C+Yilm6YAcLaCzfiI5m0s4wAYdtdWwWu2EF6y2cDnaEKVxx4s8LJFMX00cF//4aKhq8SKNW+LhbKa/aLLJ2Qv8OYARBB0/Rtdzd+LdT7ckImVbzSTzvgmMF7qgqCTxQSZUYcsVYc7fpYh8Udjqe+rE2TPYhUXsRm0fyWHI0YJzWabxmsJfPLSULg0OEyvR2HhsSyeTWST43Dezo9GP2Qa6OtAg5NDqXSkRa5HNY73yyNTqbP2krIihDigWnofYEHziPpkC0IT7w+YwxEt/pVmNC+uyxZ6dC65G8BTP/qaemvdgrPlcOkIHuG7E0nLfXF8H4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U4JvWr9PL0qZ/jXV5gKHNdOHGT2q7ShQAnVSy75UEwg=;
 b=LQNQlgsD0Jd9OoFWE7FiZRrqgfdTdi9XYdYNYvkLSmQ1gE2RUVPIANdWmpP1F+R9YzI4tSQ/dXXt42rzrtvvBJ/VXWHK5iUwSAmTmpChg0ZoFendZfMBMIwzpjQsV0lQYZN3kxSocusW5P1Tt08urLdekz7MYUVaq5ktyCwOqYAqQxAq11JvVMM8tRsl42ry/rfkej+OIwwNAlHNhGcGnxop//6EvHvipCY0sxLC86ybg67g/NE17Il59hLWMDQq/wVMAbXRko/xbDpQeujikm7sRKnJhy8DpEaMX9oTMAzxSuktpVKk43jtCFVtiat4bCsABsprql5KKMDDFanNug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U4JvWr9PL0qZ/jXV5gKHNdOHGT2q7ShQAnVSy75UEwg=;
 b=XpSKQwkLZudLlLhiSPPE7y+/8uuCq5gzcTh/htE+TIiit4G8JS1t2xxIVi6CMi/d1Vh2+aij27D7xn4jEb51p1/nHGXW5MQZeJ5XMD+4jkTHiXE+lRtsmn2e5pkpSr7eXnLPq8pRmdoS+A4Boti+d0IVX26czlyrVjRomPGhKOs=
Received: from PR3P191CA0008.EURP191.PROD.OUTLOOK.COM (2603:10a6:102:54::13)
 by GVUPR02MB11842.eurprd02.prod.outlook.com (2603:10a6:150:32c::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 24 Dec
 2026 10:28:24 +0000
Received: from MI3PEPF0000847E.eurprd02.prod.outlook.com
 (2603:10a6:102:54:cafe::8) by PR3P191CA0008.outlook.office365.com
 (2603:10a6:102:54::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 10:28:23 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 195.60.68.100)
 smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MI3PEPF0000847E.mail.protection.outlook.com (10.167.240.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Thu, 24 Dec 2026 10:28:22 +0000
Received: from se-mail11w.axis.com (10.20.40.11) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Thu, 24 Dec
 2026 11:28:21 +0100
Received: from se-intmail01x.se.axis.com (10.4.3.243) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Thu, 24 Dec 2026 11:28:21 +0100
Received: from pc56063-2339.se.axis.com (pc56063-2339.se.axis.com [10.92.3.2])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id D2C6E263C
	for <bitbake-devel@lists.openembedded.org>; Thu, 24 Dec 2026 11:28:21 +0100 (CET)
Received: by pc56063-2339.se.axis.com (Postfix, from userid 14323)
	id C781212B035; Thu, 24 Dec 2026 11:28:21 +0100 (CET)
From: Peter Kjellerstedt <pkj@axis.com>
To: <bitbake-devel@lists.openembedded.org>
Subject: [PATCHv3] utils: Make the order plugins are added by load_plugins() deterministic
Date: Thu, 24 Dec 2026 11:28:17 +0100
Message-ID: <20261224102817.1890531-1-pkj@axis.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: peter.kjellerstedt@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000847E:EE_|GVUPR02MB11842:EE_
X-MS-Office365-Filtering-Correlation-Id: b5653236-4262-421c-52bd-08df61a8a2c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|36860700016|23010399003|376014|82310400026|1800799024|18002099003|10067099003|261102123227099003|261102124527099003|261021121427099003|261021123027099003|6133799003|261026140227099003|11063799006|56012099006|261022075727099003|261028144727099003|261022105027099003|3023799007|261026121527099003;
X-Microsoft-Antispam-Message-Info: 713yv9Ay4paUc6Bx/JhZwQTjLviM03osN8KnfwoURKX05+lIdrIl5T+bcKXWnTjWolA9wMJmNaH4XrxU4v0JD5QCBi8f6hISugBvweomzyQDEXBxLvaGZmxr6hCx9TuL3R9Pgv7p+B/7De6AAKyDnbGGafxzSUu2cDFIUY7zJZf2lu3XrYdm4v/IrHnocpynxiHNLc4Y+0jb1XgNG4Vi5YWbcPhBCT+gKaGncWRUyoK+G4j6oSMzAb0hGZHGOHy9zxmQRMNSjL3VAaTJG9gUyIVOYltytNvo4LqnsmmQY5Uvkc4l3FrLyyo1sgRkQbsD8tloGTXArShXUHRAGVwMQ3nEpVl9VpXAv4qVPkvXkWUGVhQud7DkJlPf0HAgXHPkXZaBYrwtvAYBbfmQbmnV7n76ZLALC+gSVmf5pd4mir9pcQPYH4qpfwks4OYTYH9Hfaz78ifNX9jsgHlvF/aZ/WNpR1NFasxxitoenX9es598NBHz86we6p0wzwLWHX3MLeMllD4dWkCVR2+y051nXJYQaU4G7+mpEpCzY2S9p/A1X70Hm/P91fygNh7ALvrel1MPdldBHPGCtaoDopx3L0KwMstHJPwNICO+XtVNuibZP/ETYfBUDAIAGUz58p/1cPb68D0gtxSdRhkvns594qfsrih1HoUl8tvvGKV1myHyNig9shOEvLGQwYqPaHkM+D2oqRnzYlF7EpjkjHd/tQ==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(36860700016)(23010399003)(376014)(82310400026)(1800799024)(18002099003)(10067099003)(261102123227099003)(261102124527099003)(261021121427099003)(261021123027099003)(6133799003)(261026140227099003)(11063799006)(56012099006)(261022075727099003)(261028144727099003)(261022105027099003)(3023799007)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: s6qRWEQZSrg9WeYc2Ohuj0jPBUFIyxUyvtHM8oI1iuXvSymoKT2gjyJc9gb8BEu2y3JfFW1qEeZxd1qQBCfPxqWDW8Qf+9zpC9BvGEej9MG/v9k+d7Ik5WJSAxg7f/tusg3VP1zNhjknrEyQjMTzFXS680rQW6hIObtxQ3f8coN5hx1sb2ZMRShRxLhoYfOdZ3SZPxJZfljYG1b04av5FUcFAEWYJgxW0s8zSDOVibHLprtZ79W/OCxqGZHjajUQN4IR31RXIY46j3yxNHVBL4vQYbH76lr5vvqQ72DWt1od5JNn5MXqg7eJqXpkIzV0iZm3b3brq97OeoH92Lg8lqG2PXogMesks41NDb4kL3SVYJy0PUCi7cTI4k0h1ayQQ8yEmEP5PaT9Gcr+e/Fd7ODPU3y8e4vfMcdRxRf2bO9MB902YmM/kZOo2hFjD+5b
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 10:28:22.2566
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b5653236-4262-421c-52bd-08df61a8a2c5
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000847E.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVUPR02MB11842
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Thu, 24 Dec 2026 10:28:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20662
Content-Type: text/plain; charset="utf-8"

The use of glob.glob() caused the order of the plugins added by
load_plugins() to be nondeterministic, which resulted in the order of
the subcommands shown by, e.g., `bitbake-layers --help` changing with
each invocation.

Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
---

PATCHv3: Sort the plugins loaded by load_plugins(). It will result in a
         semirandom order of the subcommands shown with, e.g.,
         `bitbake-layers --help`, but it will at least be deterministic.

 lib/bb/utils.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/bb/utils.py b/lib/bb/utils.py
index 8fa4bcf9d..573e54830 100644
--- a/lib/bb/utils.py
+++ b/lib/bb/utils.py
@@ -2117,7 +2117,7 @@ def load_plugins(logger, plugins, pluginpath):
                 for ext in python_extensions)
     files = itertools.chain.from_iterable(expanded)
     names = set(os.path.splitext(os.path.basename(fn))[0] for fn in files)
-    for name in names:
+    for name in sorted(names):
         if name != '__init__':
             plugin = load_plugin(name)
             if hasattr(plugin, 'plugin_init'):
