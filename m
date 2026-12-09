Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9733.1796859827007333137
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 15:43:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Mm2Y1P5W;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso697695e9.0
        for <bitbake-devel@lists.openembedded.org>; Wed, 09 Dec 2026 15:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796859825; x=1797464625; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OyUYE80xF4p2xtK+z2gu21goDLDdfsi2kHCVvq26qz4=;
        b=Mm2Y1P5Wg5qg4yBZP67wrvnT+kRzeQe8c4EZROpBSusAXUTbcmzD1X9yGa+201o4Yo
         Fc1dF9XsyA1osGQDDLLLt8UPl5bO6HAcUqk4VWe3sWotYWoJHeo6Rygr6ZkmWuU7W23X
         2fNqBDrjcmTWmwkH5k4DGjbhg/v57wgog+SD0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859825; x=1797464625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OyUYE80xF4p2xtK+z2gu21goDLDdfsi2kHCVvq26qz4=;
        b=FPY8PRezwRT44BXysESILaP7JPKGMIZESyI2oNUsARHqlC6SLC+bTjvo/zwxUXkIPa
         64Qge6QjXamzCXb6Ptin/W3oZPVeMTgTBUVMkkp+WuhF2qSWqj/ooboBhrDcHxXF9Swp
         Co9VjSEBjjLPxu+YklTJFD5iXtA/xizPlRZCcFFKfnzMOZc7CcwZ9PZg90Wtk0H7EoTF
         1TlM0SqfklZCIb3tKcRP5HeudOqJQH4NNpomjLSyFS5HSz66orjJ34LPvXrJDDomO5yX
         0zbb3Yy8j7vVJN/wRQ7wg9PYzrZlkSr/jyZ5omowk05RideTYUSUZt9qBEBIFrRe0nud
         vMNg==
X-Gm-Message-State: APuU4Z+32JiSLnuCRK5uD2R46w0oEpFMIpvESUHLafkyvAtQ7Nrrij8N
	/XBdFq7KwKL1eJHqtjaaAXBE2FFwhLXa2cJKI4C0OvPecRgQOivyN3g0QTm30ApsIILITKG8eD8
	FDwKGn3k=
X-Gm-Gg: AZFdTZcoAx9m5i3hnrcBeGIKqVR7Q3FVXimO7sjxAtmYFpwKk1tIOwtDQ8Rv3V1Vct/
	/r7gcN8ooM6Jb19PgknXAEz43uWcxv2Cas4tStjh80jC7JWyrC3vbTxg4VmPDGxtbKQVKr+gsWq
	cRoiIY6TKoo+4PnXYpPqz/rC3HK3DiBRUZqgcrzw4XVanZ0yYjrmqD8NTsic4aEstdtZNAXniwP
	BA43qEtahGeHOV0bOQzN1GOIdg8OI+csIGTCZ8/8w5qNx0lH6vkjQx2VL9D6JBK/uKkbAlApqjE
	5s1XmU8i39vIcOTIt+dIiYLHWviS98MOqoxYlXXoEgsIju/04GISvNRlg4HYaM37r8PNOAFesi0
	MIUOqSM+coFEv6lfHhAafMo+n4nTGHoyq/yapx9gBK8LkP8D1FDx5reXY5lbdHGtOahbwoCYZfm
	jjlh7hUg2d3KYqyITW8lbuXywKTDpcdjbvAWGg8UHqMtiUvrt6XkPz5wz+OlwuFWVNb4BOSgDRu
	G/T+ddcsCj01iiKdRB2JRM7Gvnj80ScIQ+pn8abf7hnjJKbTkeUfcJ0PocfLy1/cTO46C9wfu11
	0oYcsDWlq5avWB2pKtQU1ZaoRwB/CJ2qlz9a1Z25T8dRRnY1BwE2wQ==
X-Received: by 2002:a05:600c:46c3:b0:4bc:1d27:691d with SMTP id 5b1f17b1804b1-4bc1d276a07mr358545e9.18.1796859824474;
        Wed, 09 Dec 2026 15:43:44 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:0:fb9e:1a0a:403d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a975066sm14554345e9.1.2026.12.09.15.43.43
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 15:43:43 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 1/6] bitbake: Add native support for boolean types
Date: Wed,  9 Dec 2026 23:43:37 +0000
Message-ID: <20261209234342.1546612-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 09 Dec 2026 23:43:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20549
Content-Type: text/plain; charset="utf-8"

The syntax is python like, i.e.:

A = True
B = False

with no quotes and these translate to real python True and False values in
the datastore directly. We do not support any other variant. If it is a
boolean, it is one of those two, with that capitalisation.

+= and friends would simply not work on boolean values, only strings so
we raise errors if such usage is found.

getVar() now returns a boolean when the string value is exactly "True" or
"False" which allows patterns such as the following to continue to work:

A = True
B = "${A}"

This does mean if you actually need the string "True", you'd need to
wrap getVar in a str().

AI-Generated: Uses Claude Opus 5.5
[The code changed sigificantly from AI's initial suggestion]
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 lib/bb/data.py                       |  3 +-
 lib/bb/data_smart.py                 | 18 ++++++++
 lib/bb/parse/ast.py                  | 13 ++++++
 lib/bb/parse/parse_py/ConfHandler.py | 18 +++++---
 lib/bb/tests/parse.py                | 63 ++++++++++++++++++++++++++++
 lib/bb/utils.py                      |  6 +++
 6 files changed, 115 insertions(+), 6 deletions(-)

diff --git a/lib/bb/data.py b/lib/bb/data.py
index f7bdc3272af..cbd5c94c633 100644
--- a/lib/bb/data.py
+++ b/lib/bb/data.py
@@ -273,7 +273,8 @@ def emit_func_python(func, o=sys.__stdout__, d = init()):
 def build_dependencies(key, keys, mod_funcs, shelldeps, varflagsexcl, ignored_vars, d, codeparsedata):
     def handle_contains(value, contains, exclusions, d):
         newvalue = []
-        if value:
+        # Booleans are included explicitly so False differs from unset/empty
+        if value or isinstance(value, bool):
             newvalue.append(str(value))
         for k in sorted(contains):
             if k in exclusions or k in ignored_vars:
diff --git a/lib/bb/data_smart.py b/lib/bb/data_smart.py
index cc87a665dcd..9ad794a994f 100644
--- a/lib/bb/data_smart.py
+++ b/lib/bb/data_smart.py
@@ -118,6 +118,8 @@ class VariableParse:
                 raise Exception("variable %s references itself!" % self.varname)
         var = self.d.getVarFlag(key, "_content")
         self.references.add(key)
+        if isinstance(var, bool):
+            return str(var)
         if var is not None:
             return var
         else:
@@ -860,6 +862,8 @@ class DataSmart(MutableMapping):
                 if match:
                     if value is None:
                         value = ""
+                    if isinstance(value, bool) or isinstance(r, bool):
+                        raise TypeError("Variable %s: :append cannot be combined with a boolean value" % var)
                     value = value + r
 
         if flag == "_content" and local_var is not None and ":prepend" in local_var and not parsing:
@@ -874,6 +878,8 @@ class DataSmart(MutableMapping):
                 if match:
                     if value is None:
                         value = ""
+                    if isinstance(value, bool) or isinstance(r, bool):
+                        raise TypeError("Variable %s: :prepend cannot be combined with a boolean value" % var)
                     value = r + value
 
         parser = None
@@ -895,6 +901,8 @@ class DataSmart(MutableMapping):
 
         if value and flag == "_content" and not parsing:
             if removes and parser:
+                if isinstance(parser.value, bool):
+                    raise TypeError("Variable %s: :remove cannot be used on a boolean value" % var)
                 expanded_removes = {}
                 for r in removes:
                     expanded_removes[r] = self.expand(r).split()
@@ -920,6 +928,16 @@ class DataSmart(MutableMapping):
                 value = bb.filter.apply_filters(value, [self.filters[basevar],])
                 parser.value = value
 
+        # If we have a string of "True" or "False", promote to a real boolean
+        if value == "True":
+            value = True
+            if parser:
+                parser.value = value
+        elif value == "False":
+            value = False
+            if parser:
+                parser.value = value
+
         if parser and not noweakdefault:
             self.expand_cache[cachename] = parser
 
diff --git a/lib/bb/parse/ast.py b/lib/bb/parse/ast.py
index ffba5d5b960..5370d922a69 100644
--- a/lib/bb/parse/ast.py
+++ b/lib/bb/parse/ast.py
@@ -123,6 +123,19 @@ class DataNode(AstNode):
             data.setVarFlag(key, "export", 1, op = 'exported', **loginfo)
 
         op = "set"
+        isbool = isinstance(groupd["value"], bool)
+        if isbool:
+            for strop in ("append", "prepend", "postdot", "predot"):
+                if groupd.get(strop) is not None:
+                    raise bb.parse.ParseError("%s: the %s operator cannot be used with a boolean value" % (key, groupd[strop]), self.filename, self.lineno)
+            for strop in (":append", ":prepend", ":remove"):
+                if strop in key:
+                    raise bb.parse.ParseError("%s: %s cannot be used with a boolean value" % (key, strop), self.filename, self.lineno)
+        else:
+            for strop in ("append", "prepend", "postdot", "predot"):
+                if groupd.get(strop) is not None and isinstance(self.getFunc(key, data), bool):
+                    raise bb.parse.ParseError("%s: the %s operator cannot be used on a variable holding a boolean value" % (key, groupd[strop]), self.filename, self.lineno)
+
         if "ques" in groupd and groupd["ques"] is not None:
             val = self.getFunc(key, data)
             op = "set?"
diff --git a/lib/bb/parse/parse_py/ConfHandler.py b/lib/bb/parse/parse_py/ConfHandler.py
index 9ddbae123dc..96ef0afb4fd 100644
--- a/lib/bb/parse/parse_py/ConfHandler.py
+++ b/lib/bb/parse/parse_py/ConfHandler.py
@@ -34,11 +34,15 @@ __config_regexp__  = re.compile( r"""
         =
     ) (?P<whitespace2>\s*)
 
-    (?!'[^']*'[^']*'$)
-    (?!\"[^\"]*\"[^\"]*\"$)
-    (?P<apo>['\"])
-    (?P<value>.*)
-    (?P=apo)
+    (
+        (?!'[^']*'[^']*'$)
+        (?!\"[^\"]*\"[^\"]*\"$)
+        (?P<apo>['\"])
+        (?P<value>.*)
+        (?P=apo)
+    |
+        (?P<boolval>True|False)
+    )
     $
     """, re.X)
 __include_regexp__ = re.compile( r"include\s+(.+)" )
@@ -170,6 +174,10 @@ def feeder(lineno, s, fn, statements, baseconfig=False, conffile=True):
             raise ParseError("Empty variable name in assignment: '%s'" % s, fn, lineno);
         if not groupd['whitespace'] or not groupd['whitespace2']:
             logger.warning("%s:%s has a lack of whitespace around the assignment: '%s'" % (fn, lineno, s))
+        # Unquoted True/False assigns a Python boolean rather than a string
+        boolval = groupd.pop('boolval')
+        if boolval is not None:
+            groupd['value'] = (boolval == "True")
         ast.handleData(statements, fn, lineno, groupd)
         return
 
diff --git a/lib/bb/tests/parse.py b/lib/bb/tests/parse.py
index 90a63e7dc12..7acdff0755b 100644
--- a/lib/bb/tests/parse.py
+++ b/lib/bb/tests/parse.py
@@ -298,6 +298,69 @@ unset A[flag@.service]
             with self.assertRaises(bb.parse.ParseError):
                 d = bb.parse.handle(f.name, self.d)['']
 
+    boolean_values = """
+A = True
+B = False
+C ?= True
+D ??= False
+E = "${A}"
+F := "${A}"
+G = "True"
+H[flag] = True
+I = False
+I:testoverride = True
+J = True
+J:otheroverride = False
+export K = True
+L = "true"
+M = "${A} x"
+OVERRIDES = "testoverride"
+"""
+    def test_parse_boolean_values(self):
+        with self.parsehelper(self.boolean_values) as f:
+            d = bb.parse.handle(f.name, self.d)['']
+        self.assertIs(d.getVar("A"), True)
+        self.assertIs(d.getVar("B"), False)
+        self.assertIs(d.getVar("C"), True)
+        self.assertIs(d.getVar("D"), False)
+        # The exact strings "True" and "False" are returned as booleans
+        self.assertIs(d.getVar("E"), True)
+        self.assertIs(d.getVar("F"), True)
+        self.assertIs(d.getVar("G"), True)
+        self.assertEqual(d.getVar("L"), "true")
+        self.assertEqual(d.getVar("M"), "True x")
+        self.assertIs(d.getVarFlag("H", "flag"), True)
+        self.assertIs(d.getVar("I"), True)
+        self.assertIs(d.getVar("J"), True)
+        self.assertIs(d.getVar("K"), True)
+        self.assertEqual(d.getVarFlag("K", "export"), 1)
+        self.assertIs(bb.utils.to_boolean(d.getVar("B"), True), False)
+
+    def test_parse_boolean_values_unquoted_strings_rejected(self):
+        for content in ('A = true\n', 'A = TRUE\n', 'A = Truey\n', 'A = 1\n'):
+            with self.subTest(content=content):
+                with self.parsehelper(content) as f:
+                    with self.assertRaises(bb.parse.ParseError):
+                        bb.parse.handle(f.name, self.d)['']
+
+    def test_parse_boolean_values_string_ops_rejected(self):
+        for content in ('A += True\n', 'A =+ False\n', 'A .= True\n', 'A =. False\n',
+                        'A:append = True\n', 'A:prepend = True\n', 'A:remove = True\n',
+                        'A = True\nA += "x"\n', 'A = False\nA .= "x"\n'):
+            with self.subTest(content=content):
+                with self.parsehelper(content) as f:
+                    with self.assertRaises(bb.parse.ParseError):
+                        bb.parse.handle(f.name, self.d)['']
+
+    def test_parse_boolean_values_override_append_rejected(self):
+        for content in ('A = True\nA:append = " x"\n', 'A = True\nA:prepend = "x "\n',
+                        'A = True\nA:remove = "x"\n'):
+            with self.subTest(content=content):
+                with self.parsehelper(content) as f:
+                    d = bb.parse.handle(f.name, self.d)['']
+                    with self.assertRaises(TypeError):
+                        d.getVar("A")
+
     export_function_recipe = """
 inherit someclass
 """
diff --git a/lib/bb/utils.py b/lib/bb/utils.py
index 7a8ed606dff..6fa8799a1b6 100644
--- a/lib/bb/utils.py
+++ b/lib/bb/utils.py
@@ -1287,10 +1287,16 @@ def to_boolean(string, default=None):
     -  ``default``: default return value if the input ``string`` is ``None``,
        ``0``, ``False`` or an empty string.
 
+    If ``string`` is already a boolean (e.g. a variable assigned with an
+    unquoted ``True`` or ``False`` in metadata), it is returned unchanged.
+
     Returns ``True`` if the string is one of "y", "yes", "1", "true", ``False``
     if the string is one of "n", "no", "0", or "false". Return ``default`` if
     the input ``string`` is ``None``, ``0``, ``False`` or an empty string.
     """
+    if isinstance(string, bool):
+        return string
+
     if not string:
         return default
 
