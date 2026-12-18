Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8547.1797592215058497062
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 03:10:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=DWOdYQMB;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.48, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1262786f8f.0
        for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 03:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797592213; x=1798197013; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hmQLmybyifmYLTPNRuuIBhBmOeZKbrJikxGL0qragF4=;
        b=DWOdYQMB+rHZp/54buNPUMlSyKKebZ7MdPIh7QhN1WAoNQZFHD4H6CHXAxigeiaB3m
         VXB7dNnAmDCSF34Vxfugj9ILoQqnnQKX/SbtjeBG/++A5PYR7Mj2kJxqHMtsaLTtfn9K
         rXYvhGEJHVJcXP/M4d5mjhZ16XTd4yJUB4Qos=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592213; x=1798197013;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hmQLmybyifmYLTPNRuuIBhBmOeZKbrJikxGL0qragF4=;
        b=woqhVcV6FkD1uhqNSIt1bSu6WfMXHud1Z5d8t7UvXaFNJ1MKCoX6lZoK8xAZ3yvH5u
         avjCBHM3EDFdXyHYQ6oRRkIHdVnws9mKfqRKT/XzJ3bgYPA4xnALKQljbwba/d5vPORO
         gHaa4aQ1DWt/TXqRG895a8GHyfHCdYyDF0GxoFpCt6GIpr58q+5dKiI4J8k+QSWDdXT2
         5dQ9xtpoIF4knCEHvUDglFLwEHyb0k9wgbNII7OGymQyv4ZInb+Tp0+JmK0pjiuxbyLW
         P+AHyZUHHhVtTHwIYKs7YdvTXcaiJkks2xQUiTafH42WSweioGJk8z5sdhAiYMgvrqH3
         pSSQ==
X-Forwarded-Encrypted: i=1; AL+hErH5Qo4hUYDl99O+1Ks0BbADP1dT2jj/lq6DI2Mv9YkHRfzHS8oawPr1IF2Khfg5yv8CLPyN5ZPiZdIbEGSM@lists.openembedded.org
X-Gm-Message-State: AB4q+uHXMadhC59D4AZVmYncEmBWAeEGggrt3LsCvaQ0K5xAXhv0ll+h
	dXN7UABIzLZe5BFK/P/RDMbHgQEs9mfkUMHN42hNeoADATScrTwgCl1nLNz6Cj8xSud7Kd0ooLV
	2e6J+IWU=
X-Gm-Gg: AZFdTZfxIHzpONSWGcJoftnKPj5wqkZaUacLM6YeSN3br9ecZJuhXGXytEK+3i5rPOQ
	JebXXDyeY6xGUnw43qB04yCNUirxdRVQwFX1zN5D6ftloLfUWEokF7OseaFWZl4820W2/qXPzPT
	ZSA++T+U3dLeKPmObaba2e9G/6Yfl9+QqrOd5x4b4WqQVzPWSdm0Eyr7/xi73ceniWEL5YlaNqW
	/zSCDVe728Amidqwhk2jXNlSfGv7CcPwi3oWkcZb5dI7GvVEqc7KyoWyMNuN3cjXsWszpTbz+ZX
	11lfXvREOIggGaBElIaNry0QbdsOUQCuJgmf/yJuig3T3hPTOyYdSZtd7nYbbGavVEjdkGLmZuC
	htSx6/BozPDszeiX8Yanohd7C5KlIwdZXptNK6hQ1FewVCiKZkfqohVqW4c2D0Q/sQtdHtZlxhM
	/B2xusBkG1k7P9eFzzD9ixzX+6HR4/fIogNbPj2BXAT6KBixWc0DKw1iMPXLYQ+YLzhCcWJ+6ht
	3L/AYx7uXTHmCP3RK1ccnZcmkYg9CCeHhzJEr40xq4haBLfW8sv9S5c8+CgT4WsPGD8gRptNOm8
	lsjHQzCm0KdlnGlMF5FoxbOtCr+q6fMI+Qv2NW0IIbmg78owuqurS51+ogIOscRFRC9Uy/AEl8M
	fCBOkfO3mKmFVTW6DXJNwVi0bo5oJpD4d1hlw0/v5oz2QoO4KmGgKmzfUDeY=
X-Received: by 2002:adf:e18b:0:b0:48a:f0cd:8712 with SMTP id ffacd0b85a97d-4ec1da7f3ccmr8750294f8f.50.1797592213042;
        Fri, 18 Dec 2026 03:10:13 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:860a:5c40:8c36:cb4? ([2001:8b0:aba:5f3c:860a:5c40:8c36:cb4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18266285f8f.31.2026.12.18.03.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:10:12 -0800 (PST)
Message-ID: <f0a07bdd0ab3c2e1d75b982d5b7a53bf5611dee3.camel@linuxfoundation.org>
Subject: Re: [docs] [PATCH 2/3] doc/bitbake-user-manual-metadata: introduce
 booleans next to string variables
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: antonin.godard@bootlin.com, bitbake-devel@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	docs@lists.yoctoproject.org
Date: Fri, 18 Dec 2026 11:10:11 +0000
In-Reply-To: <20261218-booleans-changes-v1-2-31fd83290bf8@bootlin.com>
References: <20261218-booleans-changes-v1-0-31fd83290bf8@bootlin.com>
	 <20261218-booleans-changes-v1-2-31fd83290bf8@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 11:10:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20612

On Fri, 2026-12-18 at 09:45 +0100, Antonin Godard via docs wrote:
> Rework the section presenting variables to introduce booleans, document
> their usage and limitations.
>=20
> Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
> ---
> =C2=A0.../bitbake-user-manual-metadata.rst=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 69 +++++++++++++++=
++++++-
> =C2=A01 file changed, 66 insertions(+), 3 deletions(-)
>=20
> diff --git a/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst b/d=
oc/bitbake-user-manual/bitbake-user-manual-metadata.rst
> index 8dee14793..f31cf2455 100644
> --- a/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
> +++ b/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
> @@ -49,6 +49,14 @@ double quote character::
> =C2=A0=C2=A0=C2=A0 Unlike in Bourne shells, single quotes work identicall=
y to double
> =C2=A0=C2=A0=C2=A0 quotes in all other ways. They do not suppress variabl=
e expansions.
> =C2=A0
> +Booleans are also supported::
> +
> +=C2=A0=C2=A0 VARIABLE =3D True
> +=C2=A0=C2=A0 VARIABLE =3D False
> +
> +Note the lack of quotes to declare these types of variables. ``True`` an=
d
> +``False`` are the only supported values for setting booleans.
> +
> =C2=A0Modifying Existing Variables
> =C2=A0----------------------------
> =C2=A0
> @@ -68,7 +76,7 @@ cases where you might find you want to modify an existi=
ng variable:
> =C2=A0Changing a variable value can sometimes depend on how the value was
> =C2=A0originally assigned and also on the desired intent of the change. I=
n
> =C2=A0particular, when you append a value to a variable that has a defaul=
t
> -value, the resulting value might not be what you expect. In this case,
> +string value, the resulting value might not be what you expect. In this =
case,
> =C2=A0the value you provide might replace the value rather than append to=
 the
> =C2=A0default value.
> =C2=A0
> @@ -121,7 +129,7 @@ Outside of :ref:`functions <bitbake-user-manual/bitba=
ke-user-manual-metadata:fun
> =C2=A0BitBake joins any line ending in
> =C2=A0a backslash character ("\\") with the following line before parsing
> =C2=A0statements. The most common use for the "\\" character is to split
> -variable assignments over multiple lines, as in the following example::
> +string variable assignments over multiple lines, as in the following exa=
mple::
> =C2=A0
> =C2=A0=C2=A0=C2=A0 FOO =3D "bar \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 baz \
> @@ -187,6 +195,18 @@ assignment, ``BAR`` expands to the literal string "$=
{FOO}" as long as
> =C2=A0
> =C2=A0=C2=A0=C2=A0 BAR =3D "${FOO}"
> =C2=A0
> +For booleans, expansion is **not** supported. For example, the following=
 does
> +not parse::
> +
> +=C2=A0=C2=A0 A =3D True
> +=C2=A0=C2=A0 B =3D ${A}
> +
> +The following parses, but the resulting value of ``B`` will be the strin=
g
> +``"True"``::
> +
> +=C2=A0=C2=A0 A =3D True
> +=C2=A0=C2=A0 B =3D "${A}"

This may need a bit more explanation. If you do d.getVar("B"), you will
get a boolean as "True" gets converted to True by getVar.

Cheers,

Richard
