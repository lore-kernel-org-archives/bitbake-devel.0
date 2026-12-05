Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5265.1796474677389292645
 for <bitbake-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 04:44:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=fn1CKF1q;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=s50G554h;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.149, mailfrom: paul@pbarker.dev)
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 652CEEC01D0
	for <bitbake-devel@lists.openembedded.org>; Sat,  5 Dec 2026 07:44:36 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Sat, 05 Dec 2026 07:44:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796474676;
	 x=1796561076; bh=rYnFDPfaJEFOe9z5RTS5fPWOcSLkuz1nIh/DWj/WZ6c=; b=
	fn1CKF1qaA4v5WsqSLf7a+7OUOf9HA96amjLOmHkAzbnpHepDVWrb5CctqJ+QxFv
	HBKKsj11BONHp9nmd1DzNlklHTi0GxUkp07Od1wmy9tGpSjJ4dmzjdXep5DT0Bte
	7BWj/xIdS0FEx+zGhUHoBBk532FlsKkXVwUwZJggurFl3GVsRmkz1h/Nkx+YjGbd
	0RD+w+N7iJd8K8E5H1+5h4y/Airr7T9UrYsyDpjkWN/wBb31Ga8qSVwWsvikK9eg
	dZBlv9HT83Hiyi5kv3Svo0mxG5oO65QXkNydwHXHhWTD5zUTNGMoIO1KJXkGq6jF
	DOq4h/b+Llclwwfecn07tQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796474676; x=
	1796561076; bh=rYnFDPfaJEFOe9z5RTS5fPWOcSLkuz1nIh/DWj/WZ6c=; b=s
	50G554hX9Egy+dmN0JnTuakHDvv9jlmptt3ri+BwEvkZ2pgALkiWm9C9LmjuBl8H
	vMMYG8ZuQCj/x0JXLVbQZky6OGeb75xWYN3w64YDlO4+pZ9ets922vRiQMIY6CTB
	nKGwz8Hi8tE3tKonihgwKbrBStNH0gYZM9SL6Y8kMwTQx33gXAVyS1pEj+VPFIcO
	saaCz+xn//DiIb0Je77AU71spb3aWFNfwJKMBJqNso2qR96crpOzEJFIWdRr6Xyv
	3OvNeLF1AWwdHwIkYtlzoOg9wEKMxe0bZ3qlbCj88G7TRRYxrTeysfmYbVgHRXPB
	KJYUOeqC2XkV2UNe7EzQw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796474676; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PGJpdGJha2UtZGV2ZWxAbGlzdHMub3BlbmVtYmVkZGVkLm9yZz4=;
	s=fm2:rsa-sha256:WPRa2ddqLXNRMn9x+Koe9RjPGfBXAa7bpegcO3/u/Hm7ANI
	1xFH20J9A/5cYyLNSTaOjuvULzV0QUAk3Vm1hO75h4rV4bl5gN8fMO/dOWLZoxzm
	1T0pGnuVXgqwZlOCNGg8kQQvvjUHeO/OV/RigBXYIqOb3aX/DE0HnMGlyg67qbsU
	D7Fx6J/y/JErOPO5IW9cJPS9kxUJgQN2pyQRe0eO62esw28Rr+cS7X1mzHwgIQAt
	25uYxI3L/E0xTLKJWxL6IekO3PpTEwoKHMxb6yqGgq+obMQOGTpiqb3dMhh/qKFu
	FIs0v06xFX9+Hm3eP6lMpAgMjWMXYwsdGq277uQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:lS+2G+tX5bglv5R4MaDAnlgQufmx6UabYWT0NTVADrY=:iSxig+4Wopxb/vJ4ATLb3YWiQyTqnj1qdXTcEXQ+ItU=;
X-ME-Sender: <xms:NAcUa7JWxAydcaWYhp4NPfbj7nui8k5w8XbnofkN0atc4TBffLFXjw>
    <xme:NAcUa2nNZs-WnPA1JqS_ao_mrs3_3pFd7v_a-LP66pumHl4RowG8O47a5VS9VsER7
    IKsXLsJdyymPmERb-hOvT7bcx8FRLi817EnoPcxZcUuPWNzpmOXhZeWHg>
X-ME-Received: <xmr:NAcUaxHUm0rUaqjfAKqjINUaSermuBMKEzQCSYKpo0vYCXVtmHulnhOmcpQpTwGsHU5cqEECQEqDfC8j9ZPliEzkVWKA>
X-ME-Proxy-Cause: dmFkZTEdGpRQik6/2D9P6slGbeDMgsPH6T8xiSMeB8fIwLy5dkL7ivLgRA8w2F0NDp3f/+
    3ndJ33VeJIJAHZ2ReOOz/7rmVqkY+hOG/7Vc/qYeCbwD4hsfsZhBw9KAImsg2Gpg9Mh3AA
    6KFLbWTpwIplmSJR74/ba9uLv26wxy+caNPSa6n+ot3wxkCG6+rWfij11x/KRr/CM5T5cJ
    sFN43oHjKKoNlZnlNmFVcZ68+bMfP/VaitDMGbXJdEn2OeU5CtQEEJu+QdgVzrMRwrJXWL
    k0/wZZXoWGZbFHdXsvmBuIVC0eWcaaAZ07n24eqKN7AErXSXWEKg5KvthSqY8zVfH842B6
    FOOp1p2qvty+t+1z+f9d9RGxtsJvV9R3GNhdfVzltjTWwnZIqEK9i00s7UAgO/DXyU/A/Z
    LAuYRUlYNClQLfosiegbHSatXauSpxKWmiDeQyX3Jxlzp4dMaMAJBoxsVST5tBfCViu3Bs
    8vwh181hL+RB3aUXH2ReTKMsIofpiqKGwdGRbf9w7n4jKGwmyIZv96Ec/mD5SSPCv4DYLL
    +03qVrFfNBtKThgBjoekmmFq8jAJGY1gLK6bzY7hjVNwfx7WI8CZCRkySKOhUPcyrsmivr
    SQrN4B4Ioab1r4XOXaOpMJ8IrbTtc9SxWaIqU5ZBS4C28JbshUJZ0igVUTHg
X-ME-Proxy: <xmx:NAcUa-EUV-uR2MiUQqNqsLx8Y5MsVUVQsUiFjc9EMwp8QnKY9BwGmQ>
    <xmx:NAcUa2OFozg3g3FEQkMPvpP8uyuH8Ns-KSLB0JauhvHm_ddxV8Pp-g>
    <xmx:NAcUa1E-TOMj6RQMU6n-_rMIkpFt_fM5RkDe0pCKczNyKYGO3KWpJQ>
    <xmx:NAcUa1NY8mUba7Tudbu_hov8A5BzkxdDk5yr2Z47M7tsjyOhL0y5pQ>
    <xmx:NAcUayQHRNMb32cHsPMjpjEmERCq-x7OZOtbLrWa99HdqpdP1vTVBqRQ>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 07:44:35 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 12:44:34 +0000
Message-Id: <DNCT4G0DLMO6.36OEQV0D0NHSL@pbarker.dev>
Cc: <bitbake-devel@lists.openembedded.org>
Subject: Re: [bitbake-devel] [PATCH] bitbake-setup: support exporting
 configuration templates as JSON
From: "Paul Barker" <paul@pbarker.dev>
To: "Giancarlo Cicellyn Comneno" <giancarlo.cicellyn@gmail.com>, "Alexander
 Kanavin" <alex.kanavin@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261204230358.533865-1-giancarlo.cicellyn@gmail.com>
 <CANNYZj8ncPv67fDKTS2D9dPbkeX+o=CMut6yK6Y7GQiddevUZQ@mail.gmail.com>
 <CAK46CgQ_07hj7-_Rj75nitt7msFpf1ubK0G4gvs7v83+nR4P=w@mail.gmail.com>
 <CANNYZj-C0=YGSfSLZTD5fGRh42bab3RzN9+EeAPqsDNjqWPrdQ@mail.gmail.com>
 <CAK46CgQNAF+FYAX6EoiAx-z0Fdo0M2Ff8C8M0qiF-09iXBHvOw@mail.gmail.com>
In-Reply-To: <CAK46CgQNAF+FYAX6EoiAx-z0Fdo0M2Ff8C8M0qiF-09iXBHvOw@mail.gmail.com>
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sat, 05 Dec 2026 12:44:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20537

On Sat Dec 5, 2026 at 10:34 AM GMT, Giancarlo Cicellyn Comneno wrote:
> Alex,
> I find it rather ironic that "Homo sapiens" invented open-source software
> to foster collaboration, only to turn a discussion about 22 lines of code
> into a trial of the contributor's intentions.
> Unfortunately, *you have accompanied those technical observations with
> personal insinuations that, in my opinion, do nothing to foster
> constructive collaboration.*
> Perhaps this is one of humanity's recurring problems: confusing competenc=
e
> with superiority, rigor with intransigence, and authority with the right =
to
> humiliate others.
>
> *Technical competence does not necessarily guarantee interpersonal
> intelligence.*
> Fortunately, I have also had the pleasure of collaborating with *Enguerra=
nd*
> within this very same project. His openness, patience, and willingness to
> engage in constructive dialogue demonstrate that technical rigor and mutu=
al
> respect can coexist. That is the kind of open-source community I enjoy
> contributing to.
>
> Regards,
> *ChatGPT*
>
> *[Human disclosure: Giancarlo assisted in reviewing this response!
> ahahhahahaha]*

Hi folks,

This discussion is becoming very unhelpful. Both of you need to drop the
accusations and take a step back.

Giancarlo, we do need contributors to engage with the community and not
just act as a proxy between an LLM chat and the mailing list. Using AI
tools to assist you is fine, but you still need to apply judgement and
think about the context maintainers need to assess a contribution.
Remember that AI tools are often good at describing the *how*, but often
not the *why*.

I share Alex's concerns about having two implementations for the
interactive selection of bitbake-setup configurations. However I also
understand that GUI tools often want a GUI way of doing things. We
should consider what logic can be shared between bitbake-setup and
vscode-bitbake. This does need some design and collaboration.

>
> Il giorno sab 5 dic 2026 alle ore 09:03 Alexander Kanavin <
> alex.kanavin@gmail.com> ha scritto:
>
>> On Sat, 5 Dec 2026 at 02:55, Giancarlo Cicellyn Comneno <
>> giancarlo.cicellyn@gmail.com> wrote:
>>
>>> This requirement originates from the ongoing bitbake-setup integration
>>> work in the VS Code BitBake extension:
>>> https://github.com/yoctoproject/vscode-bitbake/issues/530
>>>
>>> In August, Enguerrand proposed an initialization workflow in which the
>>> extension presents the available configurations and fragment choices
>>> through VS Code QuickPick prompts before invoking bitbake-setup init.
>>>
>>> The relevant design discussion is here:
>>> https://github.com/yoctoproject/vscode-bitbake/issues/530#issuecomment-=
5293176033
>>>
>>> The current registry listing provides template identifiers and metadata=
,
>>> but not the template contents needed for those prompts.
>>>
>>> Enguerrand also suggested extending bitbake-setup itself:
>>> https://github.com/yoctoproject/vscode-bitbake/issues/530#issuecomment-=
5295164589
>>>
>>> I investigated a Wrynose-specific workaround based on non-interactive
>>> diagnostics, but subsequent experiments exposed limitations that make i=
t
>>> unsuitable as a reliable general-purpose inspection interface.
>>>
>>> The proposed patch addresses this specific integration requirement whil=
e
>>> avoiding duplication of the existing BitBake registry fetching mechanis=
m in
>>> TypeScript.
>>>
>>
>> The patch mentions none of this. Did a human look at it before submissio=
n?
>> I suspect not.
>>
>> The proposal is "give us the json, and we'll reimplement both
>> configuration template handling and interactive selection logic". Doing
>> that is non-trivial, and you'll end up something that needs ongoing
>> maintenance and can be a source of subtle behaviour differences, or the
>> json changing between the interactive selection and bitbake-setup
>> invocation in non-interactive mode to actually set up a build. Right now=
, I
>> am not agreeing with the idea.
>>
>> I would like to first have a conversation (with actual humans,
>> including Enguerrand and Adrian) about how the interactive selection par=
t
>> should be handled. Can't vscode just run bitbake-setup in a interactive
>> window, and let it do its job? Is it possible for bitbake-setup to handl=
e
>> the logic, and coordinate UI prompts through some IPC mechanism? Should =
we
>> rework btibake-setup to provide a python library with an API, which woul=
d
>> allow alternative interaction UIs?
>>
>> I can revise the commit message to document this context in a v2.
>>>
>>> Regarding the AI policy, I acknowledge the requirements and take
>>> responsibility for the submitted changes as always.
>>>
>>> AI disclosure: ChatGPT (GPT-6.2) assisted in drafting this response.
>>>
>> I'd also like to point you to this section of the policy:
>>
>>  "*The project will not accept automated contributions which rely
>> completely on AI generation without any significant human involvement,
>> judgement or review."*
>>
>> I am not seeing evidence of significant human involvement in either the
>> patch or 'this response'. You need to show clearly what you, the human,
>> did, and why your part is indeed significant. Even framing AI's response=
 in
>> a hand-written note, such as "Apologies for not providing any context, I
>> have asked AI to summarize that, here it is:" would've been much better.
>>
>> Alex
>>



Best regards,

--=20
Paul Barker

