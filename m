Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11546.1796628261330777601
 for <bitbake-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 23:24:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm1 header.b=O+AhVgV4;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.226, mailfrom: fm-256628-20261207072417fc41dc6d9600020793-d3e4we@rts-flowmailer.siemens.com)
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 20261207072417fc41dc6d9600020793
        for <bitbake-devel@lists.openembedded.org>;
        Mon, 07 Dec 2026 08:24:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=51UNF4F6jw8ahHAA/o/mbWNGod0zJKHmXBBeQxqj7dU=;
 b=O+AhVgV4fdY0oey3OKmR7CppLrrMYLaH9cYpFITIN+1U32+RCezB078EP81XkRkU0SEjjL
 RLfunpe4MtxOpTwSVk6QDZTYwUbddiddmVXP3h5IGViLw1tI2lzMOggbg1S8g2USzCCXVh35
 HhuOgsvmhNS1PLMmHVJldRrQca+1PtmoXVac2QrojzUJPIYj8DhrVBFXg0M7AxkUe8mzkrCx
 xtzj1BbA2WuQnvwS7997QFMgnTmSa+R+O9693kPAY1o9P7pO3XP30ofDEGkAytIrojYKR9Dc
 fZnYkFu7+D8i3feu6YeMsFP/A39Z4l7mp0uMNZt7Vaawr1WLKYtLw4pg==;
From: Peter Marko <peter.marko@siemens.com>
To: bitbake-devel@lists.openembedded.org
Cc: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Peter Marko <peter.marko@siemens.com>
Subject: [PATCH] default-registry: adapt oe-fragments to new monitor-disk-space path
Date: Mon,  7 Dec 2026 08:24:12 +0100
Message-ID: <20261207072412.10558-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 07 Dec 2026 07:24:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20540
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

This fixes current builds after
https://git.openembedded.org/openembedded-core/commit/?id=19600026654d3f1761fae47d89365092d0f2619c

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
metrics jobs are failing now for last 4 days...

 default-registry/configurations/oe-nodistro-master.conf.json | 2 +-
 default-registry/configurations/poky-master.conf.json        | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/default-registry/configurations/oe-nodistro-master.conf.json b/default-registry/configurations/oe-nodistro-master.conf.json
index cce21be0a..6099510d5 100644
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
index 2aa901485..35975d43b 100644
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
