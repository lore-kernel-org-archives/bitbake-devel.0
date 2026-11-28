Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3517.1795900320995282333
 for <bitbake-devel@lists.openembedded.org>;
 Sat, 28 Nov 2026 13:12:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=S7TciSsJ;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=BeHhxlvE;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: ricardo.salveti@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASJBCC01190388
	for <bitbake-devel@lists.openembedded.org>; Sat, 28 Nov 2026 21:12:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=z172omDC3DV8A5uXHYQHFXtTDqFzEdOZYeN
	IplRdDEY=; b=S7TciSsJMBdD1Qmne0Wz1pqs+ej0KrwA+DYAaKoixxCl+05PRhf
	TzgLL0eDG4c2S9rTnJpo4jdyFc4NhhGzP/MW24XRjMh6i3MPxfnyuL/lTXzIrY0x
	SkYy6/ipYPF7Vk5DPB/AD9/70hZxD5aKHmq7Im5HUdVIUXHb9QP+onS4KRlMletq
	Y+iPzu9TZoO9le3yC/Hc3iranpDaWtN/kRzo/eujinHmK7HPpqToVfljS0HvgBtI
	dOcQfkmU7kAMZHvP30TLtK0SpW6Zb0iApOBTOlNBLy1Sqxl1xLz4E4/JOuLJZvMD
	fnvjMICqe8hFs9L4w9mATnD9RNGkcmmVQNg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qqehmu0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bitbake-devel@lists.openembedded.org>; Sat, 28 Nov 2026 21:12:00 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb96533adfso5435878a12.3
        for <bitbake-devel@lists.openembedded.org>; Sat, 28 Nov 2026 13:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795900319; x=1796505119; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z172omDC3DV8A5uXHYQHFXtTDqFzEdOZYeNIplRdDEY=;
        b=BeHhxlvEy3LXLqMF7yDkRE2qV/TAN7Pajrnc0C8CBaVBeL86G/qPoFiGEMNcqxHS2o
         /lwtyTTS1Ix4x3TdHpMUoPI36F8D5Cfu889EXFbS15ar/oKAeBEqjze3LtHXUxDrpRM8
         8G6q3OmLVpjgU3ejv1IdJIIVDneCI2LLmEGFTewZdgH6DMvkvJyCSpw4nlTgS8wkbR/L
         V4FxW6VUTGxlDJwxI3oxBLmTf1kLD/xg9r5kLEnHlvD8HHIkLnPsEo+BCBzmNaqeSpca
         0gS6BZ8QyzAMYqgrExcJ9JZyDqrlAaEQBYjIaMvS6f/kep42m9FhsWSUkthapP6uG/VV
         aIAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795900319; x=1796505119;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z172omDC3DV8A5uXHYQHFXtTDqFzEdOZYeNIplRdDEY=;
        b=ibcGJmybBpl8+79SSNmy3+7L9pHY5sWBIqgLHB2VBwgXARC8U8Y+RczsITev0Lt5tj
         1zlpLvtzeiejSeRFt2yft61fTwMcniHLd0ot18N0s3SlHjgulRB13AGZSFv+OeYw66He
         6JnWj3WwfILVS+AEe7vX6G0tsrn1+QGVrASOMq81GnP7PNKeBVxoyjL0AaQxUqQspq56
         Cg6xLQ8hs0LzSWY38hrij/p9F7vrL5/3hvRTKQEDEzTImrEHMMVZ5khjeJ9qSI8QSnGv
         h51x01Ee/nY9h7+9hZ3I4JJpPM0OdXkA9X7AMDR6GDKXfY4+HQnM1CCail/BcAZlNh/e
         H6vQ==
X-Gm-Message-State: APuU4Z/d+8RtoRBsCrevixJceVyhJnvfh1ZVareLuIyZBPtlkjxXcvzQ
	ifKfPPlivf8Eum1OTEORv6X+h9Wr7+8aBtvavowMvAqxdQCYNnQvhgqeKTvXuThfiT4K9UP5Mxb
	F1A5bxUHoL8lHHMlZnOWPg4dvbfO7ihAWzHMF1AMsCZOcWUswpC/ibIdeoi0eKkDj/m4Gm6t/GU
	oswTgTx32IuQ==
X-Gm-Gg: AZFdTZdGuoL/cn2DUIcFhKlKI/eXdiEVqonfRmHd/L3SD3Sf9FT/PK2SwMNmWgG2Hut
	F2Nrd/ClDsapqZNfqLtnl7y1xuWWvHHrJ42OYS5I/9ePrakjNE5OgDVMIPJBCql7ob3J301ZWFe
	VhEI22rfglssf9ZC2Wd41tzpCdZkoQBnfjqwfJwDFZtVLN9cR+XQ+Vz0vgv7Vf1Dy1Kc3oGPxim
	Q/X38TCOn5B4U2QXkttUOi2DEe8F8mNJtIKfek2Gt5whC7uoTH+n5fLp5doAQJlN0LPpUObh1ZB
	3Bok2KDbcQ8mZhmsHxfn5k+MgCaKiriYRG5YeX7J6/5hwENKam5UVZmTE+wEyCbE1kVvtldIcCb
	iak6u0Hz7BJ8EWn62DxA2YkINs6+aqM06LwT5gpGxEXm2DFs4FQd5FV6vOgITcDwf3TLJfLksdc
	uXsd+CDxZGhk5O0Zkp0JBaQLsGHhRpwW8U0JKkIorZOXoZXQzBAufUA5zO/sfIwTaKEUUTnR9FX
	QvTJSKoDjp3xJA=
X-Received: by 2002:a05:6a21:7484:b0:3fa:a265:c974 with SMTP id adf61e73a8af0-4014d1593c7mr29329553637.35.1795900319327;
        Sat, 28 Nov 2026 13:11:59 -0800 (PST)
X-Received: by 2002:a05:6a21:7484:b0:3fa:a265:c974 with SMTP id adf61e73a8af0-4014d1593c7mr29329532637.35.1795900318647;
        Sat, 28 Nov 2026 13:11:58 -0800 (PST)
Received: from ip-172-31-25-255.us-west-2.compute.internal (ec2-35-83-207-173.us-west-2.compute.amazonaws.com. [35.83.207.173])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d0332bfsm15210323a12.22.2026.11.28.13.11.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 13:11:58 -0800 (PST)
From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
To: bitbake-devel@lists.openembedded.org
Cc: richard.purdie@linuxfoundation.org
Subject: [PATCH][master-next] cookerdata: merge pass-through variables set by several layers
Date: Sat, 28 Nov 2026 21:11:43 +0000
Message-ID: <20261128211143.3894451-1-ricardo.salveti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: VLDZXvkJjcyum6eHCbyXybXeqh5uwrtt
X-Authority-Analysis: v=2.4 cv=Uv/2pOwB c=1 sm=1 tr=0 ts=6b0b43a0 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=P2/bgbqRawb6I1+7fxbs5g==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=_mAoJpFPrRRxdcICaKUA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: VLDZXvkJjcyum6eHCbyXybXeqh5uwrtt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NCBTYWx0ZWRfX9txXyqvVLqqd
 GKsrU94E3KldCiFAIYtkheV5Vc9Vm1hUAwCWOTxiPKxsdGuDy9EShacEtmuQGo2ALaz4bZ3JOWi
 9x6OkWBA5oWraktuji4RYgCmZts4fJ57TH9ja/XWqV+GPRIv7P5LaRtSw4//HuaFE5wT4eYgZG5
 fpu9Ny/LiYKSk1pEWEdTRsVHDnI0VqPLvHm8uAnLuVMrBWjyKTCNG7Zocsiv/E40+98Zw8EnIq6
 +PCS7t0wJWgkU54ODSw+OwDBaKfOHZbfFxGxV/R5FNACdv6Khb9LtnmtCbjEDPgTmbH5Nl/vUnt
 CNQ5qxV0VTYXCmLnQF+HOs20Ys1IBB54n0Opy3/Ucot3ePry8L+5T0RZk5trqcEC4pGQnu8cuH6
 4R/Z4nR5WTe5rJK//l9Mr6OGHwVC6PTxlxHRlGpDswWqTY8GYJQyPPli9HBmPHbJmKaBRQjShDo
 4hLyS1n+BWb1F1cP6wg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NCBTYWx0ZWRfX1dqlANqiEjKk
 joSVbIN/wohM5Fso8RUTid9o8D2Td+QtgsyYhHxynnhTBeQCAzDa5DDFjsBh2FrLP/sMF3GhWAt
 LQXtphk4eXwv5qTJ28ZqPWf/U5s3Xqg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-28_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1011 malwarescore=0 bulkscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611280084
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sat, 28 Nov 2026 21:12:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20483
Content-Type: text/plain; charset="utf-8"

Each layer.conf is parsed into its own copy of the pre-layer datastore
and its pass-through variables are then copied with setVar(), so when
several layers add to the same variable only the last layer in BBLAYERS
keeps its entries. __depends is copied the same way, so BBINCLUDED
lists only the last layer.conf and a memory resident bitbake misses
changes to the others.

Keep the pre-layer datastore unchanged, merge into a copy of it and
add the words each later layer adds; PREFERRED_PROVIDER_*,
PREFERRED_RPROVIDER_* and BBLAYERS_LAYERINDEX_NAME_* hold single
values, so the last layer still wins for those. Expand a variable only
once it is known to pass through, and skip layers that only set one of
its flags. Tested with +=, =+, :append, :remove and plain assignments
across two to four layers.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
---
 lib/bb/cookerdata.py | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/lib/bb/cookerdata.py b/lib/bb/cookerdata.py
index f947040c6..d82702453 100644
--- a/lib/bb/cookerdata.py
+++ b/lib/bb/cookerdata.py
@@ -486,6 +486,10 @@ class CookerDataBuilder(object):
                     layer_filterfunc = ld.getVar("BB_LAYER_FILTER_FUNC")
                 datastores[layer] = ld
 
+            # Compare each layer against the untouched pre-layer data, merge into a copy
+            prelayer = data
+            data = data.createCopy()
+            passed = set()
             for layer in datastores:
                 ld = datastores[layer]
                 for var in ld:
@@ -499,7 +503,7 @@ class CookerDataBuilder(object):
                             bb.warn("%s now set automatically, the variable is being ignored but is set by layer %s" % (var, layer))
                             bb.warn(str(ld.getVar(var, expand=False)))
                         continue
-                    if var in data and (ld.getVar(var) == data.getVar(var)):
+                    if var in prelayer and ld.getVar(var) == prelayer.getVar(var):
                         continue
                     if var.startswith(layer_safevars):
                         pass
@@ -510,7 +514,22 @@ class CookerDataBuilder(object):
                     else:
                         bb.warn("Variable %s is set by %s and will be ignored" % (var, layer))
                         continue
-                    data.setVar(var, ld.getVar(var))
+                    value = ld.getVar(var)
+                    if value is None:
+                        continue
+                    if var == "__depends":
+                        deps = data.getVar(var, False) or []
+                        data.setVar(var, deps + [dep for dep in value if dep not in deps])
+                        continue
+                    if var in passed and isinstance(value, str) and not var.startswith(("PREFERRED_PROVIDER_", "PREFERRED_RPROVIDER_", "BBLAYERS_LAYERINDEX_NAME")):
+                        current = data.getVar(var, False) or ""
+                        known = (prelayer.getVar(var) or "").split() + current.split()
+                        added = [item for item in value.split() if item not in known]
+                        if added:
+                            data.setVar(var, current + " " + " ".join(added))
+                        continue
+                    passed.add(var)
+                    data.setVar(var, value)
 
             if not layerseries:
                 errors.append("No layer sets LAYERSERIES_CORENAMES")
