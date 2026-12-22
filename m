Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.69902.1797925250985149462
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 23:40:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CkWJKMR3;
 spf=pass (domain: gmail.com, ip: 209.85.218.41, mailfrom: moczulski@gmail.com)
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c567aacc198so90842766b.3
        for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 23:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797925249; x=1798530049; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SIJ/gDa8rhe5PFRYFK08oHKh/iiKLY2CXzR0oTzIMpM=;
        b=CkWJKMR3szfP67HtvNzH/PSpOcQYTplZy6MjXXU/IkfetfbeEPoZGKbZoVNJv+nsHu
         2bSHSdE9r2Np63eY5uOaI8AwCLmLxnlEpQeLKos19XfufFRH8GMBWxlaI6GazaR4oJsu
         7FnOZpxj3awvwBLVml4DXHn2aOdgdswffqHieltHJY7hSiyXiQoDE/bR2EV5gRLZ9pUf
         zptVPUbY0FFowNwu0FdxdCiGmhhTE9URZ1gdeYbVNzvld5tNzp+n21mup93jGjpNHUN9
         tBm0sbzI+lf5Zl0/kzAfjyxLP0DeddaeXKNs0dVrd69yu0mtrtnrTE+cMdboiwUDMkAh
         +8Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797925249; x=1798530049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SIJ/gDa8rhe5PFRYFK08oHKh/iiKLY2CXzR0oTzIMpM=;
        b=lqEmZdQXxjniHyBj9rczonZoYlMUuzVx0QlLeMkQruoDqakOqAJlF66rK0O5iss9ii
         fOUcsreeX8rXoCZVBDpez0NlEidqkpZSrMx085TQE+eyG8PzbPSfaI+7X2NqUiMu/rur
         H+TwTj0DaxyB3XghhgW/Y5O/bFwlB/hh19Nvw+l/HSvDpEN8XxrqcIzKAqCqpoZMLO/q
         jpcv3chMJmF3l0IJsZn1bA+gHeIJXjd/WZ5QO+bhpO6uYAE30tSRupvr0JizgDLNN0QD
         O5AVJHeuqSGX7HOec+FdHX8t3NsWeKTHGufuy7r2e0L9Ghyq1oIn8FzmBUzqxy6eKAHD
         Io5w==
X-Gm-Message-State: AB4q+uGwmz1yIYvqZWubp8d9TN+eL4fNL7zx7cNls7Bhti1/V8nxFSij
	q4bfi3M5C0tNdQrcg7eHbxlFTTE1vkBVvdhCY+SyEWhDd7YzcaUH8m9L88Iu3Q==
X-Gm-Gg: AZFdTZdrgm5q4GL6zvV09sK3WskMwh0Z7ouHLR29vHvFsYcsPnjH4FFg8VIsOk54KWN
	arXGrXNhGVfHMZuAk4YBahP1SVJuWDntB+zBqZ8xEj0qvdOcir06SHPjdBBlxVxXgMJ1AQTWt3K
	MhorUUOVS/NgQx5i9lXkpBsFi10LNfFz9qbC5rFzi7gYyS00VgHehQidiap278SbC0jBbjtxSP1
	/cUpgjmKywfWfhbfOXjeSrhqot1ZHLf6ghUcMzo5XtTXFjwYInA0LVhzrOVMKAjrO0goXvA60Ma
	VQJyqgG6v0uozCHl+PuyxcjqEkMekPXxDYrSdirTrrgFnrrhVqbDIsNtpV4QBtni6PQC6mtBXxu
	W53CQA4mWe4Bj8Jr5Khf0zikrYZex0OgfJq6l0HYHsmIZFwpN47u1KhhCuuSA2rQJff9gH55X7L
	sPeztFSHgR7gsPYH6e0l7d8tvpXcsNoFaIbXwyDaLzSbkpUh8Pw+0x0mgAWVaeCaDhvBnCX1Bej
	rVlJNFbSx5XQKz+fduZ0vo4rtvowjSqwqnGTXk0vRiL8i17LYLnkP/ghH1qXQuWqVEA1rytj7oD
	2EARWZhgdeEz2YIuwO8zr5bcBsIGT1PFiq/UGjYXhRl9L2sJwkwI7KpJEHIwXbWVzqyRoQiauEU
	csBa9edMHufo/l7N6YE0vE6IJj/KH8rfHqKupcQ1y
X-Received: by 2002:a17:906:99c4:b0:c31:8cfe:9a25 with SMTP id a640c23a62f3a-c59ea7be981mr67547466b.9.1797925249177;
        Mon, 21 Dec 2026 23:40:49 -0800 (PST)
Return-Path: <moczulski@gmail.com>
Received: from bartosz-moczulski-eq-1861 ([2a09:bac6:5068:295f::41f:8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f332asm226335966b.40.2026.12.21.23.40.48
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:40:48 -0800 (PST)
From: Bartosz Moczulski <moczulski@gmail.com>
To: bitbake-devel@lists.openembedded.org
Subject: Re: [PATCH] fetch: Let gitsm submodules use premirrors with BB_FETCH_PREMIRRORONLY
Date: Tue, 22 Dec 2026 08:40:38 +0100
Message-ID: <20261222074038.721144-1-moczulski@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211085905.74876-1-moczulski@gmail.com>
References: <20261211085905.74876-1-moczulski@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 22 Dec 2026 07:40:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20647
Content-Type: text/plain; charset="utf-8"

Superseded by Tiago's v2, which combines both patches:
https://lists.openembedded.org/g/bitbake-devel/message/20638

Bartosz
