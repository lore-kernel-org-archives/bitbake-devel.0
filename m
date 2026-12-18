Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10564.1797600650381038504
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 05:30:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=HWq3B9BM;
 spf=pass (domain: snapchat.com, ip: 209.85.128.45, mailfrom: ecordonnier@snapchat.com)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so10119205e9.1
        for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 05:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1797600649; x=1798205449; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KvL9B11w+skd6tXiABC04GO8W2ZA+2XmYZ6DGZCtjb0=;
        b=HWq3B9BMelsAXSU+w3s2+BR6Tx3oHsagkONXvv8Wi6R0EzPVi4WqOreybRiBufUWjk
         E9yg1Ol+qyYfQ0T2hCw1odSx2PkFFkbbywgStEIenN2KFWSQmfU3cO1xPQcAMMMd3H6n
         /M5dFz7IRRP2oj+pcdpu/zL53R51f9AmzwdcA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600649; x=1798205449;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KvL9B11w+skd6tXiABC04GO8W2ZA+2XmYZ6DGZCtjb0=;
        b=oxceLCwYHu92Y1K98f+2ExxLVNzP6a9xgiKflnuSE9F50Gj/HSS1zfkox+das+0q/H
         zEweN8JxgbnfAxB620mq45T1+9J2dIXZiUavcrmqpCo0fqXXvI93TN9qBWbsLFHCERlV
         uf2Rh1rYOI6OXeuaJBNzph7SO/+LMcuNFN7Pyz+HKpbJzkpfmfme94+idQiJF1/HId1x
         npyuKnpP/UXLhttsznHBmzuzT31JWnCmLXwyFviuJB/9DVywnxOehGmkBc8xUqFhheQi
         iCP8kscAD09yRmsSqNOViJh+9CBx95fih9qrNH0hFJJWjUloKhz6csTAHZ8TGNnZvYWS
         5Sjg==
X-Gm-Message-State: AB4q+uHeGi0TKke5EoZR6UsZgftzzM1xxbzeRTmuu9sVXZRzm4n90WxO
	LG1pgGzB6+8h7IWGzSfcZa/lIGTbaU/kTJY+UUzqLQvTSZlt/FTozkCpM3uxBcSpxfdDJFZnFT4
	VS9/MHgM=
X-Gm-Gg: AZFdTZeb/rvIS1cn9DoNKLJYyN1zwF5BrJZxVqKGSzN3fObhH/5HLFCxFMj556HFplM
	6FF0Vids5CCssGTBUI+tGhT0feKKpGz6so2BMga0h53JYr5tuVdvkv6MZo8zeU4JKqQAvXAfw8d
	1y8lNyvKOxhczX6fXsTjXHkwRhOuE0JtJovJ6xgtI7cvNGCLK9hfWhU/QdnM35XXv+Z4vOEZmvT
	jvr1KbnYwMJNDYKY8PadYctfWNUJzz1CBoma2FgvqLjoPjtGJQOLCmBxLwa6RPbeG4aDGfVIeKr
	mdIiYx0SiyfqgDtatBh3gSFU3nU17fx/qLW0F82skNzwwLvFF1lnTzlLZZu6rdz5vcykqOQv1Uc
	1sVGFw36tyobI3YTZN+fivP+NQjSiS90JEn3vU+Z/esYbQLvbBn0IBsyK1oE6xhvg7daCUTkKaD
	FYmbFWHZxl4aK0BAEO2v9L+EuKmeXKKi967l8h5S9tgDhsy2u9z0DKM5yQcPx+2wgN3awel7Hqe
	5vySNIHpwjnwi/bK3/oGkJwMXcyCHW1qiUW2dem958Tj/s3txJ7MGUweyW62+4Ssp4uJmz1zF93
	VqXJck/ezYkfwxcIVD3dgWI985HEP0iMfVkOuBGrN06a3rthaeywLDCLxloO298XaYyU0eGFVQ9
	T7wbywA8ITkMnvU1ySUzEbMKIl/R6u0sYJ/DJHJcVgg5MZj8hFaLeNx2vEdhrRx8gwXiP6yht1D
	WPGTY=
X-Received: by 2002:a05:600c:5252:b0:4bd:83e3:2db4 with SMTP id 5b1f17b1804b1-4bda5f5c76cmr37772065e9.18.1797600648629;
        Fri, 18 Dec 2026 05:30:48 -0800 (PST)
Return-Path: <ecordonnier@snapchat.com>
Received: from LBM9V6C4 (80-108-196-96.cable.dynamic.surfer.at. [80.108.196.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm21061473f8f.7.2026.12.18.05.30.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:30:48 -0800 (PST)
From: ecordonnier@snap.com
To: bitbake-devel@lists.openembedded.org
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>,
	Olivier Schonken <oschonken@snap.com>,
	Etienne Cordonnier <ecordonnier@snap.com>
Subject: [PATCH 2.20] fetch/gcp: treat all transient GCS errors as a fetch failure
Date: Fri, 18 Dec 2026 14:30:42 +0100
Message-ID: <20261218133042.555728-1-ecordonnier@snap.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 13:30:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20621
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

