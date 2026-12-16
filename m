Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12076.1797432686932141123
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 06:51:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=BbpePkH/;
 spf=pass (domain: snapchat.com, ip: 209.85.128.46, mailfrom: ecordonnier@snapchat.com)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso17082075e9.0
        for <bitbake-devel@lists.openembedded.org>; Wed, 16 Dec 2026 06:51:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1797432685; x=1798037485; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wsuSdKdVVTz9e7hB/K6oOuaULnPElX4KZe8hFJGvc9o=;
        b=BbpePkH/oj6wBx4+UOIcM4d0PRCYyUgt3iloVZb8kD8fGTODHHoqQYXXs+vyGdsqDE
         2lp8/e6AmCXM9lvrj2M+vEAyTpJHqapS+JZOWUVyoZ2kPfpBKYmqv+dAV7w35EDt2COR
         AR9jtZ7ULVaVMLWWrejLBb7pPC67sKQRv9oXw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432685; x=1798037485;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wsuSdKdVVTz9e7hB/K6oOuaULnPElX4KZe8hFJGvc9o=;
        b=P94gnMWmBc1oZMvwbf5piTle5n8AtrblmPdXB3wR4rJM4SWPlD7BUoztvw/uzYxHLy
         jenl52hm9jKrswJbMAtAub6MLP4JzLgAMoaKDk6yXkInT407RU3ukFEJVVzvKgTrdsqT
         8A4GupcaJfWNU5S/apmj9RpBvbcwWuGY0sxKGFEhf55myKbwUnewQoMh92ty22QVicNe
         FUuU9LPEekQ9ZPrwtYOXXMh2GyFWsEPYYZIkl44UY0jwMRuWEBqZEFnZaqqAWTR6uOcS
         gvskoUqQOCPAuvca+eE418aJ8HCNphw4zsNt52eulZXlhplz7CzdnZ+7m886/PpfuhCV
         ybiQ==
X-Gm-Message-State: AB4q+uHqTt1Y5A7p3Ijr/60Kf3bSusxAVQ0uphEX5sk3EIWS07i7Y7XS
	pUTxa4GGeYWwtCI/Zy9qJtelmGVMgoCUo74PP3y/sGFGwaTCkfZqFsK6O39qlm9XV1EMDn9bQX4
	Zs3nO3Hw=
X-Gm-Gg: AZFdTZcrbhwvp+9F+mNubPV6qAmXQ2V2SRxGsgWjQ9638HkrzsoG9iezr8tY8z9D61d
	N/U9NT1PCLvNt1ukzLtzagazpKwGb07ztM5M3zUaS83vRg/Tzq+wUeY15A+vfi0sYxvXqC9W0fO
	7UED3crbWQbouTsMVT7gbpkCNX2zq+NIb022avn1rBuIDYHhwCLXkuJSdL1XyKBYWxqDhMRikxY
	7Ta/f7b67bPguAL7uhfyGtdaqAXXEMeV9oYT4V8Irj1VuFgPTr7OS7rBJOdXy9/r1ySZgU20rno
	/jOibMeK/uGTIOSBjaR4S+IVOECr7MX/XdFIQVEuil5oVCHKBPzmFF5sDNscBaMfk9aS4MOL3as
	eMj1TGH3bZy0Q1xNK5C/87VDUhWZgYRbIHFZPB/Wp6COyCmBQ6iw6i3Nh52QQErzn1s3bSc7mBy
	uwH1MF2+ecEkGQJIIeI2z0aJVHAv1GYfaO1+eFUZ6+/N2gz3TWMu9tbiWYmKZqGfMkX8TNmk00s
	e+vkscooz8pVMe2avUE37Wg/0bnhNMblRFfdFxU88DieXXn4F0wJiHfzRasCsXLAN5XrY+M4tjk
	ncWf0rOm8T6xuPSkY6/vXp7nMeIXXFi9IoL8rLp6K6Xld3w1ulOMoRC4vJZQtmpDq4Qk+cihb3Y
	BzJkS/aOUeJsgfGVQ/tckDoD/QDOTwM/g5+vRYQxxjA0VqXtTQi96Ar1unkzfOyxAlu63K9DZ/o
	O4xi4=
X-Received: by 2002:a05:600c:1988:b0:4bd:8f32:ac1a with SMTP id 5b1f17b1804b1-4bd92d18f38mr53603605e9.13.1797432685203;
        Wed, 16 Dec 2026 06:51:25 -0800 (PST)
Return-Path: <ecordonnier@snapchat.com>
Received: from LBM9V6C4 (80-108-196-96.cable.dynamic.surfer.at. [80.108.196.96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd934803f3sm40097185e9.0.2026.12.16.06.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:51:24 -0800 (PST)
From: ecordonnier@snap.com
To: bitbake-devel@lists.openembedded.org
Cc: Olivier Schonken <oschonken@snap.com>,
	Etienne Cordonnier <ecordonnier@snap.com>
Subject: [PATCH v2] fetch/gcp: treat all transient GCS errors as a fetch failure
Date: Wed, 16 Dec 2026 15:50:52 +0100
Message-ID: <20261216145052.787873-1-ecordonnier@snap.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 16 Dec 2026 14:51:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20599
Content-Type: text/plain; charset="utf-8"

From: Olivier Schonken <oschonken@snap.com>

Only GatewayTimeout was caught.  A dropped connection (requests
ConnectionError, "Remote end closed connection without response") during
an sstate mirror check reached sstate.bbclass's generic exception handler,
which logs bb.error(), so a build whose tasks all succeeded still failed.

Catch the errors that mean the service could not answer in checkstatus()
and download(), warn, and raise FetchError: a mirror check counts as a
cache miss, and a download falls back to the next mirror, as for
GatewayTimeout before.  Use the google-api-core / requests base classes
covering the 5xx/429 and transport errors the Storage client retries
itself, plus RetryError (raised once its own retries are exhausted),
rather than listing each subclass.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Olivier Schonken <oschonken@snap.com>
Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
---
 lib/bb/fetch/gcp.py | 45 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 32 insertions(+), 13 deletions(-)

diff --git a/lib/bb/fetch/gcp.py b/lib/bb/fetch/gcp.py
index dd85b9fd2..3e76b2033 100644
--- a/lib/bb/fetch/gcp.py
+++ b/lib/bb/fetch/gcp.py
@@ -24,6 +24,27 @@ from bb.fetch import FetchMethod
 from bb.fetch import FetchError
 from bb.fetch import logger
 
+
+def _transient_gcp_errors():
+    """
+    Errors that mean the GCS service could not answer (dropped connection,
+    timeout, 5xx, throttling), not that the object is missing. The GCS client
+    retries some of them itself and raises RetryError once it gives up;
+    whatever is left is reported as a FetchError, so a mirror check counts as
+    a cache miss and a download falls back to the next mirror instead of
+    failing the build.
+
+    These base classes cover the 5xx/429 responses and requests transport
+    errors that the Storage client retries itself, plus RetryError, rather
+    than listing each subclass.
+    """
+    import requests.exceptions
+    from google.api_core import exceptions as gexc
+    return (gexc.ServerError, gexc.TooManyRequests, gexc.RetryError,
+            requests.exceptions.RequestException,
+            ConnectionError, TimeoutError)
+
+
 class GCP(FetchMethod):
     """
     Class to fetch urls via GCP's Python API.
@@ -57,7 +78,7 @@ class GCP(FetchMethod):
         Fetch urls using the GCP API.
         Assumes localpath was called first.
         """
-        from google.api_core.exceptions import GatewayTimeout, NotFound
+        from google.api_core.exceptions import NotFound
         logger.debug2(f"Trying to download gs://{ud.host}{ud.path} to {ud.localpath}")
         if self.gcp_client is None:
             self.get_gcp_client()
@@ -67,17 +88,17 @@ class GCP(FetchMethod):
         # Path sometimes has leading slash, so strip it
         path = ud.path.lstrip("/")
         blob = self.gcp_client.bucket(ud.host).blob(path)
+        transient_errors = _transient_gcp_errors()
         try:
             blob.download_to_filename(ud.localpath)
         except NotFound:
             raise FetchError("The GCP API threw a NotFound exception")
-        except GatewayTimeout as e:
-            # The GCS client already retries GatewayTimeout internally.
+        except transient_errors as e:
             # Raise FetchError so mirror fallback can proceed.
             logger.warning(
-                f"GCP API GatewayTimeout while downloading gs://{ud.host}{ud.path}: {e}"
+                f"GCP API {type(e).__name__} while downloading gs://{ud.host}{ud.path}: {e}"
             )
-            raise FetchError(f"Transient GCP API GatewayTimeout for gs://{ud.host}{ud.path}")
+            raise FetchError(f"Transient GCP API {type(e).__name__} for gs://{ud.host}{ud.path}")
 
         # Additional sanity checks copied from the wget class (although there
         # are no known issues which mean these are required, treat the GCP API
@@ -95,8 +116,6 @@ class GCP(FetchMethod):
         """
         Check the status of a URL.
         """
-        from google.api_core.exceptions import GatewayTimeout
-
         logger.debug2(f"Checking status of gs://{ud.host}{ud.path}")
         if self.gcp_client is None:
             self.get_gcp_client()
@@ -105,16 +124,16 @@ class GCP(FetchMethod):
 
         # Path sometimes has leading slash, so strip it
         path = ud.path.lstrip("/")
+        transient_errors = _transient_gcp_errors()
         try:
             exists = self.gcp_client.bucket(ud.host).blob(path).exists()
-        except GatewayTimeout as e:
-            # The GCS client already retries GatewayTimeout internally.
-            # Surface a normal checkstatus failure and warn so the timeout
-            # is visible to operators.
+        except transient_errors as e:
+            # Surface a normal checkstatus failure and warn so the error is
+            # visible to operators.
             logger.warning(
-                f"GCP API GatewayTimeout while checking gs://{ud.host}{ud.path}; treating as unavailable: {e}"
+                f"GCP API {type(e).__name__} while checking gs://{ud.host}{ud.path}; treating as unavailable: {e}"
             )
-            raise FetchError(f"Transient GCP API GatewayTimeout for gs://{ud.host}{ud.path}")
+            raise FetchError(f"Transient GCP API {type(e).__name__} for gs://{ud.host}{ud.path}")
 
         if exists == False:
             raise FetchError(f"The GCP API reported that gs://{ud.host}{ud.path} does not exist")
-- 
2.53.0

