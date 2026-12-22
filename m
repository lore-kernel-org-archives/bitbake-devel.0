Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.30])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3207.1797967283424360033
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 11:21:23 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@axis.com header.s=selector1 header.b=L5z3YIKA;
 spf=pass (domain: axis.com, ip: 40.107.159.30, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=imSPaK1xdfN5jfUGRnRCRl782NgH/Uicjpkzu+PFo009LcFvF7rY4is/wMSsup2W0vlBG3Ig2ydudXJimciuImWW1iAPiHQ7XOD6NQDI55eC4Oc+dSQDPwZZkMyceIEPIYX6GHQ6SIgS4o/IgTwq0ObNkN/DMfFOrfC7++W71/CdHdfnOUKENdM3mLUofpj6LszpKfiM9vnSmJjMKv2VqKTynTCrSPd8XrUPSsZiw+62bT3RjluH3+w2iFibe2fN+RpsEGu6JbBflBz0p0WmwFu/DdRO9R3LwM3C4cQcXyQae3E0T3Q/SICKjjmbEaH0OoAfUE+vfevuYEOAtn0yAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LEsuBdNFAF2+athSIiwrSTPWiGKdTjdTbp87WXlR73I=;
 b=gJ7PBpdCrygD6CvQdwLzZ+wPESL2MGUiu9eM7e0jdpoHiZNzDFuPzSedbl/MWXRgmzjoECqkCqDRxLRkcBgDgWOh0MHqr9huT8978lFK3Pjtc3j9BQL/ckmvyZ9+V1tSk1gnF4vnQDpQEXCjB1mJAidSRSxN5qtc3UbvIvBsHX3QhsZdLSiOxpKRNDbCMLxjjOssHw/yb1wEzWuHnrGNCqAApRCQ0MsxDoP9JG/ZWXeFyajFPkA7KUbWkDHZOwzaQWoZQcC7sq8WCMJ9T0ZHw/E0yh3TVVGwRgAzCMMYhcxxUbLlGMOmrnobA/ik6OwFCfPJ5GPr1RIgXuZtGr7t+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LEsuBdNFAF2+athSIiwrSTPWiGKdTjdTbp87WXlR73I=;
 b=L5z3YIKAWjaCaedpjeSQ27giiO5kvH2gkbc6yqCj6VASIjK6SGyxvkF0UrU3j7lXs+Z0Y8Jlv+64Qb22W8QdWF3pDPdlikqrziyIKBs+9lGI93xV70kMya/xz5FVdzjijNbqs6bX9tSa4e5ouswucEXu3GT4H6Fb5p/uFiqnmm4=
Received: from DB9PR06CA0028.eurprd06.prod.outlook.com (2603:10a6:10:1db::33)
 by PR3PR02MB6284.eurprd02.prod.outlook.com (2603:10a6:102:7f::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 19:21:18 +0000
Received: from DU2PEPF00028D11.eurprd03.prod.outlook.com
 (2603:10a6:10:1db:cafe::5a) by DB9PR06CA0028.outlook.office365.com
 (2603:10a6:10:1db::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 19:21:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 DU2PEPF00028D11.mail.protection.outlook.com (10.167.242.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 19:21:17 +0000
Received: from se-mail11w.axis.com (10.20.40.11) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Tue, 22 Dec
 2026 20:21:17 +0100
Received: from se-intmail02x.se.axis.com (10.4.3.243) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Tue, 22 Dec 2026 20:21:17 +0100
Received: from pc56063-2339.se.axis.com (pc56063-2339.se.axis.com [10.92.3.2])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 2535028C2
	for <bitbake-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:21:17 +0100 (CET)
Received: by pc56063-2339.se.axis.com (Postfix, from userid 14323)
	id 2155612AFE1; Tue, 22 Dec 2026 20:21:17 +0100 (CET)
From: Peter Kjellerstedt <pkj@axis.com>
To: <bitbake-devel@lists.openembedded.org>
Subject: [PATCH] bitbake-layers: Use the correct tool name when reconfiguring the logger
Date: Tue, 22 Dec 2026 20:21:12 +0100
Message-ID: <20261222192112.1297794-1-pkj@axis.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Return-Path: peter.kjellerstedt@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D11:EE_|PR3PR02MB6284:EE_
X-MS-Office365-Filtering-Correlation-Id: 9224b660-bce9-48dd-9552-08df6060c0b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|376014|23010399003|1800799024|82310400026|10067099003|3023799007|261021121427099003|261028144727099003|261022105027099003|261021123027099003|261009223027099003|261026140227099003|261102123227099003|261026121527099003|11063799006|56012099006|18002099003;
X-Microsoft-Antispam-Message-Info: osb3X8IzTLXRLWEOKbsGAYs81Ux32uDzHdmEicUkwEH1Ljgic5EuBKGQr7mVaNszrLCkLMI1h2JsLppnW/3kYyaUKfleKo8mIYKPixNHNl6Fr3QjQdWJlp8Dk+i4JbWcUYqCAor4ZIafxONFS651L91T7qdxXKlaPp2GyXh4MljuqkhPS/gGbrraaiQolOUOR7T2QXZera72ejMRRP0rDx/CunpHQEqhwxTW852EGLYnSKxCZ4XK4ecjvzQSMmGlrBdoer8vspe3NZKtZrkSkr9nbIyTQgbF9Somta7L3zBx1S7oBfkSHGvU5oNYA9kusUkgwu9SACoYHrfDLdpsDbVon6mey1plF0oql1t/S6YLNy9TVplqINbLds7sJtxEUvgtkN2tcgc3nf0xU95ZUpZ8kTDhRWE3Zqb1tu/YX165w2ZGkx4Unlp3fvbtwD1ThW4t+WUGjqD9AvCnVhC1ddycEbGa2p4I16bwfMMGbNeVgwKV0yGjrddOgrqwM13ydzQIAecKJm1jeS6DOfzFrnAT6fxEZB02kNCd/zP6R+mIRfRqyjX5RfvwCmYFib37g9aiuXnNaeXFO31944jP6/DwOkriTFYONrfwViUIgw15MO77yE0AZwJlXnNpZlqxWJGBgjZTXK4G2pYtGzGlQH6TApi+uowmy27RBAnQb4a01CNrcg88PTJqeoGLjd6nmdS04li1L25KekZlZD+vGA==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(23010399003)(1800799024)(82310400026)(10067099003)(3023799007)(261021121427099003)(261028144727099003)(261022105027099003)(261021123027099003)(261009223027099003)(261026140227099003)(261102123227099003)(261026121527099003)(11063799006)(56012099006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: RTT7EktyqFM0jhcd+M1IA3rw/rrzb7Gb34CSIrboOWwt2XHnqGSh6Ekm7zG5Hh7wC3HWGDg49JVL9r3Cs4tWblvd4lnw60I1KgSP4lJpQlnz7++HiEuHJVF6kgky7GJulZLMYKA9fXeTuZsFcGaIK9UlN6dc5g+jltGcf4j3ItgSGUVomOAqA3kBC8dl5UeqoMKNnVt8p0Ng1YWlXCqhdtbsC3sydwPBGbOFQtHxz8eAy89x4egDRPYRFNEOugg6Uqp6ycds3Z9TAJjnPenDvVvuelqGAvB0M3ycsb3O6GHH5/9jZJcS04KNaTPAeHfJdJc6qO7iLTDE8/NjW9ksf4d4LBmhX7awy7oqBTArEBneXQKwknmRVGucm1Ev38feaV+KeVcpIiIHqmaH3JvXHK8bxHMj6JVig+qTTEe1tgDu5IcZJOYc+ZjixU201xuN
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 19:21:17.5283
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9224b660-bce9-48dd-9552-08df6060c0b0
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D11.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR02MB6284
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 22 Dec 2026 19:21:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20649
Content-Type: text/plain; charset="utf-8"

The name of the logger was set to match the name of the tool in commit
ba90fe673aa87cb0cda9b2e465ebe2063551f527. However, it missed the case
where the logger is reconfigured to handle the --color parameter.

Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
---
 bin/bitbake-layers | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/bin/bitbake-layers b/bin/bitbake-layers
index 671cfe47e..0c965c79b 100755
--- a/bin/bitbake-layers
+++ b/bin/bitbake-layers
@@ -67,7 +67,7 @@ def main():
=20
     # Need to re-run logger_create with color argument
     # (will be the same logger since it has the same name)
-    bb.msg.logger_create('bitbake-layers', output=3Dsys.stdout,
+    bb.msg.logger_create(toolname, output=3Dsys.stdout,
                          color=3Dglobal_args.color,
                          level=3Dlogger.getEffectiveLevel())
=20
