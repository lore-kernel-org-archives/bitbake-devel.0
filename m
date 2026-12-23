Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7192.1798018336308652200
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 01:32:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wCgnIFqg;
 spf=pass (domain: gmail.com, ip: 209.85.219.42, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9264d6f5122so10039096d6.1
        for <bitbake-devel@lists.openembedded.org>; Wed, 23 Dec 2026 01:32:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798018335; cv=none;
        d=google.com; s=arc-20260327;
        b=Xs8sR3h5w+idX6feM+XcGq4E4fN2OnG/RGYdgoqA2+KcmenYuYRZqcbHu3b6tDyKCI
         l/zrMv/DNJqPZx8x5TCAKZ1xmmn6pLkqM67vxXg4S/0K7/vqn4VBC8lqrvJbMkA7Z31N
         E8HPcf6862cnzQTD+xQ9aRHanarCi9bayLiysfP9QsCSUxoUZXcikVR3P0zhkHqeLRTd
         ZhLpmNUcTWeCtMax4GlJ6+52d9uATrXgr1ZraPR0RmgP0i4xBUq1t7SggtOFOilDVv9X
         EGeuZjWfQvAw5F/cDPVPW6CnNnNJup721CD7bW1Vm201DTs6E6tXTu8eaL/cN9mq4NVN
         VliQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=su88JDU0gepE/R7SzH0QS8l1pgirghAIOcb5SgK+GSU=;
        fh=8X40nIlZ6xtJX6qbm3bbB+YOj4plB/Rz7p4n8Qernog=;
        b=mLLH37rHWIRDqgvQExWR7ayZw+zMkY6/WqPtKOsMdeSra7ydgcUZkEFPGye70aWff/
         32WmmB7xeXEeeK862Dwb6Tin6NUaU5OiP5Tm3CGyz8mX2A+xun3oFlzlUpty2kxk/wvF
         5cP67xv0HCkppRH56mIlqcJD/FupL7aMPQOBw1GnCgDYDN8hwqn/CyBaGfJPjEEm1UGY
         XVipNQZhadnBJON8XKW19SSRL0GnDMQ2m7oYUxA5yu9KSLV+x7Bvf2ZtLkrTrJGeU5Xa
         t9q66lns3nUku46EwyIbsolL8av0xu76YikN1D3Zg7HSFHv4JWIeaiER/ugCvVkXFzM3
         uB/g==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798018335; x=1798623135; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=su88JDU0gepE/R7SzH0QS8l1pgirghAIOcb5SgK+GSU=;
        b=wCgnIFqgHXK5JFC1YYDjP8LBmZIPyZoUlxNPFYwMZMnwWRTjIiQsCfpgJc57WaA0Gi
         Q8WVte4eb0kuKgPtoVYmTid9R1WZPNV+0bBxJTdI4KtsKJY5ALw5/sXXrc5kBAzVqwXP
         KmbRJPRHciF5QBSY+ojQCTigP492Mxo8gtlhxNdK0oz2NdzFo/IZf2DMciKKwg8EpiO7
         wGV0p2DCSGFFhgCQ6nLiMaHP5DiY4VGG6nOBhGWfGpQ+xxCsV3URikbEHXM/rYKiYW3V
         q21DvgjE6WNjazKzsjzVdhx0kIyEarPb1rkGivvoUM9aXIxpv63P8L6kM5DaeZIl0r5K
         npcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018335; x=1798623135;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=su88JDU0gepE/R7SzH0QS8l1pgirghAIOcb5SgK+GSU=;
        b=RLOcIHpSFWY18Lt40PVnjq3fo5VCZARZpf2B5a2USAciRfqvQ2x/nG2DX8y7irZZT/
         gP85CGIX2nylU6ld3ciU5nMJvziIZzrL1EDLt5FDgZoYKO4w/hIJKPrDXqXbirYIjWfE
         3myboSNpV+pH25tpj71jwWEm3jB6juRNWGh694D5YN7Ml99477HkaX4nmkMaP9/9MhaC
         WALMvC9jYPm8uMPffx71/T9QH+Syda8biVc54F/kQ3FHwvErNwH0AHsObRzRJCi2IEq4
         GfVaGdfCVPs4gTu1eEXaRAIxZ2KSgGM42eITA+cFzEJ59B1JJMqEMNlDc+c/lrM5htW5
         G4Qw==
X-Gm-Message-State: AB4q+uHkkBN+h5mCQjP+6/Mo5SW40kGrpe72Q94ifVE3QBP8Q16ryPV2
	zmoRoSFxhLDlENFJenby6dbYYeQy/xQvy/Y04mVHJU8Ncb9QunFznjNOcZGWW8oCFCQhNwC7B6F
	VrucWpbaiWivYAE4dnGvfVjHaIyCcPWLrRhHv
X-Gm-Gg: AZFdTZfpRZU7XzqpqtIpFnKOZbRalVNfETe8tsS5dm4CXiqn++HbGlKmXjdmd0LcMJ/
	XCZpJ5V19CwpPOqTM7XOczTC8tJoYPCNaLZt5fuh/CXF55olCaQQRLT2A5sfsXMXrg88Qyo4xVq
	vatxyE0KJPMkYonddiReKvq5Am5rOFB6bkZk/q4QfqyXACjawOs4I5A++tUDxUkNDXNptL813mQ
	SlxJ3tu2cDoG1UjiUFY4MEVinr40EEi7ZVOqZGtAdv4fDto+VEmkks6xo+lgXsSjwLQEpiUjTTe
	icePMqUd59fvajIO1lt/Ek0RiS75PgQ8vKljvWhC1HDvZHvawJ0XaNI6Ohl27hwIeIxSVWNWAod
	sP36fgHZLalmBLpaqbVRjZDw1o4emB6uXS7cDJ7u1OnDc9XTUT/EiySMx1QWXjK5WQFdk0k54Fy
	7hwQWSwja+HBmT/TA=
X-Received: by 2002:a05:6214:5186:b0:924:8508:be81 with SMTP id
 6a1803df08f44-9249fe3f808mr100278066d6.21.1798018335400; Wed, 23 Dec 2026
 01:32:15 -0800 (PST)
MIME-Version: 1.0
References: <20261221204304.3039537-1-pkj@axis.com>
In-Reply-To: <20261221204304.3039537-1-pkj@axis.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 23 Dec 2026 10:32:04 +0100
X-Gm-Features: Aa3M54p59SH2r1f_w36QU3KpxfKAhCCpwR9m7aOzLhiS1Q63f7pNFaRKhF9jhOI
Message-ID: <CANNYZj_VwdTnozOaYcf+SK=9AC+wkVJ0vzrJ+WtbJ+zq4QnNSA@mail.gmail.com>
Subject: Re: [bitbake-devel] [PATCH] bitbake-layers: Make the order of the
 subcommands stable in help output
To: peter.kjellerstedt@axis.com
Cc: bitbake-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000002e6961066349c420"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 23 Dec 2026 09:32:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20652

--0000000000002e6961066349c420
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 21:43, Peter Kjellerstedt via bitbake-devel
<peter.kjellerstedt=axis.com@lists.openembedded.org> wrote:

> This relies on the argparse internal _choices_actions variable to do the
> sorting after the subparsers have been added. According to the AI, this
> variable has been stable over Python 3.
>
> AI-Generated: Solution suggested by Google Gemini
>
+        # Sort the subcommands
> +        subparsers._choices_actions.sort(key=lambda action: action.dest)


Sorry, no. AI has given you an internal, undocumented variable, and didn't
warn you about it, but at least the underscore should have given you pause.

Alex

--0000000000002e6961066349c420
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Mon, 21 Dec 2026 at 21:43, Peter Kjell=
erstedt via bitbake-devel &lt;peter.kjellerstedt=3D<a href=3D"mailto:axis.c=
om@lists.openembedded.org">axis.com@lists.openembedded.org</a>&gt; wrote:</=
div><div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"g=
mail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex">This relies on the argparse internal _choices_a=
ctions variable to do the<br>
sorting after the subparsers have been added. According to the AI, this<br>
variable has been stable over Python 3.<br>
<br>
AI-Generated: Solution suggested by Google Gemini<br></blockquote><blockquo=
te class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px =
solid rgb(204,204,204);padding-left:1ex">+=C2=A0 =C2=A0 =C2=A0 =C2=A0 # Sor=
t the subcommands<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 subparsers._choices_actions.sort(key=3Dlambda =
action: action.dest)</blockquote><div><br></div><div>Sorry, no. AI has give=
n you an internal, undocumented variable, and didn&#39;t warn you about it,=
 but at least the underscore should have given you pause.</div><div><br></d=
iv><div>Alex</div></div></div>

--0000000000002e6961066349c420--
