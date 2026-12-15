Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1149.1797356434987124133
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 09:40:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kMYB+nVg;
 spf=pass (domain: gmail.com, ip: 209.85.128.177, mailfrom: jpewhacker@gmail.com)
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4d07494b0so18870287b3.0
        for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 09:40:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797356434; cv=none;
        d=google.com; s=arc-20260327;
        b=lZK5Jk4sG3lMuR6Lx1Dx4C6VXeoG0bTkG0W+UBYOqfApaGaMXZMIKqU6O9gDvbJwhO
         OTZP86hyzPb95CeRyNO0RfxTOUs+D7POVLoPiCggzTv9zntb3IWFtMRrQfgyknuRPR+6
         4GhYc8c1mvvLLyNV6qmcIxXCU+QmDAHLzlLSeDI9y7nm4AmbPyjlXWFYGzY2XkQb9geh
         LF8rUmYqkzINLr/Iwpe4eb18Csdbox4jZDD1CRzxfh9846L/NGDPGn6VI6CEK04LEatN
         lBpJ3JaCWDrDPM/QI42zOLYQtnoRxTsKaRdbKxw1mhlQh07q6d0vNLdiunzuobYZq2PQ
         EE2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QzKHMrpCeXboKnROzEwlAkpQVkWQkncT/idBNu0Jiio=;
        fh=As00PLWaUyCk5krL0UnV8yxYpdtOO/qfXWsnBhTGwTg=;
        b=NZWbFYPMEHm1HNLGbqVh4VIbCAbUMUcdJqF5CsbtJ0WDuiPPzwzx9nBVSfpKjS75kI
         1g1pdcxnLC7JZ4LnZAaH1DILcwaQnPDva74OORjwx1IqsDajEcP52pcIZFaXtm/FImrD
         ZQw1b2v1+RZMqaV/ZBggTJ1UZ094otcsO0ngz1j0l19WpdeXGZf3sXvr/cV/uLqB8buF
         GXiT4z1TJcimLyTGSfiUU3jU8NWHDLCqSMWVMvqC4HZBH5WBDes7IsHPoLaHZYiodne2
         OtwYoyNZ6p6JywY8vGiphzZoopPTak8CxZQGmpr+Fak1qQPSY91WeWWgY03sCQSf2BV+
         EsnA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797356434; x=1797961234; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QzKHMrpCeXboKnROzEwlAkpQVkWQkncT/idBNu0Jiio=;
        b=kMYB+nVgDB0MDyhFT8Se8MWHs0Yt2qBFLPQrHX/6xAg1XNOgQvVLLM1qwJD1Npe1ln
         b5GAn6D8oYXZA5MS6XKD2YSGKRWVWwPgpKgHDWnn+WI/vNwCyYOc/KAJ3LpAVI8u8Ym6
         au58BuqDuQsc7XgsXZZDQe4v6ymYFeJhtklp2L4pX0bqFykmtJw3BZkoceP6pl5og4Sh
         a5iI2qz8z+CamvMc77bpb00EMsoNhCMncPydMPuVJmvch+3Ww8DnaVG+6LCdNrC5IAc6
         jT7GLwCQD7Zts0+Pll3EGGfPBDh6X/4w2TyzB2o5m8NIjM8MSc3M6N0sSjCUpKEuiS6x
         Df6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356434; x=1797961234;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QzKHMrpCeXboKnROzEwlAkpQVkWQkncT/idBNu0Jiio=;
        b=z5ju6Bosj7jY2qcL/ZJZJUUpmi6tN3aPs4YiMrYbGcxb6/exgIm4HkQyJqf74pyW6D
         T57Nmq5SxaP/VQgZht3l2NMcvYWe+w+mbwu/3/RWfnh4Bu2qvPa5dRb/Zt1BV/B6XdE4
         3T37g5kb8c4f1EjvzKaEDR87HlgLPwcS9UHWpVLeyiztdsj3GFDpPz4ZM4vfDKa+Ipzi
         lVmOzsCuqP83pW39cUABdbF8wwkUNOKU/r9vN/RPsEVC/hmTddSq0TTJ/OeI1769kqZN
         M8NQZezw+tkaBXUGTkxwDkvkVKaWShVirXaKuolaL7NTrVkj1EC9rYi6bWmBT91fQeG8
         eftQ==
X-Forwarded-Encrypted: i=1; AL+hErH6geKHdsjbn3FbqTcjYbp1VakM3DZQG0LQKp/GkL+tVgbvkAy8H5TNPhr94C60SPK5RCmYeXnHfLGrFJMW@lists.openembedded.org
X-Gm-Message-State: AB4q+uE/IMZAJ1xROqYUfDE8rB0sYO0VhwrmD8nsAC2kUGzfMlLRqTUy
	9kfVjS/rrr7xzcaOBqnyeONnl8Ma01n+O9S4ADDgU2SYjjJCOLllA19qvg3iT22MTMzMwf+5LBe
	7XoGDa1nJY10lO0K7p6BnNcAj5v3PFmc=
X-Gm-Gg: AZFdTZdyXvXcdsAgkb52sflOw/K4ATVQsjmTkiTIMLofr/k1jX4SXQS32KWFZkdZBpe
	WMBiYSu6ZXdGehMz6YgWVKdh9YBZ9UuUH7tDu+Gm2Vu5IR/4QF9ezsSiHTEoNx85N74yBFLAhvC
	SkNyatnI7tLVGuG+Cjs80BBKKyZ7NM6FoDu84eNFmRP3qo/t6svSFiBDK6Uzf9uC7h4zvtx1RlW
	yI6BTVmaLG2m5/u6diEKQdlLDhx9bNpvf1uzeGhO7qkluosNwxfIDnvLnsgA401IUf2th2Z+l8W
	hpgswD+KUVmAD4PC7srfS6Wjso8U9GTrPw61ie7z4Ea7Pj+o1rvfzdN761+hs6ysBaKZGyK08it
	/NEepTkBmyQtvmANu5B/hLfVyhPhSGSZJgbBnweDCA3hZ9jq0Glx8RFM846oafIEEd+07j3Kq
X-Received: by 2002:a05:690c:a650:b0:8b3:150b:43e1 with SMTP id
 00721157ae682-8b7a5583ea7mr10176847b3.21.1797356434157; Tue, 15 Dec 2026
 09:40:34 -0800 (PST)
MIME-Version: 1.0
References: <20261211202218.2426106-1-pkj@axis.com> <CANNYZj8+DjBEyNMMwzhRGoj=pYxZKCqumsGPQJwNzRk_gO2CAQ@mail.gmail.com>
 <DB5PR02MB10213884B87E1098B96F8C0AFEF5F2@DB5PR02MB10213.eurprd02.prod.outlook.com>
 <CANNYZj_k9oREc2rEt9Lp2jM2S47pKH+3nqNw8noi9EkWwWfUaw@mail.gmail.com>
In-Reply-To: <CANNYZj_k9oREc2rEt9Lp2jM2S47pKH+3nqNw8noi9EkWwWfUaw@mail.gmail.com>
From: Joshua Watt <jpewhacker@gmail.com>
Date: Tue, 15 Dec 2026 10:40:22 -0700
X-Gm-Features: Aa3M54oFUuPeXbDih5UAjVrP5sSltm4h1uKqWiQL1jzJO9k94t7LR_3zSa8NCFE
Message-ID: <CAJdd5GY7ZSLkhw23wC=rf__V7LzGLCpX12BHAU4iPB6_WL+S=Q@mail.gmail.com>
Subject: Re: [bitbake-devel] [PATCH] hashserv: server: Avoid dereferencing
 None in get_unihash()
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: Peter Kjellerstedt <peter.kjellerstedt@axis.com>, 
	"bitbake-devel@lists.openembedded.org" <bitbake-devel@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="000000000000caf64d0662afa7e9"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 17:40:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20586

--000000000000caf64d0662afa7e9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

This looks correct, thanks.

And yes, a test to exercise the particular path would be appreciated.

On Tue, Dec 15, 2026 at 10:38=E2=80=AFAM Alexander Kanavin <alex.kanavin@gm=
ail.com>
wrote:

> Right, I think this is fine then.
>
> Joshua, do you have any comment? Are we missing a test for this situation=
?
>
> Alex
>
> On Tue, 15 Dec 2026 at 13:57, Peter Kjellerstedt <
> peter.kjellerstedt@axis.com> wrote:
>
>> I do not believe it should complain and quit when this happens, quite th=
e
>> opposite. A corresponding test happens a couple of lines above (line 408=
),
>> except there the test for if d is Null is inside the update_unified()
>> function, so the get_unihash() function is already expected to return
>> Null when a hash cannot be found.
>>
>>
>>
>> I have not seen it myself. It was a colleague who reported it. From his
>> report (translated from Swedish by Copilot):
>>
>>
>>
>> If the upstream server doesn=E2=80=99t recognize the task hash, it retur=
ns  None ,
>> and the server crashes with  TypeError: 'NoneType' object is not
>> subscriptable. The caller (update_unified(d)) already handles  None.
>>
>>
>>
>> Consequence: The exception is caught in  asyncrpc/serv.py  (
>> _client_handler), which closes the entire client connection. BitBake
>> then warns with =E2=80=9CError contacting Hash Equivalence Server,=E2=80=
=9D and the whole
>> batch
>>
>> falls back to  unihash =3D taskhash. The build completes, but hash
>> equivalence is lost for those tasks. The miss is also not saved locally,=
 so
>> the same hash can crash the server again next time.
>>
>>
>>
>> It is seen with BB_HASHSERVE =3D "auto" and BB_HASHSERVE_UPSTREAM set (w=
e
>> use wss://=E2=80=A6).
>>
>>
>>
>> I have seen it once in our cooker-daemon log so far, so it does not seem
>> to be common.
>>
>>
>>
>> To me, it just seemed obvious that this path should handle a Null return
>> from get_taskhash() the same way the other paths that call it do.
>>
>>
>>
>> //Peter
>>
>>
>>
>> *From:* Alexander Kanavin <alex.kanavin@gmail.com>
>> *Sent:* den 14 december 2026 19:18
>> *To:* Peter Kjellerstedt <peter.kjellerstedt@axis.com>
>> *Cc:* bitbake-devel@lists.openembedded.org
>> *Subject:* Re: [bitbake-devel] [PATCH] hashserv: server: Avoid
>> dereferencing None in get_unihash()
>>
>>
>>
>> On Fri, 11 Dec 2026 at 21:22, Peter Kjellerstedt via bitbake-devel
>> <peter.kjellerstedt=3Daxis.com@lists.openembedded.org> wrote:
>>
>> self.upstream_client.get_taskhash() can return None, which trigges a
>> `TypeError: 'NoneType' object is not subscriptable` error when trying to
>> access d["method"].
>> --- a/lib/hashserv/server.py
>> +++ b/lib/hashserv/server.py
>> @@ -413,7 +413,8 @@ class ServerClient(bb.asyncrpc.AsyncServerConnection=
):
>>                  d =3D {k: row[k] for k in row.keys()}
>>              elif self.upstream_client is not None:
>>                  d =3D await self.upstream_client.get_taskhash(method,
>> taskhash)
>> -                await self.insert_unihash(d["method"], d["taskhash"],
>> d["unihash"])
>> +                if d is not None:
>> +                    await self.insert_unihash(d["method"],
>> d["taskhash"], d["unihash"])
>>
>>
>>
>> It wasn't clear to anyone in the patch review if this change is going to
>> hide a real issue inside get_taskhash(). Why and when is it returning No=
ne?
>> Should the server complain loudly and quit when it happens (but with a
>> better error than the one you are getting)?
>>
>>
>>
>> Alex
>>
>

--000000000000caf64d0662afa7e9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">This looks correct, thanks.<div><br></div><div>And yes, a =
test to exercise the particular path would be appreciated.</div></div><br><=
div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"g=
mail_attr">On Tue, Dec 15, 2026 at 10:38=E2=80=AFAM Alexander Kanavin &lt;<=
a href=3D"mailto:alex.kanavin@gmail.com">alex.kanavin@gmail.com</a>&gt; wro=
te:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px =
0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"=
ltr"><div>Right, I think this is fine then.=C2=A0</div><div><br></div><div>=
Joshua, do you have any comment? Are we missing a test for this situation?<=
/div><div><br></div><div>Alex</div></div><br><div class=3D"gmail_quote"><di=
v dir=3D"ltr" class=3D"gmail_attr">On Tue, 15 Dec 2026 at 13:57, Peter Kjel=
lerstedt &lt;<a href=3D"mailto:peter.kjellerstedt@axis.com" target=3D"_blan=
k">peter.kjellerstedt@axis.com</a>&gt; wrote:<br></div><blockquote class=3D=
"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(2=
04,204,204);padding-left:1ex"><div>





<div lang=3D"SV">
<div>
<p class=3D"MsoNormal"><span lang=3D"EN-US" style=3D"font-size:11pt;font-fa=
mily:Calibri,sans-serif;color:rgb(148,54,52)">I do not believe it should co=
mplain and quit when this happens, quite the opposite. A corresponding test=
 happens a couple
 of lines above (line 408), except there the test for </span><span lang=3D"=
EN-US" style=3D"font-size:11pt;font-family:Consolas;color:rgb(148,54,52)">i=
f d is Null</span><span lang=3D"EN-US" style=3D"font-size:11pt;font-family:=
Calibri,sans-serif;color:rgb(148,54,52)">
 is inside the </span><span lang=3D"EN-US" style=3D"font-size:11pt;font-fam=
ily:Consolas;color:rgb(148,54,52)">update_unified()</span><span lang=3D"EN-=
US" style=3D"font-size:11pt;font-family:Calibri,sans-serif;color:rgb(148,54=
,52)">
 function, so the get_unihash() function is already expected to return </sp=
an><span lang=3D"EN-US" style=3D"font-size:11pt;font-family:Consolas;color:=
rgb(148,54,52)">Null</span><span lang=3D"EN-US" style=3D"font-size:11pt;fon=
t-family:Calibri,sans-serif;color:rgb(148,54,52)">
 when a hash cannot be found.<u></u><u></u></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US" style=3D"font-size:11pt;font-fa=
mily:Calibri,sans-serif;color:rgb(148,54,52)"><u></u>=C2=A0<u></u></span></=
p>
<p class=3D"MsoNormal"><span lang=3D"EN-US" style=3D"font-size:11pt;font-fa=
mily:Calibri,sans-serif;color:rgb(148,54,52)">I have not seen it myself. It=
 was a colleague who reported it. From his report (translated from Swedish =
by Copilot):<u></u><u></u></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US" style=3D"font-size:11pt;font-fa=
mily:Calibri,sans-serif;color:rgb(148,54,52)"><u></u>=C2=A0<u></u></span></=
p>
<p class=3D"MsoNormal" style=3D"margin-left:65.2pt"><span lang=3D"EN-US" st=
yle=3D"font-size:11pt;font-family:Calibri,sans-serif;color:rgb(148,54,52)">=
If the upstream server doesn=E2=80=99t recognize the task hash, it returns =
=C2=A0</span><span lang=3D"EN-US" style=3D"font-size:11pt;font-family:Conso=
las;color:rgb(148,54,52)">None</span><span lang=3D"EN-US" style=3D"font-siz=
e:11pt;font-family:Calibri,sans-serif;color:rgb(148,54,52)">=C2=A0,
 and the server crashes with =C2=A0</span><span lang=3D"EN-US" style=3D"fon=
t-size:11pt;font-family:Consolas;color:rgb(148,54,52)">TypeError: &#39;None=
Type&#39; object is not subscriptable</span><span lang=3D"EN-US" style=3D"f=
ont-size:11pt;font-family:Calibri,sans-serif;color:rgb(148,54,52)">.
 The caller (</span><span lang=3D"EN-US" style=3D"font-size:11pt;font-famil=
y:Consolas;color:rgb(148,54,52)">update_unified(d)</span><span lang=3D"EN-U=
S" style=3D"font-size:11pt;font-family:Calibri,sans-serif;color:rgb(148,54,=
52)">)
 already handles =C2=A0</span><span lang=3D"EN-US" style=3D"font-size:11pt;=
font-family:Consolas;color:rgb(148,54,52)">None</span><span lang=3D"EN-US" =
style=3D"font-size:11pt;font-family:Calibri,sans-serif;color:rgb(148,54,52)=
">.<u></u><u></u></span></p>
<p class=3D"MsoNormal" style=3D"margin-left:65.2pt"><span lang=3D"EN-US" st=
yle=3D"font-size:11pt;font-family:Calibri,sans-serif;color:rgb(148,54,52)">=
<u></u>=C2=A0<u></u></span></p>
<p class=3D"MsoNormal" style=3D"margin-left:65.2pt"><span lang=3D"EN-US" st=
yle=3D"font-size:11pt;font-family:Calibri,sans-serif;color:rgb(148,54,52)">=
Consequence: The exception is caught in =C2=A0</span><span lang=3D"EN-US" s=
tyle=3D"font-size:11pt;font-family:Consolas;color:rgb(148,54,52)">asyncrpc/=
serv.py</span><span lang=3D"EN-US" style=3D"font-size:11pt;font-family:Cali=
bri,sans-serif;color:rgb(148,54,52)">=C2=A0
 (</span><span lang=3D"EN-US" style=3D"font-size:11pt;font-family:Consolas;=
color:rgb(148,54,52)">_client_handler</span><span lang=3D"EN-US" style=3D"f=
ont-size:11pt;font-family:Calibri,sans-serif;color:rgb(148,54,52)">),
 which closes the entire client connection. BitBake then warns with =E2=80=
=9CError contacting Hash Equivalence Server,=E2=80=9D and the whole batch<u=
></u><u></u></span></p>
<p class=3D"MsoNormal" style=3D"margin-left:65.2pt"><span lang=3D"EN-US" st=
yle=3D"font-size:11pt;font-family:Calibri,sans-serif;color:rgb(148,54,52)">=
falls back to =C2=A0</span><span lang=3D"EN-US" style=3D"font-size:11pt;fon=
t-family:Consolas;color:rgb(148,54,52)">unihash
 =3D taskhash</span><span lang=3D"EN-US" style=3D"font-size:11pt;font-famil=
y:Calibri,sans-serif;color:rgb(148,54,52)">. The build completes, but hash =
equivalence is lost for those tasks. The miss is also not saved locally, so=
 the same hash
 can crash the server again next time. <u></u><u></u></span></p>
<p class=3D"MsoNormal" style=3D"margin-left:65.2pt"><span lang=3D"EN-US" st=
yle=3D"font-size:11pt;font-family:Calibri,sans-serif;color:rgb(148,54,52)">=
<u></u>=C2=A0<u></u></span></p>
<p class=3D"MsoNormal" style=3D"margin-left:65.2pt"><span lang=3D"EN-US" st=
yle=3D"font-size:11pt;font-family:Calibri,sans-serif;color:rgb(148,54,52)">=
It is seen with
</span><span lang=3D"EN-US" style=3D"font-size:11pt;font-family:Consolas;co=
lor:rgb(148,54,52)">BB_HASHSERVE =3D &quot;auto&quot;</span><span lang=3D"E=
N-US" style=3D"font-size:11pt;font-family:Calibri,sans-serif;color:rgb(148,=
54,52)">
 and </span><span lang=3D"EN-US" style=3D"font-size:11pt;font-family:Consol=
as;color:rgb(148,54,52)">BB_HASHSERVE_UPSTREAM</span><span lang=3D"EN-US" s=
tyle=3D"font-size:11pt;font-family:Calibri,sans-serif;color:rgb(148,54,52)"=
>
 set (we use wss://=E2=80=A6).<u></u><u></u></span></p>
<p class=3D"MsoNormal" style=3D"margin-left:65.2pt"><span lang=3D"EN-US" st=
yle=3D"font-size:11pt;font-family:Calibri,sans-serif;color:rgb(148,54,52)">=
<u></u>=C2=A0<u></u></span></p>
<p class=3D"MsoNormal" style=3D"margin-left:65.2pt"><span lang=3D"EN-US" st=
yle=3D"font-size:11pt;font-family:Calibri,sans-serif;color:rgb(148,54,52)">=
I have seen it once in our cooker-daemon log so far, so it does not seem to=
 be common.<u></u><u></u></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US" style=3D"font-size:11pt;font-fa=
mily:Calibri,sans-serif;color:rgb(148,54,52)"><u></u>=C2=A0<u></u></span></=
p>
<p class=3D"MsoNormal"><span lang=3D"EN-US" style=3D"font-size:11pt;font-fa=
mily:Calibri,sans-serif;color:rgb(148,54,52)">To me, it just seemed obvious=
 that this path should handle a Null return from
</span><span lang=3D"EN-US" style=3D"font-size:11pt;font-family:Consolas;co=
lor:rgb(148,54,52)">get_taskhash()</span><span lang=3D"EN-US" style=3D"font=
-size:11pt;font-family:Calibri,sans-serif;color:rgb(148,54,52)"> the
 same way the other paths that call it do.<u></u><u></u></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US" style=3D"font-size:11pt;font-fa=
mily:Calibri,sans-serif;color:rgb(148,54,52)"><u></u>=C2=A0<u></u></span></=
p>
<p class=3D"MsoNormal"><span lang=3D"EN-US" style=3D"font-size:11pt;font-fa=
mily:Calibri,sans-serif;color:rgb(148,54,52)">//Peter<u></u><u></u></span><=
/p>
<p class=3D"MsoNormal"><span lang=3D"EN-US" style=3D"font-size:11pt;font-fa=
mily:Calibri,sans-serif;color:rgb(148,54,52)"><u></u>=C2=A0<u></u></span></=
p>
<div style=3D"border-width:medium medium medium 1.5pt;border-style:none non=
e none solid;border-color:currentcolor currentcolor currentcolor blue;paddi=
ng:0cm 0cm 0cm 4pt">
<div>
<div style=3D"border-width:1pt medium medium;border-style:solid none none;b=
order-color:rgb(225,225,225) currentcolor currentcolor;padding:3pt 0cm 0cm"=
>
<p class=3D"MsoNormal"><b><span lang=3D"EN-US" style=3D"font-size:11pt;font=
-family:Calibri,sans-serif">From:</span></b><span lang=3D"EN-US" style=3D"f=
ont-size:11pt;font-family:Calibri,sans-serif"> Alexander Kanavin &lt;<a hre=
f=3D"mailto:alex.kanavin@gmail.com" target=3D"_blank">alex.kanavin@gmail.co=
m</a>&gt;
<br>
<b>Sent:</b> den 14 december 2026 19:18<br>
<b>To:</b> Peter Kjellerstedt &lt;<a href=3D"mailto:peter.kjellerstedt@axis=
.com" target=3D"_blank">peter.kjellerstedt@axis.com</a>&gt;<br>
<b>Cc:</b> <a href=3D"mailto:bitbake-devel@lists.openembedded.org" target=
=3D"_blank">bitbake-devel@lists.openembedded.org</a><br>
<b>Subject:</b> Re: [bitbake-devel] [PATCH] hashserv: server: Avoid derefer=
encing None in get_unihash()<u></u><u></u></span></p>
</div>
</div>
<p class=3D"MsoNormal"><u></u>=C2=A0<u></u></p>
<p class=3D"MsoNormal">On Fri, 11 Dec 2026 at 21:22, Peter Kjellerstedt via=
 bitbake-devel &lt;peter.kjellerstedt=3D<a href=3D"mailto:axis.com@lists.op=
enembedded.org" target=3D"_blank">axis.com@lists.openembedded.org</a>&gt; w=
rote:<u></u><u></u></p>
<blockquote style=3D"border-width:medium medium medium 1pt;border-style:non=
e none none solid;border-color:currentcolor currentcolor currentcolor rgb(2=
04,204,204);padding:0cm 0cm 0cm 6pt;margin-left:4.8pt;margin-right:0cm">
<p class=3D"MsoNormal">self.upstream_client.get_taskhash() can return None,=
 which trigges a<br>
`TypeError: &#39;NoneType&#39; object is not subscriptable` error when tryi=
ng to<br>
access d[&quot;method&quot;].<br>
--- a/lib/hashserv/server.py<br>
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
ot;unihash&quot;])<u></u><u></u></p>
</blockquote>
<p class=3D"MsoNormal"><u></u>=C2=A0<u></u></p>
<p class=3D"MsoNormal">It wasn&#39;t clear to anyone in the patch review if=
 this change is going to hide a real issue inside get_taskhash(). Why and w=
hen is it returning None? Should the server complain loudly and quit when i=
t happens (but with a better error than
 the one you are getting)?<u></u><u></u></p>
<p class=3D"MsoNormal"><u></u>=C2=A0<u></u></p>
<p class=3D"MsoNormal">Alex=C2=A0<u></u><u></u></p>
</div>
</div>
</div>

</div></blockquote></div>
</blockquote></div>

--000000000000caf64d0662afa7e9--
