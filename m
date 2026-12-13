Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.46296.1797124304476430315
 for <bitbake-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 17:11:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@wkennington.com header.s=google header.b=MLasA9Ao;
 spf=pass (domain: wkennington.com, ip: 74.125.82.175, mailfrom: william@wkennington.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso3171102eec.1
        for <bitbake-devel@lists.openembedded.org>; Sat, 12 Dec 2026 17:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797124304; x=1797729104; darn=lists.openembedded.org;
        h=content-type:message-id:date:content-transfer-encoding:mime-version
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XCBn4gX0+wpguuWp5NhUGCsKNCNFFUWkSqzT4Tze6Vo=;
        b=MLasA9AoRitQIg7zc0oFZIxQAQ4F41bcw0KONyi97A0IWomaRLgQlycJyrlkhW+S8o
         Kxrt5SlwPTCbxzbvmSl5CjgumqPzcQLHn/bFIKfaDJPitU4H5HobR1s13CBVC8ccAsH7
         vabjDe6Neq5o3s7/LWmX+n03u8xuaOzrhI3mJGFn8Po/fQk5ff2VhBDRNJl3WI6+lSip
         HKFw8S8FtrP01oRGyprhfROOeUCJUcFdE9/Z9FgvBjx79JyfOYzwPxGCOd8Q7bqZB5AL
         8XQalOEvSsXMtXCL/EBz5iU7mL7lVVANHRfom0b/ZOWZyhhUhQSAmt61prVzlmgqUjcH
         6pCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797124304; x=1797729104;
        h=content-type:message-id:date:content-transfer-encoding:mime-version
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XCBn4gX0+wpguuWp5NhUGCsKNCNFFUWkSqzT4Tze6Vo=;
        b=rmTTUfhcFgCwnq+bK2FWETsE6lGi7jsLG4Ty2TcivX6tcNcDFej9B3tuYdvSoVIKrc
         WurygTX2QmeRPVlvQzIhu2/eMZ4Ryc0VfACP45Or+1cJNWv9vfp4WzJYsWjcv0uxBDD+
         ON9CQX59XbTcI34o5CuxDSvjKh+3bd20RmlzIS9FzG/C+OW2rA5uEYtbf+ACWRrXFIT3
         H3c7rLqkSUXFFEWF5jYg5PszaPvnpxQSFNeS3xpVU4hE0iquqq/LgKzh9tTlIlI4Yy3t
         419uAPjBj+h27AYF+0JqZiqfPw0aTHuZscrPsKOMwrW8EuvZcVHBlmY7msixzPWiw1Pw
         hDeA==
X-Gm-Message-State: AB4q+uHjLSbd4T8UhH6eR4YHereD0EHgJdPuCr1wvMViLxhAUm4nnl7k
	AumBM+QE5IVDDznsjDSgA3pzxg/sCJKk5IdkBXbwZRs3hwPtuPNMY+wRSxixrQYt20k=
X-Gm-Gg: AZFdTZcv3RuuMopOLc003txJtCbgusRkmHmL6ETvIUw5glMg5HLdBahN0jYwflJ2vWO
	H+t0SKjgfyaMC4NHw5LslgdhUNICu8JJ0uXwxt/gPyjESaTccrlcNiv9aWYnbqdpoSzK6+C7bTe
	gpQF+OsrFvdG9hgsFngcYVfc3kWS3zJ5MSGUnSl17g1ayzWkUHzZeStqdz20KDI4p/1Gg4wLTmJ
	rdUXyxY4YQtxGA0bUVQXoMkyYLdg3DsBuh6aL0frM9mj+qQucYL7TgJK1e8kryBaQJH+w71W4ii
	3gRB5UWjF/o8B9f0ptU2aQTEkA/vWQU20CVPkoatYQlxfMgJGzWzDDlpnHn+zu4voDlroDApsML
	PNnuFP+H214v51fC+UQ+yY4mm0aXi59LB1L0/MpgJVPAf+QeUaxz04ZVA5WWJDUWDM5Gpy9x/R9
	4vJupn0rHGhj85EXom5nsA8IpHIzNfyMeD1dD4bQIe25GoEYyFxp50DHmnMMtgAph8+zR4vLOaq
	/nQfxx+KLQZ+Cj9YhDgRJi5InHQSZ08KC3vkBBnhYLhaeBcEH1jGphmbyYFReUXUlDK/eMcMVAh
	jO4hlxX/94E+ef25kzVRDnWYFSq1caGt/6My4gpYQJdSM6eb61dIwmm11llgyu1m/HSmSnOyswu
	shZJWqw/JzA==
X-Received: by 2002:a05:7300:2d08:b0:387:5482:9e1d with SMTP id 5a478bee46e88-389fc97aee9mr2353641eec.36.1797124303712;
        Sat, 12 Dec 2026 17:11:43 -0800 (PST)
Return-Path: <william@wkennington.com>
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:7d3f:6ead:9ae3:7cf1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dc8e5sm12056971eec.21.2026.12.12.17.11.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:11:43 -0800 (PST)
From: "William Kennington" <william@wkennington.com>
To: Richard Purdie <richard.purdie@linuxfoundation.org>
Cc: bitbake-devel@lists.openembedded.org
Subject: Re: [bitbake-devel] [PATCH] runqueue: Skip setscene tasks whose shared stamp is already valid
In-Reply-To: <34f6020d97d5e3fa9c59cb483247f0f09a517991.camel@linuxfoundation.org>
References: <20261206-b4-shared-tmpdir-multiconfig-setscene-v1-1-00a24ea3885a@wkennington.com>
 <34f6020d97d5e3fa9c59cb483247f0f09a517991.camel@linuxfoundation.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 17:11:42 -0800
Message-ID: <179712430191.4183453.4229441191077665567.shared-tmpdir-multiconfig-setscene-v1-reply@wkennington.com>
X-Mailer: b4 0.14.3
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Sun, 13 Dec 2026 08:52:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20566

On Wed, 2026-12-09 at 16:24 +0000, Richard Purdie wrote:
> This sounds like a misconfiguration. If you share a TMPDIR, the stamps
> should either be totally separate or match taskhashes. In this case the
> taskhashes sound like they're not matching and the build runs into
> issues.

The taskhashes do match and the machines have the same tune settings.
Only the stamps differ through

  do_packagedata[stamp-extra-info] = "${MACHINE_ARCH}"

in package.bbclass. From one TMPDIR with three x86-64-v3 machines:

  opkg-utils/0.7.0.do_package_write_ipk_setscene.7d68dd8d...
  opkg-utils/0.7.0.do_packagedata.5a5ebce6....x86_64_vm_server
  opkg-utils/0.7.0.do_packagedata_setscene.5a5ebce6....x86_64_laptop
  opkg-utils/0.7.0.do_packagedata_setscene.5a5ebce6....x86_64_server

So this is the "match taskhashes" case, and I think the stamps are as
intended. The problem is how the shared stamp is checked. When the
first machine ran do_package_write_ipk as a real task, the second
machine checks the normal stamp, which walks the dependencies in the
same recipe. Its own do_packagedata stamp does not exist yet, so the
shared do_package_write_ipk stamp is treated as invalid and
do_package_write_ipk_setscene runs for a hash which is already
installed. That removes and reinstalls the shared manifest while the
first machine's do_rootfs may be reading it.

It reproduces without OE-Core. With the test recipes, two multiconfigs
sharing TMPDIR and master without the patch:

  a1.do_package_write_ipk.83de8b61...
  a1.do_package_write_ipk_setscene.83de8b61...
  a1.do_packagedata.4be57717....machine_a
  a1.do_packagedata_setscene.4be57717....machine_b

One hash, with both the real task (machine-a) and the setscene task
(machine-b) having run for it in the same build.

> The test injecting BB_CURRENT_MC into the stamps sound totally wrong
> too, we never do that anywhere in OE-Core?

Yeah, it really wasn't a faithful reproducer of the exact same case I
was hitting. In v2 the test adds two multiconfigs which share TMPDIR and
differ only in MACHINE_ARCH, and uses that in stamp-extra-info for
do_packagedata as OE-Core does. It still fails without the change.

I've sent a v2 with that test and a commit message which states the
above. The runqueue change itself is the same. If you would rather not
track this in runqueue, the alternative I can see is making the sstate
install in OE-Core a no-op when the manifest for that hash is already
installed. I'm happy to look at that instead if you prefer it.

Best,
William

