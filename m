Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CAD606A31A
	for <nouveau@archiver.kernel.org>; Fri, 11 Dec 2026 15:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wsesx1X9
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id ECD92113493;
	Fri, 11 Dec 2026 15:26:58 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id CAFEF40648;
	Fri, 11 Dec 2026 15:26:53 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797002813;
 b=BUDuI0j1uTk1MIAQ0mqv1afvOMsM1tEkukQMRzdP3f5suGfpu41Nz60rwo+DcrKSNDmde
 /U4Q2xyhCyVjui3+5Nf67YOzVnMgTto/OCTPhhQYrfmX+PNKVk3jZwB1LslmVsCS+qE5FJp
 29qZTXmTCBS+kFI/5Kjpcfx9FVYiDWVVpI1zk8EgDye4v3OBpfpYS0OFzu7mkYhujrXJVRH
 vuoPVsSakmq7Vnw+LidrZQDXGrTgLm/J9z6CscJmxgp0ke913pwtQhqCrzEaHr3xE+1i4x/
 pxWvYCCE9eOHTdv4RDfeVQrZ4WbK41WQ1xTcTmUbHgmwO7Ib8yNotLOGMGCQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797002813; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=LnDxhRZyh71SijC12IBmUFjE2/tAWHByLC2kRutglgg=;
 b=MbUGiHCnH4e3uE7DnC7w+DYoYr06FJwOUBAYcyfsvbYDRYV9bCUSDNtv0Nkc4DFYxBPjS
 HBZzsvjWybA/8qjXJ3XD1EzefkFVT1NfCBNavFyKvr6zPtmCRN0JZkJz3Z49UZxDGT8SSTs
 tC1AcVfoaiZHogUexiUEdhzU7lNHLcgTZwux1d74Oso2C853ZlioRa84qRdo/UL7zINFGTR
 b9FrU3PECp3QAJI896Xw7Eq8BLKqd/MsWxzkxGPdrPTsnLFV78b2erftslESDQ/PwC7/hbk
 fDMcyr/RbYbcjGI4lXwbCbT6IILX7flRMs3HjdIux0hBdr5vBRxNQEThhrbw==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id EFE734022A
	for <nouveau@lists.freedesktop.org>; Fri, 11 Dec 2026 15:26:50 +0000 (UTC)
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com
 [209.85.208.45])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C9F581134A1
	for <nouveau@lists.freedesktop.org>; Fri, 11 Dec 2026 15:26:45 +0000 (UTC)
Received: by mail-ed1-f45.google.com with SMTP id
 4fb4d7f45d1cf-6b8a2518f7cso1107092a12.2
        for <nouveau@lists.freedesktop.org>;
 Fri, 11 Dec 2026 07:26:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002804; cv=none;
        d=google.com; s=arc-20260327;
        b=fi7BO6OgWXEpLSJ/R6JLtokN1CiIqd85ZCDfAP2EuS/l1Dp8AWwyY1A/ayic88RmQV
         aY4IoVUfTE9H4UNvmj6En/xFHm7YsUcJnNch1zrUCEssYBAWz/PrBTL+svXUtVc1b/On
         Yb6HXHyqcoyCmwG2rDCZIEv2hQRfhRvvkQmRVSzhrKRnCg3WsJXTSVTBHKwjVAzICOrA
         lTjJ4P+TwTCxfnogscEUO5M/ZUDpH0OoT4iMbBE1SXATLj4Dpw5ot2UKXNt5NncT1JTW
         /pyVrJU6Wf59vnQdgB++CWBdYnGCJhicvCT4+9TK8cnKB1IW64iklNJSrv0H2LlPTeu0
         Pt6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=LnDxhRZyh71SijC12IBmUFjE2/tAWHByLC2kRutglgg=;
        fh=fAyrCdeOqkYmZtrPmTKn00LXvDxi9kJw5ohw6pYqZxc=;
        b=frIYAc/D59YuE41IFMkop0N88CEC5V8zPnnAG9/J4TnrDSWf80mFKoMt6/CSnsnO9y
         Xlx4YiQoPOuKK/gQT1I0INzLnWw+ShvaHWfwac2J/mm+D2lwGcGZK0pVRJJ6ZBIH5NJM
         NPiog0eqSGxixWSoh4yghPGPqw7t2n3W++P7wV6hRhQNKnhRgWxi906iAi+csiTcRtXM
         xMvnLmajKTnfqI/YQuXJ/FTTqJhEZvNth7d1wyUJmmhDt5iGHqZYJkNpd6F/B9T3EOWF
         45/WNvRhy5lpgc63AAtIfV/mNIeESMaLZLRC4VksaEDk8yxUv1M2r4k316YeqHIOiquN
         +FFA==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002804; x=1797607604;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LnDxhRZyh71SijC12IBmUFjE2/tAWHByLC2kRutglgg=;
        b=wsesx1X9SIWhf7QoUjSq+Ty9KaTVedBmszG2KMsRI7GtOffujuMoscGpym8gLHMDOT
         OhCjxmXZ1iTPCkU2ASVETYDRqv/nAk85dPIk0t0L3EvDTgIZSqZGOQwB6jA9c1fh47J8
         bk9Q5hopEFQeyfO9g2mJ55fSJVkV1xyUtI0LtzDN4VmrOrfnbTcs3/1WeTRO+Z9hc45c
         sZTHriJs8twMvjTQuASYni0qFDo0QtXo6Z+bISmzXBEd9ePgmQVvIFPAqzDMtH1c5txV
         Yp4iwXAiNwssIJoylwbRPlwyAtMz6bSnWYi9eRk92j2xa2OoFRKO6DKABr3xIPBeZQPV
         ANFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002804; x=1797607604;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LnDxhRZyh71SijC12IBmUFjE2/tAWHByLC2kRutglgg=;
        b=fv8lcD3itKp6KX0DKTVNAmQfLYtuAX5Sk0dPditFCT0P9m7rCY4fcNo6pzw2ByBqzn
         yL0SX2TEcl5SZ4aAmYkjVkyF6DKjLBAKQcAyFZpDwDPOEyhxkEx/gucAB+1Zm0fxzDDe
         sNQZnnRTueTasLQwXqeaGKF5l6HXtsEOFZawGdwpLkpEO7a0K76atoGu7x9qpXcJ4Kgm
         sQFcLoTfaV3A3vijwTp987sB+gscz5xkoh8zaKoCmkjYA6PJb6vma6+d9/BrGtJ1wMPT
         tzGrjz/20eOW3q5tLP6QozmX0ZSq6c4su+9S7lO03lzvDhtDxqClb3UOyJ9+PsceWtW8
         /1KA==
X-Gm-Message-State: AB4q+uH2SCrAG9uQgPM6hMET7a1i4PNCu3UGXvm5/avONVFsHz/fs+Wk
	z0ubtwR0kQNvg7sVDqNxZTrXmCfvvx0UNToI/3O9v5u3c4FJ3+rA2fVlSUw/OqzmGmvWRIWpFAx
	wQr/J5f1LCugOZe9sWIvPjq1AJnvGURI=
X-Gm-Gg: AZFdTZdefGw6zrCHUduDxC2TN8mLwuGousGBMifSadgpyjNucEWU17CEGKiJrjbvLxz
	zmqsFmQsnCWPQPiBx7YTfX5PKWow+hZeRc4xQzJD/XXct9NqvsHxL3m2teoTG3J1XegILTId+xS
	/5JHctdWduW034p4FtMNqkouAHUw5CQX3hEj6DGRild7/R2fbHuNUZeZVRf3+lgZS4j+HGBH7Am
	HfoJibodPPpDdupZfD/OtrEqNwB9GkJs8xRhYdHsZZp3qy5vzomDAtcc7of4Dr+pQERonSLy00K
	37Bo5TenKi4tEyK+QMC0R7zEpIBcQn71u+0DsQvWkpaLz8SgcMRrfObiJBIzU3qiPajATXeYzrg
	z2/RLt9bQiTcpzj4MA6sasvIreHTFNJovsFoCIRwSCw9brmz7nuAksM5SffI=
X-Received: by 2002:a05:6402:4148:b0:6b8:791e:5d4d with SMTP id
 4fb4d7f45d1cf-6c16c3e0325mr2004213a12.27.1797002804003; Fri, 11 Dec 2026
 07:26:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: 
 <CAFt4h00GvrXQzu=HnebntN-F+tfe=_E1cbOspLfkzJyDA-bKOw@mail.gmail.com>
 <CAPM=9txgO842jqzz8VO3rQ6rPzQ6DjoV0O8MYK0zD5SLjC+imQ@mail.gmail.com>
In-Reply-To: 
 <CAPM=9txgO842jqzz8VO3rQ6rPzQ6DjoV0O8MYK0zD5SLjC+imQ@mail.gmail.com>
From: SirMrCow <sirmrcow@gmail.com>
Date: Fri, 11 Dec 2026 18:26:22 +0300
X-Gm-Features: Aa3M54rOk09kPS6t2YGLFiK75ZrRhG5tKUZZ1bcU8Wl4nouG8y9yXkKQOOxXjYw
Message-ID: 
 <CAFt4h00jFV-hRiCMrfkXyr=9rO4YOwhNo8v5zFmDEDRq-9fXsg@mail.gmail.com>
Subject: Re: GB206 + GSP-RM 570.144: any pixel clock change hits
 GFW_BOOT_PROGRESS assert, output dies
To: Dave Airlie <airlied@gmail.com>
Content-Type: multipart/alternative; boundary="000000000000cb09ae06625d5103"
Message-ID-Hash: 2M2IPBL7ZMKGNIMFC2VTUMJXE7ALZN4S
X-Message-ID-Hash: 2M2IPBL7ZMKGNIMFC2VTUMJXE7ALZN4S
X-MailFrom: sirmrcow@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/2M2IPBL7ZMKGNIMFC2VTUMJXE7ALZN4S/>
Archived-At: 
 <https://lore.freedesktop.org/CAFt4h00jFV-hRiCMrfkXyr=9rO4YOwhNo8v5zFmDEDRq-9fXsg@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000cb09ae06625d5103
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the info.

On Wed, Dec 9, 2026 at 12:28=E2=80=AFAM Dave Airlie <airlied@gmail.com> wro=
te:

> On Sun, 6 Dec 2026 at 11:45, SirMrCow <sirmrcow@gmail.com> wrote:
> >
> > Hi,
> >
> > I'm writing my own driver for an RTX 5060 (GB206, 10de:2d05) on a hobby
> OS,
> > following nouveau's GB20x recipe with GSP-RM 570.144 (FSP chain of trus=
t,
> > then GSP-RM INIT_DONE). Booting GSP-RM, the copy engine, and taking ove=
r
> the
> > display with our own core and window channels all work; the firmware's
> > 1920x1080@60 mode keeps showing our picture.
> >
> > What fails is any mode change that alters the head's pixel clock. The
> monitor
> > is on DisplayPort (SOR 1, link B, head 0), 4 lanes at RBR from the
> firmware.
> >
> > Every core update that reprograms the clock produces a POST_NOCAT_RECOR=
D
> > whose text is:
> >
> > "ASSERT" "NV_PGC6_AON_SECURE_SCRATCH_GROUP_05_0_GFW_BOOT_PROGRESS_N"
>
> The problem here is the second string i leftover garbage and
> meaningless. The ASSERT is all the info
> we get from GSP, the rest is a distraction and not the problem.
>
> > 1. Is GFW_BOOT_PROGRESS expected to read 0 on GB20x after an FSP boot, =
or
> > should something have set it to COMPLETED (0xff) before GSP-RM starts?
> > 2. Does GSP-RM 570.144 need anything from the host driver before it can
> > program a new pixel clock on GB20x (an RPC, registry key, or system inf=
o
> > field that nouveau sends and I might be missing)?
> > 3. Has anyone had nouveau change modes (not just keep the boot mode) on=
 a
> > GB20x board with 570.144?
>
> I've changed modes on laptop and dGPU lots.
>
> Dave.
>

--000000000000cb09ae06625d5103
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thanks for the info.=C2=A0</div><br><div class=3D"gmail_qu=
ote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, De=
c 9, 2026 at 12:28=E2=80=AFAM Dave Airlie &lt;<a href=3D"mailto:airlied@gma=
il.com">airlied@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmai=
l_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,20=
4,204);padding-left:1ex">On Sun, 6 Dec 2026 at 11:45, SirMrCow &lt;<a href=
=3D"mailto:sirmrcow@gmail.com" target=3D"_blank">sirmrcow@gmail.com</a>&gt;=
 wrote:<br>
&gt;<br>
&gt; Hi,<br>
&gt;<br>
&gt; I&#39;m writing my own driver for an RTX 5060 (GB206, 10de:2d05) on a =
hobby OS,<br>
&gt; following nouveau&#39;s GB20x recipe with GSP-RM 570.144 (FSP chain of=
 trust,<br>
&gt; then GSP-RM INIT_DONE). Booting GSP-RM, the copy engine, and taking ov=
er the<br>
&gt; display with our own core and window channels all work; the firmware&#=
39;s<br>
&gt; 1920x1080@60 mode keeps showing our picture.<br>
&gt;<br>
&gt; What fails is any mode change that alters the head&#39;s pixel clock. =
The monitor<br>
&gt; is on DisplayPort (SOR 1, link B, head 0), 4 lanes at RBR from the fir=
mware.<br>
&gt;<br>
&gt; Every core update that reprograms the clock produces a POST_NOCAT_RECO=
RD<br>
&gt; whose text is:<br>
&gt;<br>
&gt; &quot;ASSERT&quot; &quot;NV_PGC6_AON_SECURE_SCRATCH_GROUP_05_0_GFW_BOO=
T_PROGRESS_N&quot;<br>
<br>
The problem here is the second string i leftover garbage and<br>
meaningless. The ASSERT is all the info<br>
we get from GSP, the rest is a distraction and not the problem.<br>
<br>
&gt; 1. Is GFW_BOOT_PROGRESS expected to read 0 on GB20x after an FSP boot,=
 or<br>
&gt; should something have set it to COMPLETED (0xff) before GSP-RM starts?=
<br>
&gt; 2. Does GSP-RM 570.144 need anything from the host driver before it ca=
n<br>
&gt; program a new pixel clock on GB20x (an RPC, registry key, or system in=
fo<br>
&gt; field that nouveau sends and I might be missing)?<br>
&gt; 3. Has anyone had nouveau change modes (not just keep the boot mode) o=
n a<br>
&gt; GB20x board with 570.144?<br>
<br>
I&#39;ve changed modes on laptop and dGPU lots.<br>
<br>
Dave.<br>
</blockquote></div>

--000000000000cb09ae06625d5103--
