Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15365.1796143817862641432
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 08:50:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=dlLvtrHP;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e47347279so7376607f8f.1
        for <bitbake-devel@lists.openembedded.org>; Tue, 01 Dec 2026 08:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796143816; x=1796748616; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OKbcHGmYqCVukg+teYT1+xhTy9eFrNHycppw6H5tF0w=;
        b=dlLvtrHPXHhzG7BcmikHpltO9mQjGfZquKXc0S5Br4ZctjVVL2Rcpqc1YIxFtkpUOO
         Vpnni1Z9wD6GGIA9HJtuPgghNwhiqjg5ickPBxtobfIvJVL6BvvFS1KMxyPc/+RsunAa
         bTOgLdUq+DX/OfnydnxxJeVANKrSSGdxxSdQI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143816; x=1796748616;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OKbcHGmYqCVukg+teYT1+xhTy9eFrNHycppw6H5tF0w=;
        b=VqXUZHyCajyApOVGgpnP4Q8l9Nqxk60NfJy3UGet18/Kc6lBDSlVxKRkEDm/UMUUp3
         tIYgIZD/ZGm/J1ZebS5UKPyQLLbzmNs7S1P4U0bB/q7g4lijDsqoBqhFPdmeB8l/c7h+
         jRLJkr7SjYQhupT5cxHsSny5v9XO1IlENtcKbWO7p4umPToa3KQRoNlVu7QLlKyUsaZU
         98Fus5szNxLKJM1iqql1ClKGoM4k5EAgPf6xluMZaDet8+X24aIKJahHyac9p3kKK1da
         KpEfScyWLQgbROGX2kXDUmHv/xxpff+vbrN1QgassLXvtYRgjbwH6mlxGS/+630VXccH
         xCzw==
X-Gm-Message-State: APuU4Z/LSA74zEDorUfsfkfxERg/UWvMXj48C3kpTP1yzgIZZM37e4Ky
	2MQapK4j4j1qTBI5eYCmUH5ceio41NguBSVhAMdTM1Ovx6dyOZbPr/UONOmA9Ri4uidfANpCXsF
	JEgPtOIk=
X-Gm-Gg: AZFdTZexpLEL2Ab2UQssE307+CllSlbJUS5r3JljBPB1mJjjjAVj1bEyagVnYNEuK56
	KeV+FUjHip5XOojWe+904Bz+vVjzIvcTMX7IBQFOh6ohqdqni0tC194DSorXkSfbfGd3cI9QKRo
	E1YoAS5zMG0aAD/PXeh0ODKmP/8x8AFjBDpPXgz0qoZ4Y/kl0yESGbmU107XEUFEUtebJZgEXXv
	VNp+eS2Mf7s11DPY+s2+nEAkbVl7ozdmgirmAvDIupWSzf2+mj+r1UZkco8Z4925Tv7e07gkZ/e
	UFSjrzJm6qEr8A7Cfeotas4VP+JHGnvxQKIVolRE6CYDy2lFq1TmgcoaCkkU+BYjMxfFm5r+7Np
	qSa2BfZNjg+MY6sdtaRxlTzO4Lwpt1VhX4q+g++ctcbG2rEWS6NXqeF6rvtmVKIIM0idbfIPt08
	eJ/yy/UbNMZy0GdVexyCp5WKWJH1gS1LRBWkrXKiZ+DAjjQtB5I86KUD0KH7y4TshRIdRu/jrUd
	VufVaQGTJuKNfMJJSyqtw/O+pNFCFtoa5L9Clq1k9fHu/YYPEs7r24W1HHHTD7ammCizZmytHvf
	ThORW/WhHpDXtiS8fzMicF6lJO2gfgFMTwQCjjxDKZif64EpKwg/iJGTag==
X-Received: by 2002:a05:6000:18a5:b0:48a:f0cd:8712 with SMTP id ffacd0b85a97d-4abb7f3e149mr71123394f8f.50.1796143815802;
        Tue, 01 Dec 2026 08:50:15 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:e574:34e4:fd6e:86f3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm82559395f8f.24.2026.12.01.08.50.14
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:50:14 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH v2 1/2] ast/cookerdata: Allow addfragments to be called more than once
Date: Tue,  1 Dec 2026 16:50:12 +0000
Message-ID: <20261201165013.288011-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 01 Dec 2026 16:50:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20509
Content-Type: text/plain; charset="utf-8"

Since it was implemented, one probably that has been tricky is that distros can't
enable fragments since the distro itself can be selected by a fragment.

Work around this by allowing the addfragments call to be called more than once.
Fragments are only applied the first time they are seen.

This means the recommends checks have to happen after bitbake.conf is parsed.

The checks for inclusion look at BBINCLUDED which means if files are included
directly by include/require, the checks also don't trigger.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../bitbake-user-manual-metadata.rst          |  3 ++
 lib/bb/cookerdata.py                          | 30 +++++++++++++++++++
 lib/bb/parse/ast.py                           | 10 +++----
 3 files changed, 38 insertions(+), 5 deletions(-)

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
index 3006c461ec7..bfde5af0681 100644
--- a/lib/bb/cookerdata.py
+++ b/lib/bb/cookerdata.py
@@ -228,6 +228,34 @@ def findTopdir():
 
     return os.path.abspath(os.getcwd())
 
+
+def check_fragment_recommendations(d):
+    """
+    Warn about recommended fragments which aren't enabled or opted out.
+
+    A fragment "<layer>/<name>" counts as enabled if <name>.conf from that
+    layer appears in BBINCLUDED. BBINCLUDED also lists files which were only
+    searched for along BBPATH, so the file has to exist too.
+    """
+    if d.getVar("_BB_SKIP_FRAGMENTS") == "1":
+        return
+    layerdata = d.getVar("layerdata", expand=False) or {}
+    included = [f for f in (d.getVar("BBINCLUDED") or "").split() if f.endswith(".conf")]
+
+    def is_enabled(fragment):
+        layer, _, name = fragment.partition("/")
+        if layer not in layerdata or not name:
+            return False
+        layerdir = os.path.abspath(layerdata[layer].path) + os.sep
+        suffix = os.sep + name + ".conf"
+        return any(f.startswith(layerdir) and f.endswith(suffix) and os.path.exists(f) for f in included)
+
+    optedout = set((d.getVar("LAYER_FRAGMENTS_OPTED_OUT") or "").split())
+    for layer in layerdata:
+        wanted = layerdata[layer].fragment_recommends_any - optedout
+        if wanted and not any(is_enabled(f) for f in wanted):
+            bb.warn("Layer %s recommends one of the fragments %s to be enabled but none are" % (layer, str(wanted)))
+
 @dataclasses.dataclass(repr=False)
 class Layer:
     path: str
@@ -680,6 +708,8 @@ class CookerDataBuilder(object):
 
         data.setVar('BBINCLUDED',bb.parse.get_file_depends(data))
 
+        check_fragment_recommendations(data)
+
         return data, layerdata
 
     @staticmethod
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
