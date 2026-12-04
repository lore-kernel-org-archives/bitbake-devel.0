Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5077.1796428197074090653
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 15:49:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=MeHkIAP8;
 spf=pass (domain: snapchat.com, ip: 209.85.128.44, mailfrom: ecordonnier@snapchat.com)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso14701635e9.0
        for <bitbake-devel@lists.openembedded.org>; Fri, 04 Dec 2026 15:49:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796428195; cv=none;
        d=google.com; s=arc-20260327;
        b=sixJ8/xDnfxrETNoIxrtmyy3UgJoivkMo3vtBnCMdcNvFooQUuyPYJFEjaLPyMd6JX
         4vkDX40WBCNnxd5riDWOAGtIUrSQWhu+v8MFDvmxAG1OmBDC8oPgYzkPlLjCJx2iREdp
         OLuVM56mjT5XrHmnrCRd1wrxMQFJtsrjxFZsQ3HTBzkwmlfEP2huG8zt430+CZwBzwLF
         4rSimtRRv5nDJ+NrISMTzqff1fYcrnuH265JOdCeN6sFMozqOklrp61doZZE+7X7GMzP
         hcJS6k6+bIj51uc04diCEY9raZStegdsbqGkFUyy0tJTeRclWPrDEop/tNf28ZcbImdL
         bjTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ZjLEruoNgO0HIk6ViTzo7QmQQwbptng2s4egeYU2034=;
        fh=RUGD4bteL4KXEV5W1w3o0UCMeIWQN52jxk18+UaWkxo=;
        b=M2SRVD6NVottjRtm9riG9sUyIewAUIzn7NF/zzl7H5u84ZvzgW+0qNmk1c/IIId3Wy
         ognxvpZ6NX2KyzLod8SOVxNikJZkbz1BB7Vh0mwe9trLIF+4chVhnSL4RURUJO31P1nK
         dtV8pnU0dQt6Xn6YaCUYKNwBofuTIVgMsRGgPTqyEr97x9b+B+Kc/WJ5h59EDbBXfxqD
         bbwNjXR/X5TfeJPYEAWDcXxqrLDcNXgNkV6Xp4xXMVfeCD7W7sRv2t6uBCZM3AW90prj
         MLEnpPPQn755ipeBYWTUuTBiYSI3bfDbpJaBi/NtnzOUPEhRA4UE/ySJeP/GxTGssxjZ
         wawg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1796428195; x=1797032995; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZjLEruoNgO0HIk6ViTzo7QmQQwbptng2s4egeYU2034=;
        b=MeHkIAP8Lxyi24OV9vEBR3oVc0eB9n/thET8j3B+V57ziZtjwQngl5Q0qUVE4nH6WT
         6xMkkppDj3NTbHf0WCjcYOYqsGtuFK+Q6PZiVm5q5DmHz2UmMhehTWWtvoVL8NaY9I03
         VOUwAr7BWyProAF8b4ZF6Z6nvpOT1StUSopQU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428195; x=1797032995;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZjLEruoNgO0HIk6ViTzo7QmQQwbptng2s4egeYU2034=;
        b=UipPNXywHy6P6YA6CGqdqB+RbrFWRaPmumBprYPey4wryuAwE08CuYup+3b3dkletI
         B2Y/jGCFhIqbocjmi8feQi0AnjR+R/jrUC+us5ngk8oUX27/59rc6oVW0XJpBoDJk+EK
         Wn6gK9fnZ2jKW8UT00q0fluxfBQeISLcYGUCboHHyUw0uaGSodI4UHcvCpBC02xpQ0V7
         WK+0GEpADtCElClFkN77P9qksC5mpe/oKp6/W//OnmwaSAxY1M8OJw1rUyj6iozcfXrG
         CUwfoaFVnO6StDAeuR04PaawAGXQc69NvWXj+81XyAZna30pxK8hH/TBwZlxTUI18Zsi
         GCYA==
X-Gm-Message-State: APuU4Z9dyG1fFhp4G4nLiCsn+h7Z0CisnOAGc/qlHjYhs/PA9nf38JxO
	uch5OOd8S9CukNAIpW2Oy4jvl3oBRZrz+U4Lta9+RxH/BusoZ7Ecx8WCc6idG+nQea3AKfSAMI1
	ZscJXp4Yv8SCuPeuZzEd1h8usobi14Nwno5Se14GzUw==
X-Gm-Gg: AZFdTZeeO5mZs2NSREzl8hm9E2hbm2B0U08WTZ6DnGn1atqMvQbDOBUmhjyAMNHXXso
	ZjJaV+NscIr8jsQe+0TduT0/98WEcbuF6x39qDu1yQmdTb2phl6aCB99R0qCBA7nhstk1J+N41V
	rzGLsXRnYWqjnsNdXNCv3Mz9aqJahAL7noer9y828dPcHItWcsbIIm9Em409Y1tAl/600nTo0DI
	/d6SKhfN0JVOzfUQcx0PQ4HJgwQWILQESlhVKJJmYiTDfqYe2MMS0b99Y6n1g4fL+MtVpTR8rEF
	Vk9Dw1s+URymawH2qOUzw8gQ2fbnC7uGty3mgPCy568taD/RYOCtmqTldI2Vvj7oHhSVkkJxq98
	Ss3SjNmP+ElWYWk5XDuVvTsOMtDMGGGYjqufeERZIQKJBQNRr2AGM0JHRRpcjed7m00SyzKC7+D
	gzG6+97Wla6Zv4L+vGqPm9ZfCBtYPV
X-Received: by 2002:a05:600c:5027:b0:4bb:6626:5a25 with SMTP id
 5b1f17b1804b1-4bbeb8be480mr67033715e9.20.1796428195305; Fri, 04 Dec 2026
 15:49:55 -0800 (PST)
MIME-Version: 1.0
References: <20260928125051.2483039-1-ecordonnier@snap.com>
 <20260928125051.2483039-3-ecordonnier@snap.com> <DMXD1FDZAIFH.170S6L7DXU6FC@pbarker.dev>
In-Reply-To: <DMXD1FDZAIFH.170S6L7DXU6FC@pbarker.dev>
From: Etienne Cordonnier <ecordonnier@snap.com>
Date: Sat, 5 Dec 2026 00:49:43 +0100
X-Gm-Features: Aa3M54qwg3LgpaP_oE8hJSapPL1sHMsfcK60wdF8UE_1G5_koGLmB9FM97UHPHc
Message-ID: <CAHUKmYb9aXmijQHzGoGv_U1ix4cuHKt17mtHQa8hxPXH3J_M7Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] fetch/wget: Reuse the checkstatus() urllib opener
To: Paul Barker <paul@pbarker.dev>
Cc: bitbake-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="00000000000072445b0661d788dd"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 04 Dec 2026 23:49:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20533

--00000000000072445b0661d788dd
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I went through the handlers in checkstatus() and I don't think so.
As far as I can tell the opener holds no per-host or per-request state.

On the other hand, looking at this patch again, the speed gain is quite
minimal. If you have security concerns, I would drop the patch.

=C3=89tienne

On Tue, Nov 17, 2026 at 9:58=E2=80=AFAM Paul Barker <paul@pbarker.dev> wrot=
e:

> On Mon Sep 28, 2026 at 1:50 PM BST, ecordonnier wrote:
> > From: Etienne Cordonnier <ecordonnier@snap.com>
> >
> > checkstatus() builds a new urllib opener with its redirect, proxy and
> > connection cache handlers on every call, although sstate.bbclass calls =
it
> > for every object in an sstate mirror check with the same settings. Keep
> > the opener on the FetchConnectionCache, keyed on the certificate checki=
ng
> > setting and the fetcher environment, and rebuild it only when those
> > change. A connection cache is only used by one thread at a time, so no
> > locking is needed.
> >
> > Checking 2,114 objects on the Yocto sstate mirror with BB_NUMBER_THREAD=
S
> =3D "8"
> > reduced the time to task execution from 26.9s to 25.1s on average.
>
> This is about a 7% performance improvement, so would be good to have.
>
> The question is, what state do the urlllib opener and the handler
> instances maintain across requests? Is there risk of credentials or
> headers intended for one host being inappropriately sent with the
> request to a different host?
>
> Someone needs to look at this and confirm that it doesn't introduce any
> security risks.
>
> >
> > AI-Generated: Uses Claude Code (Claude Opus 5.5)
> > Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
> > ---
> >  lib/bb/fetch/__init__.py |  2 ++
> >  lib/bb/fetch/wget.py     | 22 +++++++++++++++-------
> >  2 files changed, 17 insertions(+), 7 deletions(-)
> >
> > diff --git a/lib/bb/fetch/__init__.py b/lib/bb/fetch/__init__.py
> > index 55ab710f3..0eb660685 100644
> > --- a/lib/bb/fetch/__init__.py
> > +++ b/lib/bb/fetch/__init__.py
> > @@ -2090,6 +2090,8 @@ class FetchConnectionCache(object):
> >      """
> >      def __init__(self):
> >          self.cache =3D {}
> > +        # urllib openers built by the wget fetcher, see
> Wget.checkstatus()
> > +        self.opener_cache =3D {}
> >
> >      def get_connection_name(self, host, port, connection_id=3DNone):
> >          if connection_id is None:
> > diff --git a/lib/bb/fetch/wget.py b/lib/bb/fetch/wget.py
> > index fe2de25d3..9cb4a4f32 100644
> > --- a/lib/bb/fetch/wget.py
> > +++ b/lib/bb/fetch/wget.py
> > @@ -435,13 +435,21 @@ class Wget(FetchMethod):
> >          # to scope the changes to the build_opener request, which is
> when the
> >          # environment lookups happen.
> >          with bb.utils.environment(**newenv):
> > -            context =3D self.ssl_context(d)
> > -            handlers =3D [FixedHTTPRedirectHandler,
> > -                        HTTPMethodFallback,
> > -                        urllib.request.ProxyHandler(),
> > -                        CacheHTTPHandler(),
> > -                        CacheHTTPSHandler(context=3Dcontext)]
> > -            opener =3D urllib.request.build_opener(*handlers)
> > +            opener =3D None
> > +            if connection_cache is not None:
> > +                opener_key =3D (check_certs,
> tuple(sorted(newenv.items())))
> > +                opener =3D connection_cache.opener_cache.get(opener_ke=
y)
> > +
> > +            if opener is None:
> > +                context =3D self.ssl_context(d)
> > +                handlers =3D [FixedHTTPRedirectHandler,
> > +                            HTTPMethodFallback,
> > +                            urllib.request.ProxyHandler(),
> > +                            CacheHTTPHandler(),
> > +                            CacheHTTPSHandler(context=3Dcontext)]
> > +                opener =3D urllib.request.build_opener(*handlers)
> > +                if connection_cache is not None:
> > +                    connection_cache.opener_cache[opener_key] =3D open=
er
> >
> >              try:
> >                  parts =3D urllib.parse.urlparse(ud.url.split(";")[0])
>
>
>
> Best regards,
>
> --
> Paul Barker
>
>

--00000000000072445b0661d788dd
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I went through the handlers in checkstatus() and I don&#39=
;t think so.<br>As far as I can tell the opener holds no per-host or per-re=
quest state.<br><br>On the other hand, looking at this patch again, the spe=
ed gain is quite minimal. If you have security concerns, I would drop the p=
atch.<br><br>=C3=89tienne</div><br><div class=3D"gmail_quote gmail_quote_co=
ntainer"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Nov 17, 2026 at 9:58=
=E2=80=AFAM Paul Barker &lt;<a href=3D"mailto:paul@pbarker.dev">paul@pbarke=
r.dev</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:=
1ex">On Mon Sep 28, 2026 at 1:50 PM BST, ecordonnier wrote:<br>
&gt; From: Etienne Cordonnier &lt;<a href=3D"mailto:ecordonnier@snap.com" t=
arget=3D"_blank">ecordonnier@snap.com</a>&gt;<br>
&gt;<br>
&gt; checkstatus() builds a new urllib opener with its redirect, proxy and<=
br>
&gt; connection cache handlers on every call, although sstate.bbclass calls=
 it<br>
&gt; for every object in an sstate mirror check with the same settings. Kee=
p<br>
&gt; the opener on the FetchConnectionCache, keyed on the certificate check=
ing<br>
&gt; setting and the fetcher environment, and rebuild it only when those<br=
>
&gt; change. A connection cache is only used by one thread at a time, so no=
<br>
&gt; locking is needed.<br>
&gt;<br>
&gt; Checking 2,114 objects on the Yocto sstate mirror with BB_NUMBER_THREA=
DS =3D &quot;8&quot;<br>
&gt; reduced the time to task execution from 26.9s to 25.1s on average.<br>
<br>
This is about a 7% performance improvement, so would be good to have.<br>
<br>
The question is, what state do the urlllib opener and the handler<br>
instances maintain across requests? Is there risk of credentials or<br>
headers intended for one host being inappropriately sent with the<br>
request to a different host?<br>
<br>
Someone needs to look at this and confirm that it doesn&#39;t introduce any=
<br>
security risks.<br>
<br>
&gt;<br>
&gt; AI-Generated: Uses Claude Code (Claude Opus 5.5)<br>
&gt; Signed-off-by: Etienne Cordonnier &lt;<a href=3D"mailto:ecordonnier@sn=
ap.com" target=3D"_blank">ecordonnier@snap.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 lib/bb/fetch/__init__.py |=C2=A0 2 ++<br>
&gt;=C2=A0 lib/bb/fetch/wget.py=C2=A0 =C2=A0 =C2=A0| 22 +++++++++++++++----=
---<br>
&gt;=C2=A0 2 files changed, 17 insertions(+), 7 deletions(-)<br>
&gt;<br>
&gt; diff --git a/lib/bb/fetch/__init__.py b/lib/bb/fetch/__init__.py<br>
&gt; index 55ab710f3..0eb660685 100644<br>
&gt; --- a/lib/bb/fetch/__init__.py<br>
&gt; +++ b/lib/bb/fetch/__init__.py<br>
&gt; @@ -2090,6 +2090,8 @@ class FetchConnectionCache(object):<br>
&gt;=C2=A0 =C2=A0 =C2=A0 &quot;&quot;&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 def __init__(self):<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 self.cache =3D {}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 # urllib openers built by the wget fetche=
r, see Wget.checkstatus()<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 self.opener_cache =3D {}<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 def get_connection_name(self, host, port, connecti=
on_id=3DNone):<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if connection_id is None:<br>
&gt; diff --git a/lib/bb/fetch/wget.py b/lib/bb/fetch/wget.py<br>
&gt; index fe2de25d3..9cb4a4f32 100644<br>
&gt; --- a/lib/bb/fetch/wget.py<br>
&gt; +++ b/lib/bb/fetch/wget.py<br>
&gt; @@ -435,13 +435,21 @@ class Wget(FetchMethod):<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # to scope the changes to the build_=
opener request, which is when the<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # environment lookups happen.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 with bb.utils.environment(**newenv):=
<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 context =3D self.ssl_contex=
t(d)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 handlers =3D [FixedHTTPRedi=
rectHandler,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 HTTPMethodFallback,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 urllib.request.ProxyHandler(),<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 CacheHTTPHandler(),<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 CacheHTTPSHandler(context=3Dcontext)]<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 opener =3D urllib.request.b=
uild_opener(*handlers)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 opener =3D None<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if connection_cache is not =
None:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 opener_key =
=3D (check_certs, tuple(sorted(newenv.items())))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 opener =3D co=
nnection_cache.opener_cache.get(opener_key)<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if opener is None:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 context =3D s=
elf.ssl_context(d)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 handlers =3D =
[FixedHTTPRedirectHandler,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 HTTPMethodFallback,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 urllib.request.ProxyHandler(),<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 CacheHTTPHandler(),<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 CacheHTTPSHandler(context=3Dcontext)]<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 opener =3D ur=
llib.request.build_opener(*handlers)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if connection=
_cache is not None:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 connection_cache.opener_cache[opener_key] =3D opener<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 try:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 parts =
=3D urllib.parse.urlparse(ud.url.split(&quot;;&quot;)[0])<br>
<br>
<br>
<br>
Best regards,<br>
<br>
-- <br>
Paul Barker<br>
<br>
</blockquote></div>

--00000000000072445b0661d788dd--
