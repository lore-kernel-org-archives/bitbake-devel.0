Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.17])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98748.1797337746600339648
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:29:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=JNc8Ckvx;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=JNc8Ckvx;
 spf=pass (domain: arm.com, ip: 40.107.159.17, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=SiTpbLOVO9V31fsPwfTwGmxEimkjC82j8+AatmJR73MoTkpA4mZfUYx6WQw9Ealaq6dFPn1BqhwzOPY0Ng08hIzcxQFszYTbCQ0/moXNu6PeyQtTQl9t+ujI3jji6CPB+ahsmfFrSqmendtQuGimxjP67h1LVZ6FWkxYRP9OuWO8aT1Ap3Tq7/mf9R3mJ1kw+C2KSkbO7Cjh6wFeuM3+wv+RE5il9DmznIhXHUc0k8gEQGDJzZzPKSxN6YEq2RMlDuSJIvzPbY2WKeiKcX1T3gcQi0kBhyif88gJ5/dXaFPHXB940HMN2QHbvwiDvjuQYv6TSqosZrnk4mYmth7zAQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eCAeitAWveOTeC64wZsTsw/PXTRH5N1s0IRDCUh6cJU=;
 b=BA4dK1jXLJwon0X9yacIkywVRGDReus/wpywqtScBQkv4Rm2gAXitmwonmGj2ALNxEGlnEfwnjOqh1BlMcT6Omz0xdnU4EX240dtDQooSnerxxxnz9m10GcN6PX8Oa4W6iDvxa1gitte034nKMkXn5ZAwZH3hnvQha0URcaEDiJ+SiGXHlalfTigx7M6r0mBvFvwcRFnyM1fzbjV6JtHek1Xn/WkgejkbwmDmupxKQ8jplEEL7ABBLVU+cWDmufG0U4c0Rfp78PSxNPHjpDi6oHED7sdSp7XXeWc4OW0yFI1l0oUFhQH6vWt2vK7V2aU1ANgPfv/+t3UTE2DTv39sA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.openembedded.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eCAeitAWveOTeC64wZsTsw/PXTRH5N1s0IRDCUh6cJU=;
 b=JNc8CkvxBzYCR/EEPdFyI2QorsNruZWe7uuaqWU1a2zybaAzOGgGD8pehvG4i/HlxtFioc4zfuHFSfHylni9SiVfPtwe39ckesiUrzx17fnjbpt5tbokvpBY3SnZf1oRoIF3nuYSvwBaDQ7FQtU1G1zVs93OyeV7kD1kB8OaLsM=
Received: from DU2PR04CA0086.eurprd04.prod.outlook.com (2603:10a6:10:232::31)
 by GVXPR08MB426399.eurprd08.prod.outlook.com (2603:10a6:150:392::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 12:28:59 +0000
Received: from DB1PEPF000509E3.eurprd03.prod.outlook.com
 (2603:10a6:10:232:cafe::62) by DU2PR04CA0086.outlook.office365.com
 (2603:10a6:10:232::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 15
 Dec 2026 12:28:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509E3.mail.protection.outlook.com (10.167.242.53) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 12:28:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hKEZ9wWxR7EzwsrP69ASOomiYjVqgp29b1S9sRL6eB1TZXEaJZTrtp6TdZHp5GGFcwyoMNTLI0mvPCSk01Aln6Kj+HLajsNE9QD+gPZmScgyHGr4yAvVKZfKqs/As5DCCWo4991iqY5Xj7Rq2r8SOtBNO0dpOBk6ivfOYp4/KFfLp6zyeGI7rnr7WRacIaKCH23WgUxO4MQNMSMADVLmAnIhpsfpAVnPmci9rOQLNH5GmpIYCEEBNEz+FVoJr2UDPA09W2pyi9qFeM1loH52gi/Vyh103FLKYPItPX4xbQ57pXC+wAxttHowZW11T0HnXu1LjS+j1NdanuYpk4qq4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eCAeitAWveOTeC64wZsTsw/PXTRH5N1s0IRDCUh6cJU=;
 b=yitTjNaAPBitpzR7AB8Y1kA9JEdIzsLE8NySD22alIBuitWlBgl9vJE//d1VWh8y1ykbpehX7WKcrHqKtgL2txnXrdVfIQyIpFXDqfJu5mqKevZ7gcU2fo4cCKi8i3PwwpIRB7Xz3KdAWlwt8FcaDokeM3GUccM5N5gaEf+P9AZh0sPcI4i02fVNBXFGx+DIdXIvcmjHlE4P6TEDUKdGF+gZcrllDkqE3bh3Uux/u126wscISsQ7ZXpRz0HJaXd78iOywV0424hyOKCWsNtB1NSU5RddwbgUM6Yj2TdqPUL4ZjMeNasGaqgf7eZbf0BoqxD3ZJ3AyE04bEoiW+emJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eCAeitAWveOTeC64wZsTsw/PXTRH5N1s0IRDCUh6cJU=;
 b=JNc8CkvxBzYCR/EEPdFyI2QorsNruZWe7uuaqWU1a2zybaAzOGgGD8pehvG4i/HlxtFioc4zfuHFSfHylni9SiVfPtwe39ckesiUrzx17fnjbpt5tbokvpBY3SnZf1oRoIF3nuYSvwBaDQ7FQtU1G1zVs93OyeV7kD1kB8OaLsM=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by PA6PR08MB11583.eurprd08.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 12:28:24 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 12:28:24 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: openembedded-architecture
	<openembedded-architecture@lists.openembedded.org>
CC: bitbake-devel <bitbake-devel@lists.openembedded.org>, openembedded-core
	<openembedded-core@lists.openembedded.org>
Subject: Re: [Openembedded-architecture] [bitbake-devel] Boolean values
 changes merged
Thread-Topic: [Openembedded-architecture] [bitbake-devel] Boolean values
 changes merged
Thread-Index: AQHdjI41gTiGvTWmcUiD5FvrXcp/57deBTGAgAABM4A=
Date: Tue, 15 Dec 2026 12:28:24 +0000
Message-ID: <13E937FA-42FD-434E-90BA-84CB6F5E9AED@arm.com>
References: <18F1420D6258DCE6.537320@lists.openembedded.org>
 <7fb2ec22cb5839f0ec82f8ba811537924f9890f3.camel@linuxfoundation.org>
 <1F82DDD2-1D01-490F-9183-923242D8C6A6@arm.com>
In-Reply-To: <1F82DDD2-1D01-490F-9183-923242D8C6A6@arm.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|PA6PR08MB11583:EE_|DB1PEPF000509E3:EE_|GVXPR08MB426399:EE_
client-request-id: 4f2d09c2-14a0-4067-86cd-bcbfaca4a203
request-id: 46b9ae43-66a6-4e40-fc10-08df5aa6e9d9
X-MS-Office365-Filtering-Correlation-Id: b2007b00-7a55-480e-2650-08df5aa6fe7a
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info-Original: uESY4Hyj7uj5cmtCgZIWyTwPLwEWmJFr2YWmSENs39RLlp3FYG+M+qs8Hr4rB/5MrxHmp9b47rGFYQ0Iaifkqpc6bDBtYNFxcjDV+CaRRwBdcJCm3gPKboNx+Tzdek/3HR07xb8Ipmq/xpSJbZ81Tg8xXqXWjpamuLlE5/0/A/VWf8a69mEeQmVYp03lnwl7Cluf0aD4+w4CnciaOzY36zQ77fpNcsSx0gG22JjakKZZfC0OyBj8p1FvWMyN+wdY9ePOh1n7vXkGjiJjC6GDxOD9zEEkuvyzp+OWAHAR0gABlMQeZqPFDttWw3O/nzqsvE/Zxu2ghm6fZVd1HlKYP8Kap8kyiwIof1t4fsYbbxyfv4vpVENZtnAQDrQnYovPNQhNtwzWM0x1Aj76nPj++Gdy9rR2D35Va3Pg5MzeEivMAMEpH3nx68no4F0vTuN2EDEpZDtflNkhCwobZx0kRbLbgoFdhLPVPI0TtLMMbzZG5dCkhzzb9GMtFp4C39/76KHZp4lG57TdQrLiLTYiA0T1n78s72VW52hyMWxZ2OYZVVaJQ1wydlyJiGbrfoI9p1VwCp14phYcqMQ69CilyeamHeJmM3yOpVtsMdFeTt7xWtQippu+Nn8tSkqFPY32OOa+a3pTBgHBO35wcw3pkfQdZjlKGe7QD6By+talhkq9T7TPuB82drsVWf+HYn8tUcDGney0HCGRToZ0/NTbiEX6HkJ301CiYD61QwdbR2Q=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-ID: <1E42DFC4B1190945BE5D0458EEDAB114@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: VmneksEDMFhRClDvbygXDhEPnnx1NIp5zPEVASlUbhJNE8PJIvn5xkZ/2WwoDkIbisDQE3M3POLY6Djn1Mdw0k/XnE70APIXQIORc/yzJsIgM6VdRVslNVkXAPLS6lkKSEUXiNnUxA0VslnR08TpjhBiZ6+y1DcYUHwW6DTwrM7kZPmnOeqUIqEcU2S3AQo18NsaWxOfpwwtXB4b7zeZQQMyop6jhiC7V/3BO4Cvq5f/gysRNjkqfSb4BE+84Ck/gLk8A4hmIPCb4xJIXJKj8QgFidYnHs4sZ+Y/UUROTrF33m2MJ/XMYf+W78KI+tWSuzTGJXtULJEcHwHCYwz+Hw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA6PR08MB11583
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB1PEPF000509E3.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 46b9ae43-66a6-4e40-fc10-08df5aa6e9d9
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|82310400026|23010399003|376014|35042699022|1800799024|14060799003|11063799006|56012099006|4143699003|261009223027099003|22082099003|18002099003|10067099003;
X-Microsoft-Antispam-Message-Info: rGYf74au1XJKBGEy5hS2IwzkWafaWMJFqgG8vnS7sYKH1oWbsnbW7ysWeHMxzRVGvsurMrGgcZ8sqoHgZb+Esoh5yshgtJkUu/0F4JjfOf6USe9kL6afTBzFTnuSLC/r2a/YrNXnJumzhiqbiTW+hWzuikp5XA+yZloGrHWK+hZ48Qbu1+pcw8xJYUaVlH+ako70kENkFaCK3R3SCbuw5QFnV6XBgEiINIA1SKlt07PnXK0HCpiyb+6Ky0bIxZfA316RXAKjTIrza7DBz/as9Xt89qiHXonQPQzWyw9+V4aj3u1Sr/6/pqTagHe7M9AAbeEN5tmE3CBJoetD/IgxVxKtP344rij+7/OZiu81W3n8tSAlQ5i4aEVPfjzaiAiUlOaOLMUuT/CoMUP245/qyS/+Hl7ORi+bx6bkT2aq4cw/4UdvBkdBGLQXyY4vwwUzxQ2advk1l+jlED2cnV2rCwU/4exRkPFMuDqaEDA6EHQDDgO+gY93KBFMjZLc1bammKpZ9zApOTyds/oBDBA/KrsuG5Ah3ntqw7b88m1pIL542K9UhdScWEJvW2nFCpv4wxpFA5r01hSMZk7Ns59y+MYzoUBOjabLP0hYoGzm4oqAbuJBqLGJ+owKvxhMXsyIWcdILb3jzmYdCZDhtK7AYJXnQlHfjf3XnBeirEw9sCBcfikms39/xb5vFUdcBmd5naW/OI5n5fgZ0HVB5mbAhQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(376014)(35042699022)(1800799024)(14060799003)(11063799006)(56012099006)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: UZCKDeMwGlpy4Q1pGYHZXljCxN89IPHVzCyJ9tDK1W673JRm3hqjE0hze75pqJmW0qUMlvdfGNk/kKTfBBTWf/V0cLCndYXxTqhnovrB5gEFxnYVwxbarHgKO4jZvi2jgF0hlQJ59aaj6hnPERYJ7yYcUjgGPjAnBuUG5SES98oUYtDp05gSOmWCfO95MXIepd8YZ+pefEbNhw0Qm7oYNXMEFtoG3ZiRFyq6okBD1wmNnaSObUg4ty1qiLCNF3AfQIXU+qcF50PP5m0EoREOQYxLTSU3MameBwD2YSfy2+IT/pdj93IPAJp7uqJ0rR+5H/p53AznsSIImrGuVddhz0EiWNcRTq9k+omPPLADDOlfIwnLegOgytoDdfSfoBh6LBr4F54814MDkjGiT147ckRdikt4rM8ZBsrT9EDN32SdK9wedrwQsH3gm3Z4jOQb
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:28:58.9391
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b2007b00-7a55-480e-2650-08df5aa6fe7a
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509E3.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR08MB426399
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 12:29:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20579

T24gMTUgRGVjIDIwMjYsIGF0IDEyOjI0LCBSb3NzIEJ1cnRvbiB2aWEgYml0YmFrZS1kZXZlbCA8
cm9zcy5idXJ0b249YXJtLmNvbUBsaXN0cy5vcGVuZW1iZWRkZWQub3JnPiB3cm90ZToNCj4gDQo+
IFNhZGx5LCBVUFNUUkVBTV9DSEVDS19DT01NSVRTIGFuZCBVUFNUUkVBTV9WRVJTSU9OX1VOS05P
V04gYXJlIG5vdCBpbiBmYWN0IGNoYW5nZWQgaW4gbWFzdGVyLCB1bmxlc3MgeW91IGhhdmUgbG9j
YWwgY2hhbmdlcy4NCg0KSXQgaGFzIGJlZW4gcG9pbnRlZCBvdXQgdG8gbWUgdGhhdCBJIGNhbuKA
mXQgcmVhZC4NCg0KUm9zcw==
