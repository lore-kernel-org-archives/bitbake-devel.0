Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22782.1797520293952095406
 for <bitbake-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 07:11:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=F+T0K9Gu;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.52, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so10870035e9.0
        for <bitbake-devel@lists.openembedded.org>; Thu, 17 Dec 2026 07:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797520292; x=1798125092; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+pku9swceOwSchwbb5HDY2Q5+eTwhqih37v+s5ULJvs=;
        b=F+T0K9Gua1iXAz+fAkJTTqP3NxXv7cxGFZGE1QTAnaX8tMrVT8pqOVAWAmwuKw6lgm
         3I2OfGchESq6PsiOQd95vCn9eEaaUSWu9rrtqKb59lacc4v7FOLY8iAhZwaytVzimGfK
         yC8gIObYr9Y4HPBOhl1ItUm5xrSDabskkOb0g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520292; x=1798125092;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+pku9swceOwSchwbb5HDY2Q5+eTwhqih37v+s5ULJvs=;
        b=eHMxyba4ilGPglcaSRSF9djyh1z1wolazODddoLr2JbL1Es7MxHQxLlMhU22Vbr5re
         1erJeFrEkdv1Cpr/tuZ6y1Gdihzb4yBNii4ApYTGZwQIid2g+DsBGGkOqvvfx8mGfu8i
         eLXSK9BBdVUN6WaJkR+VApO4urnIt3b8B/qzWjrMwBUUW64Rjh3TrnpXhAzeOUJ8uH4A
         AaJyuoufitKeZH4b30KiXlG+6fInrj+kuRdQC198u1+g92TKskm7A5FsChq3J4RSTobN
         Rl3dTOk9GEbq/T3bKCoAcZgeCGTbe5XyB0sBPV1pMcUhO2uqvQMRiivhSHziDcCQOAQT
         IFCA==
X-Gm-Message-State: AB4q+uHo6D9ym45YBvLIUHCQzijur5qtp+g/DUp+H2HPvg+qY8Gn+zPy
	nt2gDlKKCBqUyT4bHKL91u4pPQFjbg9V4opDfKpSidvo2JxM+DHwk4f7ejRNbus2iwMw94pqC4+
	nTwHbje8=
X-Gm-Gg: AZFdTZdzI8zaNivsxn+04+4qrY2a/0TxnzG4U1LNtenEF2e7Y1Gg7Ah+lI+OGcYEmyJ
	rbCgb2w2b4FwBVX04kB7vXg2bRFsiMPuD1MqS1PjUXA3Q2BFghD634CkZmAANF6EVrUJoMDZqL+
	ad+f+jtQttO/51FasGUx+LJb1JK1Uo9GgZhrkuh/zisbzYPBID1G5k+/cyMjH6h0mqeWBmfk6V9
	ONCpi0/xTwuzyzAPMiKu1XDPTVsXhujSKquIK9gO4muiDz1HvvKvb8SL5t4cDQhhp6QX+UsmFb1
	0hKAiueOgrB1zMHYeQqWWcDbhLknDUIznbgZzv3Oi2HycjOss4ZWCObMHFWXhQab78JXOjcowOh
	ReUBpX7BgXfTEmP905BRxTf682QXC3Luf1ADwOTOV6q6bPN44C5WbvFy42aelW50e9+kfXpUOn6
	JMD8lWCrXviUkrLcXANqIQUNiyBAbX5YrXNf+39fvppMkKZJItTJCeDcHoaMGgJWHnYUbokjNhO
	G98liXTMRk0VOojLqaOhQYe39g3H158wFIyPY0PU2L0U/2w8q+L94Ms5WbpczTfOK4a5UpbO63d
	3VuDxGqs1qN6f9kczCJejSJUlERBNsaY80h4CAe4XrCT33kQclTo59aYVBM1lba4lZ4qU3nbZdw
	=
X-Received: by 2002:a05:600c:8283:b0:4bd:8348:62c1 with SMTP id 5b1f17b1804b1-4bd9e12966amr37801165e9.15.1797520292154;
        Thu, 17 Dec 2026 07:11:32 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:b9ee:f:cd3c:50fc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm224865605e9.9.2026.12.17.07.11.30
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:11:31 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH] fetch/git: Use bb.utils.to_boolean() for BB_GIT_SHALLOW
Date: Thu, 17 Dec 2026 15:11:29 +0000
Message-ID: <20261217151129.2146646-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Thu, 17 Dec 2026 15:11:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20604
Content-Type: text/plain; charset="utf-8"

Read BB_GIT_SHALLOW with bb.utils.to_boolean() instead so we can convert
to use boolean values

Convert the values used within BitBake in tests/docs.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../bitbake-user-manual-ref-variables.rst     |  4 ++--
 lib/bb/fetch/git.py                           |  2 +-
 lib/bb/tests/fetch.py                         | 24 +++++++++----------
 3 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
index 368c04d9919..cb55715212f 100644
--- a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
+++ b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
@@ -356,7 +356,7 @@ overview of their function and contents.
       source code is unpacked in a directory named "git".
 
    :term:`BB_GIT_SHALLOW`
-      Setting this variable to "1" enables the support for fetching, using and
+      Setting this variable to ``True`` enables the support for fetching, using and
       generating mirror tarballs of `shallow git repositories <https://riptutorial.com/git/example/4584/shallow-clone>`_.
       A git shallow fetch is used for shallow mirror tarball creation (i.e.
       ``git fetch --depth <depth> ...`` or
@@ -392,7 +392,7 @@ overview of their function and contents.
 
       Example usage::
 
-         BB_GIT_SHALLOW ?= "1"
+         BB_GIT_SHALLOW ?= True
 
          # Keep only the top commit
          BB_GIT_SHALLOW_DEPTH ?= "1"
diff --git a/lib/bb/fetch/git.py b/lib/bb/fetch/git.py
index da2f7d8c14b..4c7cbe4b7d0 100644
--- a/lib/bb/fetch/git.py
+++ b/lib/bb/fetch/git.py
@@ -196,7 +196,7 @@ class Git(FetchMethod):
             ud.cloneflags.append("--mirror")
 
         ud.shallow_skip_fast = False
-        ud.shallow = d.getVar("BB_GIT_SHALLOW") == "1"
+        ud.shallow = bb.utils.to_boolean(d.getVar("BB_GIT_SHALLOW"), False)
         ud.shallow_extra_refs = (d.getVar("BB_GIT_SHALLOW_EXTRA_REFS") or "").split()
         if 'tag' in ud.parm:
             ud.shallow_extra_refs.append("refs/tags/" + ud.parm['tag'])
diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
index 17a8c41e96b..8e79c1892e4 100644
--- a/lib/bb/tests/fetch.py
+++ b/lib/bb/tests/fetch.py
@@ -670,7 +670,7 @@ class GitShallowTarballNamingTest(FetcherTest):
         self.mirror_url = "git://git.openembedded.org/bitbake-contrib.git;protocol=https;branch=master"
         self.mirror_tarball = "gitshallow_git.openembedded.org.bitbake-contrib.git_82ea737-1_master.tar.gz"
 
-        self.d.setVar('BB_GIT_SHALLOW', '1')
+        self.d.setVar('BB_GIT_SHALLOW', True)
         self.d.setVar('BB_GENERATE_SHALLOW_TARBALLS', True)
         self.d.setVar('SRCREV', '82ea737a0b42a8b53e11c9cde141e9e9c0bd8c40')
 
@@ -2012,7 +2012,7 @@ class GitShallowTest(FetcherTest):
         self.d.setVar('SRCREV', '${AUTOREV}')
         self.d.setVar('AUTOREV', '${@bb.fetch.get_autorev(d)}')
 
-        self.d.setVar('BB_GIT_SHALLOW', '1')
+        self.d.setVar('BB_GIT_SHALLOW', True)
         self.d.setVar('BB_GENERATE_MIRROR_TARBALLS', False)
         self.d.setVar('BB_GENERATE_SHALLOW_TARBALLS', True)
         self.d.setVar("__BBSRCREV_SEEN", "1")
@@ -2095,7 +2095,7 @@ class GitShallowTest(FetcherTest):
         self.add_empty_file('b')
         self.assertRevCount(2, cwd=self.srcdir)
 
-        self.d.setVar('BB_GIT_SHALLOW', '0')
+        self.d.setVar('BB_GIT_SHALLOW', False)
         self.fetch_shallow(disabled=True)
         self.assertRevCount(2)
 
@@ -2163,11 +2163,11 @@ class GitShallowTest(FetcherTest):
         self.assertRevCount(3, cwd=self.srcdir)
 
         # Clone without tarball
-        self.d.setVar('BB_GIT_SHALLOW', '0')
+        self.d.setVar('BB_GIT_SHALLOW', False)
         fetcher, ud = self.fetch()
 
         # Clone and generate mirror tarball
-        self.d.setVar('BB_GIT_SHALLOW', '1')
+        self.d.setVar('BB_GIT_SHALLOW', True)
         fetcher, ud = self.fetch()
 
         # Ensure we have a current mirror tarball, but an out of date clone
@@ -2323,12 +2323,12 @@ class GitShallowTest(FetcherTest):
         self.add_empty_file('b')
 
         # Fetch once to generate the shallow tarball
-        self.d.setVar('BB_GIT_SHALLOW', '0')
+        self.d.setVar('BB_GIT_SHALLOW', False)
         fetcher, ud = self.fetch()
 
         # Fetch and unpack with both the clonedir and shallow tarball available
         bb.utils.remove(self.gitdir, recurse=True)
-        self.d.setVar('BB_GIT_SHALLOW', '1')
+        self.d.setVar('BB_GIT_SHALLOW', True)
         fetcher, ud = self.fetch_and_unpack()
 
         # The unpacked tree should *not* be shallow
@@ -2533,13 +2533,13 @@ class GitShallowTest(FetcherTest):
         os.mkdir(premirror)
 
         # Fetch a non-shallow clone into the premirror subdir
-        self.d.setVar('BB_GIT_SHALLOW', '0')
+        self.d.setVar('BB_GIT_SHALLOW', False)
         self.d.setVar("DL_DIR", premirror)
         fetcher, ud = self.fetch(url)
 
         # Fetch a shallow clone from the premirror subdir with unpacking
         # using the original recipe URL and the premirror mapping
-        self.d.setVar('BB_GIT_SHALLOW', '1')
+        self.d.setVar('BB_GIT_SHALLOW', True)
         self.d.setVar("DL_DIR", self.dldir)
         self.d.setVar('BB_FETCH_PREMIRRORONLY', '1')
         self.d.setVar('BB_NO_NETWORK', True)
@@ -3863,7 +3863,7 @@ class GitTagVerificationTests(FetcherTest):
     @skipIfNoNetwork()
     def test_tag_rev_match5(self):
         # Test a url with SRCREV, rev= and tag= set works when using shallow clones
-        self.d.setVar('BB_GIT_SHALLOW', '1')
+        self.d.setVar('BB_GIT_SHALLOW', True)
         self.d.setVar('SRCREV', '5b4e20377eea8d428edf1aeb2187c18f82ca6757')
         fetcher = bb.fetch.Fetch(["git://git.openembedded.org/bitbake;branch=2.12;protocol=https;rev=5b4e20377eea8d428edf1aeb2187c18f82ca6757;tag=2.12.0"], self.d)
         fetcher.download()
@@ -3872,7 +3872,7 @@ class GitTagVerificationTests(FetcherTest):
     @skipIfNoNetwork()
     def test_tag_rev_match6(self):
         # Test a url with SRCREV, rev= and a mismatched tag= when using shallow clones
-        self.d.setVar('BB_GIT_SHALLOW', '1')
+        self.d.setVar('BB_GIT_SHALLOW', True)
         fetcher = bb.fetch.Fetch(["git://git.openembedded.org/bitbake;branch=2.12;protocol=https;rev=5b4e20377eea8d428edf1aeb2187c18f82ca6757;tag=2.8.0"], self.d)
         fetcher.download()
         with self.assertRaises(bb.fetch.FetchError):
@@ -4762,7 +4762,7 @@ class GitUnpackUpdateTest(FetcherTest):
         A subsequent call to unpack_update() must raise UnpackError and the message
         must mention 'shallow clone' so callers can distinguish this case.
         """
-        self.d.setVar('BB_GIT_SHALLOW', '1')
+        self.d.setVar('BB_GIT_SHALLOW', True)
         self.d.setVar('BB_GENERATE_SHALLOW_TARBALLS', True)
 
         # First fetch at initial revision
