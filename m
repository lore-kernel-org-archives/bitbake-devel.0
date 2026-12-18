Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14148.1797612211068440945
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 08:43:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=PdLV3ozq;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.46, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ed488691d9so668041f8f.1
        for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 08:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797612209; x=1798217009; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F7FSWCrRThuduLbd9EuBCEUNL3VQzyAMsjmTYopDPxo=;
        b=PdLV3ozqXLKSLE2SuqBMA2uLoCFgTfaUr/GhzcL3qOtnIQ2I0yaAN/NzL5RvhZAW2P
         3vJ7jvaVFb7fqq7ZuZukFpr8tXM7vROSCkkS6AdRzU2kCJ8mYuEuHrLCJ+5uuKwZSEEf
         1KJfqFrIpcf1R0q+3yuEZwvsY7ssHZed8odxk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612209; x=1798217009;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F7FSWCrRThuduLbd9EuBCEUNL3VQzyAMsjmTYopDPxo=;
        b=pfDVNvm0Z2LNJ69EXRDAGds29Ahl2gJzPO8xoeKC9fEE+6Em2+ax5iqqMGSsU3pgvP
         Y5vXITQOsuGubrqKWYfzxRoj73Id6PoKj47KkyrKzmRVhFjt80+LDBg107bmqggrUZyo
         f0FLHQYeYjKDpYokFzxtKlzYVUw4+RYJ2SKWd2F2NI7QzMVSlPpmYKdWAR+j6g/DpTAG
         fme2FS9EXFQnyLLTLsPw/yNdqemXROWCNWufHky6rmaoYclEPyef2mc0YmBoUwFDhu30
         OKHIChOL31R89UC3eFaRdUxOzNRb8CTeoN09EK1C9GsLz4z03nQm0msRDiGjreOrfWgC
         WQJA==
X-Gm-Message-State: AB4q+uFLSCLze2UJ4nLDtyFI5yLN4TVFYKpaS+4pI8WoOIDfX3gp5/ee
	7JP9SPb3DwSYH6nFGrBpF9keuIja9Ne5spvg8+bD+tuLxlD4goDkk7W2RQ78P2jyXmeR9iobvuz
	Rux3qHSw=
X-Gm-Gg: AZFdTZfOTiRglFVbxAckFca48pq/je+uwgt2DGpS945w7ixkZqLrZGCy++rlhIr9HgE
	5Ot0hAIekzFe9uvsZwiKbutwDFy8Z8Fki4SsSqXVv4TAFkiWHfszoQyWro8eF6FRngEVDYj9ifA
	wt9O08hZO6nTHY5Q1n+fZGUDBw5mt7ckyHExzBfs66XB63pH7Bu5kPx/kcXq4rlSsqxa4AHcXyq
	G4Ze0PfPoYvZx+8ZbRAwctF5UrEr2MZL83EV+O/yTj0T+pp/57SgvtkCkytb4ThVNeMqGI06PRC
	wlMHr6HkxhfJs41f99j+O93KEQf6NZBukd+RBkKfaMorPLzF+jfltZWoBT/eGOi8nUNVilRsNE5
	f6gp9bq3ijmh2HX/Kb05iX0488R13a7wRxOnV9TJNPdtAx3/oj5y7CRHH7tKMPsxAiRVm4FP4WK
	8iJ0eUy8MzUU76BzBunWYZ8lOTf3sXE3r4RhnzytdboGZx+4+gV1L5lWuzpwuLW25aibXsYbrk/
	Xei1D4s2Gg/hwNcSEa5beKSrQ1lVBWzu93Q/zVlf7Vy2RCQ4hC3VtiL+k+qvTMP6SefKZxNdLXZ
	SaUscUp7+6+ruN0ZJW+Iv15LEewwr6rs5WrZCwPG/aePsZpbBMWSCHI/AuKXEVqHYETfAS7o9FV
	lvQ==
X-Received: by 2002:a05:6000:4519:10b0:4ec:455b:9f6e with SMTP id ffacd0b85a97d-4ec455ba03fmr8198915f8f.13.1797612209284;
        Fri, 18 Dec 2026 08:43:29 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:860a:5c40:8c36:cb4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm20880878f8f.58.2026.12.18.08.43.28
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:43:28 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH] bb: Convert TaskData to a dataclass
Date: Fri, 18 Dec 2026 16:43:27 +0000
Message-ID: <20261218164327.3225763-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 16:43:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20624
Content-Type: text/plain; charset="utf-8"

This was converted to a namedtuple a while ago. Those are frozen and
inefficient to update with hash equivalence when unihash changes, so
change to use dataclasses which is much less expensive.

This will break index accesses but it is likely a good time to do it
and clean up the code. A seperate patch fixes the last users in
OE-Core.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 lib/bb/__init__.py | 27 +++++++++++++++------------
 lib/bb/runqueue.py |  4 +---
 2 files changed, 16 insertions(+), 15 deletions(-)

diff --git a/lib/bb/__init__.py b/lib/bb/__init__.py
index 6aa3ffdfca3..a9faa45c927 100644
--- a/lib/bb/__init__.py
+++ b/lib/bb/__init__.py
@@ -36,7 +36,7 @@ class BBHandledException(Exception):
 
 import os
 import logging
-from collections import namedtuple
+import dataclasses
 import multiprocessing as mp
 
 # Python 3.14 changes the default multiprocessing context from "fork" to
@@ -309,14 +309,17 @@ def deprecate_import(current, modulename, fromlist, renames = None):
 
         setattr(sys.modules[current], newname, newobj)
 
-TaskData = namedtuple("TaskData", [
-    "pn",
-    "taskname",
-    "fn",
-    "deps",
-    "provides",
-    "taskhash",
-    "unihash",
-    "hashfn",
-    "taskhash_deps",
-])
+@dataclasses.dataclass
+class TaskData:
+    """
+    Per-task dependency data passsed in BB_TASKDEPDATA
+    """
+    pn: str
+    taskname: str
+    fn: str
+    deps: set
+    provides: list
+    taskhash: str
+    unihash: str
+    hashfn: str
+    taskhash_deps: object
diff --git a/lib/bb/runqueue.py b/lib/bb/runqueue.py
index 6e775b8f4fc..ca1510c671a 100644
--- a/lib/bb/runqueue.py
+++ b/lib/bb/runqueue.py
@@ -2526,9 +2526,7 @@ class RunQueueExecute:
         while next:
             additional = []
             for revdep in next:
-                self.taskdepdata_cache[revdep] = self.taskdepdata_cache[revdep]._replace(
-                    unihash=self.rqdata.runtaskentries[revdep].unihash
-                )
+                self.taskdepdata_cache[revdep].unihash = self.rqdata.runtaskentries[revdep].unihash
                 taskdepdata[revdep] = self.taskdepdata_cache[revdep]
                 for revdep2 in self.taskdepdata_cache[revdep].deps:
                     if revdep2 not in taskdepdata:
