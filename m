Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1333.1798508452264080111
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 28 Dec 2026 17:40:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=h58EDCL+;
 spf=pass (domain: gmail.com, ip: 209.85.214.173, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f77259413aso30042225ad.0
        for <bitbake-devel@lists.openembedded.org>; Mon, 28 Dec 2026 17:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798508451; x=1799113251; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OLA/LHPUjQkXPcdD1tyP6S4tWBU+4tpxMJ51VDkm6lY=;
        b=h58EDCL+JGA5sU3SevBbkBXtfLjcuUkpgfRbre5YV4YDcfaFPSwAXezfwuoO7nQz6S
         3Rs1BC9i23DK3cFm5t9hp3Y5+8aM2mZLOFPFkPfPcWlkMVVBLh2BJg/eX9gVE9ISmZUA
         TrL19xbhhqaa5raKmgMSGPysI/dZcsUFG0PiYfF3TuB0JK+pwt8yIYGDTZ0y6q0WJbe1
         2W+1thtsYUMZd7rENwf/A1tb9cESBspd/wM6yPSUS8wMpULBgZ3b005C4EDUIXpsD28D
         aEJd68WbfcHaqJ2fsFFO5146JVcVbpva9MvwJ/lYsYG7kci4es4eMQblg/vnaUlEsLvO
         TsXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798508451; x=1799113251;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OLA/LHPUjQkXPcdD1tyP6S4tWBU+4tpxMJ51VDkm6lY=;
        b=F9i0Oftl7dF6OmB7Xb4S9fhLdGZEyqEh6ViQEbmA8hL1Kqqc8Q+dGg75ijJc5448iU
         V5ofJO0dq0NQZwgE+z/AB/Ev4y0o1zSJsOtWzRheY8S0BVd3WNDtDgrGLsKJW6qb973y
         28yjdMaWO6gP+2o7OqLZmJQ62bvJFduIIw3gh9orBtmvNJ5eCbHPWMRJRLlu1AFSOaZk
         2T8Bmz7EdthbcottNur6/6NI7oyHFWMtDMbMT849azrYEqWxMevH7oUv2x71zuQH4T7G
         HtL7R3vKoIawAcCAELZUir9dWogsI+4ZWyf1Ut1x5C8ArBtJH32vO6Ls+As5XhAZQAER
         paGg==
X-Gm-Message-State: AB4q+uHKBb2AewQG7nNkDTOtJDVwk4MxWLiwiCLI/Ic3/SXjGDR/CJ1P
	ZeTXjmotsumBCU9jkDwBGTqb38Zdl0bNsH2op+5TaiN8Rn2b2SUPt2kbYoG567neXF4=
X-Gm-Gg: AZFdTZdzi5yANRp90HIgm+wbkrmTcd6Cb+e0fcdqi5b3nw301zlsGE0ilvBJqMs+xxN
	r1q9zyxjzZtdOmY55KBWWcTHwkSaHskcWJJ2OqagjNYWzZ9qyp3if3V3p99RPp/kKsWfBiepF92
	5nBpZYVlgB8qoLD07BRooqoxvTAXRVEieYA+aqo1GnE4KTh/CqkX+CyQy0n+6Sd+shTh+xS2H8l
	J6pVB95nnLWxN2VTj3gZvInmxSg+3rzkYjoySS3535XZzxaSsFzbvnqlY6WbKJR+IEvZnfFdX+b
	HP46BjPDK3XEK+2j7l9ssSE1754K6coUgcx5/5SaUl21C7boGGzXE1B8LmQZ6mDH31R1MvV2Yqg
	ZF74F5c+VxDTn6LB1Mi71e03QLsi3F26LbKMBQ4llZFIVl92iJOCKNxQ3UykfjxsCPuH2AirOhj
	EbYaus/7OMe2C/Nv+Uin5UY75XDv1kX9lfzrrXOluJIgGrPk8kvJbIQ9pZUNqI9piGtsBmH7JXX
	+nwnO9OBFESJE6Od3tUmLAEKEviaeWMKriqrJAcpzn63IpDlMP//V/d0sELK3XIIK8TO7lgfxTQ
	2DjB1Ej9IfjCzdEvVX7xMfislTAxjgLYWVPTTkfUsbh17UGIPg3mhjKkAIJ7+7n0Y1bbjcnQOJP
	Algv0+niujg==
X-Received: by 2002:a17:90a:e7cf:b0:3b9:bbb6:ba56 with SMTP id 98e67ed59e1d1-3bbbb452e45mr16635866a91.27.1798508451492;
        Mon, 28 Dec 2026 17:40:51 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm27203982a91.2.2026.12.28.17.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:40:51 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: bitbake-devel@lists.openembedded.org
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: Re: [PATCH v2 0/3] prserv: add --status, and make --start notice a dead server
Date: Tue, 29 Dec 2026 01:40:49 +0000
Message-ID: <20261229014050.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201154024.6-1-bbnpreetsingh@gmail.com>
References: <20261201154024.6-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 29 Dec 2026 01:40:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20664
Content-Type: text/plain; charset="utf-8"

Hi Richard,

Gentle ping on the question above. The series still applies cleanly to
bitbake master. If it broke something, point me at it and I'll send a v3.

Thanks,
Baban
