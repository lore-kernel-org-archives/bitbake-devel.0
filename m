Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9349.1797595625127879267
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:07:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=e4zokRgS;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=ItJHf9MK;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfofu2454362
	for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 12:07:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qZxIG31rlADBnwhb6nfalZZn
	/aV8HcLVmKTiN7WWN7E=; b=e4zokRgSUe36rSpr3lEW7v4SvRsFzce2gf67pudB
	w1JFKs2qGvIsB+uPdE/BcsU5w8EG4XK2NMGVjAuFNiTe4PdsnQS3s17mmIfl790n
	bpuWXHvvGxPHimGg5PQSxoq4lNvJZmV24RWRP4UxeI2NPqIcipcasBu+kfQVjj0h
	7l+hE9ichZ6kNx392CiYOvK58HusBWZuzA90XG8rYFIha9RzBRKPgvBUyVBOEhD8
	l1GSrMHbg3swfdTkFm/zvBx+FJiRXHXRdWfNdZkGYEJuiJL5p/koWhXMqc8QfUr9
	Tb8WgaxND5lZtPbvtpsQ3+UmCqOZr9yioc/7N/c5ZaJLgg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1df4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 12:07:04 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921d9a3a6edso34322746d6.1
        for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 04:07:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797595622; cv=none;
        d=google.com; s=arc-20260327;
        b=Su5SD7PXBneMgjgte3i5HTTpptwrBohXMzMfrN4Z+VViqmHkoKA1u9e5u1kQR0ujQb
         0J8ABE5s4l5ABK0cPeOijotlx5Q2OccZNEl53Pi50v+1rbvkDIXBTd2Zp1PsoYxXEV0F
         aKQrPj8rwpJIxgoUC8EP4KUjgw0VfswJcJrNXXOXUSjv8bDO1xqn+AUw/DDUOOVfu77y
         N+v7qXtgYbhzFCWjBX6JNa83zS5uz37r5T5bnQvkEmzIwV88sEoAlpEMiWWMOshKG5XI
         NJ2Dt1MqM45q1nz0w+Z8tw9s6lVYoNjZsdHiBT4L+9W+jK/ZJD0u3bXLDMPwSCdhQfbN
         Uv0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qZxIG31rlADBnwhb6nfalZZn/aV8HcLVmKTiN7WWN7E=;
        fh=jw3B6Zfez5rJ69VS9w8F6nBAfcYhTPs17yrUadwrKhc=;
        b=evzBhNHrf/x+wVFvrtGe/5jhvMoKg8UkCe3eMJ/s6risjDgjPTQZnpEStVC/zIcGmg
         /LYPrtD/l9MbIvkgcm0vXudz3EaZRMtOQkhurh+l4leSRIuK3jyWCTbYO0AUBvYmn0lT
         l+RRdfY9ofV0356Hw2MSyP3fxSQzU1CLN5liklocfjWO0osmgMg88PLGr8aef7s/jose
         Si13vZ+Vxe9dZeEvEftzyh+5/G+OI/IaiQOVP1lgMSWN2APv+OdkLdknL7pP0eUNSvrF
         NBIH0Q7S4cqk+WnNNfjdYHmfMfnVCPbfnSu5wzYWJoayc56r64QoEB9Oho8MISQYEU00
         SIjQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797595622; x=1798200422; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qZxIG31rlADBnwhb6nfalZZn/aV8HcLVmKTiN7WWN7E=;
        b=ItJHf9MKKI3p/r+Aw90RxuPf8FtGJcAs+X352uvLCjP3e73StxTkOAh0QmM8BCR7jF
         SjkDYPMXVd5H4nBjKlGM1IIZnKcLdFaDavFxKjyOeX1C7fi/1FrXSlvQVdN0HSC75az5
         Kw6KrQMA7xkqlRtiAhrg7QmAnPmBiLtL2ZVtuMFMPnlP8gMLC0YTmXyjtE1tw/R5s4PD
         rofjHnaojV8cVj8qX8fCHg9uY5xZY39nK+0wx+AiRR77iHJ/YwDPObmjV0PS9rPYLvHz
         EV0OSnKQAf3EJPI4zBvIlRwktkSuToBmC09jJNMB52JR1Y8Yd3cJbX5Jk/hRNRHSbyPh
         ZwDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595622; x=1798200422;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qZxIG31rlADBnwhb6nfalZZn/aV8HcLVmKTiN7WWN7E=;
        b=x6rSzt8YZgNk6E0u0FVyujJ1DTWU19K+PTDH1Dd5sqDLrgnYOuGme/vh2gTs1Vf+64
         uG0g39rZ7K3Plzzgm37pHSHn7ScTzcBOZ5I44csRWma1QWTR/oRzZjvVq4V8rg2EGNwJ
         wboRds3wxwgdtGEVaATeI5OsSVaHKM0dL4FaZJiKMRelkiIlDvYmPQWWeypETBhn3NYq
         eyJVTz8m4pmYCQbYuV2Az8AcqV7EkCDI3Ccg33RXIG5XgOI6IsGDH3cnTgVAOjt0Tuuc
         0gaDCwLmO9mh1/BH/9yZDZ35EONninkc54M1DTC8tRdUmFQCINw2TgVsZdCbRwGRFtR9
         fVbw==
X-Gm-Message-State: AB4q+uGApIKUkGU0RTgo5mC/jPlp684zlgkcaeRV41dj0cz88kpgwRZa
	Cpgl87aIc2Bx2rtz/msH+fMJ6BttLAjFJ7gJ1Su3ooxDF3kKOAwjIkO2RsUg831DR+/7TjB+xad
	YJDyKwFEikmXmCYAMAZJsB/qdZPdREK5n0MDHe/bX+9/5bq/6zsHKNuwcONbhj8QTN22Etg+TPw
	VrxjmVFYFk5DptDCuB4SZ7JLgfLrvUrbx4vNzKMNMWMIUaqTQ7hlEO
X-Gm-Gg: AZFdTZdx7FfzzF+uJZw5l5UsrlLaYj4M5NpyZvuz3iBtAs35p5RSePLpwl4xoj0T3Fa
	ebfjs+Cksu68E0u21fuzS0cbi0WnwPV5xlL3XjHk8DzTSwitVC3eNbRcbCG74/OvBK452ER5aml
	PmdVvbZwGuedDtnSEY5GXSWSXJQWn/+xp34KGc+ilGh5WkK6SRYdQ7+aKzgzYvTQ+OvFke
X-Received: by 2002:ad4:5d66:0:b0:923:c2f9:4620 with SMTP id 6a1803df08f44-924531ed9f1mr100154966d6.0.1797595622385;
        Fri, 18 Dec 2026 04:07:02 -0800 (PST)
X-Received: by 2002:ad4:5d66:0:b0:923:c2f9:4620 with SMTP id
 6a1803df08f44-924531ed9f1mr100154256d6.0.1797595621751; Fri, 18 Dec 2026
 04:07:01 -0800 (PST)
MIME-Version: 1.0
References: <20261218120234.115279-1-cristi.dutescu@gmail.com>
In-Reply-To: <20261218120234.115279-1-cristi.dutescu@gmail.com>
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:06:50 +0000
X-Gm-Features: Aa3M54qj_qHjxfKrayjVo1ovho33qr8cPO2WAsikLR88mug9Zts7GiGYVXOb7Go
Message-ID: <CADWMC-acSN=Cw9GcZeqY8yC7F_XLekbeMssdWQRQ2VhHpoh1cg@mail.gmail.com>
Subject: Re: [bitbake-devel] [PATCH 0/1] bitbake-hashserv: import bb.utils
 after setting up sys.path
To: cristi.dutescu@gmail.com
Cc: bitbake-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000007c105f0662e75845"
X-Proofpoint-GUID: 244JylajbwfcJWV9KLpU6wgtf77E5-Ot
X-Proofpoint-ORIG-GUID: 244JylajbwfcJWV9KLpU6wgtf77E5-Ot
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OCBTYWx0ZWRfXyZ9+aZAcdqh+
 uEOIEyZEYjXCgCKrBJ1j6J92gKa5I3LtNCWde9BzL9SGUJ63iKqOpLL9d9UnXQJXu3mvq9CwSfr
 zn8hj1kmouh/w3wim2QL6jklBHdhRFOlRw/Rz21B9bAN4Qn+NUa4CyIfzVYhSAqlbSAjuguuOkU
 zN7nIvTCxGvtu2GygTNBzE8aPy+XIzp8K/Dw6YNjiaKQf52g3S6KA5cZAUzYOpvt+CIgj6WJrIx
 4f2oHb/W0YLw/exI7NNUmGv5Tr8WxLtJVQ5IbeXMYU4YFJn0tiCMe96AuQrNtdw93XRyMg/BNz7
 0kCiwmYZ6vOdoiRxr+tuCLO9/2mWV/RcplYq5pBG3mHx9VpP3vzY3dg8XQw5uWRdqsoU7HQtwuc
 ExuRMddEwDx+IolJWo7qHO8FatqEBfLqO4CjDxtSYboR93c7xinFk/JZATRqIfSCqAuW6wTSX7A
 Lgv/K7nHacwxOAI9k5w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OCBTYWx0ZWRfX4W60LPz5QCTC
 byK9k+WkofJK6+xCuAae3+ObrSmdS3YP/0soj+bw4W5pk12BrmmrPzeXNRaGDcGJuHjPAdMnUeC
 eBIE+g2H9mj6IuBZifsr5AJXTlmOo38=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2521e8 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=Q4-j1AaZAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=w6TBzk2ndRPs3UeEU0MA:9
 a=QEXdDO2ut3YA:10 a=HfewjWKAXyT0Ewshg88A:9 a=dimXz5Dw8NjctN_g:21
 a=lqcHg5cX4UMA:10 a=pJ04lnu7RYOZP9TFuWaZ:22 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1011
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180048
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 12:07:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20615

--0000000000007c105f0662e75845
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cristian,

On Fri, Dec 18, 2026 at 12:02=E2=80=AFPM Cristian Dutescu via bitbake-devel
<cristi.dutescu=3Dgmail.com@lists.openembedded.org> wrote:

> Commit a9571f6fb ("bin: add argcomplete support for most bitbake
> programs") added "import bb.utils" before lib/ is inserted into
> sys.path, so bitbake-hashserv fails with ModuleNotFoundError
> I moved the import below the
> path setup.
>

Better to move the commit message to the patch itself that has nothing.

Jose


>
> Signed-off-by: Cristian Dutescu <cristi.dutescu@gmail.com>
>
> Cristian Dutescu (1):
>   fix/hashserver: Import bb.utils after setting the path variable
>
>  bin/bitbake-hashserv | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> --
> 2.25.1
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#20613):
> https://lists.openembedded.org/g/bitbake-devel/message/20613
> Mute This Topic: https://lists.openembedded.org/mt/122822976/10043485
> Group Owner: bitbake-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/bitbake-devel/unsub [
> jose.quaresma@oss.qualcomm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--0000000000007c105f0662e75845
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi=C2=A0<span style=3D"background-color:transparent">=
Cristian,</span></div><br><div class=3D"gmail_quote gmail_quote_container">=
<div dir=3D"ltr" class=3D"gmail_attr">On Fri, Dec 18, 2026 at 12:02=E2=80=
=AFPM Cristian Dutescu via bitbake-devel &lt;cristi.dutescu=3D<a href=3D"ma=
ilto:gmail.com@lists.openembedded.org">gmail.com@lists.openembedded.org</a>=
&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px =
0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Comm=
it a9571f6fb (&quot;bin: add argcomplete support for most bitbake<br>
programs&quot;) added &quot;import bb.utils&quot; before lib/ is inserted i=
nto<br>
sys.path, so bitbake-hashserv fails with ModuleNotFoundError<br>
I moved the import below the<br>
path setup.<br></blockquote><div><br></div><div>Better to move the commit m=
essage to the patch itself that has nothing.</div><div><br></div><div>Jose<=
/div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px=
 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
<br>
Signed-off-by: Cristian Dutescu &lt;<a href=3D"mailto:cristi.dutescu@gmail.=
com" target=3D"_blank">cristi.dutescu@gmail.com</a>&gt;<br>
<br>
Cristian Dutescu (1):<br>
=C2=A0 fix/hashserver: Import bb.utils after setting the path variable<br>
<br>
=C2=A0bin/bitbake-hashserv | 3 +--<br>
=C2=A01 file changed, 1 insertion(+), 2 deletions(-)<br>
<br>
-- <br>
2.25.1<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#20613): <a href=3D"https://lists.openembedded.org/g/bit=
bake-devel/message/20613" rel=3D"noreferrer" target=3D"_blank">https://list=
s.openembedded.org/g/bitbake-devel/message/20613</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122822976/100=
43485" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/=
mt/122822976/10043485</a><br>
Group Owner: <a href=3D"mailto:bitbake-devel%2Bowner@lists.openembedded.org=
" target=3D"_blank">bitbake-devel+owner@lists.openembedded.org</a><br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/bitbake-devel/unsu=
b" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/g/bi=
tbake-devel/unsub</a> [<a href=3D"mailto:jose.quaresma@oss.qualcomm.com" ta=
rget=3D"_blank">jose.quaresma@oss.qualcomm.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div></div>

--0000000000007c105f0662e75845--
