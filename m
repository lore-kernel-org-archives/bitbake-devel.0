Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9037.1796393533337903148
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 06:12:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lVy/wnkW;
 spf=pass (domain: gmail.com, ip: 209.85.221.41, mailfrom: stondo@gmail.com)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo720085f8f.0
        for <bitbake-devel@lists.openembedded.org>; Fri, 04 Dec 2026 06:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796393531; x=1796998331; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c9ZyjzoXY9/xEoyDzrPbIPQ4e/jSnwMLYUBmrGrQ4N4=;
        b=lVy/wnkWv+w5n011Buh3x7ccRQTxNzUlOu92hvDnEKxq7bjvpum5ZMEr+amBSHNq4O
         1jeT21GFZC8y2rq4lt9oWqUKSRw1t1bdBaK4t1Q5uUQNmIDH6RFPPG4sjnp0eKcCm/Iw
         sfXb9F1h2Q/9hq+FV+K8DVFvAJu0kP5MEPx6RsvLDgbFVIAjr7pUHij/rB7+l/g4dciR
         wPVleXlBjqMX3Xq+grdcPPoUIgwdNMDeqFN2Sky/JhgExfGVvr+BS0DG8yfw+kwsRDft
         R7a4OhGQdElaPAQ8z9eWFAP3z5oMBbLQzZX3z0q7e7Q3+l8/mA66RbsFQaDCpxCMZ3om
         vmQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393531; x=1796998331;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c9ZyjzoXY9/xEoyDzrPbIPQ4e/jSnwMLYUBmrGrQ4N4=;
        b=FHpOTUHCmdpGjxMHnXADJtlrCIc1LJ2ScCNQY+4QKEIftMBA3o7UDe2yEPdWYKdwjd
         MIZapezzdtQSpPKlnm9w1yqmNOFzbQlHghjCPv8+rnBzgZ1WnwpbfYf6qTkZyo6a9wtu
         oUoExiuTTifoVFBUishzSNFn28mNG51e0pgNkpyBrMun6Rd2BEIfwB4Fd+tAvew+XBW/
         6JS4ijZaE8gzmjLXe5lXrhFO8JFbyZXxQc8C6ux3qEDToC7BPhRcdtBUnFcf2ur7DgEO
         10LRLo1JVcpTmA0IMXemKKMH50r1mRWUNfBwTNAf1dInezi5+k8WWv0XnBb4pl7dG+U5
         GyEw==
X-Forwarded-Encrypted: i=1; AL+hErFcVKadHOw8tJYl0NK0EaGJyjaY87VQqAOuJytcckJ2U15cJtVVBxKUGZaymSN106zkIKjyDMovHwpcGgHY@lists.openembedded.org
X-Gm-Message-State: AB4q+uH2glof81EBnMfxLcUBGFOA+e+NV2qknP/y481IKHA5mz9eY9MA
	RC4oLvfbnkMkHJ6CHIQDC9AgMkezllJCMOvpd+c1kqOXWKzqig+IV669
X-Gm-Gg: AZFdTZfavNArvf7J3ex1d0jTXOzN93roQrpLni4MGMhrIjPS1967UtNjYLEI7/4A0rP
	5Zf41NaY/vwOshIqqGzeKA6F886YRDKX7n2imWAA+c9Ueh2EaPQjdurReT2xmM/j9dW8vHR5do9
	3/8DJ/o0wnSyZ7vsfEcgKkwi4YHC6hAnHkjTgGyEbl9UiSg+GsE0zLxvQbgF2rgSR9GngsbpbI0
	3v2tvmorCBOS4ykdenbJz6tfT6T/NIo8DHc4CQpDZ3Ik0XPnGpw6diINrpfR9mZsNJAZkpCsX3S
	BLZYpfujptsAPXDDDgm0/IJcwqzYQ7Arn9UVazQ4kHXjFAAcmTeArZoBl6aHXyhnDmxnmpeSTiM
	ivVC/Glr584l0hHfp2M2UKFaEgwZwKLO7PyqPQ12WEDTNZ0zWsrlpehAr1SAYmR1JH+SjHBaCR9
	epr7xsZ2JhVY7Yhp6JNJpGlp/uZjJwMcQE5vqQORxDJZ6DvbUP79ywc6V5ulOEcyE+jB21pQXaz
	sqgJnIvAR1BlO3wKPD5TLmv03Jmo9hXg8xki8zubQa9CXeNh9g9WUWn5wVol66xOLIpUc8D07X+
	6FkPvYh4E9H/DidVuiw/O1g+hvxIn4z+EA==
X-Received: by 2002:a05:6000:29d5:b0:4ab:1d39:92cb with SMTP id ffacd0b85a97d-4d1e2bfc5d8mr3108460f8f.2.1796393531189;
        Fri, 04 Dec 2026 06:12:11 -0800 (PST)
Return-Path: <stondo@gmail.com>
Received: from fedora ([165.225.94.251])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm5657188f8f.24.2026.12.04.06.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:12:10 -0800 (PST)
From: Stefano Tondo <stondo@gmail.com>
To: Richard Purdie <richard.purdie@linuxfoundation.org>
Cc: Stefano Tondo <stondo@gmail.com>,
	bitbake-devel@lists.openembedded.org,
	Thomas Perrot <thomas.perrot@bootlin.com>,
	Alexander Kanavin <alex.kanavin@gmail.com>,
	Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>,
	Peter Marko <peter.marko@siemens.com>,
	stefano.tondo.ext@siemens.com
Subject: Re: [bitbake-devel] [PATCH 1/2] cooker: Write variables that are not JSON types to the event log
Date: Fri,  4 Dec 2026 15:12:08 +0100
Message-ID: <20261204141209.909697-1-stondo@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123203601.867088-1-stondo@gmail.com>
References: <20261120135323.2627478-1-stondo@gmail.com> <20261120135323.2627478-2-stondo@gmail.com> <196178d920291fb292393e16233869c08f077760.camel@linuxfoundation.org> <20261123203601.867088-1-stondo@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 04 Dec 2026 14:12:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20530
Content-Type: text/plain; charset="utf-8"

Hi Richard,

A quick follow-up on the npm series. The tinfoil tracking fix has
merged, and the OE-Core sstate patch is in Mathieu’s staging branch.

The npm fetcher patch doesn’t depend on the cooker event-log change.
Would you prefer me to resend the fetcher patch on its own and leave
the cooker patch aside for now?

Thanks,
Stefano
