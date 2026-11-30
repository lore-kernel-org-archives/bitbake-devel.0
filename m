Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34600.1796052539619052924
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 07:28:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=QppMkT1H;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.50, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dee593f18so10165472f8f.3
        for <bitbake-devel@lists.openembedded.org>; Mon, 30 Nov 2026 07:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796052538; x=1796657338; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fyHdAJilkihTrWUFgs2hxWk22EGj/r+gMA/fduXBHhE=;
        b=QppMkT1HbTO/QQBiaaessJi+3hxHTaGCU/tikC9qGpSxHCInS8d/rYAAHXN5eINdb7
         Xe9lCZV0/wmkHOrbO4iYxwdo2ed0lRwd1YL36+Uvl9O+6LUVVBudtpB1N+pgPdi+9itH
         z1hSkNEG0xiPCo71UQAqaASfe6asfs3r6bIaI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052538; x=1796657338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fyHdAJilkihTrWUFgs2hxWk22EGj/r+gMA/fduXBHhE=;
        b=r7aDpj4+3Nnc3fARb0aWW/0ILGqT8uNOmcBbna4Ii9F6H8yPHLO+dI2HXAd4z9+xUk
         8PohQhmM6keCNg/8TJ3rDpud3F4dqBCE+nM+mknCg52WzoED0mVdYEyotVBi6V+z6+NA
         D+fFQiJFvLc3FkbZwVTV7UEJb74mB1C/e+Effa36ZcG3n4QRX1DIEAeUvA/9F8gbz2/m
         fOcgHcyKiz66VokBd+CzxZ3HTumUnpTTrsfpF8EnLALJsR4BU187qPn4fC+HzyHLKcJC
         Pi/WtT9N43iSnEaulJTqIPL2MEgDs90zAAC1T1MtWjS2C/eGgI1pa463FXkqkPxggsSc
         cj4A==
X-Gm-Message-State: APuU4Z/Aa/s/hegsyEVXvo4JwxZmz/pn5z001WjGYRbA3sYd/9IFFYD1
	YcdOumcrqf40+iaLOSoX0JQEbZWGQ6T13oPEor5DIAs3+Z1MRXz6+F79rNBRDHpOdKzh69SpQU7
	aQGYkCcY=
X-Gm-Gg: AZFdTZeXD43NkmYVjTpy9EdmNL0Zg50xKSyI0ZQQEzCqA1jbEoaUlNHi40EK12to91I
	wltPb5OF1GIP1slf/hH302U1apn37dl1EKxULbSMhC2qTzws7/vugtMNmX3ZmR0N9PsBb+jgjzz
	SDdodSrwa5DQlI7OafQfzxR8XR2vwxe40Exst2hlO4Ducp8s9sRnMvQHDaF0jlkQsHVO4E+087h
	qZAYf0/0gWFz7kqgvgXQGS+s1LivJ//NlTMZdaYUYkRGwfgt8AGFkzY0PvyA+HV7VmIvAOZPOLA
	GOUNp+7RiA8pXneYThrZnRhOCtZXENJanygCgJVpfhlawegwgxMKHBSd1MusNl/Hni259+bn49W
	zsx5sVBopWIuhh6Jl+DY0bgOxbTd+rT3gqzW/b6xZu2O1aVo0cSugQBEf6aOqx5EiOM38VY7vZS
	JFAFCaZ89mV9Zu7A3tJo1OAMyUElSLEs2WbQsSsF8bAuJjaTuDzPCxqoDD6TIMZ7JlVmwvW0ICB
	uQ1TYLN48iiU2brz+D43iOg1mS6W8d0jC/AfmgRpm+w6JEg2Vs4WmqnLDu0/qZ8xLP2AeHMefoe
	xKrkVfgvj1W54LAB8xED07pHWq3wcXYvO8jgf68P8wtJIZAEauIj7F+ehw==
X-Received: by 2002:a5d:4841:0:b0:4a6:a704:4b72 with SMTP id ffacd0b85a97d-4abb395664fmr47082817f8f.35.1796052537883;
        Mon, 30 Nov 2026 07:28:57 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:2444:81bb:2aff:8d84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm66033172f8f.48.2026.11.30.07.28.56
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:28:57 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 08/17] default-registry: Update for new layer names
Date: Mon, 30 Nov 2026 15:28:38 +0000
Message-ID: <20261130152847.3472849-8-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130152847.3472849-1-richard.purdie@linuxfoundation.org>
References: <20261130152847.3472849-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 30 Nov 2026 15:29:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20497
Content-Type: text/plain; charset="utf-8"

With the layer changes, various layers are changing names. Update the
fragment references to use the new names.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 default-registry/configurations/oe-nodistro-master.conf.json | 2 +-
 default-registry/configurations/poky-master.conf.json        | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/default-registry/configurations/oe-nodistro-master.conf.json b/default-registry/configurations/oe-nodistro-master.conf.json
index c5d966618d4..cce21be0ad6 100644
--- a/default-registry/configurations/oe-nodistro-master.conf.json
+++ b/default-registry/configurations/oe-nodistro-master.conf.json
@@ -30,7 +30,7 @@
             "description": "OpenEmbedded 'nodistro'",
             "setup-dir-name": "oe-nodistro-master",
             "bb-layers": ["openembedded-core/meta"],
-            "oe-fragments": ["core/yocto/monitor-disk-space"],
+            "oe-fragments": ["oe-core/yocto/monitor-disk-space"],
             "oe-fragments-one-of": {
                 "machine": {
                     "description": "Target machines",
diff --git a/default-registry/configurations/poky-master.conf.json b/default-registry/configurations/poky-master.conf.json
index 452d933a576..2aa901485be 100644
--- a/default-registry/configurations/poky-master.conf.json
+++ b/default-registry/configurations/poky-master.conf.json
@@ -35,7 +35,7 @@
         {
             "bb-layers": ["openembedded-core/meta","meta-yocto/meta-yocto-bsp","meta-yocto/meta-poky"],
             "setup-dir-name": "$distro-master",
-            "oe-fragments": ["core/yocto/monitor-disk-space"],
+            "oe-fragments": ["oe-core/yocto/monitor-disk-space"],
             "oe-fragments-one-of": {
                 "machine": {
                     "description": "Target machines",
@@ -64,7 +64,7 @@
             {
                 "name": "poky-with-sstate",
                 "description": "Poky - The Yocto Project testing distribution with internet sstate acceleration. Use with caution as it requires a completely robust local network with sufficient bandwidth.",
-                "oe-fragments": ["core/yocto/sstate-mirror-cdn"]
+                "oe-fragments": ["oe-core/yocto/sstate-mirror-cdn"]
             }
             ]
         }
