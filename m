Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6914.1796435706178974531
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 17:55:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gWIznpvX;
 spf=pass (domain: gmail.com, ip: 209.85.167.172, mailfrom: giancarlo.cicellyn@gmail.com)
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4e4a4d77e5bso1882952b6e.0
        for <bitbake-devel@lists.openembedded.org>; Fri, 04 Dec 2026 17:55:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796435705; cv=none;
        d=google.com; s=arc-20260327;
        b=boQQylQsW6SYRDJkXViB05Q/HUA7NNy+bIgx9PRAgopRXoZoud5VyVHQyR05rPZpMI
         bC+E/aD7cb3tI/VYlxDh6PgzGVeBBeJtQlAl1I+c8qiy+oOKxVXiIIpgVzPbfFqCxxJb
         4n4hwt4gDNHjgh+vZCHwJ8qnrR8g/N0K+Jyr9deqfP9QvBNiQJ+FD4CLgk4zBC4ndEKk
         YHctk5vB611hQd4qLuaupKVasS75xnOCbnV5vs2r85WxMVWk3CYo5BFwHKd+rpfPT4sA
         7+unwbVcjnviOrZF8PsJbpPQex8Rd5udACrvt2MfkgOIFIweN9gDAYdzL8usJd0ZAgXT
         v2gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=T9YxT3zczAbE7Slkr2MwE79zPGQEJj7XY6LOQWY/DrU=;
        fh=mIP7MXK4dhSZuDAZjDJnGIWFnNfUJ9dnu1kHaC6kGpk=;
        b=TY38gE0879KnA2ZqIHHMzXCzxrZUNth82gGvQrXg9jnse/x/4owfuaAwOYcRhAuyDI
         wpDQT6RbjA/JdDHKiFAAKi7wA7JOda2LCt4Q8TbK1IwmRAd1TAD7k+N5RcHxXbyfBRf0
         3fzs7gtiepDNkI4pYqoQyMUyUI0qbuSoZCveF3qDpQpFmX92HA9Y8LavZ04Lbn0UWya3
         1WZEHk8BsONYX5XQATSH0vkpi+YedaicH4S8IGgZW0Ttjj54RhL5UaRfJqqf8JARkQxs
         IBSu7yJTilaUcr2qD4plSavde8zy0EgIZoWhk3kzm67IH1degTdZcK2t2gX+SGHpg6HO
         heFg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796435705; x=1797040505; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T9YxT3zczAbE7Slkr2MwE79zPGQEJj7XY6LOQWY/DrU=;
        b=gWIznpvXE6HNOYgGcPhnNykYkdvwxUqvtkfYo8Bd+fu5Q8ciCBAgFASlxQ325JkEU1
         NIcWt8NFSAMYff3O47nn+LjSiEFMFh91a4xPRvTeMJVQ3tyFcUPoMLumWbIUIr8BmY4c
         HElhLmsuf9XCmf4O2NdvthzANsaWqlAq7UpaKlxQisfzYa+D+iokoiyMsDdKiiB47eu5
         tRpTHJIAUsToUDqUeHSTLlQpJtl97i7XNy1qjUMQhCABrg0Of2v5htqtA1K6PInSLsKK
         dyqK30shANPwFxSz4allGA/XNCnSZ3LaTkcBCkIj0v1gEQmp6+mcxkvcjWnazatm0zEU
         2jsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796435705; x=1797040505;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T9YxT3zczAbE7Slkr2MwE79zPGQEJj7XY6LOQWY/DrU=;
        b=YeaiF9oyuh76SDiGi0ASGonsVyfRCnvS1egVueeqs6LZwH7Qq9iYrVxAq9wCu66kwt
         xOvw7pAgfKrTINIuQP2Vi90JWYlJt91aHhUhPWxbSYS/vwDuP1myFQAxCpavDck7rQS/
         oMNBsLOYrAUbIGOf180npeOHOk7o9EP0RsGHJFQ2NC5EspfMF8X+Kcv6nw3nvvtIrq/I
         TjkCj0nLhCgaeGqfRvTvKPDCMnC2p+InvdalwwmlnD+LnhuYE52Otj0nR69K6AxZSVmr
         Fcg96N7uaHsdPKiLchwXcsXnH5VIWbL+GgBv2nCeb2zwph4xAS36HF5IXT512mG7MGcN
         7qYQ==
X-Gm-Message-State: APuU4Z+qe0lNGd46WjQ8L2BOnh7x7z70mK/WgXTYBY1OBppmL9JNivoC
	CyQriYz0aItrErKElZMEsS14IhRwXFrElY9vSLZxKBVA6tmeXe9RhGecUAWzlBIQAdb+id44WK1
	lp+9VCw3f4klWFWi94mZETiUWTwuDi0w=
X-Gm-Gg: AZFdTZe6j3RQ/Wtrk5KJS8XG9KPESNO/1gpSpLxw6+5oKXRur7O1aCYbNvhk+lQBiMu
	H9TUnto5S5q5jrJAwdyzxM0fovqK6se3B0RIn2R/GjZRePd1g9WKFjJD+U9V59hQF/9pQHpz/6+
	S+96NdfBAIuASU06MVVk8mwhZjwJccQwFiHUzj+AaFCY+OmnEMwRsBFT91fayhXlLG3kXda2yKM
	b5UjxeM11VxJ3K/leA7BTmNDcVBVKb8KqR0wf6tITSBR6yFDDXBXaeeWtPE9VtTsUQyQ9Uk5CWb
	6njQ9zdSs8jhenMFvRYAA1/n1lAPF4K7y5eX08twpsHzItqcG0rg05Ha+yFoqWAE/YYA/VjsGRl
	Qa04lstD11YOIrNm8HdSE+K0ck/UnzYl5+YdjXoIrv2xjBKTXl1hxjPFnNxibILDqBtsb8ZK4/3
	d5Wk+Hp4KreiAE3ZbV5etrcza1n6Ggo0XnMAP3oqbLIaMHE0kqxi3nrvtpVvruFFqqCkTfis3od
	wTEUafA3Ym4hQlT4Vb8ywPTbBZxV7u56nAXV0rWqP+mj6c+BUei6rRj3A==
X-Received: by 2002:a05:6820:2227:b0:71b:cfe9:5ec with SMTP id
 006d021491bc7-71bf20616c8mr2861927eaf.27.1796435705247; Fri, 04 Dec 2026
 17:55:05 -0800 (PST)
MIME-Version: 1.0
References: <20261204230358.533865-1-giancarlo.cicellyn@gmail.com> <CANNYZj8ncPv67fDKTS2D9dPbkeX+o=CMut6yK6Y7GQiddevUZQ@mail.gmail.com>
In-Reply-To: <CANNYZj8ncPv67fDKTS2D9dPbkeX+o=CMut6yK6Y7GQiddevUZQ@mail.gmail.com>
From: Giancarlo Cicellyn Comneno <giancarlo.cicellyn@gmail.com>
Date: Sat, 5 Dec 2026 02:54:54 +0100
X-Gm-Features: Aa3M54rL9aMU-vfTLoLQY1oj_7kws_j5vxxeTNGKuQZAl6NHAFLYxAoVFPmEwkQ
Message-ID: <CAK46CgQ_07hj7-_Rj75nitt7msFpf1ubK0G4gvs7v83+nR4P=w@mail.gmail.com>
Subject: Re: [bitbake-devel] [PATCH] bitbake-setup: support exporting
 configuration templates as JSON
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: bitbake-devel@lists.openembedded.org, 
	Richard Purdie <richard.purdie@linuxfoundation.org>, Paul Barker <paul@pbarker.dev>
Content-Type: multipart/alternative; boundary="00000000000012bd390661d94813"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sat, 05 Dec 2026 01:55:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20534

--00000000000012bd390661d94813
Content-Type: text/plain; charset="UTF-8"

This requirement originates from the ongoing bitbake-setup integration work
in the VS Code BitBake extension:
https://github.com/yoctoproject/vscode-bitbake/issues/530

In August, Enguerrand proposed an initialization workflow in which the
extension presents the available configurations and fragment choices
through VS Code QuickPick prompts before invoking bitbake-setup init.

The relevant design discussion is here:
https://github.com/yoctoproject/vscode-bitbake/issues/530#issuecomment-5293176033

The current registry listing provides template identifiers and metadata,
but not the template contents needed for those prompts.

Enguerrand also suggested extending bitbake-setup itself:
https://github.com/yoctoproject/vscode-bitbake/issues/530#issuecomment-5295164589

I investigated a Wrynose-specific workaround based on non-interactive
diagnostics, but subsequent experiments exposed limitations that make it
unsuitable as a reliable general-purpose inspection interface.

The proposed patch addresses this specific integration requirement while
avoiding duplication of the existing BitBake registry fetching mechanism in
TypeScript.

I can revise the commit message to document this context in a v2.

Regarding the AI policy, I acknowledge the requirements and take
responsibility for the submitted changes as always.

AI disclosure: ChatGPT (GPT-6.2) assisted in drafting this response.

Regards,
Giancarlo

Il giorno sab 5 dic 2026 alle ore 00:18 Alexander Kanavin <
alex.kanavin@gmail.com> ha scritto:

> On Sat, 5 Dec 2026 at 00:04, Giancarlo Cicellyn Comneno via bitbake-devel
> <giancarlo.cicellyn=gmail.com@lists.openembedded.org> wrote:
>
>> The list command can export registry metadata as JSON, but does not
>> provide the contents of an individual configuration template. External
>> tools therefore cannot inspect its configuration and fragment choices
>> without initializing a setup or duplicating registry fetching logic.
>>
>
> This seems like another one of those submissions where AI both invented
> the problem, and made a solution for it. You need to justify the patch with
> more detailed, specific use cases than the above.
>
> I'd also note that Yocto project now does have AI policy, and it requires
> strict disclosure of AI generated responses in mailing lists, so you can't
> anymore ask your AI to carry the conversation, and hope that no one notices.
>
> Alex
>


-- 
Cordialmente,
*Giancarlo Cicellyn Comneno*

--00000000000012bd390661d94813
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p>This requirement originates from the ongoing bitbake-se=
tup integration work in the VS Code BitBake extension:=C2=A0<a href=3D"http=
s://github.com/yoctoproject/vscode-bitbake/issues/530" style=3D"background-=
color:transparent">https://github.com/yoctoproject/vscode-bitbake/issues/53=
0</a></p><p>In August, Enguerrand proposed an initialization workflow in wh=
ich the extension presents the available configurations and fragment choice=
s through VS Code QuickPick prompts before invoking bitbake-setup init.</p>=
<p>The relevant design discussion is here:=C2=A0<a href=3D"https://github.c=
om/yoctoproject/vscode-bitbake/issues/530#issuecomment-5293176033" style=3D=
"background-color:transparent">https://github.com/yoctoproject/vscode-bitba=
ke/issues/530#issuecomment-5293176033</a></p><p>The current registry listin=
g provides template identifiers and metadata, but not the template contents=
 needed for those prompts.</p><p>Enguerrand also suggested extending bitbak=
e-setup itself:=C2=A0<a href=3D"https://github.com/yoctoproject/vscode-bitb=
ake/issues/530#issuecomment-5295164589" style=3D"background-color:transpare=
nt">https://github.com/yoctoproject/vscode-bitbake/issues/530#issuecomment-=
5295164589</a></p><p>I investigated a Wrynose-specific workaround based on =
non-interactive diagnostics, but subsequent experiments exposed limitations=
 that make it unsuitable as a reliable general-purpose inspection interface=
.</p><p>The proposed patch addresses this specific integration requirement =
while avoiding duplication of the existing BitBake registry fetching mechan=
ism in TypeScript.</p><p>I can revise the commit message to document this c=
ontext in a v2.</p><p>Regarding the AI policy, I acknowledge the requiremen=
ts and take responsibility for the submitted changes as always.</p><p>AI di=
sclosure: ChatGPT (GPT-6.2) assisted in drafting this response.</p><p>Regar=
ds,<br>Giancarlo</p></div><br><div class=3D"gmail_quote gmail_quote_contain=
er"><div dir=3D"ltr" class=3D"gmail_attr">Il giorno sab 5 dic 2026 alle ore=
 00:18 Alexander Kanavin &lt;<a href=3D"mailto:alex.kanavin@gmail.com">alex=
.kanavin@gmail.com</a>&gt; ha scritto:<br></div><blockquote class=3D"gmail_=
quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,=
204);padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr">O=
n Sat, 5 Dec 2026 at 00:04, Giancarlo Cicellyn Comneno via bitbake-devel &l=
t;giancarlo.cicellyn=3D<a href=3D"mailto:gmail.com@lists.openembedded.org" =
target=3D"_blank">gmail.com@lists.openembedded.org</a>&gt; wrote:</div><div=
 class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0p=
x 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Th=
e list command can export registry metadata as JSON, but does not<br>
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
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature"><div dir=3D"ltr"><div><div dir=3D"ltr"><div dir=3D"ltr"><div dir=
=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr=
"><div dir=3D"ltr"><div><div>Cordialmente,<br></div><b>Giancarlo Cicellyn C=
omneno</b><br></div><span></span></div><div dir=3D"ltr"><span><span></span>=
</span></div></div></div></div></div></div></div></div></div></div></div>

--00000000000012bd390661d94813--
