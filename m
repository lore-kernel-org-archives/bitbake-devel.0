Subject: Re: [PATCH] bitbake-setup: support exporting configuration templates as JSON
To: bitbake-devel@lists.openembedded.org
From: "Enguerrand de Ribaucourt" <enguerrand.de-ribaucourt@savoirfairelinux.com>
X-Originating-Location: St-Malo, Brittany, FR (86.253.48.55)
X-Originating-Platform: Windows Firefox 161
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:36:44 -0800
References: <20261204230358.533865-1-giancarlo.cicellyn@gmail.com> <CANNYZj8ncPv67fDKTS2D9dPbkeX+o=CMut6yK6Y7GQiddevUZQ@mail.gmail.com> <CAK46CgQ_07hj7-_Rj75nitt7msFpf1ubK0G4gvs7v83+nR4P=w@mail.gmail.com> <CANNYZj-C0=YGSfSLZTD5fGRh42bab3RzN9+EeAPqsDNjqWPrdQ@mail.gmail.com> <CAK46CgQNAF+FYAX6EoiAx-z0Fdo0M2Ff8C8M0qiF-09iXBHvOw@mail.gmail.com> <DNCT4G0DLMO6.36OEQV0D0NHSL@pbarker.dev> <CAK46CgSwo37gw2AKA13sCmXeOZGDtpOqVvL9gmiUeWVz13fZxA@mail.gmail.com>
In-Reply-To: <CAK46CgSwo37gw2AKA13sCmXeOZGDtpOqVvL9gmiUeWVz13fZxA@mail.gmail.com>
Message-ID: <258170.1797014204168804089@lists.openembedded.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <bitbake-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <bitbake-devel@lists.openembedded.org>; Fri, 11 Dec 2026 18:36:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/bitbake-devel/message/20561

I am very sorry about how this conversation turned out. I have met with eve=
ryone in this conversation, and I am sure that things would have gone diffe=
rently if you could have had the chance to properly be introduced in person=
.

Now, regarding the UI integration of bitbake-setup: I think I should start =
by describing the requirements as I see them. The VS Code extension is inte=
nded as a beginner-friendly fronted for Yocto workspaces. bitbake-setup pro=
vides us with an opportunity to fetch and initialize the workspace for the =
user. I think that the bitbake-setup interactive mode aligns with how we wa=
nt users to select their registry and configuration. Only, we need to show =
it in a graphical way in order to integrate with the VS Code user experienc=
e. I would also like to be compatible with a wryness-compatible release of =
bitbake-setup, since this is the more common version that users will want t=
o build right now.

About the debated options:
 1. Spawning a terminal to run the interactive bitbake-setup. It's actually=
 one of the simpler to implement, because all the tools are already there. =
The downside is that this is not very shiny. But the user is still fully gu=
ided by the VS Code workflow. They would never have to write any command by=
 hand, and all the choices are presented to them.
 2. Plumbing the terminal running an interactive bitbake-setup to a UI prom=
pt. This should be possible with node-pty, but requires significant change =
to our processUtils.ts handler. Picking the options then becomes actual UI =
boxes to select.
 3. Obtaining the JSON, and implementing a separate parsing and prompting f=
low. As Alexander remarked, we want to avoid duplicating this logic. That w=
ould lead to behavior differences, and duplicated algorithms. Also, as Gian=
carlo posted, the previous bitbake-setup release doesn't dump the full JSON=
 yet. The advantage is that we get all the information we need in one round=
. However, performance is rarely an issue for this kind of simple interacti=
ons.

Option 2 provides flexibility, separation of duties and graphical presentat=
ion. Option 1 could be an acceptable alternative, should the plumbing turn =
out too complex.
My current choice is option 2. It doesn't require any change with bitbake-s=
etup.
