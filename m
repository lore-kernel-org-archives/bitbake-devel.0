Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20945.1797515140902812583
 for <bitbake-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 05:45:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=APAO2fjr;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D14601A1AF1
	for <bitbake-devel@lists.openembedded.org>; Thu, 17 Dec 2026 13:45:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A5BE9604ED
	for <bitbake-devel@lists.openembedded.org>; Thu, 17 Dec 2026 13:45:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0F9E2103C1D65;
	Thu, 17 Dec 2026 14:45:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797515134; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=E/Vva4+L8TJvPcKR2R0wVTS4eiNVGgsOKfhUPBfsGJA=;
	b=APAO2fjrGLatJyjaHB0GmByJmXpvr38+9WLkEDV1HmRAR6WMsG362CkH7cB5DoQD4rGmnk
	L/++tWUFSAP2PdK6HRbX53baJWSTptLGCS+7aRqSEE4bvPiGzYqkIqK6E1fafLas7pY0w/
	T1kO8Zzu3B9+3knC+IwgxhoCKBjIC5w2nmA3IOl1MxTP0JDraKKR8Mn0FT9GmJm31DGxrp
	oDUSvSmoA8rB5BzVphyQN69HNOZFSQnrveP0STiaIpQzrUWyyXWyfpdNuAcnFjofGc8PXB
	Z8RhzCOVpky7sPBdLO+hhnJGw7YgP79gQDVBCUnq4q8sM9sXt7dH3LlaZu4hww==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Thu, 17 Dec 2026 14:45:25 +0100
Subject: [PATCH] utils: load_plugins: make it possible for plugins to
 return lists
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-allow-plugin-list-v1-1-4487a62912a1@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ7CIBBA0auQWTsJEIPGqxgXCNM6hlDCUNuk6
 d1Fu3yL/zcQqkwCN7VBpQ8LT7nDnBSEl88jIcdusNo6Y80FfUrTgiXNI2dMLA01uRDpHIy9Ruh
 dqTTw+n/eH4dlfr4ptN8I9v0LWytCMnUAAAA=
X-Change-ID: 20261217-allow-plugin-list-0e6cde4c128d
To: bitbake-devel@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1124;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=Ske+2ibp5tz8S67Zpapqg8N83UDhoQ/BF1GORXfzTKk=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrI+d506dy0ccPp1qmQ+kAPT52pP+3iJ+OqDvuL
 6xCh7yyNxOJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayPneQAKCRDRgEFAKaOo
 NjSCD/0b05MgNzn+nz7ElBJho3dPd6AuzCIfKezQmGDwvzoI8ikS6Y5GQ94a78+I3NjZJHVikbB
 V+GfvOYrt8vHqbfL84XDnH3ItdVpFiHmKRQBtCFHZAvIoyydxQJUWTkg9PDUUk16b93k9SZo4iU
 SwyX/Uks/hvO2deCjagCS0KAxduspTU95OQdmhaLSt4YlHkRuQ2Wj4iLRwd03uFKri8Cs9khapZ
 UgUlEshNgM0jaOwFnDp2zZQZ0rsZy0t3VbStuahEqaqKhiaLJbnkm/ABMHZAtBmK0yHUuXD0+ZJ
 9SUzvggrMSQAcwSkTsW4RYBbgc5WKQ4ZE3jX+iDVItqjHIhID8jvaMs43ayiqbvmmfkdu4l4WLF
 XPRW1wHTV+S21TrhC2EX/w1R2pMH8NZSaw3ZA4MQ6/swqAXJRlrCO5BRAC5csbstDw8mKxRQszb
 xIo3EKM0XhIzRAMLecX/g/pmCUjn85fi0vrVp5Q+312FoPhSLmPvp8RD/k3WspDEh+zZCynmZMU
 QkqszUVUS+tkpXr6cZdmgYwH4GHM1NzSLcB78g0l+f7B33uXxKJAtdvOz7H0iapefD38495kMNJ
 kPDFYxtFq/ntpbf0bjuYDl+s6xA8Yc3dPW/WYKwjgB2Qgh3TVB7OzH516gVfb0IIyc9lWfk09Cv
 IwtD5a3QtV+LrJw==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Thu, 17 Dec 2026 13:45:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20603

Adapt load_plugins() so that it is possible for plugin_init() to return
multiple plugins. This allows factorizing code in the plugin files when
two plugins are very similar.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
Note: related patch "lib/bblayers: add bitbake-layers show-distros" sent
to OE-Core, depending on this one.
---
 lib/bb/utils.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/bb/utils.py b/lib/bb/utils.py
index 8fa4bcf9d..1a1d927f4 100644
--- a/lib/bb/utils.py
+++ b/lib/bb/utils.py
@@ -2122,6 +2122,9 @@ def load_plugins(logger, plugins, pluginpath):
             plugin = load_plugin(name)
             if hasattr(plugin, 'plugin_init'):
                 obj = plugin.plugin_init(plugins)
+                if isinstance(obj, (list, tuple)):
+                    [plugins.append(p) for p in obj]
+                    continue
                 plugins.append(obj or plugin)
             else:
                 plugins.append(plugin)

---
base-commit: 4115d8448437395688ea4dc26495425468bea83e
change-id: 20261217-allow-plugin-list-0e6cde4c128d

