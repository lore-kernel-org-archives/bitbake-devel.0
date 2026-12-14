Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.68980.1797226006270204223
 for <bitbake-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 21:26:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@wkennington.com header.s=google header.b=uraI6mkl;
 spf=pass (domain: wkennington.com, ip: 74.125.82.178, mailfrom: william@wkennington.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-389abda70cbso3834489eec.0
        for <bitbake-devel@lists.openembedded.org>; Sun, 13 Dec 2026 21:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797226006; x=1797830806; darn=lists.openembedded.org;
        h=content-type:message-id:date:content-transfer-encoding:mime-version
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TJznpnedeplMsO5+rnfBP19vS+qIC2K6diMSwOjkM64=;
        b=uraI6mklVLxQtuew23azduBZV9hstcxvzLinpLAwpI8syrS24fuyP+NLhowGdADqir
         f02yyaS2ygtwbXdP2z60GvWV10APNB9zX0smaOQjJPZIZUcDBxpKntdH5eqx97sAIvDf
         SVzrZjKIBiNRMbtXEDxZZpcLLsyEPeWHCmP9ZdhJpc6Ef2TurfLqW1uc/ZRPZaUEsxld
         zR4JhVop+2NZ8bo+0vLAj45gUHTpvxIsWWtBXeGYlvdMQwR1fyKZ3p2WcDcUkYXu3zKu
         XxGvumMimdg3gCz14TjBSAx7xXvH0BWRxmFm/MrbosIOi4FjYo91S5RsWnzf+kolMXow
         33oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226006; x=1797830806;
        h=content-type:message-id:date:content-transfer-encoding:mime-version
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJznpnedeplMsO5+rnfBP19vS+qIC2K6diMSwOjkM64=;
        b=npnny6bNZTRVTdro8seDp9mSSJomzi+vFDVi19+ZlU3zVQMewoZ9ovS52tsH5sTXkr
         ygNZZGhUevkXGqOjltO0b1EkId9ReuVkFsuTStpKyHJtAqqWXVClbSsJVI9GWf97+bVJ
         T/cJXr7cSt9bNyW4Pm+BUh3EvwhqYdO6M03+EM1AgU8FEaNGVMAUjfCVMTVTvx3cjXq+
         OxFMFFwVsE5bu1umwVi1tzV1up0Xz5krtMLvym6UBD2qXYRBNexqOcRN125KAltzimGQ
         qs2Rda+m7coXzu9nQSYE1ytnju0TM3E8jRaCUZDTZJH7QOgf+x+ZhUDsG6eSmxevqiN6
         dI5Q==
X-Gm-Message-State: APuU4Z+YynMl83zwM0V8Q6CTKhVEEs1zcSh9LtunS8RcQI/RD9K/OGbU
	45XKqd8H6XA4WMgRyJC37nkaKSg8FcmuKlsydCeKMotcJ6BCRYIhD4wV4V0CleKj2v7CO+cRMes
	fvVu/Sys=
X-Gm-Gg: AZFdTZdX+DYTM6j0/eGWpSh8gtkyE9swQXpjLBj7ZtNiX3Cx8kaBMB6/J/b8sBhU6dY
	hO+s0sxPmzyJqNu71YXjNiYHX0HK3uFxRuMwktOCnn6A94mnWKyn4MslFZxJwFHCKUIIXKP4ToU
	2iQ8QAJqmcNt2AvnGr5qcel9/65e/lvX//NnIMsIrRZxTxm6zF4EUFwdsM0lzsTqYX4Egtfba9+
	5tUqa4ttW+Omh993eGJEi+lRE6ZAH9C4vbDUzGpgvRWSyZimEr5gDHXvptaOZ0zsJ1U2Sg7FB2Z
	1ad5E3Le1Hp/2ko5TtSCozzMWODFXqa/uaLKzvCrOskEGupIbk+6J8S9TUQn2TsjiNJwx+Nc2+l
	jP74IlPAVWtcraZDsy14FqjLLUaYjWBmzQ/9yGNKO/54K+ZVIM8uwfPR6LqzMKIF3Y7vMRdYIYm
	G+7I8A0SaTNIrHvtYfUxXvlI8YI6lb6hSsQ5S610jVFgLFS0pYMbP5Pl1RzfCkScMYMC4XrVvZX
	pLbWscZ7G+jm7CoC3N+Q+5ZnXi5kwWWYC2O82WWNEGeejE8GaF7+m4wtMRmkauDkf93E8D7z9N+
	QuKEDjppT3JJeocL1X2XtR39mtCwWamMhP7GfYPHZTlXt7DMCp2rQCM0lAlYS3FMpLJl0LBoOS4
	CuQeGNerWRQ==
X-Received: by 2002:a05:7300:fd08:b0:387:cb1:2214 with SMTP id 5a478bee46e88-389f63d5f1bmr7718133eec.22.1797226005709;
        Sun, 13 Dec 2026 21:26:45 -0800 (PST)
Return-Path: <william@wkennington.com>
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:59a7:2a59:715a:3b52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm39912759eec.14.2026.12.13.21.26.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:26:45 -0800 (PST)
From: "William Kennington" <william@wkennington.com>
To: Richard Purdie <richard.purdie@linuxfoundation.org>
Cc: bitbake-devel@lists.openembedded.org
Subject: Re: [bitbake-devel] [PATCH] runqueue: Skip setscene tasks whose shared stamp is already valid
In-Reply-To: <540cb31bf4734c1a6d8fdd930a1a9fc3b4e39a5c.camel@linuxfoundation.org>
References: <20261206-b4-shared-tmpdir-multiconfig-setscene-v1-1-00a24ea3885a@wkennington.com>
 <34f6020d97d5e3fa9c59cb483247f0f09a517991.camel@linuxfoundation.org>
 <179712430191.4183453.4229441191077665567.shared-tmpdir-multiconfig-setscene-v1-reply@wkennington.com>
 <540cb31bf4734c1a6d8fdd930a1a9fc3b4e39a5c.camel@linuxfoundation.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 21:26:43 -0800
Message-ID: <179722600360.2834412.15827535791557700660.shared-tmpdir-multiconfig-setscene-v1-reply2@wkennington.com>
X-Mailer: b4 0.14.3
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 14 Dec 2026 06:10:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20570

On Sun, 2026-12-13 at 10:20 +0000, Richard Purdie wrote:
> Thanks for the better explanation, that does help.
>
> I think the bug is on the OE side, it shouldn't be removing manifests
> which are valid and in use as part of the build.
>
> As such, I suspect this should be fixed there rather than putting what
> is effectively a work around into bitbake...

Makes sense. I'll drop this patch and send the suggested fix to oe-core.

Best,
William

