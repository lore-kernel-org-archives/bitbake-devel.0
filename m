Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10704.1797429045209364308
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 05:50:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=FdgqwLtF;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 81ED3C07290
	for <bitbake-devel@lists.openembedded.org>; Wed, 16 Dec 2026 13:50:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6415960887;
	Wed, 16 Dec 2026 13:50:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 41D78103C1D44;
	Wed, 16 Dec 2026 14:50:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797429038; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=CmPPjPUsbSB/t9i+whdrc4DF+aKpEFifRJOjNo82mJk=;
	b=FdgqwLtF30G7SISlcT2cs4aoLwitTcJFM66jL+4z9xFH0fDPCIdPtYoOfI/QxsMfFfl3MF
	TkBZPKP2ULgDiIrW6QtDKc9ip2ywu1dGzFiiglM7UK3lZl8VjLHM8Ki/bwympTwp1wWoIb
	utgfG4jfyXRFn+wXvO2St+L9PH0/Bc6ydoAXno8jnOiNyuAZOapmccWxCTRPhlHF25u0/t
	cUyVRv+1j4aBtbF4tkqvumMrwYm5zvGa5sF2+/TjBwXrMYW9qGkCKUiMAgTupv/lw+KcuI
	pezkS/HohlXH9aDsO4UIh2pKywnA4iCwptk32AWZDre5/+R1iMEx+HszysAafg==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 14:50:36 +0100
Message-Id: <DNM7F001NUF6.2Y6TY4GFPDJ26@bootlin.com>
Subject: Re: [bitbake-devel] [PATCH 3/3] fetch: Use booleans for
 BB_NO_NETWORK
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: <richard.purdie@linuxfoundation.org>,
 <bitbake-devel@lists.openembedded.org>
References: <20261216115822.1130911-1-richard.purdie@linuxfoundation.org>
 <20261216115822.1130911-3-richard.purdie@linuxfoundation.org>
In-Reply-To: <20261216115822.1130911-3-richard.purdie@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 16 Dec 2026 13:50:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20598

On Wed Dec 16, 2026 at 12:58 PM CET, Richard Purdie via bitbake-devel wrote=
:
> BB_NO_NETWORK is read with bb.utils.to_boolean(), so set it to True
> rather than "1" in the fetcher and to True or False in the tests, and
> document True/False as its values.
>
> AI-Generated: Uses Claude Opus 5.5
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> ---
>  .../bitbake-user-manual-ref-variables.rst     |  8 +++---
>  lib/bb/fetch/__init__.py                      |  4 +--
>  lib/bb/fetch/git.py                           |  2 +-
>  lib/bb/tests/fetch.py                         | 26 +++++++++----------
>  4 files changed, 20 insertions(+), 20 deletions(-)
>
> diff --git a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rs=
t b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
> index 5ff49bd63f7..6d97e0319f4 100644
> --- a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
> +++ b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
> @@ -67,7 +67,7 @@ overview of their function and contents.
> =20
>        -  This host list is only used if
>           :term:`BB_NO_NETWORK` is either not set or
> -         set to "0".
> +         set to False.

s/False/``False``/

> =20
>        -  Limited support for the "``*``" wildcard character for matching
>           against the beginning of host names exists. For example, the
> @@ -573,9 +573,9 @@ overview of their function and contents.
>        additional information.
> =20
>     :term:`BB_NO_NETWORK`
> -      Disables network access in the BitBake fetcher modules. With this
> -      access disabled, any command that attempts to access the network
> -      becomes an error.
> +      Disables network access in the BitBake fetcher modules when set to
> +      True. With this access disabled, any command that attempts to acce=
ss

s/True/``True``/

Antonin
