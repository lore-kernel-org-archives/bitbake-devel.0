Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20639.1796155633722658358
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:07:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=jIaQj5p+;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=67958191ad=mark.asselstine@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1Ixwre2726568
	for <bitbake-devel@lists.openembedded.org>; Tue, 1 Dec 2026 20:07:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PPS06212021; bh=KCWN47JgbjdWLb0ghNrX
	oy3QadNjLAMMX1q7rlMzRbU=; b=jIaQj5p+EKEqXtSZKsP5RC+pZ7RmBNkIP6zV
	bfxNAnm09cUXKSaGPu7wQswOS4sm2cyfsIfNye6OaRtPdGWKIDKty15rf2F4+msH
	57RTo2Iydq96dmbb+hVpD07x98EGREywNupLNEV8N3J9zwoxjeU4Qz8saEXROBdz
	xgU09DLGbuNnd24riPwjBo+ZUmDgJe9o7MEZ/c+SftNdXg7lXqXm4rXBQKhGbUNM
	iUpX0M32TyNnRG4jyj1blA2JxZ0/6mk+1GmKyKUsT1DMpD0tPdHPko76YHlZdnPd
	Aw14XvYsXiNAl7CVNQ/DUMbdU6csCizOxePD4B1MuC3TInk09A==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11021093.outbound.protection.outlook.com [40.107.208.93])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7nx75dqc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <bitbake-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:07:11 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ESlkraqIpk+E+6xg9d5NPMbEhtrDVb3cSzxctd7AArWV8RW8Tbq2zPhTxQ1a9oOwNhwZf3HTU51JjsmxeiuIxpCtsVz35c+WlT9Y265IAsFksewbMXobCzxODL3HuFVrnd2N6WdHuK7gVILFNDlIG4FKExZKGqj5fS2QgNTlaftBOIGu+LGFy7PazQpHHpLMzUWoat95nICCzSyjHjC5IT1OjypyF7lFyxZ5gSaJ+1KBQewTrONYg+FyvpBVGNIXyjVOPL+YS+dinf59h8tvu/hagdW/EYXDoLTT03BFp1KGVd7Q94LPakzUQ8GHPbLDhDTmPzi/rc/zTED7XM5DYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KCWN47JgbjdWLb0ghNrXoy3QadNjLAMMX1q7rlMzRbU=;
 b=QRQQgXn1/1EtMsTN9QxmW6jDE+1erGJIKFKknRubQc0CqT12OgK1RoYsNaJMjo5Yl4F1ft02rW3CajJQY7wpNo3ElNIhtvFcB0CLUcJqntHsvbiadSaegZhLOWo6ZxvxAAyheQMJ2WieKa4pkuI2DtvjJQGakzv+JB8ZTOmu9kUSur29u9v/Ki+XI1WblbM/I/kgaNOv3Q28j9xEssOOzOQ8Z08BFxZlt4b59BOAmKbcPlqDgjVLEw6vCOZyM4nYpQXIfu9497IAI2mDQWwcToaYt7ulZue5fpsMfZ0gZFDgLLj9kLKrpqxtUK9RR85ofMpG0TaAdRjlkXg9qv4Avw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from CH3PR11MB7865.namprd11.prod.outlook.com (2603:10b6:610:128::10)
 by CH9PR11MB864741.namprd11.prod.outlook.com (2603:10b6:610:339::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:07:09 +0000
Received: from CH3PR11MB7865.namprd11.prod.outlook.com
 ([fe80::fc04:e93b:a64a:199e]) by CH3PR11MB7865.namprd11.prod.outlook.com
 ([fe80::fc04:e93b:a64a:199e%5]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 20:07:09 +0000
From: Mark Asselstine <mark.asselstine@windriver.com>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH] utils/better_compile: Fix error handler when exception lacks valid lineno
Date: Tue,  1 Dec 2026 15:06:57 -0500
Message-ID: <20261201200657.107980-1-mark.asselstine@windriver.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BL1PR13CA0004.namprd13.prod.outlook.com
 (2603:10b6:208:256::9) To CH3PR11MB7865.namprd11.prod.outlook.com
 (2603:10b6:610:128::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR11MB7865:EE_|CH9PR11MB864741:EE_
X-MS-Office365-Filtering-Correlation-Id: e0ce1738-3334-4f6f-721c-08df4fe6ade6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|52116014|38350700014|18002099003|10067099003|56012099006|261028144727099003|261021121427099003|261026121527099003|261021123027099003|261102123227099003|261026140227099003|261022105027099003|11063799006;
X-Microsoft-Antispam-Message-Info: rER/6XuIosmlySa8XEGaqJSRDfJA0XSvfxHQX16CTHbU0H/zEzSHKxwyYlE+EhWOtHOcQJvd/tGzW0/j7MC+jmGY+X67ITPDvlt7iGL2aAWnwGI5GlTlbOuP1B2Y8tZXe4smjsQs8atyPrQJCB3EJJ+4mVjyV8fTZ/z6hTjv4OHSn+gSmEgQD+qO6zoJ26CIPmgyO4a0rmWj24TOoiIi5InIt2yKrltONIyURAlK9Dm4semof8qjhZWt8JcIhfB5qivGPlj2yDpxifhpLAVv1FRrxOP18Fk3uGldrIWjpxLwFl92A5JM9Ri6VzjEePHNupH5m1andeKyBuGGJwl5BR4GEd46KCOKxFTVRZQf2ptFdbiUGXawVNMi60f1+hLw+SJm+qYsaIg4l57YHK2SA2pvPDI7ptqudq8Ag5+/zI1a7Ta7BBkMSidxGbUsdwbrcQxZPuOV43e6mBE1mmVZ9UBtgJnQORywlHpn4iI26lj76A55Xm7ZXbFDL+dEGS2GT7OBoyqKDk+aHI4gDkin16ZzJ4OBH73Vlwj+vDRz1Glavae3XFmRrxU6btuDILZTcjVClbpSrgUeMGCWIJgJabEr2f4jMWjG/P9x1Sa4zcTgYvnaVPQX+erLSX9S3S+p4WylvPPOXzuzez2+DEMq6XeAX/2RdeLgLzqMkQ7sjp3aTYtUp2I5vFkaa+ZHVbSxXMvbWJXKFljWkykt4fnxOdspj607ZkLOxS75OblYPX8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB7865.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(52116014)(38350700014)(18002099003)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261026121527099003)(261021123027099003)(261102123227099003)(261026140227099003)(261022105027099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Arw8Rge23UT5oYcc8jDdzL+5YsknhGeCHjBswRHPLAfH1HJhDRoVZCK2v8+p?=
 =?us-ascii?Q?U4p7LY3fQ33u4PpQmq6UfoMJxBnLLxfv3VlxqL7Zhw5QUjP/apjFdzc8DsKQ?=
 =?us-ascii?Q?rIiuH2bF9B+QAI8fvQT4nFOcfjVwwpDSaqI2oldUDsamP+UA270uXXJ+BTdS?=
 =?us-ascii?Q?G18jtMcobPoMM6tplSNVDRmLsVL7AiovhEEP0/VhoJfk7g1vWsomoswP7oxN?=
 =?us-ascii?Q?0cTgD/c30fG70847mVJ2r4OIHT01RryA9DPgcMM25HmuLx/H3kLBFHR+Is+K?=
 =?us-ascii?Q?MkJ2KEEirDv5f/fCWlAOu8znOD02S7UjbzaPhHVDvfhwg2cRFsb+pk4y2wAs?=
 =?us-ascii?Q?W9L7DKHw+Nw4GAg+BX0NAdTzJokuXCGrdyiWcUOOwL7Fn9U1889AO2uKJTEg?=
 =?us-ascii?Q?Zzf6ElUANp3jbNgdYkN2A6tYjEBEN0YV/Ya2JQfeuSGPjQS0sjVdrEzzkyfh?=
 =?us-ascii?Q?NfBW2orD7UJ7UzGPt82JFnggiQXyrsV5Oa7igmP5yN358qNh13eZ4ZBnE3GA?=
 =?us-ascii?Q?2oSIRprt7wWz6p9xZ55LZRbEDJGA+TVnAzk7bEUSsQi9Dnm4K4TeYrlFTV/i?=
 =?us-ascii?Q?5WCTl1LFh/jkOAbL4tPCbYyTCu2Rh6u7mZqvHWe4QQTq7gir62Q3MtP4mOP5?=
 =?us-ascii?Q?jQMzNiXo9JSJ7rhoQKiDYN44/NiqA1bob4oBEIC2C0EMJLpdgZcLNP46nSfw?=
 =?us-ascii?Q?oF1JsnOA/j1DKQibYQaxV9MbCRU5NLPr50VATQ9ILM0wn3/0bwGv1O/L5di4?=
 =?us-ascii?Q?lw/L7A6fzm0PjL7gJLqn3KZqIQKnVwpsg+yFQ1NoLiYOWn0mz25inGQQcpC/?=
 =?us-ascii?Q?KnzwXHhWuJGSU//bI14+E42Pw1YqlknQ+kYGT3TC7Fw5fOC+wWAbE/PgM2b9?=
 =?us-ascii?Q?mZple7Fpo2TiNstuBKUOkIU1Wo69cXfkre/NUkxMHtGoueVzjfBa6baNlWk3?=
 =?us-ascii?Q?c9W1uBnyJX2WgDAB1dRXmA4RBLtl4YGLDboWwa/cNiLRRvmqEQcxCMnPF/B5?=
 =?us-ascii?Q?eypYiyqYaNqTz7MOxBMALvLZuk47BSKH6iuOi0WtHbJ0nmM2b+UMR0vsp2OK?=
 =?us-ascii?Q?4NEqHbsjtCysTsKD80yWpcieaRhw9fOhQzxq+ORytvBTD6ZP7xnovf0l2Sqm?=
 =?us-ascii?Q?UTNWMJhl9G6J2tPW/PKZK1lFoVBcdZq0raNqkiMnW5Z8RUsOvJGINXVorh/G?=
 =?us-ascii?Q?9dziTbaoRhPGMPKfPLV1TY32Mp0DoS5wdUtgb1ZFhbpwrWskrFD8JzC599hk?=
 =?us-ascii?Q?bsZ3sDF+D3bBgq256cxXxZCIq8Mv/ovz+3cglcBcaDDVXkFmZMhlhPqFKTWR?=
 =?us-ascii?Q?QoaML1sugYrqUTaIyF1dbgkaBES53HRkS99dqD4vL9Fu8twPvnntFBRzzUsO?=
 =?us-ascii?Q?0i7ewEkTqGN/32Z3iZ76nhhe0zEyHh5oktxMZTycjzSlzK3QoJ9CEwnK2V4x?=
 =?us-ascii?Q?cCQ36e+k94RA+PC3yXclQI1tnsTQsB9SlIE/VKM9+N2TdyfnSPBvqEdrOBiE?=
 =?us-ascii?Q?E5sOr+Yf8oyuc8Cbb7cB5A6aiSYICAmhtkACpQNmu/YpwqvkAQ9BP1bvo3Jl?=
 =?us-ascii?Q?f/DP65E5PWwbpkG6q7Ba4ptafB/iSNURxWg7uAUbjj4YxIx0skqJ+WBESSzf?=
 =?us-ascii?Q?pNHEH8O4BwYRb2HKzuoScnh4hzr4C4QJZLOEiAbC8JMgMSClHNszd+0FjTsP?=
 =?us-ascii?Q?S6Dd0v8FgfCnkgnjBH2bxX4UldmPap5vtsTkiPze9i6IyIWU+vsCU4ebkopo?=
 =?us-ascii?Q?zW62HnGUg8d2OFTJslPP6Of1oPzzX/4=3D?=
X-Exchange-RoutingPolicyChecked: YP4sX+db4+t6qlI1VGOwXvh7Kr54JRepDuUtjmodyYKubeYLplPfGZSpS73lZblNcKK6s1yi7GXk7OqHQmU8tPoP1MuWeXqO8o9VpQQzpwRCUwv6818Sr5gF/RuWhmtcCXs2gLGVkvRj77ugZuu1z8Y2jYlSsoGgB3HpVuCDsm4TllTH2vMYfI8sdpPsYcBdbxeri0bXve1PVculs0UpVesLTgbBCaMBx21FM54oUuC5muc567vifXGhpi7fXDR61IBs7Ha3JwO9I77P0VxSxjI19S6OmiPVTAdaejSqI+tU6+c1qQQIV2yvKx8pvaTnHJO9nxe7sF7Y7ToT/x7bzQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e0ce1738-3334-4f6f-721c-08df4fe6ade6
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB7865.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:07:09.0708
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gUllLRH3D/cIdChBbCWudGtggPZU3sZEVHBp2Q9OvEaxLSp2cVWOTMvAGVuxH2JsYdcTksETE3wJ7ykZ6XCVAXhMJ/7f2FuhHr0kc/WBx84=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR11MB864741
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfX39rjAGNKgBhZ
 P5pLNaVpPCIsRwiiWio9p+aKbQ5/U7K2uefCsVwTXx8WKUytby82HMO0dCZ2MNMOLcZpVF6fsuA
 BxjViLM5vjB2VWEqLhD8xiB3+okGYEdsypZfV6nwASfitqL4vJvf
X-Proofpoint-ORIG-GUID: aM1OiATt4Pt5vRzIlT4uHvdM641q6Dny
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b0f28ef cx=c_pps
 a=fLTejda39blwXVQ+ySBHCg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22 a=t7CeM3EgAAAA:8
 a=a_0q2yKmREUKeuKv9mEA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: aM1OiATt4Pt5vRzIlT4uHvdM641q6Dny
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfX3Px+/ZVMbeYM
 ZVR2dUpEmef3AsDmCSr0wWcSylKj7bH2uFrRCU/fXgP4BueUpJ6p7SXc+xGYJmmeDDCpW01/E0j
 kpMBfq/zUEjDES0b5I+YJgoEE5P2KCv2u/IU2H2He71NQVMVy+QQUq9/OtJkgqC10pCx5/Du0FN
 hi0ZXFivrrhS0w+1EwgjScQ4dYnhUhiaw6YP33q08LYJjV9YFIrUuJW42+7j+ktczyaGgiJLcPg
 ZTUVqTT55ynxFl/YJ/GCz6Xb+fPzx3HPgfL2Vr0QEJWIhlNfIf58TXxWuKBA97nXR3YaZzfPOWM
 /s90yl+4YtBYGuqIDzlHfz4NWPbuvYpAvpeAtNnjpK4iuxNBlv0/5BymEeODgcD5ZzcIaUpoWOa
 auWPSojj7eWobWRbXCGBcd1EfDoVROeVrGbn9EbJQkSyuKyvXhMw2D2kMZM/z4LK0kZxjZjIpLg
 fwZKED7R2vrRbk1JZiQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0
 spamscore=0 phishscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010080
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:07:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20511
Content-Type: text/plain; charset="utf-8"

The error handler in better_compile() accessed e.lineno before checking
that the exception has one. compile() normally raises SyntaxError or
IndentationError, which have lineno, but other exceptions such as
ValueError or TypeError do not, causing an AttributeError in the
handler itself. A SyntaxError can also have lineno set to None, which
will cause a TypeError in e.lineno - lineno.

For example, on Python 3.12 or later the following code should show
lineno set to None:

  python3 -c "
  try: compile('x=1\0','f','exec')
  except SyntaxError as e: print(e.lineno)"

Only use e.lineno when it is present and not None, and otherwise report
the error without a line number and print the whole function.

Signed-off-by: Mark Asselstine <mark.asselstine@windriver.com>
---
 lib/bb/utils.py | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/bb/utils.py b/lib/bb/utils.py
index 046bf4b8b..7ee0479aa 100644
--- a/lib/bb/utils.py
+++ b/lib/bb/utils.py
@@ -379,14 +379,15 @@ def better_compile(text, file, realfile, mode = "exec", lineno = 0):
         error = []
         # split the text into lines again
         body = text.split('\n')
-        error.append("Error in compiling python function in %s, line %s:\n" % (realfile, e.lineno))
-        if hasattr(e, "lineno"):
+        if getattr(e, "lineno", None) is not None:
+            error.append("Error in compiling python function in %s, line %s:\n" % (realfile, e.lineno))
             error.append("The code lines resulting in this error were:")
             # e.lineno: line's position in reaflile
             # lineno: function name's "position -1" in realfile
             # e.lineno - lineno: line's relative position in function
             error.extend(_print_trace(body, e.lineno - lineno))
         else:
+            error.append("Error in compiling python function in %s:\n" % realfile)
             error.append("The function causing this error was:")
             for line in body:
                 error.append(line)
-- 
2.43.0

