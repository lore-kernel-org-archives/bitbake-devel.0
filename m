Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98776.1797337864394191831
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:31:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=HI994Gch;
 spf=pass (domain: gmail.com, ip: 209.85.167.44, mailfrom: martin.jansa@gmail.com)
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so366121e87.1
        for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 04:31:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797337862; cv=none;
        d=google.com; s=arc-20260327;
        b=BGvoGINHg58pEoOu1Q5zYK1062Hl1Zw+25Neduc3J2s0wL2xcE+/8JoBj2bp0AxzLU
         BocMR7nP/3hkxk6hJYqmoSUuU2YDi68PHLI7FzXHU8m+ll6pnXMSsJm6EtTsmHcJ3fGm
         sELq0uIc2hT8Lz9NlvXYSRfMn+pqP2ScP2fyeH9mibDA5p/iTX7dL70aEpWhXt4aZUd+
         FfEy9aFluLRyC1F8PywdWP3e9jn7teJZn8Zh4nfDna0G3k5mZ9o+rmjhdBBc9O6EaiTL
         sGOP2GAdRkWoxnERzYekhBqKoODuzh7Y6ggqaWpUAZBcf3p+bSBZ+9vDowEObty3D+mD
         o3wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0XbPFjXuhPv0E2rF07/JiU8CqrqAJ3SJYy/ttqr9f88=;
        fh=PbBoPFW0pIfEdDmd1xaUBGnUk+zNy3iZaCq33Djq0Nc=;
        b=PMK6gTJWcXGIfoJTYIe6jv0FCyROy+RnunsLz13js5gOJMUNng2rCL3U8LnDIaOqki
         mnee5A8fwDQ/nFeNzj0U8JaJA/jTjZfBYNIalbvraSH5Q/W6MC4sSnD/XcRSBm/sH+VX
         UQKl1P+kUTgxWBHt01sJRSkLokahFMSswgWjJ6egY0NwuGDnIddCG77EdA9MlVs7kbK6
         AZ8j/F0hdGUkisrUWwuWUTvTYFZzft4B7oShpcWrjQj8Ck4LyjhcWRrlpnWaQCjjPJ2H
         Fd9B5nzWUXsbVmvpSlQjV32uIZRcJffOf0aEulo8j8BlnZqjYp3EQnzbU9rK9hw9fOm4
         lLVQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797337862; x=1797942662; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0XbPFjXuhPv0E2rF07/JiU8CqrqAJ3SJYy/ttqr9f88=;
        b=HI994GchlTH4kHlejRtAnPtjJ5E0vzA+oB411hb1f2bfQJpTlw9iKS7592opRluXLO
         +82BNRo/+cV9eCw4gWiuglzD9vpBKKWCSkzAIak6n2RCpFwyEBYNDbNnZBlKcCzDoXMf
         gFZx3NiX6/3M0rgput1CYsfAatHa1cRmsR643UkyK+/O33czzrw7GpnfGGBq3HF2kcEz
         mjXZ626uXW/0Mr6m2LWr+yroPqqP5tJaYB1H5FpeRtjiiJYGLdU3NbmvfSL8FzVHdttE
         9bTIFH4hbxJNDZO9Ch/uc2m4XkR4cCvfLVtuUko99IAWy7gXU2CA8uv5r8Q56JSz7xxE
         fVGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337862; x=1797942662;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0XbPFjXuhPv0E2rF07/JiU8CqrqAJ3SJYy/ttqr9f88=;
        b=uHsh201H+URQwoBAPQTvGm90jFtF1RNEopPn2dUF1Gk2vFcvsn++BAws0VlMhiSJ0m
         CD+g4mEwWvan10g8drY9fYXNm7NAzl0LBcnonJD+KD/dV6Mki/L9HEOBgDLT0/7PQI7O
         tY8fVcbT17PARYXWN5Bd5fIwGRC3fZP4TaEb9HFRZ/zHliZXzLFCgPmt7LBtFkrODVlX
         agT0JkYtMAHkXSJ0z8bFdFlkKDIy4tFL9WjgzlAXPNtcHYtb4klBuHSdKbN6EPnBCIo7
         oZupI5ff+q8Ovzd8a330l6VAon8Mk8K2oJthgYdaf2lgx3dY83bW7BX7NZaoaw9BrPYJ
         SsCw==
X-Forwarded-Encrypted: i=1; AL+hErHOjMpvgtfHPC00Epeijqv/Jcl+hzpzQU6/1tt2aqrONlBsnnHRiXO9OEbU0N8QKlpWegsU+42SdE2Wp5ja@lists.openembedded.org
X-Gm-Message-State: AB4q+uHTMuXc965H+4hddzCLiU2stxPKPZzyugYpS04KQ+qek8lUGNgy
	26jpbTLDpMLAoQPlCBxOC0GeBYiHJaCX76BD1box6hRW20jm8rDVAXPngmkyXdc5iY/nm/IPl8x
	wq4mX1Ko2p5DDnfsTdGhkuEMiPeYf1HE=
X-Gm-Gg: AZFdTZd5wlheICR6KZ6gany0NX9+kHiRdZ1m0sv7ji4OwnE2cnNJ7hpe0YKdQKbPgX6
	N7TqBQ+69uWa9K/Au0ptO+DDXD3HOcXk71oB8QYoVtRdl+QxPP91SYxAKfaSUnVQxzRnHQuXoHg
	sexsoCpBpvQpiS+ODanIabOmLrA2hRJB7OokZdHh6ayDycOjWcrz38d2nQaiTd5betO2RxO2l+4
	nRJPDE346I124eVJJYmEJtst+FG0haIZylQl7EAItY4oGfyCvlUs1I7jtzuKCmo9lWLfXmX5FmZ
	YPWMwlX2+HgJIWTVEqwnvp5kCUzASMzhGAUMK+dtH3Nv7aMSxOlAf67OSLAf4i3Efx8b0FcmaZR
	RBfqzIVyJxm8B4fuZ3pbpnmShfskbJY6CSFv++1+C6CwwrOvsCPBr0Qdejcfk4Pgd3dfnV4rLLu
	rRT/Qz/mg8SCxj36aX1gSleW0uN8Z22AdBGYWZ3rA=
X-Received: by 2002:a05:6512:110f:b0:5c3:994a:404f with SMTP id
 2adb3069b0e04-5c53f06412emr789890e87.46.1797337862285; Tue, 15 Dec 2026
 04:31:02 -0800 (PST)
MIME-Version: 1.0
References: <18F1420D6258DCE6.537320@lists.openembedded.org>
 <7fb2ec22cb5839f0ec82f8ba811537924f9890f3.camel@linuxfoundation.org> <1F82DDD2-1D01-490F-9183-923242D8C6A6@arm.com>
In-Reply-To: <1F82DDD2-1D01-490F-9183-923242D8C6A6@arm.com>
From: Martin Jansa <martin.jansa@gmail.com>
Date: Tue, 15 Dec 2026 13:30:48 +0100
X-Gm-Features: Aa3M54qst7ZaK8Z7FyD4_8wSRQIihAGajHPAEvJ3qz6MWYVHJFw1DqkhBJJRQKw
Message-ID: <CA+chaQfgMVL9j+1bvzA9fhHdBRMYtz06BWFA4FYKtXEwN4prnA@mail.gmail.com>
Subject: Re: [Openembedded-architecture] [bitbake-devel] Boolean values
 changes merged
To: ross.burton@arm.com
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>, 
	bitbake-devel <bitbake-devel@lists.openembedded.org>, 
	openembedded-core <openembedded-core@lists.openembedded.org>, 
	openembedded-architecture <openembedded-architecture@lists.openembedded.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 12:31:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20580

On Tue, Dec 15, 2026 at 1:24=E2=80=AFPM Ross Burton via bitbake-devel
<ross.burton=3Darm.com@lists.openembedded.org> wrote:
>
> On 15 Dec 2026, at 12:16, Richard Purdie via openembedded-architecture <r=
ichard.purdie=3Dlinuxfoundation.org@lists.openembedded.org> wrote:
> >
> > CCACHE_DISABLE, CLEANBROKEN, DEBUG_BUILD
> > INHIBIT_DEFAULT_DEPS, INHIBIT_PACKAGE_DEBUG_SPLIT,
> > INHIBIT_SYSROOT_STRIP
> > SSTATE_SKIP_CREATION, SSTATE_VERIFY_SIG
> > LICENSE_CREATE_PACKAGE, NPM_INSTALL_DEV, SBOM_CVE_CHECK_SHOW_WARNINGS
> > UPSTREAM_CHECK_COMMITS, UPSTREAM_VERSION_UNKNOWN
>
> Sadly, UPSTREAM_CHECK_COMMITS and UPSTREAM_VERSION_UNKNOWN are not in fac=
t changed in master, unless you have local changes.

Yes and interesting that INHIBIT_PACKAGE_DEBUG_SPLIT is in the list
above, but INHIBIT_PACKAGE_STRIP isn't, neither is currently migrated
in master branch. Maybe you're planing to migrate both later?
