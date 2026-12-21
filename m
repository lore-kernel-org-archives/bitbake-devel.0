Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.54115.1797871851017994457
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 08:50:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=NJghslhz;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ec860521d9so3784651f8f.3
        for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 08:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797871849; x=1798476649; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lA27TvAajyfIHtkDSVyfs7yWAtV4GyuuHAgIbPxXqEw=;
        b=NJghslhzHNTpwzydrfSdQtpEo7MTkCT3am69UXentWh+nVUobvazNIVlmHW2e5VBCO
         0um8GG3YP6FDmcFzYpFhvhl7+Uw0UFRbUZrbJQVDQ40jm//Hm1TP9NvHYrLxzUTUpm6Q
         19xEywFhfKPbsxr8zKrDhpHvrTSGhs3XFroug=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871849; x=1798476649;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lA27TvAajyfIHtkDSVyfs7yWAtV4GyuuHAgIbPxXqEw=;
        b=Y3a7yBg+3O7g4J4z1CIl3Rzpmssg+Zx2vB29Rbj6LFW/XZlqK3aJsr95YIyDrDk5fO
         n+FO9kGdn1iET8IQTHxvOzqb9oflV0izwOW8TXsnxLBAyvqsVwVJnXHNbes8SOf6qY6C
         ocasxhL0xA0B3uQR9XWXDYI8vVUHHQ5qC4ky7hzysywDCpGXc1z8Db8Zp1j7JNXbuMwr
         xmENrVXPZ3NjgrbBP60o14vThBpEzQMHPEh0t4LaL53I9/oDYUb9EiB8xMA53N2+eqpJ
         kAAgj9WKNZ30ixgypurxtaKLmOSw2sQxNe7NmSErhQaLruXVbXJhXXdQtsAYLh+IWE2o
         P1cA==
X-Gm-Message-State: AB4q+uGLUz8VVfoAF5yhCkkuy5xzy+O+RJ+s+uxywvN8plXyD0d/kGx5
	RayH5P04dLu7+TV2icCAw59lUQiOmw2wJsNxVjLwSfboJt4rX6QFtMTUID1rb9wLUhcpD0YIiKL
	POqjSnck=
X-Gm-Gg: AZFdTZcUU3+QsYckfcLv+sKDJwjkPXanqaDEmOMFdSIddHZwqtMembPezfGJQJ88rTF
	SpYauNFZ6QsSwN93yc/uJyT16Z07o47zjF/jCGuP7PN4x9O2EI4ap+/QQG28FXi9i+uJoB/zq+b
	Sh7WBqTaWii7m/Xyh4t5p2vwWxAYydE+r7xFndIZ6MmcojkvPT9PJ0xRNfwOIjYHjURdRhhGgGu
	YdT/KgBfEmqYg6HNK4ymaL2tnM9cxRedzyIno6CKYjtU4DxugExs/QuKKEEPnbq+ZqfaJuYsx4g
	5I5koKcOgn8ah8pTfh+BlCyQR6yAEvf0ratAPx3GFEiQFRu4ZPkk1dhW+D29Qfmnnox8HMkKP7E
	FcLorGsXtefl2/qtoUESZfIKTmn0XntQQekQyzzt3cFqrTyntkFGp8L6sUSLWIvZq81FHzOnbuV
	wM1VQlIhdnPRZFpHKQUEEAo8XB2bCoP+2gSPaVPeTNIu4JC0oa8j8kbWcHlsftfjTAEOMnRLB1q
	3BinrjhHfqr7P81T2tGoM2tueNQQnAdE89l+HbTH0TijoyS3URwM+8OHJG57JHhbqbquvaSARq5
	VlfiXxaG1VTOgTy8l5bG+HcPT+fQq0IhFwn8X96ftSzlWA9281jjZAD7vbdJrCBNdE22sv/gyHm
	uvg==
X-Received: by 2002:a05:6000:2c0e:b0:4ee:6878:e2ea with SMTP id ffacd0b85a97d-4eee1cc0c1cmr13905057f8f.31.1797871849144;
        Mon, 21 Dec 2026 08:50:49 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5f8e:b058:c86:3e2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm17002116f8f.22.2026.12.21.08.50.47
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:50:47 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH] tests/fetch: Convert BB_FETCH_PREMIRRORONLY to use boolean values
Date: Mon, 21 Dec 2026 16:50:46 +0000
Message-ID: <20261221165046.1264969-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 16:50:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20643
Content-Type: text/plain; charset="utf-8"

Boolean values are available, convert BB_FETCH_PREMIRRORONLY.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 lib/bb/tests/fetch.py | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
index 8e79c1892e4..1b77609955c 100644
--- a/lib/bb/tests/fetch.py
+++ b/lib/bb/tests/fetch.py
@@ -2541,7 +2541,7 @@ class GitShallowTest(FetcherTest):
         # using the original recipe URL and the premirror mapping
         self.d.setVar('BB_GIT_SHALLOW', True)
         self.d.setVar("DL_DIR", self.dldir)
-        self.d.setVar('BB_FETCH_PREMIRRORONLY', '1')
+        self.d.setVar('BB_FETCH_PREMIRRORONLY', True)
         self.d.setVar('BB_NO_NETWORK', True)
         self.d.setVar('BB_GENERATE_MIRROR_TARBALLS', False)
         self.d.setVar("PREMIRRORS", "git://.*/.* git://{0};protocol=file".format(premirror + "/git2/" + ud.host + ud.path.replace("/", ".")))
@@ -3289,7 +3289,7 @@ class NPMTest(FetcherTest):
 
         # Configure the premirror to be used
         self.d.setVar('PREMIRRORS', 'https?$://.*/.* file://%s/npm2' % mirrordir)
-        self.d.setVar('BB_FETCH_PREMIRRORONLY', '1')
+        self.d.setVar('BB_FETCH_PREMIRRORONLY', True)
 
         # Fetch again
         self.assertFalse(os.path.exists(ud.localpath))
@@ -3319,7 +3319,7 @@ class NPMTest(FetcherTest):
         mirrorfilename = os.path.join(mirrordir, os.path.basename(ud.localpath))
         os.replace(ud.localpath, mirrorfilename)
         self.d.setVar('PREMIRRORS', 'https?$://.*/.* file://%s' % mirrorfilename)
-        self.d.setVar('BB_FETCH_PREMIRRORONLY', '1')
+        self.d.setVar('BB_FETCH_PREMIRRORONLY', True)
         # Fetch again
         self.assertFalse(os.path.exists(ud.localpath))
         fetcher.download()
@@ -3728,7 +3728,7 @@ class NPMTest(FetcherTest):
         bb.utils.mkdirhier(mirrordir)
         os.replace(ud.localpath, os.path.join(mirrordir, os.path.basename(ud.localpath)))
         self.d.setVar('PREMIRRORS', 'https?$://.*/.* file://%s/' % mirrordir)
-        self.d.setVar('BB_FETCH_PREMIRRORONLY', '1')
+        self.d.setVar('BB_FETCH_PREMIRRORONLY', True)
         # Fetch again
         self.assertFalse(os.path.exists(ud.localpath))
         swfile = self.create_shrinkwrap_file({
@@ -3897,7 +3897,7 @@ class FetchPremirroronlyLocalTest(FetcherTest):
         self.reponame = "bitbake"
         self.gitdir = os.path.join(self.tempdir, "git", self.reponame)
         self.recipe_url = "git://git.fake.repo/bitbake;branch=master;protocol=https"
-        self.d.setVar("BB_FETCH_PREMIRRORONLY", "1")
+        self.d.setVar("BB_FETCH_PREMIRRORONLY", True)
         self.d.setVar("BB_NO_NETWORK", True)
         self.d.setVar("PREMIRRORS", self.recipe_url + " " + "file://{}".format(self.mirrordir) + " \n")
         self.mirrorname = "git2_git.fake.repo.bitbake.tar.gz"
@@ -3981,7 +3981,7 @@ class FetchPremirroronlyNetworkTest(FetcherTest):
         self.gitdir = os.path.join(self.tempdir, "git", "{}.git".format(self.reponame))
         self.giturl = "https://git.yoctoproject.org/fstests"
         self.recipe_url = "git://git.yoctoproject.org/fstests;protocol=https;branch=master"
-        self.d.setVar("BB_FETCH_PREMIRRORONLY", "1")
+        self.d.setVar("BB_FETCH_PREMIRRORONLY", True)
         self.d.setVar("BB_NO_NETWORK", False)
         self.d.setVar("PREMIRRORS", self.recipe_url + " " + "file://{}".format(self.mirrordir) + " \n")
 
@@ -4048,7 +4048,7 @@ class FetchPremirroronlyMercurialTest(FetcherTest):
     def test_premirror_mercurial(self):
         self.fetch_and_create_tarball()
         self.d.setVar("PREMIRRORS", self.recipe_url + " " + "file://{}".format(self.mirrordir) + " \n")
-        self.d.setVar("BB_FETCH_PREMIRRORONLY", "1")
+        self.d.setVar("BB_FETCH_PREMIRRORONLY", True)
         self.d.setVar("BB_NO_NETWORK", True)
         fetcher = bb.fetch.Fetch([self.recipe_url], self.d)
         fetcher.download()
@@ -4062,7 +4062,7 @@ class FetchPremirroronlyBrokenTarball(FetcherTest):
         self.reponame = "bitbake"
         self.gitdir = os.path.join(self.tempdir, "git", self.reponame)
         self.recipe_url = "git://git.fake.repo/bitbake;protocol=https;branch=master"
-        self.d.setVar("BB_FETCH_PREMIRRORONLY", "1")
+        self.d.setVar("BB_FETCH_PREMIRRORONLY", True)
         self.d.setVar("BB_NO_NETWORK", True)
         self.d.setVar("PREMIRRORS", self.recipe_url + " " + "file://{}".format(self.mirrordir) + " \n")
         self.mirrorname = "git2_git.fake.repo.bitbake.tar.gz"
