Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9153.1796985859544074349
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 02:44:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=OIKt4hj0;
 spf=pass (domain: gmail.com, ip: 209.85.218.50, mailfrom: moczulski@gmail.com)
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c559930c761so121572566b.2
        for <bitbake-devel@lists.openembedded.org>; Fri, 11 Dec 2026 02:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985858; x=1797590658; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdIVzdpJNYzX68QWAa7qDItnQG+7YRln+eqsF3+EuZU=;
        b=OIKt4hj0+KkwPum8vRsBdJB2VfGxMlLTHgDckmS9SwAFT3xRtiyn1ewKSgu8TQ5OtV
         iqHV8gi9Sryp55IcuLvDv0tttFLUJ3y4Ce/42ZRG7kB5APbNoAByp+sl26r3RS5KGSiS
         vwsgxFyBYk6lgMhX1x5WrideLO4GTS2vmmWutrKBS85+8wdW75xh8PpQFMvtbfqotg5p
         +7DAP+7u9/uqdzP+5snup/xVq/pQnSgGIQsoWn2Xnwc18oXHkD+tUPO3s+mB3MEUd7bw
         0QhKqItdr4X0FWu4B6hE4E6Zls2w7ALHcnRQo/mUcGfEabu4AodMFxoQ/nTFl5ZEdiQj
         a0Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985858; x=1797590658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mdIVzdpJNYzX68QWAa7qDItnQG+7YRln+eqsF3+EuZU=;
        b=uVdkfc+2PV0mYgHcEfzz5EibL0aAjwGjuRxJ559fPX7elUjb5bvDsLiDTFTDQPqHaM
         B+TDj+EUJzejIL6pmhMkzdUwf5hU/6okWX4X4I7hva+arirQKxp1Ri3NBjzo1zQPqbSd
         6aB/3M+B6Iju3EfyrAxeWqTbLxrkG8YoCJ0mdScfjbV4lu6VDvc1SEQYR8Pr6PYrlHZg
         hVMVzxQEuyWP4f70LvzlxgekScFPG9cpSt8AhMhGegRLT1jUs/ywbVUuizlspmeO68T8
         kLEtJXxANubV0X82juBb08/t+ZIWdZNn2F5IRIzHkcA7Hqh8CEOoK/mZwDrxw9Rh57+G
         WwCA==
X-Gm-Message-State: APuU4Z+xJR5snGH1noemZNsEsyEM0YWiOPXBQHoSV9mdxfIdlLCsIm+D
	5iUZ/PNefshapavklCa12ij8wXh8V3htwm+97NcYo0sodgszW7UcSaIGkMohg0u9
X-Gm-Gg: AZFdTZfJPdAPRvAv9PbRC364nvxG/ZaKnzw7Iv32UX4MTJpWxi9uEYdv0DhIxx7huSh
	6LR04wWUfU/QvQLz5tRxRadGHsq5eVifKk1l2bShvfheZ3/4M42RKpBvp3YfrEdcTle0Z8G71vK
	9PyaGWKiAyn3Tuyof0SwNC/++ad2hSOm+rXf5UQj2onz1nTNXzutq2hkIHqyZmo0DPY7A3WQcRe
	8cikMgUqVRRyKfezGL0ih/p+NX6bL/yu59L9d8TitTG5N+rSPN2Ek8/hSBR8h/UFA0i8usosE3r
	IRKtJ1VpT91lLxGsksEaovexsmw6eHdiCohxE6aJ97VU4bHucd+ypajkSH79ArjvwWWXnPFUq2v
	5WoJrgaayzBGoPnucY4pJMseCRpB1JQCLF55tWfdFADN0l/YHiU7lN2WUyyBp6UoWzCp8K9p9q5
	UlKOvRYyvNRyW14jF77iNzenhqpOjLGElS7Y62TeTnIdv7hbTAwxjf+VWT2JXntU+mcpqKaBjCM
	wWQ1050tnr86rBQR+zfWFF3Jrb8LVPKW5QygYwOttOXMDK/X5cMGq+lfzce3yBU7LFVdWahJW72
	jhzyCQPYatWr9Im7hwp+0LpigKvAJy2VkGbV3UO4y4aPmIzpPsB69cTmdpLDHGvJMe/e2lUlADi
	sNy6I1alufGnTs4wY3w==
X-Received: by 2002:a17:906:9fcf:b0:c49:b393:f1ab with SMTP id a640c23a62f3a-c55d11998c3mr146527566b.30.1796985857905;
        Fri, 11 Dec 2026 02:44:17 -0800 (PST)
Return-Path: <moczulski@gmail.com>
Received: from bartosz-moczulski-eq-1861 ([2a09:bac6:5068:2dc::49:21a])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656a69sm66454866b.6.2026.12.11.02.44.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:44:17 -0800 (PST)
From: Bartosz Moczulski <moczulski@gmail.com>
To: bitbake-devel@lists.openembedded.org
Cc: Tiago Vasconcelos <tiago.mlb.vasconcelos@gmail.com>
Subject: Re: [PATCH] fetch: Let gitsm submodules use premirrors with BB_FETCH_PREMIRRORONLY
Date: Fri, 11 Dec 2026 11:44:10 +0100
Message-ID: <20261211104410.3928351-1-moczulski@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211085905.74876-1-moczulski@gmail.com>
References: <20261211085905.74876-1-moczulski@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 11 Dec 2026 10:44:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20560
Content-Type: text/plain; charset="utf-8"

Note to reviewers: Tiago Vasconcelos sent a fix for the same issue on
4 December, which I missed:

  https://lists.openembedded.org/g/bitbake-devel/message/20528

The two patches pass each other's tests. I've replied on that thread with
the details and one difference: with that patch, a gitsm submodule whose
upstream fails without a network check can still be downloaded from
an http:// MIRRORS server under BB_FETCH_PREMIRRORONLY, while with this
one it can't.

Please treat this as an alternative to Tiago's patch, not a second fix
to apply on top of it.

Bartosz
