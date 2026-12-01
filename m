Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13658.1796139627359837525
 for <bitbake-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 07:40:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zoWtDofu;
 spf=pass (domain: gmail.com, ip: 209.85.216.48, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso4873039a91.0
        for <bitbake-devel@lists.openembedded.org>; Tue, 01 Dec 2026 07:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796139627; x=1796744427; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pWXMPHCLSr16S377sXIGwg6kwk1wd4vivlkPxJXq0fM=;
        b=zoWtDofuAn2YFB85uCVSunMZgeqNqqhoa7J4pGhSRM1yydPryYASnFyXD9rqw6EBXU
         p8rdD8DuTO3aHYyLV2XaRgRLtQG513L8UIzNwW4vgJG2T0JhELuBebal1vpsOv10iij1
         EayNcue03VlDmVcwv/kWQmP5pIjcRm7Xm61CSgy5DxBEh/TJyyuFzyFDHuYC4boiTCex
         +gSoaJQU2VEfmwi8eFqeQPYBObIsqQD0+QFWtKPwIN3itxext3Kmo901iW5YAIYIiJyH
         /9sVaKCR05bCS3maJgormS2qRDE3vMcbl9D07pZ/RQ6gqGl9P2GmQgVLpD2bkiUqRaeF
         KzmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139627; x=1796744427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pWXMPHCLSr16S377sXIGwg6kwk1wd4vivlkPxJXq0fM=;
        b=mKRmHfoQr8cvrzgxQMyxT0VmTIuDtJjLrlVUOURYy1V77USVK9oSipKu2yq2PJ3Z6z
         Fzao3Y/HnAuaNMKss19aAO+Bn3+OaR3I1bOKtoO0Tn7I8XLGiGVmjsr8VcDXm5qbvWXu
         9vVN1NfxdcfKJLnH2fPZDZABUmTG94mIp+Cg2ws9306U/bDKmBx8rUnJj51oASIUdB2O
         jpo9l2aDEt5bUJyZM3e3NMdG/YG1btNkzObZ01xUrq58TOS3sFdMsjMOm7Zt8wv1O6mN
         I6/ja2RPv1cU7aP+HxIiGMUI+7XJ6IVp7jO6Gra+gFEYM60MOpyG83w40dmH6cN4vCuj
         8D9Q==
X-Gm-Message-State: APuU4Z8jDxWjg4GE7Z1O+oWITpAUsUKdr7JQlMuNoyU5pQfgPe4QdZuS
	6vcNPd0VWwwimRnHhenVWvRelKNlWWenTg1vttw/rI+BBQYLPCzNRqNRFKlJQ8fc
X-Gm-Gg: AZFdTZdv+4rii19NdYlyTu8NiwLuVGQKveXQ5Db4XmQHTlcDEa/MdlQ+Tj36pZxkUPj
	/D7XHqG1FsOzf6HiXSVX+1qilJJZB5Ff1GtUU5asYcPrBLuFUGQVP/hDrFAWa3m90eV9HNZcyd5
	1ggIPu0oyD3PvyocQMvMWuMyXTrPGbZ1zBpomNHxFCXSPYGxq1PfNNqA3v1rVyYHAl9IugUWDSg
	eQgf7m3xXv1kf6hGkEDA91bpHD6KidH4jfW/FFYUnfWLwKllJoHiBRxG0+Ru0Fsy/WkIOK35o5L
	HhsDArNDXfKQZE7BDWCt5hk1Muy5Jrv0UNSUNaPUq1wV9qTVHdmXYu2wZNdRsMSo2OqdGsu1AC/
	6Sb/8iuZjJajSr5iJffYoVSJFAWpMuKUXycFruIG06reCHS6We/yx8YiX/9ah9uTnW1oYj4+atT
	dsYKtxOm1OP/XCpaih7wLoFSuA6ZLhApJyR+F+7aUF0JJiJailR8FRprdRAgtyvK1ybCqQcxRxp
	vqf6V2W0QPdo8rsfa14zSjIh/E/kzMC2PvsVb7TLUs2GkZncbSNXaJLN8EUmli2P184pH3DN0md
	0nmlh2n2bfCjq0cFHwNFwwpnfRl4v88zlO7n61+A6ZZJZ5lIh46RLH034DtU1hG7DxoOdmbtiqB
	pVDjmNJbP
X-Received: by 2002:a17:90b:4b87:b0:3b4:a63:d55c with SMTP id 98e67ed59e1d1-3b41c93b17cmr33091345a91.30.1796139626406;
        Tue, 01 Dec 2026 07:40:26 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfcadffsm20199400a12.9.2026.12.01.07.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:40:26 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: bitbake-devel@lists.openembedded.org
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: Re: [PATCH v2 0/3] prserv: add --status, and make --start notice a dead server
Date: Tue,  1 Dec 2026 15:40:24 +0000
Message-ID: <20261201154024.6-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260915160633.7-1-bbnpreetsingh@gmail.com>
References: <20260915160633.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Tue, 01 Dec 2026 15:40:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20508
Content-Type: text/plain; charset="utf-8"

Hi Richard,

This series was in master-next at the start of October, but it has
since dropped out and isn't in master either. Did it break something?

Thanks,
Baban
