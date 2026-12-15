Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98564.1797337022983280622
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:17:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=SAWc7cZk;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.42, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so7093375e9.1
        for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 04:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797337021; x=1797941821; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G+KbV2uwmYyKnGmSmTtieJUMvIr/EEAEvHRwh4lCKGY=;
        b=SAWc7cZkaWUMxYKeL9Q9bu3q7o0GKTniOhXQG53e0j6BHGUxJCPswQVgNuQdRS1ex3
         jV/ljExVNSjYdydj1D8us0KLANkqTL+eLsoHrHex2ungw8Cb0F1nnsHHkm3s21l9hZiR
         EWPzXTszayyJ+i9plAzqc4vMGRaZyl71MzH6k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337021; x=1797941821;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+KbV2uwmYyKnGmSmTtieJUMvIr/EEAEvHRwh4lCKGY=;
        b=IBw2jIKvRDYHImXyXUudh+t9tFqe+xD5LFu6j9jMf0fcTK6kFN6cYFzZE8p/aDomUi
         IHvQSdZBLELAzJs5IBxvgJNMIJJF8C+l8Dy1e7x5yQ0HZc5JjKd6qRnxAZ3oNYIz13ut
         yzYFIYIuOwS9Moe1LWz0J/k4g5HDRjCHNf1wdApkEBnfcp5AQfM4WAhOvcAyRPeO4N47
         GNr2M2ZmpwwC/Qr9+/kQ3zyE3IIUaTM7w+K893BH7AtI3MVRj6iantNv/Of0Z7EnH6KA
         uQOTTNu9fGqHduVHU21U6LcP7LkJ9J8maUFtJZjQd8+po9n5a6cmmb+lJxTRLoGGLGyc
         yFqA==
X-Gm-Message-State: AB4q+uEv5SkU3Q73bptr7fDnW2v81Kl/MRXSyM3vhQjOaUexdiFfaTC8
	4jAjRcm3tPdQU2/vg6yvo5KUQX4bfpoY8Zm/hptYQibS/AHw+5ht6ctlgU+AJ1+YJvSKQ74Q5Jf
	PeZ30Msg=
X-Gm-Gg: AZFdTZeLdbOSb2NdXQxa+EIdjVjV3zgs3a2NH6/wVuwLIfrWg+3yyDGw1EyH5CjvTI0
	5x0cK7/3aMIfMotU3YWITSlLjuMy+1hTyMsG1fASJBmztQioVCXhlAKJMZkGtVKpITkcf/2zOKo
	YaOBxnGsgT5uLyhXf9+TDx2R0WuaHXIRy84yYy/jc11pYaFb4znnM/jYdkjIk07PO3FWLVT5d+d
	EbKR+EsugCFSAtFPiACgiMbHq53CumpPsnzxnYkQqkGodSfFIqLBJF7AkqrtQxFmgCFLti0vDc4
	lP+9SeH7DAe+fqhvt7mxad8Edq9tR5lhpIFtB/6NtZZmAu4KC7ca/n2n/NiRYaiQ5lXIFa/xqmH
	jMknV8cmXRCl9DTiOntCi2MHN/t1nPJdf7RdlEejK1q2eG35fUrszhHJ3aNSayaCmqK87ECN/DU
	HyuZ34Vz4b7aeepasZcIZh1IZ3nKOkwkKyqTOH0g1AAzR9FFQEVrHrx373ieewtTb7MeqjBGIHe
	GRu1DyD5JoVUzirBW+veVy4WZ94Jxge33KvAeq/rLRRi9Q0C6Onpl9FhvLAQpU3PikMn3ucJut5
	JPdoDBQ5UGHAsXKYulLV8BAkiaFsYpJCkcI9RyR73SZ7BPuWBR8c5B9yz3bQkwGrPnMpwv6OjAu
	wD562AgFihqK3nhg=
X-Received: by 2002:a05:600c:b8d:b0:4bc:2f0e:b8 with SMTP id 5b1f17b1804b1-4bc36785d6fmr191593445e9.0.1797337021266;
        Tue, 15 Dec 2026 04:17:01 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:bee:5c92:494d:deb6? ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f2952fcsm3242064f8f.49.2026.12.15.04.17.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:17:00 -0800 (PST)
Message-ID: <7fb2ec22cb5839f0ec82f8ba811537924f9890f3.camel@linuxfoundation.org>
Subject: Re: [bitbake-devel] Boolean values changes merged
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel <bitbake-devel@lists.openembedded.org>, openembedded-core
	 <openembedded-core@lists.openembedded.org>, openembedded-architecture
	 <openembedded-architecture@lists.openembedded.org>
Date: Tue, 15 Dec 2026 12:16:59 +0000
In-Reply-To: <18F1420D6258DCE6.537320@lists.openembedded.org>
References: <18F1420D6258DCE6.537320@lists.openembedded.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 12:17:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20576

On Mon, 2026-12-14 at 23:19 +0000, Richard Purdie via bitbake-devel wrote:
> I just wanted to let people know, I merged the boolean type support
> into bitbake and updated OE-Core to use boolean values in many places.
>=20
> It has been under discussion for a while, things felt ready. I wanted
> to do it now, before we get any closer to the holidays, rather than
> wait and then have to defer until January.=C2=A0
>=20
> I also wanted to keep it close to the layer changes, we may as well
> migrate these things together.
>=20
> The biggest impact is on task flags like nostamp and noexec. Hopefully
> things shouldn't be too hard to convert and core had the significant
> share of references. I did send migration patches for meta-openembedded
> and meta-virtualization since I had them from testing.

I have a few extra changes I think we need to make, probably
EXCLUDE_FROM_WORLD will have the most impact but I think we should also
get it done now. I'll send these shortly.

I was was asked for and agree a list of the changed variables would be
useful. As things stand, I have changed or plan to change:

BitBake

BB_GENERATE_MIRROR_TARBALLS, BB_GENERATE_SHALLOW_TARBALLS
BB_LOG_HOST_STAT_ON_FAILURE, BB_LOG_HOST_STAT_ON_INTERVAL
EXCLUDE_FROM_WORLD

BitBake Flags

[noexec], [nostamp], [fakeroot], [manualfakeroot], [network],
[selfstamp], [quieterrors]
[func], [python], [task], [export], [unexport]

OE-Core: build behaviour

CCACHE_DISABLE, CLEANBROKEN, DEBUG_BUILD
INHIBIT_DEFAULT_DEPS, INHIBIT_PACKAGE_DEBUG_SPLIT,
INHIBIT_SYSROOT_STRIP
SSTATE_SKIP_CREATION, SSTATE_VERIFY_SIG
LICENSE_CREATE_PACKAGE, NPM_INSTALL_DEV, SBOM_CVE_CHECK_SHOW_WARNINGS
UPSTREAM_CHECK_COMMITS, UPSTREAM_VERSION_UNKNOWN

OE-Core: features

GI_DATA_ENABLED, GIDOCGEN_ENABLED, GTKDOC_ENABLED, EXEWRAPPER_ENABLED,
ENABLE_WIDEC, KCONFIG_CONFIG_ENABLE_MENUCONFIG,
OVERLAYFS_ETC_CREATE_MOUNT_DIRS, OVERLAYFS_ETC_EXPOSE_LOWER,
OVERLAYFS_ETC_USE_ORIG_INIT_NAME

OE-Core: kernel, U-Boot and FIT

KERNEL_DEBUG, KERNEL_DTBVENDORED, INITRAMFS_IMAGE_BUNDLE
UBOOT_SIGN_ENABLE, UBOOT_INITIAL_ENV_BINARY,
UBOOT_INITIAL_ENV_BINARY_REDUND, FIT_KERNEL_SIGN_ENABLE,
FIT_SIGN_INDIVIDUAL

OE-Core: testing

TESTIMAGE_AUTO, QEMU_USE_KVM, PTEST_EXPECT_FAILURE


and since we live in this brave new AI world, Claude suggests the
following to find potential references that need fixing!

VARS=3D'BB_GENERATE_MIRROR_TARBALLS|BB_GENERATE_SHALLOW_TARBALLS|BB_LOG_HOS=
T_STAT_ON_FAILURE|BB_LOG_HOST_STAT_ON_INTERVAL|CCACHE_DISABLE|CLEANBROKEN|D=
EBUG_BUILD|ENABLE_WIDEC|EXCLUDE_FROM_WORLD|EXEWRAPPER_ENABLED|FIT_KERNEL_SI=
GN_ENABLE|FIT_SIGN_INDIVIDUAL|GIDOCGEN_ENABLED|GI_DATA_ENABLED|GTKDOC_ENABL=
ED|INHIBIT_DEFAULT_DEPS|INHIBIT_PACKAGE_DEBUG_SPLIT|INHIBIT_SYSROOT_STRIP|I=
NITRAMFS_IMAGE_BUNDLE|KCONFIG_CONFIG_ENABLE_MENUCONFIG|KERNEL_DEBUG|KERNEL_=
DTBVENDORED|LICENSE_CREATE_PACKAGE|NPM_INSTALL_DEV|OVERLAYFS_ETC_CREATE_MOU=
NT_DIRS|OVERLAYFS_ETC_EXPOSE_LOWER|OVERLAYFS_ETC_USE_ORIG_INIT_NAME|PTEST_E=
XPECT_FAILURE|QEMU_USE_KVM|SBOM_CVE_CHECK_SHOW_WARNINGS|SSTATE_SKIP_CREATIO=
N|SSTATE_VERIFY_SIG|TESTIMAGE_AUTO|UBOOT_INITIAL_ENV_BINARY|UBOOT_INITIAL_E=
NV_BINARY_REDUND|UBOOT_SIGN_ENABLE|UPSTREAM_CHECK_COMMITS|UPSTREAM_VERSION_=
UNKNOWN'
FLAGS=3D'noexec|nostamp|fakeroot|manualfakeroot|network|selfstamp|quieterro=
rs|func|python|task|export|unexport|nodeprrecs'
INC=3D"--include=3D*.bb --include=3D*.bbappend --include=3D*.bbclass --incl=
ude=3D*.inc --include=3D*.conf --include=3D*.py --include=3D*.sh"
{
  grep -rnwE "$VARS" $INC .
  grep -rnE "\[($FLAGS)\]|VarFlag\([^)]*['\"]($FLAGS)['\"]|ARCHIVER_MODE\[(=
diff|dumpdata|recipe)\]" $INC . | grep -v 'PACKAGECONFIG\['
} | if [ -n "$ALL" ]; then cat; else grep -vE "[:=3D]\s*(True|False)\s*$|ge=
tBool|, (True|False)\)|^\S+:\s*#"; fi


Cheers,

Richard
