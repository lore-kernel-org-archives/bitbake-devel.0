Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18816.1796902726175128645
 for <bitbake-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 03:38:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=C9ob6pff;
 spf=pass (domain: gmail.com, ip: 209.85.219.44, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921e1922e92so16766706d6.3
        for <bitbake-devel@lists.openembedded.org>; Thu, 10 Dec 2026 03:38:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796902725; cv=none;
        d=google.com; s=arc-20260327;
        b=kvkPHGak6QmBsjqYEFUSWfCtP3sm8/dWE2PtU4y74qJ9Mh6bbu90mFTOp6fzqT96k/
         LiLLMpnx8oWcFiSxvVJ3A0TfgdXc+4C/qauiEc+CuJQoH8uh9MpS+2Fk5W6jsQBFpwfT
         FUCm/I8wzecR0qTp9spV1BXqpeloRSg9RicL8AT4hBC+50tqhcbIcv19jqNu8RGYKeYW
         LgK32W2Gn+jZLOkkpAxdxqkbCcRY2kRTFDnqe4sLBmjJPRLlvqoSIruz/D+7N66AmDqR
         A7HL7gCQ1ystrBSgCT9GiuE/84mTorAzK5qdWo62X0vLzud+3YLvI8TAVBZUtlqK9HNm
         Dfmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SFXQuvuIpTdaEz7AZfS8n5SVUIS0tAWVF72C1Vt1mDQ=;
        fh=2AtZdEs16Ib15K5VTxtN+EYDKolvYfeKKb19t9yJUGg=;
        b=sqS4UPXCjL1Wvhgm4NHwdcOaOKevuGACwuLuPHTexIld0qa1XqSoDnfyk7s64CPF6K
         isENBVo9yxo67EgrcJT+tWkBkKZDCqnxLsrFvL4Av94eZdJU31dwpWIumX6Jq8jBAsyr
         MGa+ocnJ+jFeoOaqLLdszZWCaad+tB12JJ4kxyfBM7lbrDQzF2y/1lbjxJzuCK8BZuXY
         5D+DpvtjLuZlTP6XN1flMUcLIc24+UTZz6iZRTmwtxNfZEZuTtG5Q/LOT5c2kJh4uKV3
         dxNMZJs2fu38ySTqLDkqjdRK9RaY94TuHJe5+SRHhBLyJdl7tsvmIZY/Sls/twDW7pVH
         LEnQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796902725; x=1797507525; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SFXQuvuIpTdaEz7AZfS8n5SVUIS0tAWVF72C1Vt1mDQ=;
        b=C9ob6pff3WGF/qweLfJEyUJeJS426l086QHc/6CCEQ1a0LrdDpzyy63IVoaQO5jXKY
         fa47PzNS3OpO4LtpmL7qBW4Kyt405uPhbYjS1TId19Z50oXDE61Ah6dicyGJ4PiR/S4d
         Z+kp4BwoK4RenXzkBu+7W4I7c+3IJb0jyzwzzo32qW1PSOU5DNL5358mdYIvikCuU6Fv
         JGCdBZQVgobPhnPU53I2vTMXQsQpUnRLmyLe14LC5va09IT2esxvfrVp6rbD8xoXDwEH
         1gVh0StF/YVP2rqYpaKznp5g3MnrGKiVo5L2ic6YszZrZTGI4Rb72eZeTwu7NgGDxLTc
         M3YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902725; x=1797507525;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SFXQuvuIpTdaEz7AZfS8n5SVUIS0tAWVF72C1Vt1mDQ=;
        b=FbZgRDRfC6p0zMn3GG+CrcxXgp0HjfakwZkZQiUL5KGZIqR+BbZVJfYIBFV8hDHvQl
         Kg8kLzay83EkabF9i01tzDe4CKpdrbSXcwV9w7JGLqXIYPmG9J1epA3sd30J1XlTCn7O
         SivmsOQQYrgG43TCnkicFh0l07l/h2e7wV3FaSY5hDH37pbc7jnC0J14nZYuNhlqs0sp
         yRXHjz9hdGqmGAHmI0Pvf+BdW9d2g2W3dFOX+sA6dMz6NUYz3dL/JAV0wSdagDcJN9aN
         PcHc7+R7CXDrv3kePVCjnqTXILQlxhe1rVSiC0hfU0ggOSGz8FKDK1x8RXVoCsoNnjNr
         tReg==
X-Forwarded-Encrypted: i=1; AL+hErEKqNXuuMku1Yx+EYdW/R5hJcAfRNdaWeOXGO5a/2SnErxCkMmK9+NziiS1HLqj3y1ZD2LedcRXnpQOAM/W@lists.openembedded.org
X-Gm-Message-State: AB4q+uH2No/xTbhX8RymvqE5QLRAQK3uC9utP7fTwxzHUeIDx1AJsg7B
	CcwwGrLAgHb0efGNt49OXWJjcPSw3CHK4Wyx100SD31XrlN625X6g9VVxqbSMpd2IvZJYbBgE0h
	jU9HCpwstKgSUW3wJlsRqfzUrXi5sqMU=
X-Gm-Gg: AZFdTZfq/wCitJjNXGKqf/YY8iu+sRsmy28xpv6oDosAReFXNrcELhWk7Alip9quem0
	zZKyWAKFa9GUzHNBz+UhJOwMzD8WsGJwpwYsnHTrEoH8NdqoOl0OfqA/Yx7Az4wIQvu6xVeKidk
	DYc1tAh9gEZQ4QVJDOXTdX5c1tka6cepRo6sICKp56ng7VMwLzSLS7VwRQJxIiIH13KScrvYAic
	qhs4K4ht/8CZa0pMyWsgn93pK0Jq+14o1VIQEsfycldNJY360s1v4br0inoQ5PPsddSizpH2Izn
	/RzhbmVnIXeZctwtcktOs2OAlsJ3jwSvIu2zWDyfPhrFpte2+ovzVIp5FP39kvUYjDx0x9HBfaZ
	pCYCvI6W2usrdmY6d1jVur5sxHInIN8ujBVB9OeZjdeWxiyK3FjuKNI55EGucgMV/3/AiaG4=
X-Received: by 2002:ad4:5f4b:0:b0:921:283d:1062 with SMTP id
 6a1803df08f44-923c361b5b7mr87335626d6.7.1796902725223; Thu, 10 Dec 2026
 03:38:45 -0800 (PST)
MIME-Version: 1.0
References: <20261209211237.46296-1-jaipaul.cheernam@est.tech>
 <20261209211237.46296-2-jaipaul.cheernam@est.tech> <18EFE12AAB0A4343.441326@lists.openembedded.org>
In-Reply-To: <18EFE12AAB0A4343.441326@lists.openembedded.org>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Thu, 10 Dec 2026 12:38:33 +0100
X-Gm-Features: Aa3M54pVZFWvN0Do2ifh-qekaadIe6cHzaKDVsFVAvfbZTwpGnmqGQMVa8LLDdA
Message-ID: <CANNYZj_5cx4TLxgzeK4iNcD4uUn4f7A0vUYe7zGVjt+9hwyo4w@mail.gmail.com>
Subject: Re: [bitbake-devel] [PATCH 1/2] fetch/wget: skip pre-release versions
 in latest_versionstring
To: alex.kanavin@gmail.com
Cc: jaipaul.cheernam@est.tech, bitbake-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000a20b90066246042e"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Thu, 10 Dec 2026 11:38:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20557

--000000000000a20b90066246042e
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 12:32, Alexander Kanavin via bitbake-devel
<alex.kanavin=gmail.com@lists.openembedded.org> wrote:

>
> I think this is needlessly complicated. You can simply tweak pver_regex to
> not match anything which has the suffix? There are examples in core that
> exclude particular patterns using (?!pattern) syntax.
>
>         # match version
>         pver_regex = r"(([A-Z]*\d+[a-zA-Z]*[\.\-_]*)+)"
>

By the way to play with regexes and check what is possible, what works and
what doesn't try https://regex101.com/

Alex

--000000000000a20b90066246042e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">On Thu, 10 Dec 2026 at 12:32, Alexander Kanav=
in via bitbake-devel &lt;alex.kanavin=3D<a href=3D"mailto:gmail.com@lists.o=
penembedded.org">gmail.com@lists.openembedded.org</a>&gt; wrote:<br></div><=
blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-l=
eft:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div clas=
s=3D"gmail_quote"><div><br></div><div>I think this is needlessly complicate=
d. You can simply tweak pver_regex to not match anything which has the suff=
ix? There are examples in core that exclude particular patterns using (?!pa=
ttern) syntax.</div><div></div><div><div><br></div><div>=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 # match version<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 pver_regex =3D r&=
quot;(([A-Z]*\d+[a-zA-Z]*[\.\-_]*)+)&quot;</div></div></div></div></blockqu=
ote><div><br></div><div>By the way to play with regexes and check what is p=
ossible, what works and what doesn&#39;t try=C2=A0<a href=3D"https://regex1=
01.com/">https://regex101.com/</a></div><div><br></div><div>Alex=C2=A0</div=
></div></div>

--000000000000a20b90066246042e--
