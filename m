Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.52050.1797157260895227374
 for <bitbake-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 02:21:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=KfhnDheR;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.45, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc36889656so6823465e9.0
        for <bitbake-devel@lists.openembedded.org>; Sun, 13 Dec 2026 02:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797157259; x=1797762059; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NsEk+Dy+1qfKkAlnKkfzIkEsajw/gmW4tHDOnJjHqKI=;
        b=KfhnDheRinw3qHDgSuoXuOAO3BD8JOP7GF7KcosMwzd9QIShIRq4jHVz+qIzmQ94LP
         +S3vXM3V9nRd6tyI/xpI6IBOSpJ0F32zFogsLXmvz9w1llWoXlzCLZmo9e5vnpInYdl6
         nZvD5sRDwMxftEaWf1KSTWU920g+52zqQuiy4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157259; x=1797762059;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NsEk+Dy+1qfKkAlnKkfzIkEsajw/gmW4tHDOnJjHqKI=;
        b=W9E4UACN8WA4eNDLUvfUmOmfJJn9LW98KkWeU6RPQx1jEa7kdmLs3/EyBJCfW3iPKP
         g0/fGtyPfhX2GgRcTKHr4K+bTDW5xhTWh8JscS6Z4zInol4KAzp0QXkO6BTZnj1qLJXV
         Vv25ARlxl/WtP7kq5thRxAQtdxSaizTMv3svZ2aHGQMAv1lYoJdtiCSwA1Sx8FqZ+ypI
         9DFRecW/fzy5y3YGboINk4saWXv4h4wh0oM19LTzZCPStzuIuS+DE9FdSWNfEq1wvwUz
         pWuvVBXEXkaqR6FbbSl9taG1JPmnEDaFWSle3pwZn1rFPXkBUfB8b92pm1BkCpOwAT2p
         JgFQ==
X-Gm-Message-State: APuU4Z+Zwf3Kl18Q56SmVtKkHUZPgfOEgKzlYjdYrfG/iLyu2QRiRX3C
	XMYFgpYg8LJFCQF4OuT99BXiLZMEaFsH4ZehWvYYAOSM61BuB9T5uR74G57cJYqj0is=
X-Gm-Gg: AZFdTZfIgywFVaAl+OxD3wxPIPve+V2ddMRezswq8Eh2qUKePwKL89ENFK0FcYARaI9
	UpZDg60Uknxs7mXDPRe0kxrGnOuQ6P66olJkuxWygAcOE1miM2i7CrnwdZp5BocCxmygVrQw1Of
	uwCPVvzYRZTa33vgG1RHMKMZWbM+V587eyV06ulkITfJ706hXngBfrTWtSS0TnB4s2SdZzTeyZN
	wQ6dD3ndyjuenhpDAarivfkFcIOfDDVzrYPNmHVHvn8A2GQklYHnPOBf+uMX9BZhJxlPh63BS72
	DdCy1Nb+fSeEn9HeFC/I7DrbD9Gn2Hh+kyRVfpKVgv8SeD9XgxDL3D82ny15FJfdi+YbFO9cS4z
	Xqq+QSf0ZKh9QVDHvpFMR3Nw3G3UNOHUtiyj9E3c6n759S9cMqECxmxAZwK+6K+oqDUsd79LKCg
	AzSBAfl8yffzgxMly/7IiFnVJSftqgHfbgmYmPFrTPut0ozR5xgjn3C74KQYBhk9hDEqz0gulcK
	zCEb0KsS5dVjchlSZocv7Zqq+DnToU5hbEs53qfGre/okDvs1kSz7bD6ir8rkcRCIhfOehfKqys
	FMgBKOsizdgo1NNPiUlyxGuiGbVRd2bD6lebqymXUFQMUOk85sgdNtyaDLh/J7+n1eCjWu/ZpFM
	og+yv1RK4u9z3A6dBbg==
X-Received: by 2002:a05:600c:4e54:b0:4bc:c059:a34b with SMTP id 5b1f17b1804b1-4bcc059a49bmr23274095e9.7.1797157259354;
        Sun, 13 Dec 2026 02:20:59 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:665d:bed7:7cf1:3abe? ([2001:8b0:aba:5f3c:665d:bed7:7cf1:3abe])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm174858305e9.0.2026.12.13.02.20.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:20:57 -0800 (PST)
Message-ID: <540cb31bf4734c1a6d8fdd930a1a9fc3b4e39a5c.camel@linuxfoundation.org>
Subject: Re: [bitbake-devel] [PATCH] runqueue: Skip setscene tasks whose
 shared stamp is already valid
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: "William A. Kennington III" <william@wkennington.com>
Cc: bitbake-devel@lists.openembedded.org
Date: Sun, 13 Dec 2026 10:20:56 +0000
In-Reply-To: <179712430191.4183453.4229441191077665567.shared-tmpdir-multiconfig-setscene-v1-reply@wkennington.com>
References: <20261206-b4-shared-tmpdir-multiconfig-setscene-v1-1-00a24ea3885a@wkennington.com>
	 <34f6020d97d5e3fa9c59cb483247f0f09a517991.camel@linuxfoundation.org>
	 <179712430191.4183453.4229441191077665567.shared-tmpdir-multiconfig-setscene-v1-reply@wkennington.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sun, 13 Dec 2026 10:21:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20567

On Sat, 2026-12-12 at 17:11 -0800, William A. Kennington III wrote:
> On Wed, 2026-12-09 at 16:24 +0000, Richard Purdie wrote:
> > This sounds like a misconfiguration. If you share a TMPDIR, the
> > stamps
> > should either be totally separate or match taskhashes. In this case
> > the
> > taskhashes sound like they're not matching and the build runs into
> > issues.
>=20
> The taskhashes do match and the machines have the same tune settings.
> Only the stamps differ through
>=20
> =C2=A0 do_packagedata[stamp-extra-info] =3D "${MACHINE_ARCH}"
>=20
> in package.bbclass. From one TMPDIR with three x86-64-v3 machines:
>=20
> =C2=A0 opkg-utils/0.7.0.do_package_write_ipk_setscene.7d68dd8d...
> =C2=A0 opkg-utils/0.7.0.do_packagedata.5a5ebce6....x86_64_vm_server
> =C2=A0 opkg-utils/0.7.0.do_packagedata_setscene.5a5ebce6....x86_64_laptop
> =C2=A0 opkg-utils/0.7.0.do_packagedata_setscene.5a5ebce6....x86_64_server
>=20
> So this is the "match taskhashes" case, and I think the stamps are as
> intended. The problem is how the shared stamp is checked. When the
> first machine ran do_package_write_ipk as a real task, the second
> machine checks the normal stamp, which walks the dependencies in the
> same recipe. Its own do_packagedata stamp does not exist yet, so the
> shared do_package_write_ipk stamp is treated as invalid and
> do_package_write_ipk_setscene runs for a hash which is already
> installed. That removes and reinstalls the shared manifest while the
> first machine's do_rootfs may be reading it.
>=20
> It reproduces without OE-Core. With the test recipes, two
> multiconfigs
> sharing TMPDIR and master without the patch:
>=20
> =C2=A0 a1.do_package_write_ipk.83de8b61...
> =C2=A0 a1.do_package_write_ipk_setscene.83de8b61...
> =C2=A0 a1.do_packagedata.4be57717....machine_a
> =C2=A0 a1.do_packagedata_setscene.4be57717....machine_b
>=20
> One hash, with both the real task (machine-a) and the setscene task
> (machine-b) having run for it in the same build.
>=20
> > The test injecting BB_CURRENT_MC into the stamps sound totally
> > wrong
> > too, we never do that anywhere in OE-Core?
>=20
> Yeah, it really wasn't a faithful reproducer of the exact same case I
> was hitting. In v2 the test adds two multiconfigs which share TMPDIR
> and
> differ only in MACHINE_ARCH, and uses that in stamp-extra-info for
> do_packagedata as OE-Core does. It still fails without the change.
>=20
> I've sent a v2 with that test and a commit message which states the
> above. The runqueue change itself is the same. If you would rather
> not track this in runqueue, the alternative I can see is making the
> sstate install in OE-Core a no-op when the manifest for that hash is
> already installed. I'm happy to look at that instead if you prefer
> it.

Thanks for the better explanation, that does help.

I think the bug is on the OE side, it shouldn't be removing manifests
which are valid and in use as part of the build.

As such, I suspect this should be fixed there rather than putting what
is effectively a work around into bitbake...

Cheers,

Richard

