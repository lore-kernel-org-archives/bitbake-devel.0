Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3948.1796466854556408293
 for <bitbake-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 02:34:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hI0QX2Cp;
 spf=pass (domain: gmail.com, ip: 209.85.161.50, mailfrom: giancarlo.cicellyn@gmail.com)
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71b30ed75a1so990801eaf.0
        for <bitbake-devel@lists.openembedded.org>; Sat, 05 Dec 2026 02:34:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796466854; cv=none;
        d=google.com; s=arc-20260327;
        b=eDjaYotNnJS9GXTLGnaIsC36zHLYxR9b3QfFDMLYQ9b8B79ysGcTqlMdpLXd0eCKxM
         ZmWvmcBAlbsuX+qFox40T1+77PG9ozAb99jasnd85fxC49ZbsmBdPA7jrI/Ov6d/Lc1J
         1Ri1C2+8F0N1d+Lt5PCCMCkOJrhYAjUUL3KE4BzSwCODyX6Qcs8ry3U64KxyxiGZm0sM
         BmYGiAPA4I3eHD6giVJh6v3HH0zBCvBp4KHvn8f8o35g8AYNxyUewoIvMKbOlUGTrPfe
         U6DccLoVdZRatWHRZyUSvFUpFYqR2H93AIjkj2y7RvlsaTLOBMd5xfQCxhoshRSL6YHN
         A8Gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2sYWWfLeZf1UCqA3f0eL/H+A2FeMJq6qu/Uh7bJOlfI=;
        fh=dGhMZmBQcdDlInfqMh/AGf4gkCSnr037ETBnNt2bW84=;
        b=dHn00/Yl91P5aLku9FO6kyoCMy0ERXQkn3lcV9zjHdSy0cNu1nhhA3EbK8e0l4gNSq
         oTDPC30LsmPzZ0QCze2OZMVDuISVuNpINw0aBnsFJoCuvShkfE0Moo90L5XVoLRDTTlm
         jV4IaphBGum9jy3+H0wJP0aGaRNJcQkJoaXprKjuI32C5EtMeyxDvfem7i9lmLdBCgjr
         3JxPJteLLhIuDmjje0OjhLJk0us0N2E9znBLtcuijRr6xrcbAtLw+8uTIw4JuuFxksY7
         iDqnUMdfxfZ61u1LmY4cW2ivbmo+ImbdVNbrA0mehtbeuDzuEb2y5t9lxzjf7nly8Cz0
         ZZ+A==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796466854; x=1797071654; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2sYWWfLeZf1UCqA3f0eL/H+A2FeMJq6qu/Uh7bJOlfI=;
        b=hI0QX2CpW2cAtrRUJh6wqtUogMXtI18GliV4pC1pBsIaF+TZNgLHlfuvSUcsSQoOd4
         c+nrz9x1qj8p3gBvOwmO5Qc0A56dy4MyCr11HZu1jDP19xJaKp9RrSQyy39ARY631xH4
         NvKeRr6utAXyQz+6wVETp4ovgNBM4RX/vS0n1vlGHb87U4ET4xsqSdLLnyjjEBKPDxO6
         lNgyG+adTK2Yr955KjRH2zrfogY1gET7mch2+zHTHpw/Fd7vmM2YfIFxuqG6F+gWAVTa
         4SoYtYjxUAqkXfxpVSW1tQzrBfUG2D8Cbnr+pFckBtFYGwSoKGtCeR8JTnXYdWnTYULt
         R8BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796466854; x=1797071654;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2sYWWfLeZf1UCqA3f0eL/H+A2FeMJq6qu/Uh7bJOlfI=;
        b=TOfiy1s08L0AG+02SpDaNLD+9jNKVEJkCDyD51WUyd1DbZ394SahKivGesVdN2e/OW
         cIwfKyouO8Nvk443MMZODGIUY06JvUg+zfnfd6ZrMmkddTB/5u2u38T6qLQ2KvXZHVvr
         sexiRQ3Z0zcOlJr5Af/OQtsJD0TcKjI2uJsnrOp5UcLqTa48B8M/+LgknqPawODp79vE
         2/Tro+B+s56XnnTzs+JwZF5LVJsDKZGcscQtOQuCP/Nh6UB0u5s+gyo0iym6+qn8UsPV
         ayQ9OwDJP6ZaUOBpwNiSwPiiSya64dkir08J2HE1PJA9WFkHuGrFb1Js6xDGX0RU0Pu2
         zXHw==
X-Gm-Message-State: APuU4Z9PLnSsV6JrIzGl4YVg7Z7cu4WbvC/H7b3qxQShCZHY40pKYVRw
	OQg3nlWCUyARB3ygAEgApkiS22Ne9hSzcnr/XvxtO571WUbU3dmFDZkjniji5cTDaO4dGIYu1Y1
	AVrpuYYrfafPwISH/k8kM/bUGU+KAL4s=
X-Gm-Gg: AZFdTZeRshZ6ZTm7X2FzjH9dThrfAsX4A1eFN4t4X0tt43wLcQgDeEiQ2k93GjlFHoP
	ntxUKCyYRgRe2oE+OlYDkuP6Ns2aC4AS3gUlvX2Yk59svWQf6PPJPsPz1mfcg0LC1oy26GgWclB
	7824UXVhFn/FoSjCaL1FjjGvwgSe7OPoDFfhVsId7NBeCOxCpIMMrKAjoJZ03AuJ5wWK9HXssWv
	polgXID2l8TjSz/t1FoqdI4m8f+BXqmGPfDadax4q5VJQT9+4/gJpmlFEeErR+nDlmZGvhcDF4C
	l6gV802pVXORKqiejtM4KHQY8xfYjDQAXiA8Q5VYsCHoa5BD9OgPj1G/IZQZZ/KCAlQFzpp2wjG
	hVNtPWJd9xvO6m2Q/bUX5a0lTo82iDga7CkfnRXpkHUFBhUsOPBFzk3sbCX02vCbCVOWTsmY7p/
	ggM8/Pij2OAmcH/53TbAZp2QWB9h92y9VAGR2neWH3TDzPsmQZTm+soqSRgUk8xpqWJNIGbn075
	Ub3yEAqsYdyhDB8Rz+tHe5/KEK+G9LeQgAllnLGYydjwWJT/eYZA5Gg
X-Received: by 2002:a05:6820:1ca9:b0:6da:3a3b:5270 with SMTP id
 006d021491bc7-71bf21ac25amr4887372eaf.61.1796466853730; Sat, 05 Dec 2026
 02:34:13 -0800 (PST)
MIME-Version: 1.0
References: <20261204230358.533865-1-giancarlo.cicellyn@gmail.com>
 <CANNYZj8ncPv67fDKTS2D9dPbkeX+o=CMut6yK6Y7GQiddevUZQ@mail.gmail.com>
 <CAK46CgQ_07hj7-_Rj75nitt7msFpf1ubK0G4gvs7v83+nR4P=w@mail.gmail.com> <CANNYZj-C0=YGSfSLZTD5fGRh42bab3RzN9+EeAPqsDNjqWPrdQ@mail.gmail.com>
In-Reply-To: <CANNYZj-C0=YGSfSLZTD5fGRh42bab3RzN9+EeAPqsDNjqWPrdQ@mail.gmail.com>
From: Giancarlo Cicellyn Comneno <giancarlo.cicellyn@gmail.com>
Date: Sat, 5 Dec 2026 11:34:02 +0100
X-Gm-Features: Aa3M54o8B0bki4kPcrWylR1nkdUrvglgsCeyM-fxIWPEjYI3buc83svfD6-J0hE
Message-ID: <CAK46CgQNAF+FYAX6EoiAx-z0Fdo0M2Ff8C8M0qiF-09iXBHvOw@mail.gmail.com>
Subject: Re: [bitbake-devel] [PATCH] bitbake-setup: support exporting
 configuration templates as JSON
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: bitbake-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000aade080661e0889e"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sat, 05 Dec 2026 10:34:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20536

--000000000000aade080661e0889e
Content-Type: text/plain; charset="UTF-8"

Alex,
I find it rather ironic that "Homo sapiens" invented open-source software
to foster collaboration, only to turn a discussion about 22 lines of code
into a trial of the contributor's intentions.
Unfortunately, *you have accompanied those technical observations with
personal insinuations that, in my opinion, do nothing to foster
constructive collaboration.*
Perhaps this is one of humanity's recurring problems: confusing competence
with superiority, rigor with intransigence, and authority with the right to
humiliate others.

*Technical competence does not necessarily guarantee interpersonal
intelligence.*
Fortunately, I have also had the pleasure of collaborating with *Enguerrand*
within this very same project. His openness, patience, and willingness to
engage in constructive dialogue demonstrate that technical rigor and mutual
respect can coexist. That is the kind of open-source community I enjoy
contributing to.

Regards,
*ChatGPT*

*[Human disclosure: Giancarlo assisted in reviewing this response!
ahahhahahaha]*

Il giorno sab 5 dic 2026 alle ore 09:03 Alexander Kanavin <
alex.kanavin@gmail.com> ha scritto:

> On Sat, 5 Dec 2026 at 02:55, Giancarlo Cicellyn Comneno <
> giancarlo.cicellyn@gmail.com> wrote:
>
>> This requirement originates from the ongoing bitbake-setup integration
>> work in the VS Code BitBake extension:
>> https://github.com/yoctoproject/vscode-bitbake/issues/530
>>
>> In August, Enguerrand proposed an initialization workflow in which the
>> extension presents the available configurations and fragment choices
>> through VS Code QuickPick prompts before invoking bitbake-setup init.
>>
>> The relevant design discussion is here:
>> https://github.com/yoctoproject/vscode-bitbake/issues/530#issuecomment-5293176033
>>
>> The current registry listing provides template identifiers and metadata,
>> but not the template contents needed for those prompts.
>>
>> Enguerrand also suggested extending bitbake-setup itself:
>> https://github.com/yoctoproject/vscode-bitbake/issues/530#issuecomment-5295164589
>>
>> I investigated a Wrynose-specific workaround based on non-interactive
>> diagnostics, but subsequent experiments exposed limitations that make it
>> unsuitable as a reliable general-purpose inspection interface.
>>
>> The proposed patch addresses this specific integration requirement while
>> avoiding duplication of the existing BitBake registry fetching mechanism in
>> TypeScript.
>>
>
> The patch mentions none of this. Did a human look at it before submission?
> I suspect not.
>
> The proposal is "give us the json, and we'll reimplement both
> configuration template handling and interactive selection logic". Doing
> that is non-trivial, and you'll end up something that needs ongoing
> maintenance and can be a source of subtle behaviour differences, or the
> json changing between the interactive selection and bitbake-setup
> invocation in non-interactive mode to actually set up a build. Right now, I
> am not agreeing with the idea.
>
> I would like to first have a conversation (with actual humans,
> including Enguerrand and Adrian) about how the interactive selection part
> should be handled. Can't vscode just run bitbake-setup in a interactive
> window, and let it do its job? Is it possible for bitbake-setup to handle
> the logic, and coordinate UI prompts through some IPC mechanism? Should we
> rework btibake-setup to provide a python library with an API, which would
> allow alternative interaction UIs?
>
> I can revise the commit message to document this context in a v2.
>>
>> Regarding the AI policy, I acknowledge the requirements and take
>> responsibility for the submitted changes as always.
>>
>> AI disclosure: ChatGPT (GPT-6.2) assisted in drafting this response.
>>
> I'd also like to point you to this section of the policy:
>
>  "*The project will not accept automated contributions which rely
> completely on AI generation without any significant human involvement,
> judgement or review."*
>
> I am not seeing evidence of significant human involvement in either the
> patch or 'this response'. You need to show clearly what you, the human,
> did, and why your part is indeed significant. Even framing AI's response in
> a hand-written note, such as "Apologies for not providing any context, I
> have asked AI to summarize that, here it is:" would've been much better.
>
> Alex
>


-- 
Cordialmente,
*Giancarlo Cicellyn Comneno*

--000000000000aade080661e0889e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Alex,<br>I find it rather ironic that &quot;Homo sapiens&q=
uot; invented open-source software to foster collaboration, only to turn a =
discussion about 22 lines of code into a trial of the contributor&#39;s int=
entions.<br>Unfortunately, <u>you have accompanied those technical observat=
ions with personal insinuations that, in my opinion, do nothing to foster c=
onstructive collaboration.</u><br>Perhaps this is one of humanity&#39;s rec=
urring problems: confusing competence with superiority, rigor with intransi=
gence, and authority with the right to humiliate others.<br><b>Technical co=
mpetence does not necessarily guarantee interpersonal intelligence.<br></b>=
<br>Fortunately, I have also had the pleasure of collaborating with <b><i>E=
nguerrand</i></b> within this very same project. His openness, patience, an=
d willingness to engage in constructive dialogue demonstrate that technical=
 rigor and mutual respect can coexist. That is the kind of open-source comm=
unity I enjoy contributing to.<br><br>Regards,<br><b>ChatGPT</b><br><br><i>=
[Human disclosure: Giancarlo assisted in reviewing this response! ahahhahah=
aha]</i><br></div><br><div class=3D"gmail_quote gmail_quote_container"><div=
 dir=3D"ltr" class=3D"gmail_attr">Il giorno sab 5 dic 2026 alle ore 09:03 A=
lexander Kanavin &lt;<a href=3D"mailto:alex.kanavin@gmail.com">alex.kanavin=
@gmail.com</a>&gt; ha scritto:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pad=
ding-left:1ex"><div dir=3D"ltr"><div class=3D"gmail_quote"><div dir=3D"ltr"=
 class=3D"gmail_attr">On Sat, 5 Dec 2026 at 02:55, Giancarlo Cicellyn Comne=
no &lt;<a href=3D"mailto:giancarlo.cicellyn@gmail.com" target=3D"_blank">gi=
ancarlo.cicellyn@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gma=
il_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,2=
04,204);padding-left:1ex"><div dir=3D"ltr"><p>This requirement originates f=
rom the ongoing bitbake-setup integration work in the VS Code BitBake exten=
sion:=C2=A0<a href=3D"https://github.com/yoctoproject/vscode-bitbake/issues=
/530" style=3D"background-color:transparent" target=3D"_blank">https://gith=
ub.com/yoctoproject/vscode-bitbake/issues/530</a></p><p>In August, Enguerra=
nd proposed an initialization workflow in which the extension presents the =
available configurations and fragment choices through VS Code QuickPick pro=
mpts before invoking bitbake-setup init.</p><p>The relevant design discussi=
on is here:=C2=A0<a href=3D"https://github.com/yoctoproject/vscode-bitbake/=
issues/530#issuecomment-5293176033" style=3D"background-color:transparent" =
target=3D"_blank">https://github.com/yoctoproject/vscode-bitbake/issues/530=
#issuecomment-5293176033</a></p><p>The current registry listing provides te=
mplate identifiers and metadata, but not the template contents needed for t=
hose prompts.</p><p>Enguerrand also suggested extending bitbake-setup itsel=
f:=C2=A0<a href=3D"https://github.com/yoctoproject/vscode-bitbake/issues/53=
0#issuecomment-5295164589" style=3D"background-color:transparent" target=3D=
"_blank">https://github.com/yoctoproject/vscode-bitbake/issues/530#issuecom=
ment-5295164589</a></p><p>I investigated a Wrynose-specific workaround base=
d on non-interactive diagnostics, but subsequent experiments exposed limita=
tions that make it unsuitable as a reliable general-purpose inspection inte=
rface.</p><p>The proposed patch addresses this specific integration require=
ment while avoiding duplication of the existing BitBake registry fetching m=
echanism in TypeScript.</p></div></blockquote><div><br></div><div>The patch=
 mentions none of this. Did a human look at it before submission? I suspect=
 not.</div><div><br></div><div><div>The proposal is &quot;give us the json,=
 and we&#39;ll reimplement both configuration template handling and interac=
tive selection logic&quot;. Doing that is non-trivial, and you&#39;ll end u=
p something that needs ongoing maintenance and can be a source of subtle be=
haviour differences, or the json changing between the interactive selection=
 and bitbake-setup invocation in non-interactive mode to actually set up a =
build. Right now, I am not agreeing with the idea.</div><br></div><div>I wo=
uld like to first have a conversation (with actual humans, including=C2=A0E=
nguerrand and Adrian) about how the interactive selection part should be ha=
ndled. Can&#39;t vscode just run bitbake-setup in a interactive window, and=
 let it do its job? Is it possible for bitbake-setup to handle the logic, a=
nd coordinate UI prompts through some IPC mechanism? Should we rework btiba=
ke-setup to provide a python library with an API, which would allow alterna=
tive interaction UIs?</div><div><br></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);p=
adding-left:1ex"><div dir=3D"ltr"><p>I can revise the commit message to doc=
ument this context in a v2.</p><p>Regarding the AI policy, I acknowledge th=
e requirements and take responsibility for the submitted changes as always.=
</p><p>AI disclosure: ChatGPT (GPT-6.2) assisted in drafting this response.=
</p></div></blockquote><div>I&#39;d also like to point you to this section =
of the policy:</div><div><br></div><div>=C2=A0&quot;<strong>The project wil=
l not accept automated contributions which rely
completely on AI generation without any significant human involvement,
judgement or review.&quot;</strong></div><div><strong><br></strong></div><d=
iv>I am not seeing evidence of significant human involvement in either the =
patch or &#39;this response&#39;. You need to show clearly what you, the hu=
man, did, and why your part is indeed significant. Even framing AI&#39;s re=
sponse in a hand-written note, such as &quot;Apologies for not providing an=
y context, I have asked AI to summarize that, here it is:&quot; would&#39;v=
e been much better.</div><div><br></div><div>Alex</div></div></div>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature"><div dir=3D"ltr"><div><div dir=3D"ltr"><div dir=3D"ltr"><div dir=
=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr=
"><div dir=3D"ltr"><div><div>Cordialmente,<br></div><b>Giancarlo Cicellyn C=
omneno</b><br></div><span></span></div><div dir=3D"ltr"><span><span></span>=
</span></div></div></div></div></div></div></div></div></div></div></div>

--000000000000aade080661e0889e--
