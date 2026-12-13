Received: from mta-65-228.siemens.flowmailer.net (mta-65-228.siemens.flowmailer.net [185.136.65.228])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.62078.1797196282677991108
 for <bitbake-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 13:11:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=FaLieke7;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.228, mailfrom: fm-1329275-2026121321111968b3c1628100020746-6h9zcd@rts-flowmailer.siemens.com)
Received: by mta-65-228.siemens.flowmailer.net with ESMTPSA id 2026121321111968b3c1628100020746
        for <bitbake-devel@lists.openembedded.org>;
        Sun, 13 Dec 2026 22:11:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=n7vA1OXqCOv2MdRNupSsbckfUn8dMPbXjUM7+bT5phU=;
 b=FaLieke7yEOOE39XwQsUbriqlBcFfdxBMwgOq5bPBnt5Q+dE0OFsILS8gK1+rgtsubhB17
 +hESqo+ZHtaf1jcYItOxs1oe1Dr2uPCDJ432jmfcS6FtC4q7mRmzgrVgGRsNuUpft//cVr0s
 lu2MzvQnUowScaricY6DeKO6s80HnO4cxJ4TJsI/x+M+B5IiizDgDyQZaYUDvl38bACeITZb
 iSgmeFeyi9gB4GrcGlYzBwGyQgkmN9LpZrPlChUZVCoA3uI38YEDJLL/YYjXC8lx0Flh4LPb
 2a1dH/aOzFzkBrcQ1yQh+KOU3RpUdMIvOgu8vYEWLboz+J/b+5LKmulQ==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: bitbake-devel@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH 0/1] improve BB_DONT_CACHE handling for EXTERNALSRC variants
Date: Sun, 13 Dec 2026 22:10:44 +0100
Message-ID: <20261213211104.1103369-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sun, 13 Dec 2026 21:11:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20569
Content-Type: text/plain; charset="utf-8"

This was found while testing EXTERNALSRC with multiple variants. The branch
provides more context and requires this fix in bitbake:
https://git.openembedded.org/openembedded-core-contrib/log/?h=adrianf/externalsrc-multi-variants
