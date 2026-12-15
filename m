Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.98862.1797337487303276655
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:24:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=nYPsrAN+;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=nYPsrAN+;
 spf=pass (domain: arm.com, ip: 40.107.130.52, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=TDqkdnCplZbHudgfFE3Fkl+6CN5KpwUPV6hILWhl8UTyvmtDN0kZO5SVobh5ayzRlDd/hb5BHG1Xlek/8YuFPdGnPxSKYaANKdrL/TkdzsVpQGpnzbCsrOs1ZIqjQc4aiRIR5PWf0RmAdMFFQBWG99QIp5BAgbeZswatytmivt04FvnnBQjJINUjYW3QRWFHMKNUZXKMwYz7zaD8kALHHTvS5GxW/11557p+JoXo/RRdHcfIsYw4DYQSKk7pHgIk64IJAjrj7f/bkGnLZL4F5wSJ5ejqXFPgyT6/5g8vLoMPLmZ9f55XSfDAc590TW51PL2sfeXtipMEYcTReCZ8pg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7UE0Tn/2m9uyu5xdUVcmT1GTbuS/YsMyrJvhANTBhC0=;
 b=vTSAmOwhS/1oru1wm9/aZjolmA2aGlk8zyirx5NWZlbTCyM3AuXiLg/5wXy2o55XAW4uV3x8Ha4qaE3LJkGn9tPY6fJgVH1qw/0l+VfXKCqfCK7zdG8JBu5vxy5ENMi3GWCneQa3StEDNjCrwi/QIM0+c4KQ0vkJFCZoRinmCWRzqICj9GoQNwZ8rox2QkNRoDKxwWSYZDAMG7hq40xp6CjmhXcNc1Vtc3nTGrvKhdj4J0L6rTIGAc43fg/V5DPm4mhZ386Wc1IqyTXdHJSa1gbnj5s75eKaVizOleHoiTUeLWm7dLfAevHlpouZWHharowh4aU4l9Y36/5ijd1gUA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=linuxfoundation.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7UE0Tn/2m9uyu5xdUVcmT1GTbuS/YsMyrJvhANTBhC0=;
 b=nYPsrAN+EgZ7GYGcXhgTXpe1/kaTLJZzmsXjrnjLxxgCOaV0nrE2+f4DI2uGBdXRtxkADN22XimundBMhNAb8uoq6Pumr8Qu78Bfow8HD/qqyUh9t9AgI0rx/NerpUdrwLVRBR3Wl8qzJWWIrCWRQZf6/hefcWpKtoueqIgMtEU=
Received: from DB9PR05CA0029.eurprd05.prod.outlook.com (2603:10a6:10:1da::34)
 by PAXPR08MB6430.eurprd08.prod.outlook.com (2603:10a6:102:156::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 12:24:39 +0000
Received: from DU2PEPF00028D0B.eurprd03.prod.outlook.com
 (2603:10a6:10:1da:cafe::19) by DB9PR05CA0029.outlook.office365.com
 (2603:10a6:10:1da::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 15
 Dec 2026 12:24:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DU2PEPF00028D0B.mail.protection.outlook.com (10.167.242.171) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 12:24:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xAKkW+HptEZPTE9HiIN5RsPEt+yc1fvfF8FNjbRqKkVVI9nFw/iG1WREwGkLOWzFwclcrbPx+fQzcF0UXOb408OcLw/G2DsXvOz7/iLKBuBab7GQmH7Eh3IVYnavp/EDpd7/8GqyTrhDTX3D7rA7jFHMtroqsHJliLaYS9TRE7Hbw9/dAhpGvI+/oXfSx8C5aQim0IZKGS2rj1EgU6zomx/aoQLIqg5akcUItLsbN/LeiAyGJWQKEoiqZClgXeJWY1hw/le4mu4l3UVeLYzFg2YZo9qpD3cXhiaJkH3QGYxn47naI2Ad5802ePnXy4gy2Y6CRz1zWq9jFY6gIIluBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7UE0Tn/2m9uyu5xdUVcmT1GTbuS/YsMyrJvhANTBhC0=;
 b=W0Nr9apTbi85giFI5RlqNJtEZjBXVIBMidgZkm1MH2rhvb3WOOyYZ31wreEJz4teXUGwn2DGKKLLmnEFEHYC85rTGksiai2t4JCVAnkn+pSLyNV/55sFiDngBIE79oiTFFVExPJ8Spf7rNt2kOarQ2nM1hxDdSse5STYmoHUm90kixpW9EBTp/11Ewqxbnr/ux0atq224mKdKzuFTDsGnaXjJHD958ITIwZ1QeQGKVA26j8rLEii6ApESvFRdvc/uXbEldftiKWyLMPeoPuNjMwQ0gaHcy48Hk35qN6/B9WuKUoy9uGgAThxVVwUXIQz7RIbeVhcts/A95tm5aZyIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7UE0Tn/2m9uyu5xdUVcmT1GTbuS/YsMyrJvhANTBhC0=;
 b=nYPsrAN+EgZ7GYGcXhgTXpe1/kaTLJZzmsXjrnjLxxgCOaV0nrE2+f4DI2uGBdXRtxkADN22XimundBMhNAb8uoq6Pumr8Qu78Bfow8HD/qqyUh9t9AgI0rx/NerpUdrwLVRBR3Wl8qzJWWIrCWRQZf6/hefcWpKtoueqIgMtEU=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by DB8PR08MB5323.eurprd08.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 12:24:06 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 12:24:06 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: Richard Purdie <richard.purdie@linuxfoundation.org>
CC: bitbake-devel <bitbake-devel@lists.openembedded.org>, openembedded-core
	<openembedded-core@lists.openembedded.org>, openembedded-architecture
	<openembedded-architecture@lists.openembedded.org>
Subject: Re: [Openembedded-architecture] [bitbake-devel] Boolean values
 changes merged
Thread-Topic: [Openembedded-architecture] [bitbake-devel] Boolean values
 changes merged
Thread-Index: AQHdjI41gTiGvTWmcUiD5FvrXcp/57deBTGA
Date: Tue, 15 Dec 2026 12:24:06 +0000
Message-ID: <1F82DDD2-1D01-490F-9183-923242D8C6A6@arm.com>
References: <18F1420D6258DCE6.537320@lists.openembedded.org>
 <7fb2ec22cb5839f0ec82f8ba811537924f9890f3.camel@linuxfoundation.org>
In-Reply-To: <7fb2ec22cb5839f0ec82f8ba811537924f9890f3.camel@linuxfoundation.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|DB8PR08MB5323:EE_|DU2PEPF00028D0B:EE_|PAXPR08MB6430:EE_
client-request-id: fe559f9f-7531-4495-a703-aa78acd58846
request-id: 3e94efc4-6caa-4223-1572-08df5aa64ffa
X-MS-Office365-Filtering-Correlation-Id: cb08b54a-c26d-485f-ac7b-08df5aa663b3
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|22082099003|18002099003|38070700021|10067099003|261021121427099003|261022115727099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261102130727099003|261028144727099003|261102123227099003|6133799003|4143699003|56012099006|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info-Original: Qcu2/hL1rsTbBr9bHfrEHyl9SpvoHGBXCNEP0DvBFCyAmeFDekvQamf6n4+qeVvCvGQRHgNwPYPq1haUM+hPnVbSy3CR3EUc64FLviMsGihC5Pvj2Rzhe0vHmmxCbOUo2xcGf+fLOLPSgHRaibqOk0ixO+uRt9e+dTTdzYrODp6qr4ACtGrOoG+HKoHJo8/dUoRdIte3l84js9lEsowUvk/alCEzok9isbbLKs9b+QLz+nSK7UFtGQjHW5BxOcjPviuouFRsCNwwNtubTkozttSRN+rdK7EOO6QHRuXzp/HwKG1JuYeX7zAw+bEAgw1Z6G6fre72IjuAPTZ1NLrLFJSgB09mvINCw6h/wIxiwelNdmbJJDYWwm49mKc6MHBG7QtUgrUihtP8gkDUljrWr7cIbWOtyLdYeaszSBoUHO4BFTclOksc7AperF5Wz5QEmH3Bih+bqZ/5acIqBSaR9Sq0Ml28KZayIP5dhvl0TKdCaE2ndIdwExui46ZwmnR1Xy0ixjtnGy1hbgoUtQUqgy1TYvNpKF9Hh1X7Oh4zeXCSqWE4sldb5ErC8PPztXddmNmAJb8RG3V4gpznl/P3q7oRo7yQRVxMJD4wUBA9zsg5UpLMLzsxD9mDH6XCpEQ7pBv5jTUSnSlAxZSaW84Oi3pImvQBjhMi70FR4oeESriB1hkAfTmRcIxrpMJt3WcTgbDGZ4Oo8Dpl5IGIYJH+sCpQSemPEscLdpegew3lI+E=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261022115727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261102130727099003)(261028144727099003)(261102123227099003)(6133799003)(4143699003)(56012099006)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="us-ascii"
Content-ID: <2F8D9890D0846840A4D2A2D698770CF2@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: g4nOrCeKymXpHdi3J+CFEHluSSvDchMUqgvZhf1ny/O9txMthIDOINH1n3JwE25f5MlNnYIz9wp0suFr1T2IhY8ytqceOBaEcBJynbAh3bO/O7W6rLLTPcTfzHHa+QGAcZRdrzyK1fdc5Nh578RiMwV/FVUgXWouZRxVYu3DjCUG58YjU7AHOP8OAMquhnaIW6qZenCxxzQjlOJfdsaU6jewmEg9YLIUwxuC3Wt3aVe9g1ett+Qv64F//ornBxqEOQ2tfmtEeWmMa6OXTF2oREFA7Ws96DzljWbcKh881HuKbFKfXRtqaqmWAFCzjWtZih0548H+qaKtzuOHcU6qGg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR08MB5323
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DU2PEPF00028D0B.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 3e94efc4-6caa-4223-1572-08df5aa64ffa
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|35042699022|36860700016|14060799003|23010399003|1800799024|11063799006|56012099006|4143699003|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261022075727099003|261026140227099003|261026121527099003|261102130727099003|261022105027099003|261022115727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: TY9w141mbpWb0ERoZYz1wpvy0pDjj/sKwgFU5XvtQ+bcNHoPRefoRBPnog/pBRMAyNWB98FXf6TAAaReecj166QdkJUPM7oestSIRsW+/hdSYgELKee6N5tZErFT1Wy5FNtJQnJEa1Rrw69+lIXc3KUg4uy3fXjij6OciOnO0ilrAbe6bHPXN5g5ThJIKFj60JNR7TzqVv6esvms80wm+1DyH4hQRczTK0gZrpplwO4aoiaX4rL+BWOHX69bV4k1jpszkE7NLFSsUogdBdsOWAMvgCBOtgWtGBGqWzvQ2rVBDTldVRNzoKPIYqUni4h0HZaIZEVs1SH0INBktPjhXzJyU1DGti+btonTPU+mybuVVFxRYPnGK/VgMt/u23ZaMTXLd/pbnrtKagqsSFFxW7jr/bS98RspI2WmoWrDFiezkoeqGyJ70o8oUMO138W0QsWDVx2tf8iuMeM6T4bo7k8kuoEgiZszAF/yXGo+OWkq9mW0d4xSQ0hcX8qCqyGaHZZC0loJrrC6MCfK0uOxR50YcKGAT4YILmPyEnv+KJMph47Ui4TJn6DT2BVZ7eVEaF5h00ochDdkiRg+pcAld3ky42ehJqPooHG7P06wwxqVfmlx4ua7MzhgkUrn/CtrMQz6DHzlCVIj35LJmaLrmJDfH09EgwVFam5TomkJ+S2ZsQg11/TPH62gi3KN5tdlieijOvKraGTrHJCe4jGnbw==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(35042699022)(36860700016)(14060799003)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261022075727099003)(261026140227099003)(261026121527099003)(261102130727099003)(261022105027099003)(261022115727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /JhaTMfXR6IB4qKF7NOmFduYDCi3Q392NozQ4Xr5ARTs7xI+wCwMt959oGOAhmkf5G+ZM3Qf9w0cDvW6XsOjmg4w4ZkEaR1C/3T6q16B5Xfi8sl477ksgUhBbuwbnj45XWf7xSNkj/W3vEdr1t7QaZC9V9Wb15ByHgmzHmLnr9aeYTCVQEgIl36Gs66M0Rh76zx1Bgb8G7MUy8KY5vtjo6IclyjIhETWuZqhD7cBnZSnJ/iSFEpfAo3MUmm0D6khl6sV9E6UDkL0HAqplZHme9cOGH+7fMlJdUJKPO6SuYKD0TW2fuzqG/x5aGThlDWPtJv5c4xdIQtMaZ9gYE4wdfqJyyBMWXIBYAI1Gldzgp6mfBTUxyddeOB6zUM6A/zOtSn8U/59sPKJZNncLqjApnT28YqwDU7z5SxUeWOtQ5gQXDR38mwUhtLqWSo+2ukf
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:24:39.2671
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cb08b54a-c26d-485f-ac7b-08df5aa663b3
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D0B.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB6430
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 12:24:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20578

On 15 Dec 2026, at 12:16, Richard Purdie via openembedded-architecture <ric=
hard.purdie=3Dlinuxfoundation.org@lists.openembedded.org> wrote:
>=20
> CCACHE_DISABLE, CLEANBROKEN, DEBUG_BUILD
> INHIBIT_DEFAULT_DEPS, INHIBIT_PACKAGE_DEBUG_SPLIT,
> INHIBIT_SYSROOT_STRIP
> SSTATE_SKIP_CREATION, SSTATE_VERIFY_SIG
> LICENSE_CREATE_PACKAGE, NPM_INSTALL_DEV, SBOM_CVE_CHECK_SHOW_WARNINGS
> UPSTREAM_CHECK_COMMITS, UPSTREAM_VERSION_UNKNOWN

Sadly, UPSTREAM_CHECK_COMMITS and UPSTREAM_VERSION_UNKNOWN are not in fact =
changed in master, unless you have local changes.

A hand-curated list of variables and flags that were changed as of current =
master:

[export]
[fakeroot]
[func]
[network]
[nodeprrecs]
[noexec]
[nostamp]
[python]
[quieterrors]
[task]
[unexport]
ARCHIVER_MODE[diff]
ARCHIVER_MODE[dumpdata]
ARCHIVER_MODE[recipe]
BB_GENERATE_MIRROR_TARBALLS
BB_GENERATE_SHALLOW_TARBALLS
BB_LOG_HOST_STAT_ON_FAILURE
BB_LOG_HOST_STAT_ON_INTERVAL
CCACHE_DISABLE
DEBUG_BUILD
ENABLE_WIDEC
EXEWRAPPER_ENABLED
FIT_KERNEL_SIGN_ENABLE
FIT_SIGN_INDIVIDUAL
GI_DATA_ENABLED
GIDOCGEN_ENABLED
GTKDOC_ENABLED
INHIBIT_SYSROOT_STRIP
INITRAMFS_IMAGE_BUNDLE
KCONFIG_CONFIG_ENABLE_MENUCONFIG
KERNEL_DEBUG
KERNEL_DTBVENDORED
LICENSE_CREATE_PACKAGE
NPM_INSTALL_DEV
OVERLAYFS_ETC_CREATE_MOUNT_DIRS
OVERLAYFS_ETC_EXPOSE_LOWER
OVERLAYFS_ETC_USE_ORIG_INIT_NAME
PTEST_EXPECT_FAILURE
QEMU_USE_KVM
SBOM_CVE_CHECK_SHOW_WARNINGS
SKIP_LDCONFIG_POSTINST_FRAGMENT
SSTATE_VERIFY_SIG
TESTIMAGE_AUTO
UBOOT_INITIAL_ENV_BINARY
UBOOT_INITIAL_ENV_BINARY_REDUND
UBOOT_SIGN_ENABLE

Ross=
