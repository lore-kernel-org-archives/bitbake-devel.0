Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.101257.1797345606874580810
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 06:40:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=aUHJCXMH;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.48, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so7590055e9.2
        for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 06:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797345605; x=1797950405; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LnzIobYRx06kVlMoYVuuHWkJvT3elP2sf3fHO4EFN6Q=;
        b=aUHJCXMH1dNWsGhnziYmLAT3zc5KvChhaxlJzuxICfYw8Qf57060lx2i3UaRFaskPd
         EbtKs4saaMfn5WPkwmAWo/+ybKcDk84jv7OogN5BO1LGlxMuMJ5Hw5/bxn1b6R+WR7BM
         6J6cwnqXUIRcj7QgRM1KAzSaUK1Kn53RoSM2M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345605; x=1797950405;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LnzIobYRx06kVlMoYVuuHWkJvT3elP2sf3fHO4EFN6Q=;
        b=wcAw+KWOhQ+y+2jjbdXE5t0ZmjfFhBINWXM5wdYj2vTflqqCXpuCHWKiEja3UaUDE+
         a08y/prCBSOSrCER65QvTWuQrX8rGxkqpBJzxxQsPfBNmfg0gtKMTJYuwAXd/L8T6p2u
         38QNDME9p22RxK3eFcTBw27w9PFP/d+YuU0wPT6mjdzmNlWlnSXt7i55s86/3bgB5sZr
         mEZi1vxHi9n2/bvvQAWbX/7JVJrT4usANQ551XgAtAHQsGhGU9Za0x8hmEiu5RjtgJVe
         njP0Vs6oIqTwFpKp/dr37+CTPBP1te7PtwSfRqj0ERLfV/hUMapCsA/TREYi9D6JfCVA
         2IXg==
X-Forwarded-Encrypted: i=1; AL+hErFhOKmMRdlIrhucyqoOHGHrHPptvl0l84SOO14topDqcqRwCGfVIjyC8ubSxMGqvOiQkRjUnZcFM2CFD/ky@lists.openembedded.org
X-Gm-Message-State: AB4q+uHNmyF060MH7nkM40UWo2nb01t9Vs6X7kGXbXuuW8tgSJjBOoWV
	T6+nX08dSmsaDXrSUKYnMqQlRRfUGHKNoZg0BZdWZ8ZANtIam4JO0dAKMWu/FOcoOuU=
X-Gm-Gg: AZFdTZdulUzQPIGH6Ecg+0IiB2wtyWblA8c1r408nfrk69UiUesaUI7yU8/RLR4vJ1f
	kQPap923GwtxGrszEZmuu3IVqGYliM2Osx5zrpuwyB/7q8mwwjw+Qt5mWKO13o1Si8PKnpm+H6C
	f0wD5pdEVBFVDYrZ9CecXt9CQoqJfCr2OzwuzdoSr3nBvjcRlj1TszOQnKJg3iuMi/48W3EbBWN
	NFvi05IdCZWsjDH7+FyCmaXzSc+XThDGdJKbnRTxmN6CG5Ol79eyrLV9MR9o5rs35SvIKeJUYdO
	UX6Ko61IUA1HIPIVZGyzKbYXzDDMe4rvIATPPNkA5XsZaKZH0PtLHkFCFxGZHzNprgk9KvdK/jh
	9rCmDQXhyp8348WBTOBdvIWV1EkRDAqKavOqWp+p1ZzfE3ArVMLh8eKb1A/uK0kM+3A2Q3jOuah
	dt1wpmbnxHddZtThtVuAhy6XTVfWY1FMlly4Sq8Uko7rfJYYWl0MmIbxIBF+sziYgm0wTd7XWNB
	gcxXLSYPWzgXbhwbsIKu7YmkJNOSYNx0QBKNnKmWucJPRn+VUCpM35K8K1juAbQ20/OgbeT6ZfR
	W0jIM5Vc+wSOuNM+hRZgncJ/nEAUlJ+P3wh04XWoSLqiyGC22vBh/q+j8NVnuF9nrKcnZi4y94i
	cc+kxjDc+PoayFaE=
X-Received: by 2002:a05:600c:6748:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bd84497fbdmr105396305e9.28.1797345605237;
        Tue, 15 Dec 2026 06:40:05 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:bee:5c92:494d:deb6? ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0e290sm226936335e9.0.2026.12.15.06.40.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:40:04 -0800 (PST)
Message-ID: <65a0ee3637db214538b69104e1b3036d85ea0ba8.camel@linuxfoundation.org>
Subject: Re: [bitbake-devel] [PATCH] cache: Use getBool() for
 EXCLUDE_FROM_WORLD
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: Antonin Godard <antonin.godard@bootlin.com>, 
	bitbake-devel@lists.openembedded.org
Date: Tue, 15 Dec 2026 14:40:03 +0000
In-Reply-To: <DNLDF5N048NC.2RY5US42N5ZM0@bootlin.com>
References: <20261215122258.252982-1-richard.purdie@linuxfoundation.org>
	 <DNLDF5N048NC.2RY5US42N5ZM0@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:40:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20584

On Tue, 2026-12-15 at 15:20 +0100, Antonin Godard wrote:
> On Tue Dec 15, 2026 at 1:22 PM CET, Richard Purdie via bitbake-devel wrot=
e:
> > Convert EXCLUDE_FROM_WORLD to be a boolean value.
> >=20
> > Bump the cache version since the cache format changes.
> >=20
> > AI-Generated: Uses Claude Opus 5.5
> > Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> > ---
> > =C2=A0.../bitbake-user-manual-ref-variables.rst=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 | 3 ++-
> > =C2=A0lib/bb/cache.py=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 6 +++-=
--
> > =C2=A02 files changed, 5 insertions(+), 4 deletions(-)
> >=20
> > diff --git a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.=
rst b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
> > index e2cf5cd57a2..cdb2d74ee80 100644
> > --- a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
> > +++ b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
> > @@ -1184,7 +1184,8 @@ overview of their function and contents.
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ``bblayers.conf`` configuration fi=
le.
> > =C2=A0
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 To exclude a recipe from a world b=
uild using this variable, set the
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 variable to "1" in the recipe. Set it t=
o "0" to add it back to world build.
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 variable to True in the recipe. Set it =
to False to add it back to world
>=20
> For this patch and subsequent docs patches related to these changes, can =
you
> make sure to surround True/False with `` (i.e. ``True``). This is subtle =
but
> follows our standards + I think is clearer when reading.

I've updated the patch and will try and remember in future.

> I'm also working on refreshing other parts of the docs to mention boolean=
s.

Thanks. I was reasoning it was better to make the updates I have, even
if they needed further improvement in due course.

Cheers,

Richard
