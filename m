Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18713.1796902349500539365
 for <bitbake-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 03:32:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NhENKPVl;
 spf=pass (domain: gmail.com, ip: 209.85.222.169, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94958650b09so190564085a.1
        for <bitbake-devel@lists.openembedded.org>; Thu, 10 Dec 2026 03:32:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796902348; cv=none;
        d=google.com; s=arc-20260327;
        b=Esj1IcI2W9IGhZ+HAwmYbUqo6Z34ZxCMz7GUHlaL0gkWpayOxCpbHnF04gIhlbh22p
         +ILM+hrDvNw0sfJEDjbqVjyTaPBkKEvO2j7gSurFiAJo84rrRXnwogLqLwRwZ6gI/cCg
         blOw0FEspiuI7rWYX3mqZEhVyCJ3VnqbM/Abiunf88hAj8Zyq3JGy2tJP768bQqbHC9v
         Q+mcH+PyvvKxWx0aKkYvjAu5WtQDQ0+ZCC0TP2xuD3FxSQNE6H5erNzZRUE7CmR8X5bE
         7P0C5zujUtceFrVcDk75jkMATGzN9nA5eaTgYO2+uqZpXBdvLun633KKr+fqGxy94M/c
         ZWaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UEjfW2mEAZ7Y7F+9fJbagH9rys95hM7nrv7GtSjohl8=;
        fh=1sPeGJstHoXKVbb5/jKcge0GMtYJBQA5lpzd8iKNszQ=;
        b=mLRyB70sivWxEw6hRXNaBAImT2tCiBScbDT4lCAYqnjPCAZZ8W7/aglaK+y+OfSEPH
         7RzcB77ZLDc5+zEv01Hvprr7lYl5ONcsrzTt0zMoN2Ncalr/6S6NGUbSYo2/qNr6XAXK
         QXDGlkz8mkTTdQH37xKJynvZ71c+8R/X6QKLP3RdHLkc0CE5d3T/dGFLYOwJ8eO6U9a7
         Mpae4tWjqIfof125sbhJ0jziarJR70HTJsrXHGK9NebKqkIfunevTj9L19QIJl1Nx4JP
         p4SFjT+vNKN52RU/xRVKM2D3q3i4asnE1nw8ETyd8v6oNWxHre4Wf6mg3ngx0kTMSh5c
         +ahA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796902348; x=1797507148; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UEjfW2mEAZ7Y7F+9fJbagH9rys95hM7nrv7GtSjohl8=;
        b=NhENKPVlqtcc3avpn43exeulinCW57d7QiCoFvX4Ey/cvQ7wZx9/yV2RFwdHnOn3RF
         JtT5U8M6i1wROCLyN511ANGtQJKGnw6wNdghMBGg3cSq8HNTGzbzive/Vg/NHLOwQaUw
         r2SJEsq5AwHgKxxP/XcyvPxMD0cWgw8CNU27XLuizmVL4DTYMTuE1no3dmQ5/uvRIyW+
         452B93++sr9pzT86ABAwiWA0aVnqXRelHR/JExsw768iAyUllMJzjHUtpJExG4xvXFCC
         rw9/aN8n1458OXVhvPRHvmkvDIMZ+aMv3ereKpld25OHLzOnRJzaZWqDpxj8QoMSjl7j
         9f4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902348; x=1797507148;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UEjfW2mEAZ7Y7F+9fJbagH9rys95hM7nrv7GtSjohl8=;
        b=x+RmaXLvhKKhIRT/Yw1GkwMVAIDUz/uPdsBmzgM3XK9AjVurLY5/rnunc85hTinxG+
         OKF3WARBew0Jc79mm2xa94CR7AhaXhxw2OAKZJq6lw06Y2jnlRJxEl1WcIc1ROnioG9Q
         NzmAUPC8/3fJIu/aR0YVJq9w8vZeGcOdiB99GcNAOps7nsoj6j2n9vBGte476lcvJmWC
         gPICgKLRBKN36LCDD7i/LdRCJptrQZQhe/2gzDRT1ggvUVIA7Qxh6Hk8BcQUE/FZsp2D
         jty51O6CG2QLBIja2fIEYlYqkF1gUrAx4+39/aqDHjknAs0BDAMxROHI/2xgia7Nwrp4
         OeDA==
X-Gm-Message-State: APuU4Z8uGhHCexljyT8rCVLtz1KQg7aygnCnItcDhdBqbhSS1RaFaQh2
	8Lk74uxo4csKWb15JGEzzY4gkkQyXyu1muwVMUehvJEqYWFxYdoO+o7uFYDhW7HHwNIKp2NdwTB
	AqA9wKsZf1NW/z+9GEzJUMAVSIMUJPdU=
X-Gm-Gg: AZFdTZfgFdTA1oRKzBgeC01VUXJV9XpDnLA8RRnC47Tger0gDArhzxLpp+2jk+zFPrj
	m9lj8UgJHlUZuttD5e0tPM2JBQn1yDha8b2ub7CNotGG5xBo/XGQCkZ0eXIuDoLS7/a5O6kIX7K
	hdEVo7+1U0ORuNklL6lvfnJsHnA5rUHCMTA3BCECFDbsnhj3KRy6jui4jVvOhDJ1PBTchwekU2c
	VNDGJvIIQV45ycivn9EeFObHW5hI9Xq/5HqU+fsBWNvlt5ujwtcmY90eFmnbhwAft41uBPolYNE
	Uc3tgGWC++20zuQuUB7Iufiv8dtzMmzcUUJ2gUPjELXEydSRiIbY0va7UXhUyFrBjIVYlyz4nHZ
	volbccjOfX5+9sinMus94nFJQ0kCBIg6dx7JPFqTgF91QztVeA7/zeOvSE88QInNqF39xrkk=
X-Received: by 2002:a05:620a:6606:b0:93f:334e:df21 with SMTP id
 af79cd13be357-94ac2f66da3mr916608085a.62.1796902348343; Thu, 10 Dec 2026
 03:32:28 -0800 (PST)
MIME-Version: 1.0
References: <20261209211237.46296-1-jaipaul.cheernam@est.tech> <20261209211237.46296-2-jaipaul.cheernam@est.tech>
In-Reply-To: <20261209211237.46296-2-jaipaul.cheernam@est.tech>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Thu, 10 Dec 2026 12:32:15 +0100
X-Gm-Features: Aa3M54r1YSwAjADuiCif1vQO2X8fgqFdJ1Y0LgNT6-cFfK7c7EP55EcWbGSCWfU
Message-ID: <CANNYZj8ZcHc5gyHQ4ukDMvAZj_1uS2kjOTnhmLd0qTQ5FuafcA@mail.gmail.com>
Subject: Re: [bitbake-devel] [PATCH 1/2] fetch/wget: skip pre-release versions
 in latest_versionstring
To: jaipaul.cheernam@est.tech
Cc: bitbake-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000002b4f61066245ee62"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Thu, 10 Dec 2026 11:32:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20555

--0000000000002b4f61066245ee62
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 22:12, Jaipaul Cheernam via bitbake-devel
<jaipaul.cheernam=est.tech@lists.openembedded.org> wrote:

> +# Markers of non-release versions, skipped by latest_versionstring(). They
> +# must be standalone words so that e.g. "src" or "prebuilt" do not match.
> +PRERELEASE_MARKERS = r"(alpha|beta|rc|pre|final)(?![a-z])"
> +prerelease_re = re.compile(r"(?<![a-z])" + PRERELEASE_MARKERS,
> re.IGNORECASE)
> +    # Pre-release markers, either right after the match (e.g. a regex that
> +    # stops at "2.18" in "grub-2.18-rc1") or inside the captured version
> +    # (e.g. a greedy regex capturing "3_4_0rc1").
> +    _prerelease_suffix_re = re.compile(r"^[-_.~]?" + PRERELEASE_MARKERS,
> re.IGNORECASE)
> +
> +    def _is_prerelease(self, regex, s):
> +        """
> +        Return True if the version matched by regex in s is a pre-release
> +        """
> +        m = regex.search(s)
> +        if not m or 'pver' not in m.groupdict() or m.group('pver') is
> None:
> +            return False
> +        if prerelease_re.search(m.group('pver')):
> +            return True
> +        return bool(self._prerelease_suffix_re.match(s[m.end():]))


I think this is needlessly complicated. You can simply tweak pver_regex to
not match anything which has the suffix? There are examples in core that
exclude particular patterns using (?!pattern) syntax.

        # match version
        pver_regex = r"(([A-Z]*\d+[a-zA-Z]*[\.\-_]*)+)"

Also, 'final' probably shouldn't be there?

Alex

--0000000000002b4f61066245ee62
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">On Wed, 9 Dec 2026 at 22:12, Jaipaul Cheernam=
 via bitbake-devel &lt;jaipaul.cheernam=3D<a href=3D"mailto:est.tech@lists.=
openembedded.org">est.tech@lists.openembedded.org</a>&gt; wrote:<br></div><=
blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-l=
eft:1px solid rgb(204,204,204);padding-left:1ex">+# Markers of non-release =
versions, skipped by latest_versionstring(). They<br>
+# must be standalone words so that e.g. &quot;src&quot; or &quot;prebuilt&=
quot; do not match.<br>
+PRERELEASE_MARKERS =3D r&quot;(alpha|beta|rc|pre|final)(?![a-z])&quot;<br>
+prerelease_re =3D re.compile(r&quot;(?&lt;![a-z])&quot; + PRERELEASE_MARKE=
RS, re.IGNORECASE)<br>+=C2=A0 =C2=A0 # Pre-release markers, either right af=
ter the match (e.g. a regex that<br>
+=C2=A0 =C2=A0 # stops at &quot;2.18&quot; in &quot;grub-2.18-rc1&quot;) or=
 inside the captured version<br>
+=C2=A0 =C2=A0 # (e.g. a greedy regex capturing &quot;3_4_0rc1&quot;).<br>
+=C2=A0 =C2=A0 _prerelease_suffix_re =3D re.compile(r&quot;^[-_.~]?&quot; +=
 PRERELEASE_MARKERS, re.IGNORECASE)<br>
+<br>
+=C2=A0 =C2=A0 def _is_prerelease(self, regex, s):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;&quot;&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 Return True if the version matched by regex in=
 s is a pre-release<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;&quot;&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 m =3D regex.search(s)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if not m or &#39;pver&#39; not in m.groupdict(=
) or m.group(&#39;pver&#39;) is None:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return False<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if prerelease_re.search(m.group(&#39;pver&#39;=
)):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return True<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return bool(self._prerelease_suffix_re.match(s=
[m.end():]))</blockquote><div><br></div><div>I think this is needlessly com=
plicated. You can simply tweak pver_regex to not match anything which has t=
he suffix? There are examples in core that exclude particular patterns usin=
g (?!pattern) syntax.</div><div></div><div><div><br></div><div>=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 # match version<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 pver_regex=
 =3D r&quot;(([A-Z]*\d+[a-zA-Z]*[\.\-_]*)+)&quot;</div></div><div><br></div=
><div>Also, &#39;final&#39; probably shouldn&#39;t be there?</div><div><br>=
</div><div>Alex=C2=A0</div></div></div>

--0000000000002b4f61066245ee62--
