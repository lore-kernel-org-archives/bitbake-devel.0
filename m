Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9584.1797597634797802951
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:40:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=i8OBhFNV;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=fLxq4uHS;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfmaS3460788
	for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 12:40:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=3ErD1tV65HbN71sbTeEJnJFh
	7kGd9sVFV/F3n75tmzE=; b=i8OBhFNVq9LIjFEUL67R0MvO4xAuAR8BCe2vuvuL
	ZHAmnZHia7Q7mkJ9IkU2EGV2JH/l0dGAMK6UWGVoRpjam0kbVcFDblHbOGVS5R/R
	c3GFlulXvCUbvG8F/Y5act1OoESWxNY0DB1mFghG1xtakEjNs0QP29sdDsjJXnm5
	S3FQJPZw3Epg+4H/qafCmduj+nmOjuZe8qVlp/Lk55X7yrEqPaF0/sOhlTpq/DiK
	UIRm7kVzQo72ieRqP/N0xVD9COSbdweLPuJjsMwiqvdaTbvClBGyffYuK8okf9Ax
	bdTq3sN57omjOyYvN8N9SwumDoIyzQTp6oOFavqIavArow==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9ggt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 12:40:33 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9212d968d19so34661546d6.3
        for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 04:40:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797597633; cv=none;
        d=google.com; s=arc-20260327;
        b=lV/wu1csBqKNbcxdAXGC6xJYxrEMR+us18xCMnoBIWCrJtGh1kCwJIDEpw6hjBX5KM
         vHZA01NW9mJR6Hmb50L6HQjo/PPfvKnhVc/F4I20D+ia3LqotvRlUrdweoW/5/EO5Stz
         KnCQHlOyAo865Meoafm3zWk2KQ1tIRBdS9OBIv+nyEcspAcUwCUV5VWvt5yDuLc8pZzr
         yz3P1MyCKFEiJpW4i9fp0OPwyvY0J9uxCs8O+pN+R4Mlj/Wwa3jiqA1sp2AvkOS2hFxg
         IwpmbHKdlG2+UH/Q6NesSs2W3e3u9hQt49vMGs4xwr880ucHl1F9/JjDNFML1un77BuD
         /CIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3ErD1tV65HbN71sbTeEJnJFh7kGd9sVFV/F3n75tmzE=;
        fh=ZIkRVGGhlE/TqhSp3K7zdEE5ORtDecgAx26h1CO1qrs=;
        b=lREcKQpR+JF+E6BmbKVqVuKX/RYfxOgt+24DxSbxr1yF7VsmK5dg67d5lQDcbgTaZp
         p5N/kAzX6LcS2/Jk8cSYcp5uKjtr7+0LpRvOmVJvNJUdPuaF0iBL0xtWAqbvG3c05Khq
         jCyAeMMoNQkm7+VJauNS7xfHAzODNUxUwMISou4+mUnyYiB3hVhbPiYmGTjGBDj1ZX9A
         lwoOUyIjE6rQStwwoA57o3kZILGeQQdzsiYTsDz1VxvZkIihPH+/6XLCQUpyQ+MXk8jP
         NSo4gjhWJDqX+3l54GN4qhp7gZTGSFzNbHAHq/mmKssIbZuWLQQ8DFaz1VSZBEs3xY8J
         Y/vQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597633; x=1798202433; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ErD1tV65HbN71sbTeEJnJFh7kGd9sVFV/F3n75tmzE=;
        b=fLxq4uHSeA+WNEMA38EVYurPLq9aNTUM1HH79LBv9/q3cCMclGgpxgbUY0RCZDCBWy
         wco24X5Oba1ULJwUEeOeD5m6V7VD5+iZxXP9LQEvzAtJ0HBm0Cdx7Key46Nu5YQgD9O+
         tVETb/wS0BeMeaUUQEfDsX4k69KIX0qo7fk2nljBUEx4QejGqPTvknr5es8bKE1OKB4y
         UxCyfBpTiKimBF35zWHstdDnXXaTkZJZJMwUsSWqF4eb+9N8xqUNHfszLsJ4c5/GKpzJ
         2fuP5pQHfVM84+QgGX0Nd9g7Pxrk0gekewtjeMAz/1ll3KP8ake48+dVNwX+Zebt/0ye
         r+LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597633; x=1798202433;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3ErD1tV65HbN71sbTeEJnJFh7kGd9sVFV/F3n75tmzE=;
        b=AQjOPR4bpV6i1rjDyo/JppBtoocFVjoJcQP6G8DTDmPaXsAkrqlDfqORYDuAa+IGWk
         CW1xn8V1Q1ghNDDVMeecSGNoNmrEZKtmkUiYMNZfi5saxr6Rpj0OVAhg+CLrmenPUv5a
         3x6HNb2oZ+R1ImwPDoBl+kgzrD8x/jQY8WVbmHEVsIL49XP6Ym3WeSsxUa7NhJGpCblW
         a5rWeBcDselObBFyZWpux+yuCcJe8gJuT3CZ8kq7STI2GkVSJ+eA9AhvlvEnUdhQTHXO
         VmEnhs0wpKipBKJaH261eFsaswsfekM/om1XIFgLAN/+oxVqety9eU11DEoubwi74n/i
         kvNA==
X-Gm-Message-State: AB4q+uH2NWBNc310KQGQ/bhq0FP0apKAXqjZOgXaEpEyCYfDLHCSJJfg
	tpKDj93I7ifj5oGiO5EfgYGCv9oyCW3YKVrXNk9HcnxScTorgHQKjSGtNColhO0IHqo+fXQX+hX
	be+3BwFWXk8l8KHyGbWXmdGmplh1vPBBPn/FCu0aXrLJTIrj/Q9f/m9T7dUNnqqxxVa7gL9h/9i
	+DAwTw4SrgbDWIiSrJ0JgT5EL3bi0oDRkuZsbhjxVYCkZzfMcqcqFv
X-Gm-Gg: AZFdTZcbwU4cBbvs+suE10rPrj1ViQT6Gp/kev1DlfFWD4L1zp2D2V0tyhColys1hHS
	xzfetbmFOPMebq6sRxVX0ZNK42jF6NQtaY+Tq6HpMVkDy2ZI/LOlu8kk0PGKKknlkPfplj3ms+Q
	F7sCyFNZfh2lmbHAQCNagtxN/D0FhmhuG2Y6YhxAKCsXUrOTP2nV1IMF8KNEnY5lW+iSA+
X-Received: by 2002:a05:6214:4612:b0:924:1330:c350 with SMTP id 6a1803df08f44-92453366fabmr100478686d6.31.1797597633011;
        Fri, 18 Dec 2026 04:40:33 -0800 (PST)
X-Received: by 2002:a05:6214:4612:b0:924:1330:c350 with SMTP id
 6a1803df08f44-92453366fabmr100478316d6.31.1797597632599; Fri, 18 Dec 2026
 04:40:32 -0800 (PST)
MIME-Version: 1.0
References: <20261218120234.115279-1-cristi.dutescu@gmail.com>
 <CADWMC-acSN=Cw9GcZeqY8yC7F_XLekbeMssdWQRQ2VhHpoh1cg@mail.gmail.com> <CAAQvVqKY1nffmbox73Vzpzb6d5W0raOUkTUp4io=Hqz2vaMLGw@mail.gmail.com>
In-Reply-To: <CAAQvVqKY1nffmbox73Vzpzb6d5W0raOUkTUp4io=Hqz2vaMLGw@mail.gmail.com>
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:40:21 +0000
X-Gm-Features: Aa3M54qXZsOT7GQhWeZapT6fbbrTJrRXxwpobLOGgOJNpm6vOEFO5fPOURjuj7g
Message-ID: <CADWMC-Y-zyQg1hNo7KUMDjS2p4AGk+CWTsPhFgZKDMjas9SYhA@mail.gmail.com>
Subject: Re: [bitbake-devel] [PATCH 0/1] bitbake-hashserv: import bb.utils
 after setting up sys.path
To: Cristi Dutescu <cristi.dutescu@gmail.com>
Cc: bitbake-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000572aa80662e7d0be"
X-Proofpoint-GUID: fBXDv8pWMf3rARckmBsnVRJLqgkApfsf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX11/T6h3dCTCN
 Exot4lLask7mtwl0k8lHL9p5e32xd9onHh5DfFncujOUv8j4eFJaZUeZYBEM6u36KghVAF9iWKz
 QZ8Cl1ZpeZKchoWabmbWpWVwQTLY1h8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX7BZ3qhxQv1CN
 b8M1gMwagO/uZ/Oq8OsMhdN0Q1sxBvLW4/KU3TapF+PDWlYlUWw/veXeNo2OC9fKZzuvlYOMC6a
 3IHeTT+pTE8VAjcOb3YrYTcDLejD9gi/gUElwK3uN1bY4tf5OyW2RDxr8MqKFXfECFewuU3+YAG
 JG9zMEnFbH2FN0iGWalvratFlaXgBvFNrmkvmkepWNOmmCOPn6L21xo+5AqB9ICmLmc+e9HIlx6
 1xJNLoK5dhZ1hog2LVX+swqXfV5yymphW2LwPb2H7ZcYyIg4sfX892MdeT21u8ZSd3RKUyrXEkM
 rFTNOB8+rSdQgkaw2P81bbrp2PTw8ZpjmgJYWW9jgvQTeEiEHttNOE8uENPSM4b+6PKXiCcbG41
 nvXHnQJszmklqL7XAJNtPHcLKuCuWbg+tCuHTKhyQo89aaZgtmDNHp6JssCdMl0IijAzch4X3Sf
 yAIK54LZkxS59kQ9vGg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2529c1 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=Q4-j1AaZAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=_idLX6qoAqycLJ-CI2sA:9
 a=QEXdDO2ut3YA:10 a=qJRCSNdo7GEve2fEFAcA:9 a=ipuIFrcqQkbuhctW:21
 a=lqcHg5cX4UMA:10 a=iYH6xdkBrDN1Jqds4HTS:22 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-ORIG-GUID: fBXDv8pWMf3rARckmBsnVRJLqgkApfsf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180050
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 12:40:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20618

--000000000000572aa80662e7d0be
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cristi,

On Fri, Dec 18, 2026 at 12:27=E2=80=AFPM Cristi Dutescu <cristi.dutescu@gma=
il.com>
wrote:

> Hi!
>
> Sorry, this is my first time sending a patch on a mailing list.
>

Hello, and a very warm welcome to this community.
Everything is fine with what you sent.


> Do you mean I should move the cover letter text in the commit body,
> and send only 1 patch mail?
>

Yes, that=E2=80=99s exactly right.
We typically use a cover letter to describe a series of more complex patche=
s
when it is not possible to grasp the full context behind the individual
commit messages.

The cover letter is only recorded in the mailing list, so it will be lost
when your patch is applied.
Since you don=E2=80=99t have a commit message, there won=E2=80=99t be any r=
ecord of it once
it=E2=80=99s merged into Git.

Cheers,

Jose


> Cristian
>
>
> On Fri, 18 Dec 2026 at 13:07, Jose Quaresma
> <jose.quaresma@oss.qualcomm.com> wrote:
> >
> > Hi Cristian,
> >
> > On Fri, Dec 18, 2026 at 12:02=E2=80=AFPM Cristian Dutescu via bitbake-d=
evel
> <cristi.dutescu=3Dgmail.com@lists.openembedded.org> wrote:
> >>
> >> Commit a9571f6fb ("bin: add argcomplete support for most bitbake
> >> programs") added "import bb.utils" before lib/ is inserted into
> >> sys.path, so bitbake-hashserv fails with ModuleNotFoundError
> >> I moved the import below the
> >> path setup.
> >
> >
> > Better to move the commit message to the patch itself that has nothing.
> >
> > Jose
> >
> >>
> >>
> >> Signed-off-by: Cristian Dutescu <cristi.dutescu@gmail.com>
> >>
> >> Cristian Dutescu (1):
> >>   fix/hashserver: Import bb.utils after setting the path variable
> >>
> >>  bin/bitbake-hashserv | 3 +--
> >>  1 file changed, 1 insertion(+), 2 deletions(-)
> >>
> >> --
> >> 2.25.1
> >>
> >>
> >> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> >> Links: You receive all messages sent to this group.
> >> View/Reply Online (#20613):
> https://lists.openembedded.org/g/bitbake-devel/message/20613
> >> Mute This Topic: https://lists.openembedded.org/mt/122822976/10043485
> >> Group Owner: bitbake-devel+owner@lists.openembedded.org
> >> Unsubscribe: https://lists.openembedded.org/g/bitbake-devel/unsub [
> jose.quaresma@oss.qualcomm.com]
> >> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> >>
>

--000000000000572aa80662e7d0be
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi=C2=A0Cristi,</div><br><div class=3D"gmail_quote gm=
ail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Dec 18, =
2026 at 12:27=E2=80=AFPM Cristi Dutescu &lt;<a href=3D"mailto:cristi.dutesc=
u@gmail.com">cristi.dutescu@gmail.com</a>&gt; wrote:<br></div><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px soli=
d rgb(204,204,204);padding-left:1ex">Hi!<br>
<br>
Sorry, this is my first time sending a patch on a mailing list.<br></blockq=
uote><div><br></div><div>Hello, and a very warm welcome to this community.<=
/div><div>Everything is fine with what you sent.</div><div>=C2=A0</div><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left=
:1px solid rgb(204,204,204);padding-left:1ex">
Do you mean I should move the cover letter text in the commit body,<br>
and send only 1 patch mail?<br></blockquote><div><br></div><div>Yes, that=
=E2=80=99s exactly right.</div><div>We typically use a cover letter to desc=
ribe a series of more complex patches</div><div>when it is not possible to =
grasp the full context behind the individual commit messages.</div><div><br=
></div><div>The cover letter is only recorded in the mailing list, so it wi=
ll be lost when your patch is applied.</div><div><span style=3D"background-=
color:transparent">Since you don=E2=80=99t have a commit message, there won=
=E2=80=99t be any record of it once it=E2=80=99s merged into Git.</span></d=
iv><div><br>Cheers,</div><div><br></div><div>Jose</div><div><br></div><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:=
1px solid rgb(204,204,204);padding-left:1ex">
<br>
Cristian<br>
<br>
<br>
On Fri, 18 Dec 2026 at 13:07, Jose Quaresma<br>
&lt;<a href=3D"mailto:jose.quaresma@oss.qualcomm.com" target=3D"_blank">jos=
e.quaresma@oss.qualcomm.com</a>&gt; wrote:<br>
&gt;<br>
&gt; Hi Cristian,<br>
&gt;<br>
&gt; On Fri, Dec 18, 2026 at 12:02=E2=80=AFPM Cristian Dutescu via bitbake-=
devel &lt;cristi.dutescu=3D<a href=3D"mailto:gmail.com@lists.openembedded.o=
rg" target=3D"_blank">gmail.com@lists.openembedded.org</a>&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt; Commit a9571f6fb (&quot;bin: add argcomplete support for most bitb=
ake<br>
&gt;&gt; programs&quot;) added &quot;import bb.utils&quot; before lib/ is i=
nserted into<br>
&gt;&gt; sys.path, so bitbake-hashserv fails with ModuleNotFoundError<br>
&gt;&gt; I moved the import below the<br>
&gt;&gt; path setup.<br>
&gt;<br>
&gt;<br>
&gt; Better to move the commit message to the patch itself that has nothing=
.<br>
&gt;<br>
&gt; Jose<br>
&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; Signed-off-by: Cristian Dutescu &lt;<a href=3D"mailto:cristi.dutes=
cu@gmail.com" target=3D"_blank">cristi.dutescu@gmail.com</a>&gt;<br>
&gt;&gt;<br>
&gt;&gt; Cristian Dutescu (1):<br>
&gt;&gt;=C2=A0 =C2=A0fix/hashserver: Import bb.utils after setting the path=
 variable<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 bin/bitbake-hashserv | 3 +--<br>
&gt;&gt;=C2=A0 1 file changed, 1 insertion(+), 2 deletions(-)<br>
&gt;&gt;<br>
&gt;&gt; --<br>
&gt;&gt; 2.25.1<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
&gt;&gt; Links: You receive all messages sent to this group.<br>
&gt;&gt; View/Reply Online (#20613): <a href=3D"https://lists.openembedded.=
org/g/bitbake-devel/message/20613" rel=3D"noreferrer" target=3D"_blank">htt=
ps://lists.openembedded.org/g/bitbake-devel/message/20613</a><br>
&gt;&gt; Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/1228=
22976/10043485" rel=3D"noreferrer" target=3D"_blank">https://lists.openembe=
dded.org/mt/122822976/10043485</a><br>
&gt;&gt; Group Owner: <a href=3D"mailto:bitbake-devel%2Bowner@lists.openemb=
edded.org" target=3D"_blank">bitbake-devel+owner@lists.openembedded.org</a>=
<br>
&gt;&gt; Unsubscribe: <a href=3D"https://lists.openembedded.org/g/bitbake-d=
evel/unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded=
.org/g/bitbake-devel/unsub</a> [<a href=3D"mailto:jose.quaresma@oss.qualcom=
m.com" target=3D"_blank">jose.quaresma@oss.qualcomm.com</a>]<br>
&gt;&gt; -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
&gt;&gt;<br>
</blockquote></div></div>

--000000000000572aa80662e7d0be--
