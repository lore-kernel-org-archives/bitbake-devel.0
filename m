Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18869.1797508375311065525
 for <bitbake-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 03:52:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gGTVvJ8n;
 spf=pass (domain: gmail.com, ip: 209.85.210.180, mailfrom: yamane07ynct@gmail.com)
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b271e573adso308168b3a.2
        for <bitbake-devel@lists.openembedded.org>; Thu, 17 Dec 2026 03:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508375; x=1798113175; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2V4IK71m/NFVhqNoXcE0QkOND+p45rawBj0z/aiNeFg=;
        b=gGTVvJ8nTc/34pA4GpO/zRvxe8qT8eBRXkD7phvzPs9GKzPk01R+B+reC7C0uo2o8C
         UvufWzqvuOzRrGKEnmWDyhmZQTP15Ga1ZnXh1/WbTidHohCPllVdzjU7xg91DUPkXM/g
         hN1/jsbc6HGcu5vCt8Y7NFxldYKKts1+ZynrStJUGTBy4a4/F+9IrpwdshIHB0T6iDcU
         iTnP7URUx8wmOzWPsvCaxpI9vaS2IErG9fux9Im9MXvH7aGFo1MbIUENNgZKoEm5Ybf6
         AnF0WVzQIK8x5VIL7hgxMZk4vDubIWyQoP2PwnDzX3oQNzjz/zznX/VQ5+YLEcQJSoID
         t+Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508375; x=1798113175;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2V4IK71m/NFVhqNoXcE0QkOND+p45rawBj0z/aiNeFg=;
        b=ZLJjJX9ShcJnbxwRryl9O5V8fYNVp13oJES+0y0zD8ImBRWBWUZFwhvx6ODye9KpeZ
         cFi1QjAsJpipMUXkbZzOYSsobbUu/bhYQuZPCUVZPDG86Gt2UxGdPjMcmpT16GzACA5l
         QFP4dgOx1CLorsGpI6ZhPtHoxdVX3sWpTbLbd7YCrOUTQZqpJj2ocuIhrSqsHvsfjTs0
         OXGdgOFX/3k3pSYjyakPru64+rT65BjSrLtKzgh3YJ7YgWBL3WOdwpBCh6e6u1y2F87A
         Rq4U4iNR7ao44jfG1wRaB60XfLaPABl4x/SQNXDQqNMOx8endXuQCWfIW8c+7gzONm0Y
         9jaA==
X-Gm-Message-State: AB4q+uGsKESlhPQW6v6C0v+lG+XRRGNZ4crFKMaXqTkFQZJk3Sjqfquw
	TmfxULIZRR+PfX8fXdtYMO/3YpTZVolr2iMr/TA3CWQFrtaZY0fP2F5zK5dkAaDX
X-Gm-Gg: AZFdTZfEbbaLCe7HvOxO3G1BWhbjc8ow1jd0nDr1h3MsfN9pdSWvDyKVRack5SaGjtn
	puZ3Kw8Yt6lmUzWICZ9ViGIjenJbJoE3xfnvg8f0VAR326hLDXA17bao24L4/y2PWTlOLvODg5v
	FCQN95662EjH298NWtxFH8vyUgTo0vZviAM4go0e/n03Ec+Eoh0O85eBZoQdtK/ivud3C9vHNUb
	586vwJmtVKyykzg2YTPTKfnfBq01/J8JS12HbdZq7ZUzuYA6Om3Pazb1zDwMkCvPlMrariQj6+0
	Kf6JCJxL3PzyAfaO3OUqoRpGPOggH4i3Rusp4q6OFjRkbzs91/5scrSLFBicVVpJw3Dhc39o2gx
	utjULLTJGB8sGsBNFR5IfMi/ovM5L80m5f4WKJzS9/Dl+BzUUP5Eo+EglT/hu+yINXcfu0NI57n
	PJcMuvj/xk4u94qhhqvlZsKSrmOnX3J6N1biVNsShjHTBdqn48wDPoud9YiUpGHgHGHvBxrLtt8
	2P00Y/xl/dRjoFQDXbLPp5gV9huVlbM69XFY74qfA3eX5gm7umI1t39C80dNayaL5XY5RAgHPsJ
	Ua8tz+OCNVwJPO8t6h5X+yN2Vn3g4Q85TelS9FcV0cFFh5ZaxJIM9D8X6oXiN9or+FMxmAy8
X-Received: by 2002:a05:6a00:3c89:b0:8e3:b1f9:17f0 with SMTP id d2e1a72fcca58-8f210a11955mr1321506b3a.28.1797508374578;
        Thu, 17 Dec 2026 03:52:54 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm8105341b3a.53.2026.12.17.03.52.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:52:54 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: bitbake-devel@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH] tests/fetch: Skip test_annotated_tag_rev_match without network
Date: Thu, 17 Dec 2026 20:52:27 +0900
Message-ID: <20261217115226.1461860-2-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Thu, 17 Dec 2026 11:53:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20602
Content-Type: text/plain; charset="utf-8"

It clones bitbake from git.openembedded.org but, unlike the other tests
in GitTagVerificationTests, has no skipIfNoNetwork tag, so it fails with
BB_SKIP_NETTESTS=yes when there is no network. Add the tag.

Tested with BB_SKIP_NETTESTS=yes in a namespace without network: the
test is now skipped, and no other test in bb.tests tried to reach the
network.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
 lib/bb/tests/fetch.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
index 5338c7a30..efdc4a102 100644
--- a/lib/bb/tests/fetch.py
+++ b/lib/bb/tests/fetch.py
@@ -3830,6 +3830,7 @@ class GitTagVerificationTests(FetcherTest):
         fetcher.download()
         fetcher.unpack(self.unpackdir)
 
+    @skipIfNoNetwork()
     def test_annotated_tag_rev_match(self):
         # Test a url with rev= and tag= set works
         # rev is the annotated tag revision in this case
-- 
2.53.0

