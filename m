Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8827.1797422306611664476
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 03:58:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=do0Opxge;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.41, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so18804935e9.1
        for <bitbake-devel@lists.openembedded.org>; Wed, 16 Dec 2026 03:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797422305; x=1798027105; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kguO3Yykk0DJdhZlGxs9rwmseuJoL9UMgIgbVhvJkMg=;
        b=do0OpxgeKPmYmD3Fo4rJGzarMYGBNfOzRtctDTbcMDT9PX8KsF8ESYeUiMQel7KAqi
         obGG6ip2cuqT9Ht4DW+5PO7mDNW+KVESlf5jgCUWIYc2D3n0F2kLLHZhL/D+78bCdpWY
         6Uf2G+v/BeB8cGMTM8gt9X7mOD91bh6q/pIFE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422305; x=1798027105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kguO3Yykk0DJdhZlGxs9rwmseuJoL9UMgIgbVhvJkMg=;
        b=qCDpKRAZgdMAIWGzugwp8C3UiIw7DV6+GY6SLbFNg4E00LxrHWYmFk/ePyngTmrOwI
         Mytgl6NQBYulZsjm3wASqxN3mNMVAPQo6zR+QYsakZEQU6no+NCwpnRQT5dNNvfknYlB
         +mGP58DPGsZV7LxWyeJn21qFUsYgG5TGiXCg6AJ+KQe5LsV47ybWkQ4FZ2/2cgTh717Y
         da5Fqb/PpZDEZ9IFs/nLSTJWb1fXgxwCQSYHhIMEhSb5890mGuSFmHhRmsYaLvdauKSc
         97SCvtjex2YJzr2MpQ4FoszWhHqOsAXvNqhZ1DwUonjIOQqYl0A6pqhBLPNDXJhLrcPt
         7y/A==
X-Gm-Message-State: AB4q+uGw2JQqao2I1iHA42UKMvecjgKgoKylQfmG3SdyYFCinRvYNVUa
	/wCra8zEziCp/jKYWTM/7zW62dOCvW7c2Hoi3Zz/a8+dWzDbvHNY4GOF8f4CxPgXsTAvtyqfCTi
	vxKAOVys=
X-Gm-Gg: AZFdTZdChpNJVkouPa38cr/gzqmnsp0bR/L3t04M2FUJCc74T9gsOCuNdF1gGYtAlE3
	MED4+hxYzE/7kptF9oQfUVBwfepBjl7RlNmKU9LO19oIU+74bP5F9S/jI1nMxou/ZH+E9B6IpNe
	/1NvynTi1uSC9Gs2Di1sBnRfp8yW2Lzxc9Ezz+fS+gnycKjnloy264cNP2JkMF8agoLM5Jjm9ln
	X4HGunNAtnklY1KxVqfe8viRu7iLuVRgoS1I7224Nz0Aq9vFyd2DsXTEycsd7GgzyRWRY/N0dg2
	sFRjEM8zHyhHyMFkhGzEojJv5flZwG9uFfbuqAzXWbxAYupf3TcN6RlQU8Nsfe/opjl1+KlAWoo
	IGTkpHaVRR7K+bSGWY2hHNYK+zKaTuiINC2D4HuP9ZF368gkzdGGYbhfGu0zPfDAr/ErWIai3s6
	p46bcCHZD/gE1VxiYTTa1WENv7Y7j/w/AWqHVXZrUIF+aTLnwP76SZHTd8aXMEUEhOYxKrCmQkW
	TX9QkKhcCen/7p0a3LWrFAEtmZ2mIU0oGC2p6i7bQc9BGhmpimsdLnzJpBuY5k97Px1lia2x/EE
	OiXd0R9tXsdp8Rd/MD58df4+TfbqdtGhsid63hGDMnU2ZYZZr5+xMuOLHAdwMMI9CZAofQF5zYQ
	MLgY=
X-Received: by 2002:a05:600c:348f:b0:4bd:8110:259f with SMTP id 5b1f17b1804b1-4bd936ccf4cmr37495465e9.31.1797422305122;
        Wed, 16 Dec 2026 03:58:25 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5e11:811e:ed6a:deef])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm5225055f8f.35.2026.12.16.03.58.24
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:58:24 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH 2/3] tests/siggen: Use a boolean for SSTATE_HASHEQUIV_REPORT_TASKDATA
Date: Wed, 16 Dec 2026 11:58:21 +0000
Message-ID: <20261216115822.1130911-2-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216115822.1130911-1-richard.purdie@linuxfoundation.org>
References: <20261216115822.1130911-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 16 Dec 2026 11:58:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20594
Content-Type: text/plain; charset="utf-8"

SSTATE_HASHEQUIV_REPORT_TASKDATA is now read with bb.utils.to_boolean(),
so set it to False rather than "0".

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 lib/bb/tests/siggen.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/bb/tests/siggen.py b/lib/bb/tests/siggen.py
index 0d9f5a36b18..7f65985a1b9 100644
--- a/lib/bb/tests/siggen.py
+++ b/lib/bb/tests/siggen.py
@@ -66,7 +66,7 @@ class SiggenTest(unittest.TestCase):
         d = bb.data.init()
         d.setVar("BB_TASKHASH", "a" * 64)
         d.setVar("BB_UNIHASH", "${@d.setVar('EXPANDED_UNIHASH', '1') or 'bad'}")
-        d.setVar("SSTATE_HASHEQUIV_REPORT_TASKDATA", "0")
+        d.setVar("SSTATE_HASHEQUIV_REPORT_TASKDATA", False)
         d.setVar("T", "/tmp")
         d.setVar("BB_FILENAME", "test.bb")
 
