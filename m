Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34880.1796052555826154419
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 07:29:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=fHRwBefz;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.48, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-491971ac844so9231836f8f.2
        for <bitbake-devel@lists.openembedded.org>; Mon, 30 Nov 2026 07:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796052554; x=1796657354; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x0S7/Utb33/NcBmQXXmxCyhRMGIYKcyLoeeV49CZ3Y8=;
        b=fHRwBefzlRBJjHNFZ0kWua8/yIn/My/NYQri4WcRw6FSg6BUQR1QXh5xfL6vtONGin
         j9Tw45Qlcv0779dunP9DvTFdtR/KYgD56jIhiV2idZ7oMPP7Mzw4ZAyf0Uz2Ub2RQBEH
         obQtEYr34LheJ/4D0Y2uQPq3eqTzWapLFxox4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052554; x=1796657354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=x0S7/Utb33/NcBmQXXmxCyhRMGIYKcyLoeeV49CZ3Y8=;
        b=1EZayoFXRD9iNkHwR8F/D2bIqyxytDwH0bIU8mhTP/MfI3Uf8qtTeGxPBZDrRote5c
         //WTT6He9VWtC9oyO9wMURIKNUS0V4oEd7VygLy3kjhA16jBE+5DnaWIDVWDe8I9AL4d
         nYOjSSK5VnNkmwvsJyqeUq2XjfsXktv9GGkVBeR4z6AJUX4FeUNW68774kTIkEby7vYX
         0BEXsT3LAcVRiW2/PO4MzK2ZFYsWFcL1Hiki4KYF06uEZvdoZUFTt71hG011O+768Xwp
         CrJ9AyTTHyJAqf/SZ+Uoxo+m19uerviRrRR/BV/kMRG93GxUcL2JeUdq674YkUhr4gVa
         7PFA==
X-Gm-Message-State: APuU4Z9YxGM1sNfvFwiXgEm3VZYBM7B4cvrtKNYgffTJsPtz9iHKhEmh
	KjfVR25UNJh8fTik4y9XrwXsMVezDZp0PJLimH9btPJUDjD7jEhueaStOBThLQnkSeQMTrEOfmV
	fhFK+qIc=
X-Gm-Gg: AZFdTZdOrhvB29OtFMvSCzZ9v1SOT7iB32xvfEGYYPdQXlEDLyA4XuciFlQOA6tlVCi
	U9vouk/tWLk85b0spquR3f2XgyfvIJ/t6iHKDdnXViYuIZHJ4qCLHoBtxl7WAnF0fBOj9imNR/q
	nveRtiOqo7+YaS0QpCr6YrflbTeieh+8suLHPZYwUAWDJAl5zifAZcN6DsG3bZoXUMGNv7xTAC6
	hp69eMs9mRfVoido/JjgU0WRUvahlntdsEnwIuViBHgQLcNMoDhC3Av9FslRHsretdkus3j8tQm
	mNhYWjFEzabCmyDz7K3/fLgSVxz3muzX26E9JLdRUSpP2DXGzShRj5D3cPgup/lm+mc6PDLPWa7
	VHjW9b3nh/vpO3BUZE3FhHEw6CbywjUy/FzJ3UxylI8TKEldm2hNXhs0bbkLftVNcohuqFzDIiZ
	YQ0xMO4O+3LhLcYm2A1XduhdSj8/j8peESowBUeBgl79gT9mDp2wDYFNCX1/euny9Fx7TVMA3Sc
	CXSYF9NDQWgbx1pKCkj+3phPho1sFStIae76poqtn7XuMK8AmIN4F34vrwofVDZNyFNgKXRKdzR
	iFjZbJLNzC/iSwXZeOZWdNl8K3kRGrlt7Z6MMkxyuiZgOLZmjHFbLc8xNA==
X-Received: by 2002:a05:6000:990:b0:493:ec0:861c with SMTP id ffacd0b85a97d-4abb0c5d53fmr63448828f8f.16.1796052553971;
        Mon, 30 Nov 2026 07:29:13 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:2444:81bb:2aff:8d84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm66033172f8f.48.2026.11.30.07.29.12
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:29:12 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 17/17] tests/layers: Add fragments tests
Date: Mon, 30 Nov 2026 15:28:47 +0000
Message-ID: <20261130152847.3472849-17-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130152847.3472849-1-richard.purdie@linuxfoundation.org>
References: <20261130152847.3472849-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 30 Nov 2026 15:29:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20506
Content-Type: text/plain; charset="utf-8"

Add some tests to ensure the addfragment behaviour we want is tested.

AI-Generated: Uses Claude (Opus 5.5)
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 lib/bb/tests/layers.py | 81 ++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 78 insertions(+), 3 deletions(-)

diff --git a/lib/bb/tests/layers.py b/lib/bb/tests/layers.py
index 70767b50b6d..c55066fe109 100644
--- a/lib/bb/tests/layers.py
+++ b/lib/bb/tests/layers.py
@@ -19,9 +19,9 @@ import bb.utils
 
 
 class _LayerBuilder(bb.cookerdata.CookerDataBuilder):
-    def __init__(self, topdir):
+    def __init__(self, topdir, skip_fragments=True):
         cfg = types.SimpleNamespace(prefile=[], postfile=[], tracking=False,
-                                    skip_fragments=True, env={})
+                                    skip_fragments=skip_fragments, env={})
         super().__init__(cfg)
         self.topdir = topdir
 
@@ -30,6 +30,8 @@ class _LayerBuilder(bb.cookerdata.CookerDataBuilder):
 
 
 class LayerTestBase(unittest.TestCase):
+    skip_fragments = True
+
     CORE_CONF = """\
 LAYERNAME = "core"
 LAYERSERIES_CORENAMES = "series1 series2"
@@ -75,7 +77,7 @@ LAYER_PASSTHROUGH_VARS_PREFIXES = "PASSVAR"
     def parse(self):
         self.write("conf/bblayers.conf",
                    'BBLAYERS = "%s"\n%s' % (" ".join(self.layers), self.bblayers_extra))
-        builder = _LayerBuilder(self.topdir)
+        builder = _LayerBuilder(self.topdir, self.skip_fragments)
         return builder.parseConfigurationFiles([], [])
 
     def parse_fails(self, *expected):
@@ -354,6 +356,79 @@ class LayerVarsConfTest(LayerTestBase):
         self.assertIsNone(dc[""].getVar("FROM_LAYERVARS"))
 
 
+class FragmentsTest(LayerTestBase):
+    skip_fragments = False
+
+    # Mirrors the way OE-Core uses addfragments: it is called once before the
+    # distro configuration (which a builtin fragment can select) and again
+    # afterwards so the distro can enable fragments too
+    BITBAKE_CONF = """\
+CACHE = "${TOPDIR}/cache"
+FRAGS_METADATA_VARS = "FRAG_SUMMARY"
+FRAGS_BUILTIN = "distro:DISTRO"
+addfragments conf/fragments FRAGMENTS FRAGS_METADATA_VARS FRAGS_BUILTIN
+include conf/distro/${DISTRO}.conf
+addfragments conf/fragments FRAGMENTS FRAGS_METADATA_VARS FRAGS_BUILTIN
+"""
+
+    def setUp(self):
+        super().setUp()
+        self.write("core/conf/bitbake.conf", self.BITBAKE_CONF)
+        self.write("core/conf/fragments/a.conf",
+                   'FRAG_SUMMARY = "Fragment a"\nFRAG_A = "set"\nCOUNT += "a"\n')
+        self.write("core/conf/fragments/b.conf",
+                   'FRAG_SUMMARY = "Fragment b"\nFRAG_B = "set"\nCOUNT += "b"\n')
+        self.write("core/conf/distro/mydistro.conf",
+                   'DISTRO_SET = "1"\nFRAGMENTS += "core/a"\n')
+
+    def test_distro_fragment_applied(self):
+        self.bblayers_extra = 'DISTRO = "mydistro"\n'
+        d, _ = self.parse()
+        self.assertEqual(d.getVar("DISTRO_SET"), "1")
+        self.assertEqual(d.getVar("FRAG_A"), "set")
+        self.assertEqual(d.getVarFlag("FRAG_SUMMARY", "core/a"), "Fragment a")
+        self.assertIsNone(d.getVar("FRAG_SUMMARY"))
+
+    def test_fragments_applied_once(self):
+        # distro/mydistro and core/b are seen by both addfragments calls, and
+        # core/a is enabled by both the user and the distro
+        self.bblayers_extra = 'FRAGMENTS = "distro/mydistro core/b core/a"\n'
+        d, _ = self.parse()
+        self.assertEqual(d.getVar("DISTRO"), "mydistro")
+        self.assertEqual(d.getVar("DISTRO_SET"), "1")
+        self.assertEqual(d.getVar("COUNT").split(), ["b", "a"])
+
+    def test_missing_distro_fragment_fatal(self):
+        self.write("core/conf/distro/mydistro.conf", 'FRAGMENTS += "core/missing"\n')
+        self.bblayers_extra = 'DISTRO = "mydistro"\n'
+        with self.assertLogs("BitBake", level="ERROR") as logs:
+            with self.assertRaises(bb.BBHandledException):
+                self.parse()
+        self.assertIn("core/missing", "\n".join(logs.output))
+
+    def test_recommendation_satisfied_by_distro_fragment(self):
+        self.simple_layer("other", 'LAYER_FRAGMENT_RECOMMENDS_ANY = "core/a"\n')
+        self.bblayers_extra = 'DISTRO = "mydistro"\n'
+        with self.assertNoLogs("BitBake", level="WARNING"):
+            self.parse()
+
+    def test_recommendation_warned_once(self):
+        self.simple_layer("other", 'LAYER_FRAGMENT_RECOMMENDS_ANY = "core/b"\n')
+        self.bblayers_extra = 'DISTRO = "mydistro"\n'
+        with self.assertLogs("BitBake", level="WARNING") as logs:
+            self.parse()
+        warnings = [l for l in logs.output if "recommends one of the fragments" in l]
+        self.assertEqual(len(warnings), 1, logs.output)
+
+    def test_recommendation_not_checked_when_skipping_fragments(self):
+        self.skip_fragments = True
+        self.simple_layer("other", 'LAYER_FRAGMENT_RECOMMENDS_ANY = "core/b"\n')
+        self.bblayers_extra = 'DISTRO = "mydistro"\n'
+        with self.assertNoLogs("BitBake", level="WARNING"):
+            d, _ = self.parse()
+        self.assertIsNone(d.getVar("FRAG_A"))
+
+
 class LayerVarsDefaultPreferenceTest(LayerTestBase):
     """
     End-to-end check that DEFAULT_PREFERENCE set in a layer's
