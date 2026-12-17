Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10482.1797467561246185034
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 16:32:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=ceHOahfa;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.41, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so65370f8f.1
        for <bitbake-devel@lists.openembedded.org>; Wed, 16 Dec 2026 16:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797467560; x=1798072360; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XLEdFaqJQYB/HYTjA2c6HsvfWunmNmIzLiBrRrnpzkk=;
        b=ceHOahfaesjPqjFfkR6peEuBh7dR3yqesYSHO6/0Hcc87fq+ehxq9NGr5EPsDUatad
         JS12O6Tc9WGu5hI7HVmazcQ+YIFVQm5nwQBSkrQwh4IzAWI803crtWeCEf65xXZjMbNp
         UpwyQV2IvMOi7/29qK53ocPjIqFQaL4/L3chQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467560; x=1798072360;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XLEdFaqJQYB/HYTjA2c6HsvfWunmNmIzLiBrRrnpzkk=;
        b=wp61xJiH0qMK9cWGSXiMWcFM2uMhW4NXILSGgGNon0N0sOFATgfbphTcswcH1EHNym
         NokK4bXmsQtxibPQC1/odiHt6R6CdcmsKuidSXC7bkZfLG/MRWYwpb/sXSyvstJBbdcg
         fx5dpJu9rOBQTC5k3jFiulyzySUb98NmOLYYf5Q6+xsVnwZb5st7H+Ew8g/uJFzmonfN
         SJB1AUolFKIYYClBuTN+1gpcmutxEhCYI/NmXw3Mee1697spQl7DEbEfKY1UNfGKn3Iy
         x2V8LgXe44tbEndx5Xabt5cVxe1jMmXba6UDG/kgh0BVRSTbUJ+Slwwur9pG1UwGahws
         5K5w==
X-Gm-Message-State: AB4q+uH7h4cFoGwNX4jGVcgjxk2zQJx6HKwUJE6N5hZPZY/EYA/YPFH3
	nWrIgFP1nvN92UNdr7HC4gS2992EXJiKFRupMY6ZuL9Shgs8Y/2m8HiKOVNY8680nds0zgHAoTa
	jaSN/YVo=
X-Gm-Gg: AZFdTZeGprKOVgQ/yR9rpwfQtkVTW+1vyZTOrk3IwbpUyr0z+VpAaheF0fSsv4tppq3
	ua9pj/0U4tyVrDa+G9/COYrg3gOucapE2aHoxDUMdqJqkXwFPEqqvQy8tvf+JlOXu+WE84GyDlx
	xOZnzqVw0WVvOhdRCmKPGMZn8JrJrDt7dMTDJYWJFbC2i4JhaJJ+/b9O36/DcdCLb7OofnJsEjE
	wRIdHLZhw+JDQrXQCDSDGbfLYlWv6iE9OrLIVYIcsRpKS8grcA1HknJ/d+d5eoprfcKz7aEqo+V
	1bWC/zDSJqg4PFwfGlgfb+GeXFxoE7/xjaHTZbgwGJLFJIZjSEF7nwKRu+EvMNyoTOgdH2mpCr4
	UuhOwb4NfGu0H/6mogshrPoBq7WtLdgADf5XvD7WZFEocBzq/ThwtUioln/9Ou3akFpkeaSWTmu
	pj2sxax1Zy1UWWMxFLySSyuhDGrIHRSEEngTWDazf3WOOMXYuRTZS/mzmSwSVbXdAeustQ8sljP
	O4reI3+9+EwcStApJYSuGpf2vgKM1e3OkSIFi8ZMO05P8ZeLnSkuuWPnciplUvxL7pTD31ZJh+u
	jmasKHBFtEIR5GjT1tJummyMoBbfSy60YamHQ30jG6IWfElNYAmq0AC5CgbhkeUD6EPDpYEP2K/
	xsi58YpsNZA28HyJODmE27H1T
X-Received: by 2002:a05:6000:1865:b0:4c9:da2e:5e99 with SMTP id ffacd0b85a97d-4ec1d6a4de1mr262283f8f.32.1797467559473;
        Wed, 16 Dec 2026 16:32:39 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5e11:811e:ed6a:deef])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad3csm9084043f8f.6.2026.12.16.16.32.36
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:32:37 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH] doc/bitbake-user-manual: Fix quoting of True/False values
Date: Thu, 17 Dec 2026 00:32:35 +0000
Message-ID: <20261217003235.1559135-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Thu, 17 Dec 2026 00:32:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20601
Content-Type: text/plain; charset="utf-8"

When referring to booleans we should use the preferred quoting form in
the manual for consistency. Fix the mismatched references.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../bitbake-user-manual-ref-variables.rst                   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
index 5ff49bd63f7..f25086e6f8a 100644
--- a/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
+++ b/doc/bitbake-user-manual/bitbake-user-manual-ref-variables.rst
@@ -338,7 +338,7 @@ overview of their function and contents.
          BB_GENERATE_MIRROR_TARBALLS = True
 
    :term:`BB_GENERATE_SHALLOW_TARBALLS`
-      Setting this variable to True when :term:`BB_GIT_SHALLOW` is also set to
+      Setting this variable to ``True`` when :term:`BB_GIT_SHALLOW` is also set to
       "1" causes bitbake to generate shallow mirror tarballs when fetching git
       repositories. The number of commits included in the shallow mirror
       tarballs is controlled by :term:`BB_GIT_SHALLOW_DEPTH`.
@@ -775,7 +775,7 @@ overview of their function and contents.
       When running a setscene task, BitBake needs to know which
       dependencies of that setscene task also need to be run. Whether
       dependencies also need to be run is highly dependent on the metadata.
-      The function specified by this variable returns a "True" or "False"
+      The function specified by this variable returns a ``True`` or ``False``
       depending on whether the dependency needs to be met.
 
    :term:`BB_SIGNATURE_EXCLUDE_FLAGS`
@@ -1419,7 +1419,7 @@ overview of their function and contents.
       In the above example, the fetcher will try to find a mirror tarball in the
       ``/mirrors/openembedded`` directory. The name of this tarball should follow
       the name of the tarball created by BitBake (for Git repositories,
-      the :term:`BB_GENERATE_MIRROR_TARBALLS` variable must be set to True to
+      the :term:`BB_GENERATE_MIRROR_TARBALLS` variable must be set to ``True`` to
       generate them).
 
       If we take ``git://git.openembedded.org/project/repo.git`` as an example,
