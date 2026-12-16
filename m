Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8828.1797422308028273241
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 03:58:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=MccioPVY;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.54, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so16303165e9.2
        for <bitbake-devel@lists.openembedded.org>; Wed, 16 Dec 2026 03:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797422306; x=1798027106; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=16QdUe07vx6qy109wHFyuFKP9vvvzKKzmT+NFvTpXaE=;
        b=MccioPVYIxJ/TPHbYXHyRbiGrsjCIt80EHuuVMlteLGPCnTOvbFEAcgC2qY+RPXYFN
         T7X1cQ77rmoVwebDU3G141O3whk/64zJzA0p3kAZuRqXGapG9GZZBu82vYGZkHbYOVkI
         8W52Lit+xmSWAp3DaSP+ekIC0nh6nnuwI7gJc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422306; x=1798027106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=16QdUe07vx6qy109wHFyuFKP9vvvzKKzmT+NFvTpXaE=;
        b=mwR1+Q4Sx6LMYr9wLtNiCo7lZ28bfE7x2bu9tkdD5+F5w3tZ2PmABckHrNqzHwkP3I
         5YftxrqurlqqLedhv5er8EmAexTT5tp1y8LKxxGVTVI4VrYXyicMtL26Thm4dg1Ol/94
         GFz/AudKRATXPMuSshIol2XjXJConu0iWe03gbL9TuzyAklaQDLTNQRUqACjinqtinHn
         buprQvhf7r1I0l/e1ODQV+dnQV6YeOHjziIDoztF4L0NxkzSGDZJmr1TWJT9r9kdFqrN
         PDZDJ14TMrhzSUVjsTFo8FpTJT+06oax9BxGaz1MEdRtUvetM8nKr0klBFRHAmUxU4/X
         xTfg==
X-Gm-Message-State: AB4q+uEsQ0mYD5l2zdQZxSYr5Sp/rwvdan7rTo2audn7oYCiWu6N9o1Q
	a0gjtXwpc/KZ2zBjzg63TIeafe5LX0FIszX14J+9W5yxgYrgbWI15jZhiAwSGRhyi51q5VwBJGo
	eWeYr6Wk=
X-Gm-Gg: AZFdTZcYvzNivuRIchCdgFF5obtUUKMC291IxKPx6B+/E5j173IKmojp1kfnh9mTsbS
	nvASUiNAJpbQsCE84qFObq14SYRSBsWSG9ZVtfds1hOmsi8xvqRGFlRqNm9X2QtaNJSURgVTdzC
	popZBer2rvm/4GplySDYqr6KV3DDKCyBq3kmGrQFzbvZCSZMLl8CHFLkq3VyoJnImYz7NdAF072
	+jTxKpsOz5XNqxDL+eWI1yUro5tpeKdV7LcclDxCMx3n5gI/vRWjmyVqlc7EN7kXModLfMaigdi
	RVNmUlQkqTNoWo3Vt1X7tBF1E1r2B/q0ihsdIlLYWRdKAv4w+FLi6sx0SLpd6xZ4lDzSJ0tQnVK
	i8tUZvcs11Y25cLbXXRod1to7yKZMRL0Z7EWUUgIvLnnlKrOgpcMuXbhO8ffcdzmycuk+kQYWww
	vnimp8/ccyCwvh0WVuba04jKreC/EzojVe2evJvr5JYfyokwCabefxXyTgMolEsXClY8VBZdWSC
	QFT/FoSMg8CFG0qetHhAGBIoYaWqut/uXYRUv+eNC2pNXbCYsj8JcAQhFgzUNxSoq027JUPHwwE
	YHpeCxq8MHydvAD1hibb8DGbhde0Bqu5BOnZe/HAQKDxNURWcdhI6ujTGI5R86uX
X-Received: by 2002:a05:600c:4e12:b0:4bc:39f8:eaec with SMTP id 5b1f17b1804b1-4bd936bc2f9mr39904455e9.15.1797422306405;
        Wed, 16 Dec 2026 03:58:26 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5e11:811e:ed6a:deef])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm5225055f8f.35.2026.12.16.03.58.25
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:58:25 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 3/3] fetch: Use booleans for BB_NO_NETWORK
Date: Wed, 16 Dec 2026 11:58:22 +0000
Message-ID: <20261216115822.1130911-3-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216115822.1130911-1-richard.purdie@linuxfoundation.org>
References: <20261216115822.1130911-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 16 Dec 2026 11:58:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20595
Content-Type: text/plain; charset="utf-8"

BB_NO_NETWORK is read with bb.utils.to_boolean(), so set it to True
rather than "1" in the fetcher and to True or False in the tests, and
document True/False as its values.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../bitbake-user-manual-ref-variables.rst     |  8 +++---
 lib/bb/fetch/__init__.py                      |  4 +--
 lib/bb/fetch/git.py                           |  2 +-
 lib/bb/tests/fetch.py                         | 26 +++++++++----------
 4 files changed, 20 insertions(+), 20 deletions(-)

diff --git a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
index 5ff49bd63f7..6d97e0319f4 100644
--- a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
+++ b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
@@ -67,7 +67,7 @@ overview of their function and contents.
 
       -  This host list is only used if
          :term:`BB_NO_NETWORK` is either not set or
-         set to "0".
+         set to False.
 
       -  Limited support for the "``*``" wildcard character for matching
          against the beginning of host names exists. For example, the
@@ -573,9 +573,9 @@ overview of their function and contents.
       additional information.
 
    :term:`BB_NO_NETWORK`
-      Disables network access in the BitBake fetcher modules. With this
-      access disabled, any command that attempts to access the network
-      becomes an error.
+      Disables network access in the BitBake fetcher modules when set to
+      True. With this access disabled, any command that attempts to access
+      the network becomes an error.
 
       Disabling network access is useful for testing source mirrors,
       running builds when not connected to the Internet, and when operating
diff --git a/lib/bb/fetch/__init__.py b/lib/bb/fetch/__init__.py
index 6f559719004..a4998ddb730 100644
--- a/lib/bb/fetch/__init__.py
+++ b/lib/bb/fetch/__init__.py
@@ -1105,7 +1105,7 @@ def try_mirror_url(fetch, origud, ud, ld, check = False):
 
         if bb.utils.to_boolean(ld.getVar("BB_FETCH_PREMIRRORONLY")):
             ld = ld.createCopy()
-            ld.setVar("BB_NO_NETWORK", "1")
+            ld.setVar("BB_NO_NETWORK", True)
 
         if origud.mirrortarballs and os.path.basename(ud.localpath) in origud.mirrortarballs and os.path.basename(ud.localpath) != os.path.basename(origud.localpath):
             # Create donestamp in old format to avoid triggering a re-download
@@ -1959,7 +1959,7 @@ class Fetch(object):
                 if premirroronly:
                     # Only disable the network in a copy
                     d = bb.data.createCopy(self.d)
-                    d.setVar("BB_NO_NETWORK", "1")
+                    d.setVar("BB_NO_NETWORK", True)
 
                 firsterr = None
                 verified_stamp = False
diff --git a/lib/bb/fetch/git.py b/lib/bb/fetch/git.py
index 5a8f9afe1dc..da2f7d8c14b 100644
--- a/lib/bb/fetch/git.py
+++ b/lib/bb/fetch/git.py
@@ -365,7 +365,7 @@ class Git(FetchMethod):
         # is not possible
         if bb.utils.to_boolean(d.getVar("BB_FETCH_PREMIRRORONLY")):
             return True
-        # If the url is not in trusted network, that is, BB_NO_NETWORK is set to 0
+        # If the url is not in trusted network, that is, BB_NO_NETWORK is set to False
         # and BB_ALLOWED_NETWORKS does not contain the host that ud.url uses, then
         # we need to try premirrors first as using upstream is destined to fail.
         if not trusted_network(d, ud.url):
diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
index 5338c7a303e..17a8c41e96b 100644
--- a/lib/bb/tests/fetch.py
+++ b/lib/bb/tests/fetch.py
@@ -963,7 +963,7 @@ class FetcherNoNetworkTest(FetcherTest):
     def setUp(self):
         super().setUp()
         # all test cases are based on not having network
-        self.d.setVar("BB_NO_NETWORK", "1")
+        self.d.setVar("BB_NO_NETWORK", True)
 
     def test_missing(self):
         string = "this is a test file\n".encode("utf-8")
@@ -1069,7 +1069,7 @@ class FetcherNetworkTest(FetcherTest):
         fetcher.download()
         self.assertEqual(os.path.getsize(self.dldir + "/bitbake-1.0.tar.gz"), 57749)
         self.assertEqual(os.path.getsize(self.dldir + "/bitbake-1.1.tar.gz"), 57892)
-        self.d.setVar("BB_NO_NETWORK", "1")
+        self.d.setVar("BB_NO_NETWORK", True)
         fetcher = bb.fetch.Fetch(["https://downloads.yoctoproject.org/releases/bitbake/bitbake-1.0.tar.gz", "https://downloads.yoctoproject.org/releases/bitbake/bitbake-1.1.tar.gz"], self.d)
         fetcher.download()
         fetcher.unpack(self.unpackdir)
@@ -1151,7 +1151,7 @@ class FetcherNetworkTest(FetcherTest):
         # Wipe out the dldir clone and the unpacked source, turn off the network and check mirror tarball works
         bb.utils.prunedir(self.dldir + "/git2/")
         bb.utils.prunedir(self.unpackdir)
-        self.d.setVar("BB_NO_NETWORK", "1")
+        self.d.setVar("BB_NO_NETWORK", True)
         fetcher = bb.fetch.Fetch([url2], self.d)
         fetcher.download()
         checkrevision(self, fetcher)
@@ -2542,7 +2542,7 @@ class GitShallowTest(FetcherTest):
         self.d.setVar('BB_GIT_SHALLOW', '1')
         self.d.setVar("DL_DIR", self.dldir)
         self.d.setVar('BB_FETCH_PREMIRRORONLY', '1')
-        self.d.setVar('BB_NO_NETWORK', '1')
+        self.d.setVar('BB_NO_NETWORK', True)
         self.d.setVar('BB_GENERATE_MIRROR_TARBALLS', False)
         self.d.setVar("PREMIRRORS", "git://.*/.* git://{0};protocol=file".format(premirror + "/git2/" + ud.host + ud.path.replace("/", ".")))
         fetcher = self.fetch_and_unpack(url)
@@ -3372,7 +3372,7 @@ class NPMTest(FetcherTest):
         urls = ['npm://registry.npmjs.org;package=@savoirfairelinux/node-server-example;version=1.0.0'
                 ';sha512sum=f2dd7d88cb9a129fbb97eb87a8b5103bab24f783420fd7587f8000a355a12bf7'
                 '83f1263230afc588123958b73e36bb241f63eaf08119aac5aa2a870bc4de9223']
-        self.d.setVar('BB_NO_NETWORK', '1')
+        self.d.setVar('BB_NO_NETWORK', True)
         fetcher = bb.fetch.Fetch(urls, self.d)
         with self.assertRaises(bb.fetch.NetworkAccess):
             fetcher.download()
@@ -3387,7 +3387,7 @@ class NPMTest(FetcherTest):
         fetcher = bb.fetch.Fetch(urls, self.d)
         fetcher.download()
         # Disable network access
-        self.d.setVar('BB_NO_NETWORK', '1')
+        self.d.setVar('BB_NO_NETWORK', True)
         # Fetch again
         fetcher.download()
         fetcher.unpack(self.unpackdir)
@@ -3626,7 +3626,7 @@ class NPMTest(FetcherTest):
                 }
             }
         })
-        self.d.setVar('BB_NO_NETWORK', '1')
+        self.d.setVar('BB_NO_NETWORK', True)
         fetcher = bb.fetch.Fetch(['npmsw://' + swfile], self.d)
         with self.assertRaises(bb.fetch.NetworkAccess):
             fetcher.download()
@@ -3638,7 +3638,7 @@ class NPMTest(FetcherTest):
         fetcher = bb.fetch.Fetch(['npm://registry.npmjs.org;package=array-flatten;version=1.1.1;sha1sum=9a5f699051b1e7073328f2a008968b64ea2955d2'], self.d)
         fetcher.download()
         # Disable network access
-        self.d.setVar('BB_NO_NETWORK', '1')
+        self.d.setVar('BB_NO_NETWORK', True)
         # Fetch again
         swfile = self.create_shrinkwrap_file({
             'packages': {
@@ -3669,7 +3669,7 @@ class NPMTest(FetcherTest):
         fetcher = bb.fetch.Fetch(['npmsw://' + swfile], self.d)
         fetcher.download()
         # Disable network access
-        self.d.setVar('BB_NO_NETWORK', '1')
+        self.d.setVar('BB_NO_NETWORK', True)
         # Fetch again with npm
         fetcher = bb.fetch.Fetch(['npm://registry.npmjs.org;package=array-flatten;version=1.1.1;sha1sum=9a5f699051b1e7073328f2a008968b64ea2955d2'], self.d)
         fetcher.download()
@@ -3898,7 +3898,7 @@ class FetchPremirroronlyLocalTest(FetcherTest):
         self.gitdir = os.path.join(self.tempdir, "git", self.reponame)
         self.recipe_url = "git://git.fake.repo/bitbake;branch=master;protocol=https"
         self.d.setVar("BB_FETCH_PREMIRRORONLY", "1")
-        self.d.setVar("BB_NO_NETWORK", "1")
+        self.d.setVar("BB_NO_NETWORK", True)
         self.d.setVar("PREMIRRORS", self.recipe_url + " " + "file://{}".format(self.mirrordir) + " \n")
         self.mirrorname = "git2_git.fake.repo.bitbake.tar.gz"
         self.mirrorfile = os.path.join(self.mirrordir, self.mirrorname)
@@ -3982,7 +3982,7 @@ class FetchPremirroronlyNetworkTest(FetcherTest):
         self.giturl = "https://git.yoctoproject.org/fstests"
         self.recipe_url = "git://git.yoctoproject.org/fstests;protocol=https;branch=master"
         self.d.setVar("BB_FETCH_PREMIRRORONLY", "1")
-        self.d.setVar("BB_NO_NETWORK", "0")
+        self.d.setVar("BB_NO_NETWORK", False)
         self.d.setVar("PREMIRRORS", self.recipe_url + " " + "file://{}".format(self.mirrordir) + " \n")
 
     def make_git_repo(self):
@@ -4049,7 +4049,7 @@ class FetchPremirroronlyMercurialTest(FetcherTest):
         self.fetch_and_create_tarball()
         self.d.setVar("PREMIRRORS", self.recipe_url + " " + "file://{}".format(self.mirrordir) + " \n")
         self.d.setVar("BB_FETCH_PREMIRRORONLY", "1")
-        self.d.setVar("BB_NO_NETWORK", "1")
+        self.d.setVar("BB_NO_NETWORK", True)
         fetcher = bb.fetch.Fetch([self.recipe_url], self.d)
         fetcher.download()
 
@@ -4063,7 +4063,7 @@ class FetchPremirroronlyBrokenTarball(FetcherTest):
         self.gitdir = os.path.join(self.tempdir, "git", self.reponame)
         self.recipe_url = "git://git.fake.repo/bitbake;protocol=https;branch=master"
         self.d.setVar("BB_FETCH_PREMIRRORONLY", "1")
-        self.d.setVar("BB_NO_NETWORK", "1")
+        self.d.setVar("BB_NO_NETWORK", True)
         self.d.setVar("PREMIRRORS", self.recipe_url + " " + "file://{}".format(self.mirrordir) + " \n")
         self.mirrorname = "git2_git.fake.repo.bitbake.tar.gz"
         with open(os.path.join(self.mirrordir, self.mirrorname), 'w') as targz:
