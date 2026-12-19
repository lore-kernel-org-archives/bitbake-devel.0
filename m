Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.23467.1797720856627389398
 for <bitbake-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 14:54:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pT8U26LM;
 spf=pass (domain: gmail.com, ip: 209.85.128.169, mailfrom: ms98.cho@gmail.com)
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b8ef564b45so2847007b3.3
        for <bitbake-devel@lists.openembedded.org>; Sat, 19 Dec 2026 14:54:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797720856; cv=none;
        d=google.com; s=arc-20260327;
        b=i/jNTguOMz2t5HmJjJS2qJi8iSilW0W5nfNXHt3P8a0OmIYTiGSe6tg47eNYCkIjLR
         hD9Vvz5d+Wc9Y0B7Aa5YfnZkfEPAqazxpRJTSIRqBzodSdy46uAqYEg0FVM1OBLsTZTx
         tTPXDOvChs514FLchRd7HRO9Js6fAmqeERrpKyXv1I0cGbXgCYfkUE99lunqN9jBQhes
         beQeQOJhigqPIlLGx7Ya9a5uszn/EVJNZb+xOX7r2m7ZJ5oENX0GeZ+g3g0Q26P93FbP
         mzwpm70rtQy6t8N8WqizpSj/qa9/4JUL5AbEl5DcSJdiQddOLNBiWj6XoYlaW165hcp2
         iTTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=GL96WME0nikzLKRNQHUVRNVi3Je4y/KKMal8kant5kU=;
        fh=4cv8OkrADdXrYqq9g0hWQIrZEgXUgKDcZ+KmKKbZ1O0=;
        b=CKj5BKMZMlaSUnxzkgJlzk5spORKS8eXQbMFKOphoTHwOV6uovLYB73x3HhYr5nsd3
         r9PTaWK9CoPf4BuQ4AnpKGGv48v4kOMxsUTBBJQL80vqc2ZGlUnMHEW2c77w6jyl/AyJ
         KruEp717XF8eauRZvd0YaXJCBjhuurc7X2v9HvoS+9WdoOY3MqWSuXyKdUUXdJyvsuK0
         R5lk50m8cLEKgi+JXJLXqMzy8y5zBO37Q8D6ktfFGf4wehasSRCL6Tb/FTeAdaH319ZJ
         Gy31J0HY3qpznPZaZD+cEcRCgCafL+y1fSnI2cFfaL1EQOdCEyByOGY/4jPULGRn0+1w
         prxA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720856; x=1798325656; darn=lists.openembedded.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GL96WME0nikzLKRNQHUVRNVi3Je4y/KKMal8kant5kU=;
        b=pT8U26LMt5nRE18L0KjSVFH33HukTdu4l2GUc2925Kq0nl+gyvcK4mFGWP08zJSLvR
         mH+tVui6OPZWOPjow4w5V+wsQwZ6mgpwC1GfRPtmF1p7w7NzYmhZgcELXipR4S1eUefN
         4RM3LA0s36qLKfbbPdVv0H7UQe7BcNMlJ95XeAXahHIsnMn1+VOO08CF3ouIaE+Fe9HY
         1I5fzt87Y1L3DbGjhOzRHx/+qr2milGgRdNDKg+pTXfvPLuBHWbJqVCTa6+p8ONz5nBW
         I1NCrFGQC2BWcvPjffDzmXYt/3zDXoidTzqGriUacyI8ta2t3qfGJFOQT61q3IKR3tfR
         wftw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720856; x=1798325656;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GL96WME0nikzLKRNQHUVRNVi3Je4y/KKMal8kant5kU=;
        b=V9hJAk6WYpk0Myn9tVKww0JRHMxBawiwqZQ09wymlqxAJWFOmgNk4ZXRkYwU6veu9n
         gLuXU6Di8J4p0i+FJtbYq10RxBL0uEkXUBPnmD7CzGNhB4pCoZW3ZgPuzGV2+tJ95Zcz
         lo8F48mNJjLl4nDPDtcLQ+rS08uYD0wgVWVMKhKfikX80VmKpRDZDCcc3Cs3p0r5D0Cu
         Uu4Bljgrx70hl3YollFSvcwAL/2klB5qw7KPrgpX1a654iKCU6gYcHSZqbOXQgh7qVJl
         7SgTDhBhj7VnGfUIFM8JgEnmgMo7iMVBWyl20vbOFfIW0wC7Qi21HIaIalRP84Ct1btp
         eitA==
X-Gm-Message-State: AB4q+uFZEEETcB/eeMxh1I6wPXPHrV0QGkOnDoA0oMrcnbrX2pY2HAhA
	IsthnmmUZ9zzQbb5fB+nxclNBu7VzNY9Q/iVODbPbjrskF8ZQLmPqhThS5h1D7UpTfdmMioZOgq
	hIFBsPfvGPhH8vNz+vi4MC3LCn1JfmmMhunte034=
X-Gm-Gg: AZFdTZdZonYa/oKCoxCxK6aULnrUQVj4MfXivnfEnj1wEwGHz/yRFWuZb5Vn4tKT6Eh
	aQLcFp3v9Ke0u1jcqvdHqWpkTLPujm2L+cgkc/bMXQTARV8cbWbKMJBAnC97IC0JKQMmYi1KRK8
	81KMmlM1kDqjVaSJyDm4GieV69gVEK7JFmHykqUMTTywZh/eIljvpB6K6JWftH1E65UfQtCHwZ6
	z7+iRh3FhFDKzYtYdnwg0GBrHus7x1BVzsZ0yd/BPM6RkH7o2g2gWnS50Tnv0h1tky9Yel7iuz/
	ZZCnJgYCqTIhIqNS0JJL5fHpgfcDUwIFlW6qUCVB4SFCwAR1lCdTV3Mq+7LteJrf+XiCLwvazqn
	d9W2JRGBWVEEqrAik4h4ecCbSZ+gdkG8ADC9G/ltucYLflkh40whMTRk9a9qbkvgnry0iKwQvyS
	QEKIJ4VWcSnReidw==
X-Received: by 2002:a05:690e:4181:b0:680:3e15:f1b3 with SMTP id
 956f58d0204a3-681d9e7feafmr465466d50.31.1797720855630; Sat, 19 Dec 2026
 14:54:15 -0800 (PST)
MIME-Version: 1.0
From: Minsung Cho <ms98.cho@gmail.com>
Date: Sat, 19 Dec 2026 14:54:04 -0800
X-Gm-Features: Aa3M54r1SlaB84r_H1P__tImoLSxcPJg6Ekyk0FLCaZMjV1OwWxesB-Wlk86_Ds
Message-ID: <CAMGcssHkgCw-hfyLKaAue1MKL_JFWma2vRewa4-Xs=0_BKO16Q@mail.gmail.com>
Subject: =?UTF-8?Q?How_do_you_troubleshoot_=E2=80=9CUnable_to_find_revision?=
	=?UTF-8?Q?=E2=80=9D_in_BitBake=3F_=5BYOCTO_=2316558=5D?=
To: bitbake-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000000158f20663048127"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sat, 19 Dec 2026 22:54:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20632

--0000000000000158f20663048127
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,

How do you usually troubleshoot BitBake's =E2=80=9CUnable to find revision=
=E2=80=9D
message? I ran into it while fetching linux-xlnx. I checked the recipe's
SRCREV and confirmed the commit was on the requested branch.

At that point, I couldn't tell what to check next. BitBake didn't tell me
Git had failed to check the branch. I saw the error about the local
mirror's HEAD when I ran the Git command myself.

I reproduced it on Linux with Git 2.53.0 and BitBake master at 0dd44b5d62e9
<https://git.openembedded.org/bitbake/commit/?id=3D0dd44b5d62e9a820eb0a672c=
85a65777b5dcca28>.
I used a local Git repository as the source and set BB_NO_NETWORK =3D "1". =
I
pointed the download mirror's HEAD at an invalid ref. The Git fetcher
reported the following error.

Fetcher failure: Unable to find revision
b9ef8bc08ad087f777558024fc0d2b00dcf498c6 in branch main even from upstream

Restoring just HEAD made the same fetch pass.

I got the same BitBake message in 3 cases. I ran git branch --contains
<sha> --list <branch> in the mirror after each failed fetch.


   - Commit on another branch only: Git exited 0 without printing a match.
   - Missing commit: Git exited 129 with =E2=80=9Cno such commit=E2=80=9D.
   - Invalid HEAD: Git exited 128 with =E2=80=9Cfailed to resolve HEAD as a=
 valid
   ref=E2=80=9D.


I found that _contains_ref()
<https://github.com/openembedded/bitbake/blob/0dd44b5d62e9a820eb0a672c85a65=
777b5dcca28/lib/bb/fetch/git.py#L826-L837>
returns False for both an empty result and a FetchError.

Have you run into this too? Once you've verified the commit upstream, what
do you check next?


   - Bug report <https://bugzilla.yoctoproject.org/show_bug.cgi?id=3D16558>
   - Local reproducer
   <https://bugzilla.yoctoproject.org/attachment.cgi?id=3D5272>

Thanks,
Minsung

--0000000000000158f20663048127
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div>Hi all,</div><div><br></div><div>How=
 do you usually troubleshoot BitBake&#39;s =E2=80=9C<font face=3D"monospace=
">Unable to find revision</font>=E2=80=9D message? I ran into it while fetc=
hing <font face=3D"monospace">linux-xlnx</font>. I checked the recipe&#39;s=
 <font face=3D"monospace">SRCREV</font> and confirmed the commit was on the=
 requested branch.</div><div><br></div><div>At that point, I couldn&#39;t t=
ell what to check next. BitBake didn&#39;t tell me Git had failed to check =
the branch. I saw the error about the local mirror&#39;s <font face=3D"mono=
space">HEAD</font> when I ran the Git command myself.</div><div><br></div><=
div>I reproduced it on Linux with Git 2.53.0 and BitBake master at <a href=
=3D"https://git.openembedded.org/bitbake/commit/?id=3D0dd44b5d62e9a820eb0a6=
72c85a65777b5dcca28" target=3D"_blank"><font face=3D"monospace">0dd44b5d62e=
9</font></a>. I used a local Git repository as the source and set <font fac=
e=3D"monospace">BB_NO_NETWORK =3D &quot;1&quot;</font>. I pointed the downl=
oad mirror&#39;s <font face=3D"monospace">HEAD</font> at an invalid ref. Th=
e Git fetcher reported the following error.</div><div><br></div><div><font =
face=3D"monospace">Fetcher failure: Unable to find revision b9ef8bc08ad087f=
777558024fc0d2b00dcf498c6 in branch main even from upstream</font></div><di=
v><br></div><div>Restoring just <font face=3D"monospace">HEAD</font> made t=
he same fetch pass.</div><div><br></div><div>I got the same BitBake message=
 in 3 cases. I ran <font face=3D"monospace">git branch --contains &lt;sha&g=
t; --list &lt;branch&gt;</font> in the mirror after each failed fetch.</div=
><div><br></div><ul><li>Commit on another branch only: Git exited 0 without=
 printing a match.</li><li>Missing commit: Git exited 129 with =E2=80=9C<fo=
nt face=3D"monospace">no such commit</font>=E2=80=9D.</li><li>Invalid <font=
 face=3D"monospace">HEAD</font>: Git exited 128 with =E2=80=9C<font face=3D=
"monospace">failed to resolve HEAD as a valid ref</font>=E2=80=9D.</li></ul=
><div><br></div><div>I found that <a href=3D"https://github.com/openembedde=
d/bitbake/blob/0dd44b5d62e9a820eb0a672c85a65777b5dcca28/lib/bb/fetch/git.py=
#L826-L837" target=3D"_blank"><font face=3D"monospace">_contains_ref()</fon=
t></a> returns <font face=3D"monospace">False</font> for both an empty resu=
lt and a <font face=3D"monospace">FetchError</font>.</div><div><br></div><d=
iv>Have you run into this too? Once you&#39;ve verified the commit upstream=
, what do you check next?</div><div><br></div><ul><li><a href=3D"https://bu=
gzilla.yoctoproject.org/show_bug.cgi?id=3D16558" target=3D"_blank">Bug repo=
rt</a></li><li><a href=3D"https://bugzilla.yoctoproject.org/attachment.cgi?=
id=3D5272" target=3D"_blank">Local reproducer</a></li></ul><div>Thanks,<br>=
Minsung</div></div>
</div>

--0000000000000158f20663048127--
