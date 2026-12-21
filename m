Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.45960.1797840837301654753
 for <bitbake-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 00:13:58 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=RRUtHzh+;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 163161A1B7F
	for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 08:13:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D85F460360;
	Mon, 21 Dec 2026 08:13:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D1282103C10D5;
	Mon, 21 Dec 2026 09:13:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797840834; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=sNa0p19SiwSmUu9PXM4mKQTWd5xsHv1KuVvgbSbwKP0=;
	b=RRUtHzh+TNIEJIp79f8I3TObxCVEtoYGbn76F+PMbkycc+76+nClCRRsWqhy8RWtpmO9du
	6EVdn5HAS/W9H0umS0KfbpOBbVvDcKUAI4mz9KaulVT3+GAzIyyOMdcpbmxNZC1DZIJ1qV
	DHcGuzOXZxFaycOMX6g/dPHwqn1rBrN2edDyZZvatU6x3HycAEyYBln/NkjzsHOufH7DHw
	hgM8Vu5lL3K3Ith2y3kysjwtPH1tSy8e3dUhI1HLeYBETJB+phFQrkKOTxjepFI0eY9+Iu
	bgs5pXUUIS/deukW01c8mdg7tX3rj3468aIv2KOgjSkbVCGLzlRxJNihOnIUXw==
From: Antonin Godard <antonin.godard@bootlin.com>
To: bitbake-devel@lists.openembedded.org
Cc: docs@lists.yoctoproject.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v2] doc/bitbake-user-manual-metadata: introduce booleans next to string variables
Date: Mon, 21 Dec 2026 09:12:29 +0100
Message-ID: <20261221081319.29326-1-antonin.godard@bootlin.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261218-booleans-changes-v1-2-31fd83290bf8@bootlin.com>
References: <20261218-booleans-changes-v1-2-31fd83290bf8@bootlin.com>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Mon, 21 Dec 2026 08:14:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20633
Content-Type: text/plain; charset="utf-8"

Rework the section presenting variables to introduce booleans, document
their usage and limitations.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
Changes in v2: add note in expansion section: the boolean string B can st=
ill be
parsed as boolean with d.getVar().
---
 .../bitbake-user-manual-metadata.rst          | 76 ++++++++++++++++++-
 1 file changed, 73 insertions(+), 3 deletions(-)

diff --git a/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst b/d=
oc/bitbake-user-manual/bitbake-user-manual-metadata.rst
index 8dee14793..595bb7766 100644
--- a/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
+++ b/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
@@ -49,6 +49,14 @@ double quote character::
    Unlike in Bourne shells, single quotes work identically to double
    quotes in all other ways. They do not suppress variable expansions.
=20
+Booleans are also supported::
+
+   VARIABLE =3D True
+   VARIABLE =3D False
+
+Note the lack of quotes to declare these types of variables. ``True`` an=
d
+``False`` are the only supported values for setting booleans.
+
 Modifying Existing Variables
 ----------------------------
=20
@@ -68,7 +76,7 @@ cases where you might find you want to modify an existi=
ng variable:
 Changing a variable value can sometimes depend on how the value was
 originally assigned and also on the desired intent of the change. In
 particular, when you append a value to a variable that has a default
-value, the resulting value might not be what you expect. In this case,
+string value, the resulting value might not be what you expect. In this =
case,
 the value you provide might replace the value rather than append to the
 default value.
=20
@@ -121,7 +129,7 @@ Outside of :ref:`functions <bitbake-user-manual/bitba=
ke-user-manual-metadata:fun
 BitBake joins any line ending in
 a backslash character ("\\") with the following line before parsing
 statements. The most common use for the "\\" character is to split
-variable assignments over multiple lines, as in the following example::
+string variable assignments over multiple lines, as in the following exa=
mple::
=20
    FOO =3D "bar \
           baz \
@@ -187,6 +195,25 @@ assignment, ``BAR`` expands to the literal string "$=
{FOO}" as long as
=20
    BAR =3D "${FOO}"
=20
+For booleans, expansion is **not** supported. For example, the following=
 does
+not parse::
+
+   A =3D True
+   B =3D ${A}
+
+The following parses, but the resulting value of ``B`` will be the strin=
g
+``"True"``::
+
+   A =3D True
+   B =3D "${A}"
+
+.. note::
+
+   Note that ``B`` can still be parsed as a boolean with :ref:`d.getVar(=
)
+   <bitbake-user-manual/bitbake-user-manual-metadata:Functions for Acces=
sing
+   Datastore Variables>`, which returns a ``bool`` when a variable has t=
he
+   string value ``"True"`` or ``"False"``.
+
 Immediate variable expansion (:=3D)
 ---------------------------------
=20
@@ -207,6 +234,8 @@ preserved as is during (immediate)expansion. This is =
in contrast to GNU
 Make, where undefined variables expand to nothing. The variable ``C``
 contains "cvalappend" since ``${C}`` immediately expands to "cval".
=20
+Like regular expansion (see above), expansion between booleans is not su=
pported.
+
 Setting a default value (?=3D)
 ----------------------------
=20
@@ -216,10 +245,12 @@ is undefined when the statement is parsed, but to l=
eave the value alone
 if the variable has a value. Here is an example::
=20
    A ?=3D "aval"
+   B ?=3D False
=20
 If ``A`` is
 set at the time this statement is parsed, the variable retains its
 value. However, if ``A`` is not set, the variable is set to "aval".
+The same behavior applies to the boolean variable ``B``.
=20
 .. note::
=20
@@ -250,6 +281,8 @@ After parsing we will have::
    C =3D "i"
    W =3D "i"
=20
+The same logic applies to boolean variables.
+
 Appending and prepending non-override style will not substitute the weak
 default value, which means that after parsing::
=20
@@ -290,6 +323,10 @@ examples::
 The variable :term:`B` contains "bval additionaldata" and ``C`` contains=
 "test
 cval".
=20
+.. warning::
+
+   This operator is not supported for boolean variables.
+
 .. _appending-and-prepending-without-spaces:
=20
 Appending (.=3D) and Prepending (=3D.) Without Spaces
@@ -309,6 +346,10 @@ examples::
 The variable :term:`B` contains "bvaladditionaldata" and ``C`` contains
 "testcval".
=20
+.. warning::
+
+   This operator is not supported for boolean variables.
+
 Appending and Prepending (Override Style Syntax)
 ------------------------------------------------
=20
@@ -342,6 +383,10 @@ It is also possible to append and prepend to shell f=
unctions and
 BitBake-style Python functions. See the ":ref:`bitbake-user-manual/bitba=
ke-user-manual-metadata:shell functions`" and ":ref:`bitbake-user-manual/=
bitbake-user-manual-metadata:bitbake-style python functions`"
 sections for examples.
=20
+.. warning::
+
+   This operator is not supported for boolean variables.
+
 .. _removing-override-style-syntax:
=20
 Removal (Override Style Syntax)
@@ -393,6 +438,10 @@ expansion time.
    but the result will be removed string, because ":remove" is handled
    last.
=20
+.. warning::
+
+   This operator is not supported for boolean variables.
+
 Override Style Operation Advantages
 -----------------------------------
=20
@@ -457,7 +506,12 @@ The variable ``FOO`` has two flags:
 ``[a]`` and ``[b]``. The flags are immediately set to "abc" and "123",
 respectively. The ``[a]`` flag becomes "abc 456".
=20
-No need exists to pre-define variable flags. You can simply start using
+Variable flags can also be booleans::
+
+   FOO[a] ?=3D True
+   FOO[b] =3D False
+
+Variable flags don't need to be pre-defined. You can simply start using
 them. One extremely common application is to attach some brief
 documentation to a BitBake variable as follows::
=20
@@ -563,6 +617,15 @@ environment are preceded by "export".
 Among the variables commonly exported to the environment are ``CC`` and
 ``CFLAGS``, which are picked up by many build systems.
=20
+.. note::
+
+   Exporting boolean variable is possible::
+
+      export VAR =3D True
+
+   Tasks will however see this environment variable as a string (``"True=
"`` or
+   ``"False"``).
+
 Conditional Syntax (Overrides)
 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
=20
@@ -585,6 +648,13 @@ variable.
    In particular, colons are not permitted in override names as they are=
 used to
    separate overrides from each other and from the variable name.
=20
+.. note::
+
+   Boolean variables can be conditionally set using the mechanism descri=
bed
+   below, but *cannot* be conditionally appended, prepended or have thei=
r
+   content removed as they don't support the ``:append``, ``:prepend`` a=
nd
+   ``:remove`` operators.
+
 -  *Selecting a Variable:* The :term:`OVERRIDES` variable is a
    colon-character-separated list that contains items for which you want
    to satisfy conditions. Thus, if you have a variable that is
