Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.6])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14808.1798386507106767377
 for <bitbake-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 07:48:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@axis.com header.s=selector1 header.b=NG7WRKgp;
 spf=pass (domain: axis.com, ip: 40.107.130.6, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dUUHluXnGXp7v0FAdslwEKg5pUov8vkdKce9raCN9Lxk9yswTMiRPPNszNwBgD2woKsfc9E1DdISTD4rk7+KTC1LjB879jr29PEsyDhIMeZEwd/RxnlmNoBLAUkPSuRlGJPSMHC8W2UJ5jp362aTVii2/pvZIoWL5q2yMjQgLgTtdUVEgff6wfVznLAnJ7r4rYYzFQ0qEkXoV0j1qInvUr9AteVmXfWAOUGjxuv3JsqXGbBkdajrg1DytoXn6RrGY778mZSMaJvQFghldlOZ/XvyijitgzZ8gc/LA95+9HKo2jUa9ImNPK9q1iNRhxEFdg1Ci85bZA+7BerfTSaqMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GuLTMuSLaQD2v7++/CoCaKuMnLq/SABSxC/gC94VpFc=;
 b=FGhHSVvmgGVi9XRaA8fOXBcqRxHT+PbQyCtx045AFqDnTk4iaHvKf/xkxnZchlUBkxRM3lNpcyd7fmEhssxf6iQJAYAw/Xvb+w0QnjNwqOuuzRetWHJwlOwSZFMthUCG5I0IR3VxICkVNntSYKHiWd2VtfPCyUWwdCWBohCVib5TkcJhIXRRLHkQbWM8TJJMRiGiY+M37o+rXFUVaiN5mEpTPwvVzZam49I4eUV5PYY6shNeCfXYDsRtkEc/vTNxEFJEfvch8iTzDg+iP8JAtPXiw/7OdnXIoSLZCBFHeJ/9Io/v8UK8qk7kRLlm9lPic7aJAszuSgnTX/j+5EDLSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GuLTMuSLaQD2v7++/CoCaKuMnLq/SABSxC/gC94VpFc=;
 b=NG7WRKgpLA9GvdLfmkB9U1AHo62/hrjC8Y4M8BeVGvBqcVm51K8wY8/v7kN87SJYPbVeyn7Ct2Slvmq/fglURbyMR9FPxhwPdRK5tCetwLAbb/GuL3lWa2WZGuvD2LvmSz8iIVbfM9M0AyAA5Q+BAV05Z5zWj4PejHPbMYCdMM0=
Received: from DU2PR04CA0178.eurprd04.prod.outlook.com (2603:10a6:10:2b0::33)
 by VI0PR02MB12010.eurprd02.prod.outlook.com (2603:10a6:800:323::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 15:48:20 +0000
Received: from DU2PEPF00028CFC.eurprd03.prod.outlook.com
 (2603:10a6:10:2b0:cafe::86) by DU2PR04CA0178.outlook.office365.com
 (2603:10a6:10:2b0::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Sun,
 27 Dec 2026 15:48:20 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 195.60.68.100)
 smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 DU2PEPF00028CFC.mail.protection.outlook.com (10.167.242.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sun, 27 Dec 2026 15:48:18 +0000
Received: from se-mail11w.axis.com (10.20.40.11) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Sun, 27 Dec
 2026 16:48:18 +0100
Received: from se-intmail01x.se.axis.com (10.4.3.243) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Sun, 27 Dec 2026 16:48:18 +0100
Received: from pc56063-2339.se.axis.com (pc56063-2339.se.axis.com [10.92.3.2])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id EF7A2189
	for <bitbake-devel@lists.openembedded.org>; Sun, 27 Dec 2026 16:48:17 +0100 (CET)
Received: by pc56063-2339.se.axis.com (Postfix, from userid 14323)
	id 0317A12B2F9; Sun, 27 Dec 2026 16:48:17 +0100 (CET)
From: Peter Kjellerstedt <pkj@axis.com>
To: <bitbake-devel@lists.openembedded.org>
Subject: [PATCH] AGENTS.md: Make the AI-Generated example follow the documentation
Date: Sun, 27 Dec 2026 16:48:13 +0100
Message-ID: <20261227154813.3379357-1-pkj@axis.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: peter.kjellerstedt@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028CFC:EE_|VI0PR02MB12010:EE_
X-MS-Office365-Filtering-Correlation-Id: b90895db-6ce8-4570-f07d-08df6430d3cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|261223233116899003|23010399003|1800799024|82310400026|376014|18002099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261026121527099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: jO5Z4zqSJ9+sztK3EM2JeyxE4IK98n6hqPo3noD3TpRmKjOcSI+S16276DxBpN8LxINLbHO1pnL8VNhF50++mzsJi+jxHAeowsawSdrwhT94sGVu/cWbNCi/l41n+zmRsGT3rBtk52UohsgPZA3NcfaOVmsq8GSINu9pgvae7IQXbSLl+ABJuf14I5PuV9E08FPiynh8qKToJyhyE6B/VpLFlGVdvWalIGgihXRIxQA/pJcJ2nh4vP816ZwkJapqzJ/NOz2dd4+unVShXxIfhed5zkAA7EsjX29rB5/JSizjcduUZfbs33zztHhbEAnKTGqC5GCxbmAtskAl/RRslalSAeVdUR6Shi/xMVdNu7efMp+cmdPzHprc5uiWHjqg78xxbysFB22msJYn4oVqZHKIsJN56ASr9LvJLlBWXCfK+4e9uo8qTCWIWBjETy2gH++6/ir8XNYrAy+mLIPnAT3dqbRxtl1RPQKwMwBgQBPmcioWWxOW5CpWBLHtLGJ71R9afwL9OtsaRkeBzD+LKiezDBeCQsY3OOFosZ/bbNgXAPwEgBLrdJUOmd98KlOpoRu1lrpIHG9CvUtrSOQkyOArB701VGnAlGOSjQRf1/ynhWdZx2rpc0nfjtIjz5YQZqVqDB22JCw6IrYm0T0xBw==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(261223233116899003)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026121527099003)(261026140227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: u1C3TfYRtAvQmre6nQWmfEWmBZXekcVxr1kzDholFJ+DvPw2aTiyn+1utvEzK7nUkr35/l0j9GLnDFbAAMk9oakY7ASnhv3N9z2mRA37yNDp5wbEJ7niYo50wJT/mpkpXQA+cfIBRTZmR/p3uWJCLHZ6vYLXJ9dbrO2946KwT3AwAlKU4ZpwwPq/Di6MOngUWdR430iRMnZG6kj6TKoDUypum7CVskTMaj77nwgT+2XRDIv24AvimswLdJU9h8kTJTs/XlXBKc1MAolNlD0qooty3PCB5xsMxBvGJcsyoSeJ4VPc36Ks5khxqeJtx2ucOsABnAlX2weDohGyxb80KmzvXl8STOUBI5HZ3kDu20ouxQHTuSHhcnid/l8yaVnAhkDUv0zfkXpJca0o+8V83075noE0ACyfSH9Vb5uIoosm/9F/VbW0bCiz6Hk3OFK+
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 15:48:18.4037
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b90895db-6ce8-4570-f07d-08df6430d3cc
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028CFC.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR02MB12010
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sun, 27 Dec 2026 15:48:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20663
Content-Type: text/plain; charset="utf-8"

The documentation for the AI-Generated tag [1] specifies that is shall
"identifying the AI tool or framework and the specific AI model used".
Update the example to match the documentation so that AI agents include
the expected information.

[1] https://docs.yoctoproject.org/dev/contributor-guide/ai-assisted-contribution-policy.html#in-patches-and-commits

Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
---
 AGENTS.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/AGENTS.md b/AGENTS.md
index 833eca7f6..cb9fefdd4 100644
--- a/AGENTS.md
+++ b/AGENTS.md
@@ -31,12 +31,12 @@ Guidance for AI agents working in the `bitbake` repository.
 
 - **Mandatory**: any AI-generated code/commit must add an `AI-Generated:`
   tag line in the commit message, placed *before* `Signed-off-by` (if present),
-  naming the tool used, e.g.:
+  naming the AI tool or framework and the specific AI model used, e.g.:
 
   ```
   component: Add the ability to ...
 
-  AI-Generated: Uses GitHub Copilot
+  AI-Generated: Copilot, GPT-5.5
   ```
 
 - Also add a code comment or other in-patch indication that the code is
