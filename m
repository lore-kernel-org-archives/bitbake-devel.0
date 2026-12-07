Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10328.1796622546688061621
 for <bitbake-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 21:49:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@wkennington-com.20260707.gappssmtp.com header.s=20260707 header.b=WKYrn8X8;
 spf=none, err=permanent DNS error (domain: wkennington.com, ip: 209.85.216.46, mailfrom: william@wkennington.com)
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b413997581so1703901a91.2
        for <bitbake-devel@lists.openembedded.org>; Sun, 06 Dec 2026 21:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796622546; x=1797227346; darn=lists.openembedded.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YhEItM/9eQiH/0t0iictooAyxmAqTLkPhMiPLhYQvlw=;
        b=WKYrn8X8+/zg22FPCsQ6cSHQHJtsbcweTVIwQjLygj9O546XsSL68QW0pufR/UxyHh
         XZIm1x1KIR23Tob3qDfkZbJbdksbRJAkMjp0/Q98LxhovIqfOcsi5ZjIRwM3dleMLXTH
         VGDjuUcgdw5qCEFTkKtYumpTqeCtd0Ck++WN3QvePV3B1EAMt3HR2OXLi2Slh4LlEm/q
         kgliWWrvxy8ebvayRXT8rrnWWCgIAtLrnjgDxWQtaxyZDgLtWwsybdxlIevRlEHyXTDR
         BxrTv9TvJwvyuQ3ARopttVyZd2nwB/1UEtfuPWfFxfZEdyhd5ynjkX4DH8YCMpPkCvOM
         62TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796622546; x=1797227346;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YhEItM/9eQiH/0t0iictooAyxmAqTLkPhMiPLhYQvlw=;
        b=KAKdnM5AM7uHZNRu+0iSUvTumQcGSLM8qx8qqJvo2sD026NDviE4E5h/KLSq7LMBKY
         0uIep4tVwXl+hf0FIR4MDFrxldOy+CYF4rS0huwV/VdOt9IiHzFuVmPIwLyUtX8I+2yL
         SNpb04g4nSJgKQyBn0oEXk9uaJtVAA2h8ZX6p1FFeTAS85XrdmyRTVTLC+Fbv9+Dyw4/
         GZmoyPp0klFMt+9Ka/ROOrlUiJ6mnqNZCpMbU/gnIcgU8q/zsrpMcLLIoq+oUzS69/Pe
         OJgk5124b6UEw+wC2l+8UKO/724SQADb6wY/Q93NogIlGQPn1MsEtoZk09z6R3MFFd9v
         yW2A==
X-Gm-Message-State: AB4q+uFSkSkeHQ4XKaIGCeN+r4LIKyK63z+HJkKasy0KBeYnKC3xkCMD
	c03XBLSnRfEMRwPlmqCS4/QhUBX7iE8U0RQhUxipcqmdUv4FFtDhkFZfyk3O2+reWqNpBz/j2Lr
	cl4UR
X-Gm-Gg: AZFdTZdgD2fwmK3pjnuyRgOl192n/yTbwI+MyQapTRz+2aBZlTVI4DErOJyrQEjb41F
	oHsHACJNQ9ywZFbVM8qTxn7mjzgHrAOD5RbcHpqT40QIQ5gM4bUX4kFgoqsQso0jhybQ4Gomwd8
	YzYzAU+RO4p2+DS5g2QS/pnXvOO5fumsqmAcqMyDpQg48klLqVHNxlneZZe/A5tWN3/sGWPHGDO
	zUTWtBEIY5RwMUAfr0l4S84gjwbFcxXf3Z29MHYbqDFGOIBM6nhSZ1+BhFXzEITDpz/79yvBbiL
	V+fnO7HexJveAIxLcIFRKAOV52pELIPKHNpGmfrJG24wuDdm8+yb5XQOM17d23BjsLEaC32CP2W
	ZN5Zul7uF6pOTSGQo+J00yvfnh8rduJlQtbbaJtWEzjjXi7a8PIulF4E/6WOtTPDFJoz7KVoAZ7
	F/ynI31/Lo9D0AFeq3doNMMvtON8+Pf1BvfCQleJXFupPIm3/gn+Km5KM3hVXT8IyvrDKA/aGyc
	HZoWBreadFDcUwWD+NnEdgtesgoB1NsnGqHGmcg/N2x1VGu/z2M45yjZAKy+LfJJPlQrtHEkKx/
	11TQuwgCywh1ZC9tm4ke1bqxMJPZ4/+Q41VsqPsjqGX2lcJm0k2mTJwtuVIwomTXkIPwKNkUFCZ
	tb22BQ3mF8w==
X-Received: by 2002:a17:90b:2d0b:b0:3a8:c0cd:57f3 with SMTP id 98e67ed59e1d1-3b5e0624366mr8107952a91.18.1796622545506;
        Sun, 06 Dec 2026 21:49:05 -0800 (PST)
Return-Path: <william@wkennington.com>
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:4074:369b:a492:eb37])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm20690232a91.0.2026.12.06.21.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:49:05 -0800 (PST)
From: "William Kennington" <william@wkennington.com>
Date: Sun, 06 Dec 2026 21:49:04 -0800
Subject: [PATCH] runqueue: Skip setscene tasks whose shared stamp is already valid
MIME-Version: 1.0
Message-Id: <20261206-b4-shared-tmpdir-multiconfig-setscene-v1-1-00a24ea3885a@wkennington.com>
X-B4-Tracking: v=1; b=H4sIAM9IFmsC/x3NwQqDMAyA4VeRnBdIq3jYq4wdaptqYFZJOhmI7
 77i8bv8/wnGKmzw7E5QPsRkKw3u0UFcQpkZJTWDJz86TyNOA9oSlBPWdU+iuH4/VeJWssxoXC1
 yYQw9TZSyo54dtNaunOV3f17v6/oDGm9hVXcAAAA=
X-Change-ID: 20261206-b4-shared-tmpdir-multiconfig-setscene-a30b0df103e1
To: bitbake-devel@lists.openembedded.org
Cc: "William A. Kennington III" <william@wkennington.com>
X-Mailer: b4 0.14.3
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 07 Dec 2026 06:08:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20539

Multiconfigs which share TMPDIR share stamp files. The intent, from
"runqueue: Ensure setscene tasks with overlapping stamps don't parallel
execute", is that the first task executes and later ones see a valid
stamp and are skipped.

That does not happen when the first one ran as a real task and a
dependency has a stamp specific to the multiconfig, as do_packagedata
has in OE-Core through stamp-extra-info. A setscene stamp only has to
exist, but checking a normal stamp also walks the dependencies, and the
second multiconfig has no do_packagedata stamp yet. The shared stamp is
not seen as valid, so the setscene task runs. In OE-Core that removes
and reinstalls the shared sstate output while tasks of the first
multiconfig may be using it. Seen when building an image for two
machines with the same package architecture:

  NOTE: Running task 11802 of 12222 (mc:opi5-server:...wak-shell-image.bb:do_rootfs)
  NOTE: Running setscene task 4333 of 4465 (mc:rock5b-server:...opkg-utils_0.7.0.bb:do_package_write_ipk_setscene)
  ERROR: mc:opi5-server:wak-shell-image-1.0-r0 do_rootfs: The sstate manifest for task 'opkg-utils:package_write_ipk' (multilib variant '') could not be found.

Remember the stamp files of tasks which ran or were found valid in this
build and skip a setscene task whose stamp file is one of them. The
name includes the extra-info and, for the hash based signature handlers,
the hash, so tasks with a different TMPDIR, hash or extra-info are not
affected.

The failure above depends on timing. The new test shows the extra
setscene tasks without OE-Core and fails without this change.

AI-Generated: Uses Gemini
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Tested with:
- bitbake-selftest bb.tests.runqueue on d9773f7a9 (27 tests OK; before
  this change, test_multiconfig_shared_tmpdir_setscene failed with extra
  package_write_rpm_setscene and package_write_ipk_setscene tasks).
- A 7-machine shared-TMPDIR OE-Core build on 0861e6e5b (two arm64 and
  five x86_64 multiconfigs). After cleansstate on 10 shared recipes for
  one machine per architecture and cleaning the image targets, all 40
  redundant package_write_ipk_setscene and package_qa_setscene tasks
  dropped to 0 while the 50 machine-scoped packagedata_setscene tasks
  still ran. The fatal do_rootfs missing-manifest error did not trigger
  on the unpatched reruns.
---
 lib/bb/runqueue.py       | 13 +++++++++++++
 lib/bb/tests/runqueue.py | 50 ++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 63 insertions(+)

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
diff --git a/lib/bb/tests/runqueue.py b/lib/bb/tests/runqueue.py
index 9b4287aaf..9473d4693 100644
--- a/lib/bb/tests/runqueue.py
+++ b/lib/bb/tests/runqueue.py
@@ -300,6 +300,56 @@ class RunQueueTests(RunQueueBase):
 
             self.shutdown(tempdir)
 
+    def test_multiconfig_shared_tmpdir_setscene(self):
+        # Multiconfigs sharing TMPDIR share stamps. Once a task has run or been
+        # found valid for one multiconfig, its setscene variant must not run for
+        # another, even when a dependency has a multiconfig specific stamp (as
+        # do_packagedata does in OE-Core).
+        extraenv = {
+            "BBMULTICONFIG" : "mc-1 mc_2",
+            "BB_SIGNATURE_HANDLER" : "basichash"
+        }
+        conf = 'TMPDIR = "${TOPDIR}"\n' \
+               'do_packagedata[stamp-extra-info] = "${BB_CURRENT_MC}"\n' \
+               'do_build[stamp-extra-info] = "${BB_CURRENT_MC}"\n' \
+               'do_build[recrdeptask] += "do_packagedata"\n'
+
+        def run(tempdir, targets, sstatevalid=""):
+            postconf = os.path.join(tempdir, "sharedtmpdir.conf")
+            with open(postconf, "w") as f:
+                f.write(conf)
+            cmd = ["bitbake", "-R", postconf] + targets
+            return self.run_bitbakecmd(cmd, tempdir, sstatevalid, extraenv=extraenv, cleanup=True)
+
+        # mc-1 runs the real tasks, mc_2 only needs its own packagedata
+        with tempfile.TemporaryDirectory(prefix="runqueuetest") as tempdir:
+            tasks = run(tempdir, ["mc:mc-1:a1", "mc:mc_2:a1"])
+            expected = ['mc-1:a1:' + x for x in self.alltasks] + \
+                       ['mc_2:a1:packagedata_setscene', 'mc_2:a1:build']
+            self.assertEqual(set(tasks), set(expected))
+
+            self.shutdown(tempdir)
+
+        # a1 was already built for one multiconfig, in either order
+        for first, other in (("mc-1", "mc_2"), ("mc_2", "mc-1")):
+            with tempfile.TemporaryDirectory(prefix="runqueuetest") as tempdir:
+                run(tempdir, ["mc:%s:a1" % first])
+                tasks = run(tempdir, ["mc:mc-1:b1", "mc:mc_2:b1"])
+                expected = ['mc-1:b1:' + x for x in self.alltasks] + \
+                           [other + ':a1:packagedata_setscene', 'mc_2:b1:packagedata_setscene', 'mc_2:b1:build']
+                self.assertEqual(set(tasks), set(expected))
+
+                self.shutdown(tempdir)
+
+        # A setscene task skipped as not needed for mc-1 never created its
+        # stamp so it must still run when mc_2 asks for it
+        with tempfile.TemporaryDirectory(prefix="runqueuetest") as tempdir:
+            tasks = run(tempdir, ["mc:mc-1:a1", "mc:mc_2:a1:do_package"], self.a1_sstatevalid)
+            self.assertIn('mc_2:a1:package_setscene', tasks)
+            self.assertNotIn('mc-1:a1:package_setscene', tasks)
+
+            self.shutdown(tempdir)
+
     def test_multiconfig_bbmask(self):
         # This test validates that multiconfigs can independently mask off
         # recipes they do not want with BBMASK. It works by having recipes

---
base-commit: d9773f7a91b09d5ebe04549d300d0937bc626aff
change-id: 20261206-b4-shared-tmpdir-multiconfig-setscene-a30b0df103e1

Best regards,
-- 
William A. Kennington III <william@wkennington.com>

