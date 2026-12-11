Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9169.1796985787217037421
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 02:43:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=HIY8fWfQ;
 spf=pass (domain: gmail.com, ip: 209.85.218.54, mailfrom: moczulski@gmail.com)
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c527383d51eso88175866b.0
        for <bitbake-devel@lists.openembedded.org>; Fri, 11 Dec 2026 02:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985786; x=1797590586; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w6QxNsPlfPq97YoRB4Vbg9AgqZJGllwL0NHGkQGXE1A=;
        b=HIY8fWfQh8bRtkX8iMuNWPNAkOY3uWxiigpS/q9kKRaOmS7PHDHyasd5F5PXTKO2Sz
         DuH+WX6UcyO1kRo383EZVdeE6O3Nc/PNnRvNtbxTsaNA5gF+Z0VL8xx94WL/XdUDzZGb
         n6imOyM8x2TckWRjVDjBnlnop6VJL0e0LY55Xfe/cHSmTG9QA0AOCOIbNijhcVowwcPh
         hL+I36uNVVptTxfAuRn1swQQyNMMHNRBh2yUrG22Lt5zrwPSqLzrpFKx2AplcXgVbSxV
         I8kQof4SEYkPJSU+sCrDfGsJ09+wQlVOlnJOKORHkOdknwe0mAh0QxeBP3npXpjDOZEb
         19AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985786; x=1797590586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w6QxNsPlfPq97YoRB4Vbg9AgqZJGllwL0NHGkQGXE1A=;
        b=j8AGwhFFImox89O9zG8taxwDg18mupcq8FKNoRLBPnBZGSKqq8FRHpxdwpnCFrd/nJ
         WSPa05EUEIAk997Xe7y7KXT5lWFUsFAJVulPW5hXk1ny0znRoDKi7F90sDTL/fWo6X4j
         7aToLaYzrcpYYGNVUqYGbFAz3qFLO6hn6RV/KnyEv972FiwX//nU3CtH67F4dc2AcLn0
         pN0pI2O9E0UsL9iQZesTyfm1T/iYWR8lo5gB/kgDj3EmjQGzl0v5IoqhZyEmfnuMb/7i
         mzbU+YThrBb2/SYp91hRGFbX333EU8kxw1iaxI2ESthiWhuyJ+Z8p6y50m4LGW5Kai4x
         1M2Q==
X-Gm-Message-State: AB4q+uEcJPof8eEwXs3CszTd/zOPhyit8zf/WRGuhKQieTe2yUupNgnK
	2bqpApn2C2plsD8NmMRZ3KKWutIzoh8OVf4TDNLLlVKPF4GqUZB1Gq/EgHLk7A==
X-Gm-Gg: AZFdTZfP8XO0QjprwO8h03YlxwsxdvvGl/R1J++Tmore6+sm6T3uOZyXJznvZYH3ExN
	FKlzKKZml3MaWUe7lkfSmzMSiP/M31gF/LeQhjDSrHZCl5oTMEdPvB6wbUd2hZdt1weli0zq3vx
	SNQNsFYy2hcuMcDCfs/jZRViv9WUjP3VAjem/SXdKj4vKQDWAz4n6Gymt9AhzhJta/v3x6+8jZI
	2NTCkgfqHoC/qRBBpHGbj6962tecqb6bMwaKaQ1FDR3tvLK4HGhokoMfD2BOHY75hFcpybmP0P7
	UNENYoaozUDB13azNrabsfFz5jWQaDGc+cqLmRmxW2+KsNGTYhwtZTj5XgCQQEWaH+tmdwudYzS
	4XexGbRa/h/Jra9Cs2/0dYTNhkmiy+TURz+bp+atFfyxz7bExeR8ZhTy4qPi2ACwNtFsApRDc5N
	rUjvOgASX3ZbHfSvRDqp11rEhOqa9WtAaVk2drONF4H2A6aL63fzWaMndYPQy7f6xTarS8DKsq3
	DerTU2RRZTvyuTuaih9KM4DepZGtcjgvs+PSB9EnM/qdz7kxmoQRgXTX90sRqHKAtIDF5KLGYjG
	ly5nxU1HYeAB7BR/sAU91De5BLvZrhpJZSEeHL2oERf1Ze3zXrgQvsZZopmko/judAGjOEI4M5Q
	ZmfhSHcZz0DBKCkkTiQ==
X-Received: by 2002:a17:907:9282:b0:c42:4557:4532 with SMTP id a640c23a62f3a-c55d6eaba9emr90084466b.5.1796985785408;
        Fri, 11 Dec 2026 02:43:05 -0800 (PST)
Return-Path: <moczulski@gmail.com>
Received: from bartosz-moczulski-eq-1861 ([2a09:bac6:5068:2dc::49:21a])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc65e6sm66779466b.72.2026.12.11.02.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:43:05 -0800 (PST)
From: Bartosz Moczulski <moczulski@gmail.com>
To: bitbake-devel@lists.openembedded.org
Cc: Tiago Vasconcelos <tiago.mlb.vasconcelos@gmail.com>
Subject: Re: [PATCH] fetch/gitsm: Fix submodule premirror fetch with BB_FETCH_PREMIRRORONLY
Date: Fri, 11 Dec 2026 11:43:00 +0100
Message-ID: <20261211104300.3927882-1-moczulski@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204132502.306778-1-tiago.mlb.vasconcelos@gmail.com>
References: <20261204132502.306778-1-tiago.mlb.vasconcelos@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 11 Dec 2026 10:43:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20559
Content-Type: text/plain; charset="utf-8"

Hi Tiago,

Sorry, I missed your patch and sent a fix for the same issue today:
https://lists.openembedded.org/g/bitbake-devel/message/20558

On current master, each fix passes the other's tests. One difference:
yours restores BB_NO_NETWORK for MIRRORS downloads too, and a nested
submodule fetch inherits that. So if a submodule's upstream fails
without a network check (e.g. a stale file:// URL), it is downloaded
from an http:// MIRRORS server, i.e. over the network despite
BB_FETCH_PREMIRRORONLY. I have a test reproducing it and can send it.

Yours came first, so I'm happy to drop mine, or to help merge the two
(your shallow submodule test covers something mine doesn't).

Regards,
Bartosz
