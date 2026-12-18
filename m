Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9753.1797597782813059687
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:43:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=stDsEyi3;
 spf=pass (domain: gmail.com, ip: 209.85.128.50, mailfrom: cristi.dutescu@gmail.com)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so15698155e9.2
        for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 04:43:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797597781; cv=none;
        d=google.com; s=arc-20260327;
        b=kcXyAbvizo6KuZUewyApYUWgqxJ+VtTgln7Ctek7AtsR1ExDLV4Si1AsrSXqYiFaRN
         ZXLaHhHf1oM73J8Lalx0/bRABjURJUIapQJwWQeyaoK5cd0XCd5YZNqfWvaNR/mZQAzt
         rpvCCyAohz+yP4by2DSdy4h2FIxGCYgJrV5ufL/wJ4J5bVUz4yZQn5j2BzdlMblrTLPa
         77ewv89VBjBMSbNkPYCS601joaoqaI67u5EgpZP9Ph75C58YTB6JTqWig0rnmbMmno2Q
         1f9oYaIVR9lAC+Yc+Pne1phEJ2v7vqVTQ1wXsO8rcqf57708ir7pbU2o+QKZKaccJCBQ
         gRlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=21rbkZoWj3BleIwEwdzAL/XJeh6JE9y5O25KhSDyX70=;
        fh=ta5ijDFSZuDy+MywsPOOwQRk4I0AWHUILJseZLfXEx8=;
        b=cpKcabq7C8Mhu+caPn2WgrF1lBV+r8u+f6hUKSyHV3B80Lsxuq61/ipzAK5GXCoK3k
         ZTEOVE4NfKOOKw5aSTQGyOT7sfMfjsYbfucUgJyuWMKYsMRAuHnf6ixmGcMjK0oEf5JJ
         TZrP1ZBdbWFRDjibQ4BUeruILRFjyshurMU11KqyK2odXJ6e66yu7GYWdvR3+IjueVm+
         jEOgX7f/ZrAxAQSkmZNDaRxPFPblOS5iHGaBV7PtIAOaZHwIGWSpqoRlD4K79Qkad0Ez
         19fBZfmzdMMKdV/lc+y1AnRNJM4fI1B0qUfNkVlxzEcGhjAygBZRsMaSOAG67et2dn+U
         ePJw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797597781; x=1798202581; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=21rbkZoWj3BleIwEwdzAL/XJeh6JE9y5O25KhSDyX70=;
        b=stDsEyi3LSDv5PQT1myLVQWmusb1feUJ/ziE4Jvd3NSa15mCRnjUvzcAx1zTI3DEKZ
         hv0jEGf2IT766Ag4oXawHJZQ7Nj6jKIc8BhXXZCsapkt/TO95NFGK9Uakjbz+jaFMwbM
         HoApuMjN6L0gHi3NGVxrwg8UoYmPz9R56w8KzE3uH2dNcoALHHsNOH/GNHkmhf+KdZlf
         G4TajUjUiKoxSx1Ebe4kGPN+KHhwA7Wiaz+SD8HrvVqKf4T/ORJ4okIcXpJHd3hhSk5q
         5xjYIzzXGAmbckZMM7WHU/Dm5Fu7dGP0xfRmBsQgROjtDl+YnVx4w7a8hw5m4CPQlLfm
         me7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597781; x=1798202581;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21rbkZoWj3BleIwEwdzAL/XJeh6JE9y5O25KhSDyX70=;
        b=Kj39+AvY+yAtq0B3bXJpX+nOUzU+OV+6dY/YJVaqnHDy4hO9Oo1QXBaqfROBrP9dfI
         zJUll69z6n9wcXiiBHOxFGkzWpbOR1ydXHYpnmUM7kNIDKQRRVs208TNyRA2wTg1ZpfN
         g55hE93FUCmdLPXpzpEQYasJ0m+wolnBminJdt67vAlfvIocZNTrV0ye7LqoKQqR7v01
         +6LPzXH/GVpTr6TE4ALnhHNZBWh9MmmCnU9D5XvOH2BYZiMvN4uc1Ns5j4LoRCHngBhS
         P4+P9Bs5KN+iCS4nH1x6qHX+mdAvf2BanrmjwwQ71ZwcxUew7rEqMiOToq7WkWpg+VAv
         FFkA==
X-Gm-Message-State: AB4q+uGeO1y+eBcFsoic+xnlaDkxGLaS0XipZsbvuBLTva8pPviX5pI7
	tTbL0DLAMEMYzstJGzoKyp8yAD5qA58Arek361jvOY5JckRJ+iXRUd76I1RDXbQf8SKffKvcrL5
	y64wmM0jCf4S+NltRY/1yQ8BEgnAwmETdcy/e
X-Gm-Gg: AZFdTZcag0YjD45qm/JFaNy/kFqQXt9l31DoZuRlSNFWPs0VhInsApTeTMKwCRd4MK1
	598QcfeW4XR0ELTpiFIhN/Yz+pgxoKR1A1tvm9hgTfLyNpzbC7n40PexexvrBtJNd9d00BTv02Y
	+JDjBT9OOSulKU7E1wQIJs4l+OtTb0v92I8liLXSHEC9n8MqRM7w6t16m8BaqsAIR1T4fcNqtyx
	fbBc6wLHFBAvfSYf4MKrnBZKF9XY2CHrnVFKMt1Rgyl9dmfPZqsCZ38G0jZQWd8GuRAdO6lc1DY
	CAU6Gdw61JrHDJV3QazOC2rOotWQsF81JekwxzRrfzd+32j+MC8Zic4aBpVxC35FDeVj94ATzLt
	SCl7fON0g6W5bmMS4i/UjomOOzv3XPvHQO6tRZFrJwchh/TbSnROf3PQzIAXBVNNMMA+l4FlM3Z
	8nQ+8=
X-Received: by 2002:a05:600c:a00b:b0:4a2:d99:3171 with SMTP id
 5b1f17b1804b1-4bd9e0cc284mr100730335e9.23.1797597781102; Fri, 18 Dec 2026
 04:43:01 -0800 (PST)
MIME-Version: 1.0
References: <20261218120234.115279-1-cristi.dutescu@gmail.com>
 <CADWMC-acSN=Cw9GcZeqY8yC7F_XLekbeMssdWQRQ2VhHpoh1cg@mail.gmail.com>
 <CAAQvVqKY1nffmbox73Vzpzb6d5W0raOUkTUp4io=Hqz2vaMLGw@mail.gmail.com> <CADWMC-Y-zyQg1hNo7KUMDjS2p4AGk+CWTsPhFgZKDMjas9SYhA@mail.gmail.com>
In-Reply-To: <CADWMC-Y-zyQg1hNo7KUMDjS2p4AGk+CWTsPhFgZKDMjas9SYhA@mail.gmail.com>
From: Cristi Dutescu <cristi.dutescu@gmail.com>
Date: Fri, 18 Dec 2026 13:42:48 +0100
X-Gm-Features: Aa3M54rCiCh6JOfVDpjrqUihhJeWAYm0ILkvvw-V5afd5fuetOZNPTVHgBc6_js
Message-ID: <CAAQvVqK+bpvZBhUSwH8M_PNxMag4npwx+u1K9y-JW__6Quk8pw@mail.gmail.com>
Subject: Re: [bitbake-devel] [PATCH 0/1] bitbake-hashserv: import bb.utils
 after setting up sys.path
To: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Cc: bitbake-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 12:43:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20619

Thank you!
I have sent only 1 patch with the body.

Cristian

On Fri, 18 Dec 2026 at 13:40, Jose Quaresma
<jose.quaresma@oss.qualcomm.com> wrote:
>
> Hi Cristi,
>
> On Fri, Dec 18, 2026 at 12:27=E2=80=AFPM Cristi Dutescu <cristi.dutescu@g=
mail.com> wrote:
>>
>> Hi!
>>
>> Sorry, this is my first time sending a patch on a mailing list.
>
>
> Hello, and a very warm welcome to this community.
> Everything is fine with what you sent.
>
>>
>> Do you mean I should move the cover letter text in the commit body,
>> and send only 1 patch mail?
>
>
> Yes, that=E2=80=99s exactly right.
> We typically use a cover letter to describe a series of more complex patc=
hes
> when it is not possible to grasp the full context behind the individual c=
ommit messages.
>
> The cover letter is only recorded in the mailing list, so it will be lost=
 when your patch is applied.
> Since you don=E2=80=99t have a commit message, there won=E2=80=99t be any=
 record of it once it=E2=80=99s merged into Git.
>
> Cheers,
>
> Jose
>
>>
>> Cristian
>>
>>
>> On Fri, 18 Dec 2026 at 13:07, Jose Quaresma
>> <jose.quaresma@oss.qualcomm.com> wrote:
>> >
>> > Hi Cristian,
>> >
>> > On Fri, Dec 18, 2026 at 12:02=E2=80=AFPM Cristian Dutescu via bitbake-=
devel <cristi.dutescu=3Dgmail.com@lists.openembedded.org> wrote:
>> >>
>> >> Commit a9571f6fb ("bin: add argcomplete support for most bitbake
>> >> programs") added "import bb.utils" before lib/ is inserted into
>> >> sys.path, so bitbake-hashserv fails with ModuleNotFoundError
>> >> I moved the import below the
>> >> path setup.
>> >
>> >
>> > Better to move the commit message to the patch itself that has nothing=
.
>> >
>> > Jose
>> >
>> >>
>> >>
>> >> Signed-off-by: Cristian Dutescu <cristi.dutescu@gmail.com>
>> >>
>> >> Cristian Dutescu (1):
>> >>   fix/hashserver: Import bb.utils after setting the path variable
>> >>
>> >>  bin/bitbake-hashserv | 3 +--
>> >>  1 file changed, 1 insertion(+), 2 deletions(-)
>> >>
>> >> --
>> >> 2.25.1
>> >>
>> >>
>> >> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>> >> Links: You receive all messages sent to this group.
>> >> View/Reply Online (#20613): https://lists.openembedded.org/g/bitbake-=
devel/message/20613
>> >> Mute This Topic: https://lists.openembedded.org/mt/122822976/10043485
>> >> Group Owner: bitbake-devel+owner@lists.openembedded.org
>> >> Unsubscribe: https://lists.openembedded.org/g/bitbake-devel/unsub [jo=
se.quaresma@oss.qualcomm.com]
>> >> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>> >>
