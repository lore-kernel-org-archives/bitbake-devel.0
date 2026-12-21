Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.50984.1797863219596903573
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:27:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=b1mrkvsh;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=6815dc4584=mark.asselstine@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBU2L02135114
	for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:26:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=PPS06212021;
	 bh=hoBWsykTlWCwDUzb1GKcOyK6nps9KALqtfCk1TQgObA=; b=b1mrkvshkSWe
	Romq0cJhyClj8DoJdTM3RJPoa3S+o7RHrh/dRI4IiTPjyLSBz7QBixx2Nm058xB5
	e+KllTeNIyAlchex3iJqX8ecEPsF8xSW4qsAeJ7j6JXe9e0LFIaIiC5oNKS2CvDG
	COvBHR1Dvhm8GWDPTZjdsObOzXb6WeoG5WnJzerme0gMMIBgExdeL2zcIY6eLpZt
	/s91uQZ/gHoQ4jJpRd45RZ8pFNUvmdy5+yjH+t0Vdbe2Thiu5braqp3jOq31/ERp
	syVuH1YHkRDYer0zsJpnZ+O2midJ86wC8TT2v4cjGDF1PoJIzv5UT62uuZ5Wd3w5
	YFbxOD8d9Q==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11021104.outbound.protection.outlook.com [52.101.57.104])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jngw7hyv4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:26:58 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rkj446xNQjMMNhXBw1NvTonOk7End7spMDg19TmeUcrVliwiZrGxqgUhohFow60Q8C8bOCqJdGzl4eBvgGxESdunHzgNMXMf7kc3OZX+u5lcB2pcIQJDigpG04Fo0BgrgyfW0nGvDlQpZo2AV3QUwXUiAvDhkzh1LeqnoZ2AxaGKA4u5NYRixUVUHZFHD8gfh17MPCwd1nCqP0zhj9VdYX6utHfDahbA8T5UwnZxpkETXdux4j6dLvdTB8wiYf6C/EfYEfRhQ9h+O5WKiGZVS5WkK5RV3Rsx8fhzR9Q1brmQquw0UT69D57fZ9z0kelm/zMQB3x3yBoOckHhEep4bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hoBWsykTlWCwDUzb1GKcOyK6nps9KALqtfCk1TQgObA=;
 b=x/FSiFRojrP6n9ez9v+g64QiTjpSiiaGOrLb7JMl5NjKlicfvpit5qVvp3O6UcWFPaNbub0MDD7wNAAmFFWkS4A1e0qL4Qn+7TBZSUZ62sUjqC7vmOlnr/Kn6ZhrN7YRDh5B99VDDzU38VzOg7zTVHezvcfcXxOfk3vjUhqxuCZPp7+c4oI1ctjfwdIMG82bpJ0MGpA3j6ZFaAaADzHzwDMdrOwR3Kdfd9MqeWFvGDeAT9MD0CgSRdsz+VArCH/MI4fjn/40Cs4Fi1PErsjuU1J27Eqa06dzoBknt5OKKOyBvlO5GpvjgjANqm9SZBsdFC1SFE5na+/nf68a/WyTBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from CH3PR11MB7865.namprd11.prod.outlook.com (2603:10b6:610:128::10)
 by SJ2PR11MB8516.namprd11.prod.outlook.com (2603:10b6:a03:56c::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 14:26:54 +0000
Received: from CH3PR11MB7865.namprd11.prod.outlook.com
 ([fe80::fc04:e93b:a64a:199e]) by CH3PR11MB7865.namprd11.prod.outlook.com
 ([fe80::fc04:e93b:a64a:199e%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 14:26:54 +0000
Message-ID: <c5688576-65cd-4b81-8499-c7e03e0e9065@windriver.com>
Date: Mon, 21 Dec 2026 09:26:51 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [bitbake-devel] [PATCH] command/server: Warn when the server's
 BitBake code changes on disk
To: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
        bitbake-devel@lists.openembedded.org
References: <20261212000210.1131714-1-mark.asselstine@windriver.com>
 <DNQFYA5ZKNBF.JRQLOTX1H435@bootlin.com>
Content-Language: en-US
From: Mark Asselstine <mark.asselstine@windriver.com>
In-Reply-To: <DNQFYA5ZKNBF.JRQLOTX1H435@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0142.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d5::17) To CH3PR11MB7865.namprd11.prod.outlook.com
 (2603:10b6:610:128::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR11MB7865:EE_|SJ2PR11MB8516:EE_
X-MS-Office365-Filtering-Correlation-Id: 016df5ee-7611-459d-c931-08df5f6e7605
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|52116014|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261028144727099003|38350700014|261102123227099003|11063799006|4143699003|56012099006|10067099003|18002099003|22082099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info: 6VKOdE9aJLPocagnFZkUKGKaFPb0x2+nhhAexfLkaB6Ld8bmpLsE0gYeVurXutHLihQgzHRxPvZOCzeud3i9gQ7udvTDIDuYyn/PTyaxtns8UWBi7Wmcpk7iylvejuUwh+p0D07RuQ3SdHtTmJXc8IDlhQq6uCLCvNvL262iFmfj9hQYEbYHoYKh4TJePCH8seuCsN8KrChBZ3KwY+uVmCy2SG/dBFR3f/VvEZORqzNVTQc2GPHtxQ1tM5XIH9nAy08c1p+Y0aCjHuuiZpAOMQg1QNsUPMYgPKuC327Lr2fVDWywTaeg/Mwcq7aqpXTH6tckPEYHe2OuGuSeTh1g5I3btJFvXeY60nEKOZaXUx7WBXCJKQk86zFmPGcjdKYRxR2Z7deo7q8Yl8AzBIO9HKAkzK7Lkm8V6C5YIF5DgIvummP73TuR1RK/30NosAUYQMp6N8t3PFNdbmbogVRH31zH6Pt/b/dRJV81iSxVrZPrJiAPCE6M6cmZxaYcceioQSS7UJxFB3gbTD11ml8Hf2UZGnevc7+EaBciabFXEy1Zb2yfqnjJ88norx/SyJikNKF7qe7AFW6XCssYLqjTc4kvZzpFMNIHWYcDy0LeEPOg64wxBKAXHW6yJzPdcOWx53lj53IsT8N3ks2Z0mmxWAz3+iGTeREZwbYIM4Fg1CY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB7865.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261028144727099003)(38350700014)(261102123227099003)(11063799006)(4143699003)(56012099006)(10067099003)(18002099003)(22082099003)(261009223027099003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MFBXRnFIRlBiWElHbnNidEJBYTBReXYvRDFoSnhtN3lFZnhiaU5tdE1RSWxh?=
 =?utf-8?B?QzkrMTdETjA4OTlYNWQwWG9sTEZiU25PRlVyd0pCVVFoais3UFp5NzJod2lz?=
 =?utf-8?B?bGpTVmtrUVlHTkJYMSs3SjFiYzMwODRoblhITmY2RnNNZGNzc1dyMzJ2TXBF?=
 =?utf-8?B?NFJNSDJyNjBVZDkrdjNrTERMdGlYeFJLUENqVkVXNnM3WG9HVVJNemZDZTlC?=
 =?utf-8?B?L20rMTVDOHF0MW5uRTlkRVRRL3FoNitEOEpGR2U0cFQ1RlZzclYzR3lQQ1Zi?=
 =?utf-8?B?WFZNMEw5WEtrbDFJSDh0L1NRNDBFa2IwaWJMbnhvYUpLeUJqa2U2OTZYTUVP?=
 =?utf-8?B?bTVBNldRM3FyZ205Z1J6Z1V2bHZnUEFEK1FIc3ZuVm9UUitxVnN2bEh6N1dI?=
 =?utf-8?B?Mk5GMEhQOG1XS1VFemJkVXhDQ0dRcVlIallweTVMSm1GLzNTOW5lbXVUcXdz?=
 =?utf-8?B?b1FPWnN4TFFscmtmZWVWQzlrNGlmalpFbCtrVy84ZVJJWks1ZzV3cDNzQ3F0?=
 =?utf-8?B?TVdDenBHanNHcFd3SjN6UlUrc1BhMGt3QS8vcFFUeDZYRHkvckJUYTBraVdu?=
 =?utf-8?B?UXJGbUx3RGNCSjkzMzlYME1SRWlLSUNwM0cxZVhqbWRuRmVVank3QzlJeDBM?=
 =?utf-8?B?T0JIREFuSk5NbTdZb1laWDE0QUVCR2tYV2Rkbk1RVEs0RE9GQ1kyVWt3VEVN?=
 =?utf-8?B?ZTdSWW8vWTE0cUx4TGI5Y2xOdkJrOFZUZ016QW1lMWVHQ200ZitKb3gzeklT?=
 =?utf-8?B?bmlxRTQ4TCs2RlJkdGVQWE10QWdHelB0VkFaVDJZWVJ6TFJjUGdYbzVZS3Js?=
 =?utf-8?B?VUdIU1dEVkhMQTBkZ0NEZzZwbnR0enRmemY5ODZIMzJEOVd4elpQNFJndU8x?=
 =?utf-8?B?bzVBWVJXdWJ1Vk9OcnN0TWxHK0JDOERUNUlEdWVPUHFtdjNMc1EveURlNDRn?=
 =?utf-8?B?Ui9vM0JtcXcrUlk5UTlDbzdkUUZIZVhOU0M4V1FRK3VUb29rbk9DNWlBaW9l?=
 =?utf-8?B?TG5LclNpZW0xc1NkVWRBRDQwQ0VZYmp6WXBaTDgxNjVIa2dZNDlVb2lMZ2RX?=
 =?utf-8?B?TkFWRTFkZUo0bFVWb2N5ZU1sN2t5SlpSQWhWRHlLYTVqcXZyQzl6U0RrazFs?=
 =?utf-8?B?b1JZYXYwTDdXY2pKS1MwZ1M5NTNJbHNqWWxNWmg5cW5FUjVYelVIbHRSbHhV?=
 =?utf-8?B?SlppYTVSTXl0amM4K1pjTkg4Nnd1WklpSHpwMHExNzBBaTlJMVZkc015ckFC?=
 =?utf-8?B?RVpiTGdlV1RKSS9qaXA1amNhNTZxN0lNRU90RWVTekF2bVh6czh3UFlJREc0?=
 =?utf-8?B?djJKaS8vdnAvQmNCOERYMCtJKy96VnNsZG10Vlg5RThkNDB6RFJuUThGcGhH?=
 =?utf-8?B?Wnd6U3p4WHVMWFJSejNYQ1ZSeHlnbGR6YW1la3BGbXNzQ1pZT3pqTHZOaS9P?=
 =?utf-8?B?aGRCbUxIcFdmVTZoMjlhQkx6Z1RCbDVwVkpTWVMrZUszTXlnUjR6NEVBalVO?=
 =?utf-8?B?bDdyditrbGlETCtRUHdKVjl2RlNpMjAzTlBGUXo5YTNzdlc2Nzg3a2s2aUs3?=
 =?utf-8?B?RWFlWXBla085cGlYeHZnRGJZdHlBMjRsc2lkL0N1eUFuSyszOXYwZngwQ2JC?=
 =?utf-8?B?V2VsT0hkazdNVk5VWm56d2VTOTRZMG4vSjVucFdrUkRmUUZsWDNoUEZ3cUlH?=
 =?utf-8?B?WE4xRFFUMUIveEVDY2swSkdwMHh5OVNVK3RlWE9VZnRQZ3F1Z2ZEcFUzb0xH?=
 =?utf-8?B?T3Vyc0I0aWhNaXRuZmhZaGw0SmlTK3BtS3dKMmxWSHFxNmtHWWV6MjAraG94?=
 =?utf-8?B?ZmZGYWFrOWNEYXRaUDV1Sk55MkRDeXozUjRKOXUvQVphVWtJalhPaHQyd1RM?=
 =?utf-8?B?N2dUQno2bGhUY1JRUWRjUHhwdnozeHl3MnVRNllQSzNsVTJjTDFrSE5nOG5O?=
 =?utf-8?B?VGxGTkRYbGxpK2xWbWhOcllObm1SQlJBKzZrQ0pVZUt1TEVsRmszNDd6N3BM?=
 =?utf-8?B?MHpCeWNHdG4wYkU5S3hpYkpmeWJ1TS9vdDl4c2ltb2EzMExkZ1ZSeVh0NjFp?=
 =?utf-8?B?T3NoRkdzL2lIYnVWbitoeEhGYXBKY2xvQWUzRHJPZlZqTGtJaUxzUFFNbkhS?=
 =?utf-8?B?dDlSdDBwYlhLQ3JtS1V5RmhnS2JPZDRyeFBnZEg1eGhVYndDNU9qT211OEhm?=
 =?utf-8?B?NjNINldQTDNsVS9RNENRR3lYeXlsaEJRNkV2M3lZK3dSQnNoTUlhV2JjMUha?=
 =?utf-8?B?Njg4RXdPVCsvVWtjeWNabEluRUhRN1ZqZzEwSTUwbDc2aGFrc2xwZUZjWEhB?=
 =?utf-8?B?NmZDbk5hYVVqc2g4WXpqODRRZEc1N0Nnc3lHbHU4ZFVDcWs3aEVQMmF1K3Bt?=
 =?utf-8?Q?fonkrDm52HgbE3ME=3D?=
X-Exchange-RoutingPolicyChecked: YT/dHWkjiCf7o2HldrxsXt12lN3nygL6pF4vOxzog71tRrBtQW1h1Ro64Ntp4OROhwWWe9SCuGQn9NHjI05Jz4ydKkmJsk8elX64vf6PIq8N5Pg38nX7F3KyTB6c0v3yvgdw1SNmSO8YDXkiNUeGLmz8sHIqA484oh/5eNW3YZn9gPYjpoPeupgitpkAicuvJLlC9HggGa/oP+MwNJryLmIh1RFqCJLDwHh2gtN/8uIyzz2PV9U1VqUNUbK/XX0jKlKIrSsbLXNH4cCOFhAr6qq2vbeoEW7A/thh1zTL3vWhUDaui2U+kMFvkq0pN1ZoG3WCsqqnHmfBsrdnSPm66w==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 016df5ee-7611-459d-c931-08df5f6e7605
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB7865.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:26:54.2803
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zWfjGYbKEZtDDEklULq0Ql0foteWh4TPomr8dZjLSp4b8jSCD4xoXW/EjkOXew1lIf1uT7d2wDsxhzZmYJ4WHriPs3rkPmjjBk6dENlxzMs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8516
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfXzUOMm5dIer55
 snkvI+Ds2KqU1NVkluw7YA4iCs6btKDByHJcBMgzvXoo+GKNlscfuYuTo9iGdT1cy4gxaYCQ6l0
 xQS8LT00Z7uJxZLoRbxt1AF1L59xRK4Qke83pK5vSgwdor1mDywOzdZ1YeemnpFQuYu/+nljeev
 8D92H4ckfxWIrC0/z0fiKTiR3vIrdj1rr8+JCpYgz2CPO5HN4G3gVR6T/O40jxNFIq4bxhcCVfJ
 Ws6Lil6K1Ub/2InM1ZSHKsKVTh44RHPOdv+/eb5wkztVRZDaeaUdMzBZQfrPnTVXOvthc/POsGX
 EW9woLS2Yz4LgGc4kAPvv3HIpUlWQJsfqoORtNWRHm1KhLpNbURD70Lf/4ByXAE1eTNpIDnu8W/
 LHoCwxDXM0+JS4TzAhnqAUlaJ1wZDFHra/uvJ+tAO2WQiWvjbaEhZ3QoNye+Rjnz/PkLomZ84v3
 XDaYV9wrdOVUtb1hAmA==
X-Proofpoint-GUID: AqY537NCAayhhEwnnztML_OFgyF8OIJG
X-Authority-Analysis: v=2.4 cv=BugIUoX5 c=1 sm=1 tr=0 ts=6b293732 cx=c_pps
 a=qAO2aVrDdLyRlaU/jZBZ7Q==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22
 a=iGHA9ds3AAAA:8 a=t7CeM3EgAAAA:8 a=UUBtupc8KAos4PnR1-cA:9 a=QEXdDO2ut3YA:10
 a=nM-MV4yxpKKO9kiQg6Ot:22 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: Q-hZT21T2t1F-VCSUj1TI1D1Axt1qDIg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX7p0JLMOUe76W
 glbAtnkfuNlDsHgLvIHsVtJ7SMRXkZqs35gSreYei65/STzQk07HtKbYLe2va0qbpmqaeudlHPA
 puyoxs0+94wgBaLZxaEMrcEId6TmzuzoyWU40mX4TWyo8uAIOUT4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 bulkscore=0 impostorscore=0 malwarescore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:27:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20639



On 2026-12-21 8:22 a.m., Mathieu Dubois-Briand wrote:
> On Sat Dec 12, 2026 at 1:02 AM CET, Mark Asselstine via bitbake-devel wrote:
>> A memory resident server (BB_SERVER_TIMEOUT set) keeps running the code it
>> loaded at startup, so editing BitBake or switching branches leaves it
>> silently out of sync with the tree, causing confusing behaviour and errors.
>> Have the server record the stat of its loaded modules and expose a
>> getCodeChanges command, which clients use when connecting to warn that the
>> server is out of date and should be stopped with --kill-server so a new one
>> can be started. Servers without the command are left alone. The check adds
>> a few milliseconds per invocation.
>>
>> Tested by touching loaded modules with a server running and checking the
>> warning appears until the server is stopped.
>>
>> [YOCTO #7827]
>>
>> AI-Generated: Uses Kiro (auto)
>> Signed-off-by: Mark Asselstine <mark.asselstine@windriver.com>
> 
> Hi Mark,
> 
> Thanks for your patch. We can see some intermittent warnings on the
> buildtools builder:
> 
> WARNING: BitBake code has changed on disk since the bitbake server started (lib/bb/pysh/pyshtables.py). Stop it with 'bitbake --kill-server' so that a new server can be started with the current code.
> 
> https://autobuilder.yoctoproject.org/valkyrie/#/builders/43/builds/5250
> 
> I believe this is a false positive: pyshtables.py is a generated file
> and yes, here it will probably be regenerated as the buildtools selftest
> is running in a different buildtools environment.
> 
> My opinion is we should ignore changes on pyshtables.py, but maybe we
> could fix this differently.

I will review it this morning and try to get a fix out shortly. Thanks 
for letting me know. I had done a bunch of testing in the hopes I would 
have caught all issues, next time I will have to try harder to break 
things ahead of time.

MarkA

> 
> Thanks,
> Mathieu
> 

