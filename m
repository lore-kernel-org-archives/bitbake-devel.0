Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7118.1798018043568333568
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 01:27:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Ola4bBVH;
 spf=pass (domain: gmail.com, ip: 209.85.219.46, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-91f0274f88cso18769926d6.0
        for <bitbake-devel@lists.openembedded.org>; Wed, 23 Dec 2026 01:27:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798018042; cv=none;
        d=google.com; s=arc-20260327;
        b=aYSZPZfn/BKMz5Onj7PIYgycCmKN/lyMnWnXMABBXOKndeXH8sR6OCUsqXwh43M16r
         bI/xeSXwDpjFR4f+FZGm5uNRLZW/uFW7If+KIECcH66U5wY2Vkm0H5M2SpBraE94hlbm
         QaoWRQHjbWnEwKieYSVEq5Znzw+2YVWQn7lAX+g4u5OJDw8Sy/DMI6uRrN5CUKaCRgVR
         iOmVZvYDOFIavdqJ/pzGEhOa10uFRE9eZvJ97nBGAdThkKyBh4Buwrvuhi1AmNwR1QLb
         hbv5Hz+CcmllIYp5eQhK2m++PDdXGtJsuR1VozU1IeqhuKSFVwOSfOeE7t94YEPWHF/I
         GeCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EhdnAq43Lxd6PsOUQOCSuSwu62TzWg+ttWuqvKOB9SI=;
        fh=8b3s+fGWU8HtBO6DJNZiNuur2WVtuptPtWZDkQA2cwk=;
        b=deD9LqzQhJLaohoN+26YALsDJMrD2Qy5Qho8FD/tSoTyADeBdWsmx9DwvQ/YEnIbKN
         jIQ+p63lsV/i44Gxai87NIdmpxkMRJYnJhT2GtwaM04nJxYYSpC0H0Z1K/+tpIcS0Ziq
         Dpef/iI8qqQOmjz3ZPjmDajjik5/PmmxDWz+0WZzHb+lWYqbM5FbsdOT9CHg0PiZcJIU
         xxXnqDIUmA90vJ9vlMb4JA9e/ZdtA7GdfQv6JOcQSX5+zMxCD/s9fgQotMkrc9r0sf29
         boI2lKH55tJ+WuQWOqpWQ5koPOuKQLmStnyXwBEVGe3u03A4bMzqcyOtBWIcC6c68zpc
         X2gw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798018042; x=1798622842; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EhdnAq43Lxd6PsOUQOCSuSwu62TzWg+ttWuqvKOB9SI=;
        b=Ola4bBVH5oBICr30TvC8RqR9Y3/4NIgAxB0et5fLmlUP6IQRuZMl3oVXbp1taP+0eV
         GPEjHMXW6lAKi2X8DdVcJsgjLIMu3YXhwhNeOKDIR3VHBJLUMe6L4tlY4/rR1+KZDhEc
         9WqAxsBDz4vMamOje1jLBjzKe7iBDsNC8yGVgrXlG+WQakjZ0wvC8x+9FiOWMZBUz1MR
         HkYaf7sRd2RIpi60KMpvNGm8QuWbP3VElF8dR+1WooF9C9VQY3V4Wuv6CY5dySIgoygU
         AYYe567if8L6zYELKkHbJjyUM2BhMR4b527vlvmgsSE1mpzoAVLzY3KeaOCt63QQiRT2
         Xepw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018042; x=1798622842;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EhdnAq43Lxd6PsOUQOCSuSwu62TzWg+ttWuqvKOB9SI=;
        b=IO0w3HC7A1A9Wwjqz9q9DmrWp7E/HFao7WgvKrhtj8QkcQZ0YxAjAAkVc50w7rc5DO
         5Pk4CgiFfUmwWNFTV3dIxB9GFoYE+g4+GNDJv9oZQWj636XM5SvuOEIoOX/Ui5y9t7Go
         7bxjpi+vaha5Edl++Cb4KsN2F4u4zK3aVOX/bHWwpdYLeKjl+wgpbmkfQQTciCGU5MwL
         2mD5w/bTI4/u7dyoWvoKHIjJm9xrljJNLiluSL1XWuovUvi8gvbIzoROIJJKogdwrxT9
         +IrTVkTNMM2XYmC5JxEZhG3iWXXvJ0etb4g180dXPNSw9N4hmG0tFnyIZFusAahOgzim
         3Xcw==
X-Gm-Message-State: AB4q+uHzQUkTwi5eBkxPUrNcJc3OX0lPeg5+rKjPw3gtuvXCW/DaUHcM
	slyh8u6d1GombEG4pyLa/otgmj7+bQEBiyNqhE6DLZzGHE90BGC5WU8NGRu/JcwXo1zKzclMBUd
	DoX0hLVwO0oailvpYkNJW2hs6c/Ye8g0=
X-Gm-Gg: AZFdTZdenS6ltpHO3pXbYOBB5kHO+brcCqovbomazTRCXsPLElUMp/TvuOjY+Dmg3EN
	pM5qN/npT4EUwOK6VXrKAr4ZzMo7gZH/P26HayUBgVwu0ebsxpWgxcl22zC1p57LWQyj6XlQVbW
	rDXNOzZ6a9AxFFPzNYi5P3NIhbB8+Qc+aS21hsGWZew37QOJdZZPtDMz39zvN3AY3my5Z3mEy31
	VwOL0txsbUIWcbh6ZGEsZ5fpdA+ebZT122Cq4NUHbzSPdId4qXYh0FAm//1AEW3f5hrQ0Y460zb
	BueC0fusR1GOmr32eeHC3qQe69im1j8KPJzsvjyrY8wyyLhxKqaAfXcUITeOsKw5i9p6PaTOTJ4
	xsohXcSYpwlGcmsDpC+bDgqwwytxeYFRYtkCO4/bzk1wQaIHQcvEJdVZ95x9IcbJ1cv521VIDwI
	0E2Ol4jh1V/8NVlb4=
X-Received: by 2002:a05:6214:5711:b0:924:9647:48a0 with SMTP id
 6a1803df08f44-9249fabc02amr98993536d6.0.1798018042612; Wed, 23 Dec 2026
 01:27:22 -0800 (PST)
MIME-Version: 1.0
References: <20261221150058.445970-1-stondo@gmail.com>
In-Reply-To: <20261221150058.445970-1-stondo@gmail.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 23 Dec 2026 10:27:09 +0100
X-Gm-Features: Aa3M54o7IXBDivxUrKRIGmzPaT7dQC267cGSRTvbQtLXwhdD5ImF2A0xRbbFNTo
Message-ID: <CANNYZj-QL0NjJmfV_pqOMGOhbOxDw7dz9ETAUEqZ44Z6KgBsgQ@mail.gmail.com>
Subject: Re: [PATCH v2] fetch/npm: Build the tarball URL without the npm executable
To: Stefano Tondo <stondo@gmail.com>
Cc: bitbake-devel@lists.openembedded.org, 
	Richard Purdie <richard.purdie@linuxfoundation.org>, 
	Thomas Perrot <thomas.perrot@bootlin.com>, 
	Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>, 
	Peter Marko <peter.marko@siemens.com>, stefano.tondo.ext@siemens.com
Content-Type: multipart/alternative; boundary="000000000000bad019066349b2ac"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 23 Dec 2026 09:27:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20651

--000000000000bad019066349b2ac
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 16:01, Stefano Tondo <stondo@gmail.com> wrote:

> The npm fetcher ran "npm view" only to get the URL of the package
> tarball. So it needed the npm executable and network access before
> the download. In a build, base.bbclass in OE-Core makes do_fetch of a
> recipe with an npm:// URL depend on nodejs-native for this reason.
> The bitbake tests take npm from the host, and they skipped themselves
> when the host had no npm.
>
> The npm registry gives each tarball a fixed URL:
> <registry>/<package>/-/<basename>-<version>.tgz, where basename is the
> package name without its scope. Build this URL from the SRC_URI
> parameters instead. The checksum still comes from the recipe only.
>
> The tests no longer need npm. Add tests that build the URL and fetch
> a package from a premirror without network access.


This does need a companion patchset for oe-core that drops nodejs-native
from base class, and re-enables selftests for devtool/recipetool:

meta/classes-global/base.bbclass:            d.appendVarFlag('do_fetch',
'depends', ' nodejs-native:do_populate_sysroot')
meta/lib/oeqa/selftest/cases/recipetool.py:            self.skipTest("Test
needs meta-oe for nodejs")
meta/lib/oeqa/selftest/cases/devtool.py:            self.skipTest("Test
needs meta-oe for nodejs")

Instead of 'devtool build' in the latter test you can run just the 'fetch'
part:
        # Test devtool build
        result = runCmd('devtool build %s' % pn)

Alex

--000000000000bad019066349b2ac
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr">On Mon, 21 Dec 2026 at 1=
6:01, Stefano Tondo &lt;<a href=3D"mailto:stondo@gmail.com" target=3D"_blan=
k">stondo@gmail.com</a>&gt; wrote:</div><div class=3D"gmail_quote"><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px=
 solid rgb(204,204,204);padding-left:1ex">The npm fetcher ran &quot;npm vie=
w&quot; only to get the URL of the package<br>
tarball. So it needed the npm executable and network access before<br>
the download. In a build, base.bbclass in OE-Core makes do_fetch of a<br>
recipe with an npm:// URL depend on nodejs-native for this reason.<br>
The bitbake tests take npm from the host, and they skipped themselves<br>
when the host had no npm.<br>
<br>
The npm registry gives each tarball a fixed URL:<br>
&lt;registry&gt;/&lt;package&gt;/-/&lt;basename&gt;-&lt;version&gt;.tgz, wh=
ere basename is the<br>
package name without its scope. Build this URL from the SRC_URI<br>
parameters instead. The checksum still comes from the recipe only.<br>
<br>
The tests no longer need npm. Add tests that build the URL and fetch<br>
a package from a premirror without network access.</blockquote><div><br></d=
iv><div>This does need a companion patchset for oe-core that drops nodejs-n=
ative from base class, and re-enables selftests for devtool/recipetool:</di=
v><div><br></div><div>meta/classes-global/base.bbclass: =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0d.appendVarFlag(&#39;do_fetch&#39;, &#39;depends&#3=
9;, &#39; nodejs-native:do_populate_sysroot&#39;)<br>meta/lib/oeqa/selftest=
/cases/recipetool.py: =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0self.skipTes=
t(&quot;Test needs meta-oe for nodejs&quot;)<br>meta/lib/oeqa/selftest/case=
s/devtool.py: =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0self.skipTest(&quot;=
Test needs meta-oe for nodejs&quot;)</div><div><br></div><div>Instead of &#=
39;devtool build&#39; in the latter test you can run just the &#39;fetch&#3=
9; part:</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 # Test devtool build<br>=C2=
=A0 =C2=A0 =C2=A0 =C2=A0 result =3D runCmd(&#39;devtool build %s&#39; % pn)=
<br><br></div><div>Alex</div></div></div>
</div>

--000000000000bad019066349b2ac--
