Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25090.1797033746202676376
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 16:02:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=e0jxAR42;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68069d7312=mark.asselstine@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBNWuxB4156008
	for <bitbake-devel@lists.openembedded.org>; Fri, 11 Dec 2026 16:02:25 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PPS06212021; bh=hLzWnb+wrol6hJsHEFis
	KYesyXCdwV3U4LwQy4Gpblw=; b=e0jxAR42pcfeeqPn8bqn82Rgh6H9icb/Isb1
	tHM7+YHCk4UI/OL4/oPtmPvEV8h+hDka6HbWD+InAQUkM4hN2qXalDpMGWpMi9yp
	yIzlwWVxypRURf8xmTTl1JYsJaVbZxcjm1S5iIeFtwgcnts1KpbdWY32zqdSEVR6
	DH/JOCt3dJfh1D5+ehWUd6flhGN/CsjqJRw/AOexTXKi4HutrFPQKqQrl4YNDdbd
	cctzbyYldUspM1GiiOc9piJE9mFbysMDAANkkZqzPAfnMG8KTKAETrL05UoPoaAE
	lkgyfKBUIi1I1W78M+2qQJynIQTEvg5FCV3UhbRn/et8saJUVA==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11022072.outbound.protection.outlook.com [40.93.195.72])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jfyf9aqmh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <bitbake-devel@lists.openembedded.org>; Fri, 11 Dec 2026 16:02:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WP5nYfxhBLVWnxK/jU7d5PwbqUvqRi950emsLWNiXLm/bUxEfjE/McUrdKBc1wBQm6yz4D0Yv0EA8OKVPtWnaezqYmST7JZoiY/PU3/l1sJ0gDxRpI5Z/z/Q28Ro7vJzWQKJ5x2roWwtwRTj2omLp5PprJ2qsZyvBpLvqS66SDfiOn207mmVfe8xrD3pRWAe5sIqHLslEFwW/apEty6o4E7MWGHpgTuYai4YqlQ/s0xxi6/fNF5tSMwqw/D97nLPClKV3Vq9Oqr9O9CXepfqSQcXiyw0Dz1QSx6sVagBtLb1qPZbs0MpNRLhGJSNlJCk1+83/R3c2PqgNHuUKGFyUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hLzWnb+wrol6hJsHEFisKYesyXCdwV3U4LwQy4Gpblw=;
 b=kYdzyJa47MEVnj7snfgj2sj4QS+pBYMvfBVGgqXix9hSRoGFgOyWoTlZFHKGDvGtLsqPTRfaoxAZ3z017HeTWpchNbVAPz4esHLklV7GLEiNp99JdzGsEvi6w17wObfZuMR5+2f43ZpC7NRCyyLjKpKud6L6caj9ceo+U1eIBFbvVyjWFDeH2RlZefKzpofDtMru14tP1a63icnBUl57L7PIpD/OHfTz9fVKUl7S2PyWu2cUgkPLBa18X0dMJQN+B7hZjsHEjPV9LyCOzF/Xr32sXz6CcrFF7KUd8BuJLzaTOMA1g18yFUuxksrtGDvs4gaVzLwXoaIaPEDZxMtxRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from CH3PR11MB7865.namprd11.prod.outlook.com (2603:10b6:610:128::10)
 by IA3PR11MB794841.namprd11.prod.outlook.com (2603:10b6:208:54a::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Sat, 12 Dec
 2026 00:02:22 +0000
Received: from CH3PR11MB7865.namprd11.prod.outlook.com
 ([fe80::fc04:e93b:a64a:199e]) by CH3PR11MB7865.namprd11.prod.outlook.com
 ([fe80::fc04:e93b:a64a:199e%5]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 00:02:22 +0000
From: Mark Asselstine <mark.asselstine@windriver.com>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH] command/server: Warn when the server's BitBake code changes on disk
Date: Fri, 11 Dec 2026 19:02:10 -0500
Message-ID: <20261212000210.1131714-1-mark.asselstine@windriver.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT4PR01CA0314.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10a::25) To CH3PR11MB7865.namprd11.prod.outlook.com
 (2603:10b6:610:128::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR11MB7865:EE_|IA3PR11MB794841:EE_
X-MS-Office365-Filtering-Correlation-Id: 301dd0d5-6ac9-430a-c961-08df57e3324b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|52116014|376014|18002099003|38350700014|10067099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261021123027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|6133799003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: SzGoWT0VdBqmky3Hn4Nwzyljl/yVcotsHT70eAG9Y/IX3XpVm/tyNly5pyb0GvT9XVRjhWEyOASqiD0SiaeztYwfj2grb/CEQKW3ZoeB7bXKkINF37myD/a2Eb5TAmhT/g5WMZp6bekMPbJgWHRnANN/xXvyHzfqyRCQggY74bZAa9LP0iziVtDSZQjVtqiPtXUPzcwav/YjTv4abGruaVfrGgh/eAbYIKeCGcxOAr0sfhCb4EtjHRKlieYxuQV1KluNciqZyIoKLoXkm9D1g3MOJ53vBFy9nwawRG3xUORdWFyKKMOfTafJNueL2hJpD92r/PiSklXAL5RV1C49mFiEYcmGn0NNmwjoiNopZ7xaSiYpcAU7/hw9ud+ouRF98W5dbhI/nKjH2bpSj8X8U9QbOdMk1qvneRsb2AoqiiOgRD0EcfkZOw0sPUQH4qjZ+fTn3U0rc2OdDw577kkXmE7hxBA2S8VHmXfnA9ttTb04IK+35lTdhehK6ee5tSzHc40Io7ywIImI+MzrNhiKUkljfsFjExqT1KiOhOx95fKxLfa09tpGsoM+AtB0Ggfn0YBfOwoU0mADZbNIH5lwBrrVVAei8S9/W6T8YbwfVChFsey+uTVN1Vup6fD8zm7NyY3MEQFP7m6OJwqQPTF1bQvEWH2+UHZgKZNoQxjPPhJYYd5vgRZ4+MyrmU66VHtMxmRoio7qkeJE9uGvmbzmHqdtKJ9pIjAfJrozzAP+fKc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB7865.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(52116014)(376014)(18002099003)(38350700014)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021123027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(6133799003)(5023799004)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0B/5O+3scsoS+WFg7HbS8kZzivAusCFJ5cYUKj+D5yD+nj6hAaD4ObiajnhQ?=
 =?us-ascii?Q?kPQmZmVAXR0Z5nbjf3eboM4OtmwLxrDJf4OD8Vm/26EC6H0zApIj0/K4pmlg?=
 =?us-ascii?Q?p0ZTvUlv5wOyrNtuHf0R2GALs4xGbuQpmNdnyTceOBMWWon5S4U10Oh+DbrV?=
 =?us-ascii?Q?+vk6hQJmuArfx+JxH75pWTfSDgapYDKwd976zczVU2lF1gb2HUFjsnLJkKnM?=
 =?us-ascii?Q?hRLMHwPN27kFlf1FmtidUceQNdvI7dEXp3ME/umsypDuiNsgoeHOyKNUkopw?=
 =?us-ascii?Q?+qYw28rRKzgkjiZNIj+28tlRPDAibdwbERmu3zFGc18BlFr0ay5TQr9ne/m+?=
 =?us-ascii?Q?9BVtHLugSBQarIdSzyCwyLiZjwstPjiFwJWpLr9EEV06nKiGR/DUPPy8Z7iC?=
 =?us-ascii?Q?0yLk2+r8neXLdgN/kjUmDGiMgiLr639QDhvERiSBxXuGSxM+OsOFejx76plv?=
 =?us-ascii?Q?KN8C5lsahOJoQFWcc5uJQF24svzN+sfYhDUh07z1Vm+uUJZjW7+ebDtw3cRM?=
 =?us-ascii?Q?I9n3VnkK6jSj63fb25EtGzMXxilW/QxdG8yVeMe4zoDfHMFZOC5LdHFNbr8g?=
 =?us-ascii?Q?pBGxktfcCnDwMP8p3t0vfsj4x0Y+ZX79CqtFFPhPcfxfta8lsJ8vd6i5ZvYf?=
 =?us-ascii?Q?SEA2v7ffqfqTMYh31O4M0VPMUfpS6chxsvQANBoJswg7glJ0s6h19NIgds6k?=
 =?us-ascii?Q?CipKeuv6T1SrPIuiTLlNVEMbk9IUNCu/UW4WnCUmbOIYA4q9Be0RX0JFd4CC?=
 =?us-ascii?Q?XDmPShJgJAma+5vvoCwnc0y1706U8zUb1xD0U/5SW74dtlgdBugdamu+b5O8?=
 =?us-ascii?Q?GSrEBEDyXPmlsaT0w+nNII1yciWFYzMhK8A+yT3Fmtfr9EmEKlsBXSimke1J?=
 =?us-ascii?Q?QX3GRr+O1B63UjmaSxwGM3s1KrIDZo6ilkVkPFiNrDwTgFnFa8rE42vR/Lr3?=
 =?us-ascii?Q?iMiTq0W01Qej1nuLDYj/XjAEnNnYL5eiZMtSw6GEuBUVg8PrHkpvi4rIcWsm?=
 =?us-ascii?Q?DAozDmknuXR+r1QGbrqodOK4gxV4Kd2c06802162EWQe7MLnXIoT1w1EXwc7?=
 =?us-ascii?Q?kmI3bj3UzSxoQOwzLSG0Ue1Slj8lkuE4niFYjv5APu/0L1St18oCx0DP/fO0?=
 =?us-ascii?Q?Ymn50ia2+TVcy/itmZx0ueimIpKCckfFUTGIRtf3fcqmROQMibjbbVPk5/AM?=
 =?us-ascii?Q?gnGwCnXH0/s8Yva8JCMhgXfnT/v/2GBephHkdQXe52qDED7RTJ2GD5/pr7Ex?=
 =?us-ascii?Q?VzEQQ0/CzBd2QNDnHnJ5ipI23r4CHn/Q8ijkCPqnsxGEdL+xuDWx6z9FndqT?=
 =?us-ascii?Q?ss1/yz+TZDEQmb1EhDLv5kDyCFOYCyvb6cJENsqEJ4xHp7OJU13sKZPQNu9E?=
 =?us-ascii?Q?9oRo1La3WN+r3VMazLpSOkIMd+u35R9hdjbDQf/p8iX0RTglOZfjGrgt/D3L?=
 =?us-ascii?Q?J7CZoX7zJcxZHiVzZxpg9RhsdUebFBdCQFjUH8wlDRiM+DgRJgr/x0ItrKGp?=
 =?us-ascii?Q?F+uocyy9IwrfDxjZ1LAVgmnYKYc0MsPy9WdfuyZU12sIdCkNfXfZ/UBGQkL2?=
 =?us-ascii?Q?ML+5IdKni0BUxBTmwnqhAgglhQIa1+oYRo/S7cXbXpvfm/vtskM9+pjWTGb4?=
 =?us-ascii?Q?/PJDGS2jsyTbeQhqq40XhFvbY/fiqD2jZncU6b87X4rT69zXSkMqm6L96lS4?=
 =?us-ascii?Q?bwTNpNLDgSSt5UmNVRl/DXlHlQtHFGZPN4axZV5uaEAX+3dyagOiRpd07Rm/?=
 =?us-ascii?Q?w7KSmHvHHBOmE9z8MpdB8rUyUVu7vik=3D?=
X-Exchange-RoutingPolicyChecked: oTkMXWJzhAY9VJRCLcH9J+S9GIZCwv53NG3dYH8vw50Z9L/Yp2u+3hcBVkzYKSCLMR5GEOy/lkefmFs0GDsG5uSu/W5R2GtDgPXh932bS97eIi28gqK8DM7j3qf2+3DogVL64VNExcaI+LoHSHYog69uJ8/mg0Xir04MOYWlHih5LfPJ/wZoeyqZXOu744hMna0jRJ19VYD7wZDa2lZXmFAAt/ztEHB1A+Ei0T0d0M6x8ubld9zsIgaz0VoQATpvR+WLGt4jY6bQUi8GoXuY+/TJP8u+eImR82m8cPHOvUAZyVw2UxxsttItA4VrCfOYletCvr3qOeyiuySUBFQU2Q==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 301dd0d5-6ac9-430a-c961-08df57e3324b
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB7865.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 00:02:22.5058
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pg6fmyJpGr1rlIURzOLxNwM85Gly0wUuppCZhrIhBoFO8tOCOyi+hUnxfV3Famx3SABWweRY8MBnxdIaNuEpkhb1HMIEiNCKMWFHVuG4JGw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB794841
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA5NSBTYWx0ZWRfXy70IQ68OX8UV
 Nb8ndopFRLT0EGC4bFkSwptGnVo/tF4sJRBAfWICwbievyxSxCWeup2dVBy6OlF/qNarM+h+90D
 uYN5PrGBlkZex3wOSKK8t389xAwv9PRKusZ6az6gDyKTa6ocFCin
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA5NSBTYWx0ZWRfX27yvXX2U9at0
 0993DTXGyiaaZOc037HM7wl/JrUpZy/AbwrExiISkgOeV6anxhjFj/n9baFTNC03QrZYpGnrZSb
 JgF5MsCiXaqj3GqizrFNXrrKrD05dX0gmofESc7ZTumNescInP5ykNNIqLB6rvuRKoMiw3wCBQO
 +jKmNPlyHiZJGaIzntEaFVku9E/amdTfxdc+QISVym5I+/TybYgrgMZyQSg/g+tXzohH1fhIX8w
 zOXeNndMCSBIqbdKKtHFxxKo+dY4GJzaz4IhW36ttTIFzZ0J0bIJD+Uus4hdpinB7QlbbJeld2Y
 HLJ9hOMncGLNYEjEJSt7ZG1FLxEsh8qcX8Qps+4VQGLU0J+bzy6Qk3zt6N8BxGVD6jV005aaRWa
 55HTHHZ7frYsIjW+lv1vNVGGLSEP6XeIK+ioodmtBCsZz/4BEiQPtGTtEZtg5yNJVKhMEkzlPcB
 qhAodMG4CTdbnRZgL9w==
X-Proofpoint-GUID: z0Uf_xAzzETpGdCLu3LUstdt3nR0bBFp
X-Proofpoint-ORIG-GUID: z0Uf_xAzzETpGdCLu3LUstdt3nR0bBFp
X-Authority-Analysis: v=2.4 cv=APpTTis9 c=1 sm=1 tr=0 ts=6b1c8f11 cx=c_pps
 a=oU/Ts+293Snq71mcenrglA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=t7CeM3EgAAAA:8
 a=Zf_T3DTq2JMOruprL3IA:9 a=O8hF6Hzn-FEA:10 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 phishscore=0 lowpriorityscore=0 spamscore=0
 impostorscore=0 suspectscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110095
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sat, 12 Dec 2026 00:02:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20564
Content-Type: text/plain; charset="utf-8"

A memory resident server (BB_SERVER_TIMEOUT set) keeps running the code it
loaded at startup, so editing BitBake or switching branches leaves it
silently out of sync with the tree, causing confusing behaviour and errors.
Have the server record the stat of its loaded modules and expose a
getCodeChanges command, which clients use when connecting to warn that the
server is out of date and should be stopped with --kill-server so a new one
can be started. Servers without the command are left alone. The check adds
a few milliseconds per invocation.

Tested by touching loaded modules with a server running and checking the
warning appears until the server is stopped.

[YOCTO #7827]

AI-Generated: Uses Kiro (auto)
Signed-off-by: Mark Asselstine <mark.asselstine@windriver.com>
---
 lib/bb/command.py        | 11 ++++++++-
 lib/bb/main.py           | 26 +++++++++++++++++++++
 lib/bb/server/process.py | 49 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 85 insertions(+), 1 deletion(-)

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
index a103b0987..b2ba49756 100644
--- a/lib/bb/server/process.py
+++ b/lib/bb/server/process.py
@@ -35,6 +35,54 @@ from multiprocessing import queues
 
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
+    def _loaded_files(self):
+        for mod in list(sys.modules.values()):
+            f = getattr(mod, "__file__", None)
+            if not f or not f.endswith(".py"):
+                continue
+            f = os.path.abspath(f)
+            if f.startswith(self.libdir + os.sep):
+                yield f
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
 
@@ -110,6 +158,7 @@ class ProcessServer():
         self.server_timeout = server_timeout
         self.timeout = self.server_timeout
         self.xmlrpcinterface = xmlrpcinterface
+        self.codemonitor = CodeChangeMonitor()
 
     def register_idle_function(self, function, data):
         """Register a function to be called while the server is idle"""
-- 
2.43.0

