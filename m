Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5203.1797367490166327800
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 12:44:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@axis.com header.s=selector1 header.b=B3Fxf5nX;
 spf=pass (domain: axis.com, ip: 52.101.84.4, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VSVmMr/F/rmuYp/YmkfFyPvxQwxuQwSNHHsbZP0F0d2z+h9eWYjyRi5wYadNZldu/WJIlMfBk/WHqZ8NHL2gNaabqPNW6DmzuJoO/bL92cP0jNtMECo2uRFl5NU5HccoqcXst3z5hhRwVKlNO1BnLfDG54tDPH0Z5CMGfY2uY9mIDmrUWuduM38G9UX5Q83GcxPJYqD2aSCqAIJcUQcLI8N4LxymcGeQWzHcKYPUUKvTWxTq5AJ3Kxmv/eRuxKvJfF2dYnPRX3c4EGy7xtdImMn95EPiRDpqlbmiDM/7rhQ0acXxNdHdtxiwLqs/4Fya0G2WxO7VWG5+rLpIsfJMWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6z0bM5TNhBY6A6PnxfKigREnASekuKKdbfqdgeapRg0=;
 b=KqCZ9DtljJ2tNGeviGyT2UJjKBs0LLhj19/oV0GI6OU6Qmyh75zvfIiphLiF6/eIrswzt8CdfZkDjpZuiO/w2xIf+uQrm4iwzUIXOpPDvYAumymr9aEviK9DsBnj/uR1dsPykRIc2WGVh45wDMgiiWKiCqyI+jKAVCvm/VMj3c4JzwKj46/7EMK5if2AjIp0M25rPFJPYT7oGZS2E5IQVisukqeo2+dAjNAP3P/q8SV0Zlwzb3I5gPUm7fg1h5eFJxRDpRqoijNer2LKnCUMsKMGrlP2DmqrtnAIU13Hjj0J9TNUeVdqqpmxDKoeQZTDcTceI2yXEI69NhR1DlGYiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6z0bM5TNhBY6A6PnxfKigREnASekuKKdbfqdgeapRg0=;
 b=B3Fxf5nXs3lKWrljDF1HHeG5K3nDchA5CgcW4c9i0PbIX9YL8SUcUKIXICcM10K+xshTzEPnibb6Q66F+K7hjp/6bkMOS4gMIQDwuKnYd2xWPmUaPvYnW9LX49eVL2SKa8IpDok4oIe+7rdFaJUF9H/17EpOR65SClSYRN/FDuk=
Received: from DB5PR02MB10213.eurprd02.prod.outlook.com (2603:10a6:10:4a8::17)
 by BESPR02MB981581.eurprd02.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 20:44:46 +0000
Received: from DB5PR02MB10213.eurprd02.prod.outlook.com
 ([fe80::e5b6:b9a8:2a5d:e0cd]) by DB5PR02MB10213.eurprd02.prod.outlook.com
 ([fe80::e5b6:b9a8:2a5d:e0cd%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 20:44:45 +0000
From: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
To: Denys Dmytriyenko <denis@denix.org>, "richard.purdie@linuxfoundation.org"
	<richard.purdie@linuxfoundation.org>
CC: bitbake-devel <bitbake-devel@lists.openembedded.org>, openembedded-core
	<openembedded-core@lists.openembedded.org>, openembedded-architecture
	<openembedded-architecture@lists.openembedded.org>
Subject: RE: [Openembedded-architecture] [bitbake-devel] Boolean values
 changes merged
Thread-Topic: [Openembedded-architecture] [bitbake-devel] Boolean values
 changes merged
Thread-Index: AQHdjI43Iu/jEwVLZ02Uatw44eZMkLdecGWQgAAVlICAAAFlAIAACOIw
Date: Tue, 15 Dec 2026 20:44:45 +0000
Message-ID: <DB5PR02MB10213C0E6070FB56E12416CFBEF5F2@DB5PR02MB10213.eurprd02.prod.outlook.com>
References: <18F1420D6258DCE6.537320@lists.openembedded.org>
 <7fb2ec22cb5839f0ec82f8ba811537924f9890f3.camel@linuxfoundation.org>
 <DB5PR02MB102135728D67DD4E4E1D7A1D8EF5F2@DB5PR02MB10213.eurprd02.prod.outlook.com>
 <102d03f8d40978c901b37eb91a2ac2b9220165d7.camel@linuxfoundation.org>
 <20261215200950.GO6542@denix.org>
In-Reply-To: <20261215200950.GO6542@denix.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
x-ms-traffictypediagnostic: DB5PR02MB10213:EE_|BESPR02MB981581:EE_
x-ms-publictraffictype: Email
client-request-id: f3865706-1a14-4c9a-897d-cd85e1192754
request-id: 6a14ed77-0908-4a03-4183-08df5aec40ea
x-ms-office365-filtering-correlation-id: 6a14ed77-0908-4a03-4183-08df5aec40ea
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|38070700021|261026140227099003|10067099003|261022115727099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003|261102123227099003|261028144727099003|261102130727099003|261009223027099003|10063799003|6133799003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: 3C37HBOqV4+WZ5qqLFUimVoi70kQEp7XgI8O8knzwJOG9mWIctIvjWL1dodEj669hRGDlpu3Dp4ilexIpi3KSKp5B/BTGnukRMd8O1lfqHxD8iJGbZxqzbdV9akITQ9kSmV9PFmuWS/X6vwYYYbgFkU35F30+jSS7ijDtT06GrgAT5lyJokORg7EQedbVQFuDuJGxhJsN3W7QhzZzvb8Tx/mqrNXm2DO2TaZCEDQJsI6sv5zGcSs6oLaGtyy+cr5R1pK6tH6Ubx7eEqnuqCp6H43citl1EqkLgSHmMQ76roQB6NtV8go8nkegiTeTmvZBOEF+ZG9joX+d2mV25eVKBXku3ASwaj2RW3Pnp+HaSxflvqNL8dSmVWnFUE/TWxuH7BRWMsJdBpWjqBfr2P4q6o9zS+jcXktoXlCEXrdaDw0gh64mQBgDfe1hOk3IlIpr8cNdjPBGilMjp6mjY7ZI5CWSYXMO4y/vpm3ebqrSmb5cVYXs0YKWaQZYy3tjPpqpb4A9Zr8LhvuSkQTMDwujghPO0ld2j3bcQx3L5JY6ruuqgmkVZqWh2dgBEmKlpDjVRMRHFnQkt8pF2YKguAA9rCjjK6B3gasM2Iz/LVDYAPylwWezvvNMcA1gTKg6p7MUOivcpOQYXBWmRbZfVjd3ZZC8StgQj5hzbehJ8COAfCRG0Hoa/YY3GwGpa9iFaKIgR2Yd83vQbuE3PpeHghAst7xrw3gMO9Ao8QVDjKuhqM=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(38070700021)(261026140227099003)(10067099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261028144727099003)(261102130727099003)(261009223027099003)(10063799003)(6133799003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?MHHfjP/Tsd19tqvMuw8x40//I5DsAXGDObvcSjqpDeEzsf7niZU8kdwe09?=
 =?iso-8859-1?Q?1NJpePJsjOA6hSpU2uljzCd1TiOCMPnj3NF8oncK9ZrT3D4jrWUs2BLyLI?=
 =?iso-8859-1?Q?kpr8kfpu2hPSu4JZz4lRPi+20LmD0hvwfbKNzC6W2c0nupnbah6OfARSZJ?=
 =?iso-8859-1?Q?3jeVS/2Vys5wIPZxzDnkdQ/B5UFLd1MQ9tl6pf40EaexD+wiIwoQf5Ci7E?=
 =?iso-8859-1?Q?CkZ+fItiWeA4Iay4+jOPF19LE/PHwZUCYhYZ1yDGIXQ9XICXdcPjx8MP8I?=
 =?iso-8859-1?Q?lWT9OEq+8Ij8rk5HZ3gBsCRYsgxAFGq7l3rb3tIghfvdunAU1wJvLKxMFH?=
 =?iso-8859-1?Q?kXfPWz3gM08oAD8ugt94euz6KlXAW3pB0cMJPDBKP2aLszNU5i/iVnMraj?=
 =?iso-8859-1?Q?r1K8fNYEUGlzGiXZfuNZqTjXuaQW4UKr95m2XumdLmZCbOtunfmK9nTC3m?=
 =?iso-8859-1?Q?RK4cQLRCb8Y67pcxT0aGdxESgKXjfZSClZeGAj3pr8mFlQBu1ets3BTEGf?=
 =?iso-8859-1?Q?VzUO48cWXsQRw6gUFyfc43zDClshYRL9d89ob57In2UaDxQbZ2Ub9GXvDC?=
 =?iso-8859-1?Q?7IMex1CLsuojgbCFUNakkEfRlFT82pWV2x98VklgAeBnobjC7jftPw1AKH?=
 =?iso-8859-1?Q?AC4qraBvbRid6DOvD3GwMY8+SZ5s9TBIQiKWrguIoJrg5TLoR/NxgNCZDq?=
 =?iso-8859-1?Q?0FT8y7WWw5M6ecOfAfeJ0vt4gl+uHa52NtHWO+f7PZqyZxn+lJWbTuH/9X?=
 =?iso-8859-1?Q?SIF8KJegSRgmj/UCST7MfUyMyQ1fHAifPNuNhqbowrQ+fX4ZCpRC+/aGbv?=
 =?iso-8859-1?Q?IWbFzn/DRzl0HwJv8IHuXHzxO0HLp4zG2bToXiyTJgq/+8wk0QQ8X3EIM1?=
 =?iso-8859-1?Q?x/mjVS4P5xu22YvoEI5E/A3J65LWK3b8w1f6iXQwaZfdj7ukhFZVJVkxBt?=
 =?iso-8859-1?Q?W30UK/frm7chSVFEl5N9MzT0gJ/CPnLdLobkbfDojMo2RhOsRXf59YtF28?=
 =?iso-8859-1?Q?T6qCDNvJz2Ap4gD3gKcZx4YlpwC0eemckJWyzBVEg9K7ghkVQ0VkthkMmR?=
 =?iso-8859-1?Q?UwryjvEyGqosPiDmy9sT3kiq+NQ+5R4Xju50KpeUvRNLBlRVaZyXgL5bdf?=
 =?iso-8859-1?Q?ShdkvYR+RtpkeNA+f6TiGU8XD6Hqy2LZqW3IuKTlPsLNA9derXo6yFGNSy?=
 =?iso-8859-1?Q?2xs7VFMJna0U4SJi3viqhs7ehLsMsRVOpcDCJeOBecdK/YMXueEfBVEXkW?=
 =?iso-8859-1?Q?sM3PlgzFji7SRbCUhEDlkCCCgzJEZe2O8Nw7fl6PrVYWrxjEEDzcSUKb/b?=
 =?iso-8859-1?Q?f3kcHjl1oadGxIsaWz7dvydj4KGFPfOD+dKDg4qRcIdMST7XVQ/mbFhOsY?=
 =?iso-8859-1?Q?i9ZVvg1GfdEwAwJUCu6/I5kskN6eoBjijnVm5OtwHN3zsE+J0GKdt1HCFu?=
 =?iso-8859-1?Q?rpF0FhQ5DAvqt2C1VviLGp4ybjpMBHweDU5X1vPEjMuygvBoyerp1yqKig?=
 =?iso-8859-1?Q?5sYlhrrel9A6foLVLE1N9/yRkEW+xkGw9WPTti44t0G9XptHQh6jxL1uBZ?=
 =?iso-8859-1?Q?mnDKEgvDs0WKlaMXmr8K6gfQ/F7+3lK0nN0Hmyg+ejC1Sxp5S8l1U7i8UG?=
 =?iso-8859-1?Q?0K1GDMLT6JwUusMwBbPcJfsZhDrcjdhVxauZ/oVyY5pjr6ZymuuoSUyEk0?=
 =?iso-8859-1?Q?zfUTCcENqq4jcW9jec+cvVmMp4Fw9H6as6P2XtPJoo3GctsaAqta2c+1id?=
 =?iso-8859-1?Q?Wl6DpZjMmnWAKuvKExPWSa1Qg=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB5PR02MB10213.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a14ed77-0908-4a03-4183-08df5aec40ea
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 20:44:45.6532
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kS8fdXSIGpUjWxAYUDVzjoPlkwNRFjz3q0RYTtNNsP92F9S0jjg9d7SCxZr3Amqr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR02MB981581
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 20:44:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20590

> -----Original Message-----
> From: Denys Dmytriyenko <denis@denix.org>
> Sent: den 15 december 2026 21:10
> To: richard.purdie@linuxfoundation.org
> Cc: Peter Kjellerstedt <peter.kjellerstedt@axis.com>; bitbake-devel <bitb=
ake-devel@lists.openembedded.org>; openembedded-core <openembedded-core@lis=
ts.openembedded.org>; openembedded-architecture <openembedded-architecture@=
lists.openembedded.org>
> Subject: Re: [Openembedded-architecture] [bitbake-devel] Boolean values c=
hanges merged
>=20
> On Tue, Dec 15, 2026 at 08:04:51PM +0000, Richard Purdie via openembedded=
-architecture wrote:
> > On Tue, 2026-12-15 at 18:56 +0000, Peter Kjellerstedt wrote:
> > > > -----Original Message-----
> > > > From: Richard Purdie via openembedded-architecture
> > > > <richard.purdie=3Dlinuxfoundation.org@lists.openembedded.org>
> > > > Sent: den 15 december 2026 13:17
> > > > To: bitbake-devel <bitbake-devel@lists.openembedded.org>;
> > > > openembedded-core <openembedded-core@lists.openembedded.org>;
> > > > openembedded-architecture
> > > > <openembedded-architecture@lists.openembedded.org>
> > > > Subject: Re: [Openembedded-architecture] [bitbake-devel] Boolean
> > > > values changes merged
> > > >
> > > > On Mon, 2026-12-14 at 23:19 +0000, Richard Purdie via bitbake-devel
> > > > wrote:
> > > > > I just wanted to let people know, I merged the boolean type
> > > > > support
> > > > > into bitbake and updated OE-Core to use boolean values in many
> > > > > places.
> > > > >
> > > > > It has been under discussion for a while, things felt ready. I
> > > > > wanted
> > > > > to do it now, before we get any closer to the holidays, rather
> > > > > than
> > > > > wait and then have to defer until January.
> > > > >
> > > > > I also wanted to keep it close to the layer changes, we may as
> > > > > well
> > > > > migrate these things together.
> > > > >
> > > > > The biggest impact is on task flags like nostamp and noexec.
> > > > > Hopefully
> > > > > things shouldn't be too hard to convert and core had the
> > > > > significant
> > > > > share of references. I did send migration patches for meta-
> > > > > openembedded
> > > > > and meta-virtualization since I had them from testing.
> > > >
> > > > I have a few extra changes I think we need to make, probably
> > > > EXCLUDE_FROM_WORLD will have the most impact but I think we should
> > > > also
> > > > get it done now. I'll send these shortly.
> > > >
> > > > I was was asked for and agree a list of the changed variables would
> > > > be
> > > > useful. As things stand, I have changed or plan to change:
> > > >
> > > > BitBake
> > > >
> > > > BB_GENERATE_MIRROR_TARBALLS, BB_GENERATE_SHALLOW_TARBALLS
> > > > BB_LOG_HOST_STAT_ON_FAILURE, BB_LOG_HOST_STAT_ON_INTERVAL
> > > > EXCLUDE_FROM_WORLD
> > > >
> > > > BitBake Flags
> > > >
> > > > [noexec], [nostamp], [fakeroot], [manualfakeroot], [network],
> > > > [selfstamp], [quieterrors]
> > > > [func], [python], [task], [export], [unexport]
> > > >
> > > > OE-Core: build behaviour
> > > >
> > > > CCACHE_DISABLE, CLEANBROKEN, DEBUG_BUILD
> > > > INHIBIT_DEFAULT_DEPS, INHIBIT_PACKAGE_DEBUG_SPLIT,
> > > > INHIBIT_SYSROOT_STRIP
> > > > SSTATE_SKIP_CREATION, SSTATE_VERIFY_SIG
> > > > LICENSE_CREATE_PACKAGE, NPM_INSTALL_DEV,
> > > > SBOM_CVE_CHECK_SHOW_WARNINGS
> > > > UPSTREAM_CHECK_COMMITS, UPSTREAM_VERSION_UNKNOWN
> > > >
> > > > OE-Core: features
> > > >
> > > > GI_DATA_ENABLED, GIDOCGEN_ENABLED, GTKDOC_ENABLED,
> > > > EXEWRAPPER_ENABLED,
> > > > ENABLE_WIDEC, KCONFIG_CONFIG_ENABLE_MENUCONFIG,
> > > > OVERLAYFS_ETC_CREATE_MOUNT_DIRS, OVERLAYFS_ETC_EXPOSE_LOWER,
> > > > OVERLAYFS_ETC_USE_ORIG_INIT_NAME
> > > >
> > > > OE-Core: kernel, U-Boot and FIT
> > > >
> > > > KERNEL_DEBUG, KERNEL_DTBVENDORED, INITRAMFS_IMAGE_BUNDLE
> > > > UBOOT_SIGN_ENABLE, UBOOT_INITIAL_ENV_BINARY,
> > > > UBOOT_INITIAL_ENV_BINARY_REDUND, FIT_KERNEL_SIGN_ENABLE,
> > > > FIT_SIGN_INDIVIDUAL
> > > >
> > > > OE-Core: testing
> > > >
> > > > TESTIMAGE_AUTO, QEMU_USE_KVM, PTEST_EXPECT_FAILURE
> > > >
> > > >
> > > > and since we live in this brave new AI world, Claude suggests the
> > > > following to find potential references that need fixing!
> > > >
> > > > VARS=3D'BB_GENERATE_MIRROR_TARBALLS|BB_GENERATE_SHALLOW_TARBALLS|BB=
_L
> > > > OG_HOST_STAT_ON_FAILURE|BB_LOG_HOST_STAT_ON_INTERVAL|CCACHE_DISABLE
> > > > |CLEANBROKEN|DEBUG_BUILD|ENABLE_WIDEC|EXCLUDE_FROM_WORLD|EXEWRAPPER
> > > > _ENABLED|FIT_KERNEL_SIGN_ENABLE|FIT_SIGN_INDIVIDUAL|GIDOCGEN_ENABLE
> > > > D|GI_DATA_ENABLED|GTKDOC_ENABLED|INHIBIT_DEFAULT_DEPS|INHIBIT_PACKA
> > > > GE_DEBUG_SPLIT|INHIBIT_SYSROOT_STRIP|INITRAMFS_IMAGE_BUNDLE|KCONFIG
> > > > _CONFIG_ENABLE_MENUCONFIG|KERNEL_DEBUG|KERNEL_DTBVENDORED|LICENSE_C
> > > > REATE_PACKAGE|NPM_INSTALL_DEV|OVERLAYFS_ETC_CREATE_MOUNT_DIRS|OVERL
> > > > AYFS_ETC_EXPOSE_LOWER|OVERLAYFS_ETC_USE_ORIG_INIT_NAME|PTEST_EXPECT
> > > > _FAILURE|QEMU_USE_KVM|SBOM_CVE_CHECK_SHOW_WARNINGS|SSTATE_SKIP_CREA
> > > > TION|SSTATE_VERIFY_SIG|TESTIMAGE_AUTO|UBOOT_INITIAL_ENV_BINARY|UBOO
> > > > T_INITIAL_ENV_BINARY_REDUND|UBOOT_SIGN_ENABLE|UPSTREAM_CHECK_COMMIT
> > > > S|UPSTREAM_VERSION_UNKNOWN'
> > > > FLAGS=3D'noexec|nostamp|fakeroot|manualfakeroot|network|selfstamp|q=
ui
> > > > eterrors|func|python|task|export|unexport|nodeprrecs'
> > > > INC=3D"--include=3D*.bb --include=3D*.bbappend --include=3D*.bbclas=
s --
> > > > include=3D*.inc --include=3D*.conf --include=3D*.py --include=3D*.s=
h"
> > > > {
> > > > =A0 grep -rnwE "$VARS" $INC .
> > > > =A0 grep -rnE
> > > > "\[($FLAGS)\]|VarFlag\([^)]*['\"]($FLAGS)['\"]|ARCHIVER_MODE\[(diff
> > > > |dumpdata|recipe)\]" $INC . | grep -v 'PACKAGECONFIG\['
> > > > } | if [ -n "$ALL" ]; then cat; else grep -vE
> > > > "[:=3D]\s*(True|False)\s*$|getBool|, (True|False)\)|^\S+:\s*#"; fi
> > > >
> > > >
> > > > Cheers,
> > > >
> > > > Richard
> > >
> > > It would be appreciated if the above script was available in the
> > > openembedded-core repository, e.g., as
> > > `scripts/contrib/identify-boolean-variables.sh` and kept up-to-date
> > > with the variables as they are migrated. Because it is hard to keep
> > > up with what variables have been updated... E.g., I ran the above
> > > and started to update some of the variables in our layers, only to
> > > realize that they had in fact not been updated yet on master, only
> > > on master-next.
> >
> > The intent was to merge those sooner but I ran into a failure, meetings
> > and real life. They will go in ASAP, sorry.

No worries. I used `git log --oneline` instead to see what has actually=20
been integrated to master.

>=20
> ALLOW_EMPTY?

There are commits for it on master-next so I would assume it is just a=20
matter of time.

> --
> Denys

//Peter

