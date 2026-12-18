Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10745.1797601146865647638
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 05:39:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=MvuRhIf2;
 spf=pass (domain: snapchat.com, ip: 209.85.128.42, mailfrom: ecordonnier@snapchat.com)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so10170495e9.1
        for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 05:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1797601145; x=1798205945; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gmlli1ZTpgp8zMInlXZyFd6W0hZ3kuVvNYNwwMh/iow=;
        b=MvuRhIf2Ns283WAEX7fKyRQTjhoXlNnPBCu0CbkDFUrqXtSMo3DA1xouHSGCcC1p4K
         FWWTIOQuZjojevPqMsBH6Tm/bLjZ11EUZ43bDRnh21tHUrdotrqWW4wszPAdsp98Jpmp
         ITmnvtbb+lLnqpSaBrDtFlZLaQBPL9KURkwzc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601145; x=1798205945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gmlli1ZTpgp8zMInlXZyFd6W0hZ3kuVvNYNwwMh/iow=;
        b=ktSedj2aH12pM/I9gyAZDUXRya2zU+mDbg0wEI/Ji+8sLZoJ3mYmFiSHRXrqq5QOPV
         vFTdSlBaZYYoSxJ1HuRQExmWYrXVAs9a/juePATc3SsBemPXWyoooitUxHjMRlZypdqG
         yKBEFR5zxxr95Y7zz+wai+ZrABO0JhxukqZQmLiMP+rSICt2mR4oXdxZ+GFARoppwWMX
         MfaQuGs+2Fk1hOWmQKA1qKQEH12yJcWxPnIRrSru53Dqi31qOiK2TArq3C3GsFvdGTPt
         lovS0euf8o+utgbLAIdF+aSs/S/Gr1C4uq93/+fj6kT8ZVXo7MRr0H1Y1sbmYjM/rRxz
         rz1w==
X-Gm-Message-State: AB4q+uFWPe+CI+qogIYC4hwCkuM3tynIZQZEy089YXKDP95/c0vPDF0e
	ROcUozCPK4AuRy+6cZaEau7VeeAh1zubeW0DvT79S2rJp9Jt3eDGsK71cLETpsA5sqIZrVDaUiq
	28X+28Yw=
X-Gm-Gg: AZFdTZdVqdJQw2nuBVrm7D2hBRJdOCRs7u80KNe7Z+unHSsK95Pf/LviZIQ1Mdgb2a2
	qlBS1kDXS19jd/TnkB94PbiPU4++ZKjFmAUngoEBXmXo3U8tMa4jdFGDCgh6lGBnHyqd+cTMuUX
	N6HDF2ApCbvWfxM/xl5eg1bEic9fDhcAwksj6bXNkeM3OG4cKKgTUtwahz+JWKUL0/Jct76WNff
	UBlGoU7pvXNonRepX5ZTY7tWhbsVq7azHr4xl4S398rebW5fu1k1ClVB7TXMdYTOTfVbJDedpXn
	oClz+OhIOyBlKq6vL4FJut4nTwmjPZ2QQPUQEDVveJskIEZz51HhQVI47HNa5vAwMC+M+IJDyUg
	u7mQPwzb/Cm8I85UleWYAGFaJcr92OgHT+JXeVzPSYKfMNNIZR56grp0mkqgSUdTGcIWqe9IU7l
	oQJiYH4kA6rq5FkeRzQqqsjGeaJ4HoQ6n0cfMVkednfdjBP441GxzzA1cH8G/H4Vcf8mXevD++9
	XvUw0cvcao14jvU1qegRjSmhHnPVbYaz4YiNreNxWx9g5KSjVEoNO7N2Y+Z6jrRAN1rvj37Ud+M
	1WKrXdRE0auv9qWOcPImKL9zLbkV2C74z1wyXlc70cyN/IqAxRUe6gu1gQm6uAv9yGS9cRKD41C
	clbGhaHHlL6eaNXwXf2TSFIQbu7LCuWcnrBQ4PT0yOMO+e3RH2s0eIq/v5JuS/b3cOKl3tyHtR7
	Ag8oM=
X-Received: by 2002:a05:600c:621b:b0:4bc:21d1:6aed with SMTP id 5b1f17b1804b1-4bda5f69d77mr33278615e9.24.1797601145306;
        Fri, 18 Dec 2026 05:39:05 -0800 (PST)
Return-Path: <ecordonnier@snapchat.com>
Received: from LBM9V6C4 (80-108-196-96.cable.dynamic.surfer.at. [80.108.196.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm20001147f8f.33.2026.12.18.05.39.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:39:04 -0800 (PST)
From: ecordonnier@snap.com
To: bitbake-devel@lists.openembedded.org
Cc: Yoann Congal <yoann.congal@smile.fr>,
	Olivier Schonken <oschonken@snap.com>,
	Etienne Cordonnier <ecordonnier@snap.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>
Subject: [PATCH 2.18 2/2] fetch/gcp: treat all transient GCS errors as a fetch failure
Date: Fri, 18 Dec 2026 14:38:47 +0100
Message-ID: <20261218133847.570376-2-ecordonnier@snap.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218133847.570376-1-ecordonnier@snap.com>
References: <20261218133847.570376-1-ecordonnier@snap.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 13:39:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20623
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
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit cad2891a2564f2481ebc5b862035968a5d775679)
Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
---
 lib/bb/fetch2/gcp.py | 45 +++++++++++++++++++++++++++++++-------------
 1 file changed, 32 insertions(+), 13 deletions(-)

diff --git a/lib/bb/fetch2/gcp.py b/lib/bb/fetch2/gcp.py
index 462b8e97a..68c5a127a 100644
--- a/lib/bb/fetch2/gcp.py
+++ b/lib/bb/fetch2/gcp.py
@@ -24,6 +24,27 @@ from bb.fetch2 import FetchMethod
 from bb.fetch2 import FetchError
 from bb.fetch2 import logger
 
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

