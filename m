Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.11])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.59169.1797885791703535700
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 12:43:12 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@axis.com header.s=selector1 header.b=NqIpPJN9;
 spf=pass (domain: axis.com, ip: 40.107.162.11, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XH8oxC3JsE3WcBHPS8tO9iyVbzuh3AS2nGi32q41dedO5UFcTEPLgGgNlVKSDZJbHW8C44uG5J6LYhRhwmBP0Ta729zFYtYpvwp5maS3fAZb1qB7qvKLnFK25qlqLgvnA4pavoS34/r4b0Pp92dcGmf8chf4KEVKIq10hxKGmWUANHxVud3Whsr5dNHbEOk/7xZGq40fmjgHH35uJFpsyslx6yaddJaHtjh6hj1anijmkpjra6+EG1qGUfOIYubrJDMg3UHeOUlePIiICyqj6VIgqtJF+7AH4cce5oKrOZFl+MJFpnwPgORHH9Ga4hUDh8fw+Gjy1j/Nn6a6XmctFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eRa5d7bg1tjVHFgxWtBqH3FH7hmH9oKyvWoAVdVMdZk=;
 b=ZuVMZbzZDvzMV/VrvkbeliGBRfZAwRBS2ppwt/sO5GBN2AT7nxdz2DUNnPxnk+QB000hhfHrD5ISPK6LyNHoqqUSPRy7Okkn9gPx1xc9hhyOTEXsPj7BrFnFj9M8IvYxTh1NhAOqvl6mmefs8cXSXceb9Hz+3TVoU3PHkfAL9qoWfEtUZXu6AHXBF61CWMu1e1QGVGDOHO7l75IuZWVFxHE7QQS/j9PWxpQ/8rX09eyKaY13dJd/CFO+Z4Ef28tZaA7WXREysNV2RY1SUlQ1fxDtcT+uqTxogFdxv8sbfKZGKCRW4hMHe09Wzq1CtJUNlPKSo2709w7jjmQs5d/mBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eRa5d7bg1tjVHFgxWtBqH3FH7hmH9oKyvWoAVdVMdZk=;
 b=NqIpPJN9APte5XQZON9/AC8Lrx0fIWhTyaKC86Dwdw6ZhxXPjCkTsl5/OzkW/vVPdFzVyQeCYr+OekKGxgcoOIeBS2W3Y0T5bZhSu+JFMQzLSfMl/D1mHzwnHVd4kU33+/bnouGlRQy7C1F86t3nru8wcUNvOQi4OQ23RHUzjMI=
Received: from AS4P251CA0012.EURP251.PROD.OUTLOOK.COM (2603:10a6:20b:5d2::13)
 by DB8PR02MB5948.eurprd02.prod.outlook.com (2603:10a6:10:11d::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 20:43:07 +0000
Received: from AMS1EPF00000098.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d2:cafe::4) by AS4P251CA0012.outlook.office365.com
 (2603:10a6:20b:5d2::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Mon, 21
 Dec 2026 20:43:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 AMS1EPF00000098.mail.protection.outlook.com (10.167.242.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 20:43:07 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 21 Dec
 2026 21:43:07 +0100
Received: from se-intmail02x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 21 Dec 2026 21:43:07 +0100
Received: from pc56063-2339.se.axis.com (pc56063-2339.se.axis.com [10.92.3.2])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 2A6042923
	for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 21:43:07 +0100 (CET)
Received: by pc56063-2339.se.axis.com (Postfix, from userid 14323)
	id 2459512AF0D; Mon, 21 Dec 2026 21:43:07 +0100 (CET)
From: Peter Kjellerstedt <pkj@axis.com>
To: <bitbake-devel@lists.openembedded.org>
Subject: [PATCH] bitbake-layers: Make the order of the subcommands stable in help output
Date: Mon, 21 Dec 2026 21:43:04 +0100
Message-ID: <20261221204304.3039537-1-pkj@axis.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Return-Path: peter.kjellerstedt@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF00000098:EE_|DB8PR02MB5948:EE_
X-MS-Office365-Filtering-Correlation-Id: 097ea190-18b4-49aa-e642-08df5fa304dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|11063799006|20046099003|6133799003|3023799007|18002099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: zXpxjCEbCO9xYSEFwAMsnLXoty2B4mW9phhNT6m86em/VTmh2t9/pvowPmwCyIyMa4KW96KpbWLNw2wiNTokrsyJs2L2Qg7Y5TrMUTrfcmZ0KSo7zxeAugxt0+VYau4dmUu/QEXBBE567yVDLu66i37XcbHKjokFJE58/+ofQExB28egwrkJ0b97uSy+Cjtx94bRUry0Oc8zB/hbD/ykWgs5f1S1+wu6yseVzSKDyk5SF/OQeBQMHsZSWNoa4oNLkTZsyQ2OdxAjZpy8EPD2+WIDSEBeehdtxjehJGloD/md7wiaomv4tyBbrNPmFNm/xO7EDQnTtqsV/gpRPN94LI35rPqf8pZ9PsEQh6MLrFyp6+bFLVyzHOU+1wWLFXAGtsoEgZAlrcpTQIiywGhKW75CuR68y7/PDt9/RT+jSvjwzpFU+iqeHFGs4+k4/iFsqIjItsyI/2CGqiaBUNsityIy7RRp3NAFb4+xrI6ah8+mIlBXa3QWP/e1+BPd0Hn2iJazG1/XhBF3M0pRkFUwLHX1nwr6kUATBrwvj6ZHzdRrRxZ8ri15voWhlSmQqg7VtnSr/dom+z/lJ9gP1+s40B3p95d66+Be0+CNZ8lyKCE2FUR2/zbHjdpcszZGcDBqdsrBJfz/5nzYfSqARK0cxdtiSn+XN2+HSHM2DvGBA0dJEZzGltIrhwmHnxJuwnWTDlluAi7+LPy7BqnG5DMF8g==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(20046099003)(6133799003)(3023799007)(18002099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: V66gQIE8pGjDoiKrq1BuuTxbBGe55TWCtSKNs6kqEJ45zd6UBgAkjv3Wrk6LJeKWMBlScCLY57MMpOMysyGZKgVgeMJW2ZmBex3Z/putFq96/B+O7aA8S6MA6KednAk2FAWpDAnVUV6OGFpsEFQnQ5yNJII3uZSMSPsOBDAN91bzih/q+sEc+vaGbtdoSZkwR5H77lSYtJ8L3XZwfqcKakEfJmc2mUoG9X81rpJoqItR0OzAb3BR/tYd1v7BDmW1N2MGMKh0sKIQJ/ek3NhjCZGDbbd3lYMnuGeVqk3bWujHiZm0X8hmpQN1FhHkVsB6rw5+mAO5s6dEpIHRTkB49SdsJfjUQ6crrPvJAm/M4MSqIjlh4WZOA0DmeP9clsj6RiKNeqMikw7R5TaTGCw2EX8PJx+sRMze82LVED40cF006oRi+0pbaMpoOu8oSUjx
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 20:43:07.5463
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 097ea190-18b4-49aa-e642-08df5fa304dd
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF00000098.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR02MB5948
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 20:43:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20645
Content-Type: text/plain; charset="utf-8"

This relies on the argparse internal _choices_actions variable to do the
sorting after the subparsers have been added. According to the AI, this
variable has been stable over Python 3.

AI-Generated: Solution suggested by Google Gemini
Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
---
 bin/bitbake-layers | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/bin/bitbake-layers b/bin/bitbake-layers
index 671cfe47e..b09efa863 100755
--- a/bin/bitbake-layers
+++ b/bin/bitbake-layers
@@ -102,6 +102,9 @@ def main():
             logger.error("No commands registered - missing plugins?")
             sys.exit(1)
=20
+        # Sort the subcommands
+        subparsers._choices_actions.sort(key=3Dlambda action: action.dest)
+
         bb.utils.try_autocomplete(parser)
         args =3D parser.parse_args(unparsed_args, namespace=3Dglobal_args)
=20
