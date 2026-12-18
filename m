Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6675.1797583572223725731
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 00:46:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=Pf1DUqiv;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 84FBE1A1B19
	for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 08:46:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 527766054E;
	Fri, 18 Dec 2026 08:46:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 174EB103C1EE6;
	Fri, 18 Dec 2026 09:46:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797583569; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=W/FnPf43pPcxsipHmgsJnlnbuD2gKz4fSqEPKzipJgQ=;
	b=Pf1DUqivpaO55xRwBWD5TgaJOekv1WZraOwRfCaXldG2QAr5LvpI+YCGr16V68AV6o1c9c
	Un+Yp5Tay3JNrO/We2odZKwtCkng0wZzYyoUf+ClQOyc+8HVvr9ZWw/hip8JYLPJTFaJ9C
	76s6F+RsK/M2c44+7CwCnWUyjkmEbWSMuhMgijSCdsYloI4klmU3XyOUez7K2niZLKdZIp
	EybJ7FhzEKurCRFUJCKCx5j6AR0NOLTnmy/8D3a5N8CYbhYmZmCXoEs6xtDKnoq/wTQmIc
	6kb6w7ec2aJDQpriVwbhF7/q5h/jH7nmNo7H/whetKO5ANtM6tNRz17K1kQNBw==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Fri, 18 Dec 2026 09:45:54 +0100
Subject: [PATCH 3/3] doc/bitbake-user-manual-metadata: rework the datastore
 functions table
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-booleans-changes-v1-3-31fd83290bf8@bootlin.com>
References: <20261218-booleans-changes-v1-0-31fd83290bf8@bootlin.com>
In-Reply-To: <20261218-booleans-changes-v1-0-31fd83290bf8@bootlin.com>
To: bitbake-devel@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 docs@lists.yoctoproject.org, Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=8099;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=Ejp8yC0a6F+R4ev33OnDAzj/ykHn3XYPRjt9JT0nAV8=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrJPLCpwLOMxaxCXyhGTtZm0/855CfaeKeNeI+s
 wSvi7zMp2+JAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayTywgAKCRDRgEFAKaOo
 NsMJEACPaJ30kZHTi7tkWq9mo0dmp6Tl50Kx+DmMbd3am9+kW50kf31ae6m3TcUNKbjM3q57JFA
 QTTQfR2ksGdJvcnNqDPNseanMwITfc6eU0EnwfJZpEbjKssfsLTDgUxViLTW1viTekKZga66vs+
 Vvt9opO13rAWkXf+VjfYhROfy1SVtxRRiAp7RvyWyaG1zNen41DzEqEVjG94VTmukCKM9PdD/Kb
 JCSRSrtx+d5fy3LyCsbKBBOEUoC1ldacwEZkth/WRoEW0CxPwYILpK9EKdkqN5MMDltBQgTTPO0
 TDAw+B9fNBTGu99wo1ALb8dHvcGgkjLK7o3LwxjsitbwKnb82XyTFA05MkbEhpaf5a8Q84qC24e
 oM0oh6QmiIV3MZcP7K9WtgGra3eYKw4dmU6O0KQ6OdeBFINenl0M8n3stT3BG3U/T/jyvjO0imk
 UuXtbjVYc+vyuScciAEruBuYt8OmL5odsMo4spRvls3JCLAX1ZNZWBxWflw8EAqGVxBKo7mYHLq
 4QgVP+8l79alkrFFuwFWYTvxcBHbI266rOawmpzRjWrBq2B6Rpzv+sd40MFlATjwjyC2RSKxnlV
 3PQ/qm338k3N5UKgTccfiaMobVN6st1LgK5kUv84elhLVzvH4s6EItNU7lXlE1NXo89TXQrV1qA
 TX9h/vgPGpYFTZw==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 08:46:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20611

Improve the datastore functions table:

- Use `` to surround code/variables.
- Use "the value of ..." when designating a variable's value.
- Fix a the description of d.getVarFlag: it used to say 'Returns the
  value of variable "X"', while now it says 'Returns the value of the
  named flag of variable ``X``'.
- Detail the behavior of functions when manipulating booleans.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 .../bitbake-user-manual-metadata.rst               | 111 ++++++++++++++-------
 1 file changed, 76 insertions(+), 35 deletions(-)

diff --git a/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst b/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
index f31cf2455..f1654738f 100644
--- a/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
+++ b/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
@@ -2264,9 +2264,9 @@ mentions where to find others.
 Functions for Accessing Datastore Variables
 -------------------------------------------
 
-It is often necessary to access variables in the BitBake :term:`datastore` using
-Python functions. The BitBake :term:`datastore` has an API that allows you this
-access. Here is a list of available operations:
+It is often necessary to access variables in the BitBake :term:`datastore`
+(``d``) using Python functions. The BitBake :term:`datastore` has an API that
+allows you this access. Here is a list of available operations:
 
 .. list-table::
    :widths: auto
@@ -2274,60 +2274,101 @@ access. Here is a list of available operations:
 
    * - *Operation*
      - *Description*
+
    * - ``d.getVar("X", expand)``
-     - Returns the value of variable "X". Using "expand=True" expands the
-       value. Returns "None" if the variable "X" does not exist.
+     - Returns the value of variable ``X``. Using ``expand=True`` expands the
+       value. Returns ``None`` if the variable ``X`` does not exist.
+
+       This function has the following behavior regarding booleans:
+
+       -  If ``X`` is a boolean variable (``True`` or ``False``), then the
+          function returns a boolean.
+       -  If ``X`` is the string ``"True"`` or ``"False"``, then the
+          function returns the boolean ``True`` or ``False``, respectively.
+       -  If ``X`` is equal to any other string, the function returns the
+          string.
+
    * - ``d.getBool("X", expand, default=False)``
-     - Returns the value of variable "X", which must be ``True`` or ``False``.
-       Returns ``default`` if the variable "X" does not exist and raises an
-       error if it is set to any other value.
+     - Returns the value of variable ``X``, which **must** be a boolean
+       (``True`` or ``False``). Returns the value of ``default`` if the variable
+       ``X`` does not exist and raises an error if it is set to any other value.
+
    * - ``d.setVar("X", "value")``
-     - Sets the variable "X" to "value"
+     - Sets the variable ``X`` to ``value``. ``value`` can be a string or
+       boolean, which will make ``X`` a string or boolean variable,
+       respectively.
+
    * - ``d.appendVar("X", "value")``
-     - Adds "value" to the end of the variable "X". Acts like ``d.setVar("X",
-       "value")`` if the variable "X" does not exist.
+     - Adds ``value`` to the end of the variable ``X``. Acts like ``d.setVar("X",
+       "value")`` if the variable ``X`` does not exist.
+
+       This function does not work for boolean variables.
+
    * - ``d.prependVar("X", "value")``
-     - Adds "value" to the start of the variable "X". Acts like
-       ``d.setVar("X","value")`` if the variable "X" does not exist.
+     - Adds ``value`` to the start of the variable ``X``. Acts like
+       ``d.setVar("X","value")`` if the variable ``X`` does not exist.
+
+       This function does not work for boolean variables.
+
    * - ``d.delVar("X")``
-     - Deletes the variable "X" from the :term:`datastore`. Does nothing if the variable
-       "X" does not exist.
+     - Deletes the variable ``X`` from the :term:`datastore`. Does nothing if
+       the variable ``X`` does not exist.
+
    * - ``d.renameVar("X", "Y")``
-     - Renames the variable "X" to "Y". Does nothing if the variable "X" does
-       not exist.
+     - Renames the variable ``X`` to ``Y``. Does nothing if the variable ``X``
+       does not exist.
+
    * - ``d.getVarFlag("X", flag, expand)``
-     - Returns the value of variable "X". Using "expand=True" expands the
-       value. Returns "None" if either the variable "X" or the named flag does
-       not exist.
+     - Returns the value of the named flag of variable ``X``. Using
+       ``expand=True`` expands the value. Returns ``None`` if either the variable
+       ``X`` or the named flag does not exist.
+
+       For booleans, this function has the same behavior as ``d.setVar()`` (see
+       above).
+
    * - ``d.getBoolFlag("X", flag, expand, default=False)``
-     - Returns the value of the named flag of variable "X", which must be
-       ``True`` or ``False``. Returns ``default`` if the flag does not exist
-       and raises an error if it is set to any other value.
+     - Returns the value of the named flag of variable ``X``, which **must** be
+       ``True`` or ``False``. Returns the value of ``default`` if the flag does
+       not exist and raises an error if it is set to any other value.
+
    * - ``d.setVarFlag("X", flag, "value")``
-     - Sets the named flag for variable "X" to "value".
+     - Sets the named flag for variable ``X`` to ``value``. ``value`` can be a
+       string or boolean, which will make ``flag`` a string or boolean flag,
+       respectively.
+
    * - ``d.appendVarFlag("X", flag, "value")``
-     - Appends "value" to the named flag on the variable "X". Acts like
+     - Appends ``value`` to the named flag on the variable ``X``. Acts like
        ``d.setVarFlag("X", flag, "value")`` if the named flag does not exist.
+
+       This function does not work for boolean variable flags.
+
    * - ``d.prependVarFlag("X", flag, "value")``
-     - Prepends "value" to the named flag on the variable "X". Acts like
+     - Prepends ``value`` to the named flag on the variable ``X``. Acts like
        ``d.setVarFlag("X", flag, "value")`` if the named flag does not exist.
+
+       This function does not work for boolean variable flags.
+
    * - ``d.delVarFlag("X", flag)``
-     - Deletes the named flag on the variable "X" from the :term:`datastore`.
+     - Deletes the named flag on the variable ``X`` from the :term:`datastore`.
+
    * - ``d.setVarFlags("X", flagsdict)``
      - Sets the flags specified in the ``flagsdict()``
        parameter. ``setVarFlags`` does not clear previous flags. Think of this
        operation as ``addVarFlags``.
+
    * - ``d.getVarFlags("X")``
-     - Returns a ``flagsdict`` of the flags for the variable "X". Returns "None"
-       if the variable "X" does not exist.
+     - Returns a ``flagsdict`` of the flags for the variable ``X``. Returns
+       ``None`` if the variable ``X`` does not exist.
+
    * - ``d.delVarFlags("X")``
-     - Deletes all the flags for the variable "X". Does nothing if the variable
-       "X" does not exist.
+     - Deletes all the flags for the variable ``X``. Does nothing if the
+       variable ``X`` does not exist.
+
    * - ``d.expand(expression)``
-     - Expands variable references in the specified string
-       expression. References to variables that do not exist are left as is. For
-       example, ``d.expand("foo ${X}")`` expands to the literal string "foo
-       ${X}" if the variable "X" does not exist.
+     - Expands variable references in the specified string expression.
+       References to variables that do not exist are left as is. For example,
+       ``d.expand("foo ${X}")`` expands to the literal string "foo ${X}" if the
+       variable ``X`` does not exist.
 
 Other Functions
 ---------------

-- 
2.56.0

