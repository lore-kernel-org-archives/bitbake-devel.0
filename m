Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5456.1796475663230264503
 for <bitbake-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 05:01:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=aIpIBWcc;
 spf=pass (domain: gmail.com, ip: 209.85.160.49, mailfrom: giancarlo.cicellyn@gmail.com)
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-48eee44b908so868865fac.1
        for <bitbake-devel@lists.openembedded.org>; Sat, 05 Dec 2026 05:01:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796475662; cv=none;
        d=google.com; s=arc-20260327;
        b=gojg1sMDbKSiL8taRLCUftp7sBGXHaxXQDcKhdKi6RbDrs9/egvg6cBr5V2HpnFdOL
         S/GVR7ie59/a5zeHyZgdkoKsCzXBVdypd1clWFZSrkg+YKfA2ovlnxTpGQMAgZn+Z7rV
         Mhy8A5c0JMHfzkOxd9+4DpBieyMuenpip2We9DxPbbG+SxM2SMD+4lWQd5UxiihrUMRW
         arnlpPuZO9FyCoXpojlvn1au2ExOS2Kl/QiVL6qikQluIPCRmQeOYMLPWROm0TPLJUIs
         IvXKhzuCxSM/QNbiHJ875FJV22SzY9DQBIHv00d9JWIa2wXiMm593/bQmFYSIUV7wfX7
         yhHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=l09X43gUlgOBqyQkEudFYwtvnBJEiF6/bl2RzxlcS60=;
        fh=fq/V3kgkD3lN5aiULDDZs+KBgRWbAME2oqHxeKyDf9c=;
        b=DiNocyLiOANRWlg7eCaCsTRGd9kW99s+upIqXKODFTpt+tDdiblEpCnmz0EaCAJ506
         7PB01UfDrDOoDsRSR4tlhQY0yyEqoFHBxxL2m5a+ixpsNssyTnzA2xMRQQms4PQisGne
         q+MhPuKixg5VEJLdomCS1DHhNsBtGHkxpNrzpzR+h0oXPNHNfvXxvRLeEannHT0KVJQi
         yhq/Dgqh2Ue3w5a5ZcprT6Qoob6Zhno/4CwnNklIwKB/Gm1BNXTAdIQIjLFoeLTpUOnK
         YR5KY2fHqcw37XN3saPEJ+LAXPt9WS0qyeyiapj4lDtwL2Uul3VKgqSIfmbZwhONjh00
         X70Q==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796475662; x=1797080462; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l09X43gUlgOBqyQkEudFYwtvnBJEiF6/bl2RzxlcS60=;
        b=aIpIBWcc0yrSCJ1d8a8niD1hImgG5XWipy0GbGaOMVvQJNQELiWbJYPYH+l6vqqFQY
         dnxsQdC2WdhyHnsAigEzIL7fLu6BA3EDwkNVz6vXa54cqfYmBUm/2Tfc2gK1gacDnfAh
         7xquFS/Pcow8YhP4JdvLMULmI1eNawP2Ica0Uar4jFIC/5jf5LAceCOhwtYB1uMm2w4L
         2PMGv6u1Wd6gAv+WeB13vQeQFkh1vR9k70dnu/v9NZ5UxQ/N9OGcpVzfk4v022pJlzfz
         xcmMlcXdDEKlOaP1owb+YNhuYaT8tdZuXjAVDroPjyJZwQQ3RQT5cmnEPsf4ejPuY2D3
         +G1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796475662; x=1797080462;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l09X43gUlgOBqyQkEudFYwtvnBJEiF6/bl2RzxlcS60=;
        b=MDmSJ//CKVZyY2HEYz50tiyJhzi5/rZWd6czookTyWUZEuu95xNsPfRAabHM+1lxlP
         PFsJIot9iwCmcTskhhJXEzl/NPm3dN03La1SY+PQhXQc99o2V8WY840ioA3zgtTOWXGn
         xG77dN//b+LLu0aJFIJfWzdMZkBwHM/VkUOzblHUhh1Fv5iBhozuA6LGZa/4No6XUUH0
         qFumlJS47lqnZkY5B4GDINChTSXPIOZDeOotvKqC0HLxDT75gzEBhqAL/Jm8JLhiisjk
         dI9P6Ec6WAGAFnFO7dugUIXKI+jc+ZjVa4hTx5AwiTlTC8ddpCazTTtjCt1kiThcolQt
         pWxQ==
X-Forwarded-Encrypted: i=1; AL+hErHPjhjLWCWM83lHHfIycoYpB3Sc77JBPon4/0VRrKBqQgMzFwRrVbhw1RsGGhRKrINlAjGN4G+Lf9BZAead@lists.openembedded.org
X-Gm-Message-State: APuU4Z8zRd44fDbXqgSBNAPk4M0zx9qhrTGQcl5U3wtpLwQWPurgHX/e
	63+R4rOWjNESaNOWAp3Ki3S9f8XjgWOPl/g3afuOG1mpUA7tCSZnHs85IiEfhadSW5pZkmLRVPU
	oT/QUlTBf21HyLMYmffTy7eN6dUkqGnXnk0ewTN0=
X-Gm-Gg: AZFdTZf77rW/OpkJ+HjRxx/jCSDo5C9qlBwSFstOhiSlC+Gs5a5d7FYCfpdlQzkKC/j
	QVQ9HPTDOQ/I//cmGZhiEbY2o4wH8ejWjx1qiHq56/cYoZuBJMfJrwbOkLjKsP6tptkMEcVjpJM
	fqKEzuDgvZ30AJ4LJ4y5Lr17alq6/NHNzOmsQD2c79LGYkXNamAtpij0mUdynNMrNJKVWiIuJAu
	V242+abb6RkC+Uqnb7tm31nGDqWx4OiG+fT3BBoI/Ha4h5MjrCTelIguRDBd6Eby00/pehM4epW
	dw04+ayC5UgkCCKiAm/e8epeTNpv8XXNsX8+WYr6J05SJTiSmp8ePqUUBG2E4Ru7eQMsOZSwAaL
	izpEBVBKx49Mb0saanbBURysBdrYsse8FrtAFdSd/wjQrevUC95XHUT6jPBF2xrLStN0/OEqJA7
	bq7Ik9141KKeDfURrHtb3NGuWpvfQ4rJgnZLRIUE+xR2Dr4BT8grmR0qIubyYBu1aj5NQuvznxj
	8faoC9jVRUobk4MydGOtniqiSyx2bfsfr4=
X-Received: by 2002:a05:6820:822:b0:6d8:1b5b:3a7d with SMTP id
 006d021491bc7-71bf203a83amr4103335eaf.22.1796475662272; Sat, 05 Dec 2026
 05:01:02 -0800 (PST)
MIME-Version: 1.0
References: <20261204230358.533865-1-giancarlo.cicellyn@gmail.com>
 <CANNYZj8ncPv67fDKTS2D9dPbkeX+o=CMut6yK6Y7GQiddevUZQ@mail.gmail.com>
 <CAK46CgQ_07hj7-_Rj75nitt7msFpf1ubK0G4gvs7v83+nR4P=w@mail.gmail.com>
 <CANNYZj-C0=YGSfSLZTD5fGRh42bab3RzN9+EeAPqsDNjqWPrdQ@mail.gmail.com>
 <CAK46CgQNAF+FYAX6EoiAx-z0Fdo0M2Ff8C8M0qiF-09iXBHvOw@mail.gmail.com> <DNCT4G0DLMO6.36OEQV0D0NHSL@pbarker.dev>
In-Reply-To: <DNCT4G0DLMO6.36OEQV0D0NHSL@pbarker.dev>
From: Giancarlo Cicellyn Comneno <giancarlo.cicellyn@gmail.com>
Date: Sat, 5 Dec 2026 14:00:51 +0100
X-Gm-Features: Aa3M54qeRW4p9a7LIqY46TbiqjTX3kNKmctzcnGinTZTTub5SGp6rOIJOPdjlAA
Message-ID: <CAK46CgSwo37gw2AKA13sCmXeOZGDtpOqVvL9gmiUeWVz13fZxA@mail.gmail.com>
Subject: Re: [bitbake-devel] [PATCH] bitbake-setup: support exporting
 configuration templates as JSON
To: Paul Barker <paul@pbarker.dev>
Cc: Alexander Kanavin <alex.kanavin@gmail.com>, bitbake-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000b28d230661e295ed"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sat, 05 Dec 2026 13:01:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20538

--000000000000b28d230661e295ed
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I would have genuinely enjoyed participating in discussions about the
=E2=80=9Chow=E2=80=9D, had I not been subjected to personal accusations.

Accepting technical criticism does not mean having to accept personal
insinuations. If a maintainer has every right to challenge an architectural
solution, a contributor has an equal right to defend their intellectual
dignity.

Asking both parties to drop their accusations, without distinguishing
between the person who made them and the person who was simply trying to
defend themselves, risks putting accusation and self-defense on the same
footing.

Open discussion should be an integral part of collaboration, even when it
concerns human behavior rather than just code.

Otherwise, we are always free to choose whom and what we devote our time to=
.

So rest assured, dear *Supreme Judge* and *Prosecuting Counsel*: I shall
take my leave.

A community's right to establish its own terms of collaboration is entirely
compatible with a contributor's right to choose where to invest their time.

And I have plenty of other things to do.

*[AI disclosure: ChatGPT assisted me in expressing my thoughts in English.
The decision to leave is entirely human]*

Unsubscribe.


Il giorno sab 5 dic 2026 alle ore 13:44 Paul Barker <paul@pbarker.dev> ha
scritto:

> On Sat Dec 5, 2026 at 10:34 AM GMT, Giancarlo Cicellyn Comneno wrote:
> > Alex,
> > I find it rather ironic that "Homo sapiens" invented open-source softwa=
re
> > to foster collaboration, only to turn a discussion about 22 lines of co=
de
> > into a trial of the contributor's intentions.
> > Unfortunately, *you have accompanied those technical observations with
> > personal insinuations that, in my opinion, do nothing to foster
> > constructive collaboration.*
> > Perhaps this is one of humanity's recurring problems: confusing
> competence
> > with superiority, rigor with intransigence, and authority with the righ=
t
> to
> > humiliate others.
> >
> > *Technical competence does not necessarily guarantee interpersonal
> > intelligence.*
> > Fortunately, I have also had the pleasure of collaborating with
> *Enguerrand*
> > within this very same project. His openness, patience, and willingness =
to
> > engage in constructive dialogue demonstrate that technical rigor and
> mutual
> > respect can coexist. That is the kind of open-source community I enjoy
> > contributing to.
> >
> > Regards,
> > *ChatGPT*
> >
> > *[Human disclosure: Giancarlo assisted in reviewing this response!
> > ahahhahahaha]*
>
> Hi folks,
>
> This discussion is becoming very unhelpful. Both of you need to drop the
> accusations and take a step back.
>
> Giancarlo, we do need contributors to engage with the community and not
> just act as a proxy between an LLM chat and the mailing list. Using AI
> tools to assist you is fine, but you still need to apply judgement and
> think about the context maintainers need to assess a contribution.
> Remember that AI tools are often good at describing the *how*, but often
> not the *why*.
>
> I share Alex's concerns about having two implementations for the
> interactive selection of bitbake-setup configurations. However I also
> understand that GUI tools often want a GUI way of doing things. We
> should consider what logic can be shared between bitbake-setup and
> vscode-bitbake. This does need some design and collaboration.
>
> >
> > Il giorno sab 5 dic 2026 alle ore 09:03 Alexander Kanavin <
> > alex.kanavin@gmail.com> ha scritto:
> >
> >> On Sat, 5 Dec 2026 at 02:55, Giancarlo Cicellyn Comneno <
> >> giancarlo.cicellyn@gmail.com> wrote:
> >>
> >>> This requirement originates from the ongoing bitbake-setup integratio=
n
> >>> work in the VS Code BitBake extension:
> >>> https://github.com/yoctoproject/vscode-bitbake/issues/530
> >>>
> >>> In August, Enguerrand proposed an initialization workflow in which th=
e
> >>> extension presents the available configurations and fragment choices
> >>> through VS Code QuickPick prompts before invoking bitbake-setup init.
> >>>
> >>> The relevant design discussion is here:
> >>>
> https://github.com/yoctoproject/vscode-bitbake/issues/530#issuecomment-52=
93176033
> >>>
> >>> The current registry listing provides template identifiers and
> metadata,
> >>> but not the template contents needed for those prompts.
> >>>
> >>> Enguerrand also suggested extending bitbake-setup itself:
> >>>
> https://github.com/yoctoproject/vscode-bitbake/issues/530#issuecomment-52=
95164589
> >>>
> >>> I investigated a Wrynose-specific workaround based on non-interactive
> >>> diagnostics, but subsequent experiments exposed limitations that make
> it
> >>> unsuitable as a reliable general-purpose inspection interface.
> >>>
> >>> The proposed patch addresses this specific integration requirement
> while
> >>> avoiding duplication of the existing BitBake registry fetching
> mechanism in
> >>> TypeScript.
> >>>
> >>
> >> The patch mentions none of this. Did a human look at it before
> submission?
> >> I suspect not.
> >>
> >> The proposal is "give us the json, and we'll reimplement both
> >> configuration template handling and interactive selection logic". Doin=
g
> >> that is non-trivial, and you'll end up something that needs ongoing
> >> maintenance and can be a source of subtle behaviour differences, or th=
e
> >> json changing between the interactive selection and bitbake-setup
> >> invocation in non-interactive mode to actually set up a build. Right
> now, I
> >> am not agreeing with the idea.
> >>
> >> I would like to first have a conversation (with actual humans,
> >> including Enguerrand and Adrian) about how the interactive selection
> part
> >> should be handled. Can't vscode just run bitbake-setup in a interactiv=
e
> >> window, and let it do its job? Is it possible for bitbake-setup to
> handle
> >> the logic, and coordinate UI prompts through some IPC mechanism? Shoul=
d
> we
> >> rework btibake-setup to provide a python library with an API, which
> would
> >> allow alternative interaction UIs?
> >>
> >> I can revise the commit message to document this context in a v2.
> >>>
> >>> Regarding the AI policy, I acknowledge the requirements and take
> >>> responsibility for the submitted changes as always.
> >>>
> >>> AI disclosure: ChatGPT (GPT-6.2) assisted in drafting this response.
> >>>
> >> I'd also like to point you to this section of the policy:
> >>
> >>  "*The project will not accept automated contributions which rely
> >> completely on AI generation without any significant human involvement,
> >> judgement or review."*
> >>
> >> I am not seeing evidence of significant human involvement in either th=
e
> >> patch or 'this response'. You need to show clearly what you, the human=
,
> >> did, and why your part is indeed significant. Even framing AI's
> response in
> >> a hand-written note, such as "Apologies for not providing any context,=
 I
> >> have asked AI to summarize that, here it is:" would've been much bette=
r.
> >>
> >> Alex
> >>
>
>
>
> Best regards,
>
> --
> Paul Barker
>
>

--=20
Cordialmente,
*Giancarlo Cicellyn Comneno*

--000000000000b28d230661e295ed
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p>I would have genuinely enjoyed participating in discuss=
ions about the =E2=80=9Chow=E2=80=9D, had I not been subjected to personal =
accusations.</p><p>Accepting technical criticism does not mean having to ac=
cept personal insinuations. If a maintainer has every right to challenge an=
 architectural solution, a contributor has an equal right to defend their i=
ntellectual dignity.</p><p>Asking both parties to drop their accusations, w=
ithout distinguishing between the person who made them and the person who w=
as simply trying to defend themselves, risks putting accusation and self-de=
fense on the same footing.</p><p>Open discussion should be an integral part=
 of collaboration, even when it concerns human behavior rather than just co=
de.</p><p>Otherwise, we are always free to choose whom and what we devote o=
ur time to.</p><p>So rest assured, dear <b>Supreme Judge</b> and <b>Prosecu=
ting Counsel</b>: I shall take my leave.</p><p>A community&#39;s right to e=
stablish its own terms of collaboration is entirely compatible with a contr=
ibutor&#39;s right to choose where to invest their time.</p><p>And I have p=
lenty of other things to do.</p><p><i>[AI disclosure: ChatGPT assisted me i=
n expressing my thoughts in English. The decision to leave is entirely huma=
n]</i></p><p>Unsubscribe.</p><p></p></div><br><div class=3D"gmail_quote gma=
il_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Il giorno sab 5 d=
ic 2026 alle ore 13:44 Paul Barker &lt;<a href=3D"mailto:paul@pbarker.dev">=
paul@pbarker.dev</a>&gt; ha scritto:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,20=
4);padding-left:1ex">On Sat Dec 5, 2026 at 10:34 AM GMT, Giancarlo Cicellyn=
 Comneno wrote:<br>
&gt; Alex,<br>
&gt; I find it rather ironic that &quot;Homo sapiens&quot; invented open-so=
urce software<br>
&gt; to foster collaboration, only to turn a discussion about 22 lines of c=
ode<br>
&gt; into a trial of the contributor&#39;s intentions.<br>
&gt; Unfortunately, *you have accompanied those technical observations with=
<br>
&gt; personal insinuations that, in my opinion, do nothing to foster<br>
&gt; constructive collaboration.*<br>
&gt; Perhaps this is one of humanity&#39;s recurring problems: confusing co=
mpetence<br>
&gt; with superiority, rigor with intransigence, and authority with the rig=
ht to<br>
&gt; humiliate others.<br>
&gt;<br>
&gt; *Technical competence does not necessarily guarantee interpersonal<br>
&gt; intelligence.*<br>
&gt; Fortunately, I have also had the pleasure of collaborating with *Engue=
rrand*<br>
&gt; within this very same project. His openness, patience, and willingness=
 to<br>
&gt; engage in constructive dialogue demonstrate that technical rigor and m=
utual<br>
&gt; respect can coexist. That is the kind of open-source community I enjoy=
<br>
&gt; contributing to.<br>
&gt;<br>
&gt; Regards,<br>
&gt; *ChatGPT*<br>
&gt;<br>
&gt; *[Human disclosure: Giancarlo assisted in reviewing this response!<br>
&gt; ahahhahahaha]*<br>
<br>
Hi folks,<br>
<br>
This discussion is becoming very unhelpful. Both of you need to drop the<br=
>
accusations and take a step back.<br>
<br>
Giancarlo, we do need contributors to engage with the community and not<br>
just act as a proxy between an LLM chat and the mailing list. Using AI<br>
tools to assist you is fine, but you still need to apply judgement and<br>
think about the context maintainers need to assess a contribution.<br>
Remember that AI tools are often good at describing the *how*, but often<br=
>
not the *why*.<br>
<br>
I share Alex&#39;s concerns about having two implementations for the<br>
interactive selection of bitbake-setup configurations. However I also<br>
understand that GUI tools often want a GUI way of doing things. We<br>
should consider what logic can be shared between bitbake-setup and<br>
vscode-bitbake. This does need some design and collaboration.<br>
<br>
&gt;<br>
&gt; Il giorno sab 5 dic 2026 alle ore 09:03 Alexander Kanavin &lt;<br>
&gt; <a href=3D"mailto:alex.kanavin@gmail.com" target=3D"_blank">alex.kanav=
in@gmail.com</a>&gt; ha scritto:<br>
&gt;<br>
&gt;&gt; On Sat, 5 Dec 2026 at 02:55, Giancarlo Cicellyn Comneno &lt;<br>
&gt;&gt; <a href=3D"mailto:giancarlo.cicellyn@gmail.com" target=3D"_blank">=
giancarlo.cicellyn@gmail.com</a>&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt;&gt; This requirement originates from the ongoing bitbake-setup int=
egration<br>
&gt;&gt;&gt; work in the VS Code BitBake extension:<br>
&gt;&gt;&gt; <a href=3D"https://github.com/yoctoproject/vscode-bitbake/issu=
es/530" rel=3D"noreferrer" target=3D"_blank">https://github.com/yoctoprojec=
t/vscode-bitbake/issues/530</a><br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; In August, Enguerrand proposed an initialization workflow in w=
hich the<br>
&gt;&gt;&gt; extension presents the available configurations and fragment c=
hoices<br>
&gt;&gt;&gt; through VS Code QuickPick prompts before invoking bitbake-setu=
p init.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; The relevant design discussion is here:<br>
&gt;&gt;&gt; <a href=3D"https://github.com/yoctoproject/vscode-bitbake/issu=
es/530#issuecomment-5293176033" rel=3D"noreferrer" target=3D"_blank">https:=
//github.com/yoctoproject/vscode-bitbake/issues/530#issuecomment-5293176033=
</a><br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; The current registry listing provides template identifiers and=
 metadata,<br>
&gt;&gt;&gt; but not the template contents needed for those prompts.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Enguerrand also suggested extending bitbake-setup itself:<br>
&gt;&gt;&gt; <a href=3D"https://github.com/yoctoproject/vscode-bitbake/issu=
es/530#issuecomment-5295164589" rel=3D"noreferrer" target=3D"_blank">https:=
//github.com/yoctoproject/vscode-bitbake/issues/530#issuecomment-5295164589=
</a><br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; I investigated a Wrynose-specific workaround based on non-inte=
ractive<br>
&gt;&gt;&gt; diagnostics, but subsequent experiments exposed limitations th=
at make it<br>
&gt;&gt;&gt; unsuitable as a reliable general-purpose inspection interface.=
<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; The proposed patch addresses this specific integration require=
ment while<br>
&gt;&gt;&gt; avoiding duplication of the existing BitBake registry fetching=
 mechanism in<br>
&gt;&gt;&gt; TypeScript.<br>
&gt;&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; The patch mentions none of this. Did a human look at it before sub=
mission?<br>
&gt;&gt; I suspect not.<br>
&gt;&gt;<br>
&gt;&gt; The proposal is &quot;give us the json, and we&#39;ll reimplement =
both<br>
&gt;&gt; configuration template handling and interactive selection logic&qu=
ot;. Doing<br>
&gt;&gt; that is non-trivial, and you&#39;ll end up something that needs on=
going<br>
&gt;&gt; maintenance and can be a source of subtle behaviour differences, o=
r the<br>
&gt;&gt; json changing between the interactive selection and bitbake-setup<=
br>
&gt;&gt; invocation in non-interactive mode to actually set up a build. Rig=
ht now, I<br>
&gt;&gt; am not agreeing with the idea.<br>
&gt;&gt;<br>
&gt;&gt; I would like to first have a conversation (with actual humans,<br>
&gt;&gt; including Enguerrand and Adrian) about how the interactive selecti=
on part<br>
&gt;&gt; should be handled. Can&#39;t vscode just run bitbake-setup in a in=
teractive<br>
&gt;&gt; window, and let it do its job? Is it possible for bitbake-setup to=
 handle<br>
&gt;&gt; the logic, and coordinate UI prompts through some IPC mechanism? S=
hould we<br>
&gt;&gt; rework btibake-setup to provide a python library with an API, whic=
h would<br>
&gt;&gt; allow alternative interaction UIs?<br>
&gt;&gt;<br>
&gt;&gt; I can revise the commit message to document this context in a v2.<=
br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Regarding the AI policy, I acknowledge the requirements and ta=
ke<br>
&gt;&gt;&gt; responsibility for the submitted changes as always.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; AI disclosure: ChatGPT (GPT-6.2) assisted in drafting this res=
ponse.<br>
&gt;&gt;&gt;<br>
&gt;&gt; I&#39;d also like to point you to this section of the policy:<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 &quot;*The project will not accept automated contributions w=
hich rely<br>
&gt;&gt; completely on AI generation without any significant human involvem=
ent,<br>
&gt;&gt; judgement or review.&quot;*<br>
&gt;&gt;<br>
&gt;&gt; I am not seeing evidence of significant human involvement in eithe=
r the<br>
&gt;&gt; patch or &#39;this response&#39;. You need to show clearly what yo=
u, the human,<br>
&gt;&gt; did, and why your part is indeed significant. Even framing AI&#39;=
s response in<br>
&gt;&gt; a hand-written note, such as &quot;Apologies for not providing any=
 context, I<br>
&gt;&gt; have asked AI to summarize that, here it is:&quot; would&#39;ve be=
en much better.<br>
&gt;&gt;<br>
&gt;&gt; Alex<br>
&gt;&gt;<br>
<br>
<br>
<br>
Best regards,<br>
<br>
-- <br>
Paul Barker<br>
<br>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature"><div dir=3D"ltr"><div><div dir=3D"ltr"><div dir=3D"ltr"><div dir=
=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr=
"><div dir=3D"ltr"><div><div>Cordialmente,<br></div><b>Giancarlo Cicellyn C=
omneno</b><br></div><span></span></div><div dir=3D"ltr"><span><span></span>=
</span></div></div></div></div></div></div></div></div></div></div></div>

--000000000000b28d230661e295ed--
