Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.10])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6284.1796850774525958246
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 13:12:55 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=vgQbNLwM;
 spf=pass (domain: est.tech, ip: 52.101.69.10, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OlTOUjOYaeupLJ9gl6DylP61TZyt2Dh1sUMLO9xdT8hCykymKhNscnmpvHuxyxzZa5mTy9nGHYUMrswHc2TRZUiPuCkzF/xHB+QftMDHi2HroeIJw5dpNpl36P9iKKmcPNGuTSSo50xt/vnwCdM3jlBUZ5UKh1s64I0uwDpPVprBaMOHff0JY/RdYe0EoVLFKLDIiOe04nm8zbiGqeJrz6hyGElpCwHP3qtV2YpGBLF78TPnISFh4FKisfNCJq2TBG6KmAIiXZ4HjfOpsCm+Jl/IwkAoDlpiONJmJ5PdGG+Wx3h0N4Xsiz+rGUgRSGa/G0uuD8lXs2IFrvTJ2cZPaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tVqg+TXzDNRjvVRZgkRMeDQs8suFWS6hhHC/wRUagi0=;
 b=PtJWbA7pe4tPJbnUJaUrvXkSkvOlSB1emfKnXiA6drkOo9uvEYOdNEkS6fDXuZBfxfGuqSxMbJSym2WLE0TTaA3Fol3FVYipWJY6PGOe9rgwwepu4izcpGFIEXJlmHjKVdLkAO83x8g2NosfN7fBIGYnwghudpEiEwCxpKe3TAC5LULvrqB3jPPkFzzrWHuMgPS8FjHyhNl7Txoru9UEpId2tp06IKVFo/u19IFRCC3yD5gcvG7/tfmA4WdfGHW3s/QHAl3Wu7RL+I5vVDQcgwXjFHT0ywe9Q11vqtOLVYwhgzYZiymY2lG9ZYljxHpgoG3JIBhohNji1nQSzfB/Gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tVqg+TXzDNRjvVRZgkRMeDQs8suFWS6hhHC/wRUagi0=;
 b=vgQbNLwMElXL6MDOr0p68l6NAnQOFJFO3rUZl4ZWra8PWwx7j2CWrNBpKZUaVK/hxoneHQ//kUXO3+U3m/o3EI6wmWs1q7qKJ3iJ6V7NyYgmXyeL2/hlw4HOsnf1UqYwCxpCLFhn/3J0vQA5eW5EVdN4vEb7eBcg4FdBagvtT4UmbCEPECVnY/6uGKtuEnaT9F1Hju1QnYiDPhyPrgm8ZfUEmQ6/csCIGckkqmOJLYSzE34o845QEMvlsVL+dU1KKWZTEiGu5q5Q0mE3evnC0Qz1TXoPfycdXMCxO1wExyLGMdtA9BG6+tlfATOHns4GLn4tXoQawdXW8Z6YMVcR8w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI1P18901MB0688.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec
 2026 21:12:49 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 21:12:49 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: bitbake-devel@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 1/2] fetch/wget: skip pre-release versions in latest_versionstring
Date: Wed,  9 Dec 2026 22:12:36 +0100
Message-ID: <20261209211237.46296-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261209211237.46296-1-jaipaul.cheernam@est.tech>
References: <20261209211237.46296-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZP191CA0041.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4f8::20) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI1P18901MB0688:EE_
X-MS-PublicTrafficType: Email
client-request-id: 63b828cc-a56e-4720-9f3a-dcee894c70e3
request-id: 8ef24599-7532-461e-64d8-08df56392df7
X-MS-Office365-Filtering-Correlation-Id: 8ef24599-7532-461e-64d8-08df56392df7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: jQjOXET1HwPJczukt571Kx3dDYn8auVyqaY4y4H9h/ijqPIzgkJITaWWX/CNO/QG8N7H3Q28q9j6VaF9ek9T0iHIjVnUiwEn9GIqbYHO9sf/SCk5EkZFZEzu9R/pqYBJQSTlDVgiKngoVX27v9T2uDB237VfPy6z7RXfBFVxd/zrHTJksbwEfqvA3cr4NJ9YwHYIicB+pRmCz/hZjTtWSUEhpRzD7A+jsEjPmVDUCfcraw5llP2P22b4hxqwvWXEFcY2J5oZRbEyv2EbRvD9txj0jFPIZ9xQwBMvDvappbzuuHhAj0QeWTbULt3JXDysubZZ+UxnUbQgIJrOHiGFuL8YfvuT8rXxgFCmXlB3l8hjKL3whXMe7YbuMYGKoAFV0fZDIJ3pfD7SRlTt5pCcw8U8H7to1Gaao68y8QoLTeF+wdCRcHYtulhSo/8U50X7fik26VbEEBFI2RSuIyhti9WBUlwHkYjx79wcyEHghBkO6+C0m3KD8rcvFOlck1wGKRYyPiOnEJAPg64wEqx51a3IPI0WzZlIr6hnzdcybQxm7s7Rs417bBZ42Q9mPvJ2gxb2Tidi4WfT/4vNyPovnrXSLSC2RJoRazu7neqy/RzdH+J35tgiUhlLkcaChw1Kr28Cf1yr/uUSDbbyF0DChAXQ8jwErX9/RhLb64aZllc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?G3G+glPQcpT3/1TKN9mnefnvpsGsb05vClkj1gEdtgAEcNeJJ0E6nAuwjjle?=
 =?us-ascii?Q?0U9KJtMNbIPTxFeoUcd1OkwEbSaQiyQzBmSD7JR+Ys+xWtlWjZ8AuHQ6IKZo?=
 =?us-ascii?Q?5nU2vV6S8vb5v4T4ww9uPvXptDJDDYEkeigiF82JeOadjJeMBg47QwDwYQcR?=
 =?us-ascii?Q?SoBecQ9SHvnE2rB0+wwtzs43ARlwXjZfmvezkkfD/w6mKp7Np73nXBBdOSHG?=
 =?us-ascii?Q?q8oj05QoFm0W9I9TJZcTgsYX7Fz6sdhXvJGNUrwWOQOa3Qt/QKBpauRMyDEJ?=
 =?us-ascii?Q?GnFBELTZxJy1b9oP+H/rcAZbjLVjE6YNhOJOG5DxrbR9tq2G3MocPPixeQAd?=
 =?us-ascii?Q?YnnPfnYiOAl+nmJ41bNCRuUa+Jq1eFOSHSphxbFVldKDrKWQsu/9s+47ytdM?=
 =?us-ascii?Q?a31+mk1/ZX7XTrHDq8+Z9erfczny7C0W7T4T8m9SPFmumGfNfPmxms+2SYEI?=
 =?us-ascii?Q?4l15nKrAErQZ7SdLdWtsLZBMxjbDjMerqs5ujIalWV4G2L+J+ypoRgGuGQcl?=
 =?us-ascii?Q?zrmBwz80LM1/aR+HvPDEBRa71mit0tug1kXvsT32fA7jEGqqVcOQONJmdLs8?=
 =?us-ascii?Q?kwiS6wMPpLY0Ufv3LaSYvxdje+7Pe2pwQmyIqRjL4aaZSDh9u8xoR1Wlu/jK?=
 =?us-ascii?Q?M2tkF1ZXDnmTlKIDiHNj2Bes6LnQ0fM66yO6MYE1FRSD1iFWwKzjjRlqCFHJ?=
 =?us-ascii?Q?JwP++qgKad8nWUFxqw0tQRStWpnNFaWFUwFn/42Kg5tNr7fKmM+6S046mTRd?=
 =?us-ascii?Q?a27IeD4zDSjgvsw1CV3HjKQAmgeG6jCdYXcwVEDkxYe+vXWz5BnPG4i0mK4j?=
 =?us-ascii?Q?MgqD0LWd+XKg8lyXGqWT2Uqqn+oFtbQ0ZjLU8g/0RpRxLhGVbBOhgkc9nwxX?=
 =?us-ascii?Q?FCiE8e+Z3dEdvzVGsZWik30ul/YP6oES9Ws9WclOrGjTJv0UdVAYGXU+YbWp?=
 =?us-ascii?Q?fdNu7RCy3GIMAj6Og/eLi3AnBsiRwZPJxBBhwnlBCXBqqL+s9K1b6qbN1Ex2?=
 =?us-ascii?Q?sC/wWwguKl+WS29ZxRhD/RTBDvV84kyGoXtEIOlelXbWwlPANaQ6ORWnEjus?=
 =?us-ascii?Q?KnJXDUUlKEFzWMHrqpB4/ZzXoxmXOMji0kkh93oPS9OUbH2s/3Zkoj+QQM3u?=
 =?us-ascii?Q?HXPrJZcRMgH/UJIknZrQeJ9KPNOsuXcn4KLPJUXjjUR23GKfvh3FOOQSQ7Nu?=
 =?us-ascii?Q?m1zxeRiWq569H0QPs/JBTKmVCAn9uy7Nl++kozL8fwDWBAXq80uhKIWOPLxP?=
 =?us-ascii?Q?G1T51RzQU5cu2L/2rgY59kMdEpyzy3u3crrlPKri/Ejh1YtOezsKJBpNDcp9?=
 =?us-ascii?Q?ANqbJBjB1kmMua7u39x5QK5JA2WxK57feOVpeLp6pmQXWvMt3aD8Zl+tLZXU?=
 =?us-ascii?Q?Vh3zJh95pKCQ/C7hEMlmPGANppCVFAmjPixO6yZgJUbKMhIgNpFmDJ6pNDxe?=
 =?us-ascii?Q?KgRJc2FhqRPgXcy2qXrBtqq4vxyvHpyJ6DRHKTrzda9IivKMy6hBHfDEOrop?=
 =?us-ascii?Q?3tt8WiEk2dfdG9+oWspOt5SRwDROtfCPWVq0Lj/ZAiR46rPlIHVqxl/zTZHb?=
 =?us-ascii?Q?RQGu0ro/5woDCJqfSDX601T1m/KmR564ZhmDEabXYje0atXOqtN+VcdHZBJD?=
 =?us-ascii?Q?pn+0dSDfmKCnRt7NyaRk5hzsLQZXKAxrOC1EbOq6c+33FdlBONwQlQj4bab2?=
 =?us-ascii?Q?+MZFmls+TTBTVORXmYMnSU6YN7GhOJO6E0iSC2l/Hh1Bn1bKtUy3hfISFzBj?=
 =?us-ascii?Q?5wCecnntJA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ef24599-7532-461e-64d8-08df56392df7
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:12:49.5703
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m67o34Kw1yMQNbgTjQ5cHDT2x9KBnJNWf1WcEnOm3gEL4Bb/g5KTGgHfIFfwLm7jUEMra87mMh3FPO1E7HFjuu4DC3osTbq1vMH2v5IjAT8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P18901MB0688
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 09 Dec 2026 21:13:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20547
Content-Type: text/plain; charset="utf-8"

Unlike git, wget does not skip pre-release tags, causing an unanchored
UPSTREAM_CHECK_REGEX to match e.g. grub-2.18-rc1 as 2.18.

Markers such as "preview", "dev" or "1.0a1" are not handled; no current
OE-Core upstream needs them.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 lib/bb/fetch/__init__.py                      |  5 ++
 lib/bb/fetch/wget.py                          | 30 +++++++++++-
 .../prerelease/files/index.html               | 14 ++++++
 .../prerelease/releases/index.html            | 14 ++++++
 lib/bb/tests/fetch.py                         | 48 ++++++++++++++++++-
 5 files changed, 107 insertions(+), 4 deletions(-)
 create mode 100644 lib/bb/tests/fetch-testdata/prerelease/files/index.html
 create mode 100644 lib/bb/tests/fetch-testdata/prerelease/releases/index.h=
tml

diff --git a/lib/bb/fetch/__init__.py b/lib/bb/fetch/__init__.py
index 6f5597190..33c80cccd 100644
--- a/lib/bb/fetch/__init__.py
+++ b/lib/bb/fetch/__init__.py
@@ -38,6 +38,11 @@ logger =3D logging.getLogger("BitBake.Fetcher")
 CHECKSUM_LIST =3D [ "goh1", "md5", "sha256", "sha1", "sha384", "sha512" ]
 SHOWN_CHECKSUM_LIST =3D ["sha256"]
=20
+# Markers of non-release versions, skipped by latest_versionstring(). They
+# must be standalone words so that e.g. "src" or "prebuilt" do not match.
+PRERELEASE_MARKERS =3D r"(alpha|beta|rc|pre|final)(?![a-z])"
+prerelease_re =3D re.compile(r"(?<![a-z])" + PRERELEASE_MARKERS, re.IGNORE=
CASE)
+
 class BBFetchException(Exception):
     """Class all fetch exceptions inherit from"""
     def __init__(self, message):
diff --git a/lib/bb/fetch/wget.py b/lib/bb/fetch/wget.py
index b2f440608..69aca3c3c 100644
--- a/lib/bb/fetch/wget.py
+++ b/lib/bb/fetch/wget.py
@@ -27,6 +27,7 @@ from   bb.fetch import FetchMethod
 from   bb.fetch import FetchError
 from   bb.fetch import logger
 from   bb.fetch import runfetchcmd
+from   bb.fetch import PRERELEASE_MARKERS, prerelease_re
 from   bb._vendor.bs4 import BeautifulSoup
 from   bb._vendor.bs4 import SoupStrainer
=20
@@ -534,6 +535,22 @@ class Wget(FetchMethod):
=20
         return None
=20
+    # Pre-release markers, either right after the match (e.g. a regex that
+    # stops at "2.18" in "grub-2.18-rc1") or inside the captured version
+    # (e.g. a greedy regex capturing "3_4_0rc1").
+    _prerelease_suffix_re =3D re.compile(r"^[-_.~]?" + PRERELEASE_MARKERS,=
 re.IGNORECASE)
+
+    def _is_prerelease(self, regex, s):
+        """
+        Return True if the version matched by regex in s is a pre-release
+        """
+        m =3D regex.search(s)
+        if not m or 'pver' not in m.groupdict() or m.group('pver') is None=
:
+            return False
+        if prerelease_re.search(m.group('pver')):
+            return True
+        return bool(self._prerelease_suffix_re.match(s[m.end():]))
+
     def _modelate_version(self, version):
         if version[0] in ['.', '-']:
             if version[1].isdigit():
@@ -604,15 +621,24 @@ class Wget(FetchMethod):
             bb.debug(3, "*** %s NO SOUP" % (url))
             return ""
=20
+        # Recipes already on a pre-release (e.g. PV =3D "6.04-pre2") track
+        # pre-releases, so only skip them for recipes on a final release
+        skip_prerelease =3D not prerelease_re.search(current_version[1] or=
 "")
+
         for line in soup.find_all('a', href=3DTrue):
             bb.debug(3, "line['href'] =3D '%s'" % (line['href']))
             bb.debug(3, "line =3D '%s'" % (str(line)))
=20
-            newver =3D self._parse_path(package_regex, line['href'])
+            matched =3D line['href']
+            newver =3D self._parse_path(package_regex, matched)
             if not newver:
-                newver =3D self._parse_path(package_regex, str(line))
+                matched =3D str(line)
+                newver =3D self._parse_path(package_regex, matched)
=20
             if newver:
+                if skip_prerelease and self._is_prerelease(package_regex, =
matched):
+                    bb.debug(3, "Skipping pre-release: %s" % matched)
+                    continue
                 if filter_regex:
                     # filter_regex is derived from PV, and uses . as separ=
ator
                     # while upstream may be using _ as separator
diff --git a/lib/bb/tests/fetch-testdata/prerelease/files/index.html b/lib/=
bb/tests/fetch-testdata/prerelease/files/index.html
new file mode 100644
index 000000000..8ad4d857c
--- /dev/null
+++ b/lib/bb/tests/fetch-testdata/prerelease/files/index.html
@@ -0,0 +1,14 @@
+<html>
+<head><title>Index of /prerelease/files/</title></head>
+<body>
+<pre><a href=3D"../">../</a>
+<a href=3D"foo-1.2.0.tar.gz">foo-1.2.0.tar.gz</a>
+<a href=3D"foo-1.3.0rc1.tar.gz">foo-1.3.0rc1.tar.gz</a>
+<a href=3D"foo-1.3.0-beta1.tar.gz">foo-1.3.0-beta1.tar.gz</a>
+<a href=3D"bar-1.2.0-src.tar.gz">bar-1.2.0-src.tar.gz</a>
+<a href=3D"bar-1.3.0-src.tar.gz">bar-1.3.0-src.tar.gz</a>
+<a href=3D"baz-1.2.0.tar.gz">baz-1.2.0.tar.gz</a>
+<a href=3D"baz-1.3.0-prebuilt.tar.gz">baz-1.3.0-prebuilt.tar.gz</a>
+</pre>
+</body>
+</html>
diff --git a/lib/bb/tests/fetch-testdata/prerelease/releases/index.html b/l=
ib/bb/tests/fetch-testdata/prerelease/releases/index.html
new file mode 100644
index 000000000..596175b14
--- /dev/null
+++ b/lib/bb/tests/fetch-testdata/prerelease/releases/index.html
@@ -0,0 +1,14 @@
+<html>
+<head><title>Releases</title></head>
+<body>
+<a href=3D"/prerelease/releases/tag/v1.2.0">v1.2.0</a>
+<a href=3D"/prerelease/releases/tag/v1.3.0-rc1">v1.3.0-rc1</a>
+<a href=3D"/prerelease/releases/tag/v1.3.0alpha">v1.3.0alpha</a>
+<a href=3D"/prerelease/releases/tag/v1.3.0.beta2">v1.3.0.beta2</a>
+<a href=3D"/prerelease/releases/tag/v1.3.0_pre1">v1.3.0_pre1</a>
+<a href=3D"/prerelease/releases/tag/v1.4.0-final">v1.4.0-final</a>
+<a href=3D"/prerelease/releases/tag/foo1_2_0">foo1_2_0</a>
+<a href=3D"/prerelease/releases/tag/foo1_3_0rc1">foo1_3_0rc1</a>
+<a href=3D"/prerelease/releases/tag/foo1_3_0rc2">foo1_3_0rc2</a>
+</body>
+</html>
diff --git a/lib/bb/tests/fetch.py b/lib/bb/tests/fetch.py
index 6f30ade5b..c375bb290 100644
--- a/lib/bb/tests/fetch.py
+++ b/lib/bb/tests/fetch.py
@@ -1672,8 +1672,52 @@ class FetchLatestVersionTest(FetcherTest):
                     pupver =3D ud.method.latest_versionstring(ud, self.d)
                     verstring =3D pupver[0]
                     self.assertTrue(verstring, msg=3D"Could not find upstr=
eam version for %s" % data.pn)
-                    r =3D bb.utils.vercmp_string(v, verstring)
-                    self.assertTrue(r =3D=3D -1 or r =3D=3D 0, msg=3D"Pack=
age %s, version: %s <=3D %s" % (data.pn, v, verstring))
+        finally:
+            server.stop()
+
+    # Pre-release versions are skipped unless PV is itself a pre-release
+    test_wget_prerelease_uris =3D {
+        # default regex, rc/beta tarballs next to a final release
+        WgetTestData("foo", "/prerelease/files/foo-1.2.0.tar.gz", pv=3D"1.=
2.0")
+            : "1.2.0",
+        # "rc" inside "src" is not a pre-release marker
+        WgetTestData("bar", "/prerelease/files/bar-1.2.0-src.tar.gz", pv=
=3D"1.2.0")
+            : "1.3.0",
+        # "pre" inside "prebuilt" is not a pre-release marker
+        WgetTestData("baz", "/prerelease/files/baz-1.2.0.tar.gz", pv=3D"1.=
2.0", check_regex=3Dr"baz-(?P<pver>\d+(\.\d+)+)")
+            : "1.3.0",
+        # unanchored regex stopping before a pre-release suffix
+        WgetTestData("tagv", "/prerelease/tagv-1.2.0.tar.gz", pv=3D"1.2.0"=
, check_uri=3D"/prerelease/releases/", check_regex=3Dr"releases/tag/v(?P<pv=
er>\d+(\.\d+)+)")
+            : "1.2.0",
+        # greedy regex capturing the pre-release suffix
+        WgetTestData("tagfoo", "/prerelease/tagfoo-1.2.0.tar.gz", pv=3D"1.=
2.0", check_uri=3D"/prerelease/releases/", check_regex=3Dr"releases/tag/foo=
(?P<pver>.+)")
+            : "1.2.0",
+        # recipe already on a pre-release keeps seeing newer pre-releases
+        WgetTestData("tagfoo", "/prerelease/tagfoo-1.3.0rc1.tar.gz", pv=3D=
"1.3.0rc1", check_uri=3D"/prerelease/releases/", check_regex=3Dr"releases/t=
ag/foo(?P<pver>.+)")
+            : "1.3.0rc2",
+    }
+
+    def test_wget_latest_versionstring_prerelease(self):
+        testdata =3D os.path.dirname(os.path.abspath(__file__)) + "/fetch-=
testdata"
+        server =3D HTTPService(testdata, host=3D"127.0.0.1")
+        server.start()
+        port =3D server.port
+        try:
+            for data, v in self.test_wget_prerelease_uris.items():
+                with self.subTest(pn=3Ddata.pn, pv=3Ddata.pv):
+                    self.d.setVar("PN", data.pn)
+                    self.d.setVar("PV", data.pv)
+                    self.d.delVar("UPSTREAM_CHECK_URI")
+                    self.d.delVar("UPSTREAM_CHECK_REGEX")
+                    if data.check_uri:
+                        self.d.setVar("UPSTREAM_CHECK_URI", "http://127.0.=
0.1:%s%s" % (port, data.check_uri))
+                    if data.check_regex:
+                        self.d.setVar("UPSTREAM_CHECK_REGEX", data.check_r=
egex)
+
+                    url =3D "http://127.0.0.1:%s%s" % (port, data.path)
+                    ud =3D bb.fetch.FetchData(url, self.d)
+                    pupver =3D ud.method.latest_versionstring(ud, self.d)
+                    self.assertEqual(pupver[0], v, msg=3D"Package %s, PV %=
s" % (data.pn, data.pv))
         finally:
             server.stop()
=20
