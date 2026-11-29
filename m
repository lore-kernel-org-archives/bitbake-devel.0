Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20368.1795987825643722641
 for <bitbake-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 13:30:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=Rdd/s3Zi;
 dkim=pass header.i=@messagingengine.com header.s=fm3 header.b=kvt0hfPB;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.153, mailfrom: paul@pbarker.dev)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id AB4C21400087
	for <bitbake-devel@lists.openembedded.org>; Sun, 29 Nov 2026 16:30:24 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Sun, 29 Nov 2026 16:30:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm2; t=1795987824; x=1796074224; bh=tB
	fNNKnd8PWmn7Cfoli3F20qOwnhmw/H66VVkIrquJk=; b=Rdd/s3ZixVxEBcwBqO
	kQHgpjnoAQup5PdqS0DrKwEEnufQeT+lPbYqinJWAU7a6sVxrp1h9PiHiPJa3kIm
	qsZmIk5X6Yb5xEraZjqi+oBgGO4LvXhfNKv5B4qVybffKPNBRbn/5d4xf1v1a1v0
	RntwWkCg1TEfn5sGHZWT9kdWyIvV8YuArfAkWQQBC9lJ/SMEd38fu3yrEVmWE9Sb
	EWvF5J5AmOd/zRbU1CizDmz2TUurppQiPxshwtXp2L7ztmga9/IyC81wZZoyDKox
	7FdRAuBU34MBokmb84C/qT4bCrIfktcNezBFBJUaGu18YdEK3wwdZQKL7gv1lHUW
	21ng==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1795987824; x=1796074224; bh=tBfNNKnd8PWmn7Cfoli3F20qOwnh
	mw/H66VVkIrquJk=; b=kvt0hfPBFJzt8eOSUpus+QRKvnPs5nfGVa7tWTp9Lnma
	EyI4trp6eMV1+/kbk4s5+fv13sTbM6gVHOgfKKLfko6j0aDjSTP7xSGefACpF84P
	ztYCa+BeMWkuylPMvzLfmEzFhza/s9hZ7KkC5J6t7Oz0SXl43tOylLdI6jf8EFL9
	hg1pwQObudSAtKuAzcv1unVzEXh0NzwL1zQqA8BaWezBiDoMlJXSkC1IroPTXL51
	taCM6Iv/U+VWbsl3aNYwHEfSgxdCvtu6ihH210q4Gx7k3xu7tYJM8GsfGS7/Tt/A
	rFHpVT3EAxBHFYKFaLy3QdvmbmaZ5dwgmuip1ikBwg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795987824; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PGJpdGJha2UtZGV2ZWxAbGlzdHMub3BlbmVtYmVkZGVkLm9yZz4=;
	s=fm2:rsa-sha256:EJ6rDPA6eCWOcFG9PF2lr+TuN1ngbZglCl2F9XkdbTsvXOs
	clZTKpbKFW++dzFnWY8v8pfU0B5KZAl3TbWy/y8ixI1MYu5b7ja+xVtZh5Wb053D
	u22ZGlrxQQAFWiQinmeVGpvzkV2tkN1Rqz1ndJ+MGSho4tXU/fd4NUm0ZiPFzYnN
	cn0SQUByS/LbFtB/Sce6UVIpJpSRX/yA2GEitThRqT2pNZTlFkMWJzjIAOt98DWw
	Zk/fpqzae9mMvfvpMelS6KaPKbPdwhHv0RPjHQKUCF5/DGLE8fctevbGmpe6KC61
	ZTUCG+dq7zYkZgQlIOsdIHMwtbc1HkqNXbtOQkw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:3MOci9McRP0nWiLaXRjRU8JJ+la+0rEO3mKqWAWO6Jc=:Lp0TE8w7OdHBqlMcTzopUMbc58YlrApMhL5jmpYsCH8=;
X-ME-Sender: <xms:cJkMa6gLT94aLRTySXBtqevLV2-LOi7D5udUxnNXRf17p6g1AaI1hA>
    <xme:cJkMaxCGlPNenWbBbPEbA8DIHDijp_QquPf0qnDuRlNOtdqav91azwkWlqX-NdP6c
    0z2huTjBQZIWZCGemE2RPpBDMz6vKMnnP5zy1KM0DOD76nEv60vAHNI>
X-ME-Received: <xmr:cJkMa_tquNHncyeCVYCHM8vI35plxn1ul4y3DlAB7LxFVuiZ2yru1IQ0Ut6Ri3wASFaH3EPBhVEnlili0yQBQmQlitmxL16SWpRTIf1E>
X-ME-Proxy-Cause: dmFkZTEDXB2EvbVrIzundMlou6b2yPBYgSbXmD2A2kSKQBecaEVDFeYj9jx+GDiz/DX5O7
    QUOjMz1sQVgOy4olLG2OGtlzB/5l0jKQzfnYtWinTRuZa/83ClQKb61CLxPs7ADpd6A+R+
    C9WMBnK3TrrkVCmwtNLACrcz4Tvlpg6jtBOprwYrsfxNFrbgRFyoqHvWtSOwwfXnd++PfX
    BVi7XG1kcSRPe9oloJHc0FG9Iv5R74ADrTHKcUr/Vp0kYmBCBPK1gz+Z1coS9jIGOPivMl
    Gv3TgIauj3DqjLT1V9YKy5K8jJt06hIT5jo/ImOCvYL6lKrz4pIqWUVg/h37IZY8+xKjmG
    IO/htrnditnCrZBLtE0MMgUJNuAW7hSywVAdTO9OpvOvC8/MTcaMIHBfuG7eQc69uKMhM1
    Kr8Cb/lsvJvttgazBLOElTz0bebqVI2OeiksaPQzz8/gBLsMbqyFteTw1rBRU4+vjqsaIa
    gqwmYuU9ZB8EHACfQzgFIEmifGWihfhDTAYzEecGSfjEduSlpTJJ4kYdXkf5ffRzDt2/zL
    97WxRdjnojSic+rxU7rKqft67Nqh1WmRbHWx4VRjAhBiyEsDcmioPOV1vTadDxTN0fEicS
    qx0bff+UCogp8pQmges67mmxukbE2iAyNeiKtZo77UntyK7BkDQMTOXg1qKQ
X-ME-Proxy: <xmx:cJkMa-ZX4Wwr_cVjmoILlQXP5n0df-OS5DgQiYS7gJjbeEoBubSykQ>
    <xmx:cJkMa6WOuTZL_VfjI9VlfgNQmBNZLykW1seyHU6Ci4Gpk04EXAOBMg>
    <xmx:cJkMa67l3TYKYlAVw6RcmAKBfBowrF49oq4XGiOcuey4I2_v7FutYw>
    <xmx:cJkMa9jR0TSV61OyqFjLa1GmM5U-7aVVWFxtZGIoRsykewHTZ41GdQ>
    <xmx:cJkMa3ENfXTn4ncm6eQ6OJvGjlUezoqoE8kBf_HrKKHhjz-hwGdJTcxf>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 16:30:24 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Sun, 29 Nov 2026 21:30:13 +0000
Subject: [PATCH] fetch/wget: Keep the wget command line per URL
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-wget-v1-1-3566373d1d0c@pbarker.dev>
X-B4-Tracking: v=1; b=H4sIAGSZDGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyNL3fL01BLdVGOLJBNLCyODFBNDJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAOA6R7NoAAAA
X-Change-ID: 20261129-wget-e38b49820d41
To: bitbake-devel@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1795987822; l=3439;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=Lp0TE8w7OdHBqlMcTzopUMbc58YlrApMhL5jmpYsCH8=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGQAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEkAAAAhAJqU2oVJgTaHWV5haY4MdM3RFgqQuNq4k4EUEc7F1ywVAAAAIEvQqWvP5TmXiA
 oRGaiZeTwySeTjh0gudwJNE9MELEWf
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sun, 29 Nov 2026 21:30:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20488

The Wget fetcher object is a singleton, so its member variables are
shared across all sources we try to fetch with wget. So, urldata_init()
should not be storing the command line it builds in self.basecmd as this
gives no guarantee that download(), _fetch_index() etc will see the
intended command line.

For example, running urldata_init() for an ftp URL builds a command line
with the --passive-ftp argument present. If urldata_init() then runs for
a http URL before download() runs for the ftp URL, the --passive-ftp
argument will no longer be present in self.basecmd.

Instead, store the command in ud.basecmd as the other fetchers do.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 lib/bb/fetch/az.py   |  2 +-
 lib/bb/fetch/wget.py | 10 +++++-----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/lib/bb/fetch/az.py b/lib/bb/fetch/az.py
index 76c411adf8e9..916c427777ae 100644
--- a/lib/bb/fetch/az.py
+++ b/lib/bb/fetch/az.py
@@ -48,7 +48,7 @@ class Az(Wget):
 
         # If were reaching the account transaction limit we might be refused a connection,
         # retrying allows us to avoid false negatives since the limit changes over time
-        fetchcmd = self.basecmd + ['--retry-connrefused', '--waitretry=5']
+        fetchcmd = ud.basecmd + ['--retry-connrefused', '--waitretry=5']
 
         # We need to provide a localpath to avoid wget using the SAS
         # ud.localfile either has the downloadfilename or ud.path
diff --git a/lib/bb/fetch/wget.py b/lib/bb/fetch/wget.py
index a4eb9bf9838e..4db047f9426a 100644
--- a/lib/bb/fetch/wget.py
+++ b/lib/bb/fetch/wget.py
@@ -105,13 +105,13 @@ class Wget(FetchMethod):
         if not ud.localfile:
             ud.localfile = ud.host + ud.path.replace("/", ".")
 
-        self.basecmd = shlex.split(d.getVar("FETCHCMD_wget") or "") or ['wget', '--tries=2', '--timeout=100']
+        ud.basecmd = shlex.split(d.getVar("FETCHCMD_wget") or "") or ['wget', '--tries=2', '--timeout=100']
 
         if ud.type == 'ftp' or ud.type == 'ftps':
-            self.basecmd.append("--passive-ftp")
+            ud.basecmd.append("--passive-ftp")
 
         if not self.check_certs(d):
-            self.basecmd.append("--no-check-certificate")
+            ud.basecmd.append("--no-check-certificate")
 
     def _runwget(self, ud, d, command, quiet, workdir=None):
 
@@ -125,7 +125,7 @@ class Wget(FetchMethod):
     def download(self, ud, d):
         """Fetch urls"""
 
-        fetchcmd = self.basecmd.copy()
+        fetchcmd = ud.basecmd.copy()
 
         wget2 = False
         version = subprocess.check_output(fetchcmd + ["--version"], text=True)
@@ -578,7 +578,7 @@ class Wget(FetchMethod):
         Run fetch checkstatus to get directory information
         """
         with tempfile.TemporaryDirectory(prefix="wget-index-") as workdir, tempfile.NamedTemporaryFile(dir=workdir, prefix="wget-listing-") as f:
-            fetchcmd = self.basecmd + ["--output-document=%s" % f.name, uri]
+            fetchcmd = ud.basecmd + ["--output-document=%s" % f.name, uri]
             try:
                 self._runwget(ud, d, fetchcmd, True, workdir=workdir)
                 fetchresult = f.read()

---
base-commit: f15f5ca8a3b9fe4ff00c99cfb0d6d3b29bea8120
change-id: 20261129-wget-e38b49820d41

Best regards,
--  
Paul Barker

