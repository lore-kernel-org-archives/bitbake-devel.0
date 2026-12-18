Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6836.1797583571306840341
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 00:46:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=HpI6SkPb;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 6C7584E41A1A;
	Fri, 18 Dec 2026 08:46:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3B4EF6054E;
	Fri, 18 Dec 2026 08:46:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3F7F4103C1EA0;
	Fri, 18 Dec 2026 09:46:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797583568; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=KQf5V8D2qt/aij8aYhYJsuBVU+y3bsv4AXAA8LHXFGo=;
	b=HpI6SkPb/pVOayzyNtgfK2obC6WUr2ZHqb7xoZp7bYNHoEJMSgWJQiLnc4m6c5IhBneiN/
	tzHyXSdTxEw4bSLbsImCcjrHN/c/Ui1IaM+fuca2tSCSO9HhtgaqDrWYBEJLIbuW6crvZn
	fVgyr/8C30O//YWwiJDpRjIqfzksGACbmeDjthV4SHmeBQS/AwrA0trrV62OopxOJwn3Jx
	CGZdmBxcQLQDR1zcthZK6uODDvCl9VcV5byT+kLNxxVFXIX/xiTpgqiAV2Fdh43jCstp3p
	fiGNKnUDJPTMvuh1N7XD1KnJY32RAv23adspR481kgJf6VGPMCrfEF6Zzm2UEQ==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Fri, 18 Dec 2026 09:45:53 +0100
Subject: [PATCH 2/3] doc/bitbake-user-manual-metadata: introduce booleans
 next to string variables
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-booleans-changes-v1-2-31fd83290bf8@bootlin.com>
References: <20261218-booleans-changes-v1-0-31fd83290bf8@bootlin.com>
In-Reply-To: <20261218-booleans-changes-v1-0-31fd83290bf8@bootlin.com>
To: bitbake-devel@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 docs@lists.yoctoproject.org, Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=6665;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=AwEBGeZbOXKSWQ5Hlti4n2eCv/urkpAeecoJAWNoJoA=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrJPLBXT8YOMenXmb8HrdQ4rwT/Lo67kUPJaLo4
 MVlnz+egmKJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayTywQAKCRDRgEFAKaOo
 Nv4zD/98p6tBZPtNEh1+VhGsZaOQF3VVffJwS1YAx/dc4f9WThmQjtkxXYgD0wf6n5dPr2odpaz
 I/IgIrC3gEmftSWdOea9+txqiGt7z3hZreXnibqyFTHFzP2AuiQi0x804h+YEy55LwB6ATVdKpr
 GDxAH+uTTbIWg6E7Eo3lJ+GkyDcUTeHrZ/1NIEkUHvuUURnOxu6EwhbhIVo4M2b/9HOfYusyfAb
 oIi37a9X38gWVjuQ8EiIMVTtTf/bDtbfCVBBTFprX53MgtWB6PZHdQPeHifYtQeTZz55PJCZrRx
 Rj5nXMKP1prwOnh0ZVuiIt+i+K3cl0SeOLsct4A91YgdzVbmkUQENWiYRApZ2Bu6qdM6Df3tW2Y
 WB1DnKtxtx6bbKTiklxUpiYdoFCUTppPWoCtTaOkfi3A5pXiW16AYwgceYPAKt8fYBtjGSNNBp4
 q5qdWFUuUocNBe+k+/AF8kyaiGofq7gg4v0nvVmrZW7FfUNNQyPBOAsGdFyT8tDgNaj+l9Eynsw
 2OmTjH5m2IGnVWAf7o3UCUwxo1O6+WWUdEJ6/+CdPh9Dmt8r9sWsPeHFwwVjj2XS5OVbX7B03sK
 1Cq7vFDcThDeKQy0ZhiFHNin6iJ5YkgtYFhu8/+LSYcY7AUBBxdeR6fUOtnpkYaa4NzGeMUgh1y
 IUf06UGSUineTkg==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 08:46:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20610

Rework the section presenting variables to introduce booleans, document
their usage and limitations.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 .../bitbake-user-manual-metadata.rst               | 69 +++++++++++++++++++++-
 1 file changed, 66 insertions(+), 3 deletions(-)

diff --git a/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst b/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
index 8dee14793..f31cf2455 100644
--- a/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
+++ b/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
@@ -49,6 +49,14 @@ double quote character::
    Unlike in Bourne shells, single quotes work identically to double
    quotes in all other ways. They do not suppress variable expansions.
 
+Booleans are also supported::
+
+   VARIABLE = True
+   VARIABLE = False
+
+Note the lack of quotes to declare these types of variables. ``True`` and
+``False`` are the only supported values for setting booleans.
+
 Modifying Existing Variables
 ----------------------------
 
@@ -68,7 +76,7 @@ cases where you might find you want to modify an existing variable:
 Changing a variable value can sometimes depend on how the value was
 originally assigned and also on the desired intent of the change. In
 particular, when you append a value to a variable that has a default
-value, the resulting value might not be what you expect. In this case,
+string value, the resulting value might not be what you expect. In this case,
 the value you provide might replace the value rather than append to the
 default value.
 
@@ -121,7 +129,7 @@ Outside of :ref:`functions <bitbake-user-manual/bitbake-user-manual-metadata:fun
 BitBake joins any line ending in
 a backslash character ("\\") with the following line before parsing
 statements. The most common use for the "\\" character is to split
-variable assignments over multiple lines, as in the following example::
+string variable assignments over multiple lines, as in the following example::
 
    FOO = "bar \
           baz \
@@ -187,6 +195,18 @@ assignment, ``BAR`` expands to the literal string "${FOO}" as long as
 
    BAR = "${FOO}"
 
+For booleans, expansion is **not** supported. For example, the following does
+not parse::
+
+   A = True
+   B = ${A}
+
+The following parses, but the resulting value of ``B`` will be the string
+``"True"``::
+
+   A = True
+   B = "${A}"
+
 Immediate variable expansion (:=)
 ---------------------------------
 
@@ -207,6 +227,8 @@ preserved as is during (immediate)expansion. This is in contrast to GNU
 Make, where undefined variables expand to nothing. The variable ``C``
 contains "cvalappend" since ``${C}`` immediately expands to "cval".
 
+Like regular expansion (see above), expansion between booleans is not supported.
+
 Setting a default value (?=)
 ----------------------------
 
@@ -216,10 +238,12 @@ is undefined when the statement is parsed, but to leave the value alone
 if the variable has a value. Here is an example::
 
    A ?= "aval"
+   B ?= False
 
 If ``A`` is
 set at the time this statement is parsed, the variable retains its
 value. However, if ``A`` is not set, the variable is set to "aval".
+The same behavior applies to the boolean variable ``B``.
 
 .. note::
 
@@ -250,6 +274,8 @@ After parsing we will have::
    C = "i"
    W = "i"
 
+The same logic applies to boolean variables.
+
 Appending and prepending non-override style will not substitute the weak
 default value, which means that after parsing::
 
@@ -290,6 +316,10 @@ examples::
 The variable :term:`B` contains "bval additionaldata" and ``C`` contains "test
 cval".
 
+.. warning::
+
+   This operator is not supported for boolean variables.
+
 .. _appending-and-prepending-without-spaces:
 
 Appending (.=) and Prepending (=.) Without Spaces
@@ -309,6 +339,10 @@ examples::
 The variable :term:`B` contains "bvaladditionaldata" and ``C`` contains
 "testcval".
 
+.. warning::
+
+   This operator is not supported for boolean variables.
+
 Appending and Prepending (Override Style Syntax)
 ------------------------------------------------
 
@@ -342,6 +376,10 @@ It is also possible to append and prepend to shell functions and
 BitBake-style Python functions. See the ":ref:`bitbake-user-manual/bitbake-user-manual-metadata:shell functions`" and ":ref:`bitbake-user-manual/bitbake-user-manual-metadata:bitbake-style python functions`"
 sections for examples.
 
+.. warning::
+
+   This operator is not supported for boolean variables.
+
 .. _removing-override-style-syntax:
 
 Removal (Override Style Syntax)
@@ -393,6 +431,10 @@ expansion time.
    but the result will be removed string, because ":remove" is handled
    last.
 
+.. warning::
+
+   This operator is not supported for boolean variables.
+
 Override Style Operation Advantages
 -----------------------------------
 
@@ -457,7 +499,12 @@ The variable ``FOO`` has two flags:
 ``[a]`` and ``[b]``. The flags are immediately set to "abc" and "123",
 respectively. The ``[a]`` flag becomes "abc 456".
 
-No need exists to pre-define variable flags. You can simply start using
+Variable flags can also be booleans::
+
+   FOO[a] ?= True
+   FOO[b] = False
+
+Variable flags don't need to be pre-defined. You can simply start using
 them. One extremely common application is to attach some brief
 documentation to a BitBake variable as follows::
 
@@ -563,6 +610,15 @@ environment are preceded by "export".
 Among the variables commonly exported to the environment are ``CC`` and
 ``CFLAGS``, which are picked up by many build systems.
 
+.. note::
+
+   Exporting boolean variable is possible::
+
+      export VAR = True
+
+   Tasks will however see this environment variable as a string (``"True"`` or
+   ``"False"``).
+
 Conditional Syntax (Overrides)
 ==============================
 
@@ -585,6 +641,13 @@ variable.
    In particular, colons are not permitted in override names as they are used to
    separate overrides from each other and from the variable name.
 
+.. note::
+
+   Boolean variables can be conditionally set using the mechanism described
+   below, but *cannot* be conditionally appended, prepended or have their
+   content removed as they don't support the ``:append``, ``:prepend`` and
+   ``:remove`` operators.
+
 -  *Selecting a Variable:* The :term:`OVERRIDES` variable is a
    colon-character-separated list that contains items for which you want
    to satisfy conditions. Thus, if you have a variable that is

-- 
2.56.0

