Received: from CH5PR02CU005.outbound.protection.outlook.com (CH5PR02CU005.outbound.protection.outlook.com [40.107.200.66])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6384.1798588243380581889
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 15:50:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=3f2DWdJH;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 40.107.200.66, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lyAwsi1gw3yUMiNDqdrJoWJIH/V0jzvOCOeCY6GKLghP05wW6HsQwO/Yb4cX62wRitD7sf1f1jU7++gXAtDiqlLUmrWN0HyDMT2xwyEtFyw+2zIeh+bEQQQaWBc0EJG8CDgs2ksyKUnAhw6KmXKh3HgVU+aCT9jL49g+gn9aPXBR21ec/WVPlmph1mwCDQqaYMbybbTjRteAfYc7OC+VrHLJ26ftRbP3wNZdbcIzMaHzfteghH37a02Xz6iU+OHJXQ5NF177EZyvIWm2kTnN79dh+ByBeWOmkyV7rszcr2kdFUf0npTC14d+GSE15aHoYqBPuEqjuJ0fXxCiMMkJqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ofSrY7pkCxuEjtViyeE36CIR7nRWjMAOskZRXgF83sI=;
 b=TrvBTJ7ONWA5mBEdnliWXvAI1UQulAsnYkq8YkqfUFs6MFJs3z7XbL9d8iPv3naRArsGL/UL4XJzEZq+/AMUBPiRmRwPSBx8LWoy4/BhC/Bn+PFa8MtmvW951jjFuwKy6EAfMRCsxDY/1LbmkFSp4rbgQsLoYGidYy+504tz7+QKiF9BKkDwB2CKnp3SJk+z1Alwx/LDQTmTsVggg1hxUjkDASSJfsuYkqYZFRSALlOGl2pB52DomueP/WnWxfKE57sP4eor+0LvE9GTRjeFig4GwxR1Z9cz1qBeXwEXuYBOdglrUpOGkNwasMQva/OBhc9oVQzn/hy8HtxF6ByoHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ofSrY7pkCxuEjtViyeE36CIR7nRWjMAOskZRXgF83sI=;
 b=3f2DWdJH/cjzMy1ykPCDp/nZcrnD7G+fyzT+2SIpjtXTix1zbWcNOohH3I+Yvcsgu9PXwEQCW0A/tTaRikGcvREvnYZIsGZoPpYa7pDBYp2roQMI/BVCwWu51rOwonHWwog3Sjht9xN2vv48byqcxh8ztGTqrBFaA5Zfh+coL1s=
Received: from CY5PR22CA0067.namprd22.prod.outlook.com (2603:10b6:930:80::12)
 by SA3PR12MB208015.namprd12.prod.outlook.com (2603:10b6:806:517::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 23:50:38 +0000
Received: from EA8PEPF0000000A.namprd05.prod.outlook.com
 (2603:10b6:930:80:cafe::9e) by CY5PR22CA0067.outlook.office365.com
 (2603:10b6:930:80::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 23:50:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 EA8PEPF0000000A.mail.protection.outlook.com (10.167.249.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 23:50:37 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 17:50:36 -0600
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 29 Dec 2026 17:50:36 -0600
From: "Sandeep Gundlupet Raju" <sandeep.gundlupet-raju@amd.com>
To: <bitbake-devel@lists.openembedded.org>
Subject: [bitbake][master][PATCH] oe-nodistro-blacksail: Fix blacksail release version
Date: Tue, 29 Dec 2026 16:50:36 -0700
Message-ID: <20261229235036.584325-1-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000A:EE_|SA3PR12MB208015:EE_
X-MS-Office365-Filtering-Correlation-Id: 4d21b759-b32d-4bfe-8b09-08df660689ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|261223233116899003|36860700016|23010399003|1800799024|11063799006|56012099006|6133799003|18002099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 5Kgv8es7iNd0t0K6l1SIv0llTRMVy/6MdrsSZej0klNTGZBD1dFxMzLc6l4YlO/IkZQEADQGIeqPA6woxVL0OGVx40iZpsvIp8SEQ+oLXHVNshD23zAbCqlSmKphD/0kNxF8cLzmSEFWlkHAUUoEos7LQIDbtYikaWtznBhtmG50WWr0U2LVDvKIi4THKJbDkskbgnQ/3fRm0GiQ3CB/HpMCvmAqYOscnm5nS3EztmyUuX2l/VmDeVLNZCSCrbpKmgOIAnszcd2kXDj+7AFyJDbYim79U/l1sxEZHDu4GXLzAEgrr3cNEp7jIColh7liQRu2Y2MQu/ODb5nn9t/SQJ32TBAA4vExsC748DMS8KnvRBaBVPU87oHlJmEjwrdA4MmUEJkwSpEhScCab64IgLlcdoH1scdTf6geYzrwndBtVVD2ijgXBxU/qXskjCcaDaXL2hocSxzLHrdottIDdRckEJ378lkwlSQP6YJw6nfMcDOueLYZFWofmqIy6d8IZAglvIsmGxtr72Y6nmbCAeVGq/X/SDp9rkx4ZnBonMS9VBrTkhOr1lU6+RbRM4OkCs8plDhCeD4D78KsNdMRUMp6Xh8N8Qq6dGCWbAXUZ73vty1Bd0Ze49IswUGYG52ySPgZlbA9qbOkTW4JxRN4qeINJEA+qIycxY+EcoptZFsi4I3vp2LUxnXE+Zrat+k9tAyh8WygGpa3ZwhiuNWdCg==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(261223233116899003)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Vl9w5B065qDZNyIdK1fs3NoQcMjHqCo7rs6Mi8bAVzCpwgcxH+9PIdOqAPflPC8qDNMdA76CI+NDmwKye8kEo2HGHSybTz3+V+P9OkBfmPoWz6hGEaoD9Pa4mV9fRpDzV4q8Z4thk4JTHjnC7SKrqHqt/Fx4A+JhOCU2JLua2CAK8J+3TlgYbcxlc1Uor+qdGH3ycbGQClo7rVH012X6WQqg2LROUn7y8kqYi7NkdLy0EpGM+DzT/vp6lpEBn9hJXaWqdmPf7RDsRvsFPEhKFhrIrfRqrfggKJC2yzUVPpX8pYxMUZ4ZQRqXOzvY7BK/oz/h2m5HFYRBYVEWkx1/8/gN/J27CqW4Olgay6dWKv/sPzIfNBzbpvU9Dcd0E6HsnkNtGBgvKQcAjTcSzAT6mcAyHecKd+LKJPLkofV3JaI8iPP7hUOZL8suLQz29ZW+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 23:50:37.4499
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d21b759-b32d-4bfe-8b09-08df660689ad
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF0000000A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB208015
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 30 Dec 2026 06:34:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20665
Content-Type: text/plain; charset="utf-8"

The oe-nodistro-blacksail configuration describes blacksail as release
6.0, which is wrynose. Blacksail is release 6.1, as already stated in
poky-blacksail.conf.json.

Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
 default-registry/configurations/oe-nodistro-blacksail.conf.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/default-registry/configurations/oe-nodistro-blacksail.conf.json b/default-registry/configurations/oe-nodistro-blacksail.conf.json
index c970a96e2..6ca7170b7 100644
--- a/default-registry/configurations/oe-nodistro-blacksail.conf.json
+++ b/default-registry/configurations/oe-nodistro-blacksail.conf.json
@@ -1,5 +1,5 @@
 {
-    "description": "OpenEmbedded - 'nodistro' basic configuration, release 6.0 'blacksail'",
+    "description": "OpenEmbedded - 'nodistro' basic configuration, release 6.1 'blacksail'",
     "expires": "2027-05-31",
     "sources": {
         "bitbake": {
-- 
2.34.1

