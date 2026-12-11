Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20836.1797020557061984604
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 12:22:37 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@axis.com header.s=selector1 header.b=iHck7KcI;
 spf=pass (domain: axis.com, ip: 52.101.72.54, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NyqlS0K1Hf/BUEHqKo814IC14PfcUJWgH/02Ln1ckWH3Iphb+7SJAf/paAs0jTbLgXrIUF6s+gVsuruyolprL35twV4IeZPFbAuV2ZfDm4zNZ0W8wNWZfqHbFbO6skeDiUskDcVFk6npuj8oXVCL1Ew8O6LmBLvEn6XCCTZhI+hwYWfiXitmxzjICT3hcWmSJRqipaa2sDLOxyaml6Qv/VLu59y7ohIm7MKvb2Uf7B46zwaEd6gDlWX0om2U6paNC9kXD9ymeUN3kZzDlWfB5Ax8K8/MgIeDXjoXxis7W4OW5SoXQ2mRFO/i9Qp4y41kAxXxsN3dhcV9kOXRYBNb8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QxNmIyY7MzQFU6j4KTl5NXAT7Clt5jtSQ5TauK1DPRY=;
 b=eOgCFE0rNwxBEa776aPJtkr4NydPzjRCLygxERR7PzZJ5xc1Mrn81/KcJIBcb6DhN2eL3+NusnaDM75kwYY6YJG5ACWKkWlDKCDblBGKP06ulqkzdtqPyq6bNp7ercu1z+z+i+8RaxfJDLHA9/1pYpuB/7W7GuhNBKX0GInmQEGwW8sdcJIelhikq8ZsSDE5ANj9LwyBNF+L7EXT8PAOQglUfbMJDVF5JCSkcS02kXYR90bih8GOgCKp+ZAg6tCC92yknjx1vnZa2NUcVftpiiSFnEjGdWXL0GM4Ddhko7WN1+qWESD0y6tlNrnHkvlO7xY/KC9RuTS2dKeTnNEKRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QxNmIyY7MzQFU6j4KTl5NXAT7Clt5jtSQ5TauK1DPRY=;
 b=iHck7KcIPND5Blsyk/pCpH2HXyCySZa4yHW4vRlpOEXwP38o3/t7jBdACh4MsDlS2Ed7+KdvLWjM2P0Y2oPrGunqwmf4Ikrpatmzh+91aPbzH+GtViR7nqgL3F6MBcPLW0r2nDDHgdjyuunIqv+tDP7OIbLYhx/LGhHqFiU9Ulk=
Received: from DUZP191CA0063.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:4fa::7) by
 PAWPR02MB9830.eurprd02.prod.outlook.com (2603:10a6:102:2e8::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Fri, 11 Dec 2026 20:22:28 +0000
Received: from MAD0EPF000008C0.eurprd05.prod.outlook.com
 (2603:10a6:10:4fa:cafe::99) by DUZP191CA0063.outlook.office365.com
 (2603:10a6:10:4fa::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 20:22:28 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 195.60.68.100)
 smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MAD0EPF000008C0.mail.protection.outlook.com (10.167.241.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 20:22:26 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Fri, 11 Dec
 2026 21:22:25 +0100
Received: from se-mail10w.axis.com (10.20.40.10) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Fri, 11 Dec
 2026 21:22:25 +0100
Received: from se-intmail02x.se.axis.com (10.4.3.243) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Fri, 11 Dec 2026 21:22:25 +0100
Received: from pc56063-2339.se.axis.com (pc56063-2339.se.axis.com [10.92.3.2])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 918411ED2
	for <bitbake-devel@lists.openembedded.org>; Fri, 11 Dec 2026 21:22:25 +0100 (CET)
Received: by pc56063-2339.se.axis.com (Postfix, from userid 14323)
	id 85D301265B0; Fri, 11 Dec 2026 21:22:25 +0100 (CET)
From: Peter Kjellerstedt <pkj@axis.com>
To: <bitbake-devel@lists.openembedded.org>
Subject: [PATCH] hashserv: server: Avoid dereferencing None in get_unihash()
Date: Fri, 11 Dec 2026 21:22:18 +0100
Message-ID: <20261211202218.2426106-1-pkj@axis.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Return-Path: peter.kjellerstedt@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C0:EE_|PAWPR02MB9830:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b19b8d7-fe02-4296-4d1b-08df57c478f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|36860700016|82310400026|23010399003|1800799024|11063799006|261021123027099003|261021121427099003|261022105027099003|18002099003|56012099006|261028144727099003|261026140227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: D0UDYpnFmtcnnq/5nTRpeJS0FMQrkUgaRli3LbfWRN+EbtOPwGfbRA+D1U/0V0vagq5ds6pacEb7P/O8Ol3MKewb3tiX4M7sidRLRHhcLl3BFYUsFuzPNcrC15dA7n7n31z76LQ9h2sirS4C5KaCxr8EA1CcDQWoU564EbUGKfp74DA2FR/2soW9Lle8E0Uu18xpMDPcVZtgUhTm08I3mowljtYEUxkhvyMa9QrSdO3FUjXVbD7FE+uLVwH2Eekx2t3zfS20G658bFrc3MIzXxxL8pwVLz5cDdraXmRqeEBLAsGntsbx05+kK20A+iCaYJddwS3XxfkzalpRupyaIHZWVFCokusppxSu7kf6Sz740WKNIVXniX/k6pYr5tGXkwJluTiDhe9widraGAdgiKHuhNnLa+Glp8dtS58U6A/2UlZym2Z+5xsobe6SDu+zGVjPY4LYYAokpUJIaaPqCJ9zxes8pfftaN1jTfCJkp3nLnNzqlINTBEcBb42CY9i5PlVity/5AmH+8c4BvVy+72jkjogNu++FBvCEezIq8nmowtIq9+Z5bcXlbZnLrEmVaV2SUsv6L95WRbN4oGu03K6c9NVLDMi+rtgLB9gnavLfAfemsO6s6RaVRTpNuVhI431Pyss7qx2/cnuUOGQJpAIoLdfvdPop72Gbt7r3aGN4tY/4lCesmqJFmzHn3u4Li3OpiuyNT6lNGzzIy829g==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(82310400026)(23010399003)(1800799024)(11063799006)(261021123027099003)(261021121427099003)(261022105027099003)(18002099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: I140CxswdV61H966cYw1INdG4JCzbg5/994KWBV763oJ8EFIjFobLGIB8z/6A3rVV5r3kL9DK0Lu0DaOqy10vl1dFRgaRaOpT0cJeSzrL5I6OilNGSGpRTzZSDSdhyl7mmACQTzLqRUoR5GSIDFyGsZwhBAYvdtzLoH3yhPrYxZjM+f7DBMcp7fChIAUcxzF8A/Nd1Fr3/yMunQP/Rt0AGmARJSKf+Qi7aKqzItkzTc+Kx8y5UC3orHiZyH+2H3E7gCHuVQWnX0qCE+ZYmS590nf0SYyo+Pl+T584cdW6dp6WsFRnxlHZUU38gM/eCjVOGSGduCyAd4T9oiB12Wfg4f/qc8PxvGwRFeLexbDdVO2Zm2yASFBBRnsG2/JnzuRTU4YfAWCqDbn++y7Ig4xabdMW0tcY61UBDBIv09vS3MpET7TMg1dxy9y1HA4m2F2
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:22:26.3551
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b19b8d7-fe02-4296-4d1b-08df57c478f5
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008C0.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR02MB9830
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 11 Dec 2026 20:22:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20563
Content-Type: text/plain; charset="utf-8"

self.upstream_client.get_taskhash() can return None, which trigges a
`TypeError: 'NoneType' object is not subscriptable` error when trying to
access d["method"].

Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
---
 lib/hashserv/server.py | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/hashserv/server.py b/lib/hashserv/server.py
index d9c30bdb8..48e185574 100644
--- a/lib/hashserv/server.py
+++ b/lib/hashserv/server.py
@@ -413,7 +413,8 @@ class ServerClient(bb.asyncrpc.AsyncServerConnection):
                 d =3D {k: row[k] for k in row.keys()}
             elif self.upstream_client is not None:
                 d =3D await self.upstream_client.get_taskhash(method, task=
hash)
-                await self.insert_unihash(d["method"], d["taskhash"], d["u=
nihash"])
+                if d is not None:
+                    await self.insert_unihash(d["method"], d["taskhash"], =
d["unihash"])
=20
         return d
=20
