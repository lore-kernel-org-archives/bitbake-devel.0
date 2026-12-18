Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10516.1797601144368803010
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 05:39:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=A3JsqwXx;
 spf=pass (domain: snapchat.com, ip: 209.85.128.50, mailfrom: ecordonnier@snapchat.com)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so16023295e9.3
        for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 05:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1797601143; x=1798205943; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l07kq84v5MhuxSuvq3O0ncY/DjZksFJHIAGLXIAY/+I=;
        b=A3JsqwXxL2eUVZg6vQfYR+K9qL0Y/j0JszlFlKp+dPy0BxjpdTME6BrC350DzQ1HO/
         mKtHi7XiM5lmjdHo4Qbi5PltfS8utb5IwTJvDpUy5zYCcWOIyaD+kF9JKI6nUG5jQnCS
         3K271CSA2wQh71ndHz7TPuq7Jq/+sxDRi7rog=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601143; x=1798205943;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l07kq84v5MhuxSuvq3O0ncY/DjZksFJHIAGLXIAY/+I=;
        b=cNOONljnFssnrzzSd/R51s3P7xgBm0v1n64auuddDMxIaGdXLQcXzw6i7IHTs12AnD
         GUt+05JnNfIYXXw1F8N4RPUef1ZRtuwZLzOfZB7D5onECf5snc5xZuyy2y3k2R5LA+lm
         ew0zOuH+KzT48ctUhoDb8DZHZqli/5pLjJCc22TEAxLWakBSMw5Xnl/97BsDfgzxuLdo
         4rWmtlMXnkEaFdQhvUc1my5Q9bSGsseUER5aQUZRXDIH0zuSAsoXjDj9BFURN4Zt9vql
         bX8Z05rdIi/dz6rambg3EVbYpBDqXLPvd5IIbTyg7zqXdUeNp2NC6P+HcQHIbxnMvgay
         LpfQ==
X-Gm-Message-State: AB4q+uG5gX2bOp2LKEoiFR01nEoqSmzT+Eu31bhMgwdGlcCNWW7iwhQs
	+s/JUIg66qVsJwyodpfQRsUZIV7SsCGmAJBekPbgFWfphtVzzfSZztvxjswDkRy/P2haDzZGRIy
	onj8gMZ2NTQ==
X-Gm-Gg: AZFdTZdThaOZrzSyBFb1BPWCxoYqgAG1DytzOafXDrllfGcj+CxepLuS+ha+XWn73bd
	pXVqFAUoRvP6185OvdoRp6l9AgWUi/vueKPbqvN7U+Al5coitnB0HC2/LPAYH36PMu8zOk40m1i
	QXdNHkBCJT/W4Gxtu8jvixMWXfwtD57Zfn3Yqi8exQJdJA7lpyDfdiTguvCFvxXmr63NjKoiwEK
	nmxFA0Avmuu0W7/Mp0rXzfnng7W4yOwpUC4EfTdbJXdPYZFAaGW5YLRzNyGXs8xsfQUbJpvQsiQ
	Mn1ZJhrCtrmXpuxrsQE13AD8GsLPcqsApffbbIqflgIXngdjIp54bzout2xX20c7JJO4OcqAC2z
	bYjfpZ3chltVqY31tFH5hYHmsyNtWJsIu/5ooX1t1eLNMp+LRb7yogwdDROsIKVJpYlDZnEBhku
	OesEcGfEBGDt978QmZC9APPpjrzwOI524lzuOlWrOhIFYgDpjSz3rWlhw4rqXuzMEmq2AXHvIGk
	OsN7ZzKXreUOY7XDL9dy9+lMDbbBzqsgm7koMZR/MUwnrshCQPZdPNc7leyE7fRyF/zVuFY60E5
	+3ELpP0UcgQeKBM8Q7yYApaD3YjxMV22k4umlw8N3lSQ1NOqFXkIxK/FhYkHkay26XqGWnVa+fY
	8q3Dc3DH/+Bc1MBSYF3l6Remx1es5Whq9Th3TKpm3soNRFsGx4KdliZkKOEtpCS+/0jsgJ1wPGU
	/ScgQ=
X-Received: by 2002:a05:600c:3e0f:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bd9e0cc7bfmr99830945e9.24.1797601142750;
        Fri, 18 Dec 2026 05:39:02 -0800 (PST)
Return-Path: <ecordonnier@snapchat.com>
Received: from LBM9V6C4 (80-108-196-96.cable.dynamic.surfer.at. [80.108.196.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm20001147f8f.33.2026.12.18.05.39.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:39:02 -0800 (PST)
From: ecordonnier@snap.com
To: bitbake-devel@lists.openembedded.org
Cc: Yoann Congal <yoann.congal@smile.fr>,
	Sebastian Muxel <smuxel@snap.com>,
	Etienne Cordonnier <ecordonnier@snap.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>
Subject: [PATCH 2.18 1/2] fetch2/gcp: treat GatewayTimeout as fetch failure
Date: Fri, 18 Dec 2026 14:38:46 +0100
Message-ID: <20261218133847.570376-1-ecordonnier@snap.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 13:39:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20622
Content-Type: text/plain; charset="utf-8"

From: Sebastian Muxel <smuxel@snap.com>

blob.exists() and blob.download_to_filename() can raise
google.api_core.exceptions.GatewayTimeout after the GCS client's own
retries. Uncaught, that escapes as a hard error instead of a normal
fetch/checkstatus failure (and blocks mirror fallback on download).

Catch GatewayTimeout in checkstatus() and download(), log a warning so
the timeout is visible, and raise FetchError.

AI-Generated: Cursor with Grok 4.5
Signed-off-by: Sebastian Muxel <smuxel@snap.com>
Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 251f01e9afa1dcb9a49f8a31981e698017a43754)
Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
---
 lib/bb/fetch2/gcp.py | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/lib/bb/fetch2/gcp.py b/lib/bb/fetch2/gcp.py
index 86546d40b..462b8e97a 100644
--- a/lib/bb/fetch2/gcp.py
+++ b/lib/bb/fetch2/gcp.py
@@ -57,7 +57,7 @@ class GCP(FetchMethod):
         Fetch urls using the GCP API.
         Assumes localpath was called first.
         """
-        from google.api_core.exceptions import NotFound
+        from google.api_core.exceptions import GatewayTimeout, NotFound
         logger.debug2(f"Trying to download gs://{ud.host}{ud.path} to {ud.localpath}")
         if self.gcp_client is None:
             self.get_gcp_client()
@@ -71,6 +71,13 @@ class GCP(FetchMethod):
             blob.download_to_filename(ud.localpath)
         except NotFound:
             raise FetchError("The GCP API threw a NotFound exception")
+        except GatewayTimeout as e:
+            # The GCS client already retries GatewayTimeout internally.
+            # Raise FetchError so mirror fallback can proceed.
+            logger.warning(
+                f"GCP API GatewayTimeout while downloading gs://{ud.host}{ud.path}: {e}"
+            )
+            raise FetchError(f"Transient GCP API GatewayTimeout for gs://{ud.host}{ud.path}")
 
         # Additional sanity checks copied from the wget class (although there
         # are no known issues which mean these are required, treat the GCP API
@@ -88,6 +95,8 @@ class GCP(FetchMethod):
         """
         Check the status of a URL.
         """
+        from google.api_core.exceptions import GatewayTimeout
+
         logger.debug2(f"Checking status of gs://{ud.host}{ud.path}")
         if self.gcp_client is None:
             self.get_gcp_client()
@@ -96,7 +105,18 @@ class GCP(FetchMethod):
 
         # Path sometimes has leading slash, so strip it
         path = ud.path.lstrip("/")
-        if self.gcp_client.bucket(ud.host).blob(path).exists() == False:
+        try:
+            exists = self.gcp_client.bucket(ud.host).blob(path).exists()
+        except GatewayTimeout as e:
+            # The GCS client already retries GatewayTimeout internally.
+            # Surface a normal checkstatus failure and warn so the timeout
+            # is visible to operators.
+            logger.warning(
+                f"GCP API GatewayTimeout while checking gs://{ud.host}{ud.path}; treating as unavailable: {e}"
+            )
+            raise FetchError(f"Transient GCP API GatewayTimeout for gs://{ud.host}{ud.path}")
+
+        if exists == False:
             raise FetchError(f"The GCP API reported that gs://{ud.host}{ud.path} does not exist")
         else:
             return True
-- 
2.53.0

