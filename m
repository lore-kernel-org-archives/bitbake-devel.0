Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17541.1797696435346940048
 for <bitbake-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 08:07:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=NNT4nIam;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.48, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so24281575e9.3
        for <bitbake-devel@lists.openembedded.org>; Sat, 19 Dec 2026 08:07:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797696434; x=1798301234; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4kZX4SwAchtu/LSxYJmomJ6UhqMeGVhvDwDOS+TXfuQ=;
        b=NNT4nIamOEjyWPz+kBg5yeieU41xLwYmtmyVeZKL0qpFPppS0qILt4Mfeyj/a7R3wo
         +WCtoZhPJFG6Y4BZCbNugQO5hH6fLUhlTIQioweA48ZqWAGUKmCOn7QuhEXPwIFqU7H3
         4O0ZDcFDWVfswwtzDDteA7CmbH31G89vc3Zqc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696434; x=1798301234;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4kZX4SwAchtu/LSxYJmomJ6UhqMeGVhvDwDOS+TXfuQ=;
        b=HAwZyPVbhYudexWyxGKaRLuP1Dt96rHvAnbawd4zyRkfFDPRZz0SxW3DN7gWeQTc5F
         CAK6/on7s13zkwSTBqW4PlhQ2l0H8mo+F1A3Yql8gnQqb0IDSB3gX37tchnDhdhWrwVc
         LlTk0XT2YvWW3vAvg8nUESUZLBaCvRcabrdNeASELMv8d33sWu/seHTOSRSCe6Gk8ATL
         9Sf78l67BmH9oHFa3ACSxPSTDDmQ76EC2txCwoEWx9J3Hp5+mi0D8/HQvbyPgRhKjQli
         05P2P4ZCZwnaVYdeHhCbrJOFeL12O4CawDIWL9VnryrNWXENVwa6mDHTgFag1HZ8O6z4
         SPaw==
X-Gm-Message-State: AB4q+uHWiaRZQb/XLcXY+xSDC3+qUzgq/CnhukvA/pQMCCc3YH49w4Cd
	uf294T5rQQtVB6wzor+ml8kIJ87UN+AcZFLc/BtJqqlagICKDZ3eH6SGc5akLClggtYFR86c4Pb
	eK9jhyaw=
X-Gm-Gg: AZFdTZdp1TlofdtoXWz6NuQm5yJP3hFat3SJImssz4UMb+WYE2kA4bYq+GFp48e27vB
	mQWWq//I83bRkzs53TMdi5zPhuwzLKVIpKIqeagyVqTjc9CmtxA5+AoCatkk9DX2ddAt7HpQm/y
	KJ32gMgXJYPoXDO4nC+t9DfZi576N88oeixSNBNPpd7YDWHWSpFuh5g8J4fB9u+Mb9pMb38s9nS
	3j5MaHiHn5erAaycbe4S6TesqtJn5Ph+lTR3s52qqi6Fllv2kSQfh2Fki2MtyasQAklI74g4H2s
	lXjF9D33AaM3qXkPvs0PVJ41gE4W9pWuR4IEeqiMvrG57XntpfLt8smH4Fn6gL3Jo7GEvMuPo54
	pFbitE6mLYH2z/wwzf+swdb4wn80iI+VbtB4MKqcZzmf9lpDWW+rsIpOcBA+Rnbislzy8VNGJVd
	iDX9PtMj3eWbV84Xf9qe4bP5zBHNiM8XMHLNrnOmfc9wqsXLxtzImTG6mZg/ftqGTzTQMtODVm5
	Np6AWcF0Cr5AObqKnX8t/lwZgaYNchE8YTMrBv5ELjKY/RIffuCTXDiH/Zk/7YUNb2H7WJpupmu
	SK0nk2iUlXMSLHTgzR9Ec9sAgNfZDjtyYCKgVy9qJu1KZpjvuN+TaawRjNDSreCT2u6Lg6NMAi+
	Y9OQ=
X-Received: by 2002:a05:600c:698d:b0:4bd:8de7:2121 with SMTP id 5b1f17b1804b1-4bdb25745e7mr33482095e9.30.1797696433527;
        Sat, 19 Dec 2026 08:07:13 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:aa24:2824:70de:decf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm81110335e9.5.2026.12.19.08.07.12
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:07:12 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 1/7] runqueue: Fix deferred task performance regression
Date: Sat, 19 Dec 2026 16:07:06 +0000
Message-ID: <20261219160712.4115535-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sat, 19 Dec 2026 16:07:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20625
Content-Type: text/plain; charset="utf-8"

We've reports that some multiconfig builds have slowed due to the mc
sorting of deferred tasks which was recently added to fix other multiconfig
issues.

Pre sort the tasks once, then use that ordering to reorder any provided
list of tasks. This should be faster.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 lib/bb/runqueue.py | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/lib/bb/runqueue.py b/lib/bb/runqueue.py
index 6d7d8516258..567df8271ac 100644
--- a/lib/bb/runqueue.py
+++ b/lib/bb/runqueue.py
@@ -85,12 +85,15 @@ def build_tid(mc, fn, taskname):
         return "mc:" + mc + ":" + fn + ":" + taskname
     return fn + ":" + taskname
 
-def sort_tids_by_mc(tids, multiconfigs):
+def sort_tids_by_mc(tids, mc_sorted_tid_indexs):
     """
     Return tids grouped by multiconfig, with the groups in sorted mc order
     and the tids sorted within each group.
     """
-    return [tid for _, tid in sorted(((mc_from_tid(tid), tid) for tid in tids))]
+    # We build a pre-ordered list and store the indexes in mc_sorted_tid_indexes
+    # for speed since sorting is slow for multiconfig builds otherwise
+    return sorted(tids, key=mc_sorted_tid_indexs.__getitem__)
+
 
 # Index used to pair up potentially matching multiconfig tasks
 # We match on PN, taskname and hash being equal
@@ -1325,6 +1328,9 @@ class RunQueueData:
 
         bb.parse.siggen.writeout_file_checksum_cache()
 
+        mc_sorted_tids = [tid for _, tid in sorted(((mc_from_tid(tid), tid) for tid in self.runtaskentries))]
+        self.mc_sorted_tid_indexes = {tid: i for i, tid in enumerate(mc_sorted_tids)}
+
         #self.dump_data()
         return len(self.runtaskentries)
 
@@ -2118,7 +2124,7 @@ class RunQueueExecute:
                 logger.debug("Marking task %s as buildable", revdep)
 
         found = None
-        for t in sort_tids_by_mc(self.sq_deferred.copy(), self.sqdata.multiconfigs):
+        for t in sort_tids_by_mc(self.sq_deferred.copy(), self.rqdata.mc_sorted_tid_indexes):
             if t == task:
                 # The deferred task was probably skipped, we can just remove it from the queue
                 del self.sq_deferred[t]
@@ -2751,7 +2757,7 @@ class RunQueueExecute:
 
         if update_tasks2:
             self.sqdone = False
-            for tid in sort_tids_by_mc([t[0] for t in update_tasks2], self.sqdata.multiconfigs):
+            for tid in sort_tids_by_mc([t[0] for t in update_tasks2], self.rqdata.mc_sorted_tid_indexes):
                 h = pending_hash_index(tid, self.rqdata)
                 if h in self.sqdata.hashes and tid != self.sqdata.hashes[h]:
                     self.sq_deferred[tid] = self.sqdata.hashes[h]
@@ -3122,7 +3128,7 @@ def build_scenequeue_data(sqdata, rqdata, sqrq):
 
     sqdata.hashes = {}
     sqrq.sq_deferred = {}
-    for tid in sort_tids_by_mc(sqdata.sq_revdeps, sqdata.multiconfigs):
+    for tid in sort_tids_by_mc(sqdata.sq_revdeps, rqdata.mc_sorted_tid_indexes):
         h = pending_hash_index(tid, rqdata)
         if h not in sqdata.hashes:
             sqdata.hashes[h] = tid
