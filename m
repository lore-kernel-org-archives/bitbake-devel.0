Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12066.1797432892851879258
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 06:54:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=TGqVcI6d;
 spf=pass (domain: snapchat.com, ip: 209.85.128.51, mailfrom: ecordonnier@snapchat.com)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso13344375e9.2
        for <bitbake-devel@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797432891; cv=none;
        d=google.com; s=arc-20260327;
        b=lj4i2UXhgeyPFbrQLjVlzWsT0Tkj2wZKw21maLRxEfC416IPwagirMwP6gxbbKx/OZ
         QieW07or2V0ouB1Yy0bUIORoEj/6FriVWq4rFuWfTgqokUgFXVlzAYYl2zDM4cu/T/UO
         +T2T8HsykVbBRhT8cot+e61eXqCeLC8I0h1r2XJ/yVymOCarEjAW07HeA0Nex93W+jAQ
         jhmV9RXpmbEKC7wCE4J7qlQBL42P6379x/7llFjJZgZK+Hhd5NVWB8/VducfK+5o2vvz
         kI35ydBV4TdXVKJFFL8DFRIu+SkHsK+EV68V0qO0zGbK0joVEcEUaOXTIy9uTRKovUiS
         gYLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=10kWEKlCmlYt4M9zb2QZPcTNSbIXbxb5yzC/iWxJBvw=;
        fh=TsmXYkmR13ezyX+9M0G13zY1OnlesaJ6bzo6HPuNhjc=;
        b=RU4ZUHx8FjslSDGFl6Pf5jMhOw5lG/ppg3Mj5NfS1eCZuSk55N4RGfS0JjTObrBTY5
         +XAwYPj5e/IgRAwSXEIW/pqV/rN2AC0C9tK5gBZjT0q9kKVNmI5Uz5YHqfoDzRZrgKUl
         UBPcu3RryidlLjZFBcZi+3yRtjmpNes9ard50HIfGVvx0HSvC6Ze10jIbf3ItGITsmSb
         YWCIWBPiw0yIuq64scOvZAEEDl2JL69bgt3BeaTJj9dTSaNgODu64DklHqg7SbvS2IMt
         TCnsSY3ae/azXGUZwtEKt4PEKpe+9grnn8FwSuUZo6pYmGtaeVvj9XzrMn5NHR8VPrm+
         ncJw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1797432891; x=1798037691; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=10kWEKlCmlYt4M9zb2QZPcTNSbIXbxb5yzC/iWxJBvw=;
        b=TGqVcI6d/gWQbZlxBN875uunSSRLgcQP059umxDMhGleeigeGd/2zMlrioF/l0dobH
         HEvbw1zFFweVIzQSgyhb2VZOU22bsm8fylEzNsUNzTYyuMCl1Zj7emYsgr21oVNB9txS
         rc26dkE2c592vQL3Ny8CK+wsBo/SViNsukAZA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432891; x=1798037691;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=10kWEKlCmlYt4M9zb2QZPcTNSbIXbxb5yzC/iWxJBvw=;
        b=yG3lCRvW8ipaN1zRUUy6jRmaz1iNC5MTMY2c4vK8LO2lbGyAUbY20FV6TcOLGVstES
         MFxWrtgr69TO3w6GnKzWUz7PhWdfo8vulJbSZ9DOjNMf3d+BOYTcXMaD7W2ofiDodyRX
         QNxTwfHvJ3e/hu8qfYa/x/IVdvm29oV7+7mK9/QQCE9QnF0RVl3lI8wSpebAa/ALtdmy
         SnkLuzklOxd8dHb6LJX747YkgYdD8+UhC3aeoGHj28xCAYiHAuzSDUIS0GIPewf3IoPO
         7vj7gq9fFllNsJ2GWFHYHABSM1hxAy0iVUjsVrG4ldq3/fXb/r6PesP3L3lnQFQxV9iW
         pQlw==
X-Gm-Message-State: AB4q+uG9uI/PrK1432zeUm+awx97KJiOBBjGMira942iGgBceioT0QMT
	F2vcK428xDhIoT6X0m6iUGseDfGLv/cnzlEC0ZgFi6rQsscGMAovZd78+3r8KOPra5ryb63PNwZ
	9T1QZsplakHc8GgOPBLI5p8xjNdu0N6naEfTUEb7RATtEn+IvTNHMjbYOfA==
X-Gm-Gg: AZFdTZf96xvKyBmrgSKx8TdGmNnHLQxRdqsVIc+tJeKvBZQxWbKGZAza7l7SBtNVHNP
	UrRFrlUbKVQLbScAIZvqhkNWbUQkRTeaqLybB8XY3NclfhQrs+qClzrjE36X+LRaE7onpiCuJbk
	MvVfocby6evz2XqG3rJEqc/fgfqvdbg2iaJHIccBhYr3j7eQoN7LdypNaaPsFi+CbHeX9m6zGSr
	BQ6lsrkkyQC2RI6/VTojx6EP1naWMeHsFewk0qE4a10PWD68T8RPU1PUFIdpIoQMNJpJSJGbaBv
	a/7zN1CXFRbc8HZ0gv1TLdJgEJiOqA5FcPWYPkzFuK2FxhtM5dMbBZzc+dQoYVLe1BFN/eTiIG/
	5V30ujg52D/MnjAs6fDGXJH4Wv6ODnSMtd6r6X/1c96da4oeQ3/VABpj6/fnBtHZLUo1hqdF0xt
	is60Bh7KT1NG/reoyY5WVsj6kBWAWmkSkuQEnLWZYcSVh7dbj59A==
X-Received: by 2002:a05:600c:4e8a:b0:4bb:5345:606b with SMTP id
 5b1f17b1804b1-4bd92e49a1fmr57898205e9.31.1797432891170; Wed, 16 Dec 2026
 06:54:51 -0800 (PST)
MIME-Version: 1.0
References: <20261211190920.1974869-1-ecordonnier@snap.com> <DNM6OKLN82ZR.1IEYAWQOPRGTT@pbarker.dev>
In-Reply-To: <DNM6OKLN82ZR.1IEYAWQOPRGTT@pbarker.dev>
From: Etienne Cordonnier <ecordonnier@snap.com>
Date: Wed, 16 Dec 2026 15:54:38 +0100
X-Gm-Features: Aa3M54rQ1W1ne7tnmQGmH5CKxRP3hNREzkYmbNSDDsW1Oq5QNHaS5MxHRAIc6yM
Message-ID: <CAHUKmYYE+Y2w8rqfCRXCAVNPBX6BdLd4qqdUVG1cc+45QB7pCw@mail.gmail.com>
Subject: Re: [PATCH] fetch2/gcp: treat all transient GCS errors as a fetch failure
To: Paul Barker <paul@pbarker.dev>
Cc: bitbake-devel@lists.openembedded.org, 
	Olivier Schonken <oschonken@snap.com>
Content-Type: multipart/alternative; boundary="000000000000fc90210662c17425"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 16 Dec 2026 14:55:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20600

--000000000000fc90210662c17425
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paul,

I've sent a v2 where I've fixed the subject line and moved the
`_transient_gcp_errors()` call out of the `except` statements.

> Does this list match the error types we catch in other fetchers such as
s3?

I'm not sure what you mean: it is a similar semantics, but the types are
completely different since this involves the boto python module versus the
google-storage python module.

=C3=89tienne

On Wed, Dec 16, 2026 at 2:16=E2=80=AFPM Paul Barker <paul@pbarker.dev> wrot=
e:

> On Fri Dec 11, 2026 at 7:09 PM GMT, ecordonnier wrote:
> > From: Olivier Schonken <oschonken@snap.com>
> >
> > Only GatewayTimeout was caught.  A dropped connection (requests
> > ConnectionError, "Remote end closed connection without response") durin=
g
> > an sstate mirror check reached sstate.bbclass's generic exception
> handler,
> > which logs bb.error(), so a build whose tasks all succeeded still faile=
d.
> >
> > Catch the errors that mean the service could not answer (connection
> > errors, timeouts, 5xx, 429) in checkstatus() and download(), warn, and
> > raise FetchError: a mirror check counts as a cache miss, and a download
> > falls back to the next mirror, as for GatewayTimeout before.
> >
> > AI-Generated: Uses Claude Code (Claude Opus 5.5)
> > Signed-off-by: Olivier Schonken <oschonken@snap.com>
> > Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
>
> Nitpick: The subject line should use `fetch/gcp`, not `fetch2/gcp`.
>
> > ---
> >  lib/bb/fetch/gcp.py | 40 +++++++++++++++++++++++++++-------------
> >  1 file changed, 27 insertions(+), 13 deletions(-)
> >
> > diff --git a/lib/bb/fetch/gcp.py b/lib/bb/fetch/gcp.py
> > index dd85b9fd2..edda28fbd 100644
> > --- a/lib/bb/fetch/gcp.py
> > +++ b/lib/bb/fetch/gcp.py
> > @@ -24,6 +24,24 @@ from bb.fetch import FetchMethod
> >  from bb.fetch import FetchError
> >  from bb.fetch import logger
> >
> > +
> > +def _transient_gcp_errors():
> > +    """
> > +    Errors that mean the GCS service could not answer (dropped
> connection,
> > +    timeout, 5xx, throttling), not that the object is missing. The GCS
> client
> > +    retries some of them itself; whatever is left is reported as a
> FetchError,
> > +    so a mirror check counts as a cache miss and a download falls back
> to the
> > +    next mirror instead of failing the build.
> > +    """
> > +    import requests.exceptions
> > +    from google.api_core import exceptions as gexc
> > +    return (gexc.GatewayTimeout, gexc.ServiceUnavailable,
> gexc.InternalServerError,
> > +            gexc.BadGateway, gexc.TooManyRequests,
> > +            requests.exceptions.ConnectionError,
> requests.exceptions.Timeout,
> > +            requests.exceptions.ChunkedEncodingError,
> > +            ConnectionError, TimeoutError)
>
> Does this list match the error types we catch in other fetchers such as
> s3?
>
> > +
> > +
> >  class GCP(FetchMethod):
> >      """
> >      Class to fetch urls via GCP's Python API.
> > @@ -57,7 +75,7 @@ class GCP(FetchMethod):
> >          Fetch urls using the GCP API.
> >          Assumes localpath was called first.
> >          """
> > -        from google.api_core.exceptions import GatewayTimeout, NotFoun=
d
> > +        from google.api_core.exceptions import NotFound
> >          logger.debug2(f"Trying to download gs://{ud.host}{ud.path} to
> {ud.localpath}")
> >          if self.gcp_client is None:
> >              self.get_gcp_client()
> > @@ -71,13 +89,12 @@ class GCP(FetchMethod):
> >              blob.download_to_filename(ud.localpath)
> >          except NotFound:
> >              raise FetchError("The GCP API threw a NotFound exception")
> > -        except GatewayTimeout as e:
> > -            # The GCS client already retries GatewayTimeout internally=
.
> > +        except _transient_gcp_errors() as e:
>
> The except statement only executes if an exception is raised. This means
> that _transient_gcp_errors() is only called if an exception is raised,
> which may lead to some confusing error messages if any of the imports
> fail. We should move the function call out of this statement.
>
> >              # Raise FetchError so mirror fallback can proceed.
> >              logger.warning(
> > -                f"GCP API GatewayTimeout while downloading
> gs://{ud.host}{ud.path}: {e}"
> > +                f"GCP API {type(e).__name__} while downloading
> gs://{ud.host}{ud.path}: {e}"
> >              )
> > -            raise FetchError(f"Transient GCP API GatewayTimeout for
> gs://{ud.host}{ud.path}")
> > +            raise FetchError(f"Transient GCP API {type(e).__name__} fo=
r
> gs://{ud.host}{ud.path}")
> >
> >          # Additional sanity checks copied from the wget class (althoug=
h
> there
> >          # are no known issues which mean these are required, treat the
> GCP API
> > @@ -95,8 +112,6 @@ class GCP(FetchMethod):
> >          """
> >          Check the status of a URL.
> >          """
> > -        from google.api_core.exceptions import GatewayTimeout
> > -
> >          logger.debug2(f"Checking status of gs://{ud.host}{ud.path}")
> >          if self.gcp_client is None:
> >              self.get_gcp_client()
> > @@ -107,14 +122,13 @@ class GCP(FetchMethod):
> >          path =3D ud.path.lstrip("/")
> >          try:
> >              exists =3D self.gcp_client.bucket(ud.host).blob(path).exis=
ts()
> > -        except GatewayTimeout as e:
> > -            # The GCS client already retries GatewayTimeout internally=
.
> > -            # Surface a normal checkstatus failure and warn so the
> timeout
> > -            # is visible to operators.
> > +        except _transient_gcp_errors() as e:
>
> Same comment here as above.
>
> Best regards,
>
> --
> Paul Barker
>
>

--000000000000fc90210662c17425
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Paul,<br><br>I&#39;ve sent a v2 where I&#39;ve fixed th=
e subject line and moved the `_transient_gcp_errors()` call out of the `exc=
ept` statements.<br><br>&gt; Does this list match the error types we catch =
in other fetchers such as s3?<br><br>I&#39;m not sure what you mean: it is =
a similar semantics, but the types are completely different since this invo=
lves the boto python module versus the google-storage python module.<br><br=
>=C3=89tienne</div><br><div class=3D"gmail_quote gmail_quote_container"><di=
v dir=3D"ltr" class=3D"gmail_attr">On Wed, Dec 16, 2026 at 2:16=E2=80=AFPM =
Paul Barker &lt;<a href=3D"mailto:paul@pbarker.dev">paul@pbarker.dev</a>&gt=
; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px=
 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Fri =
Dec 11, 2026 at 7:09 PM GMT, ecordonnier wrote:<br>
&gt; From: Olivier Schonken &lt;<a href=3D"mailto:oschonken@snap.com" targe=
t=3D"_blank">oschonken@snap.com</a>&gt;<br>
&gt;<br>
&gt; Only GatewayTimeout was caught.=C2=A0 A dropped connection (requests<b=
r>
&gt; ConnectionError, &quot;Remote end closed connection without response&q=
uot;) during<br>
&gt; an sstate mirror check reached sstate.bbclass&#39;s generic exception =
handler,<br>
&gt; which logs bb.error(), so a build whose tasks all succeeded still fail=
ed.<br>
&gt;<br>
&gt; Catch the errors that mean the service could not answer (connection<br=
>
&gt; errors, timeouts, 5xx, 429) in checkstatus() and download(), warn, and=
<br>
&gt; raise FetchError: a mirror check counts as a cache miss, and a downloa=
d<br>
&gt; falls back to the next mirror, as for GatewayTimeout before.<br>
&gt;<br>
&gt; AI-Generated: Uses Claude Code (Claude Opus 5.5)<br>
&gt; Signed-off-by: Olivier Schonken &lt;<a href=3D"mailto:oschonken@snap.c=
om" target=3D"_blank">oschonken@snap.com</a>&gt;<br>
&gt; Signed-off-by: Etienne Cordonnier &lt;<a href=3D"mailto:ecordonnier@sn=
ap.com" target=3D"_blank">ecordonnier@snap.com</a>&gt;<br>
<br>
Nitpick: The subject line should use `fetch/gcp`, not `fetch2/gcp`.<br>
<br>
&gt; ---<br>
&gt;=C2=A0 lib/bb/fetch/gcp.py | 40 +++++++++++++++++++++++++++------------=
-<br>
&gt;=C2=A0 1 file changed, 27 insertions(+), 13 deletions(-)<br>
&gt;<br>
&gt; diff --git a/lib/bb/fetch/gcp.py b/lib/bb/fetch/gcp.py<br>
&gt; index dd85b9fd2..edda28fbd 100644<br>
&gt; --- a/lib/bb/fetch/gcp.py<br>
&gt; +++ b/lib/bb/fetch/gcp.py<br>
&gt; @@ -24,6 +24,24 @@ from bb.fetch import FetchMethod<br>
&gt;=C2=A0 from bb.fetch import FetchError<br>
&gt;=C2=A0 from bb.fetch import logger<br>
&gt;=C2=A0 <br>
&gt; +<br>
&gt; +def _transient_gcp_errors():<br>
&gt; +=C2=A0 =C2=A0 &quot;&quot;&quot;<br>
&gt; +=C2=A0 =C2=A0 Errors that mean the GCS service could not answer (drop=
ped connection,<br>
&gt; +=C2=A0 =C2=A0 timeout, 5xx, throttling), not that the object is missi=
ng. The GCS client<br>
&gt; +=C2=A0 =C2=A0 retries some of them itself; whatever is left is report=
ed as a FetchError,<br>
&gt; +=C2=A0 =C2=A0 so a mirror check counts as a cache miss and a download=
 falls back to the<br>
&gt; +=C2=A0 =C2=A0 next mirror instead of failing the build.<br>
&gt; +=C2=A0 =C2=A0 &quot;&quot;&quot;<br>
&gt; +=C2=A0 =C2=A0 import requests.exceptions<br>
&gt; +=C2=A0 =C2=A0 from google.api_core import exceptions as gexc<br>
&gt; +=C2=A0 =C2=A0 return (gexc.GatewayTimeout, gexc.ServiceUnavailable, g=
exc.InternalServerError,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 gexc.BadGateway, gexc.TooMa=
nyRequests,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 requests.exceptions.Connect=
ionError, requests.exceptions.Timeout,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 requests.exceptions.Chunked=
EncodingError,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ConnectionError, TimeoutErr=
or)<br>
<br>
Does this list match the error types we catch in other fetchers such as<br>
s3?<br>
<br>
&gt; +<br>
&gt; +<br>
&gt;=C2=A0 class GCP(FetchMethod):<br>
&gt;=C2=A0 =C2=A0 =C2=A0 &quot;&quot;&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 Class to fetch urls via GCP&#39;s Python API.<br>
&gt; @@ -57,7 +75,7 @@ class GCP(FetchMethod):<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Fetch urls using the GCP API.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Assumes localpath was called first.<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;&quot;&quot;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 from google.api_core.exceptions import Ga=
tewayTimeout, NotFound<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 from google.api_core.exceptions import No=
tFound<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 logger.debug2(f&quot;Trying to downl=
oad gs://{ud.host}{ud.path} to {ud.localpath}&quot;)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if self.gcp_client is None:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 self.get_gcp_client()<=
br>
&gt; @@ -71,13 +89,12 @@ class GCP(FetchMethod):<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 blob.download_to_filen=
ame(ud.localpath)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 except NotFound:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 raise FetchError(&quot=
;The GCP API threw a NotFound exception&quot;)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 except GatewayTimeout as e:<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # The GCS client already re=
tries GatewayTimeout internally.<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 except _transient_gcp_errors() as e:<br>
<br>
The except statement only executes if an exception is raised. This means<br=
>
that _transient_gcp_errors() is only called if an exception is raised,<br>
which may lead to some confusing error messages if any of the imports<br>
fail. We should move the function call out of this statement.<br>
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # Raise FetchError so =
mirror fallback can proceed.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 logger.warning(<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 f&quot;GCP AP=
I GatewayTimeout while downloading gs://{ud.host}{ud.path}: {e}&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 f&quot;GCP AP=
I {type(e).__name__} while downloading gs://{ud.host}{ud.path}: {e}&quot;<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 )<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 raise FetchError(f&quot;Tra=
nsient GCP API GatewayTimeout for gs://{ud.host}{ud.path}&quot;)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 raise FetchError(f&quot;Tra=
nsient GCP API {type(e).__name__} for gs://{ud.host}{ud.path}&quot;)<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # Additional sanity checks copied fr=
om the wget class (although there<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # are no known issues which mean the=
se are required, treat the GCP API<br>
&gt; @@ -95,8 +112,6 @@ class GCP(FetchMethod):<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;&quot;&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Check the status of a URL.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;&quot;&quot;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 from google.api_core.exceptions import Ga=
tewayTimeout<br>
&gt; -<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 logger.debug2(f&quot;Checking status=
 of gs://{ud.host}{ud.path}&quot;)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if self.gcp_client is None:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 self.get_gcp_client()<=
br>
&gt; @@ -107,14 +122,13 @@ class GCP(FetchMethod):<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 path =3D ud.path.lstrip(&quot;/&quot=
;)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 try:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 exists =3D self.gcp_cl=
ient.bucket(ud.host).blob(path).exists()<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 except GatewayTimeout as e:<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # The GCS client already re=
tries GatewayTimeout internally.<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # Surface a normal checksta=
tus failure and warn so the timeout<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # is visible to operators.<=
br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 except _transient_gcp_errors() as e:<br>
<br>
Same comment here as above.<br>
<br>
Best regards,<br>
<br>
-- <br>
Paul Barker<br>
<br>
</blockquote></div>

--000000000000fc90210662c17425--
