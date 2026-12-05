Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2563.1796457823556451354
 for <bitbake-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 00:03:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=azVfl5vM;
 spf=pass (domain: gmail.com, ip: 209.85.160.182, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55d30c054dfso19170801cf.0
        for <bitbake-devel@lists.openembedded.org>; Sat, 05 Dec 2026 00:03:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796457822; cv=none;
        d=google.com; s=arc-20260327;
        b=QctZ1JgadYqIuRzcYJeopfnzpDUC49KpCPbCTvVsQZraEiPa/Vk36ET6v9A7s+aw+r
         Brhbx6gZww7JFBVO+1FOTpMz3GMZ2GYCWxneaabaLF8Z7V9+vUFKNtEp0jr7ifCnwLe0
         wwm7lWuj5NzN+j6sb+MdQdydWqMSPjMtJbThSC9Ze3LKmmgvkHcWO56tKBC0OfY4znH9
         elFA98Ue6yywI5+hI92pXnnMoPyzOhT04DAX5eBznhfH+2AyWxaN8j0/0Vce1kweRyIQ
         eFjrIaqRmm1ka47THOnEqFLX/3G+30uM0sbtAN+dSljkyuU/4BVk+azAXrs1DSfPogFP
         Quaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HTG9eNqONj+TIXpKFwnfxeFA9kPXXQr6W+y/nx6rQ7U=;
        fh=sZ+LizO92di32clJ5O4FZQSlrzEWq9dYqe6rVfGtX9Q=;
        b=B2xrzwoC66vbHQV8hFWT+nC3sxC8CTZ6i8AY/83OMhxMllxc+e+FK9hUj2c/igZ3ke
         FRZi1aahVOVnxKyNNAEaVVbZqfSfn6Ys9aWmmew+OUUTLeB2EvgF7sPchQaHWcRPimrY
         7KpGuK4hIkWFaf5j8PWlEXVKdroD4brdjtCIqrguCQnKJ0wOQq4R4SRkHUkdVKw4Yv9k
         iz30WaAENGVmmBp+EYAmI1dQ1Xoz3VwemMXFsBMtcwX+xendFycxIPWEAOmVI+dxo/Fq
         wfZaje4P2bpA9f6cbfaIUqJWTsuSe1eymgJLRjwWn9dmPeRzp8jTiuY5VDgtYBGJxB77
         yzWQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796457822; x=1797062622; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HTG9eNqONj+TIXpKFwnfxeFA9kPXXQr6W+y/nx6rQ7U=;
        b=azVfl5vMByWKvo/HpeGCcBtH/B7Zj8uHzl+Ix3yVIp46zBiqmV3sTGw+SeB4vAgnsH
         wZlLvSdkwOMuIVPQy132JE/Qr9IxUhc/+uwUa/Ac0+kpTmRz12qHo5OMrDgudqVbsv3p
         oRcLpPYw+EtBN6iBAx+LtyR0kpviIBNDbkdZDl6iQIMvPlNO0+h2hdWxBKcXGU8dQ1GL
         5xC4Lq2bYYAny4jhSTuFKlxlRzbCzW0r/3M5RVgsdcZkY7G29p39N/tZL7ekpfJEWQQg
         7BySEAt8C3c7JdGleQbaRgJ9NoJ/cEbEq3odWarQWCFFTzFc9SoS/66GunQUEmPrxxD/
         LPTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796457822; x=1797062622;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HTG9eNqONj+TIXpKFwnfxeFA9kPXXQr6W+y/nx6rQ7U=;
        b=1aZNGMXeBBBx4FME0vakjKk/BWfjPLFe3I3vb0jfJbZTDxar1s5s93N71R8oNgbR+O
         eeW0EW0zFhElzdUmark0OGdv5dbdh3ADW87ddHXQw2OV/3RvVY8xPwhnLjdFkdR/6Hio
         NrXgtpkUG5TZF8jxWv1K+YPtCQUPFQ50koNZIpwOU+mUye/2Tb+DbM8RGPA1+l4ruswo
         4O7pYV9G4OuwNfjD5skUoju9N4gDkwiGNZHcLEfufGr9dsBX11R+Enh1966R0+kBf5D6
         mgpodiAZi4qpJNM9v+9fXeQqYMWDyXNq7DHP16heihEUdWe8BgwOvJPwacMhxiHDyFkE
         4aNQ==
X-Gm-Message-State: APuU4Z8gOVaI8FR30qczVerTGd5wKmp4C75rry/u25lFxV/5ecqRpkPu
	//H64TaFOYDnoAefmP2mao/Zdz0d9g2L9zgQ4rNY/qp2zWHQ/0/tr6GGwHheOi+9fA0ergjRv7D
	U2+3stqFrhylMwpnJb3MghSzmOYPwGV0=
X-Gm-Gg: AZFdTZeZDSowfDnQRimPBHThpMOC/XXUKL9nkqy5GyTVoHbdc0gpKUoN+9w3ZUl9O3P
	ws3NH1Fsc+p9PbrHbM6MLuUahpRhTOzfPH7hZYZghmdlb/Nbp135H3wns2ehfyW06JqkR94Hpxe
	cfCy/5luGVONyBWip+McHdVc573cHBEDptCHKA56wNgVNSyjqIEATPTi7FnnDIkhHBFYJwhtPLj
	QWLWcCFztFWE7/b02fdTMFCwSDORmIJSwGHT6a7rLQtnJsoDM1pl2nR8jQjPvqiVB8HNNqQvrM9
	rL8uqeT5jKUDWSzCwrwZr+kRkfKRD/6BkK92Wi88WMbOnHuuuS1Oy8/d6LJqRU5bmr19MdSB09G
	cZOP8N+PuJebCxcwy4VNh2TJdyaUfKBJdChn/duZE0ToOEyiWBCnW+q4SiYDIGSIpWOZlzH8=
X-Received: by 2002:a05:622a:4899:b0:55d:80af:ecbc with SMTP id
 d75a77b69052e-55e38d759cfmr73149801cf.49.1796457822487; Sat, 05 Dec 2026
 00:03:42 -0800 (PST)
MIME-Version: 1.0
References: <20261204230358.533865-1-giancarlo.cicellyn@gmail.com>
 <CANNYZj8ncPv67fDKTS2D9dPbkeX+o=CMut6yK6Y7GQiddevUZQ@mail.gmail.com> <CAK46CgQ_07hj7-_Rj75nitt7msFpf1ubK0G4gvs7v83+nR4P=w@mail.gmail.com>
In-Reply-To: <CAK46CgQ_07hj7-_Rj75nitt7msFpf1ubK0G4gvs7v83+nR4P=w@mail.gmail.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Sat, 5 Dec 2026 09:03:31 +0100
X-Gm-Features: Aa3M54oy-izrTIzO38-bUet4nTCyLfelAKp5bqYUE7JBVZjL5akmWiDWCyg4z8M
Message-ID: <CANNYZj-C0=YGSfSLZTD5fGRh42bab3RzN9+EeAPqsDNjqWPrdQ@mail.gmail.com>
Subject: Re: [bitbake-devel] [PATCH] bitbake-setup: support exporting
 configuration templates as JSON
To: Giancarlo Cicellyn Comneno <giancarlo.cicellyn@gmail.com>
Cc: bitbake-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000005d073b0661de6e0a"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sat, 05 Dec 2026 08:03:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20535

--0000000000005d073b0661de6e0a
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 02:55, Giancarlo Cicellyn Comneno <
giancarlo.cicellyn@gmail.com> wrote:

> This requirement originates from the ongoing bitbake-setup integration
> work in the VS Code BitBake extension:
> https://github.com/yoctoproject/vscode-bitbake/issues/530
>
> In August, Enguerrand proposed an initialization workflow in which the
> extension presents the available configurations and fragment choices
> through VS Code QuickPick prompts before invoking bitbake-setup init.
>
> The relevant design discussion is here:
> https://github.com/yoctoproject/vscode-bitbake/issues/530#issuecomment-5293176033
>
> The current registry listing provides template identifiers and metadata,
> but not the template contents needed for those prompts.
>
> Enguerrand also suggested extending bitbake-setup itself:
> https://github.com/yoctoproject/vscode-bitbake/issues/530#issuecomment-5295164589
>
> I investigated a Wrynose-specific workaround based on non-interactive
> diagnostics, but subsequent experiments exposed limitations that make it
> unsuitable as a reliable general-purpose inspection interface.
>
> The proposed patch addresses this specific integration requirement while
> avoiding duplication of the existing BitBake registry fetching mechanism in
> TypeScript.
>

The patch mentions none of this. Did a human look at it before submission?
I suspect not.

The proposal is "give us the json, and we'll reimplement both configuration
template handling and interactive selection logic". Doing that is
non-trivial, and you'll end up something that needs ongoing maintenance and
can be a source of subtle behaviour differences, or the json changing
between the interactive selection and bitbake-setup invocation in
non-interactive mode to actually set up a build. Right now, I am not
agreeing with the idea.

I would like to first have a conversation (with actual humans,
including Enguerrand and Adrian) about how the interactive selection part
should be handled. Can't vscode just run bitbake-setup in a interactive
window, and let it do its job? Is it possible for bitbake-setup to handle
the logic, and coordinate UI prompts through some IPC mechanism? Should we
rework btibake-setup to provide a python library with an API, which would
allow alternative interaction UIs?

I can revise the commit message to document this context in a v2.
>
> Regarding the AI policy, I acknowledge the requirements and take
> responsibility for the submitted changes as always.
>
> AI disclosure: ChatGPT (GPT-6.2) assisted in drafting this response.
>
I'd also like to point you to this section of the policy:

 "*The project will not accept automated contributions which rely
completely on AI generation without any significant human involvement,
judgement or review."*

I am not seeing evidence of significant human involvement in either the
patch or 'this response'. You need to show clearly what you, the human,
did, and why your part is indeed significant. Even framing AI's response in
a hand-written note, such as "Apologies for not providing any context, I
have asked AI to summarize that, here it is:" would've been much better.

Alex

--0000000000005d073b0661de6e0a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">On Sat, 5 Dec 2026 at 02:55, Giancarlo Cicell=
yn Comneno &lt;<a href=3D"mailto:giancarlo.cicellyn@gmail.com">giancarlo.ci=
cellyn@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pa=
dding-left:1ex"><div dir=3D"ltr"><p>This requirement originates from the on=
going bitbake-setup integration work in the VS Code BitBake extension:=C2=
=A0<a href=3D"https://github.com/yoctoproject/vscode-bitbake/issues/530" st=
yle=3D"background-color:transparent" target=3D"_blank">https://github.com/y=
octoproject/vscode-bitbake/issues/530</a></p><p>In August, Enguerrand propo=
sed an initialization workflow in which the extension presents the availabl=
e configurations and fragment choices through VS Code QuickPick prompts bef=
ore invoking bitbake-setup init.</p><p>The relevant design discussion is he=
re:=C2=A0<a href=3D"https://github.com/yoctoproject/vscode-bitbake/issues/5=
30#issuecomment-5293176033" style=3D"background-color:transparent" target=
=3D"_blank">https://github.com/yoctoproject/vscode-bitbake/issues/530#issue=
comment-5293176033</a></p><p>The current registry listing provides template=
 identifiers and metadata, but not the template contents needed for those p=
rompts.</p><p>Enguerrand also suggested extending bitbake-setup itself:=C2=
=A0<a href=3D"https://github.com/yoctoproject/vscode-bitbake/issues/530#iss=
uecomment-5295164589" style=3D"background-color:transparent" target=3D"_bla=
nk">https://github.com/yoctoproject/vscode-bitbake/issues/530#issuecomment-=
5295164589</a></p><p>I investigated a Wrynose-specific workaround based on =
non-interactive diagnostics, but subsequent experiments exposed limitations=
 that make it unsuitable as a reliable general-purpose inspection interface=
.</p><p>The proposed patch addresses this specific integration requirement =
while avoiding duplication of the existing BitBake registry fetching mechan=
ism in TypeScript.</p></div></blockquote><div><br></div><div>The patch ment=
ions none of this. Did a human look at it before submission? I suspect not.=
</div><div><br></div><div><div>The proposal is &quot;give us the json, and =
we&#39;ll reimplement both configuration template handling and interactive =
selection logic&quot;. Doing that is non-trivial, and you&#39;ll end up som=
ething that needs ongoing maintenance and can be a source of subtle behavio=
ur differences, or the json changing between the interactive selection and =
bitbake-setup invocation in non-interactive mode to actually set up a build=
. Right now, I am not agreeing with the idea.</div><br></div><div>I would l=
ike to first have a conversation (with actual humans, including=C2=A0Enguer=
rand and Adrian) about how the interactive selection part should be handled=
. Can&#39;t vscode just run bitbake-setup in a interactive window, and let =
it do its job? Is it possible for bitbake-setup to handle the logic, and co=
ordinate UI prompts through some IPC mechanism? Should we rework btibake-se=
tup to provide a python library with an API, which would allow alternative =
interaction UIs?</div><div><br></div><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);paddin=
g-left:1ex"><div dir=3D"ltr"><p>I can revise the commit message to document=
 this context in a v2.</p><p>Regarding the AI policy, I acknowledge the req=
uirements and take responsibility for the submitted changes as always.</p><=
p>AI disclosure: ChatGPT (GPT-6.2) assisted in drafting this response.</p><=
/div></blockquote><div>I&#39;d also like to point you to this section of th=
e policy:</div><div><br></div><div>=C2=A0&quot;<strong>The project will not=
 accept automated contributions which rely
completely on AI generation without any significant human involvement,
judgement or review.&quot;</strong></div><div><strong><br></strong></div><d=
iv>I am not seeing evidence of significant human involvement in either the =
patch or &#39;this response&#39;. You need to show clearly what you, the hu=
man, did, and why your part is indeed significant. Even framing AI&#39;s re=
sponse in a hand-written note, such as &quot;Apologies for not providing an=
y context, I have asked AI to summarize that, here it is:&quot; would&#39;v=
e been much better.</div><div><br></div><div>Alex</div></div></div>

--0000000000005d073b0661de6e0a--
