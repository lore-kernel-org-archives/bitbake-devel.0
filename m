Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10289.1798032616987522548
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 05:30:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VmEUKOcU;
 spf=pass (domain: gmail.com, ip: 209.85.128.47, mailfrom: stondo@gmail.com)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso12729235e9.2
        for <bitbake-devel@lists.openembedded.org>; Wed, 23 Dec 2026 05:30:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032615; x=1798637415; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VnMiISo015YcGc+XbemfymRDecOJnGzq1HwUi8ti39E=;
        b=VmEUKOcUG/ujGs9fWkO9/UrXFxVTWxP1sRQyd+4a+5JQ0l2wEmHw4sciuNHsNOfom9
         5ePBa8iSpD6ZqhWEJIBc+XDWjlj3MnGWVJ5bFCTvxoBVES0IE0pRltk7HjiPE/OLMDdf
         KJXRxnMXuIkGX8I8AOtEAkvcSnVDV1rz89M+/I7B7ed9A3yvDBzMSWtnqDQ9nx4XMJsz
         CmwXSBkFff49lDBffR/qUeWJ9C39zmSpmEVI99dqz6BhkeaHEDID3QaTChcLKnSXHCmE
         Ys+t7ZLgA4s0cPB7Y0iWSblmL4OXYtJrTGg51eGqrHAmQDK5gRQCJmjSf7KFWIOBBYqh
         1xeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032615; x=1798637415;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VnMiISo015YcGc+XbemfymRDecOJnGzq1HwUi8ti39E=;
        b=GZpUbRJtRhQ66B3a+o87csBblP8/blv/YqW6A4IlZOI25K+wYqPn+EFUtivoTeDUyX
         BjzKZjU2nstMTXasoyQfquApAkCh2i5Li4vP6pG2WwEQF4ooXzOQhtRCJ1WQfsbcS3D9
         5D0SkQ2Uh1VyQkoppAjp1/JWP+3OZ3IW+P1R5sG41ys1BvvkuJhJstjjYYIBLNJnN/td
         qAqUuKAXLCJmF2exET3he+YzmwkTsH9hMPcvh+pCyv09vkho6Wy2LzdML36aYY1e578Z
         DO56oH5VqRnfxKJVkN7KNIodIoJinITnWFyhWqoMi1nLV+Qor9aq2RZkp58NJLdmWSKR
         VAMQ==
X-Gm-Message-State: AB4q+uEvMbDS4Z5ofEuLe0SddvOkorAS0yf5eUIjInOIqD02sjOgTlAr
	IlX3LhM+/7LAzu8gA0AuxDAK8oe3ZwbFF6VvsjsXAjlalu/+qd20hh8mpIUjww==
X-Gm-Gg: AZFdTZcWV9iqJJJ/MUVA+2t65TZtTYrcH4Wwfm4Fxw9UL180ZNhN33WirsRe+cDk/CR
	Qf6rujYbP1GHrePxhDtgzTSGegDMbbEErqA8OwcdFgn8yHQGtCLz1Lw7IXrf5/9Wob8kuPgFvCw
	F376q6bmlpoFy2+wxllgYdxikGIhhBzQIc3O5B+aT8FcbfIrLeU8/cWwxficZ6D3eKQh/rQ2Q8B
	HNgixobOg4Uk1sSiTHnAnYs1xABhGWADPveYO6wj1Qw3x3LfroKV63fJyXzfs9ADE4YwRAubYoa
	dkXlKg5Do63SVUtnIBKXGDghP2Bh4k+HK5CdvljX8kY4UK1l1UfSVraXutip8Mivy5KnXH8cWnZ
	XOQDXiafbzAjqRWhBBHmtLLSxG/uVYs81idJlg3JW5sSQ3BpyqgFV3R1uV39JzZ1nH45XVcDFAy
	HrzimBA9RKEg5ttCGz3sD5Mfz7BRSw0sWvzvJRBpxIVpCGbBWR4iiM9ZPPqaDgn25iaJzyiVBKt
	z9yB9Upzm4RPIchAlRdVDJ4Wu+RQZ0EZSp2gzdofqexi668wxTNAEvnFZgokZUHQVG6Jl74Q+wJ
	d8B73j2DJu+SYMSBMMgGlSJzuWHBHoBP/ZVnDLm1g8rIyL+yNljd8y0=
X-Received: by 2002:a05:600c:638e:b0:4bd:8006:aefb with SMTP id 5b1f17b1804b1-4bdcf8e49b7mr104815435e9.28.1798032615383;
        Wed, 23 Dec 2026 05:30:15 -0800 (PST)
Return-Path: <stondo@gmail.com>
Received: from fedora ([165.225.94.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm362255105e9.3.2026.12.23.05.30.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:30:15 -0800 (PST)
From: Stefano Tondo <stondo@gmail.com>
To: bitbake-devel@lists.openembedded.org
Cc: Alexander Kanavin <alex.kanavin@gmail.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Thomas Perrot <thomas.perrot@bootlin.com>,
	Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>,
	Peter Marko <peter.marko@siemens.com>,
	stefano.tondo.ext@siemens.com
Subject: Re: [bitbake-devel] [PATCH v2] fetch/npm: Build the tarball URL without the npm executable
Date: Wed, 23 Dec 2026 14:30:14 +0100
Message-ID: <20261223133014.1181015-1-stondo@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CANNYZj-QL0NjJmfV_pqOMGOhbOxDw7dz9ETAUEqZ44Z6KgBsgQ@mail.gmail.com>
References: <CANNYZj-QL0NjJmfV_pqOMGOhbOxDw7dz9ETAUEqZ44Z6KgBsgQ@mail.gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 23 Dec 2026 13:30:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20653
Content-Type: text/plain; charset="utf-8"

From: Stefano Tondo <stefano.tondo.ext@siemens.com>

Hi Alex,

Sent the companion OE-Core series:
"[PATCH 0/2] base.bbclass: drop nodejs-native from npm:// do_fetch".

1/2 drops nodejs-native:do_populate_sysroot from do_fetch[depends].
2/2 adds the plain OE-Core tests: an npm:// case in
fetch.Dependencies.test_dependencies and a new fetch.Fetch.test_npm_fetch
that fetches and unpacks an npm:// recipe. Both pass without meta-oe.

test_recipetool_create_npm and test_devtool_add_npm keep their meta-oe
guard because scripts/lib/recipetool/create_npm.py still calls
_ensure_npm() to run "npm install" and "npm shrinkwrap".

Thanks,
Stefano
