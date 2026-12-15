Received: from drive300.trustyservers.com (drive300.trustyservers.com [64.118.86.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5673.1797368853797453159
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 13:07:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@beroset.com header.s=default header.b=bcHNRuIm;
 spf=softfail (domain: ieee.org, ip: 64.118.86.28, mailfrom: beroset@ieee.org)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=beroset.com
	; s=default; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject
	:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=v5BnAlzOXfw0haUlfWMvjOHhIqDIGw4FEGH/2ljPKiU=; b=bcHNRuImCIHAvfr1MRKplTZO2r
	3lkS08joVGVxYQULqoOGQo4EM3NFntEvIBkT48GbWyec7Lksa3SW7c9/SCQlwAgrq4aOkpwK99fpX
	56oKyaK6ULSbUpYDwIEccbUMlMl2dF45M0olCNBBVGyWq/Uf4R7Fh/d7r65tTP1/F7X+EY9HZ6OAI
	PffPkMSOejJhWjCcjZSesM4X84KEy77SD0i2dUuKujy9uoFkR3DCqgO8QbEk36jvkUbOPHUnXKV0D
	5CbsIrXnYoTCP9IbeTEn10AAIhWjO3ZCwJx3+8995gVH92j8wXr/RISjcWK/8QxMRTy2r13KkO4kD
	wzE6FIFQ==;
Received: from 104-185-76-86.lightspeed.rlghnc.sbcglobal.net ([104.185.76.86]:40732 helo=flash.attlocal.net)
	by drive300.trustyservers.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <beroset@ieee.org>)
	id 1xdZkC-00000006hoU-31Ao;
	Tue, 15 Dec 2026 16:07:32 -0500
From: beroset@ieee.org
To: bitbake-devel@lists.openembedded.org
Cc: Ed Beroset <beroset@ieee.org>
Subject: [PATCH] toaster: add assignment whitespace for merged conf
Date: Tue, 15 Dec 2026 16:06:48 -0500
Message-ID: <20261215210648.160084-1-beroset@ieee.org>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - drive300.trustyservers.com
X-AntiAbuse: Original Domain - lists.openembedded.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - ieee.org
X-Get-Message-Sender-Via: drive300.trustyservers.com: authenticated_id: eddieieee@beroset.com
X-Authenticated-Sender: drive300.trustyservers.com: eddieieee@beroset.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 21:07:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20591
Content-Type: text/plain; charset="utf-8"

From: Ed Beroset <beroset@ieee.org>

This adds missing whitespace when writing assignments to merged
configurations, as it is done for unmerged configurations.

Signed-off-by: Ed Beroset <beroset@ieee.org>
---
 lib/toaster/bldcontrol/localhostbecontroller.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/toaster/bldcontrol/localhostbecontroller.py b/lib/toaster/bldcontrol/localhostbecontroller.py
index 4e0a6e90f..b73c15332 100644
--- a/lib/toaster/bldcontrol/localhostbecontroller.py
+++ b/lib/toaster/bldcontrol/localhostbecontroller.py
@@ -446,7 +446,7 @@ class LocalhostBEController(BuildEnvironmentController):
                 conf.write('#=== TOASTER_CONFIG_PROLOG ===\n')
                 for var in variables:
                     if (not var.name.startswith("INTERNAL_")) and (not var.name == "BBLAYERS"):
-                        conf.write('%s="%s"\n' % (var.name, var.value))
+                        conf.write('%s = "%s"\n' % (var.name, var.value))
                 conf.write('#=== TOASTER_CONFIG_EPILOG ===\n')
 
         # If 'target' is just the project preparation target, then we are done
-- 
2.56.1

