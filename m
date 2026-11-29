Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20178.1795987372492824994
 for <bitbake-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 13:22:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=VbJoKvO1;
 dkim=pass header.i=@messagingengine.com header.s=fm3 header.b=sdwGaRkT;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.146, mailfrom: paul@pbarker.dev)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 74EB4EC05AA
	for <bitbake-devel@lists.openembedded.org>; Sun, 29 Nov 2026 16:22:51 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Sun, 29 Nov 2026 16:22:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1795987371;
	 x=1796073771; bh=poEPjhepSrk/E0dTIkTZvA3lOJ0IzeG8+6OWoq8kB/U=; b=
	VbJoKvO12RJBKZQ0hCjZQxKYDyB/8v8ZfQ10+iv8S2eBWpWHL+RljvWUty/5X8Ud
	E47/bU1DHL/iV6rBPr6Gm6G1vJFxb9HCglbSPoDKPv8+rITOK31nhDS3hWhs3kNC
	PFXEOg+V673pyzhuypQ5+PUAfWlmHOZ+TRmTP1rTzwHRsvSAgyOrYEMtmJ9gCk7N
	aRtP2gfwjD83C0zHdqupxwB57o3PKMfLXS24QyK+gc0UNlaKB5LKEPFMpPxdLBWG
	o6M5TmrkQ62emB7SFrtZ0dfzr/o0xBWCvxvub/onFWwoWvZFfnPcX1Ins6tvcjNB
	HfysphxQ/I8cilm6IBOfNw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1795987371; x=1796073771; bh=p
	oEPjhepSrk/E0dTIkTZvA3lOJ0IzeG8+6OWoq8kB/U=; b=sdwGaRkTY40aacNI2
	ppnEW7PcKp79CAvHz62XA19kbCt0q/O/sys2S1Dk3hjIasBQv03HLZLB+ixw7AHh
	HBP/yALfV3blLZuL9o4/egnB4Tgjnf+FmTIJ98/yDSkJ9hqSc8BD8mdAD3dDa+3u
	RecqdaBG3ceSR7XZT9SNzy/2eH2ZuZaQodBG3YRK9C0ewle3grlNZcyk02uRyCx+
	8dCBnTSmDOck2d0LZk943SQLYBtByZX0eRL+pS0ySQ+ne+pE3e6OqYz4jjcB+bY2
	n3FbFLuY09OXdeK7Lyzp/0G483JOprDVFcwepmE/lPPX0784KGkt7Nr/bOnaEo+Y
	5jCjw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795987371; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PGJpdGJha2UtZGV2ZWxAbGlzdHMub3BlbmVtYmVkZGVkLm9yZz4=;
	s=fm2:rsa-sha256:I8gvMCfQB5kPw9rLDvJvoaDtLyL+eqUS4YkPvvFCV2VHtG9
	/0yASXDazfsZS8jGYJH1xURYVe7q4ErYPx7kniw/h9F1NDDUCd/eKRTPZ1nsiL5W
	Vt++2PvrVgZ+Yw3W3kU2QUvzEiZqWp91/T3GTTl97FzRD5s98tcakj+gO5fwzRxS
	l7z/UKMRwLg3XBI3ngQyLmsRKw/X5J+Na8w7qGbqJMJWEWoaPDpQwOLYbU5oxp1d
	7Yiawp2K8QOb2jUQodoDmMrgY9+3UWdenVFVtFU2hPxc1GJzBUF3eneO45VV5cwc
	6aac0NQbhzmcMNmzPLklvB+NF6HMDFBTTAOkrrg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:MoAIIHFeEgDJDbrtA4MST6yT5ymlfN0F5SHhvsLQkRA=:nvHJKjh08jjqLdLpP5I7zLKbmy0MjCWjGEZng1nmmwM=;
X-ME-Sender: <xms:q5cMaz2Hi-I1i9eKiXymDok_oU-r1i9pIbbnmygOvQWYekTOYiOpiA>
    <xme:q5cMawCs_4rl46HDsoN8VwIWOosCsZ7UfUVeaeMAl4hV3_8vbCbwSdulJjqAZoyY4
    a-H3XUX2X_HIgw-SSl9uN9sh_ey9ZotjJ-NImJc7BxrjTNzKQfVSnG4>
X-ME-Received: <xmr:q5cMa7e5Kl0NJ1_6B10poUzrkRT2BcoiC15GL3cEVfAEAsCD6typhfqivVeUI-13symHi3xkpvGEWPetx8ZlYqgXuMYC>
X-ME-Proxy-Cause: dmFkZTE+QBv0Hmt8MXtzvx13HQRQQ9FuVviAURS8xKK8oK04YdbbAgWJGxUT2foEzn6q23
    lVgn37V5NMmZ+bRkZZr8yehLbUetfmhFtjKf/Kig6q/MTlbx9fve1cJPpXizQuhcEfL4P+
    nRGgJfs6Et0OsK8dyiEezp4cbjU3N5AED4vx7QpbTJ8oXDRt1lH8LjsyV7Ek244SPU14jt
    1XFYVCDv7FzZA3uUYERj8AZgPxrqRDmLkYnbtlxdsht6tMkMlCL/6FfONxOfnfJPLVkVI5
    gKvLBQj1pSzwOFLriYilwJqBFPwrpgznE7RNxNELjrXRWgxvXIj2iouM2Hbspka98SQKW+
    jQrD+s8ePj+xBLoyFRHflskUneG1nYqEINnUazs+NHR3yB4vCoaShn2MZvOvbABQTeR19N
    vPTdNhxIbveLy3Ju3mevvMPe1DBmUlcCoKtJbrDIMoeYkz6tLuG/6EGdHyT/TqIF4/3BXD
    LahfPCky7zu++JIJycR7bY0Qb50Fgxb3+nfSQ8VgNI7om+PtCJrJ2QZt360p93/17MkM44
    T4Aif8oqfPG+N7LmHtUTGy1xO89cDRatqq+mZ5m1lVBJxtmb78KtXGgGLGo66Q/pVyNy5B
    8/Bd+/AJeY31SBEq3NTYTkT7gACQyDl4VvxUElobwbGE4oG2lTCM/dfw3D5w
X-ME-Proxy: <xmx:q5cMa1hoV5JpOwSsCVp83K7TKQqssNYeEMpuBDs2Snr-3dJ3tn8h_w>
    <xmx:q5cMazowqzOpjH_GLLTR-o1FQpd60PEdX__x8_SKzPtZC5j-0oYcLg>
    <xmx:q5cMa1GcgUA8ZgU2ewVEO4Ot8JCs-6pMLghpCwH_LiGCCeimCGWy9g>
    <xmx:q5cMa9lcynaaC_h6Q7lTy_e9_q-le3FKEyJhpXEfBQbH04F4lIaCDA>
    <xmx:q5cMa_75nq3VpYAhvx43SD9nEuT7JoDztx8OAFRgGUsf1pxztOjPdj-H>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 16:22:50 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 29 Nov 2026 21:22:49 +0000
Message-Id: <DN80DZMD6VZ3.2I3J2LR1EQ98X@pbarker.dev>
From: "Paul Barker" <paul@pbarker.dev>
To: "Ricardo Salveti" <ricardo.salveti@oss.qualcomm.com>,
 <bitbake-devel@lists.openembedded.org>
Subject: Re: [PATCH] fetch: Don't reuse the url data cached for a freed
 datastore
X-Mailer: aerc 0.22.0
References: <20261128220333.3995114-1-ricardo.salveti@oss.qualcomm.com>
 <DN7ZQOEUUMZN.GGXSRMAM27CB@pbarker.dev>
In-Reply-To: <DN7ZQOEUUMZN.GGXSRMAM27CB@pbarker.dev>
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sun, 29 Nov 2026 21:22:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20487

On Sun Nov 29, 2026 at 8:52 PM GMT, Paul Barker wrote:
> On Sat Nov 28, 2026 at 10:03 PM GMT, Ricardo Salveti wrote:
>> The url data cache is keyed by the recipe file and id(d), and an entry
>> stays after its datastore is freed. Python reuses the id of a freed
>> object, so a new datastore of the same recipe can get the freed one's
>> url data: its urls on top of the new ones, or silently its SRCREV.
>>
>> meta-qcom's oe-selftest has been flaky since oe-core 4746cd7138bc
>> ("oeqa/utils/commands: use tinfoil in get_bb_vars"): back-to-back
>> tinfoil sessions reuse one server, each parses a recipe in it, and the
>> parsers forked later inherit its cache. A recipe whose BBCLASSEXTEND
>> variants use different git urls then sometimes fails to parse:
>>
>>   The SRCREV_FORMAT variable must be set when multiple SCMs are used.
>>   The SCMs are:
>>   git://github.com/qualcomm-linux/kernel.git;nobranch=3D1;protocol=3Dhtt=
ps
>>   git://github.com/qualcomm-linux/kernel.git;branch=3Dqcom-next;protocol=
=3Dhttps
>>
>> Keep a weak reference to the datastore with each entry and only use the
>> entry for that datastore. Dead entries stay in the cache, as before.
>>
>> A new test gives two datastores the same id and fails without this.
>>
>> Fixes: 9a5dd1be6339 ("fetch2: Fix urldata_cache key issues")
>> AI-Generated: Uses Claude Code (Claude Fable 5.2)
>> Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
>> ---
>>  lib/bb/fetch/__init__.py |  9 +++++++--
>>  lib/bb/tests/fetch.py    | 23 +++++++++++++++++++++++
>>  2 files changed, 30 insertions(+), 2 deletions(-)
>>
>> diff --git a/lib/bb/fetch/__init__.py b/lib/bb/fetch/__init__.py
>> index 612336170..76e0778d1 100644
>> --- a/lib/bb/fetch/__init__.py
>> +++ b/lib/bb/fetch/__init__.py
>> @@ -24,6 +24,7 @@ import subprocess
>>  import pickle
>>  import errno
>>  import shlex
>> +import weakref
>>  import bb.utils
>>  import bb.checksum
>>  import bb.process
>> @@ -1863,7 +1864,11 @@ class Fetch(object):
>>          if cache and fn:
>>              key =3D mc + fn + str(id(d))
>>          if key in urldata_cache:
>> -            self.ud =3D urldata_cache[key]
>> +            # id() values get reused once a datastore is freed, so chec=
k the
>> +            # entry was stored for this datastore
>> +            cached_d, cached_ud =3D urldata_cache[key]
>> +            if cached_d() is d:
>> +                self.ud =3D cached_ud
>> =20
>>          # the unpack_tracer object needs to be made available to possib=
le nested
>>          # Fetch instances (when those are created by gitsm and npmsw fe=
tchers)
>> @@ -1895,7 +1900,7 @@ class Fetch(object):
>>                          pass
>> =20
>>          if key:
>> -            urldata_cache[key] =3D self.ud
>> +            urldata_cache[key] =3D (weakref.ref(d), self.ud)
>
> Hi Ricardo,
>
> This and the above is basically the same fix I have locally after some
> experimentation with Claude to try to fix bugs #15848 & #16382. This
> alone isn't a complete fix for both of those, but it looks right and
> it's one step closer to the fix. I can follow up with other patches.

Actually, Claude was being stupid. No surprises there I supposed.

This patch alone should be enough to fix #15848 & #16382.

>
>> =20
>>      def localpath(self, url):
>>          if url not in self.urls:
>> diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
>> index 104ee1f68..23ec5ddc1 100644
>> --- a/lib/bb/tests/fetch.py
>> +++ b/lib/bb/tests/fetch.py
>> @@ -454,6 +454,29 @@ class FetcherTest(unittest.TestCase):
>>          except bb.process.ExecutionError:
>>              self.git(['config', 'user.name', 'Your Name'], cwd=3Dcwd)
>> =20
>> +class UrldataCacheTest(FetcherTest):
>> +    def recipe(self, branch):
>> +        d =3D self.d.createCopy()
>> +        d.setVar("FILE", "/recipes/foo_git.bb")
>> +        d.setVar("SRCREV", "82ea737a0b42a8b53e11c9cde141e9e9c0bd8c40")
>> +        d.setVar("SRC_URI", "git://git.openembedded.org/bitbake;%s;prot=
ocol=3Dhttps" % branch)
>> +        return d
>> +
>> +    def test_same_datastore(self):
>> +        d =3D self.recipe("branch=3Dmaster")
>> +        self.assertIs(bb.fetch.Fetch([], d).ud, bb.fetch.Fetch([], d).u=
d)
>> +
>> +    def test_reused_datastore_id(self):
>> +        # The cache key uses id(d) and Python reuses the id of a freed =
object,
>> +        # so give two datastores of one recipe the same id
>> +        with unittest.mock.patch.object(bb.fetch, "id", create=3DTrue, =
return_value=3D0) as fake_id:
>> +            d1 =3D self.recipe("nobranch=3D1")
>> +            bb.fetch.Fetch([], d1)
>> +            d2 =3D self.recipe("branch=3Dmaster")
>> +            fetcher =3D bb.fetch.Fetch([], d2)
>> +        self.assertTrue(fake_id.called)
>> +        self.assertEqual(list(fetcher.ud), d2.getVar("SRC_URI").split()=
)
>
> This is better than the test case I have which messes around triggering
> garbage collection, nice!

Best regards,

--=20
Paul Barker

