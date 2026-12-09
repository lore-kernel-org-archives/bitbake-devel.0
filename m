Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.40.1796833470360865201
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 08:24:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Ik8oqTE8;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so9861745e9.2
        for <bitbake-devel@lists.openembedded.org>; Wed, 09 Dec 2026 08:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796833469; x=1797438269; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sgNrKHfbIsYvjYytqWn8aY0mryLZT+6bUSTVht0R6OY=;
        b=Ik8oqTE8DBu3nxY82q/zvxLhvg8hrZs65SusV/T8gtTR2F3Zt5/xWEGoGOv4Q1Gq00
         0v8hRb9qsspIPW3mTGSEPyJumW8eGdWjUWk3hRbcxZw9TEfvx7aWJb7+DICJ1HMpj/AS
         9nYVDFfqflT5uaXqJiua1AYRuJ8d74lIXEqGE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833469; x=1797438269;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sgNrKHfbIsYvjYytqWn8aY0mryLZT+6bUSTVht0R6OY=;
        b=WlrFHeRZsgcks4OMmcT4Gi6n6o6K5JUhpHbjt6jNYWB9CyaDRAznGkSQXs1cdPaSQH
         qiH9m/mqinn3de8x4H3UXlvcl8tYlQHcjoUpLvVxPg2slFeko9mTxN/8aoOEO9Lwe+hY
         5nuOBIqXZZv3jTA2+79bScN0qfooC6skf1ir+1QHCGae0HlGvNLzIWzQuQRRUIqVj9mJ
         63SxvPk02WpqDCxIuw9J2Y1BH1DWNyAQp91Houj4NlexczNzt8KYThcUNwFJM+mToOIH
         AJ9XJ6ckfUvFSfBZgvgVxzY0e2eFgRPBzG+3pnb2oH7n1QHx3WK3evAUlaO1HZN7aInH
         z4cg==
X-Forwarded-Encrypted: i=1; AL+hErEHomggd7j5RdzgENbiPq4523dRVI4qUijyke4yDOdB3OMRkGa3vu3wZX89ReraeYdYRH7eWmBvvN3AbsVI@lists.openembedded.org
X-Gm-Message-State: APuU4Z+KO4h3GsdWbYvbdZCWzmzwHMAmI7zxV4rUxwCOFk4dccFO9UNX
	rL8MoCyR+AoP3t2Y7ob1G8rQarzBuXam/dJ0c4ElyMZOSQpsgk2w39A5Un+aUKjZEpo=
X-Gm-Gg: AZFdTZdGmZbIAwdSh0kSdNH6LuGAoYkha1xyX4zpVe5jrMU/tCjpvapNBtI2mv+2038
	hg8g/aeGu83uu7hwciUu+LBm5ibFvMnNEwaM7TzAdzOQG66WdO5n4tcs3EOR9KC5qKVwDQ7d7eE
	Uo3ukAocZr+mbh6KGvYLmbTFg2Iy/dQKEOQPnnhTbo2POCz7/QVNNisQxeUdr5PkewKiZCoxywA
	ruJGtFQTL7Pq+MOV9e9FZwZlaQd8KJrp1dE6dVXOiPX8cyua1j12Zr2pFqx4FyyVqz8W6DpCHb9
	eYSvjha4sQONzFxO6dV6oIffWvjNO0a30OPs+pGTRW+fHdE7exd84Qwry8BtN/oFrdVbSp1/94c
	dhZ3ib4X8DX0yMr3aYBXpGd3WzoFtFvQR9TP1s0L0HufceXw0rXJbotJj1PMLf/YNliYA/OdJLj
	3+BDhd4qGHiO9ytutr++NPczhEobZYYctI8VQkGJUJuazYIp6DSRs1xIn5ahg2MuR3ErbTEenuf
	bunw0/Z4VATqVi+FXzozuofiPknnzJTt44wyvNGpG1ZEhk69SLFFC6c+dqPTPeYIBIY083Oj9UM
	ySJGYHAt4fsuvePcpCG/phb3Y8zOzDw0gw2X99vTAvuBhkDYnefbCYMy7D2ZFZDpwkvrYJ/CzSl
	uxKNT8F9dTvF0KZD9qzBgCzRA6HQMW+0=
X-Received: by 2002:a05:600c:4e8f:b0:4a2:c2b:a91b with SMTP id 5b1f17b1804b1-4bc0ed14c54mr61316225e9.10.1796833468626;
        Wed, 09 Dec 2026 08:24:28 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:0:fb9e:1a0a:403d? ([2001:8b0:aba:5f3c:0:fb9e:1a0a:403d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0edc66a1sm48805605e9.2.2026.12.09.08.24.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:24:28 -0800 (PST)
Message-ID: <34f6020d97d5e3fa9c59cb483247f0f09a517991.camel@linuxfoundation.org>
Subject: Re: [bitbake-devel] [PATCH] runqueue: Skip setscene tasks whose
 shared stamp is already valid
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: william@wkennington.com, bitbake-devel@lists.openembedded.org
Date: Wed, 09 Dec 2026 16:24:27 +0000
In-Reply-To: <20261206-b4-shared-tmpdir-multiconfig-setscene-v1-1-00a24ea3885a@wkennington.com>
References: <20261206-b4-shared-tmpdir-multiconfig-setscene-v1-1-00a24ea3885a@wkennington.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 09 Dec 2026 16:24:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20545

On Sun, 2026-12-06 at 21:49 -0800, William Kennington via bitbake-devel wro=
te:
> Multiconfigs which share TMPDIR share stamp files. The intent, from
> "runqueue: Ensure setscene tasks with overlapping stamps don't parallel
> execute", is that the first task executes and later ones see a valid
> stamp and are skipped.
>=20
> That does not happen when the first one ran as a real task and a
> dependency has a stamp specific to the multiconfig, as do_packagedata
> has in OE-Core through stamp-extra-info. A setscene stamp only has to
> exist, but checking a normal stamp also walks the dependencies, and the
> second multiconfig has no do_packagedata stamp yet. The shared stamp is
> not seen as valid, so the setscene task runs. In OE-Core that removes
> and reinstalls the shared sstate output while tasks of the first
> multiconfig may be using it. Seen when building an image for two
> machines with the same package architecture:
>=20
> =C2=A0 NOTE: Running task 11802 of 12222 (mc:opi5-server:...wak-shell-ima=
ge.bb:do_rootfs)
> =C2=A0 NOTE: Running setscene task 4333 of 4465 (mc:rock5b-server:...opkg=
-utils_0.7.0.bb:do_package_write_ipk_setscene)
> =C2=A0 ERROR: mc:opi5-server:wak-shell-image-1.0-r0 do_rootfs: The sstate=
 manifest for task 'opkg-utils:package_write_ipk' (multilib variant '') cou=
ld not be found.
>=20
> Remember the stamp files of tasks which ran or were found valid in this
> build and skip a setscene task whose stamp file is one of them. The
> name includes the extra-info and, for the hash based signature handlers,
> the hash, so tasks with a different TMPDIR, hash or extra-info are not
> affected.
>=20
> The failure above depends on timing. The new test shows the extra
> setscene tasks without OE-Core and fails without this change.
>=20
> AI-Generated: Uses Gemini
> Signed-off-by: William A. Kennington III <william@wkennington.com>

This sounds like a misconfiguration. If you share a TMPDIR, the stamps
should either be totally separate or match taskhashes. In this case the
taskhashes sound like they're not matching and the build runs into
issues.

The test injecting BB_CURRENT_MC into the stamps sound totally wrong
too, we never do that anywhere in OE-Core?

Cheers,

Richard
