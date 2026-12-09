Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9658.1796859842691109219
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 15:44:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=GDjV0xzZ;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.50, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso24301f8f.1
        for <bitbake-devel@lists.openembedded.org>; Wed, 09 Dec 2026 15:44:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796859841; x=1797464641; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CMKXszsekRH4/0iB+6pTwYy3YV+24WWLh8r6T9m7A3o=;
        b=GDjV0xzZ6WmikXm0EXvIv3cZxJ0TBM6PwEY58ihjCMJT9VrChkaGNRUZBUKR8tkj1P
         1mUSsmGozsHbvagpliC98rmOVkT73NjqweVlB6txE35CuMvPbCW+DJiLd4n8nGu8yiv/
         ZrqpgaF++3naFP9nQKZ+sBFcHaXlcxi4P3tuE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859841; x=1797464641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CMKXszsekRH4/0iB+6pTwYy3YV+24WWLh8r6T9m7A3o=;
        b=EW7dB2bjfAsThmN0AULtlxFGbgadY+8cM4GUeMlMct5wRz79yA2dPx/rTfTf3wIkRl
         IttaarALDMaEgb9n1h6V1mY4lso9TUZRdrK+nTifzBSeFIn9OYpfuIShObfK6asdKz+6
         cq9uRlAjBiQIp2cYrkj1yDd2+4S6Rl/ZZt2ZBimyikzjXGQ3OYiOuF7W8FIqCSKS+aVX
         /k2STIkk6S8fEYJIWiw8qerkWc1b0cRNh/0e1wiQMa4jE6aHIXuLEijSK3xMM1PXZL9R
         SPsM5uXXsH43AOvzyQ22GxbXCwZeZBxAsxlmVeUEI2czt3B9xTIJwUX51FCO2H6yMI1P
         TJgg==
X-Gm-Message-State: APuU4Z+C4m6HVdZk5FwORVjcbNCN3HleAelFCXQkcrCfX19jJsGjVUf7
	iloUZDKrpGgkE6gRKGchHXzyu48mTd4bA5/XqwyF65FhsjGQ8tpDU/pVSDP4uZIGvFF2f5zIwto
	1u4dRuZk=
X-Gm-Gg: AZFdTZd5ASE9+N6LToeczvBZS5r+hmVB82w7kNjaK3C81neJKCinXvUxPWA2P/aRbVZ
	tA0OeQtMi9G/WQ91F9vQH4CsdHTbA4SShhe+XStZGqIZaEACuXvnMdC3cIx9eMwvgWC5UDPOEW+
	y9N+t72E2XbwX7dMxwWxE/3jet62C/W5Ov1Um9EHhDHsXVTc0onUEsLNN9xSlhWc+nivdylNzeB
	F9Kag6z4N8tDScvQzeAq4IB04oD/BWS6X6CFtlD/J3jWJNfLmF/hAY/H/lffyADVUmWTthiKpZv
	XBATG06I7CK4aNJe2cb3jVKt/0eYvror1fcM+D6E8dMauIqhsUYBAnrKNdcC59T9BQSQGgSVIc7
	W41utjuUQTosuFiO7Qo6ZI32GVp1/3yyKKfy5tjtMMUGabbCh4kP0AzGcS+YpHgV+g8rszctbrM
	0r1JEIe9lP6QMF+Rb3r9j3zgBcGpLkNvks5YASUGhotfwsP0PJm1jm30hjngABXx6PgHiPlpJdg
	iR7GHzwh6VxfUgyIYdCRB/BCVO2yna8cNVnNSKbJUcvmAVErqn/yQxbQAo9GRB4DnDdt1YgkgvX
	lZv5gYaIvb00bjdVi2eHtZOqrxvW5UALBks72er9OZ23k+Qtqo+BDdL9D6PNCbk7bZVW2nSLxvJ
	K
X-Received: by 2002:a05:600d:604d:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bc0ed3d983mr77461535e9.31.1796859840960;
        Wed, 09 Dec 2026 15:44:00 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:0:fb9e:1a0a:403d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a975066sm14554345e9.1.2026.12.09.15.43.56
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 15:43:57 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 6/6] build: Use getBoolFlag() for noexec/nostamp/fakeroot/network task flags
Date: Wed,  9 Dec 2026 23:43:42 +0000
Message-ID: <20261209234342.1546612-6-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209234342.1546612-1-richard.purdie@linuxfoundation.org>
References: <20261209234342.1546612-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 09 Dec 2026 23:44:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20554
Content-Type: text/plain; charset="utf-8"

These were treated as set whenever present, so "0" enabled them (with
only the YP #13808 warning). Read them with getBoolFlag() and record
noexec/nostamp/fakeroot in task_deps only when True, so the existing
membership checks keep working. Set them to True in bitbake's own
classes, tests and documentation, add a parse test, and bump the cache
version since task_deps contents change.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 bin/bitbake-worker                            |  2 +-
 classes/base.bbclass                          |  6 ++---
 .../bitbake-user-manual-metadata.rst          | 10 +++----
 lib/bb/build.py                               | 14 +++++-----
 lib/bb/cache.py                               |  2 +-
 lib/bb/tests/layers.py                        |  2 +-
 lib/bb/tests/parse.py                         | 27 +++++++++++++++++++
 7 files changed, 45 insertions(+), 18 deletions(-)

diff --git a/bin/bitbake-worker b/bin/bitbake-worker
index ef9f257b56f..6af030b96d9 100755
--- a/bin/bitbake-worker
+++ b/bin/bitbake-worker
@@ -287,7 +287,7 @@ def fork_off_task(cfg, data, databuilder, workerdata, extraconfigdata, runtask):
 
                 bb.utils.set_process_name("%s:%s" % (the_data.getVar("PN"), taskname.replace("do_", "")))
 
-                if not bb.utils.to_boolean(the_data.getVarFlag(taskname, 'network')):
+                if not the_data.getBoolFlag(taskname, 'network'):
                     if bb.utils.is_local_uid(uid):
                         logger.debug("Attempting to disable network for %s" % taskname)
                         bb.utils.disable_network(uid, gid)
diff --git a/classes/base.bbclass b/classes/base.bbclass
index 18093961a9d..948412fd219 100644
--- a/classes/base.bbclass
+++ b/classes/base.bbclass
@@ -36,7 +36,7 @@ bbfatal() {
 }
 
 addtask showdata
-do_showdata[nostamp] = "1"
+do_showdata[nostamp] = True
 python do_showdata() {
     import sys
     # emit variables and shell functions
@@ -48,7 +48,7 @@ python do_showdata() {
 }
 
 addtask listtasks
-do_listtasks[nostamp] = "1"
+do_listtasks[nostamp] = True
 python do_listtasks() {
     import sys
     for e in bb.data.keys(d):
@@ -58,7 +58,7 @@ python do_listtasks() {
 
 addtask build
 do_build[dirs] = "${TOPDIR}"
-do_build[nostamp] = "1"
+do_build[nostamp] = True
 python base_do_build () {
     bb.note("The included, default BB base.bbclass does not define a useful default task.")
     bb.note("Try running the 'listtasks' task against a .bb to see what tasks are defined.")
diff --git a/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst b/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
index 141eba66d2f..6af02bd722b 100644
--- a/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
+++ b/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
@@ -1603,7 +1603,7 @@ Additionally, the ``do_printdate`` task becomes dependent upon the
    :ref:`[nostamp] <bitbake-user-manual/bitbake-user-manual-metadata:Variable Flags>`
    variable flag, as follows::
 
-      do_printdate[nostamp] = "1"
+      do_printdate[nostamp] = True
 
    You can also explicitly run the task and provide the
    -f option as follows::
@@ -1667,7 +1667,7 @@ If you want dependencies such as these to remain intact, use the
 ``[noexec]`` varflag to disable the task instead of using the
 ``deltask`` command to delete it::
 
-   do_b[noexec] = "1"
+   do_b[noexec] = True
 
 Passing Information Into the Build Task Environment
 ---------------------------------------------------
@@ -1789,7 +1789,7 @@ functionality of the task:
    released. You can use this variable flag to accomplish mutual
    exclusion.
 
--  ``[network]``: When set to "1", allows a task to access the network. By
+-  ``[network]``: When set to ``True``, allows a task to access the network. By
    default, only the ``do_fetch`` task is granted network access. Recipes
    shouldn't access the network outside of ``do_fetch`` as it usually
    undermines fetcher source mirroring, image and licence manifests, software
@@ -1798,12 +1798,12 @@ functionality of the task:
    which prevents executables from gaining privileges through
    file capabilities.
 
--  ``[noexec]``: When set to "1", marks the task as being empty, with
+-  ``[noexec]``: When set to ``True``, marks the task as being empty, with
    no execution required. You can use the ``[noexec]`` flag to set up
    tasks as dependency placeholders, or to disable tasks defined
    elsewhere that are not needed in a particular recipe.
 
--  ``[nostamp]``: When set to "1", tells BitBake to not generate a
+-  ``[nostamp]``: When set to ``True``, tells BitBake to not generate a
    stamp file for a task, which implies the task should always be
    executed.
 
diff --git a/lib/bb/build.py b/lib/bb/build.py
index e9b2a92dc93..466aaf2b4ad 100644
--- a/lib/bb/build.py
+++ b/lib/bb/build.py
@@ -770,7 +770,7 @@ def _exec_task(fn, task, d, quieterr):
 
     event.fire(TaskSucceeded(task, fn, logfn, localdata), localdata)
 
-    if not localdata.getVarFlag(task, 'nostamp', False) and not localdata.getVarFlag(task, 'selfstamp', False):
+    if not localdata.getBoolFlag(task, 'nostamp', False) and not localdata.getBoolFlag(task, 'selfstamp', False):
         make_stamp(task, localdata)
 
     return 0
@@ -912,13 +912,13 @@ def add_tasks(tasklist, d):
             if not name in task_deps:
                 task_deps[name] = {}
             if name in flags:
-                deptask = d.expand(flags[name])
                 if name in ['noexec', 'fakeroot', 'nostamp']:
-                    if deptask != '1':
-                        bb.warn("In a future version of BitBake, setting the '{}' flag to something other than '1' "
-                                "will result in the flag not being set. See YP bug #13808.".format(name))
-
-                task_deps[name][task] = deptask
+                    # Boolean flags are only recorded when True so that
+                    # checking for the task in task_deps[name] works
+                    if d.getBoolFlag(task, name):
+                        task_deps[name][task] = True
+                else:
+                    task_deps[name][task] = d.expand(flags[name])
         getTask('mcdepends')
         getTask('depends')
         getTask('rdepends')
diff --git a/lib/bb/cache.py b/lib/bb/cache.py
index 67c3f14ccc1..dc07a3c764a 100644
--- a/lib/bb/cache.py
+++ b/lib/bb/cache.py
@@ -27,7 +27,7 @@ import shutil
 
 logger = logging.getLogger("BitBake.Cache")
 
-__cache_version__ = "157"
+__cache_version__ = "158"
 
 def getCacheFile(path, filename, mc, data_hash):
     mcspec = ''
diff --git a/lib/bb/tests/layers.py b/lib/bb/tests/layers.py
index e68ac240856..98dcdcab2ff 100644
--- a/lib/bb/tests/layers.py
+++ b/lib/bb/tests/layers.py
@@ -479,7 +479,7 @@ python do_build() {
 }
 addtask build
 do_build[dirs] = "${B}"
-do_build[nostamp] = "1"
+do_build[nostamp] = True
 do_build[deptask] = "do_build"
 """
 
diff --git a/lib/bb/tests/parse.py b/lib/bb/tests/parse.py
index 97ad4fc2b07..3bd7f201ac6 100644
--- a/lib/bb/tests/parse.py
+++ b/lib/bb/tests/parse.py
@@ -352,6 +352,33 @@ OVERRIDES = "testoverride"
                     with self.assertRaises(bb.parse.ParseError):
                         bb.parse.handle(f.name, self.d)['']
 
+    boolean_task_flags = """
+do_a() {
+    :
+}
+do_b() {
+    :
+}
+addtask a
+addtask b
+do_a[noexec] = True
+do_a[nostamp] = True
+do_b[noexec] = False
+"""
+    def test_parse_boolean_task_flags(self):
+        # (AI-generated, Claude Opus 5.5)
+        # Parsing a recipe runs bb.build.add_tasks(), which populates _task_deps
+        with self.parsehelper(self.boolean_task_flags) as f:
+            d = bb.parse.handle(f.name, self.d)['']
+        task_deps = d.getVar('_task_deps', False)
+        self.assertEqual(task_deps['noexec'], {'do_a': True})
+        self.assertEqual(task_deps['nostamp'], {'do_a': True})
+        self.assertIs(d.getBoolFlag('do_a', 'task'), True)
+
+        with self.parsehelper(self.boolean_task_flags.replace("do_b[noexec] = False", 'do_b[noexec] = "1"')) as f:
+            with self.assertRaises(bb.data_smart.BoolValueError):
+                bb.parse.handle(f.name, self.d)
+
     def test_parse_boolean_values_override_append_rejected(self):
         for content in ('A = True\nA:append = " x"\n', 'A = True\nA:prepend = "x "\n',
                         'A = True\nA:remove = "x"\n'):
