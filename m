Received: from mailout4.zoneedit.com (mailout4.zoneedit.com [64.68.198.64])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4507.1797365396889743432
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 12:09:57 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: denix.org, ip: 64.68.198.64, mailfrom: denis@denix.org)
Received: from localhost (localhost [127.0.0.1])
	by mailout4.zoneedit.com (Postfix) with ESMTP id BF29540A47;
	Tue, 15 Dec 2026 20:09:55 +0000 (UTC)
Received: from mailout4.zoneedit.com ([127.0.0.1])
	by localhost (zmo14-pco.easydns.vpn [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id vm036v4EevFP; Tue, 15 Dec 2026 20:09:55 +0000 (UTC)
Received: from mail.denix.org (pool-100-15-87-159.washdc.fios.verizon.net [100.15.87.159])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mailout4.zoneedit.com (Postfix) with ESMTPSA id 6028240761;
	Tue, 15 Dec 2026 20:09:51 +0000 (UTC)
Received: by mail.denix.org (Postfix, from userid 1000)
	id 083F0164888; Tue, 15 Dec 2026 15:09:51 -0500 (EST)
Date: Tue, 15 Dec 2026 15:09:50 -0500
From: Denys Dmytriyenko <denis@denix.org>
To: richard.purdie@linuxfoundation.org
Cc: Peter Kjellerstedt <peter.kjellerstedt@axis.com>,
	bitbake-devel <bitbake-devel@lists.openembedded.org>,
	openembedded-core <openembedded-core@lists.openembedded.org>,
	openembedded-architecture <openembedded-architecture@lists.openembedded.org>
Subject: Re: [Openembedded-architecture] [bitbake-devel] Boolean values
 changes merged
Message-ID: <20261215200950.GO6542@denix.org>
References: <18F1420D6258DCE6.537320@lists.openembedded.org>
 <7fb2ec22cb5839f0ec82f8ba811537924f9890f3.camel@linuxfoundation.org>
 <DB5PR02MB102135728D67DD4E4E1D7A1D8EF5F2@DB5PR02MB10213.eurprd02.prod.outlook.com>
 <102d03f8d40978c901b37eb91a2ac2b9220165d7.camel@linuxfoundation.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <102d03f8d40978c901b37eb91a2ac2b9220165d7.camel@linuxfoundation.org>
User-Agent: Mutt/1.5.20 (2009-06-14)
Content-Transfer-Encoding: quoted-printable
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 20:10:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20589

On Tue, Dec 15, 2026 at 08:04:51PM +0000, Richard Purdie via openembedded=
-architecture wrote:
> On Tue, 2026-12-15 at 18:56 +0000, Peter Kjellerstedt wrote:
> > > -----Original Message-----
> > > From: Richard Purdie via openembedded-architecture
> > > <richard.purdie=3Dlinuxfoundation.org@lists.openembedded.org>
> > > Sent: den 15 december 2026 13:17
> > > To: bitbake-devel <bitbake-devel@lists.openembedded.org>;
> > > openembedded-core <openembedded-core@lists.openembedded.org>;
> > > openembedded-architecture
> > > <openembedded-architecture@lists.openembedded.org>
> > > Subject: Re: [Openembedded-architecture] [bitbake-devel] Boolean
> > > values changes merged
> > >=20
> > > On Mon, 2026-12-14 at 23:19 +0000, Richard Purdie via bitbake-devel
> > > wrote:
> > > > I just wanted to let people know, I merged the boolean type
> > > > support
> > > > into bitbake and updated OE-Core to use boolean values in many
> > > > places.
> > > >=20
> > > > It has been under discussion for a while, things felt ready. I
> > > > wanted
> > > > to do it now, before we get any closer to the holidays, rather
> > > > than
> > > > wait and then have to defer until January.
> > > >=20
> > > > I also wanted to keep it close to the layer changes, we may as
> > > > well
> > > > migrate these things together.
> > > >=20
> > > > The biggest impact is on task flags like nostamp and noexec.
> > > > Hopefully
> > > > things shouldn't be too hard to convert and core had the
> > > > significant
> > > > share of references. I did send migration patches for meta-
> > > > openembedded
> > > > and meta-virtualization since I had them from testing.
> > >=20
> > > I have a few extra changes I think we need to make, probably
> > > EXCLUDE_FROM_WORLD will have the most impact but I think we should
> > > also
> > > get it done now. I'll send these shortly.
> > >=20
> > > I was was asked for and agree a list of the changed variables would
> > > be
> > > useful. As things stand, I have changed or plan to change:
> > >=20
> > > BitBake
> > >=20
> > > BB_GENERATE_MIRROR_TARBALLS, BB_GENERATE_SHALLOW_TARBALLS
> > > BB_LOG_HOST_STAT_ON_FAILURE, BB_LOG_HOST_STAT_ON_INTERVAL
> > > EXCLUDE_FROM_WORLD
> > >=20
> > > BitBake Flags
> > >=20
> > > [noexec], [nostamp], [fakeroot], [manualfakeroot], [network],
> > > [selfstamp], [quieterrors]
> > > [func], [python], [task], [export], [unexport]
> > >=20
> > > OE-Core: build behaviour
> > >=20
> > > CCACHE_DISABLE, CLEANBROKEN, DEBUG_BUILD
> > > INHIBIT_DEFAULT_DEPS, INHIBIT_PACKAGE_DEBUG_SPLIT,
> > > INHIBIT_SYSROOT_STRIP
> > > SSTATE_SKIP_CREATION, SSTATE_VERIFY_SIG
> > > LICENSE_CREATE_PACKAGE, NPM_INSTALL_DEV,
> > > SBOM_CVE_CHECK_SHOW_WARNINGS
> > > UPSTREAM_CHECK_COMMITS, UPSTREAM_VERSION_UNKNOWN
> > >=20
> > > OE-Core: features
> > >=20
> > > GI_DATA_ENABLED, GIDOCGEN_ENABLED, GTKDOC_ENABLED,
> > > EXEWRAPPER_ENABLED,
> > > ENABLE_WIDEC, KCONFIG_CONFIG_ENABLE_MENUCONFIG,
> > > OVERLAYFS_ETC_CREATE_MOUNT_DIRS, OVERLAYFS_ETC_EXPOSE_LOWER,
> > > OVERLAYFS_ETC_USE_ORIG_INIT_NAME
> > >=20
> > > OE-Core: kernel, U-Boot and FIT
> > >=20
> > > KERNEL_DEBUG, KERNEL_DTBVENDORED, INITRAMFS_IMAGE_BUNDLE
> > > UBOOT_SIGN_ENABLE, UBOOT_INITIAL_ENV_BINARY,
> > > UBOOT_INITIAL_ENV_BINARY_REDUND, FIT_KERNEL_SIGN_ENABLE,
> > > FIT_SIGN_INDIVIDUAL
> > >=20
> > > OE-Core: testing
> > >=20
> > > TESTIMAGE_AUTO, QEMU_USE_KVM, PTEST_EXPECT_FAILURE
> > >=20
> > >=20
> > > and since we live in this brave new AI world, Claude suggests the
> > > following to find potential references that need fixing!
> > >=20
> > > VARS=3D'BB_GENERATE_MIRROR_TARBALLS|BB_GENERATE_SHALLOW_TARBALLS|BB=
_L
> > > OG_HOST_STAT_ON_FAILURE|BB_LOG_HOST_STAT_ON_INTERVAL|CCACHE_DISABLE
> > > |CLEANBROKEN|DEBUG_BUILD|ENABLE_WIDEC|EXCLUDE_FROM_WORLD|EXEWRAPPER
> > > _ENABLED|FIT_KERNEL_SIGN_ENABLE|FIT_SIGN_INDIVIDUAL|GIDOCGEN_ENABLE
> > > D|GI_DATA_ENABLED|GTKDOC_ENABLED|INHIBIT_DEFAULT_DEPS|INHIBIT_PACKA
> > > GE_DEBUG_SPLIT|INHIBIT_SYSROOT_STRIP|INITRAMFS_IMAGE_BUNDLE|KCONFIG
> > > _CONFIG_ENABLE_MENUCONFIG|KERNEL_DEBUG|KERNEL_DTBVENDORED|LICENSE_C
> > > REATE_PACKAGE|NPM_INSTALL_DEV|OVERLAYFS_ETC_CREATE_MOUNT_DIRS|OVERL
> > > AYFS_ETC_EXPOSE_LOWER|OVERLAYFS_ETC_USE_ORIG_INIT_NAME|PTEST_EXPECT
> > > _FAILURE|QEMU_USE_KVM|SBOM_CVE_CHECK_SHOW_WARNINGS|SSTATE_SKIP_CREA
> > > TION|SSTATE_VERIFY_SIG|TESTIMAGE_AUTO|UBOOT_INITIAL_ENV_BINARY|UBOO
> > > T_INITIAL_ENV_BINARY_REDUND|UBOOT_SIGN_ENABLE|UPSTREAM_CHECK_COMMIT
> > > S|UPSTREAM_VERSION_UNKNOWN'
> > > FLAGS=3D'noexec|nostamp|fakeroot|manualfakeroot|network|selfstamp|q=
ui
> > > eterrors|func|python|task|export|unexport|nodeprrecs'
> > > INC=3D"--include=3D*.bb --include=3D*.bbappend --include=3D*.bbclas=
s --
> > > include=3D*.inc --include=3D*.conf --include=3D*.py --include=3D*.s=
h"
> > > {
> > > =A0 grep -rnwE "$VARS" $INC .
> > > =A0 grep -rnE
> > > "\[($FLAGS)\]|VarFlag\([^)]*['\"]($FLAGS)['\"]|ARCHIVER_MODE\[(diff
> > > |dumpdata|recipe)\]" $INC . | grep -v 'PACKAGECONFIG\['
> > > } | if [ -n "$ALL" ]; then cat; else grep -vE
> > > "[:=3D]\s*(True|False)\s*$|getBool|, (True|False)\)|^\S+:\s*#"; fi
> > >=20
> > >=20
> > > Cheers,
> > >=20
> > > Richard
> >=20
> > It would be appreciated if the above script was available in the=20
> > openembedded-core repository, e.g., as=20
> > `scripts/contrib/identify-boolean-variables.sh` and kept up-to-date=20
> > with the variables as they are migrated. Because it is hard to keep=20
> > up with what variables have been updated... E.g., I ran the above=20
> > and started to update some of the variables in our layers, only to=20
> > realize that they had in fact not been updated yet on master, only=20
> > on master-next.
>=20
> The intent was to merge those sooner but I ran into a failure, meetings
> and real life. They will go in ASAP, sorry.

ALLOW_EMPTY?

--=20
Denys
