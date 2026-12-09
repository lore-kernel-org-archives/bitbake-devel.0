Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9651.1796859832167893514
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 15:43:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=BAYJF7bL;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.54, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so2338935e9.1
        for <bitbake-devel@lists.openembedded.org>; Wed, 09 Dec 2026 15:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796859831; x=1797464631; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mrxs0aZXy8AlXP8EbmW+8JKivnQwkxsbEp9q4H1Lt2c=;
        b=BAYJF7bLU42TEoORXhIf5OJ7AFN5A6mdXxSUg8OBBN+GJTlEGvjRqmeO2W220hjXCz
         I1PIRouh5CHgnVm6uNSQyeWTJmYIXWh6jxZ8CLOStPcxgdSaThryINLSgI3/IYmFJRGK
         iTovASeFJmcdbpfVwbZ/z1b/AE9TNX38+yTXw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859831; x=1797464631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mrxs0aZXy8AlXP8EbmW+8JKivnQwkxsbEp9q4H1Lt2c=;
        b=QaTMJCHMtpM8fh6Q2LxUpVYCO1AZu0Z1zU/k76yyrNDTWV/N8Q6O2S7cUaVIiWjeFV
         Z47H3IMBc8XElRykoTw2uOyIAOyVqwuUguuaQv1ubXK14F/lMF1/BOS+IKSWXD7x/w75
         DcODUk/t93zXcFwM16MPwlbktF963VGoXqL35XMNsMBNpnlV3WUqkz+cTnbNbKY5BDAT
         pOQw4lapUkF9n18nkEOf2P4d6Pln69Dy3C+8eCeVsAC27MNLWwQCTMmTWqt8CK5ruBQr
         238W3gvXlmP74KIZ7+8zVPpo58e2T6qToYB5uN/G7Lp3uCvtuRQHVvXHc8zHfxv3YvjL
         nC8w==
X-Gm-Message-State: APuU4Z+6YGY6EI3lgp/p13n8kIsA6cQbYe15Qcy3vObsbU3xX5H1qdHP
	aaBmdJGIpZ1js+YH26rCDCnz+xRK510fXDX5rO8hSOW2xINSliUtZU3+mUFElAbmtKZ0vtSnhcb
	4JYKhJQQ=
X-Gm-Gg: AZFdTZci2P2VNCTopJOPwge6xl6vw6C5Jo3d6caaU4u/SBZRhf24QeU62f251CVW3bZ
	epm7Y8fii4Fv2vx41+/d0jZ6lMF57ejOCkmyfGgsnPHGiO8mgUwPncKpgeDTwFuuv9j8E9OlV8U
	x0Ok2Ues8NXLFS8QM0D0NgebFmzeev1WyFfnzoJPzbr6Q+7vatYd6PPaMsjBbLWlLqYyHjpFrhj
	cmffUPVUAp7S5tNeP5RPYNZ4Dc2IwSQyBRsGpoA9H6aK5b2ffS4DtKzwt3g+kehs/YCxBIBu9b/
	uNEOjeEWgJx2jJfZedmIC6q2ugj86uItK3Jf0zylpEDfkIV7V717i/op+SfYzu6mTNyeKQOaqnL
	fpQjJmru9waLnDTHcCli7+LUiD+O2nVxGyGnRCGLehNiwEks49HUy67ydyJCeXxFcggrbXC46cp
	083QXokDIscLG6DO/HqzfP4Ck//PRFFFERLqx2VbSnMdfySyQ8GauDMdUI7RYil9px/2TBcR8wL
	6M1WlgHvEZEgw1bshd4BMCj0MaOPU38qIqQ+8rax3FMIIzbKfo9dMI8YZD9JGQJ71/o7MulRqZi
	nTZlV4qI9YIelsGNgRPOUvRHcJHclLp5Dk4U3ilzGZLtopMWGEyWig==
X-Received: by 2002:a05:600c:c0d6:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc19d5a37emr14651485e9.3.1796859830602;
        Wed, 09 Dec 2026 15:43:50 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:0:fb9e:1a0a:403d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a975066sm14554345e9.1.2026.12.09.15.43.46
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 15:43:46 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 3/6] data_smart: Add getBool() and getBoolFlag() for reading boolean values
Date: Wed,  9 Dec 2026 23:43:39 +0000
Message-ID: <20261209234342.1546612-3-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209234342.1546612-1-richard.purdie@linuxfoundation.org>
References: <20261209234342.1546612-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 09 Dec 2026 23:43:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20551
Content-Type: text/plain; charset="utf-8"

Now that variables can hold real booleans, add d.getBool() and
d.getBoolFlag() so code can read one and get True/False back or a clear
BoolValueError naming the variable (or flag) if it holds anything else,
rather than each caller interpreting strings with
bb.utils.to_boolean(). Unset values return the default (False unless
given); getBool() is getBoolFlag() on the variable's content.

The code parser treats them like getVar()/getVarFlag() so the values
they read are still tracked as dependencies. Tests cover values, the
unset default, rejected strings and pickling of the error, which crosses
process boundaries during parsing.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../bitbake-user-manual-metadata.rst          |  8 ++++
 lib/bb/codeparser.py                          |  4 +-
 lib/bb/data_smart.py                          | 33 +++++++++++++
 lib/bb/tests/codeparser.py                    | 10 ++++
 lib/bb/tests/data.py                          | 48 +++++++++++++++++++
 5 files changed, 101 insertions(+), 2 deletions(-)

diff --git a/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst b/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
index b52b5de03d8..141eba66d2f 100644
--- a/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
+++ b/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
@@ -2199,6 +2199,10 @@ access. Here is a list of available operations:
    * - ``d.getVar("X", expand)``
      - Returns the value of variable "X". Using "expand=True" expands the
        value. Returns "None" if the variable "X" does not exist.
+   * - ``d.getBool("X", expand, default=False)``
+     - Returns the value of variable "X", which must be ``True`` or ``False``.
+       Returns ``default`` if the variable "X" does not exist and raises an
+       error if it is set to any other value.
    * - ``d.setVar("X", "value")``
      - Sets the variable "X" to "value"
    * - ``d.appendVar("X", "value")``
@@ -2217,6 +2221,10 @@ access. Here is a list of available operations:
      - Returns the value of variable "X". Using "expand=True" expands the
        value. Returns "None" if either the variable "X" or the named flag does
        not exist.
+   * - ``d.getBoolFlag("X", flag, expand, default=False)``
+     - Returns the value of the named flag of variable "X", which must be
+       ``True`` or ``False``. Returns ``default`` if the flag does not exist
+       and raises an error if it is set to any other value.
    * - ``d.setVarFlag("X", flag, "value")``
      - Sets the named flag for variable "X" to "value".
    * - ``d.appendVarFlag("X", flag, "value")``
diff --git a/lib/bb/codeparser.py b/lib/bb/codeparser.py
index f906afab4c0..01500c15035 100644
--- a/lib/bb/codeparser.py
+++ b/lib/bb/codeparser.py
@@ -249,8 +249,8 @@ class DummyLogger():
         return
 
 class PythonParser():
-    getvars = (".getVar", ".appendVar", ".prependVar", "oe.utils.conditional")
-    getvarflags = (".getVarFlag", ".appendVarFlag", ".prependVarFlag")
+    getvars = (".getVar", ".getBool", ".appendVar", ".prependVar", "oe.utils.conditional")
+    getvarflags = (".getVarFlag", ".getBoolFlag", ".appendVarFlag", ".prependVarFlag")
     containsfuncs = ("bb.utils.contains", "base_contains")
     containsanyfuncs = ("bb.utils.contains_any",  "bb.utils.filter")
     execfuncs = ("bb.build.exec_func", "bb.build.exec_task")
diff --git a/lib/bb/data_smart.py b/lib/bb/data_smart.py
index 9ad794a994f..a44bbc003e5 100644
--- a/lib/bb/data_smart.py
+++ b/lib/bb/data_smart.py
@@ -180,6 +180,16 @@ class DataContext(dict):
         else:
             return value
 
+class BoolValueError(ValueError):
+    """A variable read with getBool() was not set to True or False"""
+    def __init__(self, varname, value):
+        self.varname = varname
+        self.value = value
+        super().__init__("Variable %s should hold a boolean value and must be set to True or False, it is set to %s" % (varname, repr(value)))
+
+    def __reduce__(self):
+        return (BoolValueError, (self.varname, self.value))
+
 class ExpansionError(Exception):
     def __init__(self, varname, expression, exception):
         self.expression = expression
@@ -668,6 +678,29 @@ class DataSmart(MutableMapping):
     def getVar(self, var, expand=True, noweakdefault=False, parsing=False):
         return self.getVarFlag(var, "_content", expand, noweakdefault, parsing)
 
+    def getBool(self, var, expand=True, default=False):
+        """
+        Return the value of a variable which is expected to hold a boolean.
+        Returns ``default`` if the variable is unset and raises a
+        BoolValueError if it is set to anything other than True or False.
+        """
+        return self.getBoolFlag(var, "_content", expand, default)
+
+    def getBoolFlag(self, var, flag, expand=True, default=False):
+        """
+        Return the value of a variable flag which is expected to hold a
+        boolean. Returns ``default`` if the flag is unset and raises a
+        BoolValueError if it is set to anything other than True or False.
+        """
+        value = self.getVarFlag(var, flag, expand)
+        if value is None:
+            return default
+        if not isinstance(value, bool):
+            if flag != "_content":
+                var = "%s[%s]" % (var, flag)
+            raise BoolValueError(var, value)
+        return value
+
     def renameVar(self, key, newkey, recurse=True, **loginfo):
         """
         Rename the variable key to newkey
diff --git a/lib/bb/tests/codeparser.py b/lib/bb/tests/codeparser.py
index c0d1362a0c8..a5411dc27af 100644
--- a/lib/bb/tests/codeparser.py
+++ b/lib/bb/tests/codeparser.py
@@ -257,6 +257,16 @@ be. These unit tests are testing snippets."""
         self.assertReferences(set(["foo"]))
         self.assertExecs(set())
 
+    def test_getbool_reference(self):
+        self.parseExpression("d.getBool('foo')")
+        self.assertReferences(set(["foo"]))
+        self.assertExecs(set())
+
+    def test_getboolflag_reference(self):
+        self.parseExpression("d.getBoolFlag('foo', 'bar')")
+        self.assertReferences(set(["foo[bar]"]))
+        self.assertExecs(set())
+
     def test_getvar_computed_reference(self):
         self.parseExpression("d.getVar('f' + 'o' + 'o')")
         self.assertReferences(set())
diff --git a/lib/bb/tests/data.py b/lib/bb/tests/data.py
index 1de7500e1a8..ad273b123dc 100644
--- a/lib/bb/tests/data.py
+++ b/lib/bb/tests/data.py
@@ -177,6 +177,54 @@ class TestBoolStrings(unittest.TestCase):
         for _ in range(2):
             self.assertIs(d.getVar("T"), True)
             self.assertIs(d.getVarFlag("T", "f"), False)
+class TestGetBool(unittest.TestCase):
+    def setUp(self):
+        self.d = bb.data.init()
+
+    def test_bool_values(self):
+        self.d.setVar("T", True)
+        self.d.setVar("F", False)
+        self.assertIs(self.d.getBool("T"), True)
+        self.assertIs(self.d.getBool("F"), False)
+
+    def test_bool_strings(self):
+        self.d.setVar("T", "True")
+        self.d.setVar("F", "False")
+        self.d.setVar("REF", "${T}")
+        self.assertIs(self.d.getBool("T"), True)
+        self.assertIs(self.d.getBool("F"), False)
+        self.assertIs(self.d.getBool("REF"), True)
+
+    def test_unset(self):
+        self.assertIs(self.d.getBool("UNSET"), False)
+        self.assertIs(self.d.getBool("UNSET", default=True), True)
+        self.d.setVar("F", False)
+        self.assertIs(self.d.getBool("F", default=True), False)
+
+    def test_invalid_values(self):
+        for value in ("1", "0", "", "true", "yes", "True x"):
+            with self.subTest(value=value):
+                self.d.setVar("V", value)
+                with self.assertRaises(bb.data_smart.BoolValueError) as cm:
+                    self.d.getBool("V")
+                self.assertIn("Variable V must be set to True or False", str(cm.exception))
+
+    def test_flags(self):
+        self.d.setVarFlag("V", "t", True)
+        self.d.setVarFlag("V", "f", "False")
+        self.d.setVarFlag("V", "bad", "1")
+        self.assertIs(self.d.getBoolFlag("V", "t"), True)
+        self.assertIs(self.d.getBoolFlag("V", "f"), False)
+        self.assertIs(self.d.getBoolFlag("V", "unset"), False)
+        self.assertIs(self.d.getBoolFlag("V", "unset", default=True), True)
+        with self.assertRaises(bb.data_smart.BoolValueError) as cm:
+            self.d.getBoolFlag("V", "bad")
+        self.assertIn("Variable V[bad] must be set to True or False", str(cm.exception))
+
+    def test_error_pickles(self):
+        import pickle
+        e = pickle.loads(pickle.dumps(bb.data_smart.BoolValueError("V", "1")))
+        self.assertEqual((e.varname, e.value, str(e)), ("V", "1", "Variable V must be set to True or False but is set to '1'"))
 
 class TestNestedExpansions(unittest.TestCase):
     def setUp(self):
