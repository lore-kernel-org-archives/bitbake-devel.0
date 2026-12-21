Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.60098.1797890109002457910
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 13:55:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=T1FPyqq9;
 spf=pass (domain: gmail.com, ip: 209.85.128.181, mailfrom: moczulski@gmail.com)
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b91030a189so1665227b3.3
        for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 13:55:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797890108; cv=none;
        d=google.com; s=arc-20260327;
        b=QA5VS9oF+PGgl7QlDj3ma4p9lhFKCAA30jxaLIUDV0nulHCqSP6aBlVKq8EE3HJlBw
         5QqXDl0ZTrcofsKA2KbJXpchxhjDM4rnrScDUQ/JcujsbkiSceomxbXe2dT94BpP7kbq
         NhSz2bVYAb+VEQ0GArTkkUHlxioJWUYtF+zCZsEkTaZrOSqe4iq67FAO242MSR6shbId
         9Gw2mJC6NPDu91bJoDZzaTA7il778L33lCLPDVxIDw84K0Bt8fbvnotKX/yV34Vc1Ai8
         Ue67VbXoNefQuLgDpk1mvCLwdKis6K1vEDsaaJG0ss3Zjq7DUPt1jdIlpZmWBfIY4lcT
         U5oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xEOtKGtcyria4nsbdP1nFJJDDnG08zJ+KS0+KdDOx3E=;
        fh=zsVL8Ag9GJwptVfYZE4tp5p6uEvr1KfVRwvO+wQf6Gs=;
        b=ZFuogTEp/oE8JwfxdegCQ5NbSUrlW1XMiBJdrwwCKDGao4YGWxEcMboGlUE0pC1TBQ
         b0fmCLl1Ju2onBcmt+1bwv6rNmz1zjuVMoBcDRhfYBJL//JPi909BHuzsH6UqRc43kdV
         aMcz4kKSFB4h93xCzBDmHompUVcluzIV8c+YAqPe2aKol9oFYgBgB+B5PuSppss6XVb0
         ryUJEWCeD4Q0aHr20yPuBjITCnExvVoFYS9xDzyxtpD+Wurk2sNCHkGtJhIG3quYDMcn
         j28y7FPV5qsS3paSElQGivshCHi0nw5PYyvz5yEt9RJz/blpxFaFq88MAyQIbeQTylzS
         a2ig==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890108; x=1798494908; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xEOtKGtcyria4nsbdP1nFJJDDnG08zJ+KS0+KdDOx3E=;
        b=T1FPyqq99pMpjbw98u8KQ52tCTEsB7De7DzptgmiVvm7vVkXnSu9/xpk2dRKXC5NII
         /n10lrsyd8/viA1jqm9LFDJhk4tK6yjGihqPF8bM4JVFueO3A1CGmfBwA6yX/XfGrNG0
         4YwFX+TEURHNqV0X/0w2dEy88PiAJtobJiZD9QczDxqMoUpQ10py9gD2xwywHIwKZ1VJ
         3pcUch6qxKeXI3zG7eLaRh6OPFchiw4Zb3VlK/44YjVK4ceokNuR4tRnUlTvVu8CRWGz
         WNQ3Xbex7K3SP03E2ov8SxnrK9HICUab7EsUDWIs/HYVTyx/liPwjWvSAchr3Q1lSLPG
         MH6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890108; x=1798494908;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xEOtKGtcyria4nsbdP1nFJJDDnG08zJ+KS0+KdDOx3E=;
        b=yRDracdH65Pc9AxhtVyaOOgzakk9PCPGh+jFyKSUZX7OpretmEe4rDpKli9LgKlCvq
         P6SGHu535WX1nzrUvISLFthq52JaFNbZWWjpMlhtNKwwoNr3ZCaptvup4Hl4JbsMncmF
         cV3srusg2DpQW14dPYjC6LPCCSVoKD5eVQ1D8zm7XRItQrZOiAjLe7cqJe2rV8whd2VU
         SukR0ccU37/ZoVdJqpMuTVtyjJXgbAX1xGtKPbhcfcWdeiXGGXIj1zeMYlW5LRV6ptZe
         KuVq0sMuUWbaaHf7szrJfsq72TJUeTfvGvFBHYosU/tC97EX+vdS9pcrro0rnJpf/2dN
         x5hA==
X-Gm-Message-State: AB4q+uFiZWoMAuJ1kUjAc+4xlQqdz7il5YFVYfEboFo3elYnUyG5cXf+
	1T3woKuW5U1FZVS4mPHoMLpAodr0tLOVDrmQ6zXQZdCKLg/xgdsK70EYiWU0ZBh+F5jtyLchU8K
	fmXXdKjIv8VkbXBfnsVNvnDfPbhdoZAnuhc9z
X-Gm-Gg: AZFdTZdlx3ZCKyXd3v+UuiA/Gjtw7PEMm+IBMCo1eTs+lFT9xxfprlBMY0kdAMZNfU9
	WFyg0pTc4g8DPgjNa22/abLUNzGT1v4Uxj9Lek3G0JaGsgxp8ilel7MOCbkvi6L7FOtGar7qgoo
	AAE3EH1glmvn3u6RcfxDrvOJtE7o4/1c3c9d8lCKhSR3djG5+L/lxEbsQDR31fYRTIkGUtEZd3w
	H/6Wt1+MCPeDdaf3yuNyh6AqD00L+QcTCZdwETPB3Dt2HaKv3IsZTuOiFAuquZiQB3lpS159aOY
	RH267UCnjev/cDH9Kb7Zpy1Ggf9PnSPrF/EQHuRM8pG4pHnkvBul6a09P6WrWHaQajX2q92jIEB
	n8KOYaea8HgMEe6fiarCUqTdRviyNlqQAdr6rGCzzPCrFEmaZJuqwRUWXwo081fC3S+NWVypHGL
	llAcYKwH49a5hWp5JiI0fSqEcat5jea8/+BwpHdcXr6H0H0g==
X-Received: by 2002:a05:690c:ec5:b0:8b8:fd84:4e45 with SMTP id
 00721157ae682-8b8fd8450f7mr17054337b3.59.1797890108074; Mon, 21 Dec 2026
 13:55:08 -0800 (PST)
MIME-Version: 1.0
References: <20261211104300.3927882-1-moczulski@gmail.com> <20261221142505.1150160-1-tiago.mlb.vasconcelos@gmail.com>
In-Reply-To: <20261221142505.1150160-1-tiago.mlb.vasconcelos@gmail.com>
From: Bartosz Moczulski <moczulski@gmail.com>
Date: Mon, 21 Dec 2026 22:54:56 +0100
X-Gm-Features: Aa3M54oYMuX5UasoqDmvRQloKuzjyLaRXCVxcSPoMl-lbWs5WymFfQWXS1Mx-2w
Message-ID: <CAOFJLpOPQhchud9ix1OW4QEnX+n0WR3PoOENtANMjZtYwYaJCA@mail.gmail.com>
Subject: Re: [PATCH v2] fetch/gitsm: Fix submodule premirror fetch with BB_FETCH_PREMIRRORONLY
To: Tiago Vasconcelos <tiago.mlb.vasconcelos@gmail.com>
Cc: bitbake-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 21:55:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20646

Hi Tiago,

Thanks for merging the two, this addresses my MIRRORS concern. My tests
pass with it on current master too, so please consider my patch
superseded by this one.

One small thing: my patch was AI-assisted and v2 reuses part of it, so
per the AI-generated code rules in bitbake's AGENTS.md the commit
message may require this line as well. I'll leave it to your judgement:

AI-Generated: Uses Claude Code (Claude Opus 5.5)

Tested-by: Bartosz Moczulski <moczulski@gmail.com>

Cheers,
Bartosz


On Mon, Dec 21, 2026 at 3:25=E2=80=AFPM Tiago Vasconcelos
<tiago.mlb.vasconcelos@gmail.com> wrote:
>
> With BB_FETCH_PREMIRRORONLY enabled, try_mirror_url() sets BB_NO_NETWORK =
to
> True in a copy of the datastore before calling the original fetcher for a
> downloaded mirror tarball, so that no git commands can reach upstream.
>
> For gitsm that datastore is also used to fetch the submodules. The nested
> Fetch object inherits BB_NO_NETWORK=3DTrue and therefore blocks its own
> PREMIRRORS download, even though the parent repository was downloaded fro=
m
> the same premirror. The fetch fails with:
>
> ```text
> gitsm: submodule download failed: NetworkAccess Network access disabled
>   through BB_NO_NETWORK (or set indirectly due to use of
>   BB_FETCH_PREMIRRORONLY) but access requested with command wget ...
> ```
>
> Preserve the original network setting when processing a mirror tarball.
> Use it for nested PREMIRRORS attempts only; leave upstream and MIRRORS
> attempts network-disabled.  An explicitly enabled BB_NO_NETWORK continues
> to block network access to premirrors.
>
> Test full, shallow and recursively nested submodules using local HTTP
> premirrors.  Also cover an unavailable submodule, explicit BB_NO_NETWORK,
> and a failed file:// upstream followed by an HTTP MIRRORS fallback.
>
> Signed-off-by: Tiago Vasconcelos <tiago.mlb.vasconcelos@gmail.com>
> Co-authored-by: Bartosz Moczulski <moczulski@gmail.com>
>
> ---
>
> Hi Bartosz,
>
> Thank you for your feedback and for sharing your alternative fix. This
> revision combines our approaches, addresses the MIRRORS fallback issue
> you identified, and includes additional tests.
>
> Can you have a look and let me know if there is any further improvement n=
eeded?
>
> Best regards,
> Tiago Vasconcelos
>
> ---
>
> diff --git a/lib/bb/fetch/__init__.py b/lib/bb/fetch/__init__.py
> index a4998ddb730b46aa301028951f9ac16157083c1d..f55df361670b7f16ef3d3e5ec=
e6daf031d96dc79 100644
> --- a/lib/bb/fetch/__init__.py
> +++ b/lib/bb/fetch/__init__.py
> @@ -1105,6 +1105,9 @@ def try_mirror_url(fetch, origud, ud, ld, check =3D=
 False):
>
>          if bb.utils.to_boolean(ld.getVar("BB_FETCH_PREMIRRORONLY")):
>              ld =3D ld.createCopy()
> +            # Nested fetches may use the original setting for PREMIRRORS=
,
> +            # but must still block network access to upstream and MIRROR=
S.
> +            ld.setVar("__BB_PREMIRRORONLY_NO_NETWORK", bb.utils.to_boole=
an(ld.getVar("BB_NO_NETWORK"), False))
>              ld.setVar("BB_NO_NETWORK", True)
>
>          if origud.mirrortarballs and os.path.basename(ud.localpath) in o=
rigud.mirrortarballs and os.path.basename(ud.localpath) !=3D os.path.basena=
me(origud.localpath):
> @@ -1935,6 +1938,11 @@ class Fetch(object):
>
>          network =3D self.d.getVar("BB_NO_NETWORK")
>          premirroronly =3D bb.utils.to_boolean(self.d.getVar("BB_FETCH_PR=
EMIRRORONLY"))
> +        outer_network =3D self.d.getVar("__BB_PREMIRRORONLY_NO_NETWORK")
> +        if premirroronly and outer_network is not None:
> +            # Nested fetches need the original setting for PREMIRRORS;
> +            # upstream and MIRRORS remain network-disabled below.
> +            network =3D outer_network
>
>          checksum_missing_messages =3D []
>          for u in urls:
> diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
> index 8e79c1892e4d024ec562789fb97b0db0e49509ce..a58806516d8b2fde0e8504f51=
5bc8c87e9053ff1 100644
> --- a/lib/bb/tests/fetch.py
> +++ b/lib/bb/tests/fetch.py
> @@ -2608,6 +2608,186 @@ class GitShallowTest(FetcherTest):
>          self.fetch_shallow(uri)
>          self.assertRevCount(1)
>
> +class GitSubmodulePremirrorTest(FetcherTest):
> +    def setUp(self):
> +        FetcherTest.setUp(self)
> +        self.gitdir =3D os.path.join(self.tempdir, 'git')
> +        self.srcdir =3D os.path.join(self.tempdir, 'gitsource')
> +        bb.utils.mkdirhier(self.srcdir)
> +        self.git_init(cwd=3Dself.srcdir)
> +        self.d.setVar('WORKDIR', self.tempdir)
> +        self.d.setVar('S', self.gitdir)
> +        self.d.delVar('PREMIRRORS')
> +        self.d.delVar('MIRRORS')
> +        self.d.setVar('SRCREV', '${AUTOREV}')
> +        self.d.setVar('AUTOREV', '${@bb.fetch.get_autorev(d)}')
> +        self.d.setVar("__BBSRCREV_SEEN", "1")
> +
> +    def add_empty_file(self, path, cwd=3DNone):
> +        if cwd is None:
> +            cwd =3D self.srcdir
> +        open(os.path.join(cwd, path), 'w').close()
> +        self.git(['add', path], cwd=3Dcwd)
> +        self.git(['commit', '-m', path, path], cwd=3Dcwd)
> +
> +    def fetch(self, uri):
> +        d =3D self.d.createCopy()
> +        d.setVar('SRC_URI', uri)
> +        uri =3D d.expand(uri)
> +        fetcher =3D bb.fetch.Fetch([uri], d)
> +        fetcher.download()
> +        return fetcher
> +
> +    def assertRevCount(self, expected_count, cwd=3DNone):
> +        if cwd is None:
> +            cwd =3D self.gitdir
> +        actual_count =3D len(self.git(['rev-list', 'HEAD'], cwd=3Dcwd).s=
plitlines())
> +        self.assertEqual(expected_count, actual_count, msg=3D'Object cou=
nt `%d` is not the expected `%d`' % (actual_count, expected_count))
> +
> +    def use_http_premirror(self, mirrordir):
> +        # Serve the prepared downloads locally and allow this host in mi=
rror-only mode.
> +        server =3D HTTPService(mirrordir, host=3D'127.0.0.1')
> +        server.start()
> +        self.addCleanup(server.stop)
> +        self.d.setVar('PREMIRRORS', 'gitsm://.*/.* http://127.0.0.1:%s/'=
 % server.port)
> +        self.d.setVar('BB_FETCH_PREMIRRORONLY', '1')
> +        self.d.setVar('BB_NO_NETWORK', False)
> +        self.d.setVar('BB_ALLOWED_NETWORKS', '127.0.0.1')
> +
> +    def create_submodule_repo(self, submodule_url=3DNone):
> +        self.add_empty_file('a')
> +        self.add_empty_file('b')
> +
> +        submodule_dir =3D os.path.join(self.tempdir, 'gitsubmodule')
> +        bb.utils.mkdirhier(submodule_dir)
> +        self.git_init(cwd=3Dsubmodule_dir)
> +        # Make this look like it was cloned from a remote...
> +        self.git(['config', '--add', 'remote.origin.url', submodule_dir]=
, cwd=3Dsubmodule_dir)
> +        self.git(['config', '--add', 'remote.origin.fetch', '+refs/heads=
/*:refs/remotes/origin/*'], cwd=3Dsubmodule_dir)
> +        self.add_empty_file('asub', cwd=3Dsubmodule_dir)
> +        self.add_empty_file('bsub', cwd=3Dsubmodule_dir)
> +
> +        self.git(['submodule', 'init'], cwd=3Dself.srcdir)
> +        self.git(['-c', 'protocol.file.allow=3Dalways', 'submodule', 'ad=
d', 'file://%s' % submodule_dir], cwd=3Dself.srcdir)
> +        self.git(['submodule', 'update'], cwd=3Dself.srcdir)
> +        if submodule_url is not None:
> +            self.git(['config', '-f', '.gitmodules', 'submodule.gitsubmo=
dule.url', submodule_url], cwd=3Dself.srcdir)
> +        self.git(['commit', '-m', 'submodule', '-a'], cwd=3Dself.srcdir)
> +
> +        uri =3D 'gitsm://%s;protocol=3Dfile;subdir=3D${S};branch=3Dmaste=
r' % self.srcdir
> +        return uri, submodule_dir
> +
> +    def prepare_submodule_premirror(self, uri, shallow=3DFalse):
> +        self.d.setVar('BB_GIT_SHALLOW', '1' if shallow else '0')
> +        self.d.setVar('BB_GENERATE_MIRROR_TARBALLS', not shallow)
> +        self.d.setVar('BB_GENERATE_SHALLOW_TARBALLS', shallow)
> +
> +        # Fetch once to generate the mirror tarballs
> +        self.fetch(uri)
> +
> +        # Stop generating tarballs during the mirror-only fetch.
> +        self.d.setVar('BB_GENERATE_MIRROR_TARBALLS', False)
> +        self.d.setVar('BB_GENERATE_SHALLOW_TARBALLS', False)
> +        mirrordir =3D os.path.join(self.tempdir, 'mirror')
> +        bb.utils.rename(self.dldir, mirrordir)
> +        bb.utils.mkdirhier(self.dldir)
> +        return mirrordir
> +
> +    def check_submodule_premirroronly(self, shallow):
> +        uri, submodule_dir =3D self.create_submodule_repo()
> +        mirrordir =3D self.prepare_submodule_premirror(uri, shallow=3Dsh=
allow)
> +
> +        # Remove the original repositories so the fetch must use the pre=
mirror.
> +        bb.utils.remove(self.gitdir, recurse=3DTrue)
> +        bb.utils.remove(self.srcdir, recurse=3DTrue)
> +        bb.utils.remove(submodule_dir, recurse=3DTrue)
> +
> +        self.use_http_premirror(mirrordir)
> +        self.fetch(uri).unpack(self.d.getVar('WORKDIR'))
> +
> +        # Shallow fetches retain only the tip commit; full fetches retai=
n all commits.
> +        expected_revisions =3D 1 if shallow else 3
> +        self.assertRevCount(expected_revisions)
> +        self.assertTrue(os.listdir(os.path.join(self.gitdir, 'gitsubmodu=
le')))
> +        expected_submodule_revisions =3D 1 if shallow else 2
> +        self.assertRevCount(expected_submodule_revisions, cwd=3Dos.path.=
join(self.gitdir, 'gitsubmodule'))
> +
> +    def test_submodule_premirroronly(self):
> +        """Submodules must be fetched from a network PREMIRRORS with BB_=
FETCH_PREMIRRORONLY"""
> +        self.check_submodule_premirroronly(shallow=3DFalse)
> +
> +    def test_shallow_submodule_premirroronly(self):
> +        """Shallow submodules must be fetched from a network PREMIRRORS =
with BB_FETCH_PREMIRRORONLY"""
> +        self.check_submodule_premirroronly(shallow=3DTrue)
> +
> +    def test_submodule_premirroronly_no_upstream(self):
> +        """A submodule missing from PREMIRRORS must not be fetched from =
upstream"""
> +        uri, submodule_dir =3D self.create_submodule_repo(submodule_url=
=3D'https://git.invalid/sub.git')
> +
> +        # Generate only the parent tarball, leaving the submodule missin=
g from the mirror.
> +        mirrordir =3D self.prepare_submodule_premirror('git://%s;protoco=
l=3Dfile;branch=3Dmaster' % self.srcdir)
> +        bb.utils.remove(self.srcdir, recurse=3DTrue)
> +        bb.utils.remove(submodule_dir, recurse=3DTrue)
> +
> +        self.use_http_premirror(mirrordir)
> +        # The missing submodule premirror must fail instead of falling b=
ack to upstream.
> +        with self.assertRaises(bb.fetch.NetworkAccess) as cm:
> +            self.fetch(uri)
> +        self.assertIn('git.invalid', cm.exception.url)
> +
> +    def test_nested_submodule_premirroronly_unset_network(self):
> +        uri, submodule_dir =3D self.create_submodule_repo()
> +        nested_dir =3D os.path.join(self.tempdir, 'nested')
> +        bb.utils.mkdirhier(nested_dir)
> +        self.git_init(cwd=3Dnested_dir)
> +        self.add_empty_file('nested-file', cwd=3Dnested_dir)
> +        self.git(['-c', 'protocol.file.allow=3Dalways', 'submodule', 'ad=
d',
> +                  'file://%s' % nested_dir, 'nested'], cwd=3Dsubmodule_d=
ir)
> +        self.git(['commit', '-am', 'nested submodule'], cwd=3Dsubmodule_=
dir)
> +        self.git(['-c', 'protocol.file.allow=3Dalways', 'pull'],
> +                 cwd=3Dos.path.join(self.srcdir, 'gitsubmodule'))
> +        self.git(['commit', '-am', 'update submodule'], cwd=3Dself.srcdi=
r)
> +
> +        mirrordir =3D self.prepare_submodule_premirror(uri)
> +        for directory in (self.srcdir, submodule_dir, nested_dir):
> +            bb.utils.remove(directory, recurse=3DTrue)
> +        self.use_http_premirror(mirrordir)
> +        self.d.delVar('BB_NO_NETWORK')
> +        self.fetch(uri).unpack(self.d.getVar('WORKDIR'))
> +        self.assertTrue(os.path.isfile(os.path.join(self.gitdir, 'gitsub=
module', 'nested', 'nested-file')))
> +
> +    def test_submodule_premirroronly_no_network(self):
> +        uri, submodule_dir =3D self.create_submodule_repo()
> +        mirrordir =3D self.prepare_submodule_premirror(uri)
> +        bb.utils.remove(self.srcdir, recurse=3DTrue)
> +        bb.utils.remove(submodule_dir, recurse=3DTrue)
> +
> +        self.use_http_premirror(mirrordir)
> +        self.d.setVar('PREMIRRORS', 'gitsm://.*/.*/gitsource file://%s \=
n%s' %
> +                      (mirrordir, self.d.getVar('PREMIRRORS')))
> +        self.d.setVar('BB_NO_NETWORK', True)
> +        with self.assertRaises(bb.fetch.NetworkAccess) as cm:
> +            self.fetch(uri)
> +        self.assertIn('127.0.0.1', cm.exception.url)
> +        self.assertIn('gitsubmodule', cm.exception.url)
> +        self.assertTrue(os.path.isdir(os.path.join(self.dldir, 'git2', s=
elf.srcdir.strip('/').replace('/', '.'))))
> +
> +    def test_submodule_premirroronly_no_network_mirrors_fallback(self):
> +        uri, submodule_dir =3D self.create_submodule_repo()
> +        mirrordir =3D self.prepare_submodule_premirror(uri)
> +        bb.utils.remove(self.srcdir, recurse=3DTrue)
> +        bb.utils.remove(submodule_dir, recurse=3DTrue)
> +
> +        self.use_http_premirror(mirrordir)
> +        self.d.setVar('MIRRORS', self.d.getVar('PREMIRRORS'))
> +        self.d.setVar('PREMIRRORS', 'gitsm://.*/.*/gitsource file://%s' =
% mirrordir)
> +        with self.assertRaises(bb.fetch.NetworkAccess) as cm:
> +            self.fetch(uri)
> +        self.assertIn('127.0.0.1', cm.exception.url)
> +        self.assertIn('gitsubmodule', cm.exception.url)
> +        self.assertTrue(os.path.isdir(os.path.join(self.dldir, 'git2', s=
elf.srcdir.strip('/').replace('/', '.'))))
> +
> +
>  class GitLfsTest(FetcherTest):
>      def skipIfNoGitLFS():
>          if not shutil.which('git-lfs'):
