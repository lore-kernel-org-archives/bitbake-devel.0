Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18926.1796902555679396363
 for <bitbake-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 03:35:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=HMiK2iG5;
 spf=pass (domain: gmail.com, ip: 209.85.160.173, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55b8cd4e2abso20836741cf.1
        for <bitbake-devel@lists.openembedded.org>; Thu, 10 Dec 2026 03:35:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796902555; cv=none;
        d=google.com; s=arc-20260327;
        b=HwF0X9jf+SCtbjTlNU8ajiuyK2C2lqQTRRUBkLggTNnx0+buEGAK0g5NXZUkj3QAR8
         fN/cNzPF9dZ2bJ0oDh2rEKFK29LmAajFEaoakKyWahgtftB/7d2IePFyTGlzxUUZBgR4
         zX6qAiI3zyHECrJeD3hg+MUnl2ITNLc1EacefRl2LPKELE6NsbEVYCyhhxNqumPk9RXx
         hb1rel9vdE7TKQdD1pRBhWAI2XUoG/ERUEGkm+RJjpVOG+y4fo5aDshDLV9p0boWvHes
         gl0mZO/ccZYwi3Xv0oxFkAAfXdudnuUKjmNmV3MysQt/DJvFiczZipGtYZJZI5tRj9Th
         dIYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DIypurwEo6oyRdLUXi33PSdQeHZXJlN4Eeu2U8jC2w0=;
        fh=1sPeGJstHoXKVbb5/jKcge0GMtYJBQA5lpzd8iKNszQ=;
        b=Qom00K24cF6My1Ft2Jw+gkPlN6pSzXJh+klPv5KJaW08HuB6ZR7HhXl1s6yL1R5Opj
         +STkRJQ1wWecZU/JA0fp5cX+RRU6Km1uX8n0cpdEa98egJX27FSSI8chMe4FF16VNqoS
         xBEQMOir4UfXX8mNFi1FNR45ginKqlL8gceyACQEbpeD8a+Qb00/+BOxpAlJIS4hc+sh
         7DDVuoHbZS9URUxbWB7EkBCn1lZZv4+0OkmQT2ZCBnNCgioSfM4AFPtDFIPnHHslDeqz
         9twd1AYx4fPsVrySXcnZRd802Vt9ZSzt+X7/fRJQ9YdxME8OmC9635u3SbW3dzLkihpj
         ICHQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796902555; x=1797507355; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DIypurwEo6oyRdLUXi33PSdQeHZXJlN4Eeu2U8jC2w0=;
        b=HMiK2iG5N1llKgXQwj3ZQNgDFKkltD9hUM81aQzPhccKth/kYr7K+NaxcjXQAgjvAO
         i727v/A6wHZpLwzRDD89brDNWsnjZbMbCVMjwGcgDubv8QHqTbNJ9Yli8VE7N+Noq4Xx
         hlhZ210ZM5+jWs2y9Gw7vsdmVBAx6IKJKENGf2OKVfboU9oDiCbA357DC1tPtEzgeiw4
         4ssGT3DP1ioBl/3260LSiManUzbbe3B9cHtjP2CokGWL4snrDLLIgKwe8uuvsKY1rZrk
         /foflX+hdEyJWWN7dSxTKUlR3CXvjwNscGldcqpYwIZypA/eRbvwQjmBrtTlpqFX9wvf
         BQ3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902555; x=1797507355;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DIypurwEo6oyRdLUXi33PSdQeHZXJlN4Eeu2U8jC2w0=;
        b=gM618f0WIJc37DdhF57GrGs2/3LMIKhjsNPqltdSxdDCdqu8brmMFJbv9YK2jPr57p
         kF+L0FVGXF5wj97Y4FuXitXaCBeDt53cCjVcLzU95+5iArYA0a5s94xufmJIHJ6dWmts
         eyxBdiJ5eho2CQCwg4bNqk4VR8uAWHucy86hpIcg5mBzLSNziwH962uQIhpQQv9Tw0+I
         QrgA0cftRL6XBwCUEH07Th7MCa8Ty0F0iG93RfjKkU8TOxOFOfsYD5kZ/2PwwvIfZ1Oo
         vIdx7X8D0LQFVPYLuu+xybIbSLCQnmaNNfLMsF1vDm+MZZdr0PBvCVtKv0YZYpldKEb6
         mlbg==
X-Gm-Message-State: APuU4Z/NDOKzcE0dxCkYfuB6oCVvDFq6lxJev3IE/P/KpmdD8YnhW9En
	QXvvoqfDJ7gJMaSE9hjHKnR0QX1ICPKS1XwzrZ+x7ejOCVBT+HaEoY2rCMKvvZZ5QVUwx4xQy+6
	csmTdVmQR4y0YuBgiE0H8ywhLFt2WZXY=
X-Gm-Gg: AZFdTZeume4TdrE5dtyLQr7Iap0GDP/yJXiMor3hWzQAxbjOKAt5LEoDbHMO285bcUc
	z2TRGBB9Z4WvO1yVll/FbISQjl/os/blNVTA5q7HEgyL7OVyCTQBu6gnZ/XQ4tkRwmZf6NXMqvY
	ndQa8POrGoqsuOtN/+TUveA5PnlqUREXGtEMqaNE2NdLd90M1w4GDtfB5OXzfnS5UDYZj68LShZ
	NLjHVlNHsuv6B7KTblcvSl+EQ8AQuu6cJhb3+uQupxiZ/HIZ5AT3mXqecBeK5wsBX/6Eyb48RhH
	3VCmpUZ4YhfnlOyCRCOl6/veen21QJ98X9eOfaSw71u4XvB+5pp64iCRb5Ky7CEMZbVsLbHH/Yr
	EIkb030Yw4AmqBFP4AYkMJj+K9bSc/mFFsLLrD7/t/12vCcc1JTsf9vgwCj6pcbfHoruAJP0=
X-Received: by 2002:a05:622a:613:b0:55c:7541:8db1 with SMTP id
 d75a77b69052e-55e7da31397mr81315991cf.32.1796902554648; Thu, 10 Dec 2026
 03:35:54 -0800 (PST)
MIME-Version: 1.0
References: <20261209211237.46296-1-jaipaul.cheernam@est.tech> <20261209211237.46296-3-jaipaul.cheernam@est.tech>
In-Reply-To: <20261209211237.46296-3-jaipaul.cheernam@est.tech>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Thu, 10 Dec 2026 12:35:43 +0100
X-Gm-Features: Aa3M54rhOqnpoSO9OqY-aXEEos3GJVI3PYwyRUNEzqMkECsXkRoUp8xozHEgmQw
Message-ID: <CANNYZj-AGmPCcgn+ijU+y7qQNw8PySdpVE08C+B=rrSLLgRDzQ@mail.gmail.com>
Subject: Re: [bitbake-devel] [PATCH 2/2] fetch/git: use the same pre-release
 markers as wget
To: jaipaul.cheernam@est.tech
Cc: bitbake-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000774715066245faad"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Thu, 10 Dec 2026 11:36:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20556

--000000000000774715066245faad
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 22:12, Jaipaul Cheernam via bitbake-devel
<jaipaul.cheernam=est.tech@lists.openembedded.org> wrote:

>          rev_tag_re = re.compile(r"([0-9a-f]{40,64})\s+refs/tags/(.*)")
>          pver_re = re.compile(d.getVar('UPSTREAM_CHECK_GITTAGREGEX') or
> r"(?P<pver>([0-9][\.|_]?)+)")
> -        nonrel_re = re.compile(r"(alpha|beta|rc|final)+")
>

This (or commonly defined prerelease_re) should be similarly folded into
pver_re (the default after the 'or').


> -            # Ignore non-released branches
> -            if nonrel_re.search(tag):
> +            # Ignore non-released branches (shared with the wget fetcher)
> +            if prerelease_re.search(tag):
>                  continue


I was going to fix this code. The problem with it is that it completely
excludes everything that happens to have alpha/beta/rc/final in the
version, which may or may not be correct thing to do, and it can't be
overriden via UPSTREAM_CHECK_GITTAGREGEX. Sometimes we actually do want to
track betas or release candidates. The above suggested tweak addresses that.

Alex

--000000000000774715066245faad
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">On Wed, 9 Dec 2026 at 22:12, Jaipaul Cheernam=
 via bitbake-devel &lt;jaipaul.cheernam=3D<a href=3D"mailto:est.tech@lists.=
openembedded.org">est.tech@lists.openembedded.org</a>&gt; wrote:<br></div><=
blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-l=
eft:1px solid rgb(204,204,204);padding-left:1ex">=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0rev_tag_re =3D re.compile(r&quot;([0-9a-f]{40,64})\s+refs/tags/(.=
*)&quot;)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pver_re =3D re.compile(d.getVar(&#39;UPST=
REAM_CHECK_GITTAGREGEX&#39;) or r&quot;(?P&lt;pver&gt;([0-9][\.|_]?)+)&quot=
;)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 nonrel_re =3D re.compile(r&quot;(alpha|beta|rc=
|final)+&quot;)<br></blockquote><div><br></div><div>This (or commonly defin=
ed prerelease_re) should be similarly folded into pver_re (the default afte=
r the &#39;or&#39;).</div><div>=C2=A0</div><blockquote class=3D"gmail_quote=
" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);=
padding-left:1ex">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # Ignore non-released branches<b=
r>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if nonrel_re.search(tag):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # Ignore non-released branches (=
shared with the wget fetcher)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if prerelease_re.search(tag):<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue</blo=
ckquote><div><br></div><div>I was going to fix this code. The problem with =
it is that it completely excludes everything that happens to have alpha/bet=
a/rc/final in the version, which may or may not be correct thing to do, and=
 it can&#39;t be overriden via=C2=A0UPSTREAM_CHECK_GITTAGREGEX. Sometimes w=
e actually do want to track betas or release candidates. The above suggeste=
d tweak addresses that.</div><div><br></div><div>Alex</div></div></div>

--000000000000774715066245faad--
