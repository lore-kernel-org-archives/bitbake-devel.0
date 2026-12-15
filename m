Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.98837.1797337381924385639
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:23:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=ZpFaqw8W;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.54, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso4357275e9.2
        for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 04:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797337380; x=1797942180; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=URfb34FO2kmG8Nf6TP354fmIZoOoEhCBfCDYmcGFk4Y=;
        b=ZpFaqw8W8Ora6Zczs7Qme5A9WwiZ14nvXn+8IJF7ptJubgVxmP2lvlHXjOhJSSItJ2
         mvmXC5vB9xen+wYGdpuMS1iv+4Fd1GNKiEGxuuKfA69yWYMsWaCVsdw7Hs+/QHRXKFUM
         CojsXSU07jkdoXuHu6gKqH8ksFPt8lXSUIElw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337380; x=1797942180;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=URfb34FO2kmG8Nf6TP354fmIZoOoEhCBfCDYmcGFk4Y=;
        b=df07Byob1FOFWGRvi8F+tdMakAJnpMASYYG5hNlqcP8OAikal6VE0X0po4HERuU1Nf
         rv1ynMwPpichCQmD54FhoufXhTvucwIU8PMMSMJaIDeHHT/mWh8bZHpP9Jb+4sHe5wYF
         xHhWYo1ILH8Xi2GVtAtPoKTRed8ckqyMJnvuNBcn56ENG7/bMaguWzL43upmiGULfivT
         OOO53p6kFEPTY9FWMtvZgrRtuLhKDlngHV83gGQYq7rQHY5WIolXjXUpH76lL2xLoITZ
         jEI3khDwXBfXXydkiE1Bs/mfEgbh4ReCAGoTKUNEfQ6RfuE4GmWPXSBIF4uRn/4DETUH
         extQ==
X-Gm-Message-State: AB4q+uFObcvbvpT40d03Vp94+cZZQXiU1lYELoOlawkpT1ceHAEntqti
	1r8GAlrPfJae7IJbkDNk6g0+K57wfobg6hXpWrvLugcpeql2CsDTrO2P5QRsBkMfn/bk56f3jg7
	uazLOVIE=
X-Gm-Gg: AZFdTZf8lx5HUPHNYHTtXWXOK3RE3n2+isY2j877ZAx6VEe7apP6ua92RtqssBkMJfw
	Nq8fVpeWaGGl2n0rvOMwRoIOsNDHW+Y9pxmAlok8hEbxXHsNQHyZTzit6BMS1GW+BV0LIzUHgne
	PhH5/5Y2ZG5UWWPtmZ/O3igIKwpsu6i/QhZ8QCSD4eORw/8+tSvM19gs3aNrHsLHgDYQvImNmHu
	8vHLArKxAJq5JeZ07NsKkAAEOTI7ud3ju1OoO8gYCjh6pVOMoHP3gWQgEt5ZsPrpq61B580yVMQ
	C3VGyFK5KrCLiY1d7lWSK7Bn2UAwIwadtg+tLJipi3sJ2+fgWzOnh77PZIXGwd1TDUYHxNvl8Fm
	cbAFxYuFaF6u09HkfYSssoyDzN1nt7rKmPfOcEdVoig55tIlqcPQzG+9YmkXAvjiBTjFJpaDB+u
	evM9JTW2Ak2ZiEU3BSItQLgKfDNNFB6jdBPyli+2JVAY7b16sINxTGCmFOEZ8h1pkpLFyiJGxc+
	OdnBUIGYeinSzhQUR1yjjncukBB9cYJpfRywHcyJ/TLmIzpNTXhfwD4bxfYOqktNGZn56NEsxSM
	beIZX9JyoSX7J4g8o0LpCaoPLP3ckTbd2pEfD+QS8FGYwmOZFq+EDNH4
X-Received: by 2002:a05:600c:8519:b0:4bc:1e57:f884 with SMTP id 5b1f17b1804b1-4bd8c195e30mr31491505e9.8.1797337380347;
        Tue, 15 Dec 2026 04:23:00 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm42465735e9.9.2026.12.15.04.22.59
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:22:59 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH] cache: Use getBool() for EXCLUDE_FROM_WORLD
Date: Tue, 15 Dec 2026 12:22:58 +0000
Message-ID: <20261215122258.252982-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 12:23:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20577
Content-Type: text/plain; charset="utf-8"

Convert EXCLUDE_FROM_WORLD to be a boolean value.

Bump the cache version since the cache format changes.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../bitbake-user-manual-ref-variables.rst                   | 3 ++-
 lib/bb/cache.py                                             | 6 +++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
index e2cf5cd57a2..cdb2d74ee80 100644
--- a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
+++ b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
@@ -1184,7 +1184,8 @@ overview of their function and contents.
       ``bblayers.conf`` configuration file.
 
       To exclude a recipe from a world build using this variable, set the
-      variable to "1" in the recipe. Set it to "0" to add it back to world build.
+      variable to True in the recipe. Set it to False to add it back to world
+      build. Any other value is an error.
 
       .. note::
 
diff --git a/lib/bb/cache.py b/lib/bb/cache.py
index dc07a3c764a..7116f1971f8 100644
--- a/lib/bb/cache.py
+++ b/lib/bb/cache.py
@@ -27,7 +27,7 @@ import shutil
 
 logger = logging.getLogger("BitBake.Cache")
 
-__cache_version__ = "158"
+__cache_version__ = "159"
 
 def getCacheFile(path, filename, mc, data_hash):
     mcspec = ''
@@ -114,7 +114,7 @@ class CoreRecipeInfo(RecipeInfoCommon):
         self.pv = self.getvar('PV', metadata)
         self.pr = self.getvar('PR', metadata)
         self.defaultpref = self.intvar('DEFAULT_PREFERENCE', metadata)
-        self.not_world = self.getvar('EXCLUDE_FROM_WORLD', metadata)
+        self.not_world = metadata.getBool('EXCLUDE_FROM_WORLD')
         self.stamp = self.getvar('STAMP', metadata)
         self.stampclean = self.getvar('STAMPCLEAN', metadata)
         self.stamp_extrainfo = self.flaglist('stamp-extra-info', self.tasks, metadata)
@@ -222,7 +222,7 @@ class CoreRecipeInfo(RecipeInfoCommon):
 
         # Collect files we may need for possible world-dep
         # calculations
-        if not bb.utils.to_boolean(self.not_world):
+        if not self.not_world:
             cachedata.possible_world.append(fn)
         #else:
         #    logger.debug2("EXCLUDE FROM WORLD: %s", fn)
