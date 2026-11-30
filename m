Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34864.1796052532014393568
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 07:28:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=T6QB1+n+;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.50, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492690dd5daso8270166f8f.1
        for <bitbake-devel@lists.openembedded.org>; Mon, 30 Nov 2026 07:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796052530; x=1796657330; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/smhBZ3EkHQx/M2XmteMAfuYSRDxqdjWMmupfdkme2I=;
        b=T6QB1+n+6AviS4eLO2zTnXzC+hOVJRcmv1QUEGNihgdPxsnqMXT3kpQino7vFxqLI1
         qnm6jtucMvHVMpAZI6TMB+MpsxI8fJh2pkPqikVdosu6KpDGCwMO7ie44XuCo3L2A9h/
         xXaVl2VRaLocRFDvDwoogeJEMn9ssey+2VN9A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052530; x=1796657330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/smhBZ3EkHQx/M2XmteMAfuYSRDxqdjWMmupfdkme2I=;
        b=R0ynSDhzfBPz8ZS5rcueScxxByKShiQysBQiQ4s+f2EvM948zlFF9oiQrgKU4jN4Cw
         FptjnT1VOS+se4SacZx8iQNfQIqKyyeEZ0jqnlYkAwll6T08370S6Nmv7knHBTGvD7Dw
         gXZcQzUIYO2y70LIbV6l09ukryOLkNq8sLoRdlOJX5YZoZQERkotj34GHtq3zcaUwhU2
         /JRjRYNfIS6lkc30x0anbwvcVJn30uXT6PLjiN6qUn0yx86uxXGE0mPkO6vhnR4tuqYV
         16985+KlQCOE5eBwpyxfNxyQfDpyzugu8LQvcQCE7DL8VBQu8fofR4lox7vU6XVOrTw0
         DlJw==
X-Gm-Message-State: APuU4Z9v1ilFQKL7YziaOxL/or7CQ73pTP2bTjjMHqJ9DUPRaF1yQw56
	/cqJVofIuWkhwE3Qx7iYU9orps6cKGwokeByIHoM/IAliR4B8BOmAOGjj4tAvreLkSBPQYwxh+2
	vodUnWBk=
X-Gm-Gg: AZFdTZeyLHVrR9SYhmkVXwlQpNjYGBKgqddMcJMtG7pJCG0yuMXxpRaCtSr7TaW8Bwa
	l2rgo6TK6lyEF0IRywbxRj9797h/MaPBZc436O7N5RJ8ET7OHcUX0aAUkNULInYJSdLXVkoyKYm
	j0RnUHkm0NaAa5cBcqzT6bVe/kgkHVczW+72Bt2YiP2DWBkgybGsz/lJu/7mpKjOWblCFej1dTt
	+kDoyoGikow5l1CO40ikP/Z7i29MMSxPY2w+xOKFC7noZLvlGBzyMcI/v47mKk8seeP+X+cyS8T
	5mTCNPeJ4CdYeNfuOv5s+UpXKN+36CSOLOWFRIdX1Pep7bM/wym/TNSqjyIt7gzlsB/k491TOks
	3QV3/PnHLZCIX9IgHjOE12rUuczGLXY4WpxPyYj+TMbhmcfLZenrGlE3eZahfVQSzS7cW+Bt4GZ
	RAqIIC1NYhd7bsUTHxkkYwDqyvS5MfTqU071DHhmD/+o+CKAJogWaGYKMvEFARbvW0TlXOtZixH
	2/ocrdq3j9JP1tuiLzyzJQx2oW4vZKcDEqmAHKeJyll1kQv6plRsc5P12LoKoJE6Qx5DMrItoCY
	SRc7OPy2tMfDZcIy3eW0899nGcT5c8n8y9kgrcBOak2hSLL0OIi/0LQuKw==
X-Received: by 2002:a05:6000:2c13:b0:4a6:dfe3:fd93 with SMTP id ffacd0b85a97d-4abb41f4dc6mr62448330f8f.40.1796052530220;
        Mon, 30 Nov 2026 07:28:50 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:2444:81bb:2aff:8d84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm66033172f8f.48.2026.11.30.07.28.49
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:28:49 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 02/17] cache: Add support for BB_CACHE_EXTRAVARS
Date: Mon, 30 Nov 2026 15:28:32 +0000
Message-ID: <20261130152847.3472849-2-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130152847.3472849-1-richard.purdie@linuxfoundation.org>
References: <20261130152847.3472849-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 30 Nov 2026 15:29:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20491
Content-Type: text/plain; charset="utf-8"

This allows the metadata to specify that some variables should be cached on a per
recipe basis.

This is useful for example to allow RECIPE_HOSTTOOLS in OE-Core to error up front
in a build if tools are missing rather than the build failing part way through.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 lib/bb/cache.py | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/lib/bb/cache.py b/lib/bb/cache.py
index f09716fa719..a1d8bfbd8dd 100644
--- a/lib/bb/cache.py
+++ b/lib/bb/cache.py
@@ -27,7 +27,7 @@ import shutil
 
 logger = logging.getLogger("BitBake.Cache")
 
-__cache_version__ = "156"
+__cache_version__ = "157"
 
 def getCacheFile(path, filename, mc, data_hash):
     mcspec = ''
@@ -131,6 +131,11 @@ class CoreRecipeInfo(RecipeInfoCommon):
         self.fakerootnoenv    = self.getvar('FAKEROOTNOENV', metadata)
         self.extradepsfunc    = self.getvar('calculate_extra_depends', metadata)
 
+        self.extravars = self.listvar('BB_CACHE_EXTRAVARS', metadata)
+        if self.extravars:
+            for var in self.extravars:
+                setattr(self, var, self.getvar(var, metadata))
+
     @classmethod
     def init_cacheData(cls, cachedata):
         # CacheData in Core RecipeInfo Class
@@ -168,6 +173,8 @@ class CoreRecipeInfo(RecipeInfoCommon):
         cachedata.fakerootlogs = {}
         cachedata.extradepsfunc = {}
 
+        cachedata.extravars = {}
+
     def add_cacheData(self, cachedata, fn):
         cachedata.task_deps[fn] = self.task_deps
         cachedata.pkg_fn[fn] = self.pn
@@ -237,6 +244,9 @@ class CoreRecipeInfo(RecipeInfoCommon):
         cachedata.fakerootlogs[fn] = self.fakerootlogs
         cachedata.extradepsfunc[fn] = self.extradepsfunc
 
+        cachedata.extravars[fn] = {}
+        for var in self.extravars:
+            cachedata.extravars[fn][var] = getattr(self, var)
 
 class SiggenRecipeInfo(RecipeInfoCommon):
     __slots__ = ()
