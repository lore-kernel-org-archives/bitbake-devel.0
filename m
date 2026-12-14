Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77490.1797261640262615380
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:20:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=q2AGb75M;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C7D064E419B3;
	Mon, 14 Dec 2026 15:20:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9EE0060223;
	Mon, 14 Dec 2026 15:20:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E0D48103C1BA2;
	Mon, 14 Dec 2026 16:20:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797261637; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=ugGW7pHm376Iy22i0Y9B+8zhY4yrOdnCKi7v5Y3M8hY=;
	b=q2AGb75Ma8UOqvW/ElmK0BSS5HMMcoyOISS5udMRWTPEORLd34411/1ShqqzECRs01Twi+
	aYrA9HqvOgc2Yro/J4f8XFWI3RrvFcalkPuFWHrHR4fx2n7OaORipxsnKe8MTpVSyZWiI4
	zb5UIJkJCeu3AqM5m25s57C2bdIRfl+9lv4+eebLd8PN3SXwENcPYgt/g9XYSsbRMW7fVA
	+WTWcAsbF5inFjpaT7Aw2hQsRJjmfoJCt4GxCMayC2AKo0EnRbVxknn/fuBvPuNyjYoIj3
	rwMmfYXXTludTUtDREsRO4S2BOpxJw9X/DXaQHIhtyHxQ+ZwAfrbeghIOGs8cA==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Mon, 14 Dec 2026 16:20:24 +0100
Subject: [PATCH] doc: link Fetchers section from SRC_URI
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-dedup-fetchers-docs-v1-1-255415bb8f6a@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxG4asgz7WUZEhVroIYIP5TzAAohqoS4
 u5N2/Eb3jvJUBRGbXNSwUtN16XC3xpK07A8wSrVFFyIPrgHC+TYOGNPE4qxrMl49DFIvMvgslA
 tt4Ks79+16/+2Y5yR9u+KrusDj8OcoHcAAAA=
X-Change-ID: 20261209-dedup-fetchers-docs-b162d67da0fd
To: bitbake-devel@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 docs@lists.yoctoproject.org, Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=8986;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=gJyft18L+NfASRrqixxw7CAA5miKzjeu+Sm582G2U9o=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrIAk8dEjstc5MPy0xLD6+kdE4kG7+W73FzwaRD
 mUKC3ALc3SJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayAJPAAKCRDRgEFAKaOo
 NrhCEACV/h6S+T5ExUiknl6Q4HzthstI+dJulx9NuwzB3v2M+63Y3atsis4e6Q6IQs2mUoWyzf/
 cB4LJ+yMeOrIFJ4wPh34gtdJv9ZqsINWSjWnF5sihXnAGQ/x2W8kzv04TrtHPmUvCuJK+SH997Y
 /ES2WIDJ3NT24xuwvh4Tp5xL+pgOkjobzbCM5Yb4qJBcRIiJltxfV2ZnYcTZDEqmIkQTTuBDKqi
 wldJW5q/Hso93JPqRwd+OARUjg1tFtvMMdqJTMBPW4teM0Lch+nYgRNq0IlohAhv1wRrBcGm1xl
 mxAtQAGcPj9AKBDj4/rABqjzeauXtoRe0pecirmddydVE9OqwHCdsWqDaDyciYWjZWFJhnkw3Es
 vd3/3+ndh0mHXyeNvwcaDNNeWAtOjXIN2NI3rQRZhj90oeIKyNuz3cWJ1ynsbwdi+RBsfc4pC48
 YvEdL5vzHENUsBvpPK77tGMALE61kb79EvarUEWhooQFmGtDSUX4UcZYPYPiQnAkF0zWSd0j9Gm
 CwwTrzuz7liR7KPBTuJgbjIc4cztQtyinK/DZ4kidYO+Q6lFOjnXwUJCdnUJ2AYMF59x0UyqX0d
 v2FQcmKLYxxM0Mbp38WCZ+mjpcD5Dz3pSAiPH9KFvqJk6qqYR6CA00XCRvg42Ip5XlIe/P8TOSn
 sGzH7coKAvrNaSg==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:20:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20571

In order to avoid duplicating documentation, let's redirect to the
Fetchers section from the SRC_URI definition. Each fetcher should hold
its own documentation when they define a new parameter or use an
existing one. Some parameters are common to many fetchers, so put them
at the beginning of the fetchers section.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 .../bitbake-user-manual-fetching.rst               | 54 ++++++++++++-
 .../bitbake-user-manual-ref-variables.rst          | 93 +++-------------------
 2 files changed, 60 insertions(+), 87 deletions(-)

diff --git a/doc/bitbake-user-manual/bitbake-user-manual-fetching.rst b/doc/bitbake-user-manual/bitbake-user-manual-fetching.rst
index 9f00545d1..5e4d7ac14 100644
--- a/doc/bitbake-user-manual/bitbake-user-manual-fetching.rst
+++ b/doc/bitbake-user-manual/bitbake-user-manual-fetching.rst
@@ -238,8 +238,42 @@ Fetchers
 ========
 
 As mentioned earlier, the URL prefix determines which fetcher submodule
-BitBake uses. Each submodule can support different URL parameters, which
-are described in the following sections.
+BitBake uses. The syntax of an :term:`SRC_URI` entry should match the following
+URI definition:
+
+.. code-block:: text
+
+   <scheme>://<path>;<parameters>
+
+For example:
+
+.. code-block:: text
+
+   https://example.com/example-0.1.tar.zst
+
+Each fetcher can support different URL parameters, which are described in the
+following sections. However, these parameters are common to most fetchers:
+
+-  ``name``: Specifies a name to be used for association with
+   :term:`SRC_URI` checksums or :term:`SRCREV` when you have more than one
+   file or source control repository specified in :term:`SRC_URI`. This
+   parameter may otherwise be unused for some fetchers.
+
+   For example::
+
+      SRC_URI = "git://example.com/foo.git;branch=main;name=first \
+                 git://example.com/bar.git;branch=main;name=second \
+                 http://example.com/file.tar.gz;name=third"
+
+      SRCREV_first = "f1d2d2f924e986ac86fdf7b36c94bcdf32beec15"
+      SRCREV_second = "e242ed3bffccdf271b7fbaf34ed72d089537b42f"
+      SRC_URI[third.sha256sum] = "13550350a8681c84c861aac2e5b440161c2b33a3e4f302ac680ca5b686de48de"
+
+-  ``subdir``: Places the file (or extracts its contents) into the
+   specified subdirectory. This option is useful for unusual tarballs
+   or other archives that do not have their files already in a
+   subdirectory within the archive. This path can be further modified
+   by fetcher specific parameters.
 
 .. _local-file-fetcher:
 
@@ -250,7 +284,21 @@ This submodule handles URLs that begin with ``file://``. The filename
 you specify within the URL can be either an absolute or relative path to
 a file. If the filename is relative, the contents of the
 :term:`FILESPATH` variable is used in the same way
-``PATH`` is used to find executables. If the file cannot be found, it is
+``PATH`` is used to find executables. Thus, the build system searches, in order,
+from the following directories, which are assumed to be subdirectories of the
+directory in which the recipe file (``.bb``) or append file (``.bbappend``)
+resides:
+
+-  ``${BPN}``: the base recipe name without any special suffix
+   or version numbers.
+
+-  ``${BP}`` - ``${BPN}-${PV}``: the base recipe name and
+   version but without any special package name suffix.
+
+-  ``files``: files within a directory, which is named ``files``
+   and is also alongside the recipe or append file.
+
+If the file cannot be found, it is
 assumed that it is available in :term:`DL_DIR` by the
 time the ``download()`` method is called.
 
diff --git a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
index d05c901f4..92e1c2504 100644
--- a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
+++ b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
@@ -1721,96 +1721,21 @@ overview of their function and contents.
       a custom file, the recipe or append file needs an :term:`SRC_URI`
       variable that specifies all those sources.
 
-      The following list explains the available URI protocols. URI
-      protocols are highly dependent on particular BitBake Fetcher
-      submodules. Depending on the fetcher BitBake uses, various URL
-      parameters are employed. For specifics on the supported Fetchers, see
-      the :ref:`bitbake-user-manual/bitbake-user-manual-fetching:fetchers`
-      section.
-
-      -  ``az://``: Fetches files from an Azure Storage account using HTTPS.
-
-      -  ``ccrc://``: Fetches files from a ClearCase repository.
-
-      -  ``file://``: Fetches files, which are usually files shipped
-         with the Metadata, from the local machine.
-         The path is relative to the :term:`FILESPATH`
-         variable. Thus, the build system searches, in order, from the
-         following directories, which are assumed to be a subdirectories of
-         the directory in which the recipe file (``.bb``) or append file
-         (``.bbappend``) resides:
-
-         -  ``${BPN}``: the base recipe name without any special suffix
-            or version numbers.
-
-         -  ``${BP}`` - ``${BPN}-${PV}``: the base recipe name and
-            version but without any special package name suffix.
-
-         -  ``files``: files within a directory, which is named ``files``
-            and is also alongside the recipe or append file.
-
-      -  ``ftp://``: Fetches files from the Internet using FTP.
-
-      -  ``git://``: Fetches files from a Git revision control
-         repository.
-
-      -  ``gitsm://``: Fetches submodules from a Git revision control
-         repository.
-
-      -  ``hg://``: Fetches files from a Mercurial (``hg``) revision
-         control repository.
-
-      -  ``http://``: Fetches files from the Internet using HTTP.
-
-      -  ``https://``: Fetches files from the Internet using HTTPS.
-
-      -  ``npm://``: Fetches JavaScript modules from a registry.
-
-         .. warning::
-
-            The NPM fetcher is currently disabled due to security concerns. See
-            `355cd226e0720a9ed7683bb01c8c0a58eee03664 <https://git.openembedded.org/bitbake/commit/?id=355cd226e0720a9ed7683bb01c8c0a58eee03664>`__
-            for more information.
-
-      -  ``p4://``: Fetches files from a Perforce (``p4``) revision
-         control repository.
-
-      -  ``repo://``: Fetches files from a repo (Git) repository.
-
-      -  ``ssh://``: Fetches files from a secure shell.
-
-      -  ``svn://``: Fetches files from a Subversion (``svn``) revision
-         control repository.
-
-      Here are some additional options worth mentioning:
-
-      -  ``downloadfilename``: Specifies the filename used when storing
-         the downloaded file.
+      The syntax of an :term:`SRC_URI` entry should match the following URI
+      definition:
 
-      -  ``name``: Specifies a name to be used for association with
-         :term:`SRC_URI` checksums or :term:`SRCREV` when you have more than one
-         file or source control repository specified in :term:`SRC_URI`.
-         For example::
+      .. code-block:: text
 
-            SRC_URI = "git://example.com/foo.git;branch=main;name=first \
-                       git://example.com/bar.git;branch=main;name=second \
-                       http://example.com/file.tar.gz;name=third"
+         <scheme>://<path>;<parameters>
 
-            SRCREV_first = "f1d2d2f924e986ac86fdf7b36c94bcdf32beec15"
-            SRCREV_second = "e242ed3bffccdf271b7fbaf34ed72d089537b42f"
-            SRC_URI[third.sha256sum] = "13550350a8681c84c861aac2e5b440161c2b33a3e4f302ac680ca5b686de48de"
+      For example:
 
-      -  ``subdir``: Places the file (or extracts its contents) into the
-         specified subdirectory. This option is useful for unusual tarballs
-         or other archives that do not have their files already in a
-         subdirectory within the archive. This path can be further modified
-         by fetcher specific parameters.
+      .. code-block:: text
 
-      -  ``subpath``: Limits the checkout to a specific subpath of the
-         tree when using the Git fetcher is used.
+         https://example.com/example-0.1.tar.zst
 
-      -  ``unpack``: Controls whether or not to unpack the file if it is
-         an archive. The default action is to unpack the file.
+      For the full list of supported schemes and parameters, see the
+      :ref:`bitbake-user-manual/bitbake-user-manual-fetching:fetchers` section.
 
    :term:`SRCDATE`
       The date of the source code used to build the package. This variable

---
base-commit: d9773f7a91b09d5ebe04549d300d0937bc626aff
change-id: 20261209-dedup-fetchers-docs-b162d67da0fd

