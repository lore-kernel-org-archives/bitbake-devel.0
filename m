Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.46295.1797124303820592522
 for <bitbake-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 17:11:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@wkennington.com header.s=google header.b=d76E3oPb;
 spf=pass (domain: wkennington.com, ip: 74.125.82.175, mailfrom: william@wkennington.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38747f42472so3352442eec.0
        for <bitbake-devel@lists.openembedded.org>; Sat, 12 Dec 2026 17:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797124303; x=1797729103; darn=lists.openembedded.org;
        h=content-type:message-id:content-transfer-encoding:mime-version
         :references:in-reply-to:cc:to:subject:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Htb8zQQ+4KpdLv5gMeYu/I8l225WH9e5c+Y3i3lNdY8=;
        b=d76E3oPbPxp+K6XVBM8zIUaZ2nlqzJ06m2IbMF9ZCl6Dkh2uIPgYf3baCcTKuJHVTB
         6k/174i1pm41no2HEz9zMdEFlrBvVwxNgiAK4+Dcd9v6zo+DxDIaL6Hguuy7EzK+YMTA
         TON0pgbpmJJU48RLzpdIVA1hATQABg1HEPZCJx4UPqehgqDI5LhZcB8N7LHMJubMxKN9
         /qxq+qbursoyV9B9J1ERZESBWaeQESRU8wPOn80jBySkRwphE7wKtr4x6JfDIDCndztM
         iWUUlOFbX1uos82Ia3W2hNJmpPqyY3+C+pea9PZdKjXMn1Crr9FHdrF7llDlzJ2+4lRe
         aYpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797124303; x=1797729103;
        h=content-type:message-id:content-transfer-encoding:mime-version
         :references:in-reply-to:cc:to:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Htb8zQQ+4KpdLv5gMeYu/I8l225WH9e5c+Y3i3lNdY8=;
        b=JAK7ghUfVmEBMkRYOXHsWHE6iXx7hr/TeSvx3G3PLjyh3xnO6C2d1ynvW/e2P8BNsU
         qaXjIGiwt05V4hSopSkacW7epA05+iV3qF3rd2EkpvdZP65KZShhTPLuUO/OWZ6368Gk
         Yh4s3CMkjW2FurCqQqhEbJs8Qovfl1jaimgOyjVkpIfzRKFbWbJojE3mBNl6O6jwQNeJ
         iqjzvDXM4v3GFeHntMQhXL63btg5aKlJirM0kJzUBpZ+R5ZnnDQ04qdRBf1C2VGQ+MHu
         L1HJWVus9fRgBLGQTjTLf4M2A1+ZoYAH2FFzRDdO79bOFHCE2z8QZFQN3nBozSkqDrDu
         peHg==
X-Gm-Message-State: AB4q+uFnoIX1kkPSloRmLciYyymQ/PgdCzEDsyVG8cNLDUINhYxdjrgD
	M8vZD3oZh1fa22PE+8D/S0RlPTccPEM0R3/6IZ4MKQXPcr0svthZkay4j7nJVL2QUdk=
X-Gm-Gg: AZFdTZdfsI0fe8mvDiKZEcc5L7IZZtAzlxz/sVGc0+9raRdkaIBD1o+cpVzuPr83XiD
	EfNscbwmEbXXhmq4GwwtLsUSRP4E6r1rFfF74yDy++GQ9oDB4XDwmQ2WunT0px3kMmHEYqDCTeb
	tABk5EybSvRMHq6u18NuECdzSjNJ9Xg+6t2pfvHsZHT+vBEu1SAtf83kW6l34MGvXdzedqh0x73
	asctuufiOgNhd9W5QnzITVphJZ28mA00s4ZYozC4YF1viECJ3D7U1GEklrXxZwk5/HouJ3y8O1+
	lPXgMe68Hz4BZ+zvh1/t1ulHcnG99khA0Pm/YGXUBjo8IbVm+ZKDvN29kHcOt5UvEEZfusddTTk
	0I9i/AIfN49b9A84vu+ZqBYr7P0r+ZJ7JDZ6wd6CPr4rU82lbGE+pbWKubN5RVuaMwczv2CJGuK
	0SD0CAVsU/jxkjzmeH/7Uq3vDFuHEV6NnjUEwoisiV0zLsbxlZUgMGzuKBFoBT51DrXxHTI03IT
	McdMj4gn/00PKjLAw/jO1Z6jP4YmgUKUVbWA6b5NbzVPvCGFBKl6askW2rb6fA2XxMkOdycanUf
	whyQPagrgacGOYlkj0q+Xddd5KMxLEo0O534xlAcvFk6YothriUX/ME7cExxGZGo03jPbUqc7V1
	1Qo7jQOzrDg==
X-Received: by 2002:a05:7300:7f9f:b0:383:729:cabe with SMTP id 5a478bee46e88-389fc94be1emr2018917eec.19.1797124302959;
        Sat, 12 Dec 2026 17:11:42 -0800 (PST)
Return-Path: <william@wkennington.com>
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:7d3f:6ead:9ae3:7cf1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dc8e5sm12056971eec.21.2026.12.12.17.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:11:42 -0800 (PST)
From: "William Kennington" <william@wkennington.com>
Date: Sat, 12 Dec 2026 17:11:41 -0800
Subject: [PATCH v2] runqueue: Skip setscene tasks whose shared stamp is already valid
To: bitbake-devel@lists.openembedded.org
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>
In-Reply-To: <20261206-b4-shared-tmpdir-multiconfig-setscene-v1-1-00a24ea3885a@wkennington.com>
References: <20261206-b4-shared-tmpdir-multiconfig-setscene-v1-1-00a24ea3885a@wkennington.com>
MIME-Version: 1.0
Message-ID: <179712430191.4183453.8408060122504303183.shared-tmpdir-multiconfig-setscene-v2@wkennington.com>
X-Mailer: b4 0.14.3
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sun, 13 Dec 2026 08:52:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20565

Multiconfigs which share TMPDIR share the stamp of every task whose
taskhash and stamp-extra-info match. The intent, from "runqueue: Ensure
setscene tasks with overlapping stamps don't parallel execute", is that
the first task executes and later ones see a valid stamp and are
skipped.

That does not happen when the first one ran as a real task and a
dependency in the same recipe has a machine specific stamp. In OE-Core
two machines with the same tune have the same do_package_write_ipk
taskhash and so the same stamp, but do_packagedata sets
stamp-extra-info to MACHINE_ARCH as it installs into a machine specific
PKGDATA_DIR. The stamps of three x86-64-v3 machines in one TMPDIR:

  opkg-utils/0.7.0.do_package_write_ipk_setscene.7d68dd8d...
  opkg-utils/0.7.0.do_packagedata.5a5ebce6....x86_64_vm_server
  opkg-utils/0.7.0.do_packagedata_setscene.5a5ebce6....x86_64_laptop
  opkg-utils/0.7.0.do_packagedata_setscene.5a5ebce6....x86_64_server

A setscene stamp only has to exist, but checking a normal stamp also
walks the dependencies. When the second machine checks the shared
do_package_write_ipk stamp its own do_packagedata stamp does not exist
yet, so the shared stamp is not seen as valid and the setscene task runs
for a taskhash whose output is already installed. In OE-Core that
removes and reinstalls the shared sstate output and manifest while tasks
of the first machine may be using them. Seen with two rk3588 machines:

  NOTE: Running task 11802 of 12222 (mc:opi5-server:...wak-shell-image.bb:do_rootfs)
  NOTE: Running setscene task 4333 of 4465 (mc:rock5b-server:...opkg-utils_0.7.0.bb:do_package_write_ipk_setscene)
  ERROR: mc:opi5-server:wak-shell-image-1.0-r0 do_rootfs: The sstate manifest for task 'opkg-utils:package_write_ipk' (multilib variant '') could not be found.

Remember the stamp files of tasks which ran or were found valid in this
build and skip a setscene task whose stamp file is one of them. The
name includes the extra-info and, for the hash based signature handlers,
the hash, so tasks with a different TMPDIR, hash or extra-info are not
affected.

The failure above depends on timing. The new test adds two multiconfigs
which share TMPDIR and differ only in MACHINE_ARCH, used in
stamp-extra-info as OE-Core does. It shows the extra setscene tasks
without OE-Core and fails without this change.

AI-Generated: Uses Gemini
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Changes in v2:
- Update the commit message to show taskhashes matching and the involved
  stamps
- Test with multiconfigs differing in MACHINE_ARCH instead of putting
  BB_CURRENT_MC in stamp-extra-info
---
 lib/bb/runqueue.py                            | 13 +++++
 .../conf/multiconfig/machine-a.conf           |  7 +++
 .../conf/multiconfig/machine-b.conf           |  7 +++
 lib/bb/tests/runqueue.py                      | 49 +++++++++++++++++++
 4 files changed, 76 insertions(+)
 create mode 100644 lib/bb/tests/runqueue-tests/conf/multiconfig/machine-a.conf
 create mode 100644 lib/bb/tests/runqueue-tests/conf/multiconfig/machine-b.conf

diff --git a/lib/bb/runqueue.py b/lib/bb/runqueue.py
index edb6c7d01..604a7e127 100644
--- a/lib/bb/runqueue.py
+++ b/lib/bb/runqueue.py
@@ -100,6 +100,10 @@ def pending_hash_index(tid, rqdata):
     h = rqdata.runtaskentries[tid].unihash
     return pn + ":" + taskname + h
 
+def stampfile_from_tid(tid):
+    (mc, fn, taskname, taskfn) = split_tid_mcfn(tid)
+    return bb.parse.siggen.stampfile_mcfn(taskname, taskfn)
+
 class RunQueueStats:
     """
     Holds statistics on the tasks handled by the associated runQueue
@@ -2138,6 +2142,8 @@ class RunQueueExecute:
     def task_complete(self, task):
         self.stats.taskCompleted()
         bb.event.fire(runQueueTaskCompleted(task, self.stats, self.rq), self.cfgData)
+        if task in self.rqdata.runq_setscene_tids:
+            self.sqdata.validstamps.add(stampfile_from_tid(task))
         self.task_completeoutright(task)
         self.runq_tasksrun.add(task)
 
@@ -2307,6 +2313,11 @@ class RunQueueExecute:
                 self.sq_task_skip(task)
                 return True
 
+            if stampfile_from_tid(task) in self.sqdata.validstamps:
+                logger.debug2('Stamp for task %s was already run or found valid by a task sharing it, so skip it', task)
+                self.sq_task_skip(task)
+                return True
+
             if self.cooker.configuration.skipsetscene:
                 logger.debug2('No setscene tasks should be executed. Skipping %s', task)
                 self.sq_task_failoutright(task)
@@ -2947,6 +2958,7 @@ class SQData(object):
         self.outrightfail = set()
         # A list of normal tasks a setscene task covers
         self.sq_covered_tasks = {}
+        self.validstamps = set()
 
 def build_scenequeue_data(sqdata, rqdata, sqrq):
 
@@ -3169,6 +3181,7 @@ def update_scenequeue_data(tids, sqdata, rqdata, rq, cooker, stampcache, sqrq, s
 
         if stamppresent:
             sqdata.stamppresent.add(tid)
+            sqdata.validstamps.add(stampfile_from_tid(tid))
             sqrq.sq_task_skip(tid)
             logger.debug2("%s has a valid stamp, skipping" % (tid))
             continue
diff --git a/lib/bb/tests/runqueue-tests/conf/multiconfig/machine-a.conf b/lib/bb/tests/runqueue-tests/conf/multiconfig/machine-a.conf
new file mode 100644
index 000000000..6ae625e89
--- /dev/null
+++ b/lib/bb/tests/runqueue-tests/conf/multiconfig/machine-a.conf
@@ -0,0 +1,7 @@
+# Two machines which share TMPDIR and build the same packages, as machines
+# with the same tune do in OE-Core. Only the tasks whose output is machine
+# specific have a machine specific stamp.
+MACHINE_ARCH = "machine_a"
+do_packagedata[stamp-extra-info] = "${MACHINE_ARCH}"
+do_build[stamp-extra-info] = "${MACHINE_ARCH}"
+BB_SIGNATURE_EXCLUDE_FLAGS = "stamp-extra-info"
diff --git a/lib/bb/tests/runqueue-tests/conf/multiconfig/machine-b.conf b/lib/bb/tests/runqueue-tests/conf/multiconfig/machine-b.conf
new file mode 100644
index 000000000..76874757d
--- /dev/null
+++ b/lib/bb/tests/runqueue-tests/conf/multiconfig/machine-b.conf
@@ -0,0 +1,7 @@
+# Two machines which share TMPDIR and build the same packages, as machines
+# with the same tune do in OE-Core. Only the tasks whose output is machine
+# specific have a machine specific stamp.
+MACHINE_ARCH = "machine_b"
+do_packagedata[stamp-extra-info] = "${MACHINE_ARCH}"
+do_build[stamp-extra-info] = "${MACHINE_ARCH}"
+BB_SIGNATURE_EXCLUDE_FLAGS = "stamp-extra-info"
diff --git a/lib/bb/tests/runqueue.py b/lib/bb/tests/runqueue.py
index 9b4287aaf..0808c7d41 100644
--- a/lib/bb/tests/runqueue.py
+++ b/lib/bb/tests/runqueue.py
@@ -300,6 +300,55 @@ class RunQueueTests(RunQueueBase):
 
             self.shutdown(tempdir)
 
+    def test_multiconfig_shared_tmpdir_setscene(self):
+        # machine-a and machine-b share TMPDIR and have the same task hashes,
+        # so they share stamps, apart from do_packagedata and do_build which
+        # have the machine in stamp-extra-info (as do_packagedata, do_deploy
+        # and the image tasks do in OE-Core). Once a task has run or been
+        # found valid for one machine, its setscene variant must not run for
+        # the other.
+        extraenv = {
+            "BBMULTICONFIG" : "machine-a machine-b",
+            "BB_SIGNATURE_HANDLER" : "basichash"
+        }
+        conf = 'do_build[recrdeptask] += "do_packagedata"\n'
+
+        def run(tempdir, targets, sstatevalid=""):
+            postconf = os.path.join(tempdir, "post.conf")
+            with open(postconf, "w") as f:
+                f.write(conf)
+            cmd = ["bitbake", "-R", postconf] + targets
+            return self.run_bitbakecmd(cmd, tempdir, sstatevalid, extraenv=extraenv, cleanup=True)
+
+        # machine-a runs the real tasks, machine-b only needs its own packagedata
+        with tempfile.TemporaryDirectory(prefix="runqueuetest") as tempdir:
+            tasks = run(tempdir, ["mc:machine-a:a1", "mc:machine-b:a1"])
+            expected = ['machine-a:a1:' + x for x in self.alltasks] + \
+                       ['machine-b:a1:packagedata_setscene', 'machine-b:a1:build']
+            self.assertEqual(set(tasks), set(expected))
+
+            self.shutdown(tempdir)
+
+        # a1 was already built for one machine, in either order
+        for first, other in (("machine-a", "machine-b"), ("machine-b", "machine-a")):
+            with tempfile.TemporaryDirectory(prefix="runqueuetest") as tempdir:
+                run(tempdir, ["mc:%s:a1" % first])
+                tasks = run(tempdir, ["mc:machine-a:b1", "mc:machine-b:b1"])
+                expected = ['machine-a:b1:' + x for x in self.alltasks] + \
+                           [other + ':a1:packagedata_setscene', 'machine-b:b1:packagedata_setscene', 'machine-b:b1:build']
+                self.assertEqual(set(tasks), set(expected))
+
+                self.shutdown(tempdir)
+
+        # A setscene task skipped as not needed for machine-a never created
+        # its stamp so it must still run when machine-b asks for it
+        with tempfile.TemporaryDirectory(prefix="runqueuetest") as tempdir:
+            tasks = run(tempdir, ["mc:machine-a:a1", "mc:machine-b:a1:do_package"], self.a1_sstatevalid)
+            self.assertIn('machine-b:a1:package_setscene', tasks)
+            self.assertNotIn('machine-a:a1:package_setscene', tasks)
+
+            self.shutdown(tempdir)
+
     def test_multiconfig_bbmask(self):
         # This test validates that multiconfigs can independently mask off
         # recipes they do not want with BBMASK. It works by having recipes
-- 
2.56.1.987.g2ec0ab4260-goog


