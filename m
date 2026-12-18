Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9412.1797596820879467410
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:27:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xoDp1+Bt;
 spf=pass (domain: gmail.com, ip: 209.85.221.45, mailfrom: cristi.dutescu@gmail.com)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so1184633f8f.2
        for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 04:27:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797596819; cv=none;
        d=google.com; s=arc-20260327;
        b=qPOtQIwb7MnhECMmgCWnki4St9oRbqwtVx5a14Ycsa3XHfOQIzadlEUAfUdadlvbxD
         Xdp9VUMs0ZSwUJ12vn5gaUXlX7NVX58hIy3JDOwGRoTAoYtohSifcetfDD8mDhq/CSfr
         LyIJDx4DWLk49g6S6o1hf8irbKNZqDPENwXTeDkKkrDvvjBEg7RJ62vLqWXA/v3XNm4P
         1mH7aR7Y0QwBcFSi5Ussz3qjhsgPkui2Q6yG/6VinnjYKnF9RSp9nRtz7rjOILgYqK/4
         Z+SM8xWJXa76FBcLFVmMVyxD1YCLQ9t5YbRBOEx9ZbEEKFHjlOqv351DyocL6Ancmie2
         5ORw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RJGewdeC+KxmK3d6KsrifuCLDv+Gwz3G+UYPlV44pPQ=;
        fh=ta5ijDFSZuDy+MywsPOOwQRk4I0AWHUILJseZLfXEx8=;
        b=ZzfT432Bk7/NaLjA5XeKIjPZGetseQUemBKsfAv7S5+zRRkbyuxc/zA9obMWykkqul
         HHO0OsL9JI4Vyzo+xS7tcqgpmJADBeXQ2d6fM/q8Bj3fiUtxGJO4MVSa70jX5Ijnw02j
         sbNud5Q7jrhD10jFW9xtvS2UWnkRd/8LM5ey0YTmDxG1D5Fo99qkyWUcc88QrKu2kEiS
         uIkKa8rBaNUfLMAtHNvyr92XXzSzAPOgksgeVoiLijX8zs+wBydVG+HnO3vQJgNIEvdX
         qkwZfPZ5qVLZTNZ4E4+SCjTSoBkm9ZDDxXS9uHSs+KjsulkKvGr03wjGonwXwQ2tg4Rp
         BFeA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797596819; x=1798201619; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RJGewdeC+KxmK3d6KsrifuCLDv+Gwz3G+UYPlV44pPQ=;
        b=xoDp1+BtC+ckPukdnWwoDy0cZR7bquZeVh5zAOKsXSFFowagkpCE1ljc33kWeStiCG
         Geo4+s6Za1FNVpb4k/Vx3y1qDWLtihTgjdztChSdr+rKZjg4OOfVFBJgGL1Q223s247C
         yIMn6mvTry5hG8PSoX8x0E6XNcDSjTnXzfwZL9J3dGloA1Z15tayUf0hgmwpWe/qG65m
         BeWiP4Y8jh2X2x9WL1jQPQuppuzvSLPOa6xlO67NISCml9c9ceLa5XSRs70jFrCesFg8
         fODrHtybDtHS4yh7ofIFnSFoWswVFrHelPRxKZZ1Ohf2opO2p2QfEwQXFMP2KvvKk2+Q
         P/uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596819; x=1798201619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RJGewdeC+KxmK3d6KsrifuCLDv+Gwz3G+UYPlV44pPQ=;
        b=2AGTGWLnCUPTON/5tqgvi5IONT/kM9bJh4H6rHB+uKqK5qJreaIQRiAhX/4mLbW4+l
         wMr65M6mzPQlIjFDNSm5yDojH4TPTP8EjLiV3LStroTR8dJpWXHIY/phIy7QDeO/PsUo
         u5irhPdJ1By/Angk6yMdbc4W462qYEBFQDPmnsgVE5E406b0EQkATGl6zaXvTI8x1pBo
         TyZiLzXS5fJaX8Qd2nn00XH5aNuvhg/4fw2Ntnn9dhkBCuzB7kt1ek9bIFPtSnjjANVs
         ucMDRajfb5L+hTiCMK0d87GirvuRspSKLYghI1+BvnhmRP6KDQae5Wjmd3Az8lS3fpeY
         Cjbg==
X-Gm-Message-State: AB4q+uEqkK0fz5BGP8XsDsdMkH0yVQULitqs+ZfS8bpC3LcXHteZccYC
	LMLWhw0mThn7mDn7PJojZ90ArCeJMId19Jpe5++/fqsUZsvphR36h3wPDkSaZGZKW6Ql+z+3PsX
	ssYHCv8f8glCfz58ZgyzapUgFtNHvaig=
X-Gm-Gg: AZFdTZd2sgjiKbAl1wfgoSXzSLsbd/yd/ITD1Dv+//tBVqHpLMf5ZDVcp4q+2TR43q9
	oOuGGxTtZtKfy/lfEf7t60lmGVEl8uxr1tQ44dGBNgonzl7UcSm3po9Qd2Z0+c7iM3PCdUm9HCN
	WI7v+A+v5pFJp5tRf69N95xWrpwbTCfg3vqTmrYu8s8OLJxOmuU0J6uOdmNWsgj4E5zkbRvjjwX
	qBiRp1wekq5hi4N0AZgJ00Rqp1W76Ly9uydwdT3sDXJOeHAa7OrfICWVGQDE0vzOg85xRCsNu5W
	xfxcmMMmtbo1DYcXPu086LaRkNYoHV7uCiHRF0tkqw1yS3vBzDw0OQdrMW2ozmpItVhfSChBkAq
	GrbqAm5xIP4xurht/V/r0x/3PhHX9ac4rFH1RgcT+uedH3tiuqVPB9It/XA==
X-Received: by 2002:a05:6000:2c11:b0:4ed:ab26:6410 with SMTP id
 ffacd0b85a97d-4edab26650dmr2978488f8f.18.1797596819272; Fri, 18 Dec 2026
 04:26:59 -0800 (PST)
MIME-Version: 1.0
References: <20261218120234.115279-1-cristi.dutescu@gmail.com> <CADWMC-acSN=Cw9GcZeqY8yC7F_XLekbeMssdWQRQ2VhHpoh1cg@mail.gmail.com>
In-Reply-To: <CADWMC-acSN=Cw9GcZeqY8yC7F_XLekbeMssdWQRQ2VhHpoh1cg@mail.gmail.com>
From: Cristi Dutescu <cristi.dutescu@gmail.com>
Date: Fri, 18 Dec 2026 13:26:47 +0100
X-Gm-Features: Aa3M54pJPiOU62eAID446tezoiLt_Y2c8Ua4g0AHC9swAhaDlCWv4ZNTOPMGoZo
Message-ID: <CAAQvVqKY1nffmbox73Vzpzb6d5W0raOUkTUp4io=Hqz2vaMLGw@mail.gmail.com>
Subject: Re: [bitbake-devel] [PATCH 0/1] bitbake-hashserv: import bb.utils
 after setting up sys.path
To: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Cc: bitbake-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 12:27:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20616

Hi!

Sorry, this is my first time sending a patch on a mailing list.
Do you mean I should move the cover letter text in the commit body,
and send only 1 patch mail?

Cristian


On Fri, 18 Dec 2026 at 13:07, Jose Quaresma
<jose.quaresma@oss.qualcomm.com> wrote:
>
> Hi Cristian,
>
> On Fri, Dec 18, 2026 at 12:02=E2=80=AFPM Cristian Dutescu via bitbake-dev=
el <cristi.dutescu=3Dgmail.com@lists.openembedded.org> wrote:
>>
>> Commit a9571f6fb ("bin: add argcomplete support for most bitbake
>> programs") added "import bb.utils" before lib/ is inserted into
>> sys.path, so bitbake-hashserv fails with ModuleNotFoundError
>> I moved the import below the
>> path setup.
>
>
> Better to move the commit message to the patch itself that has nothing.
>
> Jose
>
>>
>>
>> Signed-off-by: Cristian Dutescu <cristi.dutescu@gmail.com>
>>
>> Cristian Dutescu (1):
>>   fix/hashserver: Import bb.utils after setting the path variable
>>
>>  bin/bitbake-hashserv | 3 +--
>>  1 file changed, 1 insertion(+), 2 deletions(-)
>>
>> --
>> 2.25.1
>>
>>
>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>> Links: You receive all messages sent to this group.
>> View/Reply Online (#20613): https://lists.openembedded.org/g/bitbake-dev=
el/message/20613
>> Mute This Topic: https://lists.openembedded.org/mt/122822976/10043485
>> Group Owner: bitbake-devel+owner@lists.openembedded.org
>> Unsubscribe: https://lists.openembedded.org/g/bitbake-devel/unsub [jose.=
quaresma@oss.qualcomm.com]
>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>>
