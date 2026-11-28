Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4688.1795905910136685315
 for <bitbake-devel@lists.openembedded.org>;
 Sat, 28 Nov 2026 14:45:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=fRC83UTv;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.50, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e47347279so5605097f8f.1
        for <bitbake-devel@lists.openembedded.org>; Sat, 28 Nov 2026 14:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1795905908; x=1796510708; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EFzMZZf0Jd4GrQK7NptN5ni6ieceVPghr39e4NsUP6U=;
        b=fRC83UTvvIF90BCl5lrJGUZ+Ecv92C3xQ3yxRIp0XWADfhuaQb0vdI85DqO3HX7w2/
         l80LtupKKr2XQND2S4hvN35D/r9Hc18HoJMa6s91nIEjhCvVgcTXlwRBOYvt3RDUuzWL
         cCY6n28xzwu1lpfXNc5LPNnNe6bI8lSdIx/Zg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795905908; x=1796510708;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EFzMZZf0Jd4GrQK7NptN5ni6ieceVPghr39e4NsUP6U=;
        b=riV2tHxO+AgsME8uB5Ahs5zIKV+U0S7DjiDUDSypi6hNI5sktDJ5pyIIDiKdbSbY5N
         9r+PzO5s8q43N+sy6K5PN9/Qll26+cttRSnC2g+pcqW1YW9kNzpQFrHkkqDxs3xjDc8j
         ku2TlxbYp+rkxELsg407PjiyZEFORPXKVyeY3RjCvOUWcNb9OFKhSqk8DL14ed1Hvmu/
         UtH5DjtPbMVKBsuu2NSfmAABzbv/b3GKbR0O0ORE0P8zezGN1u/WHAlG/o7o6YfmDAMC
         ZhTc2DB/r7vCspbuvhcj9vVXxcSA96NfRZIU9YLIYEm0Q/eriG5qZu/J6KEBbE0zU8Re
         8ZSA==
X-Forwarded-Encrypted: i=1; AL+hErEXjMWtmF1sGNriqh9moYyLh4Ab62uGAvvI50qaANs2G8eG+CprsAnJRAoGetITfaRyXo3RSN5MPeGQn7y6@lists.openembedded.org
X-Gm-Message-State: APuU4Z9/jqW2zfzH7gl0l2pVHMLt7MvUit2pEOjd4t9SR+k2XqyJOm8k
	QmJGKoT0bUh3DM6K8UWifcJfdkdpyayJgp1w2u5UELAROAoUY929f2f+TQmS49S+Tyw=
X-Gm-Gg: AZFdTZf0cRGZxI+MapQWuziGAhSIrjebdQTLtMho5gibPfkjUulzoQtBUXfwetmlYT0
	YGcphjK/sR40fdprVgurCcRq59//Vc8pu7zU6wUg9qdZqW5wPqW4bRMNVBtta9xBGa2I6u0N5ne
	xjWdBsInJhh3lFtr6GgTet/oqiZQN3ww6bhyfla/w7fZJ/D8X7dDzqTfpSIs9YI0k5Sb4f3VSGY
	1Gs54/SNDv6jo9OXGgUCj/0c0dGt5epqGah0pqSrEJHRv0oS07lhXzXuppZiyRKUZcIGVfc2JU7
	DTNMt+vkJrV6KY8fcg7MgJdLRjm9iwKJ1LG3jK8k5dy46b11gHm0ZcLpc4mLnfEsFQGFGnfqmmI
	RBwPCZtQjAMYh7nfTcPU4Yfv/NJ2FiASkhB47+TnxPw2lNQeK4uKLv3POqgj95C98e8N5cunL/a
	2/nvjjkaenpYNf82E+g1TA8he01owlEjRe0dWKrYSQigj51Iq6tkClEr+jMdNLydAMhfqj/yqkz
	+VC4i4KL6iWmeMkjiHC7L9xEE6/yKtmF/CiN1TN2Mo4JhTZUgX1C8FphdrNE0rUgmsv+t1l/Dof
	j3eq0vGDRWi0Fpkx1JnazA1duaxR0NgkLJYMAEpuzhdSekj8vGYlog3i8tVqcHFnrzfUfv+xDeJ
	9PBEVhv1KLN4THyW+tQ==
X-Received: by 2002:a05:6000:2085:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4abacfea524mr55745184f8f.6.1795905908032;
        Sat, 28 Nov 2026 14:45:08 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:1739:bc1e:4865:8522? ([2001:8b0:aba:5f3c:1739:bc1e:4865:8522])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm63385579f8f.24.2026.11.28.14.45.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 14:45:06 -0800 (PST)
Message-ID: <f9308720fde187bb22f3ca32e0c2f4cc9e5bc5c6.camel@linuxfoundation.org>
Subject: Re: [PATCH][master-next] cookerdata: merge pass-through variables
 set by several layers
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>, 
	bitbake-devel@lists.openembedded.org
Date: Sat, 28 Nov 2026 22:45:04 +0000
In-Reply-To: <20261128211143.3894451-1-ricardo.salveti@oss.qualcomm.com>
References: <20261128211143.3894451-1-ricardo.salveti@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sat, 28 Nov 2026 22:45:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20485

On Sat, 2026-11-28 at 21:11 +0000, Ricardo Salveti wrote:
> Each layer.conf is parsed into its own copy of the pre-layer datastore
> and its pass-through variables are then copied with setVar(), so when
> several layers add to the same variable only the last layer in BBLAYERS
> keeps its entries. __depends is copied the same way, so BBINCLUDED
> lists only the last layer.conf and a memory resident bitbake misses
> changes to the others.
>=20
> Keep the pre-layer datastore unchanged, merge into a copy of it and
> add the words each later layer adds; PREFERRED_PROVIDER_*,
> PREFERRED_RPROVIDER_* and BBLAYERS_LAYERINDEX_NAME_* hold single
> values, so the last layer still wins for those. Expand a variable only
> once it is known to pass through, and skip layers that only set one of
> its flags. Tested with +=3D, =3D+, :append, :remove and plain assignments
> across two to four layers.
>=20
> AI-Generated: Uses Claude Code (Claude Opus 5.5)
> Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
> ---
> =C2=A0lib/bb/cookerdata.py | 23 +++++++++++++++++++++--
> =C2=A01 file changed, 21 insertions(+), 2 deletions(-)

Thanks for this, this code has changed a few times and some of the
details have got lost in those changes for other issues.

I'm going to try something a little different than your patch since I
want to use bb.parse.mark_dependency()=C2=A0and also handle append conflict=
s
slightly differently.

Can you see if the changes I've pushed work for you?

Thanks,

Richard
