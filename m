Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6279.1796850776693313319
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 13:12:56 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=zTYIqaUY;
 spf=pass (domain: est.tech, ip: 52.101.66.28, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QSMKcGVIR2mQiPqMCW3czW88eMg/G2i7FnkU2LUftFR9L69Kv+3GLeMX2s2MkFFmzg+BxMqtYTs7bqwhflAj0m2FmSXrxyxxtvumFIszANzKemECpfsF5Uyfj8WC3fGOw4JzkJvglN//CxlHXtiFAWocfhh293DETZRrMKHtqypdluyS1jsDq7wjpow+5lv5NYymD/scItsbmKFNdJDHvhVOA25tXXQXC+uxmGwUmeyxZpRhe4bDIezIvojjGW/5Vc8fmYEm8gYx/JGiUyiO7G+k9TjGu6hy6k8sK5svl2V3w7tIzlHBZfrTt8x53TWBkTcXg2k0K7/bFqPI0IsmWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E6PB6Y5g67oE6UUMwIp3pGU+4YK9KBWfBoV1dlSKy/Y=;
 b=vLI6ynHKzM5oK811WYK+ZrCZ+u0M1hP09Jo1zQScfNS19ICuEFYMg8IA9XLOUPgN93PDXzceRY50d3rXzdLPuiWylQ+s9XLe8+mHRdYvUkO3+ggqmsRtdCPzHui25CiAnaX2SFh0ZKBXnI1JuyMlHCL15+rAMYY0QlDKbeofmFN913R8FlzcOzD4JbPdN0692CklPvXyM1jo80pyCeSEVmjvA1mNPOgNuDcH7bZpvuADw+pGeY8cOMoXCmQBZ5OyzE4fDtZDjmtfcw42TAVB4gcLyGVbtMpK21+q6V8JJecpXBhgLrzZEMPZTdfsEM+8a1Xz1VAiI5N6e4/6OnEZSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E6PB6Y5g67oE6UUMwIp3pGU+4YK9KBWfBoV1dlSKy/Y=;
 b=zTYIqaUYt4QcSg5kZUD2bLV2/AkFXOCxj/rUmsS6PDc1UEoIdgsbH2ameug28yTIn3/aneJBXZ1iJnWbIyWvojbJIeaUWOcN13W2XnS0xv93MoXJDhUG83FWng4g0Wa/rSHRRlPVeD3XI9ArTIG8xrOVoTBh4J2AxS8AiDJs2H0NBdIrEEb/NXGbqQKhVgmFztLFeaJ+hugAelsLBhV1ql50k02erUiexphyHOgQD9wFidXc4smoXuvxp4lHeUr1BMlDDrwrqY2IG3xKDD7fli5dv4DOkLXOr0EAE1kFtDajq2euKzWvQNVFfXHblKba8fdwltk4FfO3DBuyxuuuwg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU0P189MB1843.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec 2026
 21:12:52 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 21:12:52 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: bitbake-devel@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 2/2] fetch/git: use the same pre-release markers as wget
Date: Wed,  9 Dec 2026 22:12:37 +0100
Message-ID: <20261209211237.46296-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261209211237.46296-1-jaipaul.cheernam@est.tech>
References: <20261209211237.46296-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2PR04CA0019.eurprd04.prod.outlook.com
 (2603:10a6:10:3b::24) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU0P189MB1843:EE_
X-MS-PublicTrafficType: Email
client-request-id: aaa499dd-2b7e-4260-955d-d52ff1bf1d59
request-id: 3f5b212d-1b20-4ac4-6e40-08df56392fca
X-MS-Office365-Filtering-Correlation-Id: 3f5b212d-1b20-4ac4-6e40-08df56392fca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261009223027099003|3023799007|18002099003|22082099003|261028144727099003|261026140227099003|56012099006|10067099003|261022113327099003|261026135527099003|261021123027099003|261021133027099003|261026121527099003|261021121427099003|261102123227099003|261022075727099003|261026130827099003|261021130227099003|261021135927099003|261022115727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: mZjPHYe8ATjuB3WQAhP9wXDBqJHIjpDIaA+2/Y8IU8BSiVupa8ztYP0IGkqNrzaA7FC+U9fqASx4MwROcWYqrADbo1FFbpXOU+eu8dQomv/AaTr51xrIvODXclgeICVKrP+7aBllar5687qo9HEjeppCOvaqQgOERJtYttPQvAAa/kNibrBHtxmvMOEFNUXxVig4YJU5o6w9+YJFnbhiwiOYcEG/0ma6u82MAExEyTJw40FueuPAmWLBHCpCcXtRKAzKrRdQsYbo/nGX/6VRgbNJ0V9sWQPBLmT8PDPzfD4YqH0qHXWRTLuzdLHPQGtSqiM4FaeWS/Sodl83KAN/65MnpVHae/PB57A8G2XSRy9iiDRMPzhagZQdaYN2fp3Kpt9IILPAK1igUeoIvwfcNo+e/4NhEKIA0S23iM067G2KDxRVmHk2Dmk7Hu7hZBIXc5YHU4+tQNg0FmvTNYbeiJod9nzJ401A23p/Je1753jHGQMh6o/QNuoDpUy+UwAzE5SD9lkRvHgsRSMl0cmEGq6Lka8LaulKYgeuRcIBcM3Px3A4W87XlyP2Itsj3g5fP6JXw22VI1Q/GXaK3MdQGtwQZqSOJbxIp/ivb/knyBEzlMFPv+5OFpwNDns9Mzh2UwxUkDtzMnw6v8Cqk9ZRezE6jHfbePYDY3WE+Zf3Nbc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(56012099006)(10067099003)(261022113327099003)(261026135527099003)(261021123027099003)(261021133027099003)(261026121527099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026130827099003)(261021130227099003)(261021135927099003)(261022115727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Bl8YUY5ljnNbWuRU+cZR716lo9+cVfEwABtjqlroNelqM6XC1o56+MuNZyTl?=
 =?us-ascii?Q?swIHT80sptKMKgc+yiCx3YA3jwNDl+niCWo/WwtuHvOOBENy8IfMsiyXQvOC?=
 =?us-ascii?Q?mlZ/z4t7jXyRxKF6t4xE1g7D6YeoC1ubtpC0T+A9RxmXxNF4WDlHbg6uuvEx?=
 =?us-ascii?Q?anen5Gw/FWb6c0J58AS7UZtQ1q121kS2GqGIeD30HNX2RfMv6zosJpEwU6Al?=
 =?us-ascii?Q?B2zsr2IIa0Uo9zXPyQXVHIV2c+F7jyQ7w84RKsqhhAvRSKEjPAY/IqV9yuRx?=
 =?us-ascii?Q?wP3ez2GklQHT/HyUTvIotN/x2cuojEuB4a6MMcj4cQ4gSbCZtSHJGmPS0d8o?=
 =?us-ascii?Q?UNliacM00AJefrs6PF8n9y4/ke17JQ7IIaEVIQneGMmn9Eov0sio3D7Ho+DB?=
 =?us-ascii?Q?K1Pm8mczTFeAwNHD7au0QidOia3MafRm37Abbficq/UbXac59JWc35VsirS9?=
 =?us-ascii?Q?YFSsKJwLfIrK+Eik5KG/T4frToApTQlH68ItDtgmvT8aAS1vz2o9ORrmJwRA?=
 =?us-ascii?Q?uTPA97VLmetXeuG5KKQJlCA+eJWK0Nm70V0GeBUlC9C19tx4cunW56AYtEPb?=
 =?us-ascii?Q?qNnsmkDxW8me0fRm2VWhwhLwyX4rM2rZjSDe8+QWss5uds3pJeLAeY0mzFnV?=
 =?us-ascii?Q?1Yo6RdT3aH4NYXPE/XUdjr240HKtnea2vB6Rc6tSo1Z5o+vyggCxmA20Ti6m?=
 =?us-ascii?Q?aqFnbbQHiuForbA3JpUb9tWNGU4Tyf7feEmj6x2HmuG+AOGGheqKy3qgunyV?=
 =?us-ascii?Q?/g0gRd9+HGKfLbVfBD3ZWIXKRbdpw1FdQyLMgRQanzTuQao2aqyF5QlA3+6P?=
 =?us-ascii?Q?YGHcI76PsXmWvIFkb93Qw6sk/v0DjogwJPsmTFB6YWWeHeaTIVlEzBqkoXNl?=
 =?us-ascii?Q?3kGsrA0SfWETezO5NYe0PnlWXK0MkikRDgVux6PbNIj0FJDFyczQoZoayChY?=
 =?us-ascii?Q?KWFtAhduw8A164zQ+vhD0KQvPUDXFcZF5a/MMeLaJOyco55SC4Gc2npG285K?=
 =?us-ascii?Q?50DsAnKPLwh3vtraNXUv2bb87o4eMly7TUMf4cbBhfIMSV1TEMyADhHqoQWw?=
 =?us-ascii?Q?/79/uxF5dchk4GHiB6oeLef8Fbt2NugUvlLP1xnxRJOj2vEUdYC1LZHQFfDE?=
 =?us-ascii?Q?DVpq212BA+kybLxBYXYH7ZWrGDlWyrrMncaeCoo5RtDoC5q/c7nITyBEFLH7?=
 =?us-ascii?Q?ESMnNYd5cK/O2gcyLHSHZYXrBS4+ytCgoanK+IrTyVqgOJEzLLh1mr88BYrA?=
 =?us-ascii?Q?kJB2smlLenQCDK+CVcO0BkZWuoGfbHEck0lyVnXPfc1l5KB2hWnSIxeLCYZW?=
 =?us-ascii?Q?clGTmEXtfE3bQWRivsUuzI9yt0Uefwp/ZJqIGvcZiz9Qz7wHEwcEwzCNfh8Z?=
 =?us-ascii?Q?FOQbpflTPogoJhuTGvm33AlybGFcHfCK2UtMCVOgAChIninMa/xnzI4RvVcE?=
 =?us-ascii?Q?tQAU0GV50O/iF6rDgSI/8tDk4hMEfiZ6AN1IIpAU24DPl2BK0q91DpuRzW98?=
 =?us-ascii?Q?KbgTq4VF1VHzpFXGm2G8GGSNp6orxZj00pouU+5xLPJ0l3tZiARoLn5+pwoH?=
 =?us-ascii?Q?dlG5dI9cwTp0/LXslFcwnjlDX7UK8eNaNaEV3B2Ze9xIkKM+ATz9uIidu1i+?=
 =?us-ascii?Q?nnHfHxAvZCaKVEAD9YjxrLBv27h2cIaECyZlpoG0/glWufLAVuR7fUSt8Szy?=
 =?us-ascii?Q?U8WCzN5ykhOCylXFdKbu9H3JKYqeUQE0cq4X67mD1kJZmxhq9zm3+xKKQq32?=
 =?us-ascii?Q?AzcER38kSA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f5b212d-1b20-4ac4-6e40-08df56392fca
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:12:52.6563
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rqjKclpRpFHYE83aT7pDfaYupQpKzN5sIC3gkhrEwbJGMl7NJ8tf3oqvFFtjKtnSmxX1GU/XuHScV6nkt5Df3kQEwUPN4wiG7KvWnY+HQOs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB1843
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 09 Dec 2026 21:13:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20548
Content-Type: text/plain; charset="utf-8"

Use one marker list for both fetchers.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 lib/bb/fetch/git.py   |  6 +++---
 lib/bb/tests/fetch.py | 16 ++++++++++++++++
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/lib/bb/fetch/git.py b/lib/bb/fetch/git.py
index 75ce1eda0..71338fa07 100644
--- a/lib/bb/fetch/git.py
+++ b/lib/bb/fetch/git.py
@@ -80,6 +80,7 @@ from   bb.fetch import FetchMethod
 from   bb.fetch import runfetchcmd
 from   bb.fetch import logger
 from   bb.fetch import trusted_network
+from   bb.fetch import prerelease_re
=20
=20
 git_hash_re =3D re.compile(r'^[0-9a-f]{40,64}$')
@@ -982,7 +983,6 @@ class Git(FetchMethod):
=20
         rev_tag_re =3D re.compile(r"([0-9a-f]{40,64})\s+refs/tags/(.*)")
         pver_re =3D re.compile(d.getVar('UPSTREAM_CHECK_GITTAGREGEX') or r=
"(?P<pver>([0-9][\.|_]?)+)")
-        nonrel_re =3D re.compile(r"(alpha|beta|rc|final)+")
=20
         verstring =3D ""
         for line in output.split("\n"):
@@ -995,8 +995,8 @@ class Git(FetchMethod):
=20
             (revision, tag) =3D m.groups()
=20
-            # Ignore non-released branches
-            if nonrel_re.search(tag):
+            # Ignore non-released branches (shared with the wget fetcher)
+            if prerelease_re.search(tag):
                 continue
=20
             # search for version in the line
diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
index c375bb290..7fc5df63a 100644
--- a/lib/bb/tests/fetch.py
+++ b/lib/bb/tests/fetch.py
@@ -1721,6 +1721,22 @@ class FetchLatestVersionTest(FetcherTest):
         finally:
             server.stop()
=20
+    def test_git_latest_versionstring_prerelease(self):
+        # Pre-release tags are skipped; markers must be standalone words
+        self.gitdir =3D os.path.join(self.tempdir, "gitrepo")
+        os.makedirs(self.gitdir)
+        self.git_init()
+        self.git(["commit", "--allow-empty", "-m", "initial"])
+        for tag in ["v1.0.0", "v1.1.0-rc1", "v1.1.0-RC2", "v1.1.0.pre1", "=
v1.1.0beta",
+                    "v1.1.0-final", "1.1.0alpha1", "prebuilt-1.0.1"]:
+            self.git(["tag", tag])
+
+        self.d.setVar("PN", "prerelease")
+        self.d.setVar("SRCREV", self.git(["rev-parse", "HEAD"]).strip())
+        url =3D "git://%s;branch=3Dmaster;protocol=3Dfile" % self.gitdir
+        ud =3D bb.fetch.FetchData(url, self.d)
+        self.assertEqual(ud.method.latest_versionstring(ud, self.d)[0], "1=
.0.1")
+
     @skipIfNoNetwork()
     def test_crate_latest_versionstring(self):
         for k, v in self.test_crate_uris.items():
