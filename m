Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9736.1796859828078330410
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 15:43:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=DQwudjxN;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.42, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so764425e9.2
        for <bitbake-devel@lists.openembedded.org>; Wed, 09 Dec 2026 15:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796859827; x=1797464627; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ovxgnFs6wWb40NGdYuGGMlsguwmtddjVqONWEZvzMoI=;
        b=DQwudjxNBFaHcVBOGWoSnaqVVCmBtGM9E8Mk5fxFTNvVL8CcXDPelk5mCT5RDv+J/A
         halGw1+JZgTypnVnic+I/PJhuYeg35C6jisAUr6m5wc5NsSYiST7ToF1jmcz1m3VdsBY
         JIEwbT1YFxr0F13pZx77e0BLSEemwodG3WsVs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859827; x=1797464627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ovxgnFs6wWb40NGdYuGGMlsguwmtddjVqONWEZvzMoI=;
        b=JMITZlPqIHPjoD/nJohFW1yjD7iPqZc7WWAfm7kkn2oSPxcppEZCjfGyl9ytZ/2s/b
         aYU0tnaj4uIvaKb3DUpKq6r7PoYyQsyf8A/wNbWbkBu337nW39hYIoYYKFwQsRxdviGr
         DPdvH1N04EfzkmpGCznnKeYZJkNC9iHRA42NKtbpFI578YfOgMQxtSplpTR8G+tlgxpC
         PP0fh/yENecd95e7yadCtu4GJ6FT52PCD+6eomxEMYd4MiRaPp7TDnpzc7azLMgz/vxX
         VaIn4iHr8UVlq+aDdZINejfEfRC+O2ojGih/iuv/W4+Ylm2/6moVLR5GPQgI3biMMg2v
         kwMQ==
X-Gm-Message-State: APuU4Z/oa2vy60faYof0QzJghQj4e6Rkv/ch/aOFlcIYQFQvGNV6umKw
	lpNJZU3F/1bFGbXLjlFdN8LkCrG+KdwoMRYSqtmFxVb4b0oYbIe5pCm+qD8Zf8A5xQ1Z611m0im
	yIBig4KQ=
X-Gm-Gg: AZFdTZcN2IgTrxGTF4BnDvSFgUSyJOgkru+w2Z4vtrvEZhQvW0ewedmR9ktmQ+mTFgm
	hXGe6yijs3biwZTbfcAMiy9S8PlO7vVkNec5NrwqTR9iVlFq+ttAwqwiqe6yQBgWO7L+F5ubqjj
	VUJUDGPMdtpCKzG8KE5J0tHijRykHQsZ7IzqONcvN2V7TtI8HgEGN2U4p/ilus+RpE7MmOMsCu6
	VMdgN/6S/5ITmyy45QNKLwoT5o+WdqDtycU1ZINwUTPfk1zRyiqnKHQntA1jPhVSKZkxnd/QUIC
	Ilo4bUQHAgzS+UxmIx5NMACfjpEytTJUCud+Bo3DpV6/9P1SZ14rm0s5hZAUpoYwo1g/ZIFEtGn
	GaKkhFlp4mfuiV1u03Nu7yp3yegozAgv7a18DwMGzJBVgKbYTeh/Z8EQwxyaRyDW7Ga9tzPGYno
	eQ5j+zGzyM+vxaUKfV7Z3OHQ1SUTO4mrlgmG04bu8wqz3670NNFZT/j1xEVwiSwBjTbvwjpnjYV
	wsyRht36PAUQGp3y3Y/elzGTWGtgGB4zPZ3n5EbS0MF22ibLsHrzlu2ZgF1J8CDIFmtygVSkQz+
	XMFMtQO7STDyUXpINNcZjhGtdrseutmJ2kE0mRlavJAwSfGIUnH65g==
X-Received: by 2002:a05:600c:4eca:b0:4bb:f744:73d5 with SMTP id 5b1f17b1804b1-4bc0ed40570mr76130225e9.18.1796859826615;
        Wed, 09 Dec 2026 15:43:46 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:0:fb9e:1a0a:403d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a975066sm14554345e9.1.2026.12.09.15.43.44
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 15:43:45 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 2/6] tests/data: Add test for cached "True"/"False" expansions to booleans
Date: Wed,  9 Dec 2026 23:43:38 +0000
Message-ID: <20261209234342.1546612-2-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209234342.1546612-1-richard.purdie@linuxfoundation.org>
References: <20261209234342.1546612-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 09 Dec 2026 23:43:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20550
Content-Type: text/plain; charset="utf-8"

Check that the expand cache correctly contains the boolean return
values rather than string values for "True"/"False".

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 lib/bb/tests/data.py | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/lib/bb/tests/data.py b/lib/bb/tests/data.py
index a2b0f43cbc5..1de7500e1a8 100644
--- a/lib/bb/tests/data.py
+++ b/lib/bb/tests/data.py
@@ -167,6 +167,17 @@ class DataExpansions(unittest.TestCase):
         keys = list(newd.keys())
         self.assertCountEqual(keys, ['value_of_foo', 'foo'])
 
+class TestBoolStrings(unittest.TestCase):
+    def test_bool_strings_cached(self):
+        # Check "True"/"False" are returned as booleans, including when
+        # from the expansion cache
+        d = bb.data.init()
+        d.setVar("T", "${@'True'}")
+        d.setVarFlag("T", "f", "False")
+        for _ in range(2):
+            self.assertIs(d.getVar("T"), True)
+            self.assertIs(d.getVarFlag("T", "f"), False)
+
 class TestNestedExpansions(unittest.TestCase):
     def setUp(self):
         self.d = bb.data.init()
