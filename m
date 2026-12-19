Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17299.1797696435947268279
 for <bitbake-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 08:07:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=DLeYgvcc;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so28860585e9.1
        for <bitbake-devel@lists.openembedded.org>; Sat, 19 Dec 2026 08:07:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797696434; x=1798301234; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X+Jpc3Pdrmze6PWAedmD7wdMyhwtdkSStQphTv+P+Bs=;
        b=DLeYgvccrOaaCZIozmXH0bbVj/9K87bNZPIaAB1kkCA2oAdFXAq6I54zX8HwLG7hwq
         bWtWMBtaIyJKAOx4o64PqCA+l2cYi5koG7t6MwAzWAbA23lsbtQ8KLD5CCAzZD5089aZ
         dIcGxRot18dxDNgR5JTV4+5A6MY9G0CKUAYs8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696434; x=1798301234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=X+Jpc3Pdrmze6PWAedmD7wdMyhwtdkSStQphTv+P+Bs=;
        b=YytvQ7bZzkn719UP1l0jJgSxoIhpTOo7dcCkPTOXBgjtfMp0bhHd4SL0QLnIe4I2sX
         qidTnhGwQ9luN6+YePOzI2/CnW3SWvhlnmuESiXfhmFrWHSttyjCLbL/Oxm6Sunwx8Xd
         bK90mBOhlF1pX21ALxI+BqHmpYPLjYRlhZ+EnHD3t1iMV8w70EeVez9RFwqNtXsv0DEU
         zHIGaequRNAoWBFhx8QY12+IWKXyqEALnpMWYQFF6ejLR5Wa3/su9dRlMewLzb+wgN5O
         PdUi+4bY+j0waUx+TEgb8d/Umn8ZpeAXyCBz3VpdSaejqniG+ziw+0Hj2eXRhF0lHZVk
         eoGQ==
X-Gm-Message-State: AB4q+uF4FMpeaVt9CHubQ8dmIL6lEKBJeZoQ6GasLPtEwezoMWZ4uSq8
	T4AOYKnZtsboj0Sl/CE81fP6oflmEUGJIAiyBmf/21p0m6gOjS81nDNOesQ7yeXH4FoesysAjym
	bbNaXWrc=
X-Gm-Gg: AZFdTZcN74ZcuAWlLVErmG6pxOZq0SAOVCQnGlOp9pb9NjPCRsL1nnFnAZrk2pCFSio
	48HyFWwn9U1uEue66iOok5zI12rdHmcqmVYnMtvM+cq6Tmpdau3Xf0Mf45l+LL2/OP4HdXsJ/n6
	GifAUI/5tdPDXbauoRcwG9RY2wj8mIWRMmpEQPYrQgyBx9NNdyzGIJ0RginBeLDzfMrn8KWMPB4
	f/czqF0Jp5npKPHbRlPjyZucj39h0ksfASbYvtYxhvNJbE/Qjhma+TKkLqQTy38cpF1Cisb8/1E
	ixvwrgzshOno8GGmmhKsDw8LCFEZipoy/QO9IYRWgSxu9ACVd/w+RlQ/CqsCWEik8kwgyP7OHWa
	1B7RHMiPaDvAqXicucNuNVtsEf2r7foSkjFG8ZIVybTJsNxKzHpKhw6FWuQI7+aL0Gyqa8mF2j6
	h+sP7z/zoDOkcO30wgCNTnApk8hb/vINVaeLCJmNFhiWiTeB+Dt09q+6mjAfPyE7Ui9CeyhofNC
	eBLu22PG5vjLJ25LbBjMctAp+habqkxUQXQN/pPHHX/TJEWtLfTpmr2NitH+Cbs/tD1i04QJfwB
	Vwjnyvz7PSMLEYoQT5jDnpWK4E3AKfJILGmqNu3VeG22bS20Op+pQAeexPS8iQWIJ8pSYwuwzlW
	PcF/e
X-Received: by 2002:a05:600c:3e0b:b0:4bd:a447:c253 with SMTP id 5b1f17b1804b1-4bdb28b5e28mr31604905e9.12.1797696434417;
        Sat, 19 Dec 2026 08:07:14 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:aa24:2824:70de:decf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm81110335e9.5.2026.12.19.08.07.13
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:07:13 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 2/7] bb: Convert TaskData to a dataclass
Date: Sat, 19 Dec 2026 16:07:07 +0000
Message-ID: <20261219160712.4115535-2-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219160712.4115535-1-richard.purdie@linuxfoundation.org>
References: <20261219160712.4115535-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sat, 19 Dec 2026 16:07:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20626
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
index 567df8271ac..62e23f2722c 100644
--- a/lib/bb/runqueue.py
+++ b/lib/bb/runqueue.py
@@ -2529,9 +2529,7 @@ class RunQueueExecute:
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
