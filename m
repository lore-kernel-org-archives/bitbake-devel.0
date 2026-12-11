Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7877.1796979567431906594
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 00:59:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=cxSTZWdD;
 spf=pass (domain: gmail.com, ip: 209.85.208.49, mailfrom: moczulski@gmail.com)
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so504746a12.1
        for <bitbake-devel@lists.openembedded.org>; Fri, 11 Dec 2026 00:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979565; x=1797584365; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QaCrkowFhL4ey4WkcBh5gJ0kgPD0dnfSmSwbxsrekwQ=;
        b=cxSTZWdDYzLA2S6xf8vcBE06aZKpD3GO4amVbmgbPM/DliyugkRv/IIL6/swJcuKef
         szcr9uKabb75GT/l3ny2//ygEyWrrXmKKIQjJQLMnnIZtjkPaAwvtsDIzlkroPg5HHL/
         XtWVkgWMIpK29b6wvv5ZDKzpXQWCAbdrM9tVeSvh5QyYk4sL/JZuYiyXyIwCiaTuQRmt
         cTTvm/4gBdWzpcMYJW44DZkqugAAueUPsCx7Ac/cwcJYyenK6fpiNKhNrI1633XwL0a3
         /hydJBHwTEn5+1mqKYd8ir2sHqyXR5vUwFAfWbx5Za4nihg9lauCwkhq1QwYYd10gQxP
         8zag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979565; x=1797584365;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QaCrkowFhL4ey4WkcBh5gJ0kgPD0dnfSmSwbxsrekwQ=;
        b=M4RilNajm30V/1jOAqdis7/CWp43sFAQstzNZUkq/yb77/bAjLGt+dTIXAt1dWj+RD
         d7d0cw46V5n8IeVE8hQFxBZDbysIkoGnlX7nmcrO3cRpAJ4PRZCVDAebg5A5m1nZBFbc
         xVKtkH/O/qb7T2b4bHnKxjffjUWraew590Vv4/FH0r2qD2ofs8TpA+yQ5UNdfZcvnkVi
         3oUjHSGq5juasLOaH8DnGAwHVB7aiVQb668oEVFkPtw5pL2SLkx6/zPVQ0wPQ8v1iysQ
         qqtg5KtzIq2BZIKeniKICKfSma+2Fz5/DhEhNh1fbpWQeNHprYgpEdvvFH0ywwaxBJWe
         Nwvg==
X-Gm-Message-State: AB4q+uE3wdvoLVsJyto+O6KBkCYKvTaspm35ESQizT7+gxVeKAfc1S88
	zWZWeq10ch07m/p/HPi+zJJyZn/v1ggJ474DBAdEBpoOgbQFbjFYDdsrPdh1pA==
X-Gm-Gg: AZFdTZcxrQl7YPuMNM9C9GBNTwdnBN4a/pPcW9WOstJo4WGR+Li/roNQr8aPKkSrkmf
	PAE2jddO2TNGQI31LEQxEIO+3vh83EAcqXhk4XIffO4TytF2uy3jqkY6RGe9O3EKxo5j8UPyKGl
	NJjy4IDr59TVQLX9bOq/CxMN0d4qsEKm4y3nEwHzU84Wzp+FT+21lb5nVww68Tr1VCFbscnDLYJ
	MvqGsSbUSgWlyMDtOFPjHwu+A0qfoOrUAA0cUgoUdoSo/2Tt0ygpaMvQc9B33Gc3EJIbf2bjAyi
	W4p85i59nSuwJ7kohO+s5azKO1rZ8wk+ltCRHPXiPLdEHmIlNk5s54ooPuCTk3dXcDxJi46d71B
	vSTNc+Cn2kzv2XOsjtHfwko/zGTRHwESkot5issr4bl5LIaAC/64za1XmufOt0MvgyuMNAFXROE
	+LZFGgXIWYNT+czYVHH+mXMZ9+fqplR4EbqscEsO8RAJhZR2l15rKqW6CT+9yxbPHqNWwvZrWPw
	m4L6GHdiN79mSNj4DkU1jk5YnqYwwKnw8MMMDcVuzOATzzlTU5QrZ3YDbhUHMLNNph3Hg68aFPI
	0u/CiI9hO14jBXFQnsV9VKB66K539pg2pimegCggKB1VaYqCPsyLNdU6su1/+wE2T3Nfx+d29CM
	1InFHQC5wlQrWX9gjbaKYCvHdG3sfULz3IwDU21mVyHgU1VaI6whX/a8daRgU
X-Received: by 2002:a17:907:1b06:b0:c52:490d:70e0 with SMTP id a640c23a62f3a-c55d11aea68mr142014766b.37.1796979565273;
        Fri, 11 Dec 2026 00:59:25 -0800 (PST)
Return-Path: <moczulski@gmail.com>
Received: from omen (188.147.166.128.mobile.static.t-mobile.pl. [188.147.166.128])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc943fsm58209866b.79.2026.12.11.00.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:59:24 -0800 (PST)
From: Bartosz Moczulski <moczulski@gmail.com>
To: bitbake-devel@lists.openembedded.org
Cc: Bartosz Moczulski <moczulski@gmail.com>
Subject: [PATCH] fetch: Let gitsm submodules use premirrors with BB_FETCH_PREMIRRORONLY
Date: Fri, 11 Dec 2026 09:59:04 +0100
Message-ID: <20261211085905.74876-1-moczulski@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 11 Dec 2026 08:59:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20558
Content-Type: text/plain; charset="utf-8"

try_mirror_url() processes a premirror tarball with BB_NO_NETWORK forced
to "1" so that git can't fetch upstream. For gitsm:// this also fetches
the submodules, whose nested Fetch objects take the forced "1" as their
own setting and refuse even their premirror attempt. Every gitsm://
recipe then fails with an http(s):// premirror, even if it holds valid
mirror tarballs. Record the real setting next to the forced one and use
it for a nested fetch's premirror attempt; its upstream attempt stays
disabled. Tested with bitbake-selftest; without the fix the new tests
fail with:

  gitsm: submodule download failed: NetworkAccess Network access disabled
  through BB_NO_NETWORK (or set indirectly due to use of
  BB_FETCH_PREMIRRORONLY) but access requested with command
  /usr/bin/env wget ...

Fixes: 1b1321f2b60c ("bitbake: fetch: Fix BB_FETCH_PREMIRRORONLY for git mirror tarballs")
AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Bartosz Moczulski <moczulski@gmail.com>
---
 lib/bb/fetch/__init__.py |  9 ++++
 lib/bb/tests/fetch.py    | 90 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 99 insertions(+)

diff --git a/lib/bb/fetch/__init__.py b/lib/bb/fetch/__init__.py
index 6f5597190..e0fb87dc2 100644
--- a/lib/bb/fetch/__init__.py
+++ b/lib/bb/fetch/__init__.py
@@ -1105,6 +1105,10 @@ def try_mirror_url(fetch, origud, ud, ld, check = False):
 
         if bb.utils.to_boolean(ld.getVar("BB_FETCH_PREMIRRORONLY")):
             ld = ld.createCopy()
+            # Keep the real setting for fetches nested in the processing
+            # below, such as gitsm submodules (see Fetch.download())
+            ld.setVar("__BB_PREMIRRORONLY_NO_NETWORK",
+                      "1" if bb.utils.to_boolean(ld.getVar("BB_NO_NETWORK")) else "0")
             ld.setVar("BB_NO_NETWORK", "1")
 
         if origud.mirrortarballs and os.path.basename(ud.localpath) in origud.mirrortarballs and os.path.basename(ud.localpath) != os.path.basename(origud.localpath):
@@ -1935,6 +1939,11 @@ class Fetch(object):
 
         network = self.d.getVar("BB_NO_NETWORK")
         premirroronly = bb.utils.to_boolean(self.d.getVar("BB_FETCH_PREMIRRORONLY"))
+        outer_network = self.d.getVar("__BB_PREMIRRORONLY_NO_NETWORK")
+        if premirroronly and outer_network is not None:
+            # Nested in try_mirror_url(): try premirrors with the real
+            # setting, upstream stays disabled below
+            network = outer_network
 
         checksum_missing_messages = []
         for u in urls:
diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
index 6f30ade5b..faf30464a 100644
--- a/lib/bb/tests/fetch.py
+++ b/lib/bb/tests/fetch.py
@@ -4077,6 +4077,96 @@ class FetchPremirroronlyBrokenTarball(FetcherTest):
         output = "".join(logs.output)
         self.assertFalse(" not a git repository (or any parent up to mount point /)" in output)
 
+class FetchPremirroronlyGitsmHTTPTest(FetcherTest):
+    """Test BB_FETCH_PREMIRRORONLY for gitsm:// with an http:// premirror
+    holding mirror tarballs for 'outer' (in SRC_URI) and 'inner' (its
+    submodule).
+
+    try_mirror_url() processes outer's tarball with the network disabled, so
+    that git can't top it up from upstream. That processing fetches inner
+    with a nested Fetch, which must still reach the premirror (network
+    access too) while its upstream step stays disabled. BB_NO_NETWORK = "1"
+    set by the user still wins for the nested fetch. file:// premirrors
+    never check network access, hence the http:// one.
+    """
+
+    def setUp(self):
+        super(FetchPremirroronlyGitsmHTTPTest, self).setUp()
+        self.mirrordir = os.path.join(self.tempdir, "mirrors")
+        os.mkdir(self.mirrordir)
+        workdir = os.path.join(self.tempdir, "work")
+
+        innerdir = os.path.join(workdir, "inner")
+        os.makedirs(innerdir)
+        self.git_init(cwd=innerdir)
+        with open(os.path.join(innerdir, "inner-file"), "w") as f:
+            f.write("inner content\n")
+        self.git(["add", "inner-file"], cwd=innerdir)
+        self.git(["commit", "-m", "inner"], cwd=innerdir)
+
+        outerdir = os.path.join(workdir, "outer")
+        os.makedirs(outerdir)
+        self.git_init(cwd=outerdir)
+        self.git(["-c", "protocol.file.allow=always", "submodule", "add", innerdir, "inner"], cwd=outerdir)
+        # Point the submodule at a host that doesn't exist, so neither
+        # repository can come from anywhere but the premirror.
+        self.git(["config", "-f", ".gitmodules", "submodule.inner.url", "https://git.invalid/inner"], cwd=outerdir)
+        self.git(["add", ".gitmodules"], cwd=outerdir)
+        self.git(["commit", "-m", "outer"], cwd=outerdir)
+        self.srcrev = self.git(["rev-parse", "HEAD"], cwd=outerdir).strip()
+
+        # Mirror tarballs, laid out as bitbake's own build_mirror_data() does.
+        for src, name in ((outerdir, "git2_git.invalid.outer.tar.gz"),
+                          (innerdir, "git2_git.invalid.inner.tar.gz")):
+            bare = os.path.join(workdir, name + ".git")
+            self.git(["clone", "--bare", "--mirror", src, bare], cwd=workdir)
+            bb.process.run(["tar", "-czf", os.path.join(self.mirrordir, name), "."], cwd=bare)
+
+        self.server = HTTPService(self.mirrordir, host="127.0.0.1")
+        self.server.start()
+        self.d.setVar("PREMIRRORS", "gitsm://.*/.* http://127.0.0.1:%s/" % self.server.port)
+        self.d.setVar("BB_FETCH_PREMIRRORONLY", "1")
+        self.d.setVar("SRCREV", self.srcrev)
+        self.recipe_url = "gitsm://git.invalid/outer;protocol=https;branch=master"
+
+    def tearDown(self):
+        self.server.stop()
+        super(FetchPremirroronlyGitsmHTTPTest, self).tearDown()
+
+    def test_submodules_from_premirror(self):
+        """Test that inner comes from the premirror along with outer."""
+        self.d.setVar("BB_NO_NETWORK", "0")
+        fetcher = bb.fetch.Fetch([self.recipe_url], self.d)
+        fetcher.download()
+        fetcher.unpack(self.unpackdir)
+        self.assertTrue(os.path.exists(os.path.join(self.unpackdir, "git", "inner", "inner-file")))
+
+    def test_no_network_still_wins(self):
+        """Test that BB_NO_NETWORK = "1" keeps inner's http:// premirror out
+        of reach. Outer comes from a file:// premirror, so the fetch gets as
+        far as the nested fetch of inner.
+        """
+        self.d.setVar("BB_NO_NETWORK", "1")
+        self.d.setVar("PREMIRRORS",
+                      "gitsm://git.invalid/outer.* file://%s \n" % self.mirrordir +
+                      "gitsm://.*/.* http://127.0.0.1:%s/" % self.server.port)
+        fetcher = bb.fetch.Fetch([self.recipe_url], self.d)
+        with self.assertRaises(bb.fetch.NetworkAccess):
+            fetcher.download()
+        # Outer did come through: it was the fetch of inner that was refused.
+        self.assertTrue(os.path.isdir(os.path.join(self.dldir, "git2", "git.invalid.outer")))
+
+    def test_submodule_missing_from_premirror(self):
+        """Test that inner's upstream stays disabled if its tarball is missing."""
+        os.remove(os.path.join(self.mirrordir, "git2_git.invalid.inner.tar.gz"))
+        self.d.setVar("BB_NO_NETWORK", "0")
+        fetcher = bb.fetch.Fetch([self.recipe_url], self.d)
+        with self.assertRaises(bb.fetch.NetworkAccess) as cm:
+            fetcher.download()
+        # Refused at the upstream clone, not at the premirror's wget
+        self.assertIn("https://git.invalid/inner", str(cm.exception))
+        self.assertNotIn("wget", str(cm.exception))
+
 class GoModTest(FetcherTest):
 
     @skipIfNoNetwork()
