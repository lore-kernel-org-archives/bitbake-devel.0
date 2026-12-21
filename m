Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.49784.1797859361766981577
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 05:22:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=CfISQZ1y;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 8BA364E41A74
	for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 13:22:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4D1DA60360;
	Mon, 21 Dec 2026 13:22:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B37B6103C0FB2;
	Mon, 21 Dec 2026 14:22:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797859358; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=pxyox/D1L28wkzIqnaTcc/vrYcp5veeBqiXgLMeaKFo=;
	b=CfISQZ1yoS22mgnE17jJ+hM3gcQfxCSxJo8kJpRAmZ3AF6N+gVcMayq4T3jGQMEZCM8lmh
	2Bwm5CSFMqF9JwoOlGt12spa6q7v7wvdMnZgvoYwEj8pA3JspCeWmPpuVfIFiooQxj70ir
	vHwzOJhdQExKJ9W+lV/dmBiJ9E+ueAIcaCVduGdqt6A2asGjgdxouaKDYJl95Pb3yuBhcw
	2DzJADUd6OVpE5J+1G2n6UeamGE+3ZcAimJYNGG3Bt2G0UXjCiDlK2rxkYKDP9vCJtMxOD
	VRheKKMkxKJb9tbUnuYmFmDDHR5Rk6QEQST2Ub6HvT3hPtjB3Ryw05qt8uJi4A==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 14:22:36 +0100
Message-Id: <DNQFYA5ZKNBF.JRQLOTX1H435@bootlin.com>
Subject: Re: [bitbake-devel] [PATCH] command/server: Warn when the server's
 BitBake code changes on disk
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <mark.asselstine@windriver.com>, <bitbake-devel@lists.openembedded.org>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261212000210.1131714-1-mark.asselstine@windriver.com>
In-Reply-To: <20261212000210.1131714-1-mark.asselstine@windriver.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 13:22:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20634

On Sat Dec 12, 2026 at 1:02 AM CET, Mark Asselstine via bitbake-devel wrote=
:
> A memory resident server (BB_SERVER_TIMEOUT set) keeps running the code i=
t
> loaded at startup, so editing BitBake or switching branches leaves it
> silently out of sync with the tree, causing confusing behaviour and error=
s.
> Have the server record the stat of its loaded modules and expose a
> getCodeChanges command, which clients use when connecting to warn that th=
e
> server is out of date and should be stopped with --kill-server so a new o=
ne
> can be started. Servers without the command are left alone. The check add=
s
> a few milliseconds per invocation.
>
> Tested by touching loaded modules with a server running and checking the
> warning appears until the server is stopped.
>
> [YOCTO #7827]
>
> AI-Generated: Uses Kiro (auto)
> Signed-off-by: Mark Asselstine <mark.asselstine@windriver.com>

Hi Mark,

Thanks for your patch. We can see some intermittent warnings on the
buildtools builder:

WARNING: BitBake code has changed on disk since the bitbake server started =
(lib/bb/pysh/pyshtables.py). Stop it with 'bitbake --kill-server' so that a=
 new server can be started with the current code.

https://autobuilder.yoctoproject.org/valkyrie/#/builders/43/builds/5250

I believe this is a false positive: pyshtables.py is a generated file
and yes, here it will probably be regenerated as the buildtools selftest
is running in a different buildtools environment.

My opinion is we should ignore changes on pyshtables.py, but maybe we
could fix this differently.

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

