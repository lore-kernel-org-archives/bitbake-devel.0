Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.92135.1797303083032091645
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 18:51:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=D4W0xd9W;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: ms98.cho@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a3c08d6928so477033c88.0
        for <bitbake-devel@lists.openembedded.org>; Mon, 14 Dec 2026 18:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797303082; x=1797907882; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YMZCIZhAg4pPbmeJlJEW9Ekwp28yOYNjkJR2RkDB9xg=;
        b=D4W0xd9WVqsMAy9uZkqqkRg06IJfFxHRgLbwdpL/xJ+JOFkWv2uLwv3Bvj8LxMXMcW
         +2JV28WNnBMnWng1xfAWa91RKCC8qSJCwYTkB40kw3hH8WkzF/rC+1s26vLsf0SkuaaS
         Zb92tkJNCqgDyumI1qa4h1kCIaNV0aAYbkMusuFTjAQYJbJ9LD5P1V+zNKz3V+OBJ+nt
         EYOuumgH8q5FiZN3zUuPq9CfDBudWJcGlXzeDYkmf/XAEeueWsasICiTVcBSJC7/cYtG
         Z80LufJOUWDY8YEnNA9sJqggZuDFbIfGXcqSryBZVFvirdst7eqvAbzY4JrC+lEjTP00
         yYOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303082; x=1797907882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YMZCIZhAg4pPbmeJlJEW9Ekwp28yOYNjkJR2RkDB9xg=;
        b=U6T665nvSWqEq/30iaemj2AUWVDIWET8RrTmzGRnJiC5VEWXTZx7eqGLwPIU3Lfe0/
         mXW4GScbXMI3HiDBhJh5dxiREyKiV13CTqfSfaQjiua7Zk4zM7ZAKVuDWwhOUTx/uEo6
         zcrvzw2CvrXLlqhiObTYA/595Eq1dDEUJcWzCwqRE73iBFZkcK53TXODr7lbltu0E1i8
         JWhhoJrXUGH40hJ4VlbmBx6xYszNkPdjRgfX4Ol5scErZUc9/qlPqOTKqQOenaQpvclQ
         2/qeGHrEdE6A1pDz1zedpiuML6m/P+ool/nsV1HEBfXayONU7sKdvbqP4R3doR8GlCim
         ZKyQ==
X-Gm-Message-State: APuU4Z9pOglrVTZPJ94JOFIkbGsxCuBm36kCn9Y4B/R+B0wavBKes95+
	kA4H0EYUQjfSP9BghQxD85ukm7HrashW64xybOshhRBxow0SbrEsEuU/39LV040N4vM=
X-Gm-Gg: AZFdTZeoJ1p3KYxf80jwtY2Tv3yc3N/o4GvU1awQ9rrnC7uJ4fOgekr1bitWrxrwtqQ
	ucVIc7kNv3fgmUHBokghGD3tJqBFRaKfyMBnb0OcCbaVl0UNExz00jbXakIXimxYi/FsT065ZDr
	iIaVNAmhyQvFTcNn888umBBvMfe7iyX0WSLCeoxFnKyXIn23s6jX0a4uOcjLiiZOcrmJIfc/db2
	37tdVmS+vmZ4nbnF7eMwA65JVsXNGLk0tLZ04O5+4yl41mWPmxlVjgQo308rj/dP9NoCeiAoiz1
	HOsfiqP40nZy3LBC+s99l/zZhPS1mVunSDI7VcNms/febt2xVPjplP6LYWjDBYHGI4gWZoOVQ68
	3OGwUtxnwJT7dLNplvmXgdUPURlLbZMQti9UqXvRwNmc2pcr2e9gYRk5dcLGJn7iJjPQGRB+zWM
	gWCgN9MWyD51nFaBn+l51d0VwOyzKdQYzd5ZJ0rrcj1vuC22QIu4iyFfkVvAlu58gzHxCCq16/Y
	Lqf2IjAI98ManZr2FP69beeaGW3LDaoWxDtroGHbO1UMQQYUsyfJGksdPMwrBzWUamtubdUmoVM
	xYoQOEu3LU1ZqN51ZUavW0zxU9nqQzDadKDdTtnyclSSPQJ2BKNQ+3eb7F11FLl4MzfOVYVZ/My
	3bY8Byahh
X-Received: by 2002:a05:7022:b146:20b0:1b7:7e58:263f with SMTP id a92af1059eb24-1b783c14f6fmr566527c88.31.1797303082214;
        Mon, 14 Dec 2026 18:51:22 -0800 (PST)
Return-Path: <ms98.cho@gmail.com>
Received: from localhost.localdomain (ip68-229-58-121.lv.lv.cox.net. [68.229.58.121])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841f8cb3sm1062469c88.15.2026.12.14.18.51.21
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 18:51:21 -0800 (PST)
From: "minsung.cho" <ms98.cho@gmail.com>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH] tests/fetch: Cover short crate names and yanked sparse index entries
Date: Mon, 14 Dec 2026 18:51:18 -0800
Message-ID: <20261215025118.96065-1-ms98.cho@gmail.com>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 02:51:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20575
Content-Type: text/plain; charset="utf-8"

Crate names shorter than 4 characters use different index paths.
Check the index URL for each name length.

Use a local registry to check that BitBake skips a newer yanked
release and does not return a version when only that release
matches the filter.

The following command passed on Linux.

    PYTHONPATH=lib python3 -m unittest -v bb.tests.fetch.CrateTest

[YOCTO #14710]

Signed-off-by: minsung.cho <ms98.cho@gmail.com>
---
 lib/bb/tests/fetch.py | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
index 5338c7a..e54dc51 100644
--- a/lib/bb/tests/fetch.py
+++ b/lib/bb/tests/fetch.py
@@ -3023,6 +3023,12 @@ class CrateTest(FetcherTest):
         self.assertEqual(ud.versionsurl, "https://index.crates.io/gl/ob/glob")
         self.assertEqual(ud.crate_index_format, "sparse")

+    def test_crate_short_index_paths(self):
+        for name, path in (("a", "1/a"), ("cc", "2/cc"), ("syn", "3/s/syn")):
+            with self.subTest(name=name):
+                ud = bb.fetch.FetchData(f"crate://crates.io/{name}/1.0.0", self.d)
+                self.assertEqual(ud.versionsurl, f"https://index.crates.io/{path}")
+
     def test_crate_custom_api_index(self):
         self.d.setVarFlag("BB_CRATE_REGISTRY_URL", "registry.example.com",
                           "https://registry.example.com/api/v1/crates/{crate}/{version}/download")
@@ -3083,6 +3089,7 @@ class CrateTest(FetcherTest):
         with open(index_path, "w") as f:
             f.write('{"name":"%s","vers":"%s","yanked":false}\n' %
                     (crate_name, crate_version))
+            f.write('{"name":"%s","vers":"2.0.0","yanked":true}\n' % crate_name)

         server = HTTPService(registry, host="127.0.0.1")
         server.start()
@@ -3101,6 +3108,8 @@ class CrateTest(FetcherTest):
             self.assertEqual(ud.crate_index_format, "sparse")
             self.assertEqual(ud.method.latest_versionstring(ud, self.d),
                              (crate_version, ""))
+            self.assertEqual(ud.method.latest_versionstring(ud, self.d, filter_regex=r"^2\."),
+                             ("", ""))

             fetcher.download()
             fetcher.unpack(self.tempdir)
