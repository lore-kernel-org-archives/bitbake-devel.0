Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.23972.1796002350951927742
 for <bitbake-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 17:32:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rPoUKURW;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: ms98.cho@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38692f62b22so14585074eec.0
        for <bitbake-devel@lists.openembedded.org>; Sun, 29 Nov 2026 17:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796002350; x=1796607150; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ubpijw/EbSkliCA3YTQhOiHzG61Sj5Z4txyOwr3iPI4=;
        b=rPoUKURWy4Eo9KlqTnT3mvjhpW3pVwD8pJNigCTvVSWmtmAH218yuaym8nwtlM/fLL
         nZQFvUf0dm3D6ad3Y0JC9gKEQ9jgktaCEXx8SMgeRjPxmJJqUpVtGAOrgMYAHvUwz/G1
         bbxnDyFErTBt8HKkfB7SHr8ccl1r9vko9kTGxDtIQjd9azpFLTsNddX84K3SCcRyH4P+
         hLnz0Ly3Im/66P+12OqnjS9zRz4xh96yrAK++uUHNk9OzH92pMg9T7VbgrAhigN4vT5n
         rhAl/DMR+yPAt8jV730G1T71NZvPjn4yMqIXnXsNUTQNcaItxT2Uv7SCOisdPyAafbft
         C3ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796002350; x=1796607150;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ubpijw/EbSkliCA3YTQhOiHzG61Sj5Z4txyOwr3iPI4=;
        b=0U7YcceaHy0pn+K4S9c1GqajPPkbOHt6o0eVxwbMDP+HUB5aDJtmcODqo1Rgj6a19c
         Fk939g0bAr29xaLWbCi/Trs7/HHEWblSO3LNOBDi7URonYCvOWXRKV//GXtEEVYHO4hQ
         1tvTK38frb56KsfEgx+9oKF6/qx6u3GgY59l4amQ1KEbnqkVCIl9QpLZtgNk8knIBvY7
         STjLfQPSZQRk75zTWofuK0T0UGXqexFvlSPu9l9MksdYEFCajJOUJDtiVNXR1tzBLz9p
         OXFwgcv8Uj3L19n3sLAncNs8QmpVVoFcjgKGeVp2LEgGWFrU3rEYITGE+ycLqQmVIssr
         rSvA==
X-Gm-Message-State: APuU4Z/MrUYV308udCoDRvVf44LdmqT9Rs7HwUNdpef0pNzICvojhqR1
	l7+uUEJSagkBahPSonYpoXQaVBWxEkrV7yxNcayheaTTWwbPQXRO4p6tWq6ZoQt24o1Wkw==
X-Gm-Gg: AZFdTZcBHrEg7jJE8tmHCCmFPdxWBBY/4ePfYnHM4AQ36YkinmNP7aH8pE4s3/jQRsY
	U7T/li6rl7E2nchT+cgi2DKmTaotG9pnAmb6DvF1sLXHZS9f5DQobujm4JIaqM6Jqs9LLFn3Q4y
	cs4O/UDyO3O1wXWOVNDXqKVeDeoIs8TyfJgBufK8Cmt/2eKZYRnIMDOvq+AcOD34M1loq35CiO1
	WQoiSAMnAIWxpVlFJ//JKc3tjVOIMdk42rva18z8Z5BwcMZMy2rDIcB4qxE21K1xzrdfcBd/RDW
	IYO4yioo3AHKUvVvWJP9MgpHzViL+xk1joogXWBaV+W6qF8lJTxy7wQ1yAe2KzZbbmuBBDHWwII
	UL3+ZjhsifIgTS0nl9ROp96xSE8nrzIo+45JRiQ6Chkevj/TCrsThHmHpOfz/XEYclZDH/srgNE
	BB9ctWMBSYkmribDXE2SiTMVuPYcSgNXT3aegRSDdcOzNnwwrPsWzf0ZQWGQVORjJYl8e8IqVRy
	C3yoXBKePHv75o6R921LkVjfaHNTqbP+5GSI0ol4Z+pNfQRXC7jhjyV7BiqQlrDew+DPLrHjYBK
	Igv5BxNBJwioX9kz4vEuP/jdS7oDaeVvxLDBZKApH18eR77cIelvO8yO4c2l+OWKlf9HMu5vw5D
	oQfjVEme2
X-Received: by 2002:a05:693c:61cc:b0:386:98bf:c6c1 with SMTP id 5a478bee46e88-38698bfddfemr30219783eec.26.1796002349989;
        Sun, 29 Nov 2026 17:32:29 -0800 (PST)
Return-Path: <ms98.cho@gmail.com>
Received: from localhost.localdomain (ip68-229-58-121.lv.lv.cox.net. [68.229.58.121])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm61491233eec.9.2026.11.29.17.32.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 17:32:29 -0800 (PST)
From: "minsung.cho" <ms98.cho@gmail.com>
To: bitbake-devel@lists.openembedded.org
Cc: Ross.Burton@arm.com,
	mathieu.dubois-briand@bootlin.com,
	paul@pbarker.dev
Subject: [PATCH v5] fetch/crate: support configurable registry and index URLs
Date: Sun, 29 Nov 2026 17:32:13 -0800
Message-ID: <20261130013213.41076-1-ms98.cho@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20260604212153.79056-1-ms98.cho@gmail.com>
References: <20260604212153.79056-1-ms98.cho@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 30 Nov 2026 01:32:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20489
Content-Type: text/plain; charset="utf-8"

The crate fetcher hardcoded the crates.io download URL and assumed every
other host served a /name/versions JSON API, so private registries and
Cargo sparse index mirrors could not be used.

Add per-host BB_CRATE_REGISTRY_URL[host] and BB_CRATE_INDEX_URL[host]
URL templates. crates.io becomes the default templates rather than a
separate code path. A template is used as written, so the protocol
parameter only applies to hosts without one, and the purl
repository_url takes its scheme from the download URL.

[YOCTO #16276]

Signed-off-by: minsung.cho <ms98.cho@gmail.com>
---
v5:
  - rebase onto master for the fetch2 -> fetch rename, the protocol
    parameter and package_identity()
  - take the purl repository_url scheme from the download URL

 lib/bb/fetch/crate.py | 35 +++++++++++++---
 lib/bb/tests/fetch.py | 95 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 125 insertions(+), 5 deletions(-)

diff --git a/lib/bb/fetch/crate.py b/lib/bb/fetch/crate.py
index f340f62cb..25929e6d4 100644
--- a/lib/bb/fetch/crate.py
+++ b/lib/bb/fetch/crate.py
@@ -24,6 +24,7 @@ import json
 import os
 import subprocess
 import re
+import urllib.parse
 from functools import cmp_to_key
 import bb
 from   bb.fetch import logger, UnpackError, runfetchcmd
@@ -92,18 +93,42 @@ class Crate(Wget):
         else:
             proto = 'https'
 
-        # If using crates.io use the CDN directly as per https://crates.io/data-access
+        # Per-host URL templates, for example:
+        #   BB_CRATE_REGISTRY_URL[my-host] = "https://my-host/crates/{crate}/{version}/download"
+        #   BB_CRATE_INDEX_URL[my-host] = "https://my-host/index/{index_path}"
+        # An index template with {index_path} is a sparse index, otherwise a JSON versions API.
+        dl_url = d.getVarFlag('BB_CRATE_REGISTRY_URL', host)
+        index_url = d.getVarFlag('BB_CRATE_INDEX_URL', host)
+
+        # crates.io uses the CDN directly as per https://crates.io/data-access
         if host == 'crates.io':
             if proto != 'https':
                 bb.warn("URL: %s does the %s protocol which is not supported by crates.io. Please change to ;protocol=https in the url." % (ud.url, proto))
-            ud.url = "https://static.crates.io/crates/%s/%s/download" % (name, version)
-            ud.versionsurl = 'https://index.crates.io/' + self._generate_index_path(name)
+            if not dl_url:
+                dl_url = "https://static.crates.io/crates/{crate}/{version}/download"
+            if not index_url:
+                index_url = "https://index.crates.io/{index_path}"
+
+        if dl_url:
+            ud.url = dl_url.format(crate=name, version=version)
         else:
             ud.url = "%s://%s/%s/%s/download" % (proto, host, name, version)
+
+        if index_url:
+            ud.crate_index_format = 'sparse' if '{index_path}' in index_url else 'api'
+            ud.versionsurl = index_url.format(crate=name, version=version,
+                                              index_path=self._generate_index_path(name))
+        else:
+            ud.crate_index_format = 'api'
             ud.versionsurl = "%s://%s/%s/versions" % (proto, host, name)
 
         ud.parm['downloadfilename'] = "%s-%s.crate" % (name, version)
-        ud.crate = (name, version, None if host == 'crates.io' else "%s://%s" % (proto, host))
+        # Identify the registry by the scheme the crate is actually fetched with
+        registry = None
+        if host != 'crates.io':
+            scheme = urllib.parse.urlsplit(ud.url).scheme
+            registry = "%s://%s" % (scheme, host)
+        ud.crate = (name, version, registry)
         if 'name' not in ud.parm:
             ud.parm['name'] = '%s-%s' % (name, version)
 
@@ -171,7 +196,7 @@ class Crate(Wget):
         Return the latest upstream version, dispatching to the appropriate
         parser based on the versionsurl format.
         """
-        if ud.versionsurl.startswith('https://index.crates.io/'):
+        if ud.crate_index_format == 'sparse':
             return self._latest_versionstring_from_index(ud, d, filter_regex)
         return self._latest_versionstring_from_api(ud, d, filter_regex)
 
diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
index 104ee1f68..42ddc8796 100644
--- a/lib/bb/tests/fetch.py
+++ b/lib/bb/tests/fetch.py
@@ -2992,6 +2992,101 @@ class FetchLocallyMissingTagFromRemote(FetcherTest):
 
 
 class CrateTest(FetcherTest):
+    def test_crate_url_uses_crates_io_defaults(self):
+        ud = bb.fetch.FetchData("crate://crates.io/glob/0.2.11", self.d)
+
+        self.assertEqual(ud.url,
+                         "https://static.crates.io/crates/glob/0.2.11/download")
+        self.assertEqual(ud.versionsurl, "https://index.crates.io/gl/ob/glob")
+        self.assertEqual(ud.crate_index_format, "sparse")
+
+    def test_crate_custom_api_index(self):
+        self.d.setVarFlag("BB_CRATE_REGISTRY_URL", "registry.example.com",
+                          "https://registry.example.com/api/v1/crates/{crate}/{version}/download")
+        self.d.setVarFlag("BB_CRATE_INDEX_URL", "registry.example.com",
+                          "https://registry.example.com/api/v1/crates/{crate}/versions")
+        ud = bb.fetch.FetchData("crate://registry.example.com/glob/0.2.11", self.d)
+
+        self.assertEqual(ud.url,
+                         "https://registry.example.com/api/v1/crates/glob/0.2.11/download")
+        self.assertEqual(ud.versionsurl,
+                         "https://registry.example.com/api/v1/crates/glob/versions")
+        self.assertEqual(ud.crate_index_format, "api")
+
+        index = '{"versions":[{"num":"0.2.10"},{"num":"0.2.12"}]}'
+        with unittest.mock.patch("bb.fetch.crate.Crate._fetch_index", return_value=index):
+            self.assertEqual(ud.method.latest_versionstring(ud, self.d), ("0.2.12", ""))
+
+    def test_crate_url_http_scheme(self):
+        purl = "pkg:cargo/glob@0.2.11?repository_url=http%3A%2F%2Fregistry.example.com"
+
+        ud = bb.fetch.FetchData("crate://registry.example.com/glob/0.2.11;protocol=http", self.d)
+        self.assertEqual(ud.url, "http://registry.example.com/glob/0.2.11/download")
+        self.assertEqual(ud.versionsurl, "http://registry.example.com/glob/versions")
+        self.assertEqual(ud.method.package_identity(ud, self.d).purl, purl)
+
+        self.d.setVarFlag("BB_CRATE_REGISTRY_URL", "registry.example.com",
+                          "http://registry.example.com/crates/{crate}/{version}/download")
+        self.d.setVarFlag("BB_CRATE_INDEX_URL", "registry.example.com",
+                          "http://registry.example.com/index/{index_path}")
+        ud = bb.fetch.FetchData("crate://registry.example.com/glob/0.2.11", self.d)
+        self.assertEqual(ud.url, "http://registry.example.com/crates/glob/0.2.11/download")
+        self.assertEqual(ud.versionsurl, "http://registry.example.com/index/gl/ob/glob")
+        self.assertEqual(ud.crate_index_format, "sparse")
+        self.assertEqual(ud.method.package_identity(ud, self.d).purl, purl)
+
+    def test_crate_fetches_from_local_sparse_registry(self):
+        registry = os.path.join(self.tempdir, "registry")
+        crate_name = "dummycrate"
+        crate_version = "1.0.0"
+        crate_basename = "%s-%s" % (crate_name, crate_version)
+        crate_path = os.path.join(registry, "crates", crate_name,
+                                  crate_version, "download")
+        index_path = os.path.join(registry, "index", "du", "mm", crate_name)
+        source_dir = os.path.join(self.tempdir, "crate-source", crate_basename)
+        bb.utils.mkdirhier(os.path.join(source_dir, "src"))
+        bb.utils.mkdirhier(os.path.dirname(crate_path))
+        bb.utils.mkdirhier(os.path.dirname(index_path))
+
+        with open(os.path.join(source_dir, "Cargo.toml"), "w") as f:
+            f.write('[package]\nname = "%s"\nversion = "%s"\n' %
+                    (crate_name, crate_version))
+        with open(os.path.join(source_dir, "src", "lib.rs"), "w") as f:
+            f.write("pub fn answer() -> u32 { 42 }\n")
+        with tarfile.open(crate_path, "w:gz") as tar:
+            tar.add(source_dir, arcname=crate_basename)
+        with open(crate_path, "rb") as f:
+            crate_checksum = hashlib.sha256(f.read()).hexdigest()
+        with open(index_path, "w") as f:
+            f.write('{"name":"%s","vers":"%s","yanked":false}\n' %
+                    (crate_name, crate_version))
+
+        server = HTTPService(registry, host="127.0.0.1")
+        server.start()
+        try:
+            host = "127.0.0.1:%s" % server.port
+            self.d.setVarFlag("BB_CRATE_REGISTRY_URL", host,
+                              "http://%s/crates/{crate}/{version}/download" % host)
+            self.d.setVarFlag("BB_CRATE_INDEX_URL", host,
+                              "http://%s/index/{index_path}" % host)
+            self.d.setVarFlag("SRC_URI", "%s.sha256sum" % crate_basename,
+                              crate_checksum)
+            uri = "crate://%s/%s/%s" % (host, crate_name, crate_version)
+
+            fetcher = bb.fetch.Fetch([uri], self.d)
+            ud = fetcher.ud[fetcher.urls[0]]
+            self.assertEqual(ud.crate_index_format, "sparse")
+            self.assertEqual(ud.method.latest_versionstring(ud, self.d),
+                             (crate_version, ""))
+
+            fetcher.download()
+            fetcher.unpack(self.tempdir)
+            unpacked_file = os.path.join(self.tempdir, "cargo_home", "bitbake",
+                                         crate_basename, "src", "lib.rs")
+            self.assertTrue(os.path.exists(unpacked_file))
+        finally:
+            server.stop()
+
     @skipIfNoNetwork()
     def test_crate_url(self):
 
-- 
2.54.0 (Apple Git-157)

