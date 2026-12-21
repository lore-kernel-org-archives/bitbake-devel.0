Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.50672.1797863111110307379
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:25:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qAq4tiwM;
 spf=pass (domain: gmail.com, ip: 209.85.128.42, mailfrom: tiago.mlb.vasconcelos@gmail.com)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so5845695e9.2
        for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797863109; x=1798467909; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=igsM7tmKfd+FG2mx6cMwkAANcvrml3BOoGfxUYTkwqo=;
        b=qAq4tiwMnFDSGufzv5E0UBf5Sxp0PzP33l8ZRhxGk/zd5WEmypJ15s3yIIXS9EEmTF
         GLGhBchvq+20J0UmlG+0pHr6+yyhB4WvkKISMjo1kEZudBkQn2Wil28xmd2sEpm89HME
         j4GFxH3owMGDUws4QGTDkwEH5YS4dkzXq0HNygNllYmus+icly53Wqiwt6HUOfLBru8T
         NsBW0VA6XmxwHW9O3k30tFtsGKBIYnoykUowW+NFXxoqHuW72zOqVRD/znBch8cSeiUj
         cagGtLQL3faSfZSzQQjAxZS/zoenNq0wsJUZbGWG5omvBEcuFChQ1W6agSK7dmST+qZy
         uopw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863109; x=1798467909;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=igsM7tmKfd+FG2mx6cMwkAANcvrml3BOoGfxUYTkwqo=;
        b=id+BIwBp0g5h/lHL7GYqvwtB73iTVUjcq684bPoGYVXkY7WTeFPsTXTDKbBjV5iA9/
         l3tIiblL9Ov0Vcs4KLxKyVIULVxReFvc9B/+PY3Ll2tfmgRZUVPssc0lBi6cbW/v0UgW
         rEBh5gxcc4D4YfzRj1uFl6wm42+k/YNqIbTnLeRpQzv12jZuB1T2upFsRjGGmjaD3/pQ
         qeM/MTD8wlRYjROIIQdyX2n5+CV+vwXaIl/RF3hMW8it3oFaSZGttgY7d1UJ1y2NtYxu
         q7H1kpB26CALV3BXGw6VTTcMNnzFzM+0xBn/tsvUOkDxDVzbY/Xeugzs+amp4NNQsGjk
         S+gA==
X-Gm-Message-State: AB4q+uF/00Mlx6vSYSm9LHpcQtqmpV2i+sgSMMM6RMBH9v8rrKEDWWil
	OGnZGuuwFllrrwxsnSHpAuptdYlNiVBhc2F1uTnCHk+ObksqvjXYezvARMSq6oy8PAE=
X-Gm-Gg: AZFdTZcpufNkZF8LRdvoLUDCHs/wnS9SPGxVoVm8hpormfnpPG9wRLWXSR/2A5RA2oV
	7fXmGqeKJQUqQFdlJAO+1sp6VfpCD/3otSDYJ3/YJN/r2x7uQn7k0pgj+OK5OPnyhUrDYdzf41l
	DDUaWROnncKThdyI0AYMf4kN8yycofh/8bzXjC4PGGdCtrZtfzR4roAXoWy5CAwOxFEyfF+C7kB
	5y1hBjMtk5FdmEsjYRAgk5XB7MqAtA15blo6K72P0Mj8DXf4fD7gdq3YUBlfkMETJuAug+fMw43
	oZeL9ELC/wgkMrCxc94cJzylURXD5afE7mYkuOmzXnkwSPMYIk2I3BCY5N7vKjmqJve9SX/ot5g
	eWKJQYY9VtL5vkltLksK1QM2p5GyncznzTYooGPzMRO2DIxxRy54R640WYc0e1IQh8YQ9CyYm/K
	ku075gX1oCkTijYTDgbKTg3nDFBSI0lYr8iuYkLbRo1nxXIuBSyrjugjH7HRBIsnp6V49YGoDxX
	gIC11bxUWAmp86ZaiiSNIuUSfXiwNNC4VQZGETlvNRyLN2W8Rjt0s1FH++KGyR0hHGNBdRUsHiI
	FqwI5o98T2v+WSy5QkvPaLpo9AFl4Q8jQJC4DCVu4D8GU59zGG6abe51fql/rlERMw2uXifjb89
	JDxYIhUZgpmOyMlW0jW2SrT0RrO+tez8od56BJl95RiexYnq4RA==
X-Received: by 2002:a05:600d:650f:10b0:4bd:ca55:719c with SMTP id 5b1f17b1804b1-4bdca557443mr19180945e9.3.1797863109218;
        Mon, 21 Dec 2026 06:25:09 -0800 (PST)
Return-Path: <tiago.mlb.vasconcelos@gmail.com>
Received: from L-PW0EDF10.criticaltechworks.com (170.195.137.78.rev.vodafone.pt. [78.137.195.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de66esm16818198f8f.39.2026.12.21.06.25.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:25:08 -0800 (PST)
From: Tiago Vasconcelos <tiago.mlb.vasconcelos@gmail.com>
To: bitbake-devel@lists.openembedded.org
Cc: moczulski@gmail.com
Subject: [PATCH v2] fetch/gitsm: Fix submodule premirror fetch with BB_FETCH_PREMIRRORONLY
Date: Mon, 21 Dec 2026 14:25:05 +0000
Message-ID: <20261221142505.1150160-1-tiago.mlb.vasconcelos@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211104300.3927882-1-moczulski@gmail.com>
References: <20261211104300.3927882-1-moczulski@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:25:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20638
Content-Type: text/plain; charset="utf-8"

With BB_FETCH_PREMIRRORONLY enabled, try_mirror_url() sets BB_NO_NETWORK to
True in a copy of the datastore before calling the original fetcher for a
downloaded mirror tarball, so that no git commands can reach upstream.

For gitsm that datastore is also used to fetch the submodules. The nested
Fetch object inherits BB_NO_NETWORK=True and therefore blocks its own
PREMIRRORS download, even though the parent repository was downloaded from
the same premirror. The fetch fails with:

```text
gitsm: submodule download failed: NetworkAccess Network access disabled
  through BB_NO_NETWORK (or set indirectly due to use of
  BB_FETCH_PREMIRRORONLY) but access requested with command wget ...
```

Preserve the original network setting when processing a mirror tarball.
Use it for nested PREMIRRORS attempts only; leave upstream and MIRRORS
attempts network-disabled.  An explicitly enabled BB_NO_NETWORK continues
to block network access to premirrors.

Test full, shallow and recursively nested submodules using local HTTP
premirrors.  Also cover an unavailable submodule, explicit BB_NO_NETWORK,
and a failed file:// upstream followed by an HTTP MIRRORS fallback.

Signed-off-by: Tiago Vasconcelos <tiago.mlb.vasconcelos@gmail.com>
Co-authored-by: Bartosz Moczulski <moczulski@gmail.com>

---

Hi Bartosz,

Thank you for your feedback and for sharing your alternative fix. This
revision combines our approaches, addresses the MIRRORS fallback issue
you identified, and includes additional tests.

Can you have a look and let me know if there is any further improvement needed?

Best regards,
Tiago Vasconcelos

---

diff --git a/lib/bb/fetch/__init__.py b/lib/bb/fetch/__init__.py
index a4998ddb730b46aa301028951f9ac16157083c1d..f55df361670b7f16ef3d3e5ece6daf031d96dc79 100644
--- a/lib/bb/fetch/__init__.py
+++ b/lib/bb/fetch/__init__.py
@@ -1105,6 +1105,9 @@ def try_mirror_url(fetch, origud, ud, ld, check = False):
 
         if bb.utils.to_boolean(ld.getVar("BB_FETCH_PREMIRRORONLY")):
             ld = ld.createCopy()
+            # Nested fetches may use the original setting for PREMIRRORS,
+            # but must still block network access to upstream and MIRRORS.
+            ld.setVar("__BB_PREMIRRORONLY_NO_NETWORK", bb.utils.to_boolean(ld.getVar("BB_NO_NETWORK"), False))
             ld.setVar("BB_NO_NETWORK", True)
 
         if origud.mirrortarballs and os.path.basename(ud.localpath) in origud.mirrortarballs and os.path.basename(ud.localpath) != os.path.basename(origud.localpath):
@@ -1935,6 +1938,11 @@ class Fetch(object):
 
         network = self.d.getVar("BB_NO_NETWORK")
         premirroronly = bb.utils.to_boolean(self.d.getVar("BB_FETCH_PREMIRRORONLY"))
+        outer_network = self.d.getVar("__BB_PREMIRRORONLY_NO_NETWORK")
+        if premirroronly and outer_network is not None:
+            # Nested fetches need the original setting for PREMIRRORS;
+            # upstream and MIRRORS remain network-disabled below.
+            network = outer_network
 
         checksum_missing_messages = []
         for u in urls:
diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
index 8e79c1892e4d024ec562789fb97b0db0e49509ce..a58806516d8b2fde0e8504f515bc8c87e9053ff1 100644
--- a/lib/bb/tests/fetch.py
+++ b/lib/bb/tests/fetch.py
@@ -2608,6 +2608,186 @@ class GitShallowTest(FetcherTest):
         self.fetch_shallow(uri)
         self.assertRevCount(1)
 
+class GitSubmodulePremirrorTest(FetcherTest):
+    def setUp(self):
+        FetcherTest.setUp(self)
+        self.gitdir = os.path.join(self.tempdir, 'git')
+        self.srcdir = os.path.join(self.tempdir, 'gitsource')
+        bb.utils.mkdirhier(self.srcdir)
+        self.git_init(cwd=self.srcdir)
+        self.d.setVar('WORKDIR', self.tempdir)
+        self.d.setVar('S', self.gitdir)
+        self.d.delVar('PREMIRRORS')
+        self.d.delVar('MIRRORS')
+        self.d.setVar('SRCREV', '${AUTOREV}')
+        self.d.setVar('AUTOREV', '${@bb.fetch.get_autorev(d)}')
+        self.d.setVar("__BBSRCREV_SEEN", "1")
+
+    def add_empty_file(self, path, cwd=None):
+        if cwd is None:
+            cwd = self.srcdir
+        open(os.path.join(cwd, path), 'w').close()
+        self.git(['add', path], cwd=cwd)
+        self.git(['commit', '-m', path, path], cwd=cwd)
+
+    def fetch(self, uri):
+        d = self.d.createCopy()
+        d.setVar('SRC_URI', uri)
+        uri = d.expand(uri)
+        fetcher = bb.fetch.Fetch([uri], d)
+        fetcher.download()
+        return fetcher
+
+    def assertRevCount(self, expected_count, cwd=None):
+        if cwd is None:
+            cwd = self.gitdir
+        actual_count = len(self.git(['rev-list', 'HEAD'], cwd=cwd).splitlines())
+        self.assertEqual(expected_count, actual_count, msg='Object count `%d` is not the expected `%d`' % (actual_count, expected_count))
+
+    def use_http_premirror(self, mirrordir):
+        # Serve the prepared downloads locally and allow this host in mirror-only mode.
+        server = HTTPService(mirrordir, host='127.0.0.1')
+        server.start()
+        self.addCleanup(server.stop)
+        self.d.setVar('PREMIRRORS', 'gitsm://.*/.* http://127.0.0.1:%s/' % server.port)
+        self.d.setVar('BB_FETCH_PREMIRRORONLY', '1')
+        self.d.setVar('BB_NO_NETWORK', False)
+        self.d.setVar('BB_ALLOWED_NETWORKS', '127.0.0.1')
+
+    def create_submodule_repo(self, submodule_url=None):
+        self.add_empty_file('a')
+        self.add_empty_file('b')
+
+        submodule_dir = os.path.join(self.tempdir, 'gitsubmodule')
+        bb.utils.mkdirhier(submodule_dir)
+        self.git_init(cwd=submodule_dir)
+        # Make this look like it was cloned from a remote...
+        self.git(['config', '--add', 'remote.origin.url', submodule_dir], cwd=submodule_dir)
+        self.git(['config', '--add', 'remote.origin.fetch', '+refs/heads/*:refs/remotes/origin/*'], cwd=submodule_dir)
+        self.add_empty_file('asub', cwd=submodule_dir)
+        self.add_empty_file('bsub', cwd=submodule_dir)
+
+        self.git(['submodule', 'init'], cwd=self.srcdir)
+        self.git(['-c', 'protocol.file.allow=always', 'submodule', 'add', 'file://%s' % submodule_dir], cwd=self.srcdir)
+        self.git(['submodule', 'update'], cwd=self.srcdir)
+        if submodule_url is not None:
+            self.git(['config', '-f', '.gitmodules', 'submodule.gitsubmodule.url', submodule_url], cwd=self.srcdir)
+        self.git(['commit', '-m', 'submodule', '-a'], cwd=self.srcdir)
+
+        uri = 'gitsm://%s;protocol=file;subdir=${S};branch=master' % self.srcdir
+        return uri, submodule_dir
+
+    def prepare_submodule_premirror(self, uri, shallow=False):
+        self.d.setVar('BB_GIT_SHALLOW', '1' if shallow else '0')
+        self.d.setVar('BB_GENERATE_MIRROR_TARBALLS', not shallow)
+        self.d.setVar('BB_GENERATE_SHALLOW_TARBALLS', shallow)
+
+        # Fetch once to generate the mirror tarballs
+        self.fetch(uri)
+
+        # Stop generating tarballs during the mirror-only fetch.
+        self.d.setVar('BB_GENERATE_MIRROR_TARBALLS', False)
+        self.d.setVar('BB_GENERATE_SHALLOW_TARBALLS', False)
+        mirrordir = os.path.join(self.tempdir, 'mirror')
+        bb.utils.rename(self.dldir, mirrordir)
+        bb.utils.mkdirhier(self.dldir)
+        return mirrordir
+
+    def check_submodule_premirroronly(self, shallow):
+        uri, submodule_dir = self.create_submodule_repo()
+        mirrordir = self.prepare_submodule_premirror(uri, shallow=shallow)
+
+        # Remove the original repositories so the fetch must use the premirror.
+        bb.utils.remove(self.gitdir, recurse=True)
+        bb.utils.remove(self.srcdir, recurse=True)
+        bb.utils.remove(submodule_dir, recurse=True)
+
+        self.use_http_premirror(mirrordir)
+        self.fetch(uri).unpack(self.d.getVar('WORKDIR'))
+
+        # Shallow fetches retain only the tip commit; full fetches retain all commits.
+        expected_revisions = 1 if shallow else 3
+        self.assertRevCount(expected_revisions)
+        self.assertTrue(os.listdir(os.path.join(self.gitdir, 'gitsubmodule')))
+        expected_submodule_revisions = 1 if shallow else 2
+        self.assertRevCount(expected_submodule_revisions, cwd=os.path.join(self.gitdir, 'gitsubmodule'))
+
+    def test_submodule_premirroronly(self):
+        """Submodules must be fetched from a network PREMIRRORS with BB_FETCH_PREMIRRORONLY"""
+        self.check_submodule_premirroronly(shallow=False)
+
+    def test_shallow_submodule_premirroronly(self):
+        """Shallow submodules must be fetched from a network PREMIRRORS with BB_FETCH_PREMIRRORONLY"""
+        self.check_submodule_premirroronly(shallow=True)
+
+    def test_submodule_premirroronly_no_upstream(self):
+        """A submodule missing from PREMIRRORS must not be fetched from upstream"""
+        uri, submodule_dir = self.create_submodule_repo(submodule_url='https://git.invalid/sub.git')
+
+        # Generate only the parent tarball, leaving the submodule missing from the mirror.
+        mirrordir = self.prepare_submodule_premirror('git://%s;protocol=file;branch=master' % self.srcdir)
+        bb.utils.remove(self.srcdir, recurse=True)
+        bb.utils.remove(submodule_dir, recurse=True)
+
+        self.use_http_premirror(mirrordir)
+        # The missing submodule premirror must fail instead of falling back to upstream.
+        with self.assertRaises(bb.fetch.NetworkAccess) as cm:
+            self.fetch(uri)
+        self.assertIn('git.invalid', cm.exception.url)
+
+    def test_nested_submodule_premirroronly_unset_network(self):
+        uri, submodule_dir = self.create_submodule_repo()
+        nested_dir = os.path.join(self.tempdir, 'nested')
+        bb.utils.mkdirhier(nested_dir)
+        self.git_init(cwd=nested_dir)
+        self.add_empty_file('nested-file', cwd=nested_dir)
+        self.git(['-c', 'protocol.file.allow=always', 'submodule', 'add',
+                  'file://%s' % nested_dir, 'nested'], cwd=submodule_dir)
+        self.git(['commit', '-am', 'nested submodule'], cwd=submodule_dir)
+        self.git(['-c', 'protocol.file.allow=always', 'pull'],
+                 cwd=os.path.join(self.srcdir, 'gitsubmodule'))
+        self.git(['commit', '-am', 'update submodule'], cwd=self.srcdir)
+
+        mirrordir = self.prepare_submodule_premirror(uri)
+        for directory in (self.srcdir, submodule_dir, nested_dir):
+            bb.utils.remove(directory, recurse=True)
+        self.use_http_premirror(mirrordir)
+        self.d.delVar('BB_NO_NETWORK')
+        self.fetch(uri).unpack(self.d.getVar('WORKDIR'))
+        self.assertTrue(os.path.isfile(os.path.join(self.gitdir, 'gitsubmodule', 'nested', 'nested-file')))
+
+    def test_submodule_premirroronly_no_network(self):
+        uri, submodule_dir = self.create_submodule_repo()
+        mirrordir = self.prepare_submodule_premirror(uri)
+        bb.utils.remove(self.srcdir, recurse=True)
+        bb.utils.remove(submodule_dir, recurse=True)
+
+        self.use_http_premirror(mirrordir)
+        self.d.setVar('PREMIRRORS', 'gitsm://.*/.*/gitsource file://%s \n%s' %
+                      (mirrordir, self.d.getVar('PREMIRRORS')))
+        self.d.setVar('BB_NO_NETWORK', True)
+        with self.assertRaises(bb.fetch.NetworkAccess) as cm:
+            self.fetch(uri)
+        self.assertIn('127.0.0.1', cm.exception.url)
+        self.assertIn('gitsubmodule', cm.exception.url)
+        self.assertTrue(os.path.isdir(os.path.join(self.dldir, 'git2', self.srcdir.strip('/').replace('/', '.'))))
+
+    def test_submodule_premirroronly_no_network_mirrors_fallback(self):
+        uri, submodule_dir = self.create_submodule_repo()
+        mirrordir = self.prepare_submodule_premirror(uri)
+        bb.utils.remove(self.srcdir, recurse=True)
+        bb.utils.remove(submodule_dir, recurse=True)
+
+        self.use_http_premirror(mirrordir)
+        self.d.setVar('MIRRORS', self.d.getVar('PREMIRRORS'))
+        self.d.setVar('PREMIRRORS', 'gitsm://.*/.*/gitsource file://%s' % mirrordir)
+        with self.assertRaises(bb.fetch.NetworkAccess) as cm:
+            self.fetch(uri)
+        self.assertIn('127.0.0.1', cm.exception.url)
+        self.assertIn('gitsubmodule', cm.exception.url)
+        self.assertTrue(os.path.isdir(os.path.join(self.dldir, 'git2', self.srcdir.strip('/').replace('/', '.'))))
+
+
 class GitLfsTest(FetcherTest):
     def skipIfNoGitLFS():
         if not shutil.which('git-lfs'):
