Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15555.1798048213249683963
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 09:50:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=jdMd7srb;
 spf=pass (domain: smile.fr, ip: 209.85.128.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so20502075e9.2
        for <bitbake-devel@lists.openembedded.org>; Wed, 23 Dec 2026 09:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1798048212; x=1798653012; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F3uvSzNydR8/d8zbehMRC45K/fNWsSUAUREG6IrsTMw=;
        b=jdMd7srbjULvLgwAamQs+DMXFY1saPYsM/5H+VaOvQF4MVVfj04aKOCTEEWzDkDNQz
         9G0xRLKpv5iTyJUiTRm4HcnQeWJraodaBq8w78PaMSVzkSOFbm2hrJiq/NbvpRYKhYc4
         RAZGncpZCDpl0pDXvlg5WsdHl2i+T3kDpcTJod4gYtmxqcO1Zhw8+YEKUX9r2wE8Pprs
         fSBgAySiairAmnaSDuXpXEVD2SeD6oIPRMvyb/Q9y0q/eoh0fEB5YA2G4MGEKo0dVOUe
         +5dD3f3PZ6AeBaKzjxsppugytaQsf1OYzL9FfVnPv5JHzwmonBy7hZ4vDlF49AJQ+A1Z
         mFrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048212; x=1798653012;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F3uvSzNydR8/d8zbehMRC45K/fNWsSUAUREG6IrsTMw=;
        b=OAMtNMJD/kURpeEfxVJdp1S+UQ5sdjxp+pZH7Dkq/FS7EpyVqaNJ1ZN3GzGLw5hZkg
         Of9EkRLSVU6rrIPSUC+ZOyOmCJQYBqunqc+ZuqB+R8vLNFjRkkwNYejxVHtpEeJq8wrh
         p6wP781gaFrRvn0Qf9TDTWeS8oZOaCT7NVopV5I3mIT0RKHXyl2xIsRR9ASSFnW/aWjw
         u1Mt9/43h9cGtIBtEjAzhNrwfZKPM6Jln2dWFLKoSkfA8MWBylZSCZgKsfqD2vZk+0F0
         x+aKzpQiO47xRYSII9Q0+N0t5Qgq4MQo4X5AOmMm35WTNab2/+YqDFf3eKFtpg/OgMgp
         uWbw==
X-Forwarded-Encrypted: i=1; AL+hErGZv5fuqCdr7hckhhHf2ZYNHjDTjBu2BcjNJC1YuuqaZ32H1OJPYP15k3Y4Y0HpV8pUZQT7v+4YsKVo3iKq@lists.openembedded.org
X-Gm-Message-State: AB4q+uHMaHJYCpaS1QZAF/+UZiBvekYWK3paa1GkV2I9eB05zU/0q5Ok
	8ozmsO48y+WSaGT3GREKiza+NYHCZhK8yWu4myKwJoIG08iZEnbew7uI/0wxQNLBucg=
X-Gm-Gg: AZFdTZdLP2NpFmOh1No9MryyiZdfwVlIGNrtdqlOD9w/FetrtcyifGmPCu9bSjr5inF
	qSIwn7LYnQASZkwsq68vhwNKcnteb2u7rFqX+g9WDXSVXx9fCVsod2P7yGstw8/Jpi9xJetRM3T
	dYpqc/mTCK5oclKfyZeheWkVibv9ksSgIGF5NvzpCDIoWbMX3ehyQna/DrvcE5lG55VRQsM9bkq
	melYZzZf6KOKudRmvdsy9v67D2hhzNFEg0Hre9xtOVXgNwtM8hGXDDmAWHYHQE8GgfHyv04oDKj
	6M1HVouDE9S/8d/Nmh7OlbQX2cVCKgVPUBSjS6MCu9Z+TqRrqxiDb1HFyxq34KeuswgXmd4Tpm+
	5oNqeEPUFsvVsR4qD92CBMOQX2T3vz+DtP4CEam6O2fD7T+VhdT4m2cwtIB+GQUdM41vvdATDOZ
	jbhQUoiE3WbVF0EaWbUSl1JxsV1mpy7NyfVfwiRr0UDmR7S7BtGiFnxy8+oDhfGhNdbj39Fl+Wg
	5vp6Qkt73HzRqCTqTJmrmbSkdi1A0Ysm42qhfPbX4LmI5xyTD2++rjawBgRuYJ2TzOAdaR47pBi
	XudhHy/ceFOWKmCUaFJKjJCidgb5qBOyS38+aHG13oC97l9DwCsYzvxnUwS8RQ8/bTxx5G6Bbck
	Di0O3kr8t8x9cFbln/J6u/Ns8I4z9tMEZziNEwYU=
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a349 with SMTP id 5b1f17b1804b1-4bdcf895608mr108327625e9.7.1798048211631;
        Wed, 23 Dec 2026 09:50:11 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm309123575e9.8.2026.12.23.09.50.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 09:50:11 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 18:50:10 +0100
Message-Id: <DNSAW8V1JSSU.HETXJWSXY811@smile.fr>
Subject: Re: [2.20][PATCH] fetch: Don't reuse the url data cached for a
 freed datastore
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <ricardo.salveti@oss.qualcomm.com>, "Richard Purdie"
 <richard.purdie@linuxfoundation.org>
To: "Filipe Pires" <filipe.pires@konsulko.com>,
 <bitbake-devel@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261223164201.496126-1-filipe.pires@konsulko.com>
In-Reply-To: <20261223164201.496126-1-filipe.pires@konsulko.com>
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 23 Dec 2026 17:50:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20654

On Wed Dec 23, 2026 at 5:42 PM CET, Filipe Pires wrote:
> From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
>
> The url data cache is keyed by the recipe file and id(d), and an entry
> stays after its datastore is freed. Python reuses the id of a freed
> object, so a new datastore of the same recipe can get the freed one's
> url data: its urls on top of the new ones, or silently its SRCREV.
>
> meta-qcom's oe-selftest has been flaky since oe-core 4746cd7138bc
> ("oeqa/utils/commands: use tinfoil in get_bb_vars"): back-to-back
> tinfoil sessions reuse one server, each parses a recipe in it, and the
> parsers forked later inherit its cache. A recipe whose BBCLASSEXTEND
> variants use different git urls then sometimes fails to parse:
>
>   The SRCREV_FORMAT variable must be set when multiple SCMs are used.
>   The SCMs are:
>   git://github.com/qualcomm-linux/kernel.git;nobranch=3D1;protocol=3Dhttp=
s
>   git://github.com/qualcomm-linux/kernel.git;branch=3Dqcom-next;protocol=
=3Dhttps
>
> Keep a weak reference to the datastore with each entry and only use the
> entry for that datastore. Dead entries stay in the cache, as before.
>
> A new test gives two datastores the same id and fails without this.
>
> Fixes: 9a5dd1be6339 ("fetch2: Fix urldata_cache key issues")
> AI-Generated: Uses Claude Code (Claude Fable 5.2)
> Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> (cherry picked from commit c53d66a5616529710e1d1f3e13501f3e38458c0d)
> Signed-off-by: Filipe Pires <filipe.pires@konsulko.com>
> ---
>  lib/bb/fetch/__init__.py |  9 +++++++--
>  lib/bb/tests/fetch.py    | 23 +++++++++++++++++++++++
>  2 files changed, 30 insertions(+), 2 deletions(-)

Hello,

FYI, I don't think your patches reached the list.

Be sure to be subscribed to the list so you avoid a manual moderation
step: https://lists.openembedded.org/g/bitbake-devel/

Regards,
--=20
Yoann Congal
Smile ECS

