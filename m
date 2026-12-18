Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6672.1797583570849071583
 for <bitbake-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 00:46:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=u+soob9X;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 526C1C072B8
	for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 08:46:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6AD166054E;
	Fri, 18 Dec 2026 08:46:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 820D2103C1CE5;
	Fri, 18 Dec 2026 09:46:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797583568; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=jTSIcrQmBjaHdhlHmYDVPEFC6zEbtLzOE57SNohmP9E=;
	b=u+soob9XWfLc4ocQ4qP0mYVXLCHIq3JQVOKUz7Wa+tl9l6m+iMGK0j6IBchEv9Tby7I6Ns
	zGPpIdqAxBFhEGSmbJeZ42h21ebM8LBf8yhoEcCBs05MO4nUOnfcwS1OSp/3NrHfOL1OhW
	vLbxK33DXb+004sScGSI+s4Ltm54EmA2HETg28FacYwJLFIRnqyjMqEKiX0vR2lmK8aCRh
	p7p9LJkoeZGlxxc/c6NvBBWIEtSaQ9P1y3lc+dR8qkDZFwKR1CEH681+HYAhU89tQbRdS8
	1prZyhf1blcdbFfRw2vb3DOVlh9XEqUqWLJiupKTR2N8gbpJuJ1eEahmgj5aTA==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Fri, 18 Dec 2026 09:45:52 +0100
Subject: [PATCH 1/3] doc/bitbake-user-manual-metadata: show bitbake-getvar
 to get variable values
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-booleans-changes-v1-1-31fd83290bf8@bootlin.com>
References: <20261218-booleans-changes-v1-0-31fd83290bf8@bootlin.com>
In-Reply-To: <20261218-booleans-changes-v1-0-31fd83290bf8@bootlin.com>
To: bitbake-devel@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 docs@lists.yoctoproject.org, Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1668;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=7LE8CjyWJVlmq3ukCfVBBCJIrUtEWQ/cZnQ3MnKUlyk=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrJPLBY5pZGM3By6u+HzEx6JgJ1mnY7u/gJTlQj
 VGzrKf/A1yJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayTywQAKCRDRgEFAKaOo
 Nte2D/4xAE+aTmAUgG7qNC8yAovcBViWG/hpUGD6IyVJTy1dMfygOfsCOe8SRu359sKNt2diqQe
 kxxmTTW6Rm9/KNnMGzrjvhJnAVDXrPBsBqIrvhsAJFH6fQSZCYtaKwR++4MagQbeWlg20xFbrrW
 neFECQOeQmQG40iNwEqMU/Rh1X4o3L4Umun+AAl2z1ZqHbWQfNVKhznuTKBaw5H24Tm4jKu3F1+
 Q9mJk3gwIggmlOmBZbjOXQqKdjZEqfeYsD5RNzPL5YUtI8osG/AbEo0tipDg2pQ/Nr1DQTaGlxT
 wRrO1qXRSo/swgwACJh/SN9XHQw0hfKd6Aq9vvtMrczHaZVUOL7sew93cBwiXNvGT27oGpGJX1t
 Mt3iRMyAz7UQbLWWk1sxmTqHT4tPhPZShAFQH+Y+YaJZ5n05tUdTshLI8eZIvnwmmUwVQXDdhaC
 sAxDKruEJ+NtVeUJfiEYLMVqtPi7+SOM2NY8sHwjDDiRv+DE9/qp4K+17DrwLSL4J0RY5+iKAF3
 U79X0m32QPHDTXkI72slEfHcx0DblLuq7j0BSjgx64HcSJajYHh1OUddNPMAmPVmSIuYNKUZAJt
 wpnvkbm3iyoDrdXMQsd3ojb12OdGmC/7nRJc0H0uls7xwUkcnNvyc9HH0zsBlujZKjVDxIZA3vy
 oYo/UsDIaLih5qg==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 18 Dec 2026 08:46:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20609

This section does not show that bitbake-getvar exists, yet it is quite
useful when fetching variables values from the environment. Add examples
to get a value from the global scope and replace the local recipe scope
example by bitbake-getvar (keep the bitbake -e below for completeness).

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 .../bitbake-user-manual-metadata.rst                  | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst b/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
index 6af02bd72..8dee14793 100644
--- a/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
+++ b/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
@@ -91,14 +91,29 @@ level changes:
       Variables that are exported to the environment are preceded by the
       string "export" in the command's output.
 
+   Otherwise, use the ``bitbake-getvar`` command-line tool to get the value for
+   a specific variable:
+
+   .. code-block:: console
+
+      $ bitbake-getvar VARIABLENAME
+
 -  To find changes to a given variable in a specific recipe, use the
-   following::
+   following:
+
+   .. code-block:: console
 
-      $ bitbake recipename -e | grep VARIABLENAME=\"
+      $ bitbake-getvar -r <recipename> VARIABLENAME
 
    This command checks to see if the variable actually makes
    it into a specific recipe.
 
+   Otherwise, this command can be used:
+
+   .. code-block:: console
+
+      $ bitbake -e <recipename> | grep 'VARIABLENAME="'
+
 Line Joining
 ------------
 

-- 
2.56.0

