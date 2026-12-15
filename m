Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1089.1797356313889095607
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 09:38:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nRLtSUvJ;
 spf=pass (domain: gmail.com, ip: 209.85.219.42, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-92110499585so8168466d6.0
        for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 09:38:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797356313; cv=none;
        d=google.com; s=arc-20260327;
        b=X9Z47uYBawOsu9JTEVCV70TZT4gjPFyhx0M7+W4cFSTSuJLViPDVDMGjNoYz0mWhbl
         ATVxHPPXZRLcFCBrWFqgmGOsFaEwaoEGQh7tOalpOjulHC8DKF2svsr3FwHj5rJtt9/7
         CeKwKcYb/+l0iEqEq1WK2qmdhiwkUoMcuf6aIeqRIV03ZMbPEszJn6NIIPGc5+4AYfYE
         U2XQWUveAO/r+Vq3rhn7UK6L6VresmflgMSbALmnoVnlaTg7KHjq7unpL45agVG2dNlS
         k7LTVlpuMGS+Tr06WuRZmPQ7AO4t5sEFUVuMmqfy2HenD3oTveI5PUvPxEv+KEHPlLJX
         Q+OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=y0alQeM08pGQDSIJIaT0oysli1MFaBNuG7l7rSVHRbE=;
        fh=1CTukSDhIrxOybEIgaVm7np4dOvue8J1fk0OVgjxHBM=;
        b=h9Mkp972j395u+N5fPYEkOwCVzO0Ese2iHii02yUC9pJDmmamhIZkGZcis55a5hgUl
         lj8jelnP01D10XHAC4wNzmcy4GBoRUO2QPQkdhpMhpKhnxYuPr1Ez88711Feu8rjSrtz
         vtFq3UnCEotezZClkl2sI4nFZHOhld1px22MJjYx+C9Fayt+rNfY0uxY7V3s/VhYaYow
         UetDG6805F/Gsrjj3q7Lj7WeLXUc58MZIfTtlzdbGd/WdqUsCBqItSMRPI9JtGQnqfq8
         qhLpecc6OPrCFj+aAfr2oPAnU1xOSeI1yQZ66d7tnHMvk2IUvbc2k4PM9WmEErGd2RYg
         uIUA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797356313; x=1797961113; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y0alQeM08pGQDSIJIaT0oysli1MFaBNuG7l7rSVHRbE=;
        b=nRLtSUvJsjHphHX4avnmk3dkgSUk6N6B1sjondyFfTmEkn/+cetdLHOaM8ei4IeR5a
         D0f/NwYhxiHVKmykRiQP95xfY2ol5YSmq93/8U5Q18LlmRSsb96C5R7uPTtb6QqkmnkN
         HmOSAv4O+xtDhpQIucVcvj7+rmeYhlIJgj+xpoVGUd37f0Wx0Gtofg9t3Nl9dGPfJUVR
         UOH10ThOEmVNO3vuXEcYSXtEk0eCoaL+7WyX5O94wit7cGlfyfNpkdzVHV+LuRx2MiXs
         OU2NvGUPRBV6pxY828zOQepfMWXGAAyaRw+88e01vBTShD7FP0jrQKMWuwVceSdfLzmC
         LC+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356313; x=1797961113;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y0alQeM08pGQDSIJIaT0oysli1MFaBNuG7l7rSVHRbE=;
        b=DRWk8mk9DsBwQtwG8XNirUcX2b+LXk3nAk02cGph/8qlf88/C1U2RvyFmtC+0bayQI
         Uwd+xd8ZMi9T31sYNBMnC7ynVqd0MAMpFD/GD9YcEooC4ZlHWkZnZI2ZmCp1fEKuBJmY
         CfvcKgL4Xgu05+D05n3E78BONCBs3xyrIfDPcCSQRR0qoKCBterWfKG2gHqpH7O0wXBX
         M/+Q/cTM9tM8Vm0zd7czJWuEFZbirWcylz1PQP246rJ/oszdsVWnQcvKnvM+cm6aFSFo
         GlLgELdPAnLNRt3kG2Z3ljzA8b3eflIW8qMwNsMa7MDY+PzheLUGIEHgJa8ZNWhhmm4F
         +boQ==
X-Gm-Message-State: AB4q+uGTRJMz4NOqh83OFtE/OvPPGAoJF0wQXEjO8rCEjDyVsW48rZqA
	+xz6k0F4ZECROVLyMXMbYlUCsQECrailp/JMABDlJUUkIJW7w2wW4cE61WBVadfTAriF3xymMwL
	MRoI7qQ8uml5s2uMBGT7B4rxpX9+pFyw=
X-Gm-Gg: AZFdTZeNBpZ8uMTrxlCJpF6wOA7k4dsWhJKw7CD2mAcnERkQNJW5h9VyLcgBb6Zbwvv
	dD9q2t23n1wRhonyZT+wML6/zO5Tmb1Yka8JsfJuYyfgzTSULEZUna6tMdyyBDbpRuKBgvDC3ry
	cxTO4LcJYSJeA9iXA5WodtK63dbXNZGZMUN4mpw2EH5QxTRhBAOUnhR9mrmC+3lYQIEuGt3cSwN
	EfjwQiOL3yminc/zQ7vpxObcN11eYZG0JW/nEsfZQBnZIYW1/kcDRySx0aeHA9DW+vQPoImz+c9
	6lpKQ8KBpCFfOBE2sZYWzBTbwb/SssDMDeds7mHR6wizNcT+m91kGpCTpV3BcDJA0MrqKSA0M7J
	Ukl8gp1haHxsTQbZ7DFMA6J3Wn+GveE2EfisSmuPJWoz81oiLXKvkAduEYmhKu942ECcPYraktp
	QwOiP/npgZ76DIO6Ju
X-Received: by 2002:a05:6214:248e:b0:921:da51:8a7b with SMTP id
 6a1803df08f44-92423b3fd56mr55665446d6.17.1797356312784; Tue, 15 Dec 2026
 09:38:32 -0800 (PST)
MIME-Version: 1.0
References: <20261211202218.2426106-1-pkj@axis.com> <CANNYZj8+DjBEyNMMwzhRGoj=pYxZKCqumsGPQJwNzRk_gO2CAQ@mail.gmail.com>
 <DB5PR02MB10213884B87E1098B96F8C0AFEF5F2@DB5PR02MB10213.eurprd02.prod.outlook.com>
In-Reply-To: <DB5PR02MB10213884B87E1098B96F8C0AFEF5F2@DB5PR02MB10213.eurprd02.prod.outlook.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Tue, 15 Dec 2026 18:38:20 +0100
X-Gm-Features: Aa3M54rolfpbBSIikCWV33J2W_0Te0PwPtsbgeK5MI-MTl8yiHOjjTJSt2DNMBU
Message-ID: <CANNYZj_k9oREc2rEt9Lp2jM2S47pKH+3nqNw8noi9EkWwWfUaw@mail.gmail.com>
Subject: Re: [bitbake-devel] [PATCH] hashserv: server: Avoid dereferencing
 None in get_unihash()
To: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
Cc: "bitbake-devel@lists.openembedded.org" <bitbake-devel@lists.openembedded.org>, 
	Joshua Watt <jpewhacker@gmail.com>
Content-Type: multipart/alternative; boundary="0000000000008ef3ce0662afa029"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 15 Dec 2026 17:38:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20585

--0000000000008ef3ce0662afa029
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Right, I think this is fine then.

Joshua, do you have any comment? Are we missing a test for this situation?

Alex

On Tue, 15 Dec 2026 at 13:57, Peter Kjellerstedt <
peter.kjellerstedt@axis.com> wrote:

> I do not believe it should complain and quit when this happens, quite the
> opposite. A corresponding test happens a couple of lines above (line 408)=
,
> except there the test for if d is Null is inside the update_unified()
> function, so the get_unihash() function is already expected to return Nul=
l
> when a hash cannot be found.
>
>
>
> I have not seen it myself. It was a colleague who reported it. From his
> report (translated from Swedish by Copilot):
>
>
>
> If the upstream server doesn=E2=80=99t recognize the task hash, it return=
s  None ,
> and the server crashes with  TypeError: 'NoneType' object is not
> subscriptable. The caller (update_unified(d)) already handles  None.
>
>
>
> Consequence: The exception is caught in  asyncrpc/serv.py  (
> _client_handler), which closes the entire client connection. BitBake then
> warns with =E2=80=9CError contacting Hash Equivalence Server,=E2=80=9D an=
d the whole batch
>
> falls back to  unihash =3D taskhash. The build completes, but hash
> equivalence is lost for those tasks. The miss is also not saved locally, =
so
> the same hash can crash the server again next time.
>
>
>
> It is seen with BB_HASHSERVE =3D "auto" and BB_HASHSERVE_UPSTREAM set (we
> use wss://=E2=80=A6).
>
>
>
> I have seen it once in our cooker-daemon log so far, so it does not seem
> to be common.
>
>
>
> To me, it just seemed obvious that this path should handle a Null return
> from get_taskhash() the same way the other paths that call it do.
>
>
>
> //Peter
>
>
>
> *From:* Alexander Kanavin <alex.kanavin@gmail.com>
> *Sent:* den 14 december 2026 19:18
> *To:* Peter Kjellerstedt <peter.kjellerstedt@axis.com>
> *Cc:* bitbake-devel@lists.openembedded.org
> *Subject:* Re: [bitbake-devel] [PATCH] hashserv: server: Avoid
> dereferencing None in get_unihash()
>
>
>
> On Fri, 11 Dec 2026 at 21:22, Peter Kjellerstedt via bitbake-devel
> <peter.kjellerstedt=3Daxis.com@lists.openembedded.org> wrote:
>
> self.upstream_client.get_taskhash() can return None, which trigges a
> `TypeError: 'NoneType' object is not subscriptable` error when trying to
> access d["method"].
> --- a/lib/hashserv/server.py
> +++ b/lib/hashserv/server.py
> @@ -413,7 +413,8 @@ class ServerClient(bb.asyncrpc.AsyncServerConnection)=
:
>                  d =3D {k: row[k] for k in row.keys()}
>              elif self.upstream_client is not None:
>                  d =3D await self.upstream_client.get_taskhash(method,
> taskhash)
> -                await self.insert_unihash(d["method"], d["taskhash"],
> d["unihash"])
> +                if d is not None:
> +                    await self.insert_unihash(d["method"], d["taskhash"]=
,
> d["unihash"])
>
>
>
> It wasn't clear to anyone in the patch review if this change is going to
> hide a real issue inside get_taskhash(). Why and when is it returning Non=
e?
> Should the server complain loudly and quit when it happens (but with a
> better error than the one you are getting)?
>
>
>
> Alex
>

--0000000000008ef3ce0662afa029
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Right, I think this is fine then.=C2=A0</div><div><br=
></div><div>Joshua, do you have any comment? Are we missing a test for this=
 situation?</div><div><br></div><div>Alex</div></div><br><div class=3D"gmai=
l_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Tue=
, 15 Dec 2026 at 13:57, Peter Kjellerstedt &lt;<a href=3D"mailto:peter.kjel=
lerstedt@axis.com">peter.kjellerstedt@axis.com</a>&gt; wrote:<br></div><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left=
:1px solid rgb(204,204,204);padding-left:1ex"><div class=3D"msg781270429848=
4660577">





<div lang=3D"SV" style=3D"overflow-wrap: break-word;">
<div class=3D"m_7812704298484660577WordSection1">
<p class=3D"MsoNormal"><span lang=3D"EN-US" style=3D"font-size:11pt;font-fa=
mily:&quot;Calibri&quot;,sans-serif;color:rgb(148,54,52)">I do not believe =
it should complain and quit when this happens, quite the opposite. A corres=
ponding test happens a couple
 of lines above (line 408), except there the test for </span><span lang=3D"=
EN-US" style=3D"font-size:11pt;font-family:Consolas;color:rgb(148,54,52)">i=
f d is Null</span><span lang=3D"EN-US" style=3D"font-size:11pt;font-family:=
&quot;Calibri&quot;,sans-serif;color:rgb(148,54,52)">
 is inside the </span><span lang=3D"EN-US" style=3D"font-size:11pt;font-fam=
ily:Consolas;color:rgb(148,54,52)">update_unified()</span><span lang=3D"EN-=
US" style=3D"font-size:11pt;font-family:&quot;Calibri&quot;,sans-serif;colo=
r:rgb(148,54,52)">
 function, so the get_unihash() function is already expected to return </sp=
an><span lang=3D"EN-US" style=3D"font-size:11pt;font-family:Consolas;color:=
rgb(148,54,52)">Null</span><span lang=3D"EN-US" style=3D"font-size:11pt;fon=
t-family:&quot;Calibri&quot;,sans-serif;color:rgb(148,54,52)">
 when a hash cannot be found.<u></u><u></u></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US" style=3D"font-size:11pt;font-fa=
mily:&quot;Calibri&quot;,sans-serif;color:rgb(148,54,52)"><u></u>=C2=A0<u><=
/u></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US" style=3D"font-size:11pt;font-fa=
mily:&quot;Calibri&quot;,sans-serif;color:rgb(148,54,52)">I have not seen i=
t myself. It was a colleague who reported it. From his report (translated f=
rom Swedish by Copilot):<u></u><u></u></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US" style=3D"font-size:11pt;font-fa=
mily:&quot;Calibri&quot;,sans-serif;color:rgb(148,54,52)"><u></u>=C2=A0<u><=
/u></span></p>
<p class=3D"MsoNormal" style=3D"margin-left:65.2pt"><span lang=3D"EN-US" st=
yle=3D"font-size:11pt;font-family:&quot;Calibri&quot;,sans-serif;color:rgb(=
148,54,52)">If the upstream server doesn=E2=80=99t recognize the task hash,=
 it returns =C2=A0</span><span lang=3D"EN-US" style=3D"font-size:11pt;font-=
family:Consolas;color:rgb(148,54,52)">None</span><span lang=3D"EN-US" style=
=3D"font-size:11pt;font-family:&quot;Calibri&quot;,sans-serif;color:rgb(148=
,54,52)">=C2=A0,
 and the server crashes with =C2=A0</span><span lang=3D"EN-US" style=3D"fon=
t-size:11pt;font-family:Consolas;color:rgb(148,54,52)">TypeError: &#39;None=
Type&#39; object is not subscriptable</span><span lang=3D"EN-US" style=3D"f=
ont-size:11pt;font-family:&quot;Calibri&quot;,sans-serif;color:rgb(148,54,5=
2)">.
 The caller (</span><span lang=3D"EN-US" style=3D"font-size:11pt;font-famil=
y:Consolas;color:rgb(148,54,52)">update_unified(d)</span><span lang=3D"EN-U=
S" style=3D"font-size:11pt;font-family:&quot;Calibri&quot;,sans-serif;color=
:rgb(148,54,52)">)
 already handles =C2=A0</span><span lang=3D"EN-US" style=3D"font-size:11pt;=
font-family:Consolas;color:rgb(148,54,52)">None</span><span lang=3D"EN-US" =
style=3D"font-size:11pt;font-family:&quot;Calibri&quot;,sans-serif;color:rg=
b(148,54,52)">.<u></u><u></u></span></p>
<p class=3D"MsoNormal" style=3D"margin-left:65.2pt"><span lang=3D"EN-US" st=
yle=3D"font-size:11pt;font-family:&quot;Calibri&quot;,sans-serif;color:rgb(=
148,54,52)"><u></u>=C2=A0<u></u></span></p>
<p class=3D"MsoNormal" style=3D"margin-left:65.2pt"><span lang=3D"EN-US" st=
yle=3D"font-size:11pt;font-family:&quot;Calibri&quot;,sans-serif;color:rgb(=
148,54,52)">Consequence: The exception is caught in =C2=A0</span><span lang=
=3D"EN-US" style=3D"font-size:11pt;font-family:Consolas;color:rgb(148,54,52=
)">asyncrpc/serv.py</span><span lang=3D"EN-US" style=3D"font-size:11pt;font=
-family:&quot;Calibri&quot;,sans-serif;color:rgb(148,54,52)">=C2=A0
 (</span><span lang=3D"EN-US" style=3D"font-size:11pt;font-family:Consolas;=
color:rgb(148,54,52)">_client_handler</span><span lang=3D"EN-US" style=3D"f=
ont-size:11pt;font-family:&quot;Calibri&quot;,sans-serif;color:rgb(148,54,5=
2)">),
 which closes the entire client connection. BitBake then warns with =E2=80=
=9CError contacting Hash Equivalence Server,=E2=80=9D and the whole batch<u=
></u><u></u></span></p>
<p class=3D"MsoNormal" style=3D"margin-left:65.2pt"><span lang=3D"EN-US" st=
yle=3D"font-size:11pt;font-family:&quot;Calibri&quot;,sans-serif;color:rgb(=
148,54,52)">falls back to =C2=A0</span><span lang=3D"EN-US" style=3D"font-s=
ize:11pt;font-family:Consolas;color:rgb(148,54,52)">unihash
 =3D taskhash</span><span lang=3D"EN-US" style=3D"font-size:11pt;font-famil=
y:&quot;Calibri&quot;,sans-serif;color:rgb(148,54,52)">. The build complete=
s, but hash equivalence is lost for those tasks. The miss is also not saved=
 locally, so the same hash
 can crash the server again next time. <u></u><u></u></span></p>
<p class=3D"MsoNormal" style=3D"margin-left:65.2pt"><span lang=3D"EN-US" st=
yle=3D"font-size:11pt;font-family:&quot;Calibri&quot;,sans-serif;color:rgb(=
148,54,52)"><u></u>=C2=A0<u></u></span></p>
<p class=3D"MsoNormal" style=3D"margin-left:65.2pt"><span lang=3D"EN-US" st=
yle=3D"font-size:11pt;font-family:&quot;Calibri&quot;,sans-serif;color:rgb(=
148,54,52)">It is seen with
</span><span lang=3D"EN-US" style=3D"font-size:11pt;font-family:Consolas;co=
lor:rgb(148,54,52)">BB_HASHSERVE =3D &quot;auto&quot;</span><span lang=3D"E=
N-US" style=3D"font-size:11pt;font-family:&quot;Calibri&quot;,sans-serif;co=
lor:rgb(148,54,52)">
 and </span><span lang=3D"EN-US" style=3D"font-size:11pt;font-family:Consol=
as;color:rgb(148,54,52)">BB_HASHSERVE_UPSTREAM</span><span lang=3D"EN-US" s=
tyle=3D"font-size:11pt;font-family:&quot;Calibri&quot;,sans-serif;color:rgb=
(148,54,52)">
 set (we use wss://=E2=80=A6).<u></u><u></u></span></p>
<p class=3D"MsoNormal" style=3D"margin-left:65.2pt"><span lang=3D"EN-US" st=
yle=3D"font-size:11pt;font-family:&quot;Calibri&quot;,sans-serif;color:rgb(=
148,54,52)"><u></u>=C2=A0<u></u></span></p>
<p class=3D"MsoNormal" style=3D"margin-left:65.2pt"><span lang=3D"EN-US" st=
yle=3D"font-size:11pt;font-family:&quot;Calibri&quot;,sans-serif;color:rgb(=
148,54,52)">I have seen it once in our cooker-daemon log so far, so it does=
 not seem to be common.<u></u><u></u></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US" style=3D"font-size:11pt;font-fa=
mily:&quot;Calibri&quot;,sans-serif;color:rgb(148,54,52)"><u></u>=C2=A0<u><=
/u></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US" style=3D"font-size:11pt;font-fa=
mily:&quot;Calibri&quot;,sans-serif;color:rgb(148,54,52)">To me, it just se=
emed obvious that this path should handle a Null return from
</span><span lang=3D"EN-US" style=3D"font-size:11pt;font-family:Consolas;co=
lor:rgb(148,54,52)">get_taskhash()</span><span lang=3D"EN-US" style=3D"font=
-size:11pt;font-family:&quot;Calibri&quot;,sans-serif;color:rgb(148,54,52)"=
> the
 same way the other paths that call it do.<u></u><u></u></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US" style=3D"font-size:11pt;font-fa=
mily:&quot;Calibri&quot;,sans-serif;color:rgb(148,54,52)"><u></u>=C2=A0<u><=
/u></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US" style=3D"font-size:11pt;font-fa=
mily:&quot;Calibri&quot;,sans-serif;color:rgb(148,54,52)">//Peter<u></u><u>=
</u></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US" style=3D"font-size:11pt;font-fa=
mily:&quot;Calibri&quot;,sans-serif;color:rgb(148,54,52)"><u></u>=C2=A0<u><=
/u></span></p>
<div style=3D"border-width:medium medium medium 1.5pt;border-style:none non=
e none solid;border-color:currentcolor currentcolor currentcolor blue;paddi=
ng:0cm 0cm 0cm 4pt">
<div>
<div style=3D"border-width:1pt medium medium;border-style:solid none none;b=
order-color:rgb(225,225,225) currentcolor currentcolor;padding:3pt 0cm 0cm"=
>
<p class=3D"MsoNormal"><b><span lang=3D"EN-US" style=3D"font-size:11pt;font=
-family:&quot;Calibri&quot;,sans-serif">From:</span></b><span lang=3D"EN-US=
" style=3D"font-size:11pt;font-family:&quot;Calibri&quot;,sans-serif"> Alex=
ander Kanavin &lt;<a href=3D"mailto:alex.kanavin@gmail.com" target=3D"_blan=
k">alex.kanavin@gmail.com</a>&gt;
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

--0000000000008ef3ce0662afa029--
