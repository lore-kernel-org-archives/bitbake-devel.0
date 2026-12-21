Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.52505.1797868312036563882
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 07:51:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=cOLZq+YM;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6815dc4584=mark.asselstine@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFRTNW3198396
	for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 07:51:51 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=fah2CdwKZzD/qhkyjV6OvZg/nT2Y/8g5PY/SwprVOi8=; b=
	cOLZq+YMhB/Jd36NNwQGgwBsLNTW9W+WFYDDxvInb72bCBgaIC0Bous3iPzG8Yq5
	H9u2RihXiTh8OOjBdcLBS3Omaqc3qq2a4QOKOj7okyyb5UIthMNiCRLpw7EZhnj3
	w0Uqhh+tqObCSj+lM2VFVlEGGG0i+J56fskuTxPCaGYBLUDNjN6DYUMkeH5klbUC
	mhXsglvoCLkvUX0Grudcb/si96UGUP5xsIFc5Yj+eSzhh3jbsstXHD9SbcA9XGiz
	K/XkWixH4M3nstrIGv3rGMsigbioil7hV58sewK2bStBdiQG9i7da7NGAYsyq1EK
	esI9kfsOtLA5nhkgpSb1rw==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11023079.outbound.protection.outlook.com [40.93.196.79])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jntajhqay-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:51:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D1rSbFrKNGbwka4RbLxrh06TZGskEDoMf5pJUTn9Z9XCk5N9rCpBSHSyDqrDQkUf4vjycMGuJ25AKrn7IGnZKtLygq2xTMlvl4AW+t74bInXIdyIfuW2OYOb47BJZTrgDyJjb2Bb8aZ3tHGB4JSUbdQI98BqyVNmnUJcvdiHzd6acGfEp6D7C+CgOO1rUIS08fOpEcS1jKTC2jIJMbOEcFS1sLuRDtQOEb7l0081tzEwrHMImiHZgwdYHYtNgwuzhShyftE0UDLsfEEy9oNKvJHU4V2LPKQ+LPyp2iGBGZ6Uz2rvqF/pBBbh2ewezDNASuFi54gM0U9Uw3u4MFZ36A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fah2CdwKZzD/qhkyjV6OvZg/nT2Y/8g5PY/SwprVOi8=;
 b=QHGJmIwkK2erP0oQT0VYbBm4eWF4vgl8i87lIzcURSrXVMeWLNWBqKzjLOeC8LHhg1LPnGiuMLnXwH4h4tyt6ZFoTYkzog54hHddpN2fgyRmpTS6lTPmhFg8GgSF8I5eOnRlz53EuL9qyfnebQu7vlv9FWRhRIe5WPqzc0+ZgXZ5xJKW7SK9Xp0nKiaxN0ysLQNNJ7VnHKZV2dmnbESO0YUwylBVcVWZLMA0WFVUW7ZXpQXe2xHO+Qm5XDUU03w3p+BC5yYI9OoqNtu11Hjww13lfM4SUO/DATNgtigAqyl85nI94Z8o423SDRctfHBFw9fQKnP/tgb7CenMjB1qcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from CH3PR11MB7865.namprd11.prod.outlook.com (2603:10b6:610:128::10)
 by BYAPR11MB255391.namprd11.prod.outlook.com (2603:10b6:a02:84::27) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 15:51:48 +0000
Received: from CH3PR11MB7865.namprd11.prod.outlook.com
 ([fe80::fc04:e93b:a64a:199e]) by CH3PR11MB7865.namprd11.prod.outlook.com
 ([fe80::fc04:e93b:a64a:199e%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:51:47 +0000
From: Mark Asselstine <mark.asselstine@windriver.com>
To: bitbake-devel@lists.openembedded.org
Cc: mathieu.dubois-briand@bootlin.com
Subject: [PATCH v2] command/server: Warn when the server's BitBake code changes on disk
Date: Mon, 21 Dec 2026 10:47:48 -0500
Message-ID: <20261221155124.1222563-1-mark.asselstine@windriver.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <c5688576-65cd-4b81-8499-c7e03e0e9065@windriver.com>
References: <c5688576-65cd-4b81-8499-c7e03e0e9065@windriver.com>
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT4PR01CA0061.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:111::7) To CH3PR11MB7865.namprd11.prod.outlook.com
 (2603:10b6:610:128::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR11MB7865:EE_|BYAPR11MB255391:EE_
X-MS-Office365-Filtering-Correlation-Id: cd4f530d-83fb-4178-ecdc-08df5f7a51e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|52116014|23010399003|366016|11063799006|5023799004|56012099006|38350700014|22082099003|18002099003|6133799003|3023799007|10067099003|261022075727099003|261022105027099003|261009223027099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: CHEQKIcSLGM0ZpgmoPblBXeQB1mA2liNKZhR5cgVg9pHe58RGShthETJXhBy3Ax6X4m0mEs7Fg3cFYGljrLhmrtQ7rkiNFjWT0367gkTAde8W3+tHHu+I8iHpbOu6od8OJ2j6GPyE9I7JN/l0IuJoMCkbsUjOTjivDWdKnNSO+53yKWVYLvIKUhNjlPDe2SfTZ4MPjASwJR7J5KMdVj6MIaa9l/axLyuy8lY+XYg3tWotoYPvfUQTVdUP34vjAr6+e7uqKlH8RcdoipGIZrzhgD4DyLjAlLKnhyJuFzFMWo7STwDtl9HM0EMNifLTWRW5MC7KLwRgDcNKO9VlQ5qGlC/KUqJxpt6Q+JIqd3KHmykIq17eD9y6XfLT4RcUF6bKa1+RL1B2WHQA4VJsyJE4urOvMsPST6ZiSAiOuclKZ6Vz/9retAbpRwLCzYmWOLig2KWWY/jHBlAq71IwUTbiuLF+wEAeeS6dw3A7M5FfqydDgKz5xVqK/cCSK1KTUat/iqRQXj/LSdlFeosNtc408vvGWeKpxYNUG1EPbXbs8q27V37e2XFbj/K6pSgXWGDA2u7I3YF0en5th3kUajdc20+fqNRAVREnjTgUn1nNmIlL3nZcWG9YFGNAwoaS7VB5ImqOdlYHWLQL7q1gnZy82D74fYpda7y2qxpsm7F+rPks4WmPwTGGvDnIKaXvyioA8+3Xrvq/V++aSFR7NJwJOdN4JzMBrzUbYaXzdzWEj0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB7865.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(52116014)(23010399003)(366016)(11063799006)(5023799004)(56012099006)(38350700014)(22082099003)(18002099003)(6133799003)(3023799007)(10067099003)(261022075727099003)(261022105027099003)(261009223027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?965IEPpWPVuKX6RGZ9YkztgN5/iWenFlXmPxjIQaw8SpqVUbMeubb1eaKmYd?=
 =?us-ascii?Q?/4HlBQ8PNU2QDJVf0jtI+5g1fOHZ7Eocpj8u7UE4SmYhNXYfc3jjonLuHwws?=
 =?us-ascii?Q?FsdahSshdpJHkLbx3jk3XrLL1FT9Azmx+Q8eMqv2jcUTv0bvZ8/a767rqgGe?=
 =?us-ascii?Q?NX6E37ltt3vRlVYQUlTpDk2c0yTq/PVJguiPLcp+xdzcwLogNlT3bTqub1JD?=
 =?us-ascii?Q?vYW/rsJL5qZl8KRa6ZrXyM603nW3/beUe6cOaENfvjAyWB5yqCt5ESTIiKu7?=
 =?us-ascii?Q?4/9KIqXKDNjha3e4jeaKcWcnakNGS+vObTDpZLMSLrWcp7qAMMRplG6hMtfD?=
 =?us-ascii?Q?d7W5wd1BpOtLtW6VFx+a3JjQY1/4Mfl1i5+soh2ajaQBcLBrRl3ylZCgqXK7?=
 =?us-ascii?Q?UD2hLBV5HHvvU8l+UDcbYWmwv+1OXf24rPgakG39VhXW4e94fLVcfyr/gE58?=
 =?us-ascii?Q?7Ez3psiARumblw/M9QqNBj7yx2cBH9jWA4A/I68JTGROi3EEJh5hKGtvV6WJ?=
 =?us-ascii?Q?NlKjha7rklUlEocUXJzZWYCKJL44XZhcfMiunLt+rt4Bde0lqutIsrZePKY2?=
 =?us-ascii?Q?bOUZo+yWbVnIbG4J21mIqgsj4/EUwA9TBbOH2uJj40DQ8wJnemXHLDs384Q/?=
 =?us-ascii?Q?vWt41pA2tj0AI+7annfrMI46nOGu2t6LaiRR7jOlWQ1/gtwWWmXZwDfU0fYO?=
 =?us-ascii?Q?6Xby28G2GYTCaQ7AaNOmyv/agF5Otdcy1nBxB7ZsCIsAnffko0Wgjl6pSSir?=
 =?us-ascii?Q?hAfnIu6RW8A0bHxTlosOv+YU2dNx1LsnG9kmwTNHuT//pE8j1tJYScoAnwxX?=
 =?us-ascii?Q?haLww643NyJAJBEH+oj7xduCIueUculPoOmsJBHXIElyPYY7or1LfZFOlDkD?=
 =?us-ascii?Q?GIm5eqtgI2LNugZ7wPLkTripbbXGBbzWc8ORTlywTxLCYzIch11EvZggtykf?=
 =?us-ascii?Q?hc/c3lbJf5X0gJ2wn/y2pX5fOzUNEjsuwzMkSSDgNbAgujNIwfsNdAlE2zGz?=
 =?us-ascii?Q?Q/JJiIYqL2XwW8DZKy2s5gtEPZQN+JCVTsqupZ7ztP6nAllCkS8KjP4Co1dl?=
 =?us-ascii?Q?MJQXOFChrlhp62mBJ8h23mwoRXmEU4swzGobhDAWRlJcI/6ejM7ihCRCtmXZ?=
 =?us-ascii?Q?dcoEpIkTo0MnmCSWYq+APeqydfMrLhVK1jxg5nhK+MlFsU603boZCg/fJsDl?=
 =?us-ascii?Q?4vFdOd3VgdJ/7o4XK0DvYh/Z63W8j4wSKRXLWlJyXr0jit3LuUPliMX+let8?=
 =?us-ascii?Q?UU9L6rv7S5UNaoaPAaVBQ0xFfgZHZBBdfWsj2YAHwnK2qe98X9HEbpax4NYq?=
 =?us-ascii?Q?4FH3L2OWhmn6TTs0+l3wwEIqqOR/Ii8x4g0JnLp7WpNiNwmOx/4ksM4YqdiF?=
 =?us-ascii?Q?3HXLP/lSA5loqUSFdqeEe7hWfVnMdNqwRkW6oXgTIowFHrA2+pjmfSE3ZMe/?=
 =?us-ascii?Q?i0PFY4BIknyx5wsj9MlU93a2bNANXlQj8qhLXdK6WwvHj9P0QcGOXr1VoTp1?=
 =?us-ascii?Q?UR0dxAgzYv71WyRUlgpi6a11aAUPM51kbk7L5iI/eiriHGIAaxwwRcQDVzKU?=
 =?us-ascii?Q?eZfw4cOU4KzGooBTJtZME2xCyJgKuIyD+Zigg6c0YWSsbV2F+63aVpzH5+NU?=
 =?us-ascii?Q?3WHPhor0234n5K4b5g9XXJX3uBtrNSssWpk7c5zRC3r7Dke+68JZrJmoXvbl?=
 =?us-ascii?Q?Ohtshh5sgyWzfDFlTAW0gz3yjMhtBAbK+aORdrqDiWfl2zBEYaliA0AjbrYa?=
 =?us-ascii?Q?BUfSduq/GLwLVkXPbvswl3IS27rCkCI=3D?=
X-Exchange-RoutingPolicyChecked: giVpEM1BlAh25Urfw2TGf20edSIFWb0MlhQmEubh8mMqfWlRgoswM2g5ix+U+V3RhZGGj8bdHwRNTYCj102ra+WMCNA+biSIupD1vsVI+KKM9Mc8D4ZhVyx/AC2/HQMT+LERTeTJ4p6+sy4AooVPbQjlXUtcfCk2EVYAo+FWXOJNmXcgpCRXdudHXhjqrb1mxwTthKzZYhpDsNck+y4oAY/RgSRmp3Y082PkU2VUbTmasGq5P4KvoPWYP+bnqI8aSRWYk4BFps6um8zIqciyBSo3zzPB91W61pW+YQACF2CCD+mVEFdYxlLGKfMq2XeUxRYEimNxGJrQIxJvwYNxLw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cd4f530d-83fb-4178-ecdc-08df5f7a51e7
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB7865.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:51:47.7779
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dToo+KIQqADuSkSm6I7H5oZOq7m2GdOuEkgBTWU54GAf869eJera9wZL7edcUx1bUIuK8e+BpThI+FISZM6smTnRl5qhoPuWAZssN/0hIPo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR11MB255391
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: l8YiUFXl4Muo7MRECPbfVTCXYq-qE70j
X-Proofpoint-ORIG-GUID: LdTxLOEX-lJsXH7XP0NsSWV7aaXcvGel
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzOCBTYWx0ZWRfXxvpDORrTK9kN
 7r0TbFOrjKXZ3prz/7tCo52mHlTEhBKjg2lyWVJ40Y8VKK/uJgUxuHCj+i3g9VBNZI8APu9H0wB
 2BO3oEc9PPOHEzDz6y7r/JV8pDRHUlbDzJ/1TNv85g06i0SxOF6M5/JFaFwSf4uZU/eW7u4u1Jw
 j8Ywk37yUWIG/J3Ykewosm4RJuRWh63+5z+KfJ7sikb8NUrke1a/a/jLd4Ry2Ho9cLHAGiX60fC
 euLcbwVAFljTWihoDlHW3ZyJNEiw19ETxKI742RiROXL+Y6JzBdrGCiQ4cHv/RAsASbZ8cBZkmT
 eTNPGN6ZWlV0CG6Op5T3hW6crgvCdyNcrw2tOmDfusORapeijv05mCFfEMb9adInoIFAZ7Pj6m/
 mJ/TmQ+xIAIAD+oAPMc+bCGq0wrI0rYkm8NjGdGS3LPy5ucvagPM+XwDmB1wU2i0UwfTWz0jIP+
 zLiSaoLCtwCcg3pKfJQ==
X-Authority-Analysis: v=2.4 cv=e9aT2qp/ c=1 sm=1 tr=0 ts=6b294b17 cx=c_pps
 a=5P+eN9gLjwhLWG6aGfyBiA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=t7CeM3EgAAAA:8
 a=2hlraGgV1fhrRAFNSrIA:9 a=O8hF6Hzn-FEA:10 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzOCBTYWx0ZWRfX9ddUnxct/Ar8
 fCBA7kOwXui6mTsq41yRqJ1+oVcPy5c2a7jxaKIUqJOu0PM96J52v2EQT1n/5zyyoMNIkxJ1c90
 bLMQjDgEsQG9odXRKGDC0cXtsHQFvgqsOsNzKYQ1qK9k+gsQwkQe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210038
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 15:52:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20642
Content-Type: text/plain; charset="utf-8"

A memory resident server (BB_SERVER_TIMEOUT set) keeps running the code it
loaded at startup, so editing BitBake or switching branches leaves it
silently out of sync with the tree, causing confusing behaviour and errors.
Have the server record the stat of its loaded modules and expose a
getCodeChanges command, which clients use when connecting to warn that the
server is out of date and should be stopped with --kill-server so a new one
can be started. Servers without the command are left alone. The check adds
a few milliseconds per invocation.

Only Python modules under lib/ are checked. bin/bitbake-server is
deliberately not, as it only parses arguments and calls execServer(), and
changes to it rarely matter without a change under lib/. The generated
bb/pysh/pyshtables.py is skipped since any process can regenerate it.

Tested by touching loaded modules with a server running and checking the
warning appears until the server is stopped.

[YOCTO #7827]

AI-Generated: Uses Kiro (auto)
Signed-off-by: Mark Asselstine <mark.asselstine@windriver.com>
---

V2 Changes:
 * Added a generated list. Files listed are excluded in the check as
   they may be regenerated and cause false positives as regeneration
   can change their file attributes but not their contents.

 lib/bb/command.py        | 11 +++++++-
 lib/bb/main.py           | 26 ++++++++++++++++++
 lib/bb/server/process.py | 58 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 94 insertions(+), 1 deletion(-)

diff --git a/lib/bb/command.py b/lib/bb/command.py
index b33e81d3e..b5d1d9559 100644
--- a/lib/bb/command.py
+++ b/lib/bb/command.py
@@ -67,7 +67,7 @@ class Command:
         command = commandline.pop(0)
 
         # Ensure cooker is ready for commands
-        if command not in ["updateConfig", "setFeatures", "ping"]:
+        if command not in ["updateConfig", "setFeatures", "ping", "getCodeChanges"]:
             try:
                 self.cooker.init_configdata()
                 if not self.remotedatastores:
@@ -172,6 +172,15 @@ class CommandsSync:
     ping.needconfig = False
     ping.readonly = True
 
+    def getCodeChanges(self, command, params):
+        """
+        Return the BitBake python modules loaded by the server which have
+        changed on disk since they were loaded
+        """
+        return command.process_server.codemonitor.check()
+    getCodeChanges.needconfig = False
+    getCodeChanges.readonly = True
+
     def stateShutdown(self, command, params):
         """
         Trigger cooker 'shutdown' mode
diff --git a/lib/bb/main.py b/lib/bb/main.py
index 5a49f73b3..a8d74267b 100755
--- a/lib/bb/main.py
+++ b/lib/bb/main.py
@@ -421,6 +421,29 @@ def bitbake_main(configParams, configuration):
 def timestamp():
     return datetime.datetime.now().strftime('%H:%M:%S.%f')
 
+def check_server_code(server_connection):
+    """
+    Warn if a memory resident server is running BitBake code which has since
+    changed on disk, e.g. after editing BitBake or switching branches.
+    """
+    try:
+        changed, error = server_connection.connection.runCommand(["getCodeChanges"])
+    except Exception:
+        return
+    # Servers predating this check report an error, nothing more we can do
+    if error or not changed:
+        return
+
+    bbdir = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(bb.__file__))))
+    files = [os.path.relpath(f, bbdir) for f in changed]
+    desc = files[0]
+    if len(files) > 1:
+        desc += " and %d other file(s)" % (len(files) - 1)
+
+    logger.warning("BitBake code has changed on disk since the bitbake server started (%s). "
+                   "Stop it with 'bitbake --kill-server' so that a new server can be started "
+                   "with the current code." % desc)
+
 def setup_bitbake(configParams, extrafeatures=None):
     # Ensure logging messages get sent to the UI as events
     handler = bb.event.LogHandler()
@@ -494,6 +517,9 @@ def setup_bitbake(configParams, extrafeatures=None):
                 if not configParams.server_only:
                     server_connection = bb.server.process.connectProcessServer(sockname, featureset)
 
+                if server_connection and not (configParams.kill_server or configParams.status_only):
+                    check_server_code(server_connection)
+
                 if server_connection or configParams.server_only:
                     break
             except BBMainFatal:
diff --git a/lib/bb/server/process.py b/lib/bb/server/process.py
index a103b0987..5fe94ea5f 100644
--- a/lib/bb/server/process.py
+++ b/lib/bb/server/process.py
@@ -35,6 +35,63 @@ from multiprocessing import queues
 
 logger = logging.getLogger('BitBake')
 
+class CodeChangeMonitor(object):
+    """
+    Detects changes to the BitBake python modules this server has loaded.
+
+    A long running server keeps executing the code it imported, so editing
+    BitBake or switching branches leaves it out of sync with the code on disk.
+    Clients query this when they connect so they can warn the user (see
+    check_server_code() in bb.main).
+
+    Modules loaded at startup are compared against a stat() snapshot. Modules
+    imported later are treated as changed if modified after server startup.
+    """
+    def __init__(self):
+        self.libdir = os.path.dirname(os.path.dirname(os.path.abspath(bb.__file__)))
+        self.starttime = time.time_ns()
+        self.snapshot = {}
+        for f in self._loaded_files():
+            self.snapshot[f] = self._stat(f)
+
+    # Files (relative to the lib directory) generated at runtime from other
+    # sources. Any change to the inputs shows up in those files instead, and
+    # any process (not just this server) can regenerate them, which doesn't
+    # make the server's code out of date.
+    generated = ("bb/pysh/pyshtables.py",)
+
+    def _loaded_files(self):
+        for mod in list(sys.modules.values()):
+            f = getattr(mod, "__file__", None)
+            if not f or not f.endswith(".py"):
+                continue
+            f = os.path.abspath(f)
+            if not f.startswith(self.libdir + os.sep):
+                continue
+            if os.path.relpath(f, self.libdir) in self.generated:
+                continue
+            yield f
+
+    @staticmethod
+    def _stat(f):
+        try:
+            st = os.stat(f)
+            return (st.st_mtime_ns, st.st_size, st.st_ino)
+        except OSError:
+            return None
+
+    def check(self):
+        """Return a sorted list of loaded files that changed on disk."""
+        changed = set()
+        for f in self._loaded_files():
+            new = self._stat(f)
+            if f in self.snapshot:
+                if new != self.snapshot[f]:
+                    changed.add(f)
+            elif new is None or new[0] > self.starttime:
+                changed.add(f)
+        return sorted(changed)
+
 class ProcessTimeout(SystemExit):
     pass
 
@@ -110,6 +167,7 @@ class ProcessServer():
         self.server_timeout = server_timeout
         self.timeout = self.server_timeout
         self.xmlrpcinterface = xmlrpcinterface
+        self.codemonitor = CodeChangeMonitor()
 
     def register_idle_function(self, function, data):
         """Register a function to be called while the server is idle"""
-- 
2.43.0

