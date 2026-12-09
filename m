Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.30])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6276.1796850769868153763
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 13:12:50 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=xxjzNsjN;
 spf=pass (domain: est.tech, ip: 52.101.69.30, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Us6DB7LtZdOnzUwP48JlGO9ItYLe4Gk4vpnq0ynSTPf+lvlqGeBseCnaQVplYGzbdxEGvt6ECVgxwKHqgOR9eZrrOsmU1n96vrZ5JgI+tL4Gz0hqbkeQKgrbt8WFYCTQODP7mjopNY/C4IcYduZaeQKfrbjruhNAAkisD6EwthZxbuIlqtqWEHd+J8Xkp6rRB9seFJYA4uvzy20ph1/tTGEqiPsynzTGdlU7QlIoXqxMSeU6GF23XEJhY15nc6R/UclyxrYbekI2n5Bq2qH5KVFR3uSb5jnGPAeHJ7Tu/4eRyx71qbFx097PYnd6HjmrHCU9KmZtDWxfOb3R84Zpig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/weBgyJAWg0RjcrcLmSi1o2OXzEDyTh7CxRL7ZXZbbE=;
 b=MPdqmFYpt0AWv/DW3PrZcKJ5vJBO7LpqrAcP1YUlU4RyVW6ZvQrzPUncLI3oYEtvXMMvTAthIGaAk9gGclHpIYYIEB5SE+W9lnVBAgIpkUvpS4vbXPVh3KLQPbwYSFfpkDcojK60v4BhToQVWozY9STsTnoQuF8+btf2+a29K/7laGLUtUL5pPIhfSA/LT49laEnTO8rJHnjEwpnQsPuDKeJ1UDWpg57OrIOAeonG/R8VzEImURAvc0iSacEyj1Ftp+8mq3Pnsm4eozLLpBsffVAntuL8cirEANuKulViyx7XVu5LxlmJF8QbFxMUhn454bV5hE1hiRDvNhc8ykINw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/weBgyJAWg0RjcrcLmSi1o2OXzEDyTh7CxRL7ZXZbbE=;
 b=xxjzNsjN8GtLqDv3mYjjUCxz5+hTZ9xNoWUyJtYFPK1rPfkRJp4qsaigjmsPEs7G3xEAEVzRvExVPL4qCVJy0WgwauoQCtEJdoRlvp5Q1KjWP2//7DqA+TCIGIS9yWaxxAx5zHTZoibu/nyZEIDR3Y7TsbJAF/5+NykBjgt0rOJmITLsULPF3e1bmJLMj17A26WraNU5pPdy9ks0PQ1b7froU1OnRRGnPmT2ukvCmPltUTzPDGU0RX8wM55+hZ/2xrIs9DAx3AMXK8pl5NOPEX/kEfGJ8DbJOQ6n8ikI6CCiW0hDv9hIwS04Qsv0H2leBRl7VEKbQPO4/6FHGBmWqg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB8P189MB0885.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec 2026
 21:12:45 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 21:12:45 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: bitbake-devel@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 0/2] fetch: skip pre-release versions in upstream version checks
Date: Wed,  9 Dec 2026 22:12:35 +0100
Message-ID: <20261209211237.46296-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DB8P191CA0029.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:130::39) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB8P189MB0885:EE_
X-MS-PublicTrafficType: Email
client-request-id: 72658a97-05dc-4922-b8a1-5b445b114397
request-id: 84696cfe-7651-400f-fd21-08df56392b67
X-MS-Office365-Filtering-Correlation-Id: 84696cfe-7651-400f-fd21-08df56392b67
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 9PNBKf6A83kxc6FUd00OYLdcyAX8C1d3/01wF4qDoVB4/iCm3Zxf2q6q7F2JL65mb/LvbkkirtDDqLtgu9er46MEBJO9NYBOO8wEz9/rXYrOehrmuWWiSaUCqXBB9GOw0KimJuDL0ziIfv7bDeF+FJvYZJR0kC9gVyTUBjiLVADhoAArp6XAIOIkbqNh6MD/rSaKoOJHuKay6NZ12rBfgrHOqcgeYT/YbRQt0CP7Qn+AA5ojiX9kUl84QkpRUinNMfdfJ6NK4GBpzmFeC6ShKQt49YhgGy6hIs7G8x8VVtwvENHvG8WzatcAw6UK67kOYx7thC6o3csf+2F2VHw3h2v6w0UAv/bRkGGLDskgGfSBRtVeqK0+GizogudtOjUG2Jv2GfLtVgk1JfmHhOG+Zc0LOZTWdOQU562fVdfDN5c6e+culBVUHpeuHMo02wfQaUUN5HlpQ9jEKQGJj8c/MqedO/Fg8OjXvq+JhflTAkrRvR3b5fEPkGauq8jqlbgk6Xg5ZwpUJKs5ZlH1At9lEJsChpxZLaPpThWPK7vk5RVr7VvaY3SjHGGFGAVNafuEAfl0aOd+2Yj1PcxNKxOVMQkE1u/h8Bk15X9R+9UYrvMubLG8wAi98YBeMQvjKEWImTJmOOUFs779zVQDo1jqy/n+QlE9ow00sp5VgBcyHJ0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZLrEvA6o2izeXNFHxgNLtBxqrtcXLJkqWYb1do/t623P46iiOzAy5SmJJXwQ?=
 =?us-ascii?Q?uEcg5vh8bKN4dshP5/3n4i3KE0oZ4fiTwOtL433o+WsffBtGO/1R2QggH8b5?=
 =?us-ascii?Q?MQUGRd/AYQXc4GZWY9cc8wLSijmKX6x1U/wCtM4b4jT/tn4KjSOYsZrXUp1J?=
 =?us-ascii?Q?t6kgRAe2oUiYt8LHQPj7f+zHaNJQGcZaNCLnjLQyaOd2EXbFVh4VGei2RW4U?=
 =?us-ascii?Q?uc56TPNleo/htqhcyOLYyEmpwjeVLxnHhuQ8RmQfZuIjMNfACByuDRX2amnr?=
 =?us-ascii?Q?FBOLaoXC8Zj3tHMZBVqRpoOp0k0uYjkbV1gxasIdU0nzMlozxJCa7DkHlDpq?=
 =?us-ascii?Q?kqCugKIxPXVTvNlv7kZ0RqfdlOC/nrwzR4NONwi0de9h0EVbeEMTUAKVkxyM?=
 =?us-ascii?Q?0jxD8dLP4Svxdwdgo2vVJX2Ed4VEfAI3fv7s3paHHLoRV0Lk3uDt5806yPrj?=
 =?us-ascii?Q?nggJwCy4EM+wyBO4W4oVtVjidpgGmsu2lK2PNkK9YOhr9vjz9OWf7NsmW64/?=
 =?us-ascii?Q?KYWfkZuvt0VgBvHQR7crqVTp4pzRaFgQk5f22VgCQ9vJOBzRw1vkFMErdfoJ?=
 =?us-ascii?Q?SpuTIW9JN/Q9pUloIZBrlPg0WiC59gsArUCRiIjUoslp52e9Aiu9IiS7ZtTT?=
 =?us-ascii?Q?r4lVdIzsRuCjSPPKh5rnTs50ikoV0OY9TLJdlZXncl5J+SFAbHHRs17nKtES?=
 =?us-ascii?Q?9y/ZrY9OePZxmJSIlrwjm9CXxwgRKW/9tn/ML8gCjE2PniPYTMt0F87TG8DK?=
 =?us-ascii?Q?1NpL1rOypO0n8KfZTAvrBNIyx57QQSqU5mMqeE6KKlj0sUSoJTKRHPUipglD?=
 =?us-ascii?Q?ZKnfcdF9xJypYuTVF34AoHF/aiqf7IQq3WtciKgV7auLpDE6Jx5SpCt4z/Sg?=
 =?us-ascii?Q?Z2n2+aARCeH3XX+Mgwy45eMyIwih1yFmyZa1XbvYQDv014xKq0jryoZUgfSK?=
 =?us-ascii?Q?8F8RPEJexEKyz2kuf6HT2Qyp3edpRJDNih2TFXHQCpTwNbue+qfsJu4lwQNs?=
 =?us-ascii?Q?dMV572nR3aATSrIwpb37GMzyTq2H7NpqJ8gNCLKA9tX1oOwMgUHK/xGcHqXj?=
 =?us-ascii?Q?cNtaBb8c6yNO46P3La9/ozjzvWSiMMm+XlaYDlAkrzA6+zB4KLLUtUL6v/zY?=
 =?us-ascii?Q?D2hPRiTwILHQOLPX6k3789cJSEr3jj13DPmF9nb/NF4QmuZFvVDzgyBtL0Bs?=
 =?us-ascii?Q?9el8bGGRFe1WQ2g5eQxMFMR4iG2iAkuQrdohF//K322YKjTndUSFnigvnsus?=
 =?us-ascii?Q?uuTxrhZa2otheq/cAhtK5Iiguj5+7xiZEFQaLVkv1oKqVXZPDsz0w/ACvCrv?=
 =?us-ascii?Q?TqLL6Buh1QanAFwzAz/24nc1IIACnn8Tcpw4cVXms6T28hIBwoOKMHS5HS64?=
 =?us-ascii?Q?mFyyvJjKXLGvDHxbQKJz+uGW1eU7kHmUCXubcY7A+3clXiEAc1DeUZmXruzC?=
 =?us-ascii?Q?nqOtGvfinHIIyyUrOpVy74wWVI/0NBGCP+Vy+Phv0MpVs2BBo5TNFLnkpsM6?=
 =?us-ascii?Q?GC1FBv5GnGkfXFxtOMTzH+9TTQiLXOPFuEofn6k5G6EIuFRuyOWvXf/coMBu?=
 =?us-ascii?Q?F9TwpErEzYGhExG5/6N04us6tSG0v+9KhY+A0sBCS+45nr+wwLaBHLKttzzY?=
 =?us-ascii?Q?qKJLhLN4En0QUnEuQCzT0ZR+JeAYcZDC3MVBzrxUFO2S+dYowWww8gs5M0Yb?=
 =?us-ascii?Q?tBF0whUxVi8pZ7S2ufPgNFNT01J1x0zXevAV3a+xSr/5x2mJWSSQCCl/Fgo4?=
 =?us-ascii?Q?oRtDHhc8fcpXamn3GZ3F6itOZcl6OEI=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 84696cfe-7651-400f-fd21-08df56392b67
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:12:45.3055
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cOvxLQHXhgvr5DRX4FUn0ZY38BNbfPy4um5yvUhkipiLWANYMpcwGQFPub40YCLRTBXJo594twbpN/FJ1ahK6L80n5jcO6qDV+RdY3Uvx8Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P189MB0885
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 09 Dec 2026 21:12:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20546
Content-Type: text/plain; charset="utf-8"

wget reports pre-release tags as upgrades (e.g. grub-2.18-rc1 as 2.18).
Patch 1 skips them in wget; patch 2 makes git use the same marker list.

Testing:
- new bitbake-selftest cases (fail without the patches)
- devtool check-upgrade-status -a on oe-Core: same results with and
  without the series; with grub without anchored regex it now reports
  MATCH instead of 2.18

Jaipaul Cheernam (2):
  fetch/wget: skip pre-release versions in latest_versionstring
  fetch/git: use the same pre-release markers as wget

 lib/bb/fetch/__init__.py                      |  5 ++
 lib/bb/fetch/git.py                           |  6 +-
 lib/bb/fetch/wget.py                          | 30 ++++++++-
 .../prerelease/files/index.html               | 14 ++++
 .../prerelease/releases/index.html            | 14 ++++
 lib/bb/tests/fetch.py                         | 64 ++++++++++++++++++-
 6 files changed, 126 insertions(+), 7 deletions(-)
 create mode 100644 lib/bb/tests/fetch-testdata/prerelease/files/index.html
 create mode 100644 lib/bb/tests/fetch-testdata/prerelease/releases/index.h=
tml

