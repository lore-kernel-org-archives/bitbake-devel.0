Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9742.1796859837745913714
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 15:43:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=dgcVKvw7;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so10450375e9.3
        for <bitbake-devel@lists.openembedded.org>; Wed, 09 Dec 2026 15:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796859836; x=1797464636; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eGM6s/IWP13pKYVWvZ/Ky8U/4woxNTLZfYV/Lgl7BXk=;
        b=dgcVKvw7TH1zcC9j/hm+T4Rol7F9ZDedXM0szIibMWgM0yS1hmeD9iv3TNZX+4x5w6
         fH8SDUOutmDXcdPE3Y89ymaRLhwnrdLU5LFUUI1zeoKc0mGVK099m8FHRtjXxNpG7El3
         bUSGE9GduZyTTEc3HIfdVrUCel+vsDLvPEtDk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859836; x=1797464636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eGM6s/IWP13pKYVWvZ/Ky8U/4woxNTLZfYV/Lgl7BXk=;
        b=Xvx1RPd0SgW8KYB5aIutrKHmdHlhXR/LLzkkMZVManwLMw9Jl/gsw5bPtrG0NQ0TlX
         LpLp0ij4RFD/q9I5C/6yrzz+8hx/81R3hp3zFq6M8Cf2BD1MausnaunsBAkdAwpXemim
         Q7J2+sTOSDLJAXuCNURhYgpFAYuLwq+Y7+aP9yMV825RLrHaDUkwhHYKlKV10T3Qjobw
         +Ib3xR2s3gI2ZxwMPB7MgUuzN4b3P7qqst0eQsjjuCx4AzGMmtEkF4RlvLEXbL4sZFrd
         55sVpRprug23RRctFQpZXaOzPAeF6kHjLlEVwKalfYa82bpI3u/hthki0zy4WvbaeiFt
         k3Fw==
X-Gm-Message-State: APuU4Z854Wdzj0UN6d2bn2I7pMBhR7mfX4y8ozrqgDQtwXcvZXgbnMOC
	qkpcRwsEomgnDNd1NYUDItExJOvi1dmRYnt0cKgrHVOYifJ7dGIizpEq2V4lnIuRdVabQGKvtQ4
	SlWs16cI=
X-Gm-Gg: AZFdTZdzFOBe4HT6w+rqpG0f6GIqK4dAIg6TOEZp2LyP7CTxC+JnFGKfeY48zO/XKzF
	uRb+MelREp/Va5Gd2CoJutfwQRUkNRsYZEGNhrlGzBuPXEoqIFrhO/ZobRUXq9hc0sjjuH6nam3
	eRlr0k5E27WKMo/JZsfNb6JZRKzAw7zFscwpJLuPOOM9OINRat8GEMFfMH3ssXDxDRrOS06LbJQ
	DjF8NWWfUVn2F0QNDXkgepeHhhPZ/zwYk9iAgR12VDbgTi6rcCildLeRafrugWvce2+rExUBHBA
	uVpWDRJ+iGO0yQyT4adIujrX1iUd5y3D0c0QkxITgu7ftR7EFKrHCk64wuROYXxTKoWnkMa6QL9
	spOWNivA69A7VgNDEB0NB4Mhzsds+eVnDUvIzICfGbw+dJ+SUn7OC3KljmWH/ihQv7bf4QIvtrU
	Jeq82+kbVkuaKEv4ibMPtWmUbRJhmJpbPrvOOLj/lL4WDHueYNOhg03aEad5hindE9N+1tkGkMi
	6bemc9d866vbF66UCUqRr+15nXNDPOUIzsUUBlwtJo4y/2PVUmkq6KpNDMQf7S2WtBdYnWZSptY
	zMc+XU+RhVnNAOPR9EZNZvnIOZWPEdwrELdStV2hfL52hixTFVYeBw==
X-Received: by 2002:a05:600c:8289:b0:49f:ce78:356d with SMTP id 5b1f17b1804b1-4bc0ed28b6emr77451505e9.30.1796859835976;
        Wed, 09 Dec 2026 15:43:55 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:0:fb9e:1a0a:403d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a975066sm14554345e9.1.2026.12.09.15.43.54
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 15:43:54 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 5/6] data/build/parse: Use booleans for func/python/task/export/unexport task flags
Date: Wed,  9 Dec 2026 23:43:41 +0000
Message-ID: <20261209234342.1546612-5-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209234342.1546612-1-richard.purdie@linuxfoundation.org>
References: <20261209234342.1546612-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 09 Dec 2026 23:44:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20553
Content-Type: text/plain; charset="utf-8"

Simplify the mix of "1", 1 and to_boolean() usage for task flags to use the
new boolean type support instead. This does require users to switch to True/False
values but clear errors will be shown where this hasn't happened.

For the python task flag, make sure we read func first since OE uses that flag
for some PACKAGECONFIG entries too (which wouldn't be functions).

Tests updated to match.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 bin/bitbake-worker           |  6 +++---
 lib/bb/build.py              | 14 ++++++--------
 lib/bb/cooker.py             |  2 +-
 lib/bb/data.py               | 22 +++++++++++-----------
 lib/bb/parse/ast.py          | 16 ++++++++--------
 lib/bb/tests/data.py         | 29 +++++++++++++++++++++++------
 lib/bb/tests/parse.py        |  6 +++---
 lib/bb/ui/buildinfohelper.py |  2 +-
 lib/bb/utils.py              |  3 +--
 9 files changed, 57 insertions(+), 43 deletions(-)

diff --git a/bin/bitbake-worker b/bin/bitbake-worker
index ec05e3ada16..ef9f257b56f 100755
--- a/bin/bitbake-worker
+++ b/bin/bitbake-worker
@@ -308,18 +308,18 @@ def fork_off_task(cfg, data, databuilder, workerdata, extraconfigdata, runtask):
                 for e in fakeenv:
                     os.environ[e] = fakeenv[e]
                     the_data.setVar(e, fakeenv[e])
-                    the_data.setVarFlag(e, 'export', "1")
+                    the_data.setVarFlag(e, 'export', True)
 
                 task_exports = the_data.getVarFlag(taskname, 'exports')
                 if task_exports:
                     for e in task_exports.split():
-                        the_data.setVarFlag(e, 'export', '1')
+                        the_data.setVarFlag(e, 'export', True)
                         v = the_data.getVar(e)
                         if v is not None:
                             os.environ[e] = v
 
                 if quieterrors:
-                    the_data.setVarFlag(taskname, "quieterrors", "1")
+                    the_data.setVarFlag(taskname, "quieterrors", True)
 
             except Exception:
                 if not quieterrors:
diff --git a/lib/bb/build.py b/lib/bb/build.py
index b38936fc360..e9b2a92dc93 100644
--- a/lib/bb/build.py
+++ b/lib/bb/build.py
@@ -465,7 +465,7 @@ exit $ret
     os.chmod(runfile, 0o775)
 
     cmd = runfile
-    if d.getVarFlag(func, 'fakeroot', False):
+    if d.getBoolFlag(func, 'fakeroot', False):
         fakerootcmd = d.getVar('FAKEROOT')
         if fakerootcmd:
             cmd = [fakerootcmd, runfile]
@@ -614,7 +614,7 @@ def _exec_task(fn, task, d, quieterr):
     Execution of a task involves a bit more setup than executing a function,
     running it with its own local metadata, and with some useful variables set.
     """
-    if not d.getVarFlag(task, 'task', False):
+    if not d.getBoolFlag(task, 'task', False):
         event.fire(TaskInvalid(task, fn, d), d)
         logger.error("No such task: %s" % task)
         return 1
@@ -777,9 +777,7 @@ def _exec_task(fn, task, d, quieterr):
 
 def exec_task(fn, task, d, profile = False):
     try:
-        quieterr = False
-        if d.getVarFlag(task, "quieterrors", False) is not None:
-            quieterr = True
+        quieterr = d.getBoolFlag(task, "quieterrors", False)
 
         if profile:
             profname = "profile-%s.log" % (d.getVar("PN") + "-" + task)
@@ -904,7 +902,7 @@ def add_tasks(tasklist, d):
     for task in tasklist:
         task = d.expand(task)
 
-        d.setVarFlag(task, 'task', 1)
+        d.setVarFlag(task, 'task', True)
 
         if not task in task_deps['tasks']:
             task_deps['tasks'].append(task)
@@ -966,7 +964,7 @@ def addtask(task, before, after, d):
     """
     task = ensure_task_prefix(task)
 
-    d.setVarFlag(task, "task", 1)
+    d.setVarFlag(task, "task", True)
     bbtasks = d.getVar('__BBTASKS', False) or []
     if task not in bbtasks:
         bbtasks.append(task)
@@ -1045,7 +1043,7 @@ def tasksbetween(task_start, task_end, d):
     (and task_end has a dependency chain back to task_start).
     """
     outtasks = []
-    tasks = list(filter(lambda k: d.getVarFlag(k, "task"), d.keys()))
+    tasks = list(filter(lambda k: d.getBoolFlag(k, "task"), d.keys()))
     def follow_chain(task, endtask, chain=None):
         if not chain:
             chain = []
diff --git a/lib/bb/cooker.py b/lib/bb/cooker.py
index 31a78743406..1be94bc4871 100644
--- a/lib/bb/cooker.py
+++ b/lib/bb/cooker.py
@@ -625,7 +625,7 @@ You can also remove the BB_HASHSERVE_UPSTREAM setting, but this may result in si
 
         # emit the metadata which isn't valid shell
         for e in sorted(envdata.keys()):
-            if envdata.getVarFlag(e, 'func', False) and envdata.getVarFlag(e, 'python', False):
+            if envdata.getBoolFlag(e, 'func', False) and envdata.getBoolFlag(e, 'python', False):
                 logger.plain("\npython %s () {\n%s}\n", e, envdata.getVar(e, False))
 
         if not orig_tracking:
diff --git a/lib/bb/data.py b/lib/bb/data.py
index cbd5c94c633..06dee669c4e 100644
--- a/lib/bb/data.py
+++ b/lib/bb/data.py
@@ -110,12 +110,12 @@ def inheritFromOS(d, savedenv, permitted):
 
 def emit_var(var, o=sys.__stdout__, d = init(), all=False):
     """Emit a variable to be sourced by a shell."""
-    func = d.getVarFlag(var, "func", False)
-    if d.getVarFlag(var, 'python', False) and func:
+    func = d.getBoolFlag(var, "func", False)
+    if func and d.getBoolFlag(var, 'python', False):
         return False
 
-    export = bb.utils.to_boolean(d.getVarFlag(var, "export"))
-    unexport = bb.utils.to_boolean(d.getVarFlag(var, "unexport"))
+    export = d.getBoolFlag(var, "export")
+    unexport = d.getBoolFlag(var, "unexport")
     if not all and not export and not unexport and not func:
         return False
 
@@ -180,7 +180,7 @@ def emit_var(var, o=sys.__stdout__, d = init(), all=False):
 def emit_env(o=sys.__stdout__, d = init(), all=False):
     """Emits all items in the data store in a format such that it can be sourced by a shell."""
 
-    isfunc = lambda key: bool(d.getVarFlag(key, "func", False))
+    isfunc = lambda key: d.getBoolFlag(key, "func", False)
     keys = sorted((key for key in d.keys() if not key.startswith("__")), key=isfunc)
     grouped = groupby(keys, isfunc)
     for isfunc, keys in grouped:
@@ -189,8 +189,8 @@ def emit_env(o=sys.__stdout__, d = init(), all=False):
 
 def exported_keys(d):
     return (key for key in d.keys() if not key.startswith('__') and
-                                      bb.utils.to_boolean(d.getVarFlag(key, 'export')) and
-                                      not bb.utils.to_boolean(d.getVarFlag(key, 'unexport')))
+                                      d.getBoolFlag(key, 'export') and
+                                      not d.getBoolFlag(key, 'unexport'))
 
 def exported_vars(d):
     """Return the exported variables as a list of (key, value) pairs.
@@ -215,7 +215,7 @@ def exported_vars(d):
 def emit_func(func, o=sys.__stdout__, d = init()):
     """Emits all items in the data store in a format such that it can be sourced by a shell."""
 
-    keys = (key for key in d.keys() if not key.startswith("__") and not d.getVarFlag(key, "func", False))
+    keys = (key for key in d.keys() if not key.startswith("__") and not d.getBoolFlag(key, "func", False))
     for key in sorted(keys):
         emit_var(key, o, d, False)
 
@@ -229,7 +229,7 @@ def emit_func(func, o=sys.__stdout__, d = init()):
         seen |= deps
         newdeps = set()
         for dep in sorted(deps):
-            if d.getVarFlag(dep, "func", False) and not d.getVarFlag(dep, "python", False):
+            if d.getBoolFlag(dep, "func", False) and not d.getBoolFlag(dep, "python", False):
                emit_var(dep, o, d, False) and o.write('\n')
                newdeps |=  bb.codeparser.ShellParser(dep, logger).parse_shell(d.getVar(dep))
                newdeps |= set((d.getVarFlag(dep, "vardeps") or "").split())
@@ -262,7 +262,7 @@ def emit_func_python(func, o=sys.__stdout__, d = init()):
         seen |= deps
         newdeps = set()
         for dep in deps:
-            if d.getVarFlag(dep, "func", False) and d.getVarFlag(dep, "python", False):
+            if d.getBoolFlag(dep, "func", False) and d.getBoolFlag(dep, "python", False):
                write_func(dep, o)
                pp = bb.codeparser.PythonParser(dep, logger)
                pp.parse_python(d.getVar(dep, False))
@@ -386,7 +386,7 @@ def generate_dependencies(d, ignored_vars):
 
     mod_funcs = set(bb.codeparser.modulecode_deps.keys())
     keys = set(key for key in d if not key.startswith("__")) | mod_funcs
-    shelldeps = set(key for key in d.getVar("__exportlist", False) if bb.utils.to_boolean(d.getVarFlag(key, "export")) and not bb.utils.to_boolean(d.getVarFlag(key, "unexport")))
+    shelldeps = set(key for key in d.getVar("__exportlist", False) if d.getBoolFlag(key, "export") and not d.getBoolFlag(key, "unexport"))
     varflagsexcl = (d.getVar('BB_SIGNATURE_EXCLUDE_FLAGS') or "").split()
 
     codeparserd = d.createCopy()
diff --git a/lib/bb/parse/ast.py b/lib/bb/parse/ast.py
index 5370d922a69..cff88c2e691 100644
--- a/lib/bb/parse/ast.py
+++ b/lib/bb/parse/ast.py
@@ -65,7 +65,7 @@ class ExportNode(AstNode):
         self.var = var
 
     def eval(self, data):
-        data.setVarFlag(self.var, "export", 1, op = 'exported')
+        data.setVarFlag(self.var, "export", True, op = 'exported')
 
 class UnsetNode(AstNode):
     def __init__(self, filename, lineno, var):
@@ -120,7 +120,7 @@ class DataNode(AstNode):
             'line': self.lineno,
         }
         if "exp" in groupd and groupd["exp"] is not None:
-            data.setVarFlag(key, "export", 1, op = 'exported', **loginfo)
+            data.setVarFlag(key, "export", True, op = 'exported', **loginfo)
 
         op = "set"
         isbool = isinstance(groupd["value"], bool)
@@ -208,10 +208,10 @@ class MethodNode(AstNode):
             data.delVarFlag(funcname, 'python')
             data.delVarFlag(funcname, 'fakeroot')
         if self.python:
-            data.setVarFlag(funcname, "python", "1")
+            data.setVarFlag(funcname, "python", True)
         if self.fakeroot:
-            data.setVarFlag(funcname, "fakeroot", "1")
-        data.setVarFlag(funcname, "func", 1)
+            data.setVarFlag(funcname, "fakeroot", True)
+        data.setVarFlag(funcname, "func", True)
         data.setVar(funcname, text, parsing=True)
         data.setVarFlag(funcname, 'filename', self.filename)
         data.setVarFlag(funcname, 'lineno', str(self.lineno - len(self.body)))
@@ -229,8 +229,8 @@ class PythonMethodNode(AstNode):
         # bb classes twice
         text = '\n'.join(self.body)
         bb.methodpool.insert_method(self.modulename, text, self.filename, self.lineno - len(self.body) - 1)
-        data.setVarFlag(self.function, "func", 1)
-        data.setVarFlag(self.function, "python", 1)
+        data.setVarFlag(self.function, "func", True)
+        data.setVarFlag(self.function, "python", True)
         data.setVar(self.function, text, parsing=True)
         data.setVarFlag(self.function, 'filename', self.filename)
         data.setVarFlag(self.function, 'lineno', str(self.lineno - len(self.body) - 1))
@@ -264,7 +264,7 @@ class ExportFuncsNode(AstNode):
             data.setVarFlag(func, "filename", "autogenerated")
             data.setVarFlag(func, "lineno", 1)
 
-            if data.getVarFlag(calledfunc, "python", False):
+            if data.getBoolFlag(calledfunc, "python", False):
                 data.setVar(func, sentinel + "    bb.build.exec_func('" + calledfunc + "', d)\n", parsing=True)
             else:
                 if "-" in self.classname:
diff --git a/lib/bb/tests/data.py b/lib/bb/tests/data.py
index ad273b123dc..a90568399b3 100644
--- a/lib/bb/tests/data.py
+++ b/lib/bb/tests/data.py
@@ -226,6 +226,23 @@ class TestGetBool(unittest.TestCase):
         e = pickle.loads(pickle.dumps(bb.data_smart.BoolValueError("V", "1")))
         self.assertEqual((e.varname, e.value, str(e)), ("V", "1", "Variable V must be set to True or False but is set to '1'"))
 
+class TestFlagNamespace(unittest.TestCase):
+    def test_emit_with_option_flags(self):
+        # PACKAGECONFIG uses flag names such as "python" for its options,
+        # which are not the boolean python function flag
+        import io
+        d = bb.data.init()
+        d.setVar("PACKAGECONFIG", "foo")
+        d.setVarFlag("PACKAGECONFIG", "python", "--enable-python,--disable-python,python3")
+        d.setVar("do_shell", "echo hi")
+        d.setVarFlag("do_shell", "func", True)
+        o = io.StringIO()
+        bb.data.emit_env(o, d, True)
+        self.assertIn('PACKAGECONFIG="foo"', o.getvalue())
+        o = io.StringIO()
+        bb.data.emit_func("do_shell", o, d)
+        self.assertIn("do_shell() {", o.getvalue())
+
 class TestNestedExpansions(unittest.TestCase):
     def setUp(self):
         self.d = bb.data.init()
@@ -710,13 +727,13 @@ class EmitVar(unittest.TestCase):
         self.d.setVar("foo", "value of foo")
 
         self.d.setVar("foo_exported", "value of foo_exported")
-        self.d.setVarFlag("foo_exported", "export", "1")
+        self.d.setVarFlag("foo_exported", "export", True)
 
         self.d.setVar("foo_unexported", "value of foo_unexported")
-        self.d.setVarFlag("foo_unexported", "unexport", "1")
+        self.d.setVarFlag("foo_unexported", "unexport", True)
 
         self.d.setVar("test_func", "echo test_func_l1\necho test_func_l2")
-        self.d.setVarFlag("test_func", "func", "1")
+        self.d.setVarFlag("test_func", "func", True)
 
         self.d.setVar("bad_chars", 'a"b\nc`d\ne$f')
 
@@ -815,7 +832,7 @@ class ExportedVars(unittest.TestCase):
         # has to be the one from the call, not from the read.
         d = bb.data.init()
         d.setVar("TESTVAR", "${@os.environ.get('BB_TEST_EXPORT', 'gone')}")
-        d.setVarFlag("TESTVAR", "export", "1")
+        d.setVarFlag("TESTVAR", "export", True)
 
         with bb.utils.environment(BB_TEST_EXPORT="present"):
             exported = bb.data.exported_vars(d)
@@ -827,9 +844,9 @@ class ExportedVars(unittest.TestCase):
         # The warning belongs to the call, not to a later iteration.
         d = bb.data.init()
         d.setVar("TESTVAR", "value")
-        d.setVarFlag("TESTVAR", "export", "1")
+        d.setVarFlag("TESTVAR", "export", True)
         d.setVar("TESTBROKEN", "${@int('not a number')}")
-        d.setVarFlag("TESTBROKEN", "export", "1")
+        d.setVarFlag("TESTBROKEN", "export", True)
 
         with LogRecord() as logs:
             exported = bb.data.exported_vars(d)
diff --git a/lib/bb/tests/parse.py b/lib/bb/tests/parse.py
index 7acdff0755b..97ad4fc2b07 100644
--- a/lib/bb/tests/parse.py
+++ b/lib/bb/tests/parse.py
@@ -403,10 +403,10 @@ EXPORT_FUNCTIONS do_compile do_compilepython
 
     def test_parse_export_functions(self):
         def check_function_flags(d):
-            self.assertEqual(d.getVarFlag("do_compile", "func"), 1)
-            self.assertEqual(d.getVarFlag("do_compilepython", "func"), 1)
+            self.assertIs(d.getVarFlag("do_compile", "func"), True)
+            self.assertIs(d.getVarFlag("do_compilepython", "func"), True)
             self.assertEqual(d.getVarFlag("do_compile", "python"), None)
-            self.assertEqual(d.getVarFlag("do_compilepython", "python"), "1")
+            self.assertIs(d.getVarFlag("do_compilepython", "python"), True)
 
         with tempfile.TemporaryDirectory() as tempdir:
             self.d.setVar("__bbclasstype", "recipe")
diff --git a/lib/bb/ui/buildinfohelper.py b/lib/bb/ui/buildinfohelper.py
index 7cc8229d538..1e4c856e679 100644
--- a/lib/bb/ui/buildinfohelper.py
+++ b/lib/bb/ui/buildinfohelper.py
@@ -1316,7 +1316,7 @@ class BuildInfoHelper(object):
 
         if 'taskflags' in vars(event):
             # with TaskStarted, we get even more information
-            if 'python' in event.taskflags.keys() and event.taskflags['python'] == '1':
+            if event.taskflags.get('python') is True:
                 task_information['script_type'] = Task.CODING_PYTHON
             else:
                 task_information['script_type'] = Task.CODING_SHELL
diff --git a/lib/bb/utils.py b/lib/bb/utils.py
index 6fa8799a1b6..aab9f4e0a76 100644
--- a/lib/bb/utils.py
+++ b/lib/bb/utils.py
@@ -856,8 +856,7 @@ def build_environment(d):
     """
     import bb.data
     for var in bb.data.keys(d):
-        export = d.getVarFlag(var, "export", False)
-        if export:
+        if d.getBoolFlag(var, "export", False):
             os.environ[var] = d.getVar(var) or ""
 
 def _check_unsafe_delete_path(path):
