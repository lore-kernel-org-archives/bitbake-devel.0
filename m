Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.25])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14984.1796646045878516929
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 04:20:46 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@leica-geosystems.com header.s=selector1 header.b=nN3bgg2g;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: leica-geosystems.com, ip: 52.101.65.25, mailfrom: johannes.schneider@leica-geosystems.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CofNJw2cACFTDd4wS9HFTMQk4sFFscZrxi4bFuP8REqaHPWw9zZs5+ZLvNV5oUlzeKho4E2adeaURVqxek26vTxKz9dwGa8X30OBdu/gXtM8JW+nEieS1YSgLE/7Of+25ZTsDF6c3qqTNjvRqRKCeyxl7xiVxIEGbK5eC/pQZu1ojOg+/t0Nwc+XUT33771ZeU7GxBIGrXiL3e2ZLuA8C3wXGMa2umoB62OyPFcWgRDsuzKMALtHQHiSDCpD/F6cmA8ajrFKpEzZrJskAgC/jnhqHNh80pxG+NdLs5buwtP4kht4+EmjoXkmZe6FDvnqs8IkTYp8AR6ERltAEcuYSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q0LOrb6YpanLJBJmkvqAAM8Gz/qhqnfqOBxzo/aWpfI=;
 b=oRaMdPZfb+a7FeDPU0r2DkK8x7SzHMrGIJD14FxbiTGQVnBzUV7zK7YSGxpIgXGqnTfnQIl5zmLkYzOKREa0JdDt7sPQsvwZsgjpQXiJ/zkC4B548ipbBMAT6oCm4Ir418AODtohh2LYGNlKgYQpNfe1HHATUwheV33XeGakc7pUr5Nwpl99IjyzjHSzzyhJl+PJkM48BP/7d4B+n4WP8JnxveaAv/4+UO8w0bzuLuJIk71zq6x5BcyO69rJwcvo8ZufY+MoTw4X5SxGL7BSJBpGKTewA395nmgHCr1NWn/f3V4gQPe18DljCNWUJHgsb89sF6uc/7ySEwx9e/64JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q0LOrb6YpanLJBJmkvqAAM8Gz/qhqnfqOBxzo/aWpfI=;
 b=nN3bgg2g4tYw2ALtVY+peVHj+y2UT86BSN0QsdQJg3kwER/x3TH1lXVqmXZ7lwQDnRTdRDqIx6dd3cooBjVGVjG30sgB1t3187hGGc26ID/Te+LJ3iCewUKffCe91nS22ifM66jdGeNiYvNL9KWUPmE0gQIwWEg7j/KuSYMy8/I=
Received: from AS9PR04CA0035.eurprd04.prod.outlook.com (2603:10a6:20b:46a::18)
 by PA1PR06MB9115.eurprd06.prod.outlook.com (2603:10a6:102:45d::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:20:35 +0000
Received: from AM7PEPF00000057.EURPRD83.prod.outlook.com
 (2603:10a6:20b:46a:cafe::14) by AS9PR04CA0035.outlook.office365.com
 (2603:10a6:20b:46a::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 12:20:35 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 193.8.40.99)
 smtp.mailfrom=leica-geosystems.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 AM7PEPF00000057.mail.protection.outlook.com (10.167.242.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 12:20:34 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Mon, 7 Dec 2026 13:20:33 +0100
From: Johannes Schneider <johannes.schneider@leica-geosystems.com>
To: bitbake-devel@lists.openembedded.org
CC: johannes.schneider@leica-geosystems.com,
	Florian Schmaus <florian.schmaus@codasip.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>
Subject: [2.8][PATCH] fetch: Add GIT_CONFIG_GLOBAL to FETCH_EXPORT_VARS
Date: Mon,  7 Dec 2026 12:20:33 +0000
Message-ID: <20261207122033.4105397-1-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Return-Path: johannes.schneider@leica-geosystems.com
X-OriginalArrivalTime: 07 Dec 2026 12:20:33.0932 (UTC) FILETIME=[5BA3F4C0:01DD8645]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM7PEPF00000057:EE_|PA1PR06MB9115:EE_
X-MS-Office365-Filtering-Correlation-Id: a0547552-55e4-4c8f-942a-08df545c7e38
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|11063799006|6133799003|261009223027099003|261021123027099003|261021133027099003|261021135927099003|261021121427099003|261021130227099003|18002099003|261102123227099003|261102130727099003|56012099006|261026121527099003|261026130827099003|261022113327099003|261026140227099003|261022115727099003|261026135527099003|261022075727099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Pct+YqbUTUlf3NAb3bK/VgX6pfN8UCiUV0dnEQ7GJK8hLaRxc6f8J+bGFGpdT+A3cXuJhQW8hz2oe5BcdcB4460EXqztgZ/0GYBXYE+vMZTVuIo3L5bTKNTCwP2QaFwlQJ+sfjw62CnztaJWSuhsrRPc3KrHWyHCyCtl1djfLLRlZfu2/MVQmiGhz+rEO2wC4cwDGGnz5DO5JCSKMgSnrghPX1UAfGHrbcryPjFDDxC/p2wwuxfBWny6+gH85GcweD0iqa2DAxsHPNq+TUksGWB15IuS5MWBfORFgBHLvYlLxWm0xrh2IU7GOz0LMDiMAfs9NiqxXhNR2BmP1QFNUvn3zKr5fApmAElkxNVBmojux7bqlcF8u7+nPPBItYUxtiWhep4kXEvm6khdq2XCIoqfvfFa3bZE1G89weqKXmBvIZ0+cRcWgK6w9dSi4HBUmA3ORXQwwRHX7bsWggE0zylq6a+QeXO3cZB3ap8xMdUnSzLHvZmDDEPhhZPVwukcUtrpk1i4kD4ckonGzyN1WW3VaW6zOvKwwftD0WSdbL8Zzw3whKOSLVXCkcWpZ7VH5IWygLp+XYi1NIsAxOFAZ9PMc79IZL6ysBPM4G8NcFS80njKTuD4m3TOBJ4dhkYQT2B8mWq7R1Vui0Jx91aEq/LplnI67AROtVppyXLKQZxv/FopaG+s/RD40GH6HiEUt9SP/aDxerNxj+kNKASjLw==
X-Forefront-Antispam-Report: CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021133027099003)(261021135927099003)(261021121427099003)(261021130227099003)(18002099003)(261102123227099003)(261102130727099003)(56012099006)(261026121527099003)(261026130827099003)(261022113327099003)(261026140227099003)(261022115727099003)(261026135527099003)(261022075727099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: n5pBd8odbCGK6tRV+nV+mnZiRvc2nP9ngVlTyFpNOQTBhOyFIxdi6dKJ3dbuvgAKP91R/miVImAO3TUqDDxBMSV8OQt1jYGCEWGg250CURz2jYDiPjD57BwaJQvgUDwvaMU6OW5kQDC958icsYePcTMPh+LZIK0fmz79eqafBE3XLkljXpEEkZsHmzGCzUOAI4u2aOi50hsY8O4+84LJq4/SyDriTn66YmkiU7YyN+iRrs7pAsWlf6J84e64+VjrsHfXqbGDTxdiQhaxrFd4PgxtqQuvJK0jm4aGHTaQ4olbXOeTWmmXhyAaxLkjTcw16WtB6npDwoDY1apH1wlrPFxPsI48Qa6KTX61nv8oLWiCh/MtQQ+E+CVjSD1rZ7ffTjpRF0Zw1p8nhmIa+iCxjei2l8MFyYG6oB6SQ1k4Kt9yvMtxgL6A5SoRq2V2H/HZ
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:20:34.0926
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a0547552-55e4-4c8f-942a-08df545c7e38
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource: AM7PEPF00000057.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR06MB9115
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 07 Dec 2026 12:20:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20544
Content-Type: text/plain; charset="utf-8"

From: Florian Schmaus <florian.schmaus@codasip.com>

Many CI setups rely on the GIT_CONFIG_GLOBAL environment variable to
define project-specific gitconfigs, often to inject credentials using
git's url.<base>.insteadOf configuration.

However, BitBake restricts the environment variables passed to the
fetch task to a fixed list (FETCH_EXPORT_VARS). Because
GIT_CONFIG_GLOBAL is missing from this default list, the variable is
stripped from the environment.

Add GIT_CONFIG_GLOBAL to FETCH_EXPORT_VARS to natively support this
credential injection method (and GIT_CONFIG_GLOBAL in general). This
also eliminates confusion for users who expect the variable to
propagate after adding it to `BB_ENV_PASSTHROUGH_ADDITIONS`, only to
find it has no effect during the fetch task.

Signed-off-by: Florian Schmaus <florian.schmaus@codasip.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 4c378445969853d6aff4694d937b9af47c7f7300)

AI-Generated: Uses Claude Code (claude-sonnet-5-5) for the backport
Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
---
Backport of master commit 4c3784459 (also in 2.18) to the 2.8 LTS branch, f=
or the same reason: CI setups that inject git credentials via a GIT_CONFIG_=
GLOBAL gitconfig cannot reach the fetcher. Clean cherry-pick.

Tested on 2.8.1 through oe-init-build-env and 'bitbake -b <recipe> -c fetch=
' against a git-over-HTTP server requiring basic auth: with this change a g=
itconfig url.<base>.insteadOf supplied via GIT_CONFIG_GLOBAL authenticates;=
 without it the fetch fails with 401.

 lib/bb/fetch2/__init__.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/bb/fetch2/__init__.py b/lib/bb/fetch2/__init__.py
index e89f5be2a..1413059bd 100644
--- a/lib/bb/fetch2/__init__.py
+++ b/lib/bb/fetch2/__init__.py
@@ -859,6 +859,7 @@ FETCH_EXPORT_VARS =3D ['HOME', 'PATH',
                      'FTPS_PROXY', 'ftps_proxy',
                      'NO_PROXY', 'no_proxy',
                      'ALL_PROXY', 'all_proxy',
+                     'GIT_CONFIG_GLOBAL',
                      'GIT_PROXY_COMMAND',
                      'GIT_SSH',
                      'GIT_SSH_COMMAND',
--=20
2.53.0

