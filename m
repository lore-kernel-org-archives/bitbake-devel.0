Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34878.1796052554125421353
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 07:29:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=gu1vfdG9;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e09aa5264so6248823f8f.2
        for <bitbake-devel@lists.openembedded.org>; Mon, 30 Nov 2026 07:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796052552; x=1796657352; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bfGSPssLh3E/ulLw6Ur6cC1PyQX2EL2KDygIrfIF3k8=;
        b=gu1vfdG9516Dw8IfYQ2DCvNyd2pqqI8VgeihfEyV9vRz0iMQJkHic+pSzifehHiIBH
         /dg47D394RiWvg0ebSifOgEmdDw8GKGcsFcJ4IfeLeQodLWBqtBJywk1AK9UmgiGQ9JR
         T95oduTDY5iRfrvLFYF2m1eRocRuiPdLR2cOw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052552; x=1796657352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bfGSPssLh3E/ulLw6Ur6cC1PyQX2EL2KDygIrfIF3k8=;
        b=VsmzRx8j1y0FTGzpen86Jj8sA8eAwu9zjDIG5O0NRcPlXe7nbsxPVKu6/+i2BYmP08
         zjyp1bUUGsathkCbYyZEPy/vG4SRBLPIU62/kAdplywCAlQzgIp3crPdszPJurwuoAig
         8KYANs/i23POIMT6WalOJxDVBCPF1z5Osze4oY+eWyYawgmLm3MrDh/dZViuwSiKhsGs
         XXtWuDynxmIkwQS5W1DWQ2UcM/XJEESdAhQFyTFDaaQqV5OlTpka6aJFeEs6Xj8cSnvE
         EImDhVVyDb6iYGqUJ/birBmHMpixYF49ALzUYKWBSWUapBoKWTZ+R/irF5ZD9MqDSesB
         TsAw==
X-Gm-Message-State: APuU4Z/eKKSpr8wgLvzCS9gar0kYq1jYuV8F/RT/scvBLQwXB1qwAnFn
	Rb3Q0FIT6tq6st2lXhvMDSoqgqvm4kVpn2LFvet31IRPzQ2slYwifziq441Mvsv6c0gGADd4To9
	bm9+VyRs=
X-Gm-Gg: AZFdTZdLGv4k0Qp8mVS3Usyti/eP6cIV40fuwVwJ5GgtEXYeWlC0TP7igvqIr1jTAdo
	ft99GlB0CS7/v2nwpN/wycp5kpkdf53kyoWHpcUxqDhwA8sb3oqv6P6TNYimTtrOpS2aPxpL8cF
	JJRHYEyYQXcPMFQP45ZbScJb3CjC/70jkCM+Os2rjAddEA3d+5O5C6w2TjZK84sP6Trx1tqNA1m
	2aBLETJ/uCXxgCi5NhmqfrSV+Rjcd5dT/48MFQ9hW3ca2H8EswbFhVgRHXc8n0kq+ncWrQlm3kS
	SJ1LJ+TgCgIReL8OD/XK9Ih2BRp5aybJYcZnQjCtOpCLJL6Be91EvCf9Oq726jLHTsoMsmHAoSK
	RdmJUI2NvKLUdaS5cQ9D7pqvsaobX69CmNlysCYj3r68nDuOg9DjKMacCeMV4rovA1qBgyWx6i9
	DRkcDfeAOO7j/8iz3OXNVzC8fql+escL42NlYs5iesgNSomIGZy2DbBoT0CNH+Fw2/ZSZyVGl2t
	9wG6+h3wDqMYi8VrTWq5owSCitZIMI9Jerg4uUCr5B2x+Lyij/cutEiUJHEJHan06WvwS5CTRzf
	gRVIDl72Cfwjvkackc5SYQzcyZrSix+sZVqyCk+T0oHU1vozEuia7tjBOQ==
X-Received: by 2002:a05:6000:4b1e:b0:498:bc2a:8f31 with SMTP id ffacd0b85a97d-4abb0f3c1f7mr63467218f8f.19.1796052552297;
        Mon, 30 Nov 2026 07:29:12 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:2444:81bb:2aff:8d84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm66033172f8f.48.2026.11.30.07.29.10
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:29:10 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 16/17] ast/cookerdata: Allow addfragments to be called more than once
Date: Mon, 30 Nov 2026 15:28:46 +0000
Message-ID: <20261130152847.3472849-16-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130152847.3472849-1-richard.purdie@linuxfoundation.org>
References: <20261130152847.3472849-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 30 Nov 2026 15:29:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20505
Content-Type: text/plain; charset="utf-8"

Since it was implemented, one probably that has been tricky is that distros can't
enable fragments since the distro itself can be selected by a fragment.

Work around this by allowing the addfragments call to be called more than once.
Fragments are only applied the first time they are seen.

This means the recommends checks have to happen after bitbake.conf is parsed.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../bitbake-user-manual-metadata.rst           |  3 +++
 lib/bb/cookerdata.py                           | 18 ++++++++++++++++++
 lib/bb/parse/ast.py                            | 10 +++++-----
 3 files changed, 26 insertions(+), 5 deletions(-)

diff --git a/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst b/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
index 3fe4489aebb..b52b5de03d8 100644
--- a/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
+++ b/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
@@ -1052,6 +1052,9 @@ bitbake will treat that as direct value assignment in its configuration::
 
    SOMEVARIABLE = "somevalue"
 
+``addfragments`` can be called more than once with the same arguments.
+Fragments that have already been applied are not applied again.
+
 Locating Include Files
 ----------------------
 
diff --git a/lib/bb/cookerdata.py b/lib/bb/cookerdata.py
index 3bea91e2387..7d769682450 100644
--- a/lib/bb/cookerdata.py
+++ b/lib/bb/cookerdata.py
@@ -228,6 +228,22 @@ def findTopdir():
 
     return os.path.abspath(os.getcwd())
 
+
+def check_fragment_recommendations(d):
+    """
+    Warn about recommended fragments which aren't enabled or opted out.
+    """
+    enabled = d.getVar("_BB_FRAGMENTS_ENABLED")
+    if enabled is None:
+        return
+    enabled = set(enabled.split())
+    layerdata = d.getVar("layerdata", expand=False) or {}
+    optedout = set((d.getVar("LAYER_FRAGMENTS_OPTED_OUT") or "").split())
+    for layer in layerdata:
+        wanted = layerdata[layer].fragment_recommends_any - optedout
+        if wanted and not (wanted & enabled):
+            bb.warn("Layer %s recommends one of the fragments %s to be enabled but none are" % (layer, str(wanted)))
+
 @dataclasses.dataclass(repr=False)
 class Layer:
     path: str
@@ -663,6 +679,8 @@ class CookerDataBuilder(object):
         for p in postfiles:
             data = parse_config_file(p, data)
 
+        check_fragment_recommendations(data)
+
         # Handle any INHERITs and inherit the base class
         bbclasses  = ["base"] + (data.getVar('INHERIT') or "").split()
         for bbclass in bbclasses:
diff --git a/lib/bb/parse/ast.py b/lib/bb/parse/ast.py
index c26632b8b63..ffba5d5b960 100644
--- a/lib/bb/parse/ast.py
+++ b/lib/bb/parse/ast.py
@@ -394,11 +394,11 @@ class AddFragmentsNode(AstNode):
         builtin_fragments = {f[0]:f[1] for f in [f.split(':') for f in data.getVar(self.builtin_fragments_variable).split()] }
 
         layerdata = data.getVar("layerdata", expand=False)
-        optedout = set((data.getVar("LAYER_FRAGMENTS_OPTED_OUT") or "").split())
-        for layer in layerdata:
-            wanted = layerdata[layer].fragment_recommends_any - optedout
-            if wanted and not (wanted & set(fragments)):
-                bb.warn("Layer %s recommends one of the fragments %s to be enabled but none are" % (layer, str(wanted)))
+
+        # addfragments can be called more than once, only apply fragments once
+        enabled = (data.getVar("_BB_FRAGMENTS_ENABLED") or "").split()
+        fragments = [f for f in fragments if f not in enabled]
+        data.setVar("_BB_FRAGMENTS_ENABLED", " ".join(enabled + fragments))
 
         if not fragments:
             return
