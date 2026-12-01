Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15366.1796143818858752997
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 08:50:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=TwbDmgyi;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso63890665e9.0
        for <bitbake-devel@lists.openembedded.org>; Tue, 01 Dec 2026 08:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796143817; x=1796748617; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1XjHpVwHnif/3/nb4jsZd+BJPSxNB1y+SwCkApqHWKM=;
        b=TwbDmgyiOHbEBZCJPROKoIcF5ibQEFpQ4f39tYIwaYM4o7N0ckAFKB2ZEiwq3kNhwx
         BnzjoeUOXXiiVpXR4zefLdZeS7eBKLCL0EBjr1vrRCfkG2SFWrXZlHdVwnqTIpFLF7rT
         poJD5Kve0Ze3k9CclrD9wQGKT0AgWYzqK+hpU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143817; x=1796748617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1XjHpVwHnif/3/nb4jsZd+BJPSxNB1y+SwCkApqHWKM=;
        b=FDZ7fj5qkY/0yVyp+MAfFxbcqZPAuftQ0jCaPlQxAQBRn6XnJwzc1qNrnkktCWRbqh
         Q4mYRe6aAvs4l/hikVQRk5jcKy16zENJ5PZTODP9e7ewe59iooUhzeZvXDHLVdssKQYI
         EfKzDsx3PG5/HrwZ79K0JI6eh42VD7pCyyKhpavC95l2nEfYD9KSi9qVm7HhwyJ7xVBj
         N/34OvI1o73KEtC0soheUS13jwWocFxXf7/b0AtzqsgtnG0/S8OXH+7t9e92mIRQi915
         oyZi83gLBm4xZMUDTB3StZZUYWJavLKXdKrxCQn3JMVgndzjmfafR86UYdREfSN+oHEs
         3Xww==
X-Gm-Message-State: APuU4Z/Az1dTxd7PMetdTx/feoK4UJGsLQGIe7pUrwi4yL55YZ6X+36y
	iSBPDvANBeOsztziTsmhtQxQVXelUci+gW5nSY/mvjyrbvQ9G4OoOSv3mFR+cw10r9Iq4W48wO/
	WCmg0sUQ=
X-Gm-Gg: AZFdTZfqvB6FRYWFsnhBC2g6ZXKc7RfFVgEKkZZ9SQSklO+Pae9EBhpgvun8n7a7CZx
	pHkQJaV1lAc5zDgkALSFMWnzmFsMmV9rViSSlLAKgBZBEbjCZ4VAFBPHVNUK3bkD4IKKEBBhzNf
	chAd2odrvW0okegKADIITs+YuCF+Wo2KItfSTSXTCbT49KmTdNpaeEKKnRbJ3RRe65y5phFYY2B
	inDq78bdemOV0RYvkDq/0bu/6jwnci2FlJmPn7Ay1c6LPf3H2agoOLqdHp+zjvPPDJpn65MotCb
	2q9Zm4xhXeVGSOem3G0qbkLb9i5L79Pt7lawHQvW+PqfpP1SLh9YoFrllN+Za1XD4HlDyCfmDaf
	Yl3dReZum06hVoWg6ZS9f76nD2jxW3GpeNLLCbvouAfgMA9gK65x9DkxPDfsrAtuRaV/ElALKHY
	yOAoLpc/vl/tuae59uI/IMaen4+4nokkZ56q3W1U1tzL9a3mCaFaL5pmEgJ843YjtCK5opf1NSN
	rAv4rodFp7igl8xnPk1iheQfs8lc7/LIyUSWZIR1z551nZ94Wl/KUQzMcHyNWhp7r+aopA7n21i
	hUeDqFtuvMLJRpoaBFKX9dsIBaNv4afeJtV2YymSXHHbe5P+Tluv4AAo7A==
X-Received: by 2002:a05:600c:8b83:b0:4a3:59c9:a747 with SMTP id 5b1f17b1804b1-4bb8880642cmr713845055e9.17.1796143816813;
        Tue, 01 Dec 2026 08:50:16 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:e574:34e4:fd6e:86f3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm82559395f8f.24.2026.12.01.08.50.15
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:50:16 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH v2 2/2] tests/layers: Add fragments tests
Date: Tue,  1 Dec 2026 16:50:13 +0000
Message-ID: <20261201165013.288011-2-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201165013.288011-1-richard.purdie@linuxfoundation.org>
References: <20261201165013.288011-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 01 Dec 2026 16:50:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20510
Content-Type: text/plain; charset="utf-8"

Add some tests to ensure the addfragment behaviour we want is tested.

AI-Generated: Uses Claude (Opus 5.5)
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 lib/bb/tests/layers.py | 90 ++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 87 insertions(+), 3 deletions(-)

diff --git a/lib/bb/tests/layers.py b/lib/bb/tests/layers.py
index 70767b50b6d..e8956d48842 100644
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
@@ -354,6 +356,88 @@ class LayerVarsConfTest(LayerTestBase):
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
+    def test_recommendation_needs_fragment_from_that_layer(self):
+        # core/a is enabled, but the recommendation is for other/a
+        self.simple_layer("other", 'LAYER_FRAGMENT_RECOMMENDS_ANY = "other/a"\n')
+        self.write("other/conf/fragments/a.conf", 'FRAG_OTHER_A = "set"\n')
+        self.bblayers_extra = 'DISTRO = "mydistro"\n'
+        with self.assertLogs("BitBake", level="WARNING") as logs:
+            self.parse()
+        self.assertTrue(any("recommends one of the fragments" in l for l in logs.output), logs.output)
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
