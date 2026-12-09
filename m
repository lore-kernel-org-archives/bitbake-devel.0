Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9739.1796859835794123371
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 15:43:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=hZHSq/N3;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.43, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso491275e9.0
        for <bitbake-devel@lists.openembedded.org>; Wed, 09 Dec 2026 15:43:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796859834; x=1797464634; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2nWE2cs7u4dtqUIxZJt5Mu/6EAcESzIbKqdxbWD8yx4=;
        b=hZHSq/N30XXlPsZbF/BLTaB1bFe/uzQ1f05KSRx/w1PPQsFG0RIErmCwpTazuG0ZnZ
         cmGo6JDYXML/rQSibDz/JolcWjGLFM8jAidg0GJeD2YZ08hKxsp8pQ5nJQlwbtPAfO4I
         JnSEHfka1o6dfAgXHW+m2jejzhwK+/+EIHRew=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859834; x=1797464634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2nWE2cs7u4dtqUIxZJt5Mu/6EAcESzIbKqdxbWD8yx4=;
        b=TY+Z/TXAEt8ytvoWQJwtxFKFZnr8sd2AG+B7KAvV6COilz0UPilN9wBfEOQLBSo/1l
         w4Dl4fVN2tXLAL4wRAJkWQ8J6H/26Qu0TVgTZKzMpfEOw3+JjiZAONUbiKprMlVCivTe
         viF8PQV6ulF07VZcYI3NGXGPu1r5cvWWgds/QwDupq4e1P4b9iVoydYKBipW5nnqgYN+
         mklWVAck5q3tNqvSULre6X3ZC8CTziHZ50rgaW9nGJOmP0QKfRzUyU61uwVswuaj2VW/
         +2Wfh8n2Ze97/TB5dFO1O1Anci75moTCBNZfQqzuUwAF7XElanDakky6SEqQwKuOCMZ0
         Q/5w==
X-Gm-Message-State: APuU4Z8fMx6t34krLuUm2MdD0X/gDR55IRpQwHNCqEElEmGSu0icgiQm
	A/5CmlSqq2Z3+gVBc6EHDzPcu9q+ZmY8P8xcUW1uhZvIw9hqm93mxtsmmZoh+9PTiI/gXHJvi8j
	t1ApDwtQ=
X-Gm-Gg: AZFdTZdcwA6qRvvhrjy1HuxXx0UPpvNkx0vIIqaNgDpeqSv7Krqt5+TlIuaX/JiMbRG
	pOQ1EDZEamG5BR6mKx6vKarXIsYFCnVyTnnfsRFUZsJVRsCnipa14ubWpPt9LKHiziakqVUbQfo
	gA95/T8khCqiiwYCk09BMbBejw/QoK+k6zSer5KgVTDJfZGfXIRH6yqrKyq7TQKK6kFfpsql3C5
	r0FRpybU/GhY7thZTJn0H1XsyKdO63Rd9d9gLtk9HP7qNTO2KguXgXPXvFGsELkyI61QUJH8B3v
	l75aIomMzJZjL2t9ehtRSFyIeYqJDagpdxdgi5EEwYtVCUNrPt/hIVM2lFEwlr6P3/BhF4Ih/EB
	IQnORZ86HN8aYpZ2bf5mCmwDKr0EfrqqFnC4X9H4SkJXyiJmJYh8s4ruiPnsEgAUjkYUX3Zt1gt
	60EUa+FSgjYCHPXA+YM4TVzPvgFHm6YbWKuwQA5mmNRbC4LImOCFm+9cxhRuGVRiRctoGX7svNo
	IV8W9KsEg+maqNK3pWiMOJE27VvJ8L1P46Sc5YkzQ6hvYQ6pPIXbwzljZf+wTrHAcYV7ejjRZ6Z
	t6JkIjX8QnOIT+v0wmq8tqeNR0lGwkSj+uAYbjgO6zJhj+OJZyWzxA==
X-Received: by 2002:a05:600c:c171:b0:4bb:69b2:d3df with SMTP id 5b1f17b1804b1-4bc0ed481bfmr80576225e9.25.1796859834248;
        Wed, 09 Dec 2026 15:43:54 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:0:fb9e:1a0a:403d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a975066sm14554345e9.1.2026.12.09.15.43.50
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 15:43:50 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 4/6] fetch: Use getBool() for BB_GENERATE_MIRROR_TARBALLS/SHALLOW_TARBALLS
Date: Wed,  9 Dec 2026 23:43:40 +0000
Message-ID: <20261209234342.1546612-4-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209234342.1546612-1-richard.purdie@linuxfoundation.org>
References: <20261209234342.1546612-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 09 Dec 2026 23:43:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20552
Content-Type: text/plain; charset="utf-8"

The git fetcher compared these against "0" and hg against "1", so the
booleans getVar() now returns for "True"/"False" were misread (False
!= "0" enabled tarball generation). Read them with d.getBool(), keeping
the shallow setting defaulting to the mirror one, and update the tests
and documentation to set True/False.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../bitbake-user-manual-ref-variables.rst     |  8 ++++----
 lib/bb/fetch/git.py                           |  6 +++---
 lib/bb/fetch/hg.py                            |  4 ++--
 lib/bb/tests/fetch.py                         | 20 +++++++++----------
 4 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
index d05c901f45d..e2cf5cd57a2 100644
--- a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
+++ b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
@@ -335,10 +335,10 @@ overview of their function and contents.
       For performance reasons, creating and placing tarballs of the Git
       repositories is not the default action by BitBake. ::
 
-         BB_GENERATE_MIRROR_TARBALLS = "1"
+         BB_GENERATE_MIRROR_TARBALLS = True
 
    :term:`BB_GENERATE_SHALLOW_TARBALLS`
-      Setting this variable to "1" when :term:`BB_GIT_SHALLOW` is also set to
+      Setting this variable to True when :term:`BB_GIT_SHALLOW` is also set to
       "1" causes bitbake to generate shallow mirror tarballs when fetching git
       repositories. The number of commits included in the shallow mirror
       tarballs is controlled by :term:`BB_GIT_SHALLOW_DEPTH`.
@@ -400,7 +400,7 @@ overview of their function and contents.
 
          # This defaults to enabled if both BB_GIT_SHALLOW and
          # BB_GENERATE_MIRROR_TARBALLS are enabled
-         BB_GENERATE_SHALLOW_TARBALLS ?= "1"
+         BB_GENERATE_SHALLOW_TARBALLS ?= True
 
    :term:`BB_GIT_SHALLOW_DEPTH`
       When used with :term:`BB_GENERATE_SHALLOW_TARBALLS`, this variable sets
@@ -1418,7 +1418,7 @@ overview of their function and contents.
       In the above example, the fetcher will try to find a mirror tarball in the
       ``/mirrors/openembedded`` directory. The name of this tarball should follow
       the name of the tarball created by BitBake (for Git repositories,
-      the :term:`BB_GENERATE_MIRROR_TARBALLS` variable must be set to "1" to
+      the :term:`BB_GENERATE_MIRROR_TARBALLS` variable must be set to True to
       generate them).
 
       If we take ``git://git.openembedded.org/project/repo.git`` as an example,
diff --git a/lib/bb/fetch/git.py b/lib/bb/fetch/git.py
index 75ce1eda026..5a8f9afe1dc 100644
--- a/lib/bb/fetch/git.py
+++ b/lib/bb/fetch/git.py
@@ -251,9 +251,9 @@ class Git(FetchMethod):
 
         ud.basecmd = shlex.split(ud.basecmd)
 
-        write_tarballs = d.getVar("BB_GENERATE_MIRROR_TARBALLS") or "0"
-        ud.write_tarballs = write_tarballs != "0" or ud.rebaseable
-        ud.write_shallow_tarballs = (d.getVar("BB_GENERATE_SHALLOW_TARBALLS") or write_tarballs) != "0"
+        write_tarballs = d.getBool("BB_GENERATE_MIRROR_TARBALLS")
+        ud.write_tarballs = write_tarballs or ud.rebaseable
+        ud.write_shallow_tarballs = d.getBool("BB_GENERATE_SHALLOW_TARBALLS", default=write_tarballs)
 
         ud.setup_revisions(d)
 
diff --git a/lib/bb/fetch/hg.py b/lib/bb/fetch/hg.py
index 9813b0eddff..6679c246007 100644
--- a/lib/bb/fetch/hg.py
+++ b/lib/bb/fetch/hg.py
@@ -73,7 +73,7 @@ class Hg(FetchMethod):
         elif not ud.revision:
             ud.revision = self.latest_revision(ud, d)
 
-        ud.write_tarballs = d.getVar("BB_GENERATE_MIRROR_TARBALLS")
+        ud.write_tarballs = d.getBool("BB_GENERATE_MIRROR_TARBALLS")
 
     def need_update(self, ud, d):
         revTag = ud.parm.get('rev', 'tip')
@@ -218,7 +218,7 @@ class Hg(FetchMethod):
 
     def build_mirror_data(self, ud, d):
         # Generate a mirror tarball if needed
-        if ud.write_tarballs == "1" and not os.path.exists(ud.fullmirror):
+        if ud.write_tarballs and not os.path.exists(ud.fullmirror):
             # it's possible that this symlink points to read-only filesystem with PREMIRROR
             if os.path.islink(ud.fullmirror):
                 os.unlink(ud.fullmirror)
diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
index 6f30ade5b94..5338c7a303e 100644
--- a/lib/bb/tests/fetch.py
+++ b/lib/bb/tests/fetch.py
@@ -636,7 +636,7 @@ class TarballNamingTest(FetcherTest):
         self.mirror_url = "git://git.openembedded.org/bitbake-contrib.git;protocol=https;branch=master"
         self.mirror_tarball = "git2_git.openembedded.org.bitbake-contrib.git.tar.gz"
 
-        self.d.setVar('BB_GENERATE_MIRROR_TARBALLS', '1')
+        self.d.setVar('BB_GENERATE_MIRROR_TARBALLS', True)
         self.d.setVar('SRCREV', '82ea737a0b42a8b53e11c9cde141e9e9c0bd8c40')
 
     def setup_mirror_rewrite(self):
@@ -671,7 +671,7 @@ class GitShallowTarballNamingTest(FetcherTest):
         self.mirror_tarball = "gitshallow_git.openembedded.org.bitbake-contrib.git_82ea737-1_master.tar.gz"
 
         self.d.setVar('BB_GIT_SHALLOW', '1')
-        self.d.setVar('BB_GENERATE_SHALLOW_TARBALLS', '1')
+        self.d.setVar('BB_GENERATE_SHALLOW_TARBALLS', True)
         self.d.setVar('SRCREV', '82ea737a0b42a8b53e11c9cde141e9e9c0bd8c40')
 
     def setup_mirror_rewrite(self):
@@ -703,7 +703,7 @@ class CleanTarballTest(FetcherTest):
         self.recipe_url = "git://git.openembedded.org/bitbake;protocol=https;branch=master"
         self.recipe_tarball = "git2_git.openembedded.org.bitbake.tar.gz"
 
-        self.d.setVar('BB_GENERATE_MIRROR_TARBALLS', '1')
+        self.d.setVar('BB_GENERATE_MIRROR_TARBALLS', True)
         self.d.setVar('SRCREV', '82ea737a0b42a8b53e11c9cde141e9e9c0bd8c40')
 
     @skipIfNoNetwork()
@@ -1143,7 +1143,7 @@ class FetcherNetworkTest(FetcherTest):
                                 cwd=os.path.join(self.unpackdir, 'git')).strip()
             self.assertEqual(revision, "270a05b0b4ba0959fe0624d2a4885d7b70426da5")
 
-        self.d.setVar("BB_GENERATE_MIRROR_TARBALLS", "1")
+        self.d.setVar("BB_GENERATE_MIRROR_TARBALLS", True)
         self.d.setVar("SRCREV", "270a05b0b4ba0959fe0624d2a4885d7b70426da5")
         fetcher = bb.fetch.Fetch([url1], self.d)
         fetcher.download()
@@ -2013,8 +2013,8 @@ class GitShallowTest(FetcherTest):
         self.d.setVar('AUTOREV', '${@bb.fetch.get_autorev(d)}')
 
         self.d.setVar('BB_GIT_SHALLOW', '1')
-        self.d.setVar('BB_GENERATE_MIRROR_TARBALLS', '0')
-        self.d.setVar('BB_GENERATE_SHALLOW_TARBALLS', '1')
+        self.d.setVar('BB_GENERATE_MIRROR_TARBALLS', False)
+        self.d.setVar('BB_GENERATE_SHALLOW_TARBALLS', True)
         self.d.setVar("__BBSRCREV_SEEN", "1")
 
     def assertRefs(self, expected_refs, cwd=None):
@@ -2543,7 +2543,7 @@ class GitShallowTest(FetcherTest):
         self.d.setVar("DL_DIR", self.dldir)
         self.d.setVar('BB_FETCH_PREMIRRORONLY', '1')
         self.d.setVar('BB_NO_NETWORK', '1')
-        self.d.setVar('BB_GENERATE_MIRROR_TARBALLS', '0')
+        self.d.setVar('BB_GENERATE_MIRROR_TARBALLS', False)
         self.d.setVar("PREMIRRORS", "git://.*/.* git://{0};protocol=file".format(premirror + "/git2/" + ud.host + ud.path.replace("/", ".")))
         fetcher = self.fetch_and_unpack(url)
 
@@ -4033,14 +4033,14 @@ class FetchPremirroronlyMercurialTest(FetcherTest):
         """
         Ask bitbake to download repo and prepare mirror tarball for us
         """
-        self.d.setVar("BB_GENERATE_MIRROR_TARBALLS", "1")
+        self.d.setVar("BB_GENERATE_MIRROR_TARBALLS", True)
         fetcher = bb.fetch.Fetch([self.recipe_url], self.d)
         fetcher.download()
         mirrorfile = os.path.join(self.d.getVar("DL_DIR"), self.mirrorname)
         self.assertTrue(os.path.exists(mirrorfile), "Mirror tarball {} has not been created".format(mirrorfile))
         ## moving tarball to mirror directory
         os.rename(mirrorfile, os.path.join(self.mirrordir, self.mirrorname))
-        self.d.setVar("BB_GENERATE_MIRROR_TARBALLS", "0")
+        self.d.setVar("BB_GENERATE_MIRROR_TARBALLS", False)
 
 
     @skipIfNoNetwork()
@@ -4763,7 +4763,7 @@ class GitUnpackUpdateTest(FetcherTest):
         must mention 'shallow clone' so callers can distinguish this case.
         """
         self.d.setVar('BB_GIT_SHALLOW', '1')
-        self.d.setVar('BB_GENERATE_SHALLOW_TARBALLS', '1')
+        self.d.setVar('BB_GENERATE_SHALLOW_TARBALLS', True)
 
         # First fetch at initial revision
         fetcher = bb.fetch.Fetch([self.d.getVar('SRC_URI')], self.d)
