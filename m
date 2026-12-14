Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.81971.1797272283513340022
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 10:18:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZRTkIynD;
 spf=pass (domain: gmail.com, ip: 209.85.222.179, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94a7cf5badbso39800585a.1
        for <bitbake-devel@lists.openembedded.org>; Mon, 14 Dec 2026 10:18:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272282; cv=none;
        d=google.com; s=arc-20260327;
        b=fY0fDscM4FhYrRWHRSlMmVk6qITKrvHid+t3Jv9qFU9QvlO+DopHw2Wc/QLtoHXAbm
         a9Z+RWrlHeizNFdcvYl677vDVyXG48+G/suRuAfE08mBELl9a6YRNc15WIqD1v1gK6R+
         onUPaSIEPhcK4AcGG2gMWlukdtoSrjKP1pn74OUn0oGAPH3rntl5ETgVhsCxf8Em/xyE
         gwQDq2KtzRVV+3zq4Swdgn6i4JKM2AJbYyqk3+4IBi/JiQkGoxv8X2ogtrizbesiSa4W
         zsbvEK4rl2Bc9qCQK1AYLBoBlYovtjZb0KDxKh1euWwZRapreCEbX222ujwMKCLM7Tc5
         2+Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L7nAR/O/9IffNB1T9iCs6oyd9hay6JntEmx8mtA4EcE=;
        fh=8X40nIlZ6xtJX6qbm3bbB+YOj4plB/Rz7p4n8Qernog=;
        b=VlrAy4NfNyCzJeUDfYaLpkoZZDsAthL8VDpBY4z9CxJlY0Tc/fzxSOW9EGrIgqPyt8
         ICSY93oJhNMkL5MW7l9pUS1Kwgqa/gIo9wjzjbvma13tbppt2BdLJ3FCwL3aMPpoiUFI
         j0cqe/WoUYzanBDdUc/tvtoD5D6C57Lt4DpcnZ/1k873Wdr1JJuZ6SinjNXolxNHBryc
         woACzqUM6BcHdemJvJk/47iSEM5O7a0aP0HM/d7VZZiN56jOqE7ImB7g3aJ7JPQZytsD
         FDc65q4UK2byTNCq7ecdoNQiPFpksRjnmXAvb6mLyPcZx5KAlIgcHiqcB4rwug9Ob+89
         pi8A==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272282; x=1797877082; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L7nAR/O/9IffNB1T9iCs6oyd9hay6JntEmx8mtA4EcE=;
        b=ZRTkIynD1vElVXs0d/mP6blWNyHNilATWsBrclVM48bBCr91/p9JHZbwTcOHFit1fA
         sDyjpubJ67ZYNhw5eH7C++AJSH64CBgZIsJ2Mtnf9cq+68ZZnP+r7yl7uu9nysW4HZL5
         Hp/McFhYslfo/iVJMt3glNvvS7Jw2M9xHXgCoXa0AhYWYslZsg/2awQplrH2qsftizDQ
         vYGmLKsPoW2UrPrGEj6hKbgynNDrHU21M9goBaKjHp4Pe27Jjo7eWUkXEn4DC8xBpKFC
         bQvdu5vDQ+QrDZCLTVrvaUK7QGtqeH4m7wXRb7HxVIm1fom9FpUn8iLy/Xw57cQC2xVD
         BxIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272282; x=1797877082;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L7nAR/O/9IffNB1T9iCs6oyd9hay6JntEmx8mtA4EcE=;
        b=1HGJhYlMpJGxa2qlAG+degp0UAlDyMQUv/AEFUJ9/IDznjwWzRWIepyE/6WuBLlkoJ
         I5pq1AlcFqyV+oGr8bGb1QrkjEQ2u+DIGhXbsXUw/u1KqLVCzxI3pmYesnR3MUyGNHlO
         SFUr/LoRcpWV1jC+Yop857o4eJHRRKKtn4wzpcZ0dNNOCujlfKF301P0CUo7A2jvg3S9
         AoUkb6J84thNF8AAJgAs8JwOfkvdvHabHWenS49fH25bOcbk7tUAWapFLl79Cti9XOfW
         7hyGc9hZm2KM/hv00Vw94iPMVwxFjMlqQcai7Eu1WoMs3c0M0XGiME7WL5wwJ2EyFkOT
         tPQQ==
X-Gm-Message-State: APuU4Z8EO0qBl6W250b8KnW0+PBxKdYP5TEngJKT5N3Bj/YhEoTcjmHt
	N4AW0ohDC6fLIB2XtgQtx6haNdHsh0DOou6jutJOn4Lu2MeAeFGiTunca5uibcCpTnTSXqs62wU
	Ar2/DiZ0ACuAo6NaoK4qHQxPvbv2sksE=
X-Gm-Gg: AZFdTZdwrgQA8hjyKUJq17FiZCPCAfp3wVe0hXgmbGPgHG/cXGHhx6jmuZK3ENxqpzZ
	oi+uFMPoNUeSMFj1aak8WV7p8eb0LU7D9iXBY5ka8zLxXvufPOmbUkvcGZRcRV4cOD+sHPSlYhl
	YwlEsLs0CfyWlHYPo9sIVuNBw3DH5lspDAMvAaBTpctliMrWB47q/Dj/YT6Okw0b3e6Qp8Ah6c9
	AzPZIdO5Tf8ENBBx6OSImNCuWJ8DcJU4UNPEPhjw4uZhIH3WgSlzF2dko2Uy9LFmx0ucSWC2KFn
	sB+acp5NDH6zzW0XJUTtEkVH2LpE+HcZUKpd1BBjRXYMxhCQro0yfdRKrl2R+PJn7rVZxu1kEdc
	XrtNt5i1d804NZndJ6kZDTTAZpkFjttRNr6vWATod0GtIg5Y3L/P7hES4p9DNKq7p7/H5d/nrMC
	fhb+o3kTN1jPLcv1u1
X-Received: by 2002:a05:620a:2794:b0:93e:6e6a:b686 with SMTP id
 af79cd13be357-94ca955327cmr160107585a.29.1797272282523; Mon, 14 Dec 2026
 10:18:02 -0800 (PST)
MIME-Version: 1.0
References: <20261211202218.2426106-1-pkj@axis.com>
In-Reply-To: <20261211202218.2426106-1-pkj@axis.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Mon, 14 Dec 2026 19:17:48 +0100
X-Gm-Features: Aa3M54o-jql0jXduYpc8l88vHBWD476d6KZGeVCUy6qAt6Pcy6ivN-qe99FIe7Q
Message-ID: <CANNYZj8+DjBEyNMMwzhRGoj=pYxZKCqumsGPQJwNzRk_gO2CAQ@mail.gmail.com>
Subject: Re: [bitbake-devel] [PATCH] hashserv: server: Avoid dereferencing
 None in get_unihash()
To: peter.kjellerstedt@axis.com
Cc: bitbake-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000f6eb3406629c0f9b"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 14 Dec 2026 18:18:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20573

--000000000000f6eb3406629c0f9b
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 21:22, Peter Kjellerstedt via bitbake-devel
<peter.kjellerstedt=axis.com@lists.openembedded.org> wrote:

> self.upstream_client.get_taskhash() can return None, which trigges a
> `TypeError: 'NoneType' object is not subscriptable` error when trying to
> access d["method"].
> --- a/lib/hashserv/server.py
> +++ b/lib/hashserv/server.py
> @@ -413,7 +413,8 @@ class ServerClient(bb.asyncrpc.AsyncServerConnection):
>                  d = {k: row[k] for k in row.keys()}
>              elif self.upstream_client is not None:
>                  d = await self.upstream_client.get_taskhash(method,
> taskhash)
> -                await self.insert_unihash(d["method"], d["taskhash"],
> d["unihash"])
> +                if d is not None:
> +                    await self.insert_unihash(d["method"], d["taskhash"],
> d["unihash"])


It wasn't clear to anyone in the patch review if this change is going to
hide a real issue inside get_taskhash(). Why and when is it returning None?
Should the server complain loudly and quit when it happens (but with a
better error than the one you are getting)?

Alex

--000000000000f6eb3406629c0f9b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Fri, 11 Dec 2026 at 21:22, Peter Kjell=
erstedt via bitbake-devel &lt;peter.kjellerstedt=3D<a href=3D"mailto:axis.c=
om@lists.openembedded.org">axis.com@lists.openembedded.org</a>&gt; wrote:</=
div><div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"g=
mail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex">self.upstream_client.get_taskhash() can return =
None, which trigges a<br>
`TypeError: &#39;NoneType&#39; object is not subscriptable` error when tryi=
ng to<br>
access d[&quot;method&quot;].<br>--- a/lib/hashserv/server.py<br>
+++ b/lib/hashserv/server.py<br>
@@ -413,7 +413,8 @@ class ServerClient(bb.asyncrpc.AsyncServerConnection):<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0d =3D {k: row=
[k] for k in row.keys()}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0elif self.upstream_client i=
s not None:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0d =3D await s=
elf.upstream_client.get_taskhash(method, taskhash)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 await self.insert_=
unihash(d[&quot;method&quot;], d[&quot;taskhash&quot;], d[&quot;unihash&quo=
t;])<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if d is not None:<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 awai=
t self.insert_unihash(d[&quot;method&quot;], d[&quot;taskhash&quot;], d[&qu=
ot;unihash&quot;])</blockquote><div><br></div><div>It wasn&#39;t clear to a=
nyone in the patch review if this change is going to hide a real issue insi=
de get_taskhash(). Why and when is it returning None? Should the server com=
plain loudly and quit when it happens (but with a better error than the one=
 you are getting)?</div><div><br></div><div>Alex=C2=A0</div></div></div>

--000000000000f6eb3406629c0f9b--
