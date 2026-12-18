Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9875.1797598302495125503
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:51:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=TfvTHiNF;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 7084B1A1B19;
	Fri, 18 Dec 2026 12:51:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 45ED26054E;
	Fri, 18 Dec 2026 12:51:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8B295103C196E;
	Fri, 18 Dec 2026 13:51:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797598295; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Zt/RPGuPnNOFYxkbkxYjAP2umY57DU5GnC8UbLmMdBY=;
	b=TfvTHiNF+8kWB5Hg2ZOlS+47gkBuLPSsRjqFKiPW+TSJ3UfqK8fNoFPeU0Kud8hVgBZRrR
	t0gETHuhDK2cghIvrpks/lkgA/KeecrbHoVkkNbMm9Y7BYYgMN6xr16pz3AIvIFQQTmsSd
	ScRIp+rrA8Mw6RIlFhexvLv/SHefKa+D9ca/WGCzItxZHtUKJWBXiu+oLvLX9v8IO4viAH
	tUzQ3OTy4Fr3lnPhXPhnnxfSYA28yefzkCZks7C01O7fDc0uU7B3Pp00aiODJLJX/VSCmj
	ag3V8yrtqKrPEzxMwAqn3q0+J0FDWiAVUshYY5WL8uTkyvSancqGwk1CamGpFA==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 13:51:33 +0100
Message-Id: <DNNVEVO69TMD.ULO56Z93OAK7@bootlin.com>
Subject: Re: [docs] [PATCH 2/3] doc/bitbake-user-manual-metadata: introduce
 booleans next to string variables
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>,
 <docs@lists.yoctoproject.org>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: <richard.purdie@linuxfoundation.org>,
 <bitbake-devel@lists.openembedded.org>
References: <20261218-booleans-changes-v1-0-31fd83290bf8@bootlin.com>
 <20261218-booleans-changes-v1-2-31fd83290bf8@bootlin.com>
 <f0a07bdd0ab3c2e1d75b982d5b7a53bf5611dee3.camel@linuxfoundation.org>
In-Reply-To: <f0a07bdd0ab3c2e1d75b982d5b7a53bf5611dee3.camel@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 12:51:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20620

On Fri Dec 18, 2026 at 12:10 PM CET, Richard Purdie via docs wrote:
[...]
>> @@ -187,6 +195,18 @@ assignment, ``BAR`` expands to the literal string "=
${FOO}" as long as
>> =C2=A0
>> =C2=A0=C2=A0=C2=A0 BAR =3D "${FOO}"
>> =C2=A0
>> +For booleans, expansion is **not** supported. For example, the followin=
g does
>> +not parse::
>> +
>> +=C2=A0=C2=A0 A =3D True
>> +=C2=A0=C2=A0 B =3D ${A}
>> +
>> +The following parses, but the resulting value of ``B`` will be the stri=
ng
>> +``"True"``::
>> +
>> +=C2=A0=C2=A0 A =3D True
>> +=C2=A0=C2=A0 B =3D "${A}"
>
> This may need a bit more explanation. If you do d.getVar("B"), you will
> get a boolean as "True" gets converted to True by getVar.

I hesitated on this, since ``d.getVar()`` is explained a bit later in the
document. But I can repeat it here in a note.

Antonin
