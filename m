Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.35029.1796215055731429645
 for <bitbake-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 04:37:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=RUmETRqK;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.46, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so163811495e9.1
        for <bitbake-devel@lists.openembedded.org>; Wed, 02 Dec 2026 04:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796215054; x=1796819854; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FxweD5cQ/qd1mU+VMV+wrxuRsLJGkHoW2DG1skZ1xAg=;
        b=RUmETRqKiDFc8ScZXnHdNiKbBwcDwglacQKJE7JqRVBbw43loa/41uy0pN6+lP42sZ
         eTEkuR5unmON7aHBDH0v+nq+ZXr69GRa/QWq0BBPTH+FmZRKd2pPZT9tovVD6U766Yua
         vuaWJB3TepPT0Oe8OeBG9IjDiTNwNtR7WtqEU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215054; x=1796819854;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FxweD5cQ/qd1mU+VMV+wrxuRsLJGkHoW2DG1skZ1xAg=;
        b=m2oIURg+dt9ekwACSrDYxgqaVzCHfoSzm/my7xknjp79wePNRPZbVJEJVWZnQIGNc0
         Bad4os6x4MXJUCjnic5eYViLkI5pAI9KKWxcKQAvKOGbMQ4IaEGiDicHhfR0AHWFF4bz
         Bq3s+37xCNY2wz2V8LJdrx0Z82XqZ3QGWtRrMjnCwuVcRF65d9keI1ygi7DueGtPZMNk
         HnyxvXGkZNuJNlfs6kMyqR1gIMw1I4AuHuXiusoGwcbUmMkK37kV/lS2sDqzJ29jIas5
         /3Bdd+Llwc6ytH/1YIt4HVtx7M/mxeoajOlwZfzy6dUaUyN89XdfkmlPxVboO5CwEA2A
         cTLg==
X-Gm-Message-State: APuU4Z8WCzQpTD6H6pIUVtAerNebExxCQ3KLwJ0V7FAn9EJdkaF6X0w1
	dyerj1PhbrcU/jFaiZqRSPyrgZzVqpu29LfjaxOEWT2/XSgNopVt3790CZDnbGT6kBqANgbsEGq
	MGOLoaUY=
X-Gm-Gg: AZFdTZesaNtJjRTRNMIyl7H5qi5hJTceinxeW+r4wIRmTPnZi+XWtHw3hQTn9lXHt8i
	52c8FomBP7+6zm7qgA3bfu3MHF5yXPbZaXhCTA6DN3jIF20Zh5yCGTru4q8J/K7hA3NHeNLbXD/
	0Rre29V1kHEF9u/haSOXJBJT5kv8OZceNctuPSAULFpvWW3+Yh/CtZyPRd8cy+v0t+Z6fE+lCBu
	ueZ2OovGslU53qLRkMh7H1pPRB/+fmV4jVRY5qngf55a1YGthlQRHckRwrqWVLCLfDvo8eDJWNC
	zBHS6UzOKzcv0/6KNi4p1BlGEUO16acTQ1Ev1OGVnDjP/x5aZoSZJRjn/iEnZJAouRHQcurdm1K
	r5cKuizDv6K8bSFzNDHvW043ld3lYEfQFYkXPzycjdPR02KG78JD6gflITCLzyyY0tywBpIi7OJ
	abNLgXJ+4Dw6hmpF8LJIZHErFwTsbEGMLcORVsF7UTK5DsjWunnbv9ksdhZxc9rJ3+OZ2IJ+cP8
	xkHF5Z2d1LktMKhxJd6LygXsUJFTzMBGnIxJJs5mdKqKkOfEwvjh9brXkcnvp9aUYyCIEiMs4pf
	TzO+cwFrKsyJCE9NSeMhQeQvISVjxZeAyk1vc5Mm6L6atLKQZrVZIWJDKQ==
X-Received: by 2002:a05:600c:154c:b0:4bb:6a78:7c42 with SMTP id 5b1f17b1804b1-4bb887c3428mr798042225e9.1.1796215053694;
        Wed, 02 Dec 2026 04:37:33 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4afb:ca07:c420:e54d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm1023614955e9.12.2026.12.02.04.37.32
        for <bitbake-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:37:32 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel@lists.openembedded.org
Subject: [PATCH] cookerdata: Don't show a warning for BB_LAYER_FILTER_FUNC
Date: Wed,  2 Dec 2026 12:37:31 +0000
Message-ID: <20261202123731.697628-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Wed, 02 Dec 2026 12:37:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20513
Content-Type: text/plain; charset="utf-8"

BB_LAYER_FILTER_FUNC is handled specially and we shouldn't show a warning when
it is set.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 lib/bb/cookerdata.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/bb/cookerdata.py b/lib/bb/cookerdata.py
index bfde5af0681..0078d0c0351 100644
--- a/lib/bb/cookerdata.py
+++ b/lib/bb/cookerdata.py
@@ -531,7 +531,7 @@ class CookerDataBuilder(object):
             for layer in sorted(datastores):
                 ld = datastores[layer]
                 for var in ld:
-                    if var.startswith(("LAYERNAME", "LAYERDEPENDS", "LAYERRECOMMENDS", "LAYERVERSION", "LAYERSERIES_COMPAT", "LAYERSERIES_CORENAMES", "LAYERDIR",  "LAYER_FRAGMENT_RECOMMENDS_ANY", "LAYER_PASSTHROUGH_VARS_PREFIXES")):
+                    if var.startswith(("LAYERNAME", "LAYERDEPENDS", "LAYERRECOMMENDS", "LAYERVERSION", "LAYERSERIES_COMPAT", "LAYERSERIES_CORENAMES", "LAYERDIR",  "LAYER_FRAGMENT_RECOMMENDS_ANY", "LAYER_PASSTHROUGH_VARS_PREFIXES", "BB_LAYER_FILTER_FUNC")):
                         continue
                     if var.startswith(("BBFILE_COLLECTIONS", "BBFILE_PRIORITY", "BBFILE_PATTERN")):
                         bb.warn("Support for %s was removed and the variable is being ignored but is set by layer %s" % (var, layer))
