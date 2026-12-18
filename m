Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2149.1797557482776505328
 for <bitbake-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 17:31:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DTubuwh0;
 spf=pass (domain: gmail.com, ip: 209.85.215.176, mailfrom: yamane07ynct@gmail.com)
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so570601a12.1
        for <bitbake-devel@lists.openembedded.org>; Thu, 17 Dec 2026 17:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797557482; x=1798162282; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jybvrJrYz41v+lGrYL87xt8ideCpBlMnxoKhC499dfE=;
        b=DTubuwh0+d/9fxHSF3D5T/uUf7/DjB2zj+q+ZX33mOxl6bK2mvv7YkHULVSwBjC8CE
         TsFJVyyy1ka9VrON1KDajwU9zXk/k/iuUHL+UZ2kB3PXEvM+W7u3IXRTPx1eRlSIQy93
         YZpzbi93Afs/El8600aNZ7tZs17Ebomach5T7b37Ny69R6B2cMkveNsMUbN2ygo4l6JH
         bcpj6qJoXsnpDKcnSUo68+kS0QAf2gCRcpG5UpynNQYBflv9rTZrbjHFfVVnOFmt34vs
         ddA8aImUfut0oct7F5t+I7Q8oXq+VGPmw3cAd1+lJYxmBfZhowywR5W22fQdJawAIUXx
         e7uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797557482; x=1798162282;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jybvrJrYz41v+lGrYL87xt8ideCpBlMnxoKhC499dfE=;
        b=LnHG4PAWsWueW38gMhi/lZ9jDwoN6wKTXH7yRpHdeTWg7gBz2R87J8qizXuaZx4Sgo
         84SlYgmtx/2xbpOEHJVvI57t0ZialUTPqWNFc4rYWGMYswKpDW0C+KkfbEUdcBvHHnAW
         BdV47mbwXZOi5NnGQzRLTg0uTj70X/IVrJgWltwVRMBcY7WOVZL7epJxDHHvTfyVc+kl
         mKjtLi2RlEEwMLwH7WYU48+49CPIx9HQmdQP8llTXNS2nc7Qa5vAJuLDex+DghqcmHyQ
         3f1IMHDHX7bnz5tLzC3uBGz4o9nJBOkZbZ6f8Q/rD/ocwz5KZwxIdqfSOg2nM3qwjHuM
         wjQQ==
X-Gm-Message-State: AB4q+uHnNVe78oKiV3SzmSksBxdkF0MD9jXTKRLF79q/1AiV/vYDh/ql
	k5IIV68nnd5WLNxdDNGoGHGsL7sCZzNAAd/l6AxmIIGKOP8LV5Orw5cN5o45QZYk
X-Gm-Gg: AZFdTZecn9d9JOSv3isv6swaLNIILPIEkFcGg+pClj73gE9JaFLx68hmBaPLWOINWVJ
	CcM4TKxQO5gDJGwuczWGXKlLdQnNYC/zbjCBKZwBKz2cOncgWc7h8GK+WVUK8EooCD335O3bGp9
	YxRMaGHCxfPDbdp7VKkegq+U9VcAFMIDVzt/9VRFYvwF5UrWowGLSHqKJRvjY+FVFzYM/FSrOGz
	bbv6BGNH79TyB1y1j28GIPvG7IpV9jGJaxrN2tPAxYTtWSoIUJqyb6mMUFoQl+IBR9Y692AKreF
	PahfDbdcbR81c5sWNgCkucxdNOFTBlXpYQXaU2Z7PwvrcEm1jXp/pBGZDTwpc7mPGKhqeI7n5rP
	bM3TO9dQtaMXto6U25Nk7hXoK1opjID3rRNEIRxnlxADz9jeUiVEK1aGwA24049LN+Eg2v4mdub
	Pku4QJvBGtza2L1Hwp5SgMc5QP+5I20lg+gtTCi4qTRl8Sbv0DKyrj+tIQ7nNoE6z6PWjHxjwAR
	fY04k66H+XS29nIVRuPqKBru9Y4JZwpEkqqH3XFoJrp5aeyQk07jc0GQIdk57Togpb1sEeSK/n6
	lfXLVY6n8jvBxULbImuHGMqKylKF7/5O1qNqJMSmQJd5yB0G64hLN5iIWiDXPNdTbA/LyiU8
X-Received: by 2002:a05:6a20:10d5:b0:3e2:1218:3ea8 with SMTP id adf61e73a8af0-429e7ca9867mr3737134637.14.1797557481979;
        Thu, 17 Dec 2026 17:31:21 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm7273986a12.7.2026.12.17.17.31.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:31:21 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: bitbake-devel@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH] data_smart: Tell False from an empty string in get_hash()
Date: Fri, 18 Dec 2026 10:31:07 +0900
Message-ID: <20261218013106.1559295-2-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 01:31:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20607
Content-Type: text/plain; charset="utf-8"

get_hash() read values with "d.getVar(key, False) or ''", which maps a
boolean False to "". A configuration with FOO = False then has the same
hash as one with FOO = "", so the parse cache made for one is used for
the other, and tasks fail with "the basehash value changed" when the
worker parses the recipe again. Only turn unset values into "".

Tested with the new unit test, bitbake-selftest (same results with and
without the change) and a build directory switching a variable used by
a task between "" and False.

[YOCTO #16560]

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
 lib/bb/data_smart.py | 4 +++-
 lib/bb/tests/data.py | 8 ++++++++
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/lib/bb/data_smart.py b/lib/bb/data_smart.py
index a44bbc003..204efbeee 100644
--- a/lib/bb/data_smart.py
+++ b/lib/bb/data_smart.py
@@ -1183,7 +1183,9 @@ class DataSmart(MutableMapping):
             if key in config_ignore_vars:
                 continue
 
-            value = d.getVar(key, False) or ""
+            value = d.getVar(key, False)
+            if value is None:
+                value = ""
             if type(value) is type(self):
                 data.update({key:value.get_hash()})
             else:
diff --git a/lib/bb/tests/data.py b/lib/bb/tests/data.py
index 2b1c5d78d..4702c0931 100644
--- a/lib/bb/tests/data.py
+++ b/lib/bb/tests/data.py
@@ -177,6 +177,14 @@ class TestBoolStrings(unittest.TestCase):
         for _ in range(2):
             self.assertIs(d.getVar("T"), True)
             self.assertIs(d.getVarFlag("T", "f"), False)
+class TestConfigHash(unittest.TestCase):
+    def test_false_differs_from_empty(self):
+        d = bb.data.init()
+        d.setVar("A", "")
+        empty = d.get_hash()
+        d.setVar("A", False)
+        self.assertNotEqual(d.get_hash(), empty)
+
 class TestGetBool(unittest.TestCase):
     def setUp(self):
         self.d = bb.data.init()
-- 
2.53.0

