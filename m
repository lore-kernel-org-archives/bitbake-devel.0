Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10102.1797426968301284333
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 05:16:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=WfZztWmS;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=1LWuLPiV;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.159, mailfrom: paul@pbarker.dev)
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 8C9687A0197
	for <bitbake-devel@lists.openembedded.org>; Wed, 16 Dec 2026 08:16:07 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Wed, 16 Dec 2026 08:16:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797426967;
	 x=1797513367; bh=BTgttrwSpqw/QWpmZiS6OebXu2fFbGhOsIlMRJ8t5wM=; b=
	WfZztWmSTh/5k4VHzNhJ58IAnxANlmfEd+MzLatiyt/Ai4bC39iLMjsAfe72blrU
	yNwHf5dyHeK402GnAt/bX/cOQmyUys4jmD1Y3EJdwXCgmxTFjuNebprpTBdXZUOy
	JtbmkuGUFy8dTSFnXrCMIN1sRelJ43ZOiIaI3qwTs+0/0+1qVOXivyW1iyfJNnL6
	OOUTaeq4V64fUIjbyGyqV6KvGTW7rEUay0IHWPFeYx4ApRLQap5FbeY0SYyUml2p
	KOA+qsvcIaNMU6BuH4/6cx9zo+al/DH7SoBzI66/rdzGk6yQbrB3RNUi4BEMf6Kv
	PTSx7AiN/ZzAPvA5cjA7Yg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797426967; x=
	1797513367; bh=BTgttrwSpqw/QWpmZiS6OebXu2fFbGhOsIlMRJ8t5wM=; b=1
	LWuLPiVbIFO+IzXF3jkhOeyCGL42m/y2aD+uJGl4n1Uq3aQSbGUBtYOuopjDfFl/
	z+xvH21RzFsfhqj880vQXbXJHT0LAmGHwrN6PCxcc7VMIhaEVeCer8jqCcx3Wt1I
	K7hzir+5EOECY30goq2bFk7klyZiTJTjPlpBToLzX8H+iNZArcSGEdRSjEmsphKX
	/pjs0mKHakvQLUVp5tKeRT+xQIDyk5vqk4PXw9IFQiY7B46Ulfbny0n9aOM/fdS6
	p60NfQkfNl7fWyFDz5EKlfHsI63w117L3SyVC+UDPHUH1kvCYQ25tT7xpg0B9MDj
	xce1QhKj5dTQ07KgzZYug==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797426967; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PGJpdGJha2UtZGV2ZWxAbGlzdHMub3BlbmVtYmVkZGVkLm9yZz4=;
	s=fm2:rsa-sha256:GP1sSSmeKo+oPlNytlYNNAD9g0gM7LUCFvscsEMlj65Ls9/
	s1WibNh+JPp4iw5B0Al/w2C0AVrUUjA1HweT+XDCgdvHkG4IWRU9DRH4kzly9LQX
	0znxWJpCz566z1jLdO6nRtmyGqfQcVvsQa56sSsz6Xob9XSUmgQgH0eGOplALShh
	FRO2WNBFswzpQVhcUMZ6uQkIvTY1u/93KiSDoj5CagrgNK4SHkaPhg8LG2CWPgGw
	8ncPffMsFK7yU0e5rq8iuJ6HGm60tUhkm2t20VzO0EqJmsJwOZikHB6ysKP8LRiy
	/pBq7q7wvhXBT2RWVLopw/CVMnbtmO+pu1LAQ7w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:TPA5tOzHcB7P2WznD/7Hzp5y0u60NAfS0evY3ZSvxfE=:mhAQ4dpf5kjp+QVmWQkEV/1AYE0zufR33h700A9DOHc=;
X-ME-Sender: <xms:F48ia_ScPo3B7-5czkfEjcAOQOc4VpIaKgBf5ArcG8j9nIhlwAPfBQ>
    <xme:F48ia4MDbl8aNotKbTIBnkIq-Upso8D0A5eS0o3UsmJmu9BGVu1yXum_svXRg8C87
    NjF05LqZPwcoU7RvjMYZnCAnDFdMdgMlvGcPEUwdSQtqCs282Q3tNA>
X-ME-Received: <xmr:F48iayM5QYQfuX0u0lI007WODNyj9vKUAYlTrDX4byjFC5m6qbEWVddDa1VcSE6UACfQEJenKOfFXlBgK0FrYRPoM_8j>
X-ME-Proxy-Cause: dmFkZTFnhNTqTjNKd88Wr8apougBZimBM0J6R6dEiFppyTyzJx6fnx8iSSVedfEJr1mTWV
    zLOgZbMtxuoevknioybjpOAywyKg01mtHYWccDIxSHnjPcPpM9frU+LUDMengDdH/cZsM/
    e6Dc3SnGJW2sep89TmOy+uZLl8fLPn+LjAnYp2FsXa5n2HmufaBv9AkRtITOusmannYvC3
    +g6u5mF9OUg4qVobjLBREXLJj3j7omMxNflrZnqOEnWQ/AJY+BK+2O+slO8hVE2i0tQbVV
    kS2Dg/44ENZWRaGJIujbUlLEMRyK2/LZ9VQ8n5MFmNul72xVn8V0lGzNTLGlptTF00DinS
    Y99VlrmOS8atOKGWHM7CjBcwIP5yf74tkzot3iyh6ljdvwWAfQsbteyVxCZ2WLj6zvhzLC
    Rk96EOCBfoLe3sCRxP643Gl+rwTkOiY7dPtAmObpIbMUsVbSHwD9Xd/lftdbnQ7g1/P1ui
    lErNZoSfFz7SkTko3dmdFDGeKDtSdaDLMG44IPPvLAMn5vOVT529kRnyEj4R+oK0Dvs3b+
    JDYiAYEHD1uUo0NcUsGoS8LuvNAXJXNPesLZlvscwT749Qs/QApmgjVoe6nkivdcyk8PdF
    //J1YldttolJ4uQcWmzMURt1ZSb8WrvvPCoJwF1AtliqwVA22pLnxtIpDnFQ
X-ME-Proxy: <xmx:F48ia4tJKdgAQrouVlim68Dc6LWeTL0hUvsLe6Nd2O68xiFjymzIeg>
    <xmx:F48ia8WtLOKeKC1PyyN1LzypSITwl7RU8Ws-TljZHHh3Pyiqzp29rg>
    <xmx:F48iawt8UoNsFP98kjb8fRrJA9KooZZakiUEZT8jNDCDuOcNQ1ZxLQ>
    <xmx:F48ia4W8h1dJWYpbYNTaWAD7-8wYBLlr67Gv1HFv7sRCom8IP8ssZw>
    <xmx:F48ia_jYMq78nkV6RieqH5iN0nODkkp7_f8KhV6asFrNEI1lIGpHzHMB>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 08:16:06 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 13:16:05 +0000
Message-Id: <DNM6OKLN82ZR.1IEYAWQOPRGTT@pbarker.dev>
Cc: "Olivier Schonken" <oschonken@snap.com>
Subject: Re: [PATCH] fetch2/gcp: treat all transient GCS errors as a fetch
 failure
From: "Paul Barker" <paul@pbarker.dev>
To: <ecordonnier@snap.com>, <bitbake-devel@lists.openembedded.org>
X-Mailer: aerc 0.22.0
References: <20261211190920.1974869-1-ecordonnier@snap.com>
In-Reply-To: <20261211190920.1974869-1-ecordonnier@snap.com>
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 16 Dec 2026 13:16:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20597

On Fri Dec 11, 2026 at 7:09 PM GMT, ecordonnier wrote:
> From: Olivier Schonken <oschonken@snap.com>
>
> Only GatewayTimeout was caught.  A dropped connection (requests
> ConnectionError, "Remote end closed connection without response") during
> an sstate mirror check reached sstate.bbclass's generic exception handler=
,
> which logs bb.error(), so a build whose tasks all succeeded still failed.
>
> Catch the errors that mean the service could not answer (connection
> errors, timeouts, 5xx, 429) in checkstatus() and download(), warn, and
> raise FetchError: a mirror check counts as a cache miss, and a download
> falls back to the next mirror, as for GatewayTimeout before.
>
> AI-Generated: Uses Claude Code (Claude Opus 5.5)
> Signed-off-by: Olivier Schonken <oschonken@snap.com>
> Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>

Nitpick: The subject line should use `fetch/gcp`, not `fetch2/gcp`.

> ---
>  lib/bb/fetch/gcp.py | 40 +++++++++++++++++++++++++++-------------
>  1 file changed, 27 insertions(+), 13 deletions(-)
>
> diff --git a/lib/bb/fetch/gcp.py b/lib/bb/fetch/gcp.py
> index dd85b9fd2..edda28fbd 100644
> --- a/lib/bb/fetch/gcp.py
> +++ b/lib/bb/fetch/gcp.py
> @@ -24,6 +24,24 @@ from bb.fetch import FetchMethod
>  from bb.fetch import FetchError
>  from bb.fetch import logger
> =20
> +
> +def _transient_gcp_errors():
> +    """
> +    Errors that mean the GCS service could not answer (dropped connectio=
n,
> +    timeout, 5xx, throttling), not that the object is missing. The GCS c=
lient
> +    retries some of them itself; whatever is left is reported as a Fetch=
Error,
> +    so a mirror check counts as a cache miss and a download falls back t=
o the
> +    next mirror instead of failing the build.
> +    """
> +    import requests.exceptions
> +    from google.api_core import exceptions as gexc
> +    return (gexc.GatewayTimeout, gexc.ServiceUnavailable, gexc.InternalS=
erverError,
> +            gexc.BadGateway, gexc.TooManyRequests,
> +            requests.exceptions.ConnectionError, requests.exceptions.Tim=
eout,
> +            requests.exceptions.ChunkedEncodingError,
> +            ConnectionError, TimeoutError)

Does this list match the error types we catch in other fetchers such as
s3?

> +
> +
>  class GCP(FetchMethod):
>      """
>      Class to fetch urls via GCP's Python API.
> @@ -57,7 +75,7 @@ class GCP(FetchMethod):
>          Fetch urls using the GCP API.
>          Assumes localpath was called first.
>          """
> -        from google.api_core.exceptions import GatewayTimeout, NotFound
> +        from google.api_core.exceptions import NotFound
>          logger.debug2(f"Trying to download gs://{ud.host}{ud.path} to {u=
d.localpath}")
>          if self.gcp_client is None:
>              self.get_gcp_client()
> @@ -71,13 +89,12 @@ class GCP(FetchMethod):
>              blob.download_to_filename(ud.localpath)
>          except NotFound:
>              raise FetchError("The GCP API threw a NotFound exception")
> -        except GatewayTimeout as e:
> -            # The GCS client already retries GatewayTimeout internally.
> +        except _transient_gcp_errors() as e:

The except statement only executes if an exception is raised. This means
that _transient_gcp_errors() is only called if an exception is raised,
which may lead to some confusing error messages if any of the imports
fail. We should move the function call out of this statement.

>              # Raise FetchError so mirror fallback can proceed.
>              logger.warning(
> -                f"GCP API GatewayTimeout while downloading gs://{ud.host=
}{ud.path}: {e}"
> +                f"GCP API {type(e).__name__} while downloading gs://{ud.=
host}{ud.path}: {e}"
>              )
> -            raise FetchError(f"Transient GCP API GatewayTimeout for gs:/=
/{ud.host}{ud.path}")
> +            raise FetchError(f"Transient GCP API {type(e).__name__} for =
gs://{ud.host}{ud.path}")
> =20
>          # Additional sanity checks copied from the wget class (although =
there
>          # are no known issues which mean these are required, treat the G=
CP API
> @@ -95,8 +112,6 @@ class GCP(FetchMethod):
>          """
>          Check the status of a URL.
>          """
> -        from google.api_core.exceptions import GatewayTimeout
> -
>          logger.debug2(f"Checking status of gs://{ud.host}{ud.path}")
>          if self.gcp_client is None:
>              self.get_gcp_client()
> @@ -107,14 +122,13 @@ class GCP(FetchMethod):
>          path =3D ud.path.lstrip("/")
>          try:
>              exists =3D self.gcp_client.bucket(ud.host).blob(path).exists=
()
> -        except GatewayTimeout as e:
> -            # The GCS client already retries GatewayTimeout internally.
> -            # Surface a normal checkstatus failure and warn so the timeo=
ut
> -            # is visible to operators.
> +        except _transient_gcp_errors() as e:

Same comment here as above.

Best regards,

--=20
Paul Barker

