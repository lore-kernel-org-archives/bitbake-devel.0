Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4705.1796426286854178175
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 15:18:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qKKVOmxp;
 spf=pass (domain: gmail.com, ip: 209.85.222.171, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94962d80d34so89559785a.2
        for <bitbake-devel@lists.openembedded.org>; Fri, 04 Dec 2026 15:18:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796426286; cv=none;
        d=google.com; s=arc-20260327;
        b=HLeMOkfeG1Htlk/CSFitsJ+rbQ8tCc+KI5HBlQHaxUzDL7JT5v66HNXX0t1uCoO6hU
         yr/q+zjdB8dypZBDcoG6cHfMeBT1Um9HKiT7A+7g/GGi5P1i7WMhv7d9yVe+aRjijoI+
         zRR/pApbUDaPU+7qDbhzZMgQogpXZ51pheWgJ250N1V1FCqu+IRIurkiBjKnq+080zdj
         zjGsb9qy7t0RYAVGKBpTRw2cHZ3prD3uyjPXdeuS1qmsv+/j3fhTnQE/2HfXUJaOENmq
         XRV7EfUjMxVkDNc0j95X3PIu2wYIOrCID10wYSQaPzQc1niOay07N0nhL5J/EU3khcFK
         DSVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ElB1/95TyLM91Q7D7N8xITEO/NE3K8eNOIc/xBAv4+M=;
        fh=BDD4GJKz1/nogBxVOiBcIByOoNSv8OGJKZXX4y17HHU=;
        b=WXnCAJcEaL1LURHAV7cQQME6pQboozZPRbk+C0H97F2m2x+X2D5lwCX6iKkFmcBTX9
         0TBARNurqiNJWogPHBtIlEyiH+Pu47ALDA+WhD9cfoqyiLHxq6p07UDBXWKAE0SaNzUy
         X+999hF2cZOp+X37f99mlLO/yuappV634JRsae1VJkLgg+gjT9erh/bFB0663IDZi8Q0
         5wKpwyq48DM4DvXnBfPX1R68SS5tbHrFmMPePkJzfPKhMbou6g53QcNAalAlHABL7cFl
         xgV0jCLhL+v5G1m9N2to4Xwbc3xgzcX2TGBKyP/mQOUVvIs5flt5vj1ozDwtlB8qp8Qi
         PqQA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796426286; x=1797031086; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ElB1/95TyLM91Q7D7N8xITEO/NE3K8eNOIc/xBAv4+M=;
        b=qKKVOmxppDAEgMQK3StrkQHiY54ixYhMRB27zkXc3NBf5yldHkk7BrFGCFKW29TVq7
         ATgZhEJJDoKSlKIQ7wBt5ZnuQ46kvhoF5nHuTnhQfcNc0rjSSqNkodY7y/FUVYL3SZ5S
         T3z3SSsU2Cdrxn2E/l3ffSkCXDX/7fQeYtYjVAK/dKi1YXIO2Bii/rG67Q5ReOra6WuB
         gNYbTiPY6Zn17g3eZC5ZxBM4F5z446NpHHEiDK/1NZeaKyi5vmPErG0PmNCdJ0KSwugQ
         cBLSSs9f+hkpH4tcUHPpD4oDbh8gSPQ+7dEfB3ep2JgaNZSSmaRZV+veG/p6VbvQM7JD
         xEsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796426286; x=1797031086;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ElB1/95TyLM91Q7D7N8xITEO/NE3K8eNOIc/xBAv4+M=;
        b=Z4M+4pdxwVG8ekyfo54TXe55PAHPl1jCTJUhQYXO9zSUT0nk8aVGocGYU6Go6i1y7s
         02aQXShtUEIid76HY33yoUd73FHzO3duny84VjZ/d5vTeipnHnKVnU8PDYqN8yRAcpJM
         TbjcIMkK6ecQUzGGXbmeSbmHJpVs7EwUG8P/llg6ohYXjQX3X9jlr9txHYZkijOqP7do
         yO6RmrlPdhnzftZZzOek6uWyOEOTLjxK4etVPV3UM9657TSd1xCdqw8/RU05i12x5M3y
         bsTwYbkUbY44vt2SmI5V0HsHlKdfzG6hfdBrGO4jutlEHSRIzXLvGJDMp/MhjIlh8tzq
         AgPQ==
X-Gm-Message-State: AB4q+uH0nTIpd9UTW1Nol9TqjrE8JL9DVsqzpWnwfBOA7ohCd3aRj0jx
	k0s0uES6Xd/BdN1BdoImT3R7ZjBjuaEd6PYSi3aCgLYRzhDgHQ/76KniFmW9LBsfRBKgtSmJSEl
	h3DuvHKA/1M99wf+vsaiHTgb3cLV9qnQ=
X-Gm-Gg: AZFdTZcXFTvsn5FN22GSboBqRpWD9XXfHY6TxAhin7JnH9HqAz2STH5SslpewiTSFLE
	VYU02ZhIPyRBKEN9Z8ADXlAvOVJhqcvS20DUCcOzxSwXj/S5gQXVHGdedL8iHvQtMODwI2AERpK
	b0KOxkNjfw4hkgzy/jn9iAfmitmhV093na7MIbBkKbeQ1EpX98ehnnUCUn0fZX639mhP0yn8lae
	otDMmvO5WZKiDezRdHM9NFoqZOTHMcWsCORIBIX+DYRn+gC3GvBehAvzNRvPtjNNeHdf28FBNkI
	Eyh5bVgkfZb2iqQks5q4FShlAh/lDOxHSSC4mNQpNNMfq0P666WhORpsU4vnjBGmOPnF5ujWXIx
	hHZTB0r9KS9xJij4meLrd+QvTt3Smip66PYlGBOzpNIarQZnYDK3lkf23+fWU8/hQb36uhCA=
X-Received: by 2002:a05:6214:5905:b0:921:7c9d:333c with SMTP id
 6a1803df08f44-921e26a42b0mr58538916d6.57.1796426285834; Fri, 04 Dec 2026
 15:18:05 -0800 (PST)
MIME-Version: 1.0
References: <20261204230358.533865-1-giancarlo.cicellyn@gmail.com>
In-Reply-To: <20261204230358.533865-1-giancarlo.cicellyn@gmail.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Sat, 5 Dec 2026 00:17:54 +0100
X-Gm-Features: Aa3M54pZ-UHAMA6nProjm7UdPdw21E0MDy0bazqxzdsnlsJi1HqB6CfFyqtSReY
Message-ID: <CANNYZj8ncPv67fDKTS2D9dPbkeX+o=CMut6yK6Y7GQiddevUZQ@mail.gmail.com>
Subject: Re: [bitbake-devel] [PATCH] bitbake-setup: support exporting
 configuration templates as JSON
To: giancarlo.cicellyn@gmail.com
Cc: bitbake-devel@lists.openembedded.org, 
	Richard Purdie <richard.purdie@linuxfoundation.org>, Paul Barker <paul@pbarker.dev>
Content-Type: multipart/alternative; boundary="000000000000a1e4b80661d71670"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 04 Dec 2026 23:18:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20532

--000000000000a1e4b80661d71670
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 00:04, Giancarlo Cicellyn Comneno via bitbake-devel
<giancarlo.cicellyn=gmail.com@lists.openembedded.org> wrote:

> The list command can export registry metadata as JSON, but does not
> provide the contents of an individual configuration template. External
> tools therefore cannot inspect its configuration and fragment choices
> without initializing a setup or duplicating registry fetching logic.
>

This seems like another one of those submissions where AI both invented the
problem, and made a solution for it. You need to justify the patch with
more detailed, specific use cases than the above.

I'd also note that Yocto project now does have AI policy, and it requires
strict disclosure of AI generated responses in mailing lists, so you can't
anymore ask your AI to carry the conversation, and hope that no one notices.

Alex

--000000000000a1e4b80661d71670
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr">On Sat, 5 Dec 2026 at 00=
:04, Giancarlo Cicellyn Comneno via bitbake-devel &lt;giancarlo.cicellyn=3D=
<a href=3D"mailto:gmail.com@lists.openembedded.org" target=3D"_blank">gmail=
.com@lists.openembedded.org</a>&gt; wrote:</div><div class=3D"gmail_quote">=
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left:1px solid rgb(204,204,204);padding-left:1ex">The list command can expo=
rt registry metadata as JSON, but does not<br>
provide the contents of an individual configuration template. External<br>
tools therefore cannot inspect its configuration and fragment choices<br>
without initializing a setup or duplicating registry fetching logic.<br></b=
lockquote><div><br></div><div>This seems like another one of those submissi=
ons where AI both invented the problem, and made a solution for it. You nee=
d to justify the patch with more detailed, specific use cases than the abov=
e.</div><div><br></div><div>I&#39;d also note that Yocto project now does h=
ave AI policy, and it requires strict disclosure of AI generated responses =
in mailing lists, so you can&#39;t anymore ask your AI to carry the convers=
ation, and hope that no one notices.</div><div><br></div><div>Alex</div></d=
iv></div>
</div>

--000000000000a1e4b80661d71670--
