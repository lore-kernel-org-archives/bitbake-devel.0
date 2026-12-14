Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.88803.1797290350791768334
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:19:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=K9PNxBpq;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.54, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e09aa5264so73498f8f.2
        for <bitbake-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797290349; x=1797895149; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type:date
         :to:from:subject:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ja6AVZlYxeufosQ4Isn7B9saLKb+XpAXa0XndgQWa6A=;
        b=K9PNxBpqP5lcrksxCDZwI76/X6Sdepq6ySSiStXoKBwP9ZieYr+1OwFoPk5bKJ9JSZ
         vLX0GAKUE8CTA8O/yYL8tj/4xJSoD4B+RvGuDgN/Z7lTrqfOGCdXPF4A4JGv58zsB65p
         BbUBbAwMyuzMa5swTkb2IzNqkCtg4TBrJkDeM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290349; x=1797895149;
        h=mime-version:user-agent:content-transfer-encoding:content-type:date
         :to:from:subject:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ja6AVZlYxeufosQ4Isn7B9saLKb+XpAXa0XndgQWa6A=;
        b=KM2aO2cdRoA8AN3X8Jm7pQSZle9YAtvTgAW4YzOd1tQMk52IYfJqra1FV/bGwJj0sm
         dOgELIHy+40ECYoohHQ01YluOtzs8fK5GWUh08eZWfJ6VZmnNKvUCbAWZ09MDHXP0mEO
         1ah5TeiEiresUrZk+edILapZtfxtFkKi0IBnMm5mM0viKiZK72H5Fp9UtQOObdRT0Lkd
         RCrvdZKInCue9xJEyRpkPGWgQSU5Os3Vu24r8lMjBsSuDiIDz3e3I/EsqoSGdfn44Kmw
         2D7JSc1rmSAY9XP0DlLnPXpMMQW/gmuxneh7Nzrf0QZLzPXj8dZ2g68MAzrOptQIfM0v
         +TwQ==
X-Gm-Message-State: APuU4Z+lLio7RdkkQ1AFWS0XZ90NhfDB2oPjodGIb4pETBZs7zHJfBdR
	vvS3/8Afwzqmc3cUHSUkc6nOsPfanvGbHF0M6cxjdo3jApaOR9s0MB8aBqV6u7lGgAouLlEcSEY
	btVEb3GM=
X-Gm-Gg: AZFdTZelSiK0+MSJXh7kJS9wYskLLz/VS/e9yQTrbb21pmcBsjB6SvCwVX0nyke3Qzz
	+nFEaxpGVgp5rh1GqWQFsx5FZou1T2SCYZsWjYDCiMnIUW0EtgPKJVmjYhiFJJihUrUvK4tf4bZ
	Tv8hwSXZeuOyOwlLIIUxB+sJaMlbi3wyxi5mMxkCWWEcuPDAIPH0+KfmSqr/b+PaNopCywd1OCF
	Otpp5pjgpyqcCJg1DBNKBz00IMfbBD1TI3LGPdDXQpowio6XG96oCyNVCjs2gdY37hF92x26h55
	1euU8GtTCjNYcTlLTDTgjaShV7VnJ4BNkB1VhDSik78/eZhylxthEnJbH0i3ZSmSRvTm+xFnwuD
	YpepBY2kHEwUJIZclgqP1qRaEmGCn8fUC4x+Swj4h12pHG9k4EMUJlmeh9R5Ulk2j0HyM5LZ068
	H+T9uuamjRti1L6P/3gRtDZsUsb4BzBpMLDY0O9aB27emzoF6eiKSuLKavratqjEv1p5VW6oyMn
	77L5rYUwWVIsxLt0vywUKg0q0SCkWaOeAyztr50AdQuED8ZWUGnX32oyWb4HOPZDG+Qo5YeG7Bl
	jw5mTXbNl6hIdr3XJ9HU/Rwo3k9eufKtq2wS3sawDCLDt0n6q/tUyOpDOabYH8V/0hB1vj6ydo9
	iVS0gNxrvQ3eb9wW53A==
X-Received: by 2002:a05:600d:82c7:b0:4bc:8888:bef1 with SMTP id 5b1f17b1804b1-4bc88d50af8mr121377295e9.17.1797290348928;
        Mon, 14 Dec 2026 15:19:08 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11? ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm33054635e9.7.2026.12.14.15.19.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:19:08 -0800 (PST)
Message-ID: <6cc327ad84c8ab100f979eaa14185e4099d144c8.camel@linuxfoundation.org>
Subject: Boolean values changes merged
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel <bitbake-devel@lists.openembedded.org>, openembedded-core
	 <openembedded-core@lists.openembedded.org>, openembedded-architecture
	 <openembedded-architecture@lists.openembedded.org>
Date: Mon, 14 Dec 2026 23:19:07 +0000
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:19:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20574

Hi All,

I just wanted to let people know, I merged the boolean type support
into bitbake and updated OE-Core to use boolean values in many places.

It has been under discussion for a while, things felt ready. I wanted
to do it now, before we get any closer to the holidays, rather than
wait and then have to defer until January.=C2=A0

I also wanted to keep it close to the layer changes, we may as well
migrate these things together.

The biggest impact is on task flags like nostamp and noexec. Hopefully
things shouldn't be too hard to convert and core had the significant
share of references. I did send migration patches for meta-openembedded
and meta-virtualization since I had them from testing.

Cheers,

Richard
