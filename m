Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71409.1797932437328845867
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:40:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=0ltHaA0J;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id EA6D94E41A6F
	for <bitbake-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:40:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B9489602E5
	for <bitbake-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:40:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1E9DF103C1A89;
	Tue, 22 Dec 2026 10:40:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797932434; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=SR4wWJSJE5yVEsj8NmMoiUO931SYyLu+ttdLqoLFec0=;
	b=0ltHaA0JVNmEhvMSHel36kBEiAaBFDYD2rCj/6UQ8bS3giSIzLfLBiWLKoCc3Bm3PAn9+J
	zieeNcsd7HTJevGzP2MyS8gjmJRMf9ajgDvNOrxbg1wl1aLzMObt7ThQkknnWNF6bLJV1r
	Vy2s9HyEet0gxqAgG/4Mv9iYZ4nIITLK+zGh+grbuNTLt+O0EFEs0OquyoBoAfnpdx+t4H
	RhB1ilVEs5Ktgzqj0N0C2/NUUFRUEsQgQTWZnwv81XsisUBDGSdCMVIHQ9uIwoNwBvch7Q
	pOJJlvwooAZfPOcOeCiT224adI2ViveAowU+OjphdoQDPKSvc5ntNO8xKGrNuw==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Tue, 22 Dec 2026 10:40:25 +0100
Subject: [PATCH v2] utils: load_plugins: make it possible for plugins to
 return lists
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-allow-plugin-list-v2-1-42397b31d8a1@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0K6dgwzIYCuvIdhUcooY2pLWkAN4
 e4W3Lt8yfvvLypyEI7qnC0q8CxRvEtAh0yZXrs7g3SJFeVUImEF2lr/gsFOd3FgJY6Qc2k6Lgx
 S3am0GwLf5L03r82P49Q+2IxbaDP6NPPhs5/OuHn/+jMCQlHUlS7phKTx0no/WnFH45+qWdf1C
 0rnMm/GAAAA
X-Change-ID: 20261217-allow-plugin-list-0e6cde4c128d
To: bitbake-devel@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1287;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=eSqEpFDBZA2EeTMkeJSKyaTaR6t7fRiTupxf3Lbqoi8=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrKkWLMIleoMkFHiScNR6WKoYKhHAQUWMU611UQ
 NjeuOR+7r2JAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaypFiwAKCRDRgEFAKaOo
 NsRWD/0S332odsr9jf2IIqTuknAVecgp6QqLFgFRRYne5q+TE7Kv/nNjHXcK6pCCT/w4TJ/FgAd
 OeFR1RVhP89x1iOz8IzCvd6xa29QPNxPZoKVNv9tEiZnqOdSYHI1V6HPEiXHA9STqEh/Ya/pXsY
 bz+ZWs2jcrfJRCmDZS/V0gA9fvt2escABb3lJGjpv9WMWxk3LJHAxM9rOA5gUCpYMIyEVabkYWB
 xjRVvV91g77ZFy6Euuc2nqjepipr7vteCUv7IGVd+S2lB1cVmH2KH2x637XNbtYbUaIh/7mKqhZ
 h5e8sW7PdvEIwFHr9UB4SUHcEYP+hWWoZLyX/oDmbBgpgrxljez6h0KNzIL27h0uaZJA242lzAI
 W9ee7184chB0swxI/kEsvs0pI5ZMS2yPFBJfa0TU4lCMbw2ENPBV3w4oR5Byu82mShI3uqBr8ab
 jgqTErSE8YCrubVpA15VrF4LMH4b24sc3drCVpEbNDlMeRWEeGqwDn5RlsHQzVkpMILPPMXPozg
 xpmvtIEeKBt+9LvUMLqFB68eUPi+OpVbTdHsnI46t19GK4yTyzAssr8DzP9MocDF2Tok5daXBZM
 ZjTfyc92hD5OG6dVkohtfpa/6OejiEfOlrb0/csd4Q+7pGzc6RNDDKjnAA3K7oSgAAfkN5THlAR
 V2gzazZst7jiEMw==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:40:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20648

Adapt load_plugins() so that it is possible for plugin_init() to return
multiple plugins. This allows factorizing code in the plugin files when
two plugins are very similar.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
Note: related patch "lib/bblayers: add bitbake-layers show-distros" sent
to OE-Core, depending on this one.
---
Changes in v2:
- use extend() instead of append() as suggested by Peter
- Link to v1: https://patch.msgid.link/20261217-allow-plugin-list-v1-1-4487a62912a1@bootlin.com
---
 lib/bb/utils.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/bb/utils.py b/lib/bb/utils.py
index 8fa4bcf9d..4b1bc5518 100644
--- a/lib/bb/utils.py
+++ b/lib/bb/utils.py
@@ -2122,6 +2122,9 @@ def load_plugins(logger, plugins, pluginpath):
             plugin = load_plugin(name)
             if hasattr(plugin, 'plugin_init'):
                 obj = plugin.plugin_init(plugins)
+                if isinstance(obj, (list, tuple)):
+                    plugins.extend(obj)
+                    continue
                 plugins.append(obj or plugin)
             else:
                 plugins.append(plugin)

---
base-commit: 0dd44b5d62e9a820eb0a672c85a65777b5dcca28
change-id: 20261217-allow-plugin-list-0e6cde4c128d

