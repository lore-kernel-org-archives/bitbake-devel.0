Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1744.1796326903373312738
 for <bitbake-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 11:41:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=TG8idvux;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 535D3C000A1
	for <bitbake-devel@lists.openembedded.org>; Thu,  3 Dec 2026 19:41:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AE3FF604C0
	for <bitbake-devel@lists.openembedded.org>; Thu,  3 Dec 2026 19:41:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 21CC911EA0951;
	Thu, 03 Dec 2026 20:41:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796326896; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=J/Lt+FdVTNZS99CYW+8E8Lcn/whH3zixogGqWTgfMjY=;
	b=TG8idvuxaPG9Hk5KTh1+Qa9byYWt0RHtSuE5dOosgxWLpCLZtAuDegJen+Jq9AAsQ2UODt
	QJ8/PPzZ4NZG5ya2DxNa7AzZq+5qHdotc1oMk71gL446TGC/dP8JEmFFdktfkw44oZ1hUa
	UmnTwPJyt00A0oE2wGJ9H/qkN3DqffVlc/YGPpVbbfqoCR8CCvhyqUgNZafavUwTF8oMJi
	axJTFnWhhL/PoAo3Dha5/ewBrCptG/RSgzvIDRLYFYRJjQVk1RHO4VuCAffAKcq9nyPogu
	ofX9kWB9p/Si5Pt30FPW4tX8mkwmqaaSKXvsZIQ8o0RQltwORkfDthobUToSKw==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Thu, 03 Dec 2026 20:41:21 +0100
Subject: [PATCH] default-registry: update monitor-disk-space fragment
 location
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mathieu-move-fragments-v1-1-bcf805690705@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAODFEWsC/x3MQQqAIBBA0avErBswg6iuEi3EGXUWWmhFEN09a
 fkW/z9QOAsXmJsHMl9SZEsVXduADSZ5RqFq0EoPnVY9RnME4RPjdjG6bHzkdBSkcSLriCblFNR
 4z+zk/sfL+r4f7Z/p8WgAAAA=
X-Change-ID: 20261203-mathieu-move-fragments-d89dcfdd90f0
To: bitbake-devel@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796326895; l=2018;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=IsW7di6ZceSINz/gLlucqMje3Ip1W1jb74cf0acsCN0=;
 b=IAz0dmdoldS68jpYi36P0aneTKGfhHqS+xg6ahrSoM6aDycFjaPZy4gPGnO1YDWHL2EmyZwph
 lNcWVFis7S9AQO6ti49qD/APBsVJTZqtDT16+XhO9Um4yREYWF3Lwar
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Thu, 03 Dec 2026 19:41:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20527

The monitor-disk-space was moved to the non-yocto folder.

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
 default-registry/configurations/oe-nodistro-master.conf.json | 2 +-
 default-registry/configurations/poky-master.conf.json        | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/default-registry/configurations/oe-nodistro-master.conf.json b/default-registry/configurations/oe-nodistro-master.conf.json
index cce21be0ad63..6099510d56d2 100644
--- a/default-registry/configurations/oe-nodistro-master.conf.json
+++ b/default-registry/configurations/oe-nodistro-master.conf.json
@@ -30,7 +30,7 @@
             "description": "OpenEmbedded 'nodistro'",
             "setup-dir-name": "oe-nodistro-master",
             "bb-layers": ["openembedded-core/meta"],
-            "oe-fragments": ["oe-core/yocto/monitor-disk-space"],
+            "oe-fragments": ["oe-core/monitor-disk-space"],
             "oe-fragments-one-of": {
                 "machine": {
                     "description": "Target machines",
diff --git a/default-registry/configurations/poky-master.conf.json b/default-registry/configurations/poky-master.conf.json
index 2aa901485be2..35975d43b94c 100644
--- a/default-registry/configurations/poky-master.conf.json
+++ b/default-registry/configurations/poky-master.conf.json
@@ -35,7 +35,7 @@
         {
             "bb-layers": ["openembedded-core/meta","meta-yocto/meta-yocto-bsp","meta-yocto/meta-poky"],
             "setup-dir-name": "$distro-master",
-            "oe-fragments": ["oe-core/yocto/monitor-disk-space"],
+            "oe-fragments": ["oe-core/monitor-disk-space"],
             "oe-fragments-one-of": {
                 "machine": {
                     "description": "Target machines",

---
base-commit: d9773f7a91b09d5ebe04549d300d0937bc626aff
change-id: 20261203-mathieu-move-fragments-d89dcfdd90f0

Best regards,
-- 
Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>

