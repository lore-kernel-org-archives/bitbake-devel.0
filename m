Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.71])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6365.1797370610854936829
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 13:36:51 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@axis.com header.s=selector1 header.b=N4boL/rh;
 spf=pass (domain: axis.com, ip: 40.107.159.71, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Myvq77eaVA0bE8+frzmK5LdkBABPoPtpQW5fsja5pYhYFmi93S3B6/ZmZ1l4BDaos0rUeenxxCsVRDCZKnTORybuFrTF7Ac544nM6WzCp9V/pDu8fd5s4xqoyfsj3WKSRwou0HGBsPJq9OE2egxKEPI3twRAMt5+kGXgxPhx9+OBAlMD11PnrKMSF0PfGA99ZygZ+GBsgqjhZWgrx4LRIhc26mw1PSmct1bUgqPcXAGyTfn9vuagHoTrUAQDJzLckc4Pw0zKQSZMJ8zkYqANRNvcNxT8u9n0Kq/miHtLIucbAd76SHtuY12d+knkokDT2IKRqbLFAWg/rT1u6hyp9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gC8YTdBADc2mbPFozMgchBoQDzpsVG2ZNhaUcK1FkC8=;
 b=hCT3PqQwQ9fo/1oducY2EuTei3zHnFenTAzcq73SUYiLgbipLs+7ncWTtl3Rak8X5A5gnq4hp8Ur8mbfrQFUjkPnznF0Lx3dPdNtt9eU/uosV8e0y1SU68RgpTOBYb/5LG0huA3FiS7MA0UCHbFSbcQMpdO8prj7YHssRkE3g67rbRm4ydEg0hkyGfQV2+BK/QKZbp5T/lTusGoQmvpE7bVD0OeoKFTXcC6D0WsF3zYK3yGdeCmPey6o16u1IMeM2+jC2eJjFkr4JdeA2CrkhwzcmojK/yJ/0ueS+gg5OWqkEuT8zXps9UZlATNE586r/brN2vIghmSAcDTteu/4hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gC8YTdBADc2mbPFozMgchBoQDzpsVG2ZNhaUcK1FkC8=;
 b=N4boL/rh0jnDxC6CSDTO7P3wdw+fghPAOchh0YfyduDq7iTe6D0cailxGQGqss/zOHpFElVX8oEP03a9E2CEfsZlIHn+RAJjj0lgVMQWsLEERSgTNgvipCSkW9EeZ7vaPDnc/Si6Pnn5ixfr7qDvHg+58SLlntsRX84I2DlE3/E=
Received: from GV2PEPF000480A5.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::474) by AS8PR02MB8902.eurprd02.prod.outlook.com
 (2603:10a6:20b:56c::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 21:36:44 +0000
Received: from WA1PEPF00009B3A.eurprd05.prod.outlook.com (2603:10a6:1d8::118)
 by GV2PEPF000480A5.outlook.office365.com (2603:10a6:158:400::474) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.709.11 via Frontend Transport; Tue, 15 Dec 2026 21:36:43 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 195.60.68.100)
 smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 WA1PEPF00009B3A.mail.protection.outlook.com (10.167.242.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:36:41 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Tue, 15 Dec
 2026 22:36:40 +0100
Received: from se-intmail01x.se.axis.com (10.4.3.243) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Tue, 15 Dec 2026 22:36:40 +0100
Received: from pc56063-2339.se.axis.com (pc56063-2339.se.axis.com [10.92.3.2])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id CDF4B18DF
	for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:36:40 +0100 (CET)
Received: by pc56063-2339.se.axis.com (Postfix, from userid 14323)
	id C47E912978E; Tue, 15 Dec 2026 22:36:40 +0100 (CET)
From: Peter Kjellerstedt <pkj@axis.com>
To: <bitbake-devel@lists.openembedded.org>
Subject: [PATCHv2] hashserv: server: Avoid dereferencing None in get_unihash()
Date: Tue, 15 Dec 2026 22:36:35 +0100
Message-ID: <20261215213635.3817250-1-pkj@axis.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Return-Path: peter.kjellerstedt@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: WA1PEPF00009B3A:EE_|AS8PR02MB8902:EE_
X-MS-Office365-Filtering-Correlation-Id: ecf2f2c4-b38a-4fae-2082-08df5af381fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|261009221727099003|261009220027099003|261009221227099003|261009223027099003|261009223327099003|18002099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: tVPwLHr/7JzWHCNROVSkVNeNZl9DAAGD7J0eCzRU4iLnnYVuQWdideobZTr9ckuWvIrVAVGm1aewfgIY1YWYYwRN/j5RSeSBIjZcjukzAjWksG0OOSmSBiumzNnHjFX05G8wtaP9SJWRib+KC7sGAstOFOibw5ay6eqozQovK+VxzyWioebfVgiQXtkooddAVy5t129ml0qaYCcO6MMxdGkbb2bPYxHn+83z14klXnpj4ahFq0vMcWcyUHna6ofrwVko9B9f52jT++PXAPEJDPdYOBJ0G1ScxSBxxM30shaTMw1/KMSiBlBLevNyeB7zeMk6TBnVqjNrXgVC8pu2A31cdJbVnLmTz3LBwjCK8Czmtu21S70KH0QVjLzyku02WQtyVZHzXhd7o9njbxyzPfTof3+cE/iJVmaFUofBeZaK45lqk8UeQIm7omUli6bGUmfecEn+lScRsB6wzI15QUzrn+CJN62kTU7wOvCTkAen06M/Q8TN9obTA/TWladSUi4y3UwPsR7kSy+vRf8EHRnW4axa4Fc/JCz5pE0feOiigEZILpnLeDTzl/H2LFr/6twaoT38fmzeX/1jcANUzKL3nCb7X5/YR7ThVG9dN5NWaR0zpH4OQonBDGeitlQ5AOfu0oj6bJ/Q4CNqqoj53ac6OgrUgbL8rHh6/xlxZDTeoq2oXMveMGP8D9Jt+Y+RjBcDVAozaqSPb3Rn9BXBPA==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009221727099003)(261009220027099003)(261009221227099003)(261009223027099003)(261009223327099003)(18002099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: LL538K2jmr2OJE5ZBsGxP/nwuJpNqsAoyMBl5a29ygmNhs0UehX/jnw3si1yGn5Y47Q1PisUI/44XaozeSwBYLOsj43DUS4WkRYPkapQk6s55O3pSRr2WNduukZOTntXSMl0Vwo7aaO23aRmk2LI9JhOsIpMO36cdINQxK1hMN/8X8KxxW7STSACQIBqDGojs4we6lcD4BhOcuvHQOpOz6Jfm/TlYAFQuLLqsgFaiPlKK8aqBF8BFDPaNhM4zp0/Se+3pwj9o2zSv3tLjYoc2P0dV+D8LHv8BSqfU+wxqhFsYYTPduKMcTqRkwZj/Bz8DYuXANyC3GdhCQ1ym+ip+41/4aLKDNNWA9XV95BbsieJ7Rn3qjfxMwCw7Jg2g8CrKN4SC9s4/s3B59SunsjrbsmkKEn50UF/XiTqGZPpKb9jU9A/amQQDvpbmisyGxZo
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:36:41.3633
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ecf2f2c4-b38a-4fae-2082-08df5af381fd
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: WA1PEPF00009B3A.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR02MB8902
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 21:36:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20592
Content-Type: text/plain; charset="utf-8"

self.upstream_client.get_taskhash() can return None, which trigges a
`TypeError: 'NoneType' object is not subscriptable` error when trying to
access d["method"].

AI-Generated: Test generated by Copilot (GPT-6 Luna)
Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
---

PATCHv2: Added a unit test.

 lib/hashserv/server.py | 3 ++-
 lib/hashserv/tests.py  | 7 +++++++
 2 files changed, 9 insertions(+), 1 deletion(-)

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
diff --git a/lib/hashserv/tests.py b/lib/hashserv/tests.py
index 15ee7ecde..b588470b5 100644
--- a/lib/hashserv/tests.py
+++ b/lib/hashserv/tests.py
@@ -643,6 +643,13 @@ class HashEquivalenceCommonTests(object):
         # Singular get-unihash miss
         self.assertClientGetHash(down_client, miss1, None)
=20
+    def test_upstream_get_miss(self):
+        down_server =3D self.start_server(upstream=3Dself.server.address)
+        down_client =3D self.start_client(down_server.address)
+
+        miss =3D '0000000000000000000000000000000000000001'
+        self.assertIsNone(down_client.get_taskhash(self.METHOD, miss))
+
     def test_unihash_exsits(self):
         taskhash, outhash, unihash =3D self.create_test_hash(self.client)
         self.assertTrue(self.client.unihash_exists(unihash))
