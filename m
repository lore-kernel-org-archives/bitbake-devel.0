Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19347.1797016181232772133
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 11:09:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=QFkbR3HU;
 spf=pass (domain: snapchat.com, ip: 209.85.221.50, mailfrom: ecordonnier@snapchat.com)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491971ac844so984219f8f.2
        for <bitbake-devel@lists.openembedded.org>; Fri, 11 Dec 2026 11:09:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1797016180; x=1797620980; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ritym34J6w/etQLvyIIdoM83Db7Yg5BkJz7RP2Q+zrc=;
        b=QFkbR3HU2QTo89aIqV80ysQM6a6JCPybqNQyyRD3MsHRY80FjHLjWRin68wOKTjDHh
         ysdEDEpR1Dm5oaai7zAh5gw1BaPpUPoxIHebdAJ/0wU52q07U/ozW7TRRCqeBBptxfG6
         +VNNFePNZqoZYnmH8jvrmEBLUPfCYziNjiuR8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016180; x=1797620980;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ritym34J6w/etQLvyIIdoM83Db7Yg5BkJz7RP2Q+zrc=;
        b=ZMK09AtrNb1oczsA0arjiGrqGuHiNIi4fZoO7PRXtAnfG4wfvrbXDaMTemkdHMfMjX
         DgUPLSbvDB7Wd51ZUEkLiZPkgmyje7stsbL7PnBIOfMIx2/JqipwQUKw6bt6gyOTEvV1
         l+bHRhApbIv848mI9VfyOjxF8RRyCH9tH14E7+EOcOK+KW/HgLdEsgUZRmx6AdhjhuEI
         sqYIq6nInZlcIzp39/LJ0VHo5L9zYV6h3CuiTarS7q3RQc569K2xF+t+3TFtRAKxdi0Z
         oZ0QYrG5E4aVtH8BoKPB4KPSWc8IWN4E2JUX1JnZsg3xWHl3hHExj/DNSU1nqOIGDE5G
         9p0Q==
X-Gm-Message-State: AB4q+uF2WbOol+JebmwwB+P5qdCKqlhQLkeQWoMns0NFCMK1+kYpunmA
	M/wF6jRVayERwF4KD96x2cg9c0gxLfHcfvvadoJw0qntQcNRjmv31zZw4uSj3QHv8pXO5IpeU4H
	JHBPxmCQ=
X-Gm-Gg: AZFdTZehlzqA9smcJBpewK/D0O3hLWLxdkq5iQe1i17E5bDTPttbablzTp/YAypgq1a
	iQHK+GXHSFYXupiWwYBbwL2STHrLwdWOndQPvV69nHfK3BTnG4T3uan6/r1hXvMCKT2EpjPSg5+
	LlDK1jQUC1R4Jo/4vFxZcQVzU9PXCLm9pRPe9nqmNDWOfbsubebMF+2WF3MonsxSbF5/ylO9cr3
	g44YKYmtYYIOcqGkV27OSj9A0oygF3F3ANt/k0AcEg3P4INQvsjgNjDteMlOPkMqfRD6figDAhO
	9gqekCDGd+cHNwUaojbEnv+CEryjOVBZjJScjD3wGK0FyY5Ze96ealRbyDqWuJQFsm9T729xt8v
	CJAbPtCRRjZYUfZdWFk0bJR/rJkAO40EdAkXi1D+WjiBav/UN7Uq5Z+1zFPZHrLzgC3DCu9e6Rz
	/uV2FKViGVgDCnOtFW+vW9rDFPVxDNYU42wL44N3Q4lMl6iky16iATJtjibniEiqH1xh3ulTL+G
	9F9CAvySD11yz0V4bo6hwvi/UMQRzQfbl0O+o5lFzo7Rq95ivgWnBFPY41+TOZoZUQpTjqXFnmP
	0Rq3OYJDHDwZg9Dq6hkkT8mzrCiqf+okjzaOFKKak5RMST7g6ey2BO8KmOWz/kOTxCV6zq+VIDo
	e64Y8bJTozOAcnzuivkeuH8B0YqvjW376IhFbZCH0nINTLtXL2yyJys9CDQ==
X-Received: by 2002:a05:6000:5c1:b0:4e4:5e8c:5270 with SMTP id ffacd0b85a97d-4e45e8c52e4mr1817365f8f.45.1797016179096;
        Fri, 11 Dec 2026 11:09:39 -0800 (PST)
Return-Path: <ecordonnier@snapchat.com>
Received: from LBM9V6C4 (80-108-196-96.cable.dynamic.surfer.at. [80.108.196.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342534683sm7142993f8f.41.2026.12.11.11.09.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:09:37 -0800 (PST)
From: ecordonnier@snap.com
To: bitbake-devel@lists.openembedded.org
Cc: Olivier Schonken <oschonken@snap.com>,
	Etienne Cordonnier <ecordonnier@snap.com>
Subject: [PATCH] fetch2/gcp: treat all transient GCS errors as a fetch failure
Date: Fri, 11 Dec 2026 20:09:20 +0100
Message-ID: <20261211190920.1974869-1-ecordonnier@snap.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 11 Dec 2026 19:09:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20562
Content-Type: text/plain; charset="utf-8"

From: Olivier Schonken <oschonken@snap.com>

Only GatewayTimeout was caught.  A dropped connection (requests
ConnectionError, "Remote end closed connection without response") during
an sstate mirror check reached sstate.bbclass's generic exception handler,
which logs bb.error(), so a build whose tasks all succeeded still failed.

Catch the errors that mean the service could not answer (connection
errors, timeouts, 5xx, 429) in checkstatus() and download(), warn, and
raise FetchError: a mirror check counts as a cache miss, and a download
falls back to the next mirror, as for GatewayTimeout before.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Olivier Schonken <oschonken@snap.com>
Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
---
 lib/bb/fetch/gcp.py | 40 +++++++++++++++++++++++++++-------------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/lib/bb/fetch/gcp.py b/lib/bb/fetch/gcp.py
index dd85b9fd2..edda28fbd 100644
--- a/lib/bb/fetch/gcp.py
+++ b/lib/bb/fetch/gcp.py
@@ -24,6 +24,24 @@ from bb.fetch import FetchMethod
 from bb.fetch import FetchError
 from bb.fetch import logger
 
+
+def _transient_gcp_errors():
+    """
+    Errors that mean the GCS service could not answer (dropped connection,
+    timeout, 5xx, throttling), not that the object is missing. The GCS client
+    retries some of them itself; whatever is left is reported as a FetchError,
+    so a mirror check counts as a cache miss and a download falls back to the
+    next mirror instead of failing the build.
+    """
+    import requests.exceptions
+    from google.api_core import exceptions as gexc
+    return (gexc.GatewayTimeout, gexc.ServiceUnavailable, gexc.InternalServerError,
+            gexc.BadGateway, gexc.TooManyRequests,
+            requests.exceptions.ConnectionError, requests.exceptions.Timeout,
+            requests.exceptions.ChunkedEncodingError,
+            ConnectionError, TimeoutError)
+
+
 class GCP(FetchMethod):
     """
     Class to fetch urls via GCP's Python API.
@@ -57,7 +75,7 @@ class GCP(FetchMethod):
         Fetch urls using the GCP API.
         Assumes localpath was called first.
         """
-        from google.api_core.exceptions import GatewayTimeout, NotFound
+        from google.api_core.exceptions import NotFound
         logger.debug2(f"Trying to download gs://{ud.host}{ud.path} to {ud.localpath}")
         if self.gcp_client is None:
             self.get_gcp_client()
@@ -71,13 +89,12 @@ class GCP(FetchMethod):
             blob.download_to_filename(ud.localpath)
         except NotFound:
             raise FetchError("The GCP API threw a NotFound exception")
-        except GatewayTimeout as e:
-            # The GCS client already retries GatewayTimeout internally.
+        except _transient_gcp_errors() as e:
             # Raise FetchError so mirror fallback can proceed.
             logger.warning(
-                f"GCP API GatewayTimeout while downloading gs://{ud.host}{ud.path}: {e}"
+                f"GCP API {type(e).__name__} while downloading gs://{ud.host}{ud.path}: {e}"
             )
-            raise FetchError(f"Transient GCP API GatewayTimeout for gs://{ud.host}{ud.path}")
+            raise FetchError(f"Transient GCP API {type(e).__name__} for gs://{ud.host}{ud.path}")
 
         # Additional sanity checks copied from the wget class (although there
         # are no known issues which mean these are required, treat the GCP API
@@ -95,8 +112,6 @@ class GCP(FetchMethod):
         """
         Check the status of a URL.
         """
-        from google.api_core.exceptions import GatewayTimeout
-
         logger.debug2(f"Checking status of gs://{ud.host}{ud.path}")
         if self.gcp_client is None:
             self.get_gcp_client()
@@ -107,14 +122,13 @@ class GCP(FetchMethod):
         path = ud.path.lstrip("/")
         try:
             exists = self.gcp_client.bucket(ud.host).blob(path).exists()
-        except GatewayTimeout as e:
-            # The GCS client already retries GatewayTimeout internally.
-            # Surface a normal checkstatus failure and warn so the timeout
-            # is visible to operators.
+        except _transient_gcp_errors() as e:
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

