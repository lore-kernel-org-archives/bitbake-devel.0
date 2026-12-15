Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.100779.1797344424017101770
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 06:20:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=Q0sSRrB/;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C28A51A1AC7
	for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:20:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9146C60080;
	Tue, 15 Dec 2026 14:20:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 23954103C1CA8;
	Tue, 15 Dec 2026 15:20:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797344417; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=DlpwgjD8pSs0ABWwCc6YxcjaqtmoiX/80x4ltThyC58=;
	b=Q0sSRrB/qIiLjOmo1yEDDuRhs7CTyUyuHdNBrBpkxMshDk4f2Yxh3ObgWXJs0/sN/gD3dd
	h81Lt1QP9LJ4jPN0wsGesR+p7IwqZFWtpn912SMoodxpANZzTw02AIjw/WbrB8ScS+coy5
	vYBa5zpxcTSHVGCABbyN3SJfngap3I1X7J+iDrimjQLh8H94WsW3RZtNXc/XaDEKOWSfkC
	wkQbvi31SEshHMhZMYmCfLItqG2IDWGJOpNF2ow0ZfWBwzu/58oOQIGjoBcMsQyrQ2sIoC
	mT5oSOlDffbBTp3kw4hTjpnbDtBhP1IKzx4gAuIwX46eWaJIIBguMHaWafZx6w==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 15:20:15 +0100
Message-Id: <DNLDF5N048NC.2RY5US42N5ZM0@bootlin.com>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: <richard.purdie@linuxfoundation.org>,
 <bitbake-devel@lists.openembedded.org>
Subject: Re: [bitbake-devel] [PATCH] cache: Use getBool() for
 EXCLUDE_FROM_WORLD
References: <20261215122258.252982-1-richard.purdie@linuxfoundation.org>
In-Reply-To: <20261215122258.252982-1-richard.purdie@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:20:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20582

On Tue Dec 15, 2026 at 1:22 PM CET, Richard Purdie via bitbake-devel wrote:
> Convert EXCLUDE_FROM_WORLD to be a boolean value.
>
> Bump the cache version since the cache format changes.
>
> AI-Generated: Uses Claude Opus 5.5
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> ---
>  .../bitbake-user-manual-ref-variables.rst                   | 3 ++-
>  lib/bb/cache.py                                             | 6 +++---
>  2 files changed, 5 insertions(+), 4 deletions(-)
>
> diff --git a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rs=
t b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
> index e2cf5cd57a2..cdb2d74ee80 100644
> --- a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
> +++ b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
> @@ -1184,7 +1184,8 @@ overview of their function and contents.
>        ``bblayers.conf`` configuration file.
> =20
>        To exclude a recipe from a world build using this variable, set th=
e
> -      variable to "1" in the recipe. Set it to "0" to add it back to wor=
ld build.
> +      variable to True in the recipe. Set it to False to add it back to =
world

For this patch and subsequent docs patches related to these changes, can yo=
u
make sure to surround True/False with `` (i.e. ``True``). This is subtle bu=
t
follows our standards + I think is clearer when reading.

I'm also working on refreshing other parts of the docs to mention booleans.

Thanks,
Antonin
