Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.51333.1797865262350623689
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 07:01:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WZ103fy2;
 spf=pass (domain: gmail.com, ip: 209.85.128.45, mailfrom: stondo@gmail.com)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so44007625e9.3
        for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 07:01:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865261; x=1798470061; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+zA0OfDBZA/b37kOKCWyaUNDuXUvZ6FnJ6DBGt2QvCI=;
        b=WZ103fy2dvXhGh+psWOwuz7/ikV3lgT7asQccTEPOoH+UCwYrvuuMQiDtRLHWie187
         xSly2t8fNOSGUvAEoG6jDSg8BNt4zd/LGB8FTsFui7dQqLn6OfVxef5XawLGhSWLlCmL
         l0d8YK0FHMo79/ZaOENM/J2/Yj6jk5mrz5qhABJzwHANtqwFQ7JuAARz0xfvndOHT+pi
         cn2eFfCoHfJohOJSnHz4Da/kWj314geLpJB2aJ2mufCi3LUKdoavqccFWmTGufBJLtrt
         l2vJ/9u1yF8WmeLmO8T6TtrpBs5fQrGXewFzp4eC5o6rT7xc0pWTxGvgI2EGIIVOf7Wx
         H44A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865261; x=1798470061;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+zA0OfDBZA/b37kOKCWyaUNDuXUvZ6FnJ6DBGt2QvCI=;
        b=0SxISEIKUtVFet9dj/DGdhCzmuyzm0nRD0ZJ42c/jvJZ6JRfQ9l3R2zxJL2WcTtjBG
         QtPquK5wAEcA5LYtGqJbXVxnHoKwSKwLCl+0sOIuxMRsO0v9Iw0OtrB9Qhp+Al8SuXxr
         8ApkHdjfZvG+QN9/NSlwa4B+a6MKBV1xXb4UpThJ28tvdSwkIodZcTp9AWu2NQ2EIJpY
         XMOpuMXKVdeoFrO5Oh57YT/laoZFBWkHMn8XXpOSkJ3okhcxrWsQZ6PqlvpxxWspPixh
         odapyhNAl+exkKLKzVdHQusi0cmlnJN3spM7mpwTB/3qfOn6gMjejGVqCkd/1b2dTzw/
         oMGA==
X-Gm-Message-State: AB4q+uF4ocisMd9FfgLaVu4bah5yEG6naf3OcBD0J1ZO7EybkyxXxGUK
	U2loBM/OXKHIjzWu2FNsNneqoXVNcdlwPsn1o078DwbHVKcFlsuFkAIcCwaT2w==
X-Gm-Gg: AZFdTZdQRtuD8LrBLKB3WeeLL9+0MeMKM7OdirxYR1gYj5j8lrJeQDPye9GeIkV8jG2
	z2PIgB3Yr1aEBoQV/mFvo1hOJ9X+MNuBfnIso08uOAK4txhE0JSnw/MQvRtMBqepR3uOeTqm87G
	5Exbl+YgecfaUWsCKAo4Py4ppGPQ7SH4Kv78ht5IIxVGEoxNZB90p1+AJOwwiZpfrKnjxMBG/CX
	adu6IciTw8W2+HljQdTkOqQzcVCZVf4jeqxf/VMuzSwf/Lf2stPbTVlwq+vr0DZohX40hje0/77
	EVtl1bDE0QxKyGH+w8eE/U8h916KcBbpLuuiZkRMp2Xs/VZrlO6Iqjo8TfAmXhuffEjbXAkMzVE
	/8VpiPA22SOxe2te3eWXcERdhOY/R0glAWCOV0oWoe0DxcGg1YFWGrxUJgbjVxG79/eLPFiSYDp
	jQFVIV3NSUyrcGT5f0akCL8Go18/35znbMY6CJS8YX7LlrYquuqXeQFkbBaimw4SX/lv4fyACV4
	JI6m9fUURtQTw/lsNVR6O+gmue2l+JjqCKvb3ChndL3YgVh8Dhrdhr2AQ005P3l01CIslZWjYH+
	x+wyRV77L9vu+hYirQ9eYT2vPkDuszZMpRilVNi7i06DsJFMkoZ8oVDgpT/jBSg2s1g54Fz7FA9
	u1oqxPMI=
X-Received: by 2002:a05:600c:3b0e:b0:4bd:c003:33b8 with SMTP id 5b1f17b1804b1-4bdc00336damr62527215e9.15.1797865260385;
        Mon, 21 Dec 2026 07:01:00 -0800 (PST)
Return-Path: <stondo@gmail.com>
Received: from fedora.client.local ([165.225.94.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm174136545e9.3.2026.12.21.07.00.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:00:59 -0800 (PST)
From: Stefano Tondo <stondo@gmail.com>
To: bitbake-devel@lists.openembedded.org
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>,
	Thomas Perrot <thomas.perrot@bootlin.com>,
	Alexander Kanavin <alex.kanavin@gmail.com>,
	Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>,
	Peter Marko <peter.marko@siemens.com>,
	stefano.tondo.ext@siemens.com
Subject: [PATCH v2] fetch/npm: Build the tarball URL without the npm executable
Date: Mon, 21 Dec 2026 16:00:58 +0100
Message-ID: <20261221150058.445970-1-stondo@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 15:01:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20641
Content-Type: text/plain; charset="utf-8"

From: Stefano Tondo <stefano.tondo.ext@siemens.com>

The npm fetcher ran "npm view" only to get the URL of the package
tarball. So it needed the npm executable and network access before
the download. In a build, base.bbclass in OE-Core makes do_fetch of a
recipe with an npm:// URL depend on nodejs-native for this reason.
The bitbake tests take npm from the host, and they skipped themselves
when the host had no npm.

The npm registry gives each tarball a fixed URL:
<registry>/<package>/-/<basename>-<version>.tgz, where basename is the
package name without its scope. Build this URL from the SRC_URI
parameters instead. The checksum still comes from the recipe only.

The tests no longer need npm. Add tests that build the URL and fetch
a package from a premirror without network access.

Signed-off-by: Stefano Tondo <stefano.tondo.ext@siemens.com>
---
Changes in v2:
- Resend standalone without the cooker event-log patch from v1, since
  the tinfoil tracking fix merged and this fetcher change is
  independent.
- Rebase onto master (0dd44b5d6) and use boolean True for BB_NO_NETWORK
  in the two new tests to match commit 25e18ead1 ("fetch: Use booleans
  for BB_NO_NETWORK").

 lib/bb/fetch/npm.py   | 50 +++----------------------
 lib/bb/tests/fetch.py | 85 ++++++++++++++++++++++---------------------
 2 files changed, 49 insertions(+), 86 deletions(-)

diff --git a/lib/bb/fetch/npm.py b/lib/bb/fetch/npm.py
index be01591e6..bb56dbef9 100644
--- a/lib/bb/fetch/npm.py
+++ b/lib/bb/fetch/npm.py
@@ -29,20 +29,16 @@ Supported SRC_URI options are:
 """
 
 import base64
-import json
 import os
 import re
-import shlex
 import tempfile
 import bb
 from bb.fetch import Fetch
-from bb.fetch import FetchError
 from bb.fetch import FetchMethod
 from bb.fetch import MalformedUrl
 from bb.fetch import MissingParameterError
 from bb.fetch import ParameterError
 from bb.fetch import URI
-from bb.fetch import check_network_access
 from bb.fetch import runfetchcmd
 from bb.utils import is_semver
 
@@ -213,9 +209,6 @@ class Npm(FetchMethod):
         else:
             ud.localfile = npm_localfile(ud.package, ud.version)
 
-        # Get the base 'npm' command
-        ud.basecmd = shlex.split(d.getVar("FETCHCMD_npm") or "") or ["npm"]
-
         # This fetcher resolves a URI from a npm package name and version and
         # then forwards it to a proxy fetcher. A resolve file containing the
         # resolved URI is created to avoid unwanted network access (if the file
@@ -233,45 +226,14 @@ class Npm(FetchMethod):
         return bb.fetch.PackageIdentity(ud.package, ud.version, purl)
 
     def _resolve_proxy_url(self, ud, d):
-        """Resolve the tarball URL from the registry and cache it without any checksum.
+        """Write the tarball URL of the package to the resolve file.
 
-        Checksums must never be sourced from the registry: a compromised registry
-        controls both the tarball and its advertised hash, so any checksum obtained
-        there provides no tamper detection. Checksums are applied in _setup_proxy
-        from the recipe-provided SRC_URI parameters instead.
+        The URL follows the layout of the npm registry, so it is known
+        without network access and without the npm executable. The URL
+        has no checksum: _setup_proxy adds the one from the recipe.
         """
-        def _npm_view():
-            args = []
-            args.append(("json", "true"))
-            args.append(("registry", ud.registry))
-            pkgver = ud.package + "@" + ud.version
-            cmd = ud.basecmd + ['view', pkgver]
-            env = NpmEnvironment(d)
-            check_network_access(d, cmd, ud.registry)
-            view_string = env.run(cmd, args=args)
-
-            if not view_string:
-                raise FetchError("Unavailable package %s" % pkgver, ud.url)
-
-            try:
-                view = json.loads(view_string)
-            except json.JSONDecodeError as e:
-                raise FetchError("Invalid view from npm: %s" % str(e), ud.url)
-
-            error = view.get("error")
-            if error is not None:
-                raise FetchError(error.get("summary") or str(error), ud.url)
-
-            if ud.version != view.get("version"):
-                raise ParameterError("Invalid 'version' parameter", ud.url)
-
-            return view
-
-        view = _npm_view()
-        tarball_url = view.get("dist", {}).get("tarball")
-
-        if tarball_url is None:
-            raise FetchError("Invalid 'dist.tarball' in view", ud.url)
+        basename = ud.package.split("/")[-1]
+        tarball_url = "%s/%s/-/%s-%s.tgz" % (ud.registry.rstrip("/"), ud.package, basename, ud.version)
 
         bb.utils.mkdirhier(os.path.dirname(ud.resolvefile))
         with open(ud.resolvefile, "w") as f:
diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
index 8e79c1892..640ede6a0 100644
--- a/lib/bb/tests/fetch.py
+++ b/lib/bb/tests/fetch.py
@@ -3228,12 +3228,48 @@ class CrateTest(FetcherTest):
             fetcher.download()
 
 class NPMTest(FetcherTest):
-    def skipIfNoNpm():
-        if not shutil.which('npm'):
-            return unittest.skip('npm not installed')
-        return lambda f: f
+    def _make_npm_tarball(self, path, name, version):
+        """Create a npm package tarball and return its sha512sum."""
+        pkgdir = os.path.join(self.tempdir, 'pkgsrc', 'package')
+        bb.utils.mkdirhier(pkgdir)
+        with open(os.path.join(pkgdir, 'package.json'), 'w') as f:
+            json.dump({'name': name, 'version': version}, f)
+        bb.utils.mkdirhier(os.path.dirname(path))
+        with tarfile.open(path, 'w:gz') as tar:
+            tar.add(pkgdir, arcname='package')
+        with open(path, 'rb') as f:
+            return hashlib.sha512(f.read()).hexdigest()
+
+    def test_npm_offline(self):
+        # The tarball URL is built from the registry layout, so neither
+        # the npm executable nor network access is necessary.
+        mirrorfile = os.path.join(self.tempdir, 'mirror', '@savoirfairelinux-node-server-example-1.0.0.tgz')
+        checksum = self._make_npm_tarball(mirrorfile, '@savoirfairelinux/node-server-example', '1.0.0')
+        self.d.setVar('BB_NO_NETWORK', '1')
+        self.d.setVar('PREMIRRORS', 'https?$://.*/.* file://%s' % mirrorfile)
+        urls = ['npm://registry.npmjs.org;package=@savoirfairelinux/node-server-example;version=1.0.0'
+                ';sha512sum=' + checksum]
+        fetcher = bb.fetch.Fetch(urls, self.d)
+        ud = fetcher.ud[fetcher.urls[0]]
+        fetcher.download()
+        with open(ud.resolvefile) as f:
+            self.assertEqual(f.read(), 'https://registry.npmjs.org/@savoirfairelinux/'
+                             'node-server-example/-/node-server-example-1.0.0.tgz')
+        fetcher.unpack(self.unpackdir)
+        with open(os.path.join(self.unpackdir, 'npm', 'package.json')) as f:
+            self.assertEqual(json.load(f)['name'], '@savoirfairelinux/node-server-example')
+
+    def test_npm_tarball_url_alternate_registry(self):
+        urls = ['npm://npm.example.com/path/to/registry/;package=foo;version=1.2.3'
+                ';sha512sum=' + '0' * 128]
+        self.d.setVar('BB_NO_NETWORK', '1')
+        fetcher = bb.fetch.Fetch(urls, self.d)
+        ud = fetcher.ud[fetcher.urls[0]]
+        with self.assertRaises(bb.fetch.NetworkAccess):
+            fetcher.download()
+        with open(ud.resolvefile) as f:
+            self.assertEqual(f.read(), 'https://npm.example.com/path/to/registry/foo/-/foo-1.2.3.tgz')
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npm(self):
         urls = ['npm://registry.npmjs.org;package=@savoirfairelinux/node-server-example;version=1.0.0'
@@ -3249,7 +3285,6 @@ class NPMTest(FetcherTest):
         unpackdir = os.path.join(self.unpackdir, 'npm')
         self.assertTrue(os.path.exists(os.path.join(unpackdir, 'package.json')))
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npm_bad_checksum(self):
         urls = ['npm://registry.npmjs.org;package=@savoirfairelinux/node-server-example;version=1.0.0'
@@ -3270,7 +3305,6 @@ class NPMTest(FetcherTest):
         self.assertTrue(os.path.exists(ud.localpath + '_bad-checksum_' + badsum))
         self.assertTrue(os.path.exists(ud.localpath))
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npm_premirrors(self):
         urls = ['npm://registry.npmjs.org;package=@savoirfairelinux/node-server-example;version=1.0.0'
@@ -3302,7 +3336,6 @@ class NPMTest(FetcherTest):
         fetcher.download()
         self.assertTrue(os.path.exists(ud.localpath))
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npm_premirrors_with_specified_filename(self):
         urls = ['npm://registry.npmjs.org;package=@savoirfairelinux/node-server-example;version=1.0.0'
@@ -3325,7 +3358,6 @@ class NPMTest(FetcherTest):
         fetcher.download()
         self.assertTrue(os.path.exists(ud.localpath))
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npm_mirrors(self):
         # Fetch once to get a tarball
@@ -3353,7 +3385,6 @@ class NPMTest(FetcherTest):
         fetcher.download()
         self.assertTrue(os.path.exists(ud.localpath))
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npm_destsuffix_downloadfilename(self):
         urls = ['npm://registry.npmjs.org;package=@savoirfairelinux/node-server-example;version=1.0.0'
@@ -3367,7 +3398,6 @@ class NPMTest(FetcherTest):
         unpackdir = os.path.join(self.unpackdir, 'foo', 'bar')
         self.assertTrue(os.path.exists(os.path.join(unpackdir, 'package.json')))
 
-    @skipIfNoNpm()
     def test_npm_no_network_no_tarball(self):
         urls = ['npm://registry.npmjs.org;package=@savoirfairelinux/node-server-example;version=1.0.0'
                 ';sha512sum=f2dd7d88cb9a129fbb97eb87a8b5103bab24f783420fd7587f8000a355a12bf7'
@@ -3377,7 +3407,6 @@ class NPMTest(FetcherTest):
         with self.assertRaises(bb.fetch.NetworkAccess):
             fetcher.download()
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npm_no_network_with_tarball(self):
         urls = ['npm://registry.npmjs.org;package=@savoirfairelinux/node-server-example;version=1.0.0'
@@ -3394,7 +3423,6 @@ class NPMTest(FetcherTest):
         unpackdir = os.path.join(self.unpackdir, 'npm')
         self.assertTrue(os.path.exists(os.path.join(unpackdir, 'package.json')))
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npm_registry_alternate(self):
         urls = ['npm://registry.npmjs.org;package=@savoirfairelinux/node-server-example;version=1.0.0'
@@ -3406,13 +3434,11 @@ class NPMTest(FetcherTest):
         unpackdir = os.path.join(self.unpackdir, 'npm')
         self.assertTrue(os.path.exists(os.path.join(unpackdir, 'package.json')))
 
-    @skipIfNoNpm()
     def test_npm_version_latest_rejected(self):
         url = ['npm://registry.npmjs.org;package=@savoirfairelinux/node-server-example;version=latest']
         with self.assertRaises(bb.fetch.ParameterError):
             bb.fetch.Fetch(url, self.d)
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npm_registry_invalid(self):
         urls = ['npm://registry.invalid.org;package=@savoirfairelinux/node-server-example;version=1.0.0'
@@ -3422,7 +3448,6 @@ class NPMTest(FetcherTest):
         with self.assertRaises(bb.fetch.FetchError):
             fetcher.download()
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npm_package_invalid(self):
         urls = ['npm://registry.npmjs.org;package=@savoirfairelinux/invalid;version=1.0.0'
@@ -3432,40 +3457,23 @@ class NPMTest(FetcherTest):
         with self.assertRaises(bb.fetch.FetchError):
             fetcher.download()
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npm_version_invalid(self):
         urls = ['npm://registry.npmjs.org;package=@savoirfairelinux/node-server-example;version=invalid']
         with self.assertRaises(bb.fetch.ParameterError):
             fetcher = bb.fetch.Fetch(urls, self.d)
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npm_recipe_checksum(self):
         """A sha512sum param in SRC_URI is forwarded to the proxy and verified."""
-        import subprocess
-        from bb.fetch.npm import npm_integrity
-        result = subprocess.run(
-            ['npm', 'view', '--json', '@savoirfairelinux/node-server-example@1.0.0'],
-            capture_output=True, text=True)
-        if result.returncode != 0:
-            self.skipTest('npm view failed: %s' % result.stderr.strip())
-        try:
-            view = json.loads(result.stdout)
-        except json.JSONDecodeError:
-            self.skipTest('npm view returned invalid JSON')
-        integrity = view.get('dist', {}).get('integrity')
-        if not integrity:
-            self.skipTest('npm view response missing dist.integrity')
-        checksum_name, hexsum = npm_integrity(integrity)
         urls = ['npm://registry.npmjs.org;package=@savoirfairelinux/node-server-example'
-                ';version=1.0.0;%s=%s' % (checksum_name, hexsum)]
+                ';version=1.0.0;sha512sum=f2dd7d88cb9a129fbb97eb87a8b5103bab24f783420fd7587f8000a355a12bf7'
+                '83f1263230afc588123958b73e36bb241f63eaf08119aac5aa2a870bc4de9223']
         fetcher = bb.fetch.Fetch(urls, self.d)
         ud = fetcher.ud[fetcher.urls[0]]
         fetcher.download()
         self.assertTrue(os.path.exists(ud.localpath))
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npm_bad_recipe_checksum_rejected(self):
         """A wrong sha512sum param in SRC_URI causes the fetch to fail."""
@@ -3475,7 +3483,6 @@ class NPMTest(FetcherTest):
         with self.assertRaises(bb.fetch.FetchError):
             fetcher.download()
 
-    @skipIfNoNpm()
     def test_npm_no_checksum_rejected(self):
         """A missing checksum in SRC_URI is rejected regardless of BB_STRICT_CHECKSUM.
 
@@ -3493,21 +3500,18 @@ class NPMTest(FetcherTest):
             with self.assertRaises(bb.fetch.MissingParameterError):
                 bb.fetch.Fetch(urls, self.d)
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npm_registry_none(self):
         urls = ['npm://;package=@savoirfairelinux/node-server-example;version=1.0.0']
         with self.assertRaises(bb.fetch.MalformedUrl):
             fetcher = bb.fetch.Fetch(urls, self.d)
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npm_package_none(self):
         urls = ['npm://registry.npmjs.org;version=1.0.0']
         with self.assertRaises(bb.fetch.MissingParameterError):
             fetcher = bb.fetch.Fetch(urls, self.d)
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npm_version_none(self):
         urls = ['npm://registry.npmjs.org;package=@savoirfairelinux/node-server-example']
@@ -3631,7 +3635,6 @@ class NPMTest(FetcherTest):
         with self.assertRaises(bb.fetch.NetworkAccess):
             fetcher.download()
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npmsw_no_network_with_tarball(self):
         # Fetch once to get a tarball
@@ -3715,7 +3718,6 @@ class NPMTest(FetcherTest):
         self.assertTrue(os.path.exists(localpath + '_bad-checksum_' + badsum))
         self.assertTrue(os.path.exists(localpath))
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npmsw_premirrors(self):
         # Fetch once to get a tarball
@@ -3744,7 +3746,6 @@ class NPMTest(FetcherTest):
         fetcher.download()
         self.assertTrue(os.path.exists(ud.localpath))
 
-    @skipIfNoNpm()
     @skipIfNoNetwork()
     def test_npmsw_mirrors(self):
         # Fetch once to get a tarball
-- 
2.56.1

