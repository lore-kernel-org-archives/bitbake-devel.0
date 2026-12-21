Subject: Re: [PATCH v2] fetch/gitsm: Fix submodule premirror fetch with BB_FETCH_PREMIRRORONLY
To: bitbake-devel@lists.openembedded.org
From: "Tiago Vasconcelos" <tiago.mlb.vasconcelos@gmail.com>
X-Originating-Location: Porto, PT (78.137.195.170)
X-Originating-Platform: Windows Chrome 159
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 05:53:29 -0800
References: <20261204132502.306778-1-tiago.mlb.vasconcelos@gmail.com> <20261211104300.3927882-1-moczulski@gmail.com>
In-Reply-To: <20261211104300.3927882-1-moczulski@gmail.com>
Message-ID: <618901.1797861209741350076@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="fPLqnsbTABxCmuVdVUuF"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 13:53:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20635

--fPLqnsbTABxCmuVdVUuF
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

From: Tiago Vasconcelos <tiago.mlb.vasconcelos@gmail.com>
Subject: [PATCH v2] fetch/gitsm: Fix submodule premirror fetch with BB_FETC=
H_PREMIRRORONLY

With BB_FETCH_PREMIRRORONLY enabled, try_mirror_url() sets BB_NO_NETWORK to
True in a copy of the datastore before calling the original fetcher for a
downloaded mirror tarball, so that no git commands can reach upstream.

For gitsm that datastore is also used to fetch the submodules. The nested
Fetch object inherits BB_NO_NETWORK=3DTrue and therefore blocks its own
PREMIRRORS download, even though the parent repository was downloaded from
the same premirror. The fetch fails with:

```text
gitsm: submodule download failed: NetworkAccess Network access disabled
through BB_NO_NETWORK (or set indirectly due to use of
BB_FETCH_PREMIRRORONLY) but access requested with command wget ...
```

Preserve the original network setting when processing a mirror tarball.
Use it for nested PREMIRRORS attempts only; leave upstream and MIRRORS
attempts network-disabled. =C2=A0An explicitly enabled BB_NO_NETWORK contin=
ues
to block network access to premirrors.

Test full, shallow and recursively nested submodules using local HTTP
premirrors. =C2=A0Also cover an unavailable submodule, explicit BB_NO_NETWO=
RK,
and a failed file:// upstream followed by an HTTP MIRRORS fallback.

Signed-off-by: Tiago Vasconcelos <tiago.mlb.vasconcelos@gmail.com>
Co-authored-by: Bartosz Moczulski <moczulski@gmail.com>

---

Hi Bartosz,

Thank you for your feedback and for sharing your alternative fix. This
revision combines our approaches, addresses the MIRRORS fallback issue
you identified, and includes additional tests.

Can you have a look and let me know if there is any further improvement nee=
ded?

Best regards,
Tiago Vasconcelos

---

diff --git a/lib/bb/fetch/__init__.py b/lib/bb/fetch/__init__.py
index a4998ddb730b46aa301028951f9ac16157083c1d..f55df361670b7f16ef3d3e5ece6=
daf031d96dc79 100644
--- a/lib/bb/fetch/__init__.py
+++ b/lib/bb/fetch/__init__.py
@@ -1105,6 +1105,9 @@ def try_mirror_url(fetch, origud, ud, ld, check =3D F=
alse):

if bb.utils.to_boolean(ld.getVar("BB_FETCH_PREMIRRORONLY")):
ld =3D ld.createCopy()
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# Nested fetches may use the ori=
ginal setting for PREMIRRORS,
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# but must still block network a=
ccess to upstream and MIRRORS.
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ld.setVar("__BB_PREMIRRORONLY_NO=
_NETWORK", bb.utils.to_boolean(ld.getVar("BB_NO_NETWORK"), False))
ld.setVar("BB_NO_NETWORK", True)

if origud.mirrortarballs and os.path.basename(ud.localpath) in origud.mirro=
rtarballs and os.path.basename(ud.localpath) !=3D os.path.basename(origud.l=
ocalpath):
@@ -1935,6 +1938,11 @@ class Fetch(object):

network =3D self.d.getVar("BB_NO_NETWORK")
premirroronly =3D bb.utils.to_boolean(self.d.getVar("BB_FETCH_PREMIRRORONLY=
"))
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0outer_network =3D self.d.getVar("__BB_PREMIRRO=
RONLY_NO_NETWORK")
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0if premirroronly and outer_network is not None=
:
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# Nested fetches need the origin=
al setting for PREMIRRORS;
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# upstream and MIRRORS remain ne=
twork-disabled below.
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0network =3D outer_network

checksum_missing_messages =3D []
for u in urls:
diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
index 8e79c1892e4d024ec562789fb97b0db0e49509ce..a58806516d8b2fde0e8504f515b=
c8c87e9053ff1 100644
--- a/lib/bb/tests/fetch.py
+++ b/lib/bb/tests/fetch.py
@@ -2608,6 +2608,186 @@ class GitShallowTest(FetcherTest):
self.fetch_shallow(uri)
self.assertRevCount(1)

+class GitSubmodulePremirrorTest(FetcherTest):
+ =C2=A0 =C2=A0def setUp(self):
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0FetcherTest.setUp(self)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.gitdir =3D os.path.join(self.tempdir, 'gi=
t')
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.srcdir =3D os.path.join(self.tempdir, 'gi=
tsource')
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0bb.utils.mkdirhier(self.srcdir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.git_init(cwd=3Dself.srcdir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.setVar('WORKDIR', self.tempdir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.setVar('S', self.gitdir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.delVar('PREMIRRORS')
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.delVar('MIRRORS')
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.setVar('SRCREV', '${AUTOREV}')
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.setVar('AUTOREV', '${@bb.fetch.get_auto=
rev(d)}')
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.setVar("__BBSRCREV_SEEN", "1")
+
+ =C2=A0 =C2=A0def add_empty_file(self, path, cwd=3DNone):
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0if cwd is None:
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cwd =3D self.srcdir
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0open(os.path.join(cwd, path), 'w').close()
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.git(['add', path], cwd=3Dcwd)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.git(['commit', '-m', path, path], cwd=3Dc=
wd)
+
+ =C2=A0 =C2=A0def fetch(self, uri):
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0d =3D self.d.createCopy()
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0d.setVar('SRC_URI', uri)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0uri =3D d.expand(uri)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0fetcher =3D bb.fetch.Fetch([uri], d)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0fetcher.download()
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0return fetcher
+
+ =C2=A0 =C2=A0def assertRevCount(self, expected_count, cwd=3DNone):
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0if cwd is None:
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cwd =3D self.gitdir
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0actual_count =3D len(self.git(['rev-list', 'HE=
AD'], cwd=3Dcwd).splitlines())
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.assertEqual(expected_count, actual_count,=
 msg=3D'Object count `%d` is not the expected `%d`' % (actual_count, expect=
ed_count))
+
+ =C2=A0 =C2=A0def use_http_premirror(self, mirrordir):
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0# Serve the prepared downloads locally and all=
ow this host in mirror-only mode.
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0server =3D HTTPService(mirrordir, host=3D'127.=
0.0.1')
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0server.start()
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.addCleanup(server.stop)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.setVar('PREMIRRORS', 'gitsm://.*/.* htt=
p://127.0.0.1:%s/' % server.port)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.setVar('BB_FETCH_PREMIRRORONLY', '1')
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.setVar('BB_NO_NETWORK', False)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.setVar('BB_ALLOWED_NETWORKS', '127.0.0.=
1')
+
+ =C2=A0 =C2=A0def create_submodule_repo(self, submodule_url=3DNone):
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.add_empty_file('a')
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.add_empty_file('b')
+
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0submodule_dir =3D os.path.join(self.tempdir, '=
gitsubmodule')
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0bb.utils.mkdirhier(submodule_dir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.git_init(cwd=3Dsubmodule_dir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0# Make this look like it was cloned from a rem=
ote...
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.git(['config', '--add', 'remote.origin.ur=
l', submodule_dir], cwd=3Dsubmodule_dir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.git(['config', '--add', 'remote.origin.fe=
tch', '+refs/heads/*:refs/remotes/origin/*'], cwd=3Dsubmodule_dir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.add_empty_file('asub', cwd=3Dsubmodule_di=
r)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.add_empty_file('bsub', cwd=3Dsubmodule_di=
r)
+
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.git(['submodule', 'init'], cwd=3Dself.src=
dir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.git(['-c', 'protocol.file.allow=3Dalways'=
, 'submodule', 'add', 'file://%s' % submodule_dir], cwd=3Dself.srcdir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.git(['submodule', 'update'], cwd=3Dself.s=
rcdir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0if submodule_url is not None:
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0self.git(['config', '-f', '.gitm=
odules', 'submodule.gitsubmodule.url', submodule_url], cwd=3Dself.srcdir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.git(['commit', '-m', 'submodule', '-a'], =
cwd=3Dself.srcdir)
+
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0uri =3D 'gitsm://%s;protocol=3Dfile;subdir=3D$=
{S};branch=3Dmaster' % self.srcdir
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0return uri, submodule_dir
+
+ =C2=A0 =C2=A0def prepare_submodule_premirror(self, uri, shallow=3DFalse):
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.setVar('BB_GIT_SHALLOW', '1' if shallow=
 else '0')
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.setVar('BB_GENERATE_MIRROR_TARBALLS', n=
ot shallow)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.setVar('BB_GENERATE_SHALLOW_TARBALLS', =
shallow)
+
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0# Fetch once to generate the mirror tarballs
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.fetch(uri)
+
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0# Stop generating tarballs during the mirror-o=
nly fetch.
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.setVar('BB_GENERATE_MIRROR_TARBALLS', F=
alse)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.setVar('BB_GENERATE_SHALLOW_TARBALLS', =
False)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0mirrordir =3D os.path.join(self.tempdir, 'mirr=
or')
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0bb.utils.rename(self.dldir, mirrordir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0bb.utils.mkdirhier(self.dldir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0return mirrordir
+
+ =C2=A0 =C2=A0def check_submodule_premirroronly(self, shallow):
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0uri, submodule_dir =3D self.create_submodule_r=
epo()
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0mirrordir =3D self.prepare_submodule_premirror=
(uri, shallow=3Dshallow)
+
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0# Remove the original repositories so the fetc=
h must use the premirror.
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0bb.utils.remove(self.gitdir, recurse=3DTrue)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0bb.utils.remove(self.srcdir, recurse=3DTrue)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0bb.utils.remove(submodule_dir, recurse=3DTrue)
+
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.use_http_premirror(mirrordir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.fetch(uri).unpack(self.d.getVar('WORKDIR'=
))
+
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0# Shallow fetches retain only the tip commit; =
full fetches retain all commits.
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0expected_revisions =3D 1 if shallow else 3
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.assertRevCount(expected_revisions)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.assertTrue(os.listdir(os.path.join(self.g=
itdir, 'gitsubmodule')))
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0expected_submodule_revisions =3D 1 if shallow =
else 2
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.assertRevCount(expected_submodule_revisio=
ns, cwd=3Dos.path.join(self.gitdir, 'gitsubmodule'))
+
+ =C2=A0 =C2=A0def test_submodule_premirroronly(self):
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0"""Submodules must be fetched from a network P=
REMIRRORS with BB_FETCH_PREMIRRORONLY"""
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.check_submodule_premirroronly(shallow=3DF=
alse)
+
+ =C2=A0 =C2=A0def test_shallow_submodule_premirroronly(self):
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0"""Shallow submodules must be fetched from a n=
etwork PREMIRRORS with BB_FETCH_PREMIRRORONLY"""
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.check_submodule_premirroronly(shallow=3DT=
rue)
+
+ =C2=A0 =C2=A0def test_submodule_premirroronly_no_upstream(self):
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0"""A submodule missing from PREMIRRORS must no=
t be fetched from upstream"""
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0uri, submodule_dir =3D self.create_submodule_r=
epo(submodule_url=3D'https://git.invalid/sub.git')
+
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0# Generate only the parent tarball, leaving th=
e submodule missing from the mirror.
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0mirrordir =3D self.prepare_submodule_premirror=
('git://%s;protocol=3Dfile;branch=3Dmaster' % self.srcdir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0bb.utils.remove(self.srcdir, recurse=3DTrue)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0bb.utils.remove(submodule_dir, recurse=3DTrue)
+
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.use_http_premirror(mirrordir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0# The missing submodule premirror must fail in=
stead of falling back to upstream.
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0with self.assertRaises(bb.fetch.NetworkAccess)=
 as cm:
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0self.fetch(uri)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.assertIn('git.invalid', cm.exception.url)
+
+ =C2=A0 =C2=A0def test_nested_submodule_premirroronly_unset_network(self):
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0uri, submodule_dir =3D self.create_submodule_r=
epo()
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0nested_dir =3D os.path.join(self.tempdir, 'nes=
ted')
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0bb.utils.mkdirhier(nested_dir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.git_init(cwd=3Dnested_dir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.add_empty_file('nested-file', cwd=3Dneste=
d_dir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.git(['-c', 'protocol.file.allow=3Dalways'=
, 'submodule', 'add',
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0'file://%s'=
 % nested_dir, 'nested'], cwd=3Dsubmodule_dir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.git(['commit', '-am', 'nested submodule']=
, cwd=3Dsubmodule_dir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.git(['-c', 'protocol.file.allow=3Dalways'=
, 'pull'],
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cwd=3Dos.path.joi=
n(self.srcdir, 'gitsubmodule'))
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.git(['commit', '-am', 'update submodule']=
, cwd=3Dself.srcdir)
+
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0mirrordir =3D self.prepare_submodule_premirror=
(uri)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0for directory in (self.srcdir, submodule_dir, =
nested_dir):
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bb.utils.remove(directory, recur=
se=3DTrue)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.use_http_premirror(mirrordir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.delVar('BB_NO_NETWORK')
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.fetch(uri).unpack(self.d.getVar('WORKDIR'=
))
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.assertTrue(os.path.isfile(os.path.join(se=
lf.gitdir, 'gitsubmodule', 'nested', 'nested-file')))
+
+ =C2=A0 =C2=A0def test_submodule_premirroronly_no_network(self):
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0uri, submodule_dir =3D self.create_submodule_r=
epo()
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0mirrordir =3D self.prepare_submodule_premirror=
(uri)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0bb.utils.remove(self.srcdir, recurse=3DTrue)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0bb.utils.remove(submodule_dir, recurse=3DTrue)
+
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.use_http_premirror(mirrordir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.setVar('PREMIRRORS', 'gitsm://.*/.*/git=
source file://%s \n%s' %
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0(mirrordir, self.d.getVar('PREMIRRORS')))
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.setVar('BB_NO_NETWORK', True)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0with self.assertRaises(bb.fetch.NetworkAccess)=
 as cm:
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0self.fetch(uri)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.assertIn('127.0.0.1', cm.exception.url)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.assertIn('gitsubmodule', cm.exception.url=
)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.assertTrue(os.path.isdir(os.path.join(sel=
f.dldir, 'git2', self.srcdir.strip('/').replace('/', '.'))))
+
+ =C2=A0 =C2=A0def test_submodule_premirroronly_no_network_mirrors_fallback=
(self):
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0uri, submodule_dir =3D self.create_submodule_r=
epo()
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0mirrordir =3D self.prepare_submodule_premirror=
(uri)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0bb.utils.remove(self.srcdir, recurse=3DTrue)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0bb.utils.remove(submodule_dir, recurse=3DTrue)
+
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.use_http_premirror(mirrordir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.setVar('MIRRORS', self.d.getVar('PREMIR=
RORS'))
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.d.setVar('PREMIRRORS', 'gitsm://.*/.*/git=
source file://%s' % mirrordir)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0with self.assertRaises(bb.fetch.NetworkAccess)=
 as cm:
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0self.fetch(uri)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.assertIn('127.0.0.1', cm.exception.url)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.assertIn('gitsubmodule', cm.exception.url=
)
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0self.assertTrue(os.path.isdir(os.path.join(sel=
f.dldir, 'git2', self.srcdir.strip('/').replace('/', '.'))))
+
+
class GitLfsTest(FetcherTest):
def skipIfNoGitLFS():
if not shutil.which('git-lfs'):

--fPLqnsbTABxCmuVdVUuF
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<div>From: Tiago Vasconcelos &lt;tiago.mlb.vasconcelos@gmail.com&gt;<br />S=
ubject: [PATCH v2] fetch/gitsm: Fix submodule premirror fetch with BB_FETCH=
_PREMIRRORONLY<br /><br />With BB_FETCH_PREMIRRORONLY enabled, try_mirror_u=
rl() sets BB_NO_NETWORK to<br />True in a copy of the datastore before call=
ing the original fetcher for a<br />downloaded mirror tarball, so that no g=
it commands can reach upstream.<br /><br />For gitsm that datastore is also=
 used to fetch the submodules. The nested<br />Fetch object inherits BB_NO_=
NETWORK=3DTrue and therefore blocks its own<br />PREMIRRORS download, even =
though the parent repository was downloaded from<br />the same premirror. T=
he fetch fails with:<br /><br />```text<br />gitsm: submodule download fail=
ed: NetworkAccess Network access disabled<br />&nbsp; through BB_NO_NETWORK=
 (or set indirectly due to use of<br />&nbsp; BB_FETCH_PREMIRRORONLY) but a=
ccess requested with command wget ...<br />```<br /><br />Preserve the orig=
inal network setting when processing a mirror tarball.<br />Use it for nest=
ed PREMIRRORS attempts only; leave upstream and MIRRORS<br />attempts netwo=
rk-disabled. &nbsp;An explicitly enabled BB_NO_NETWORK continues<br />to bl=
ock network access to premirrors.<br /><br />Test full, shallow and recursi=
vely nested submodules using local HTTP<br />premirrors. &nbsp;Also cover a=
n unavailable submodule, explicit BB_NO_NETWORK,<br />and a failed file:// =
upstream followed by an HTTP MIRRORS fallback.<br /><br />Signed-off-by: Ti=
ago Vasconcelos &lt;tiago.mlb.vasconcelos@gmail.com&gt;<br />Co-authored-by=
: Bartosz Moczulski &lt;moczulski@gmail.com&gt;<br /><br />---<br /><br />H=
i Bartosz,<br /><br />Thank you for your feedback and for sharing your alte=
rnative fix. This<br />revision combines our approaches, addresses the MIRR=
ORS fallback issue<br />you identified, and includes additional tests.<br /=
><br />Can you have a look and let me know if there is any further improvem=
ent needed?<br /><br />Best regards,<br />Tiago Vasconcelos<br /><br />---<=
br /><br />diff --git a/lib/bb/fetch/__init__.py b/lib/bb/fetch/__init__.py=
<br />index a4998ddb730b46aa301028951f9ac16157083c1d..f55df361670b7f16ef3d3=
e5ece6daf031d96dc79 100644<br />--- a/lib/bb/fetch/__init__.py<br />+++ b/l=
ib/bb/fetch/__init__.py<br />@@ -1105,6 +1105,9 @@ def try_mirror_url(fetch=
, origud, ud, ld, check =3D False):<br />&nbsp;<br />&nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp;if bb.utils.to_boolean(ld.getVar("BB_FETCH_PREMIRRORONLY")):<br=
 />&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;ld =3D ld.createCopy()<b=
r />+ &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;# Nested fetches may use the=
 original setting for PREMIRRORS,<br />+ &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;=
 &nbsp;# but must still block network access to upstream and MIRRORS.<br />=
+ &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;ld.setVar("__BB_PREMIRRORONLY_NO=
_NETWORK", bb.utils.to_boolean(ld.getVar("BB_NO_NETWORK"), False))<br />&nb=
sp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;ld.setVar("BB_NO_NETWORK", Tru=
e)<br />&nbsp;<br />&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;if origud.mirrortarba=
lls and os.path.basename(ud.localpath) in origud.mirrortarballs and os.path=
.basename(ud.localpath) !=3D os.path.basename(origud.localpath):<br />@@ -1=
935,6 +1938,11 @@ class Fetch(object):<br />&nbsp;<br />&nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp;network =3D self.d.getVar("BB_NO_NETWORK")<br />&nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp;premirroronly =3D bb.utils.to_boolean(self.d.getVar("=
BB_FETCH_PREMIRRORONLY"))<br />+ &nbsp; &nbsp; &nbsp; &nbsp;outer_network =
=3D self.d.getVar("__BB_PREMIRRORONLY_NO_NETWORK")<br />+ &nbsp; &nbsp; &nb=
sp; &nbsp;if premirroronly and outer_network is not None:<br />+ &nbsp; &nb=
sp; &nbsp; &nbsp; &nbsp; &nbsp;# Nested fetches need the original setting f=
or PREMIRRORS;<br />+ &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;# upstream a=
nd MIRRORS remain network-disabled below.<br />+ &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp;network =3D outer_network<br />&nbsp;<br />&nbsp; &nbsp; &nb=
sp; &nbsp; &nbsp;checksum_missing_messages =3D []<br />&nbsp; &nbsp; &nbsp;=
 &nbsp; &nbsp;for u in urls:<br />diff --git a/lib/bb/tests/fetch.py b/lib/=
bb/tests/fetch.py<br />index 8e79c1892e4d024ec562789fb97b0db0e49509ce..a588=
06516d8b2fde0e8504f515bc8c87e9053ff1 100644<br />--- a/lib/bb/tests/fetch.p=
y<br />+++ b/lib/bb/tests/fetch.py<br />@@ -2608,6 +2608,186 @@ class GitSh=
allowTest(FetcherTest):<br />&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;self.fetch_s=
hallow(uri)<br />&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;self.assertRevCount(1)<b=
r />&nbsp;<br />+class GitSubmodulePremirrorTest(FetcherTest):<br />+ &nbsp=
; &nbsp;def setUp(self):<br />+ &nbsp; &nbsp; &nbsp; &nbsp;FetcherTest.setU=
p(self)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.gitdir =3D os.path.join(self=
.tempdir, 'git')<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.srcdir =3D os.path.=
join(self.tempdir, 'gitsource')<br />+ &nbsp; &nbsp; &nbsp; &nbsp;bb.utils.=
mkdirhier(self.srcdir)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.git_init(cwd=
=3Dself.srcdir)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.d.setVar('WORKDIR', =
self.tempdir)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.d.setVar('S', self.git=
dir)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.d.delVar('PREMIRRORS')<br />+ &=
nbsp; &nbsp; &nbsp; &nbsp;self.d.delVar('MIRRORS')<br />+ &nbsp; &nbsp; &nb=
sp; &nbsp;self.d.setVar('SRCREV', '${AUTOREV}')<br />+ &nbsp; &nbsp; &nbsp;=
 &nbsp;self.d.setVar('AUTOREV', '${@bb.fetch.get_autorev(d)}')<br />+ &nbsp=
; &nbsp; &nbsp; &nbsp;self.d.setVar("__BBSRCREV_SEEN", "1")<br />+<br />+ &=
nbsp; &nbsp;def add_empty_file(self, path, cwd=3DNone):<br />+ &nbsp; &nbsp=
; &nbsp; &nbsp;if cwd is None:<br />+ &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &n=
bsp;cwd =3D self.srcdir<br />+ &nbsp; &nbsp; &nbsp; &nbsp;open(os.path.join=
(cwd, path), 'w').close()<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.git(['add'=
, path], cwd=3Dcwd)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.git(['commit', '=
-m', path, path], cwd=3Dcwd)<br />+<br />+ &nbsp; &nbsp;def fetch(self, uri=
):<br />+ &nbsp; &nbsp; &nbsp; &nbsp;d =3D self.d.createCopy()<br />+ &nbsp=
; &nbsp; &nbsp; &nbsp;d.setVar('SRC_URI', uri)<br />+ &nbsp; &nbsp; &nbsp; =
&nbsp;uri =3D d.expand(uri)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;fetcher =3D b=
b.fetch.Fetch([uri], d)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;fetcher.download(=
)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;return fetcher<br />+<br />+ &nbsp; &nb=
sp;def assertRevCount(self, expected_count, cwd=3DNone):<br />+ &nbsp; &nbs=
p; &nbsp; &nbsp;if cwd is None:<br />+ &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp;cwd =3D self.gitdir<br />+ &nbsp; &nbsp; &nbsp; &nbsp;actual_count =3D=
 len(self.git(['rev-list', 'HEAD'], cwd=3Dcwd).splitlines())<br />+ &nbsp; =
&nbsp; &nbsp; &nbsp;self.assertEqual(expected_count, actual_count, msg=3D'O=
bject count `%d` is not the expected `%d`' % (actual_count, expected_count)=
)<br />+<br />+ &nbsp; &nbsp;def use_http_premirror(self, mirrordir):<br />=
+ &nbsp; &nbsp; &nbsp; &nbsp;# Serve the prepared downloads locally and all=
ow this host in mirror-only mode.<br />+ &nbsp; &nbsp; &nbsp; &nbsp;server =
=3D HTTPService(mirrordir, host=3D'127.0.0.1')<br />+ &nbsp; &nbsp; &nbsp; =
&nbsp;server.start()<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.addCleanup(serv=
er.stop)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.d.setVar('PREMIRRORS', 'git=
sm://.*/.* http://127.0.0.1:%s/' % server.port)<br />+ &nbsp; &nbsp; &nbsp;=
 &nbsp;self.d.setVar('BB_FETCH_PREMIRRORONLY', '1')<br />+ &nbsp; &nbsp; &n=
bsp; &nbsp;self.d.setVar('BB_NO_NETWORK', False)<br />+ &nbsp; &nbsp; &nbsp=
; &nbsp;self.d.setVar('BB_ALLOWED_NETWORKS', '127.0.0.1')<br />+<br />+ &nb=
sp; &nbsp;def create_submodule_repo(self, submodule_url=3DNone):<br />+ &nb=
sp; &nbsp; &nbsp; &nbsp;self.add_empty_file('a')<br />+ &nbsp; &nbsp; &nbsp=
; &nbsp;self.add_empty_file('b')<br />+<br />+ &nbsp; &nbsp; &nbsp; &nbsp;s=
ubmodule_dir =3D os.path.join(self.tempdir, 'gitsubmodule')<br />+ &nbsp; &=
nbsp; &nbsp; &nbsp;bb.utils.mkdirhier(submodule_dir)<br />+ &nbsp; &nbsp; &=
nbsp; &nbsp;self.git_init(cwd=3Dsubmodule_dir)<br />+ &nbsp; &nbsp; &nbsp; =
&nbsp;# Make this look like it was cloned from a remote...<br />+ &nbsp; &n=
bsp; &nbsp; &nbsp;self.git(['config', '--add', 'remote.origin.url', submodu=
le_dir], cwd=3Dsubmodule_dir)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.git(['=
config', '--add', 'remote.origin.fetch', '+refs/heads/*:refs/remotes/origin=
/*'], cwd=3Dsubmodule_dir)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.add_empty=
_file('asub', cwd=3Dsubmodule_dir)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.a=
dd_empty_file('bsub', cwd=3Dsubmodule_dir)<br />+<br />+ &nbsp; &nbsp; &nbs=
p; &nbsp;self.git(['submodule', 'init'], cwd=3Dself.srcdir)<br />+ &nbsp; &=
nbsp; &nbsp; &nbsp;self.git(['-c', 'protocol.file.allow=3Dalways', 'submodu=
le', 'add', 'file://%s' % submodule_dir], cwd=3Dself.srcdir)<br />+ &nbsp; =
&nbsp; &nbsp; &nbsp;self.git(['submodule', 'update'], cwd=3Dself.srcdir)<br=
 />+ &nbsp; &nbsp; &nbsp; &nbsp;if submodule_url is not None:<br />+ &nbsp;=
 &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;self.git(['config', '-f', '.gitmodules',=
 'submodule.gitsubmodule.url', submodule_url], cwd=3Dself.srcdir)<br />+ &n=
bsp; &nbsp; &nbsp; &nbsp;self.git(['commit', '-m', 'submodule', '-a'], cwd=
=3Dself.srcdir)<br />+<br />+ &nbsp; &nbsp; &nbsp; &nbsp;uri =3D 'gitsm://%=
s;protocol=3Dfile;subdir=3D${S};branch=3Dmaster' % self.srcdir<br />+ &nbsp=
; &nbsp; &nbsp; &nbsp;return uri, submodule_dir<br />+<br />+ &nbsp; &nbsp;=
def prepare_submodule_premirror(self, uri, shallow=3DFalse):<br />+ &nbsp; =
&nbsp; &nbsp; &nbsp;self.d.setVar('BB_GIT_SHALLOW', '1' if shallow else '0'=
)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.d.setVar('BB_GENERATE_MIRROR_TARBA=
LLS', not shallow)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.d.setVar('BB_GENE=
RATE_SHALLOW_TARBALLS', shallow)<br />+<br />+ &nbsp; &nbsp; &nbsp; &nbsp;#=
 Fetch once to generate the mirror tarballs<br />+ &nbsp; &nbsp; &nbsp; &nb=
sp;self.fetch(uri)<br />+<br />+ &nbsp; &nbsp; &nbsp; &nbsp;# Stop generati=
ng tarballs during the mirror-only fetch.<br />+ &nbsp; &nbsp; &nbsp; &nbsp=
;self.d.setVar('BB_GENERATE_MIRROR_TARBALLS', False)<br />+ &nbsp; &nbsp; &=
nbsp; &nbsp;self.d.setVar('BB_GENERATE_SHALLOW_TARBALLS', False)<br />+ &nb=
sp; &nbsp; &nbsp; &nbsp;mirrordir =3D os.path.join(self.tempdir, 'mirror')<=
br />+ &nbsp; &nbsp; &nbsp; &nbsp;bb.utils.rename(self.dldir, mirrordir)<br=
 />+ &nbsp; &nbsp; &nbsp; &nbsp;bb.utils.mkdirhier(self.dldir)<br />+ &nbsp=
; &nbsp; &nbsp; &nbsp;return mirrordir<br />+<br />+ &nbsp; &nbsp;def check=
_submodule_premirroronly(self, shallow):<br />+ &nbsp; &nbsp; &nbsp; &nbsp;=
uri, submodule_dir =3D self.create_submodule_repo()<br />+ &nbsp; &nbsp; &n=
bsp; &nbsp;mirrordir =3D self.prepare_submodule_premirror(uri, shallow=3Dsh=
allow)<br />+<br />+ &nbsp; &nbsp; &nbsp; &nbsp;# Remove the original repos=
itories so the fetch must use the premirror.<br />+ &nbsp; &nbsp; &nbsp; &n=
bsp;bb.utils.remove(self.gitdir, recurse=3DTrue)<br />+ &nbsp; &nbsp; &nbsp=
; &nbsp;bb.utils.remove(self.srcdir, recurse=3DTrue)<br />+ &nbsp; &nbsp; &=
nbsp; &nbsp;bb.utils.remove(submodule_dir, recurse=3DTrue)<br />+<br />+ &n=
bsp; &nbsp; &nbsp; &nbsp;self.use_http_premirror(mirrordir)<br />+ &nbsp; &=
nbsp; &nbsp; &nbsp;self.fetch(uri).unpack(self.d.getVar('WORKDIR'))<br />+<=
br />+ &nbsp; &nbsp; &nbsp; &nbsp;# Shallow fetches retain only the tip com=
mit; full fetches retain all commits.<br />+ &nbsp; &nbsp; &nbsp; &nbsp;exp=
ected_revisions =3D 1 if shallow else 3<br />+ &nbsp; &nbsp; &nbsp; &nbsp;s=
elf.assertRevCount(expected_revisions)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;se=
lf.assertTrue(os.listdir(os.path.join(self.gitdir, 'gitsubmodule')))<br />+=
 &nbsp; &nbsp; &nbsp; &nbsp;expected_submodule_revisions =3D 1 if shallow e=
lse 2<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.assertRevCount(expected_submod=
ule_revisions, cwd=3Dos.path.join(self.gitdir, 'gitsubmodule'))<br />+<br /=
>+ &nbsp; &nbsp;def test_submodule_premirroronly(self):<br />+ &nbsp; &nbsp=
; &nbsp; &nbsp;"""Submodules must be fetched from a network PREMIRRORS with=
 BB_FETCH_PREMIRRORONLY"""<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.check_sub=
module_premirroronly(shallow=3DFalse)<br />+<br />+ &nbsp; &nbsp;def test_s=
hallow_submodule_premirroronly(self):<br />+ &nbsp; &nbsp; &nbsp; &nbsp;"""=
Shallow submodules must be fetched from a network PREMIRRORS with BB_FETCH_=
PREMIRRORONLY"""<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.check_submodule_pre=
mirroronly(shallow=3DTrue)<br />+<br />+ &nbsp; &nbsp;def test_submodule_pr=
emirroronly_no_upstream(self):<br />+ &nbsp; &nbsp; &nbsp; &nbsp;"""A submo=
dule missing from PREMIRRORS must not be fetched from upstream"""<br />+ &n=
bsp; &nbsp; &nbsp; &nbsp;uri, submodule_dir =3D self.create_submodule_repo(=
submodule_url=3D'https://git.invalid/sub.git')<br />+<br />+ &nbsp; &nbsp; =
&nbsp; &nbsp;# Generate only the parent tarball, leaving the submodule miss=
ing from the mirror.<br />+ &nbsp; &nbsp; &nbsp; &nbsp;mirrordir =3D self.p=
repare_submodule_premirror('git://%s;protocol=3Dfile;branch=3Dmaster' % sel=
f.srcdir)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;bb.utils.remove(self.srcdir, re=
curse=3DTrue)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;bb.utils.remove(submodule_d=
ir, recurse=3DTrue)<br />+<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.use_http_=
premirror(mirrordir)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;# The missing submod=
ule premirror must fail instead of falling back to upstream.<br />+ &nbsp; =
&nbsp; &nbsp; &nbsp;with self.assertRaises(bb.fetch.NetworkAccess) as cm:<b=
r />+ &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;self.fetch(uri)<br />+ &nbsp=
; &nbsp; &nbsp; &nbsp;self.assertIn('git.invalid', cm.exception.url)<br />+=
<br />+ &nbsp; &nbsp;def test_nested_submodule_premirroronly_unset_network(=
self):<br />+ &nbsp; &nbsp; &nbsp; &nbsp;uri, submodule_dir =3D self.create=
_submodule_repo()<br />+ &nbsp; &nbsp; &nbsp; &nbsp;nested_dir =3D os.path.=
join(self.tempdir, 'nested')<br />+ &nbsp; &nbsp; &nbsp; &nbsp;bb.utils.mkd=
irhier(nested_dir)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.git_init(cwd=3Dne=
sted_dir)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.add_empty_file('nested-fil=
e', cwd=3Dnested_dir)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.git(['-c', 'pr=
otocol.file.allow=3Dalways', 'submodule', 'add',<br />+ &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;'file://%s' % nested_dir, 'neste=
d'], cwd=3Dsubmodule_dir)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.git(['comm=
it', '-am', 'nested submodule'], cwd=3Dsubmodule_dir)<br />+ &nbsp; &nbsp; =
&nbsp; &nbsp;self.git(['-c', 'protocol.file.allow=3Dalways', 'pull'],<br />=
+ &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; cwd=3Dos.path.joi=
n(self.srcdir, 'gitsubmodule'))<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.git(=
['commit', '-am', 'update submodule'], cwd=3Dself.srcdir)<br />+<br />+ &nb=
sp; &nbsp; &nbsp; &nbsp;mirrordir =3D self.prepare_submodule_premirror(uri)=
<br />+ &nbsp; &nbsp; &nbsp; &nbsp;for directory in (self.srcdir, submodule=
_dir, nested_dir):<br />+ &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;bb.utils=
.remove(directory, recurse=3DTrue)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.u=
se_http_premirror(mirrordir)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.d.delVa=
r('BB_NO_NETWORK')<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.fetch(uri).unpack=
(self.d.getVar('WORKDIR'))<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.assertTru=
e(os.path.isfile(os.path.join(self.gitdir, 'gitsubmodule', 'nested', 'neste=
d-file')))<br />+<br />+ &nbsp; &nbsp;def test_submodule_premirroronly_no_n=
etwork(self):<br />+ &nbsp; &nbsp; &nbsp; &nbsp;uri, submodule_dir =3D self=
.create_submodule_repo()<br />+ &nbsp; &nbsp; &nbsp; &nbsp;mirrordir =3D se=
lf.prepare_submodule_premirror(uri)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;bb.ut=
ils.remove(self.srcdir, recurse=3DTrue)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;b=
b.utils.remove(submodule_dir, recurse=3DTrue)<br />+<br />+ &nbsp; &nbsp; &=
nbsp; &nbsp;self.use_http_premirror(mirrordir)<br />+ &nbsp; &nbsp; &nbsp; =
&nbsp;self.d.setVar('PREMIRRORS', 'gitsm://.*/.*/gitsource file://%s \n%s' =
%<br />+ &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nb=
sp; &nbsp;(mirrordir, self.d.getVar('PREMIRRORS')))<br />+ &nbsp; &nbsp; &n=
bsp; &nbsp;self.d.setVar('BB_NO_NETWORK', True)<br />+ &nbsp; &nbsp; &nbsp;=
 &nbsp;with self.assertRaises(bb.fetch.NetworkAccess) as cm:<br />+ &nbsp; =
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;self.fetch(uri)<br />+ &nbsp; &nbsp; &nbs=
p; &nbsp;self.assertIn('127.0.0.1', cm.exception.url)<br />+ &nbsp; &nbsp; =
&nbsp; &nbsp;self.assertIn('gitsubmodule', cm.exception.url)<br />+ &nbsp; =
&nbsp; &nbsp; &nbsp;self.assertTrue(os.path.isdir(os.path.join(self.dldir, =
'git2', self.srcdir.strip('/').replace('/', '.'))))<br />+<br />+ &nbsp; &n=
bsp;def test_submodule_premirroronly_no_network_mirrors_fallback(self):<br =
/>+ &nbsp; &nbsp; &nbsp; &nbsp;uri, submodule_dir =3D self.create_submodule=
_repo()<br />+ &nbsp; &nbsp; &nbsp; &nbsp;mirrordir =3D self.prepare_submod=
ule_premirror(uri)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;bb.utils.remove(self.s=
rcdir, recurse=3DTrue)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;bb.utils.remove(su=
bmodule_dir, recurse=3DTrue)<br />+<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.=
use_http_premirror(mirrordir)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.d.setV=
ar('MIRRORS', self.d.getVar('PREMIRRORS'))<br />+ &nbsp; &nbsp; &nbsp; &nbs=
p;self.d.setVar('PREMIRRORS', 'gitsm://.*/.*/gitsource file://%s' % mirrord=
ir)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;with self.assertRaises(bb.fetch.Netwo=
rkAccess) as cm:<br />+ &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;self.fetch=
(uri)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.assertIn('127.0.0.1', cm.excep=
tion.url)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.assertIn('gitsubmodule', c=
m.exception.url)<br />+ &nbsp; &nbsp; &nbsp; &nbsp;self.assertTrue(os.path.=
isdir(os.path.join(self.dldir, 'git2', self.srcdir.strip('/').replace('/', =
'.'))))<br />+<br />+<br />&nbsp;class GitLfsTest(FetcherTest):<br />&nbsp;=
 &nbsp; &nbsp;def skipIfNoGitLFS():<br />&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;=
if not shutil.which('git-lfs'):</div>

--fPLqnsbTABxCmuVdVUuF--
