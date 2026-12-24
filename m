Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5801.1798103920080977010
 for <bitbake-devel@lists.openembedded.org>;
 Thu, 24 Dec 2026 01:18:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=g599KR8Y;
 spf=pass (domain: gmail.com, ip: 209.85.219.48, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-92106d5371dso33968446d6.1
        for <bitbake-devel@lists.openembedded.org>; Thu, 24 Dec 2026 01:18:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798103919; cv=none;
        d=google.com; s=arc-20260327;
        b=nmldeHi1vLQQpUVGD4AuOpLQiTJOZpnhV49VGPCb/BtAwQU4Iz11U6XA8eF21D0fTp
         13NfI9zkCF+++HVUZD3Mw5g29MaSZPgsSnPBU3KchbWSbSy0oRhij+HezV+3C4RHctTP
         Lv2KvabOEotuKg3GTCmRIP0N0I8TP6wFYObhkZGJ1rx9aoQagt0ZpvopjS/9XBVZ5PK5
         TkP2w47x71nTxSNU6tEC9HnU3IIvE8yQrjZzLZewvQ6n00zMneqIHb/Geca00+W90WmY
         V8v3KzOqdIl6fMd3gq+7Oqf9Vk9qp+hO0CgFmzfvyb6oiEVeiClyU9v9zts9n8gOeIiN
         xrzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=47QETS2rpCUiDt5bRktyy0421ZpYBbKhbf4RDeAhG88=;
        fh=8X40nIlZ6xtJX6qbm3bbB+YOj4plB/Rz7p4n8Qernog=;
        b=OsN91cU6+KASusPviFU8Bp5YCmdT0PIszvTcnI4IztOsrCCX1A7yPjjoB5fehpqAc4
         Pr1N6GOvHM41loguTSCdt9CzdGTSg857+mhmdTl8Gm+4mjCnr3YhqqIB9zPg7EieUIEC
         i1nnXnudWZsWP6RxZ8xdR7BRK1v/LbOLsINizkbI6fTUn2ATr+kZQPHqo3JP8S3a6Q/H
         gCkF1bI8yrwrmqC6eKM7Sol2mqvplwRqTDZFcxYSVuvfSGF/kcp+n6jVxGimzcEqqeyU
         f7pXPHQucENfY9Kt5zAnMxXMwGDta/skx2j6DPe6Xml4bN54JGdrLAPTLDgKOWdHhnFJ
         2I1w==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798103919; x=1798708719; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=47QETS2rpCUiDt5bRktyy0421ZpYBbKhbf4RDeAhG88=;
        b=g599KR8YqEfUdJgg76DOzRA1qn32onGLwoEHK0ZpoCjLykiMtLGWfmStwAz55UjvpX
         9tkC564SRDEk3tfa51sS94Fz8FA+5VgeQx9MxqIXSlcEXFmKg+b8wa7IcMHVHnSRpsrd
         fIScm3+Wyk3Epx2ND8k2FZIr+80TA47sVnUu7F7xTvyU6HcgUw4Wuv6jAfaDYua60EpR
         mTNZDBe4Sh0GIFi9aJ+UC7WPosiPdsRfDOhLdfrGLBC36WqoYs7FZeasfzCsE/Dm709p
         zL4avsCf9Tns+3LYUtfvS+tN8gEDdsZfOeUv9txwRChyWmD8e1NWhOnrZA3IVCNIpDV2
         xTbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103919; x=1798708719;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=47QETS2rpCUiDt5bRktyy0421ZpYBbKhbf4RDeAhG88=;
        b=K/pvJcYho8fHUfrk9pOgaQ706TCMRHJsdlI2RzBzyVWEsLdbGJMC2sOK863flVtu70
         X7fMhhaDKtHdH6y2wKK6UKBf6bWn6GHzdUGv28D+FnY2MKWr+jxJnEJM7v43Th3p2vTa
         gozWRF9NFrK2VxobMCLSC4l6agUCLmTMKG0Apg5ZoLkPov2+WPJOvmZzWQ8WYQcm1g+1
         bLsyT9qnLsT1uJ0v7iKt9WpWJj3lANE0Zus2iKWFMC02H6adaq3DnUZF0sJ3E6GdEULW
         UFjqyERkEyC47/lf3h3K4xDJEbujmvX+KEotInhbyZkYtDKryxCUD+1i6RcFLb+po8Sb
         Usgw==
X-Gm-Message-State: AB4q+uGjp0kAGNg+1QdrPE4ZS8a352S3XQn9VQZwa20ZqTGTKjJEAJFc
	bbDFCorJDNcXvvTxZe/kblNdBqN3k7FnMuYzzCAnIxrX08UK5QoZHfDLikGAXXYOvCVthSL8RD8
	D8edab2c9t/sXmhZe6nBZcfyoNja/6+s=
X-Gm-Gg: AZFdTZdQHWhVaKVh3GUxGxG5CU6R5AkJdsoHgWeI1Yu1h5xzE2hXBMyFvXCrHnSVt69
	OeozQ7bnmp5BjaUkfDrUuPam+uD88lL7s8NYRiU+0wJ9lhAiIc36QSTNLfDa0GxCPeK2xLa5Ydc
	jXOtBwB4xeqjlthS7gIIddK9H6J8tQyT+j6fvMcZ7mpGjnnkcVSqotuXcIAnysYNhVYCDdpbDzD
	BUfoMIgDDn9PwkRtmjSkgwbeHyeJjXZICRIpihDpoBU5ysTT72LJFrs/5cjXfxCW1IJzMlswV4v
	Ic5wlf0/iYm9+80jXWJnx+LRmpyrG0IYGuBPGFkwtcnrbRsVcpVsAoPIcoh6S//WD0dN0XR+Y32
	tIczZTHwtcWiEUu61ihG9bBpSHipUDukM+VMS8AbmMZw+yYj3WIhjWyKTLPKqczMhXMqdl7L87d
	/IBdyGJHl0sZvJEFAdjD3c6M3FL8AYmbCJiEq74m4=
X-Received: by 2002:a05:6214:250b:b0:924:89cb:10e4 with SMTP id
 6a1803df08f44-9249d049609mr150119086d6.32.1798103918990; Thu, 24 Dec 2026
 01:18:38 -0800 (PST)
MIME-Version: 1.0
References: <20261224004502.1684871-1-pkj@axis.com>
In-Reply-To: <20261224004502.1684871-1-pkj@axis.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Thu, 24 Dec 2026 10:18:29 +0100
X-Gm-Features: Aa3M54quRBb4ZElPFINNGdqFmS69wlF4Y9nD_Tf9d5_t8J1slGhTRRq6JNXd748
Message-ID: <CANNYZj90qEcxQapE6sJb1iSqcAxcCOrxxOtPn=Z=VKCAPJ=WWw@mail.gmail.com>
Subject: Re: [bitbake-devel] [PATCHv2] bitbake-layers: Sort subcommands in
 help output
To: peter.kjellerstedt@axis.com
Cc: bitbake-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000005c58fe06635db1c6"
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Thu, 24 Dec 2026 09:18:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20660

--0000000000005c58fe06635db1c6
Content-Type: text/plain; charset="UTF-8"

I'd like to understand what the source of non-determinism is. The original
patch issues a sort on a list(?), but what makes the unsorted list
non-deterministic in the first place? It isn't reading things from disk, or
using parallelism, so how is it formed?

I'm starting to think this should really be investigated and fixed at the
source (in a way similar to the original patch), and submitted upstream.
This patch below is way too much code for what is achieved by it, and it's
fixing just one tool out of several bitbake/oe-core has. Is there maybe
something we're not doing right with the argparse module, because the
problem must be common to any python tool that has sub-commands, and people
would notice?

Alex

On Thu, 24 Dec 2026 at 01:45, Peter Kjellerstedt via bitbake-devel
<peter.kjellerstedt=axis.com@lists.openembedded.org> wrote:

> Register plugin-configured parsers in name order so that the help output
> is stable.
>
> AI-Generated: Copilot, GPT-6.1 Terra
> Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
> ---
>
> PATCHv2: A more extensive change, but it no longer uses an internal
>          argparse variable.
>
>  bin/bitbake-layers     | 30 ++++++++++++++++++++++++++++--
>  lib/bb/tests/layers.py | 42 ++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 70 insertions(+), 2 deletions(-)
>
> diff --git a/bin/bitbake-layers b/bin/bitbake-layers
> index 671cfe47e..8efec0a96 100755
> --- a/bin/bitbake-layers
> +++ b/bin/bitbake-layers
> @@ -36,6 +36,32 @@ if __version__ != libbb_version:
>
>  logger = bb.msg.logger_create(toolname, sys.stdout)
>
> +class SortedSubparsers:
> +    def __init__(self, parser):
> +        self.commands = []
> +        self.current_parser = None
> +        self.subparsers = parser.add_subparsers(
> +            title='subcommands', metavar='<subcommand>',
> +            parser_class=lambda **kwargs: self.current_parser)
> +        self.subparsers.required = True
> +        temporary = argparse.ArgumentParser(prog=parser.prog,
> add_help=False)
> +        self.pending = temporary.add_subparsers(metavar='<subcommand>')
> +
> +    def add_parser(self, name, **kwargs):
> +        child = self.pending.add_parser(name, **kwargs)
> +        self.commands.append((name, kwargs, child))
> +        return child
> +
> +    def __getattr__(self, name):
> +        return getattr(self.pending, name)
> +
> +    def register(self):
> +        # Reuse the parsers configured by the plugins, in sorted order.
> +        for name, kwargs, child in sorted(self.commands, key=lambda
> command: command[0]):
> +            self.current_parser = child
> +            self.subparsers.add_parser(name, **kwargs)
> +        self.current_parser = None
> +
>  def main():
>      parser = argparse.ArgumentParser(
>          description={"bitbake-layers":"BitBake layers utility",
> "bitbake-config-build":"BitBake build configuration utility"}[toolname],
> @@ -57,8 +83,7 @@ def main():
>      # be handled by parse_known_args()
>      parser.add_argument('-h', '--help', action='help',
> default=argparse.SUPPRESS,
>                          help='show this help message and exit')
> -    subparsers = parser.add_subparsers(title='subcommands',
> metavar='<subcommand>')
> -    subparsers.required = True
> +    subparsers = SortedSubparsers(parser)
>
>      if global_args.debug:
>          logger.setLevel(logging.DEBUG)
> @@ -102,6 +127,7 @@ def main():
>              logger.error("No commands registered - missing plugins?")
>              sys.exit(1)
>
> +        subparsers.register()
>          bb.utils.try_autocomplete(parser)
>          args = parser.parse_args(unparsed_args, namespace=global_args)
>
> diff --git a/lib/bb/tests/layers.py b/lib/bb/tests/layers.py
> index 98dcdcab2..d6649b71f 100644
> --- a/lib/bb/tests/layers.py
> +++ b/lib/bb/tests/layers.py
> @@ -4,8 +4,11 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  #
>
> +import argparse
>  import logging
>  import os
> +import re
> +import runpy
>  import subprocess
>  import tempfile
>  import time
> @@ -18,6 +21,45 @@ import bb.siggen
>  import bb.utils
>
>
> +class LayerCommandTest(unittest.TestCase):
> +    @classmethod
> +    def setUpClass(cls):
> +        script = os.path.join(os.path.dirname(bb.__file__), '..', '..',
> 'bin', 'bitbake-layers')
> +        cls.sorted_subparsers = runpy.run_path(script)['SortedSubparsers']
> +
> +    def test_sorted_subcommands_keep_parser_configuration(self):
> +        parser = argparse.ArgumentParser(prog='layers')
> +        commands = self.sorted_subparsers(parser)
> +        zebra = commands.add_parser('zebra', help='last command',
> aliases=['z'])
> +        zebra.add_argument('--value', required=True)
> +        zebra.set_defaults(func='zebra')
> +        alpha = commands.add_parser('alpha', help='first command')
> +        alpha.set_defaults(func='alpha')
> +        self.assertIs(commands.choices['z'], zebra)
> +        commands.register()
> +
> +        help_text = parser.format_help()
> +        self.assertLess(help_text.index('first command'),
> help_text.index('last command'))
> +        self.assertEqual(parser.parse_args(['alpha']).func, 'alpha')
> +        args = parser.parse_args(['z', '--value', 'test'])
> +        self.assertEqual((args.func, args.value), ('zebra', 'test'))
> +        self.assertIn('layers zebra', zebra.format_help())
> +
> +    def test_duplicate_subcommand_rejected(self):
> +        commands = self.sorted_subparsers(argparse.ArgumentParser())
> +        commands.add_parser('same')
> +        with self.assertRaises(argparse.ArgumentError):
> +            commands.add_parser('same')
> +
> +    def test_bitbake_layers_help_is_sorted(self):
> +        script = os.path.join(os.path.dirname(bb.__file__), '..', '..',
> 'bin', 'bitbake-layers')
> +        output = subprocess.check_output([script, '-FF', '--help'],
> text=True)
> +        names = re.findall(r'^    (\S+)', output, re.MULTILINE)
> +        self.assertIn('add-layer', names)
> +        self.assertIn('show-recipes', names)
> +        self.assertEqual(names, sorted(names))
> +
> +
>  class _LayerBuilder(bb.cookerdata.CookerDataBuilder):
>      def __init__(self, topdir, skip_fragments=True):
>          cfg = types.SimpleNamespace(prefile=[], postfile=[],
> tracking=False,
>
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#20659):
> https://lists.openembedded.org/g/bitbake-devel/message/20659
> Mute This Topic: https://lists.openembedded.org/mt/122919303/1686489
> Group Owner: bitbake-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/bitbake-devel/unsub [
> alex.kanavin@gmail.com]
> -=-=-=-=-=-=-=-=-=-=-=-
>
>

--0000000000005c58fe06635db1c6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div></div><div>I&#39;d like to understand what the source=
 of non-determinism is. The original patch issues a sort on a list(?), but =
what makes the unsorted list non-deterministic in the first place? It isn&#=
39;t reading things from disk, or using parallelism, so how is it formed?</=
div><div><br></div><div>I&#39;m starting to think this should really be inv=
estigated and fixed at the source (in a way similar to the original patch),=
 and submitted upstream. This patch below is way too much code for what is =
achieved by it, and it&#39;s fixing just one tool out of several bitbake/oe=
-core has. Is there maybe something we&#39;re not doing right with the argp=
arse module, because the problem must be common to any python tool that has=
 sub-commands, and people would notice?</div><div><br></div><div>Alex</div>=
</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">=
On Thu, 24 Dec 2026 at 01:45, Peter Kjellerstedt via bitbake-devel &lt;pete=
r.kjellerstedt=3D<a href=3D"mailto:axis.com@lists.openembedded.org" target=
=3D"_blank">axis.com@lists.openembedded.org</a>&gt; wrote:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1p=
x solid rgb(204,204,204);padding-left:1ex">Register plugin-configured parse=
rs in name order so that the help output<br>
is stable.<br>
<br>
AI-Generated: Copilot, GPT-6.1 Terra<br>
Signed-off-by: Peter Kjellerstedt &lt;<a href=3D"mailto:peter.kjellerstedt@=
axis.com" target=3D"_blank">peter.kjellerstedt@axis.com</a>&gt;<br>
---<br>
<br>
PATCHv2: A more extensive change, but it no longer uses an internal<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0argparse variable.<br>
<br>
=C2=A0bin/bitbake-layers=C2=A0 =C2=A0 =C2=A0| 30 ++++++++++++++++++++++++++=
++--<br>
=C2=A0lib/bb/tests/layers.py | 42 +++++++++++++++++++++++++++++++++++++++++=
+<br>
=C2=A02 files changed, 70 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/bin/bitbake-layers b/bin/bitbake-layers<br>
index 671cfe47e..8efec0a96 100755<br>
--- a/bin/bitbake-layers<br>
+++ b/bin/bitbake-layers<br>
@@ -36,6 +36,32 @@ if __version__ !=3D libbb_version:<br>
<br>
=C2=A0logger =3D bb.msg.logger_create(toolname, sys.stdout)<br>
<br>
+class SortedSubparsers:<br>
+=C2=A0 =C2=A0 def __init__(self, parser):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 self.commands =3D []<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 self.current_parser =3D None<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 self.subparsers =3D parser.add_subparsers(<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 title=3D&#39;subcommands&#39;, m=
etavar=3D&#39;&lt;subcommand&gt;&#39;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 parser_class=3Dlambda **kwargs: =
self.current_parser)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 self.subparsers.required =3D True<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 temporary =3D argparse.ArgumentParser(prog=3Dp=
arser.prog, add_help=3DFalse)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 self.pending =3D temporary.add_subparsers(meta=
var=3D&#39;&lt;subcommand&gt;&#39;)<br>
+<br>
+=C2=A0 =C2=A0 def add_parser(self, name, **kwargs):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 child =3D self.pending.add_parser(name, **kwar=
gs)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 self.commands.append((name, kwargs, child))<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return child<br>
+<br>
+=C2=A0 =C2=A0 def __getattr__(self, name):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return getattr(self.pending, name)<br>
+<br>
+=C2=A0 =C2=A0 def register(self):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 # Reuse the parsers configured by the plugins,=
 in sorted order.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 for name, kwargs, child in sorted(self.command=
s, key=3Dlambda command: command[0]):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 self.current_parser =3D child<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 self.subparsers.add_parser(name,=
 **kwargs)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 self.current_parser =3D None<br>
+<br>
=C2=A0def main():<br>
=C2=A0 =C2=A0 =C2=A0parser =3D argparse.ArgumentParser(<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0description=3D{&quot;bitbake-layers&quot;=
:&quot;BitBake layers utility&quot;, &quot;bitbake-config-build&quot;:&quot=
;BitBake build configuration utility&quot;}[toolname],<br>
@@ -57,8 +83,7 @@ def main():<br>
=C2=A0 =C2=A0 =C2=A0# be handled by parse_known_args()<br>
=C2=A0 =C2=A0 =C2=A0parser.add_argument(&#39;-h&#39;, &#39;--help&#39;, act=
ion=3D&#39;help&#39;, default=3Dargparse.SUPPRESS,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0help=3D&#39;show this help message and exit&#39;)<br>
-=C2=A0 =C2=A0 subparsers =3D parser.add_subparsers(title=3D&#39;subcommand=
s&#39;, metavar=3D&#39;&lt;subcommand&gt;&#39;)<br>
-=C2=A0 =C2=A0 subparsers.required =3D True<br>
+=C2=A0 =C2=A0 subparsers =3D SortedSubparsers(parser)<br>
<br>
=C2=A0 =C2=A0 =C2=A0if global_args.debug:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0logger.setLevel(logging.DEBUG)<br>
@@ -102,6 +127,7 @@ def main():<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0logger.error(&quot;No comma=
nds registered - missing plugins?&quot;)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sys.exit(1)<br>
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 subparsers.register()<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bb.utils.try_autocomplete(parser)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0args =3D parser.parse_args(unparsed_args,=
 namespace=3Dglobal_args)<br>
<br>
diff --git a/lib/bb/tests/layers.py b/lib/bb/tests/layers.py<br>
index 98dcdcab2..d6649b71f 100644<br>
--- a/lib/bb/tests/layers.py<br>
+++ b/lib/bb/tests/layers.py<br>
@@ -4,8 +4,11 @@<br>
=C2=A0# SPDX-License-Identifier: GPL-2.0-only<br>
=C2=A0#<br>
<br>
+import argparse<br>
=C2=A0import logging<br>
=C2=A0import os<br>
+import re<br>
+import runpy<br>
=C2=A0import subprocess<br>
=C2=A0import tempfile<br>
=C2=A0import time<br>
@@ -18,6 +21,45 @@ import bb.siggen<br>
=C2=A0import bb.utils<br>
<br>
<br>
+class LayerCommandTest(unittest.TestCase):<br>
+=C2=A0 =C2=A0 @classmethod<br>
+=C2=A0 =C2=A0 def setUpClass(cls):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 script =3D os.path.join(os.path.dirname(bb.__f=
ile__), &#39;..&#39;, &#39;..&#39;, &#39;bin&#39;, &#39;bitbake-layers&#39;=
)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 cls.sorted_subparsers =3D runpy.run_path(scrip=
t)[&#39;SortedSubparsers&#39;]<br>
+<br>
+=C2=A0 =C2=A0 def test_sorted_subcommands_keep_parser_configuration(self):=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 parser =3D argparse.ArgumentParser(prog=3D&#39=
;layers&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 commands =3D self.sorted_subparsers(parser)<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 zebra =3D commands.add_parser(&#39;zebra&#39;,=
 help=3D&#39;last command&#39;, aliases=3D[&#39;z&#39;])<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 zebra.add_argument(&#39;--value&#39;, required=
=3DTrue)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 zebra.set_defaults(func=3D&#39;zebra&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 alpha =3D commands.add_parser(&#39;alpha&#39;,=
 help=3D&#39;first command&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 alpha.set_defaults(func=3D&#39;alpha&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 self.assertIs(commands.choices[&#39;z&#39;], z=
ebra)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 commands.register()<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 help_text =3D parser.format_help()<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 self.assertLess(help_text.index(&#39;first com=
mand&#39;), help_text.index(&#39;last command&#39;))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 self.assertEqual(parser.parse_args([&#39;alpha=
&#39;]).func, &#39;alpha&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 args =3D parser.parse_args([&#39;z&#39;, &#39;=
--value&#39;, &#39;test&#39;])<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 self.assertEqual((args.func, args.value), (&#3=
9;zebra&#39;, &#39;test&#39;))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 self.assertIn(&#39;layers zebra&#39;, zebra.fo=
rmat_help())<br>
+<br>
+=C2=A0 =C2=A0 def test_duplicate_subcommand_rejected(self):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 commands =3D self.sorted_subparsers(argparse.A=
rgumentParser())<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 commands.add_parser(&#39;same&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 with self.assertRaises(argparse.ArgumentError)=
:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 commands.add_parser(&#39;same&#3=
9;)<br>
+<br>
+=C2=A0 =C2=A0 def test_bitbake_layers_help_is_sorted(self):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 script =3D os.path.join(os.path.dirname(bb.__f=
ile__), &#39;..&#39;, &#39;..&#39;, &#39;bin&#39;, &#39;bitbake-layers&#39;=
)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 output =3D subprocess.check_output([script, &#=
39;-FF&#39;, &#39;--help&#39;], text=3DTrue)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 names =3D re.findall(r&#39;^=C2=A0 =C2=A0 (\S+=
)&#39;, output, re.MULTILINE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 self.assertIn(&#39;add-layer&#39;, names)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 self.assertIn(&#39;show-recipes&#39;, names)<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 self.assertEqual(names, sorted(names))<br>
+<br>
+<br>
=C2=A0class _LayerBuilder(bb.cookerdata.CookerDataBuilder):<br>
=C2=A0 =C2=A0 =C2=A0def __init__(self, topdir, skip_fragments=3DTrue):<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cfg =3D types.SimpleNamespace(prefile=3D[=
], postfile=3D[], tracking=3DFalse,<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#20659): <a href=3D"https://lists.openembedded.org/g/bit=
bake-devel/message/20659" rel=3D"noreferrer" target=3D"_blank">https://list=
s.openembedded.org/g/bitbake-devel/message/20659</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122919303/168=
6489" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122919303/1686489</a><br>
Group Owner: <a href=3D"mailto:bitbake-devel%2Bowner@lists.openembedded.org=
" target=3D"_blank">bitbake-devel+owner@lists.openembedded.org</a><br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/bitbake-devel/unsu=
b" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/g/bi=
tbake-devel/unsub</a> [<a href=3D"mailto:alex.kanavin@gmail.com" target=3D"=
_blank">alex.kanavin@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div>

--0000000000005c58fe06635db1c6--
