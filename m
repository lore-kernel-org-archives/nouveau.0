Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878B2606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 11:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z3jKoypf
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 71D4E112F79;
	Thu, 17 Dec 2026 11:59:12 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 5FD864065F;
	Thu, 17 Dec 2026 11:59:07 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797508747;
 b=E54RF0Mkf6mn+14MLYExalXVArubVgFf1RK2E1HQfKwrfuEdVK2SJFH+FyFHSOcdbg7Ss
 NS9p7ZZt17GsvQcGdx4CDlzpE1fHoP5fg5kIUa2NVNfWgtV+hJ4/FIbe41+8rraiSdWITZR
 U8hTU3ALChaIm6vH9wdzT6oXKzW/hRuWAA83ebbo0L0ucW2Wg4AVKmLexOc2wEemS6wJ5/e
 Hsc21XwtwsFtHgZ0Pnb89B6Nvi3koGbfwK9iH6byWLRszlaZfK/6FcVdyjwtDjrWrvg1MSR
 8W5NIUfRfXpPdbunPvs0Ek0eo387cNqsqh34yn2lBh06GaqmcL8GFE+sKUGw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797508747; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=Exus+yVv2Ka5Pmd0nQLZRYMbBrUBW8tRvWEHT+jdJQo=;
 b=c82/s821nJxezNdZwYU2BdI/5+rOXq+ferMCkheUu9WlNMh3OrLeoXblNMfUC69doEURi
 X2e/w4dipcQi85hNhTnUsMHlVXsDs+H39Bka/ENqBgRNekKaMaU6ervfn48NaZcyPLXh7mY
 p6ixyvd3feSFcBsGHlq36u12aAEswj0h55GwEEjfBxG0HCaKSeh8J62gUNVPs2BXGhW3RNk
 +UMUO3+LsGtLkNKgnTXcL/u/Cx14A26Ki6ASHKrH0Oh8/IRA8C8M7CYfDD/eDbp/KI8OBT8
 zq3I9nyt4pvL/5sR3GxCtieAbP8vt/uVq6xyicFHS7C15y5ktD7MD4aniFmQ==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 237E2403C3
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 11:59:05 +0000 (UTC)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com
 [209.85.218.44])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 1152010EF9A
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 11:59:00 +0000 (UTC)
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c526cd606f0so106781166b.3
        for <nouveau@lists.freedesktop.org>;
 Thu, 17 Dec 2026 03:58:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797508738; cv=none;
        d=google.com; s=arc-20260327;
        b=E1aWXtLjj15Op6j6PMxiHCSHO6Wz8661JDUx7yUs8yJWYgOEMsgqVM92KN1/B4PYYU
         c2LRIoeL2NGOBd374Yj6PZUdP2lOJhixJRsyawklTksBN4pNkWwbeexUvZwsJDvocsAY
         Ax4EIHr/l1y3Idc1h5JcYOn0VFwAcn8+rPclf/EzY+9ZDT/1UJMNmM44DMtaD4rc+0Pz
         iuYdjexyE8MAWRaZhTdO7RBpJxyPUNK2wQLkKv7vjklRQhx5kA8mjSWAc/bN1jKv+swN
         N1InFregnfx8WWTrNeZAdrq/mKOzFnzQ03xLM3NEeWAnXSJwOS2soF4pTpmHjJ/ZDXM9
         2hTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Exus+yVv2Ka5Pmd0nQLZRYMbBrUBW8tRvWEHT+jdJQo=;
        fh=Jvxmn+BAy5GWBSxPN4tdsM+yDcViC47fkJJsm/r+4sY=;
        b=BjKuVKJLxofwEK3QDmEWUU84KqlE2IiWsLvTPE47gN47uJVM10hVSARzkMhzwn+NA5
         dt3N0mU2tZXT3t+rLUKy7adr+8ClK+dzoKEIEoU4HreDoHh45zFeUG+YhR2EpTpqyHZd
         yoVQBmWuQdd4yekfeZ3H2V1JuynxdNqjkxeP5yQcxDoHprTs+M7X03DUzL4CdqtnuaRh
         eMX+vexvqFxBM1hD41YKRpe6u3c6QMJ74Ax6Q85monIlTnOqtos9zD9EfrpIhLnroni5
         Iqb3BQUvhbAv/T/xLSSaQAJjlltIOuKVwmvtQ0n0UT2lQ3K3Dca19iDeAF82eTtDLSJd
         miCA==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508738; x=1798113538;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Exus+yVv2Ka5Pmd0nQLZRYMbBrUBW8tRvWEHT+jdJQo=;
        b=Z3jKoypfhsxW9RB2I4wNRH+gheXaAyMvN50Ln43SJIWyPii5Q4Uu8eYRwyrzBXUilk
         XTXc9I+y7uE1cJ3ZVYufo/EdFs8l1L6UbPToVe6mchLczmZtZPex4CCG20a7imFYtCgT
         V2t0k2YeFKLKcS9mdZqeeWluX/l0OHa+/YQ0Kk2Q3fq9zKgXw70AbHDKG3h45rcP12fj
         /oqJ4LiDmc+Q2SbHeZ5xvOflG7kU4Uz31EB+NORYsGzhwTuqTZ9MyzQc2N4C1PzR19r8
         g9kDMRZAGpcGcUaYMKFOHG9MOAYtpC0BOAe6hVQ5aYBOdXtv8yPcrIe5nmf2Wp01xeWO
         FWbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508738; x=1798113538;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Exus+yVv2Ka5Pmd0nQLZRYMbBrUBW8tRvWEHT+jdJQo=;
        b=YciCx+dSkwwrO0QuYQQ745UgFXz5IGHnif1kbcJ4UpJcdsQ1Fk+7idh3D5AVWHA/Ct
         zd17dWZgDMfB8hhML5Me/noR8Qe4S4+c7/W9fnH1XAY6ph0pYfWwAUwHoU0XcMrYHZiT
         BG4Ltiz/ypB5Xm2XpAS4P5tu6kV2hOIg+Eh4xSTxR7A6qbIkIfKsMhocDeqfTvJTWfHo
         al/IaNS8RsX8dCRGTWQEB/5B6AJtMIfLsx5kT9/ZRS7ErZzY13jaO4l1lYFk/HddB/Tk
         5rqFUrT2UQFMvdPTGPkdpXe0VmKD7J/MZp5Ej/Dfs+XDSH72okajBmng+jUR0IiDTHCJ
         rGSw==
X-Forwarded-Encrypted: i=1;
 AL+hErGKZYKl7eyMae+zhd8xXysuArv+lryQKGRQvt+zSSyszBhJg+FfcgltlkaQiVgOIhju8TOjYZgo@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGiuwQugBT5NQkbJ9PtQ3kIs0hPomB4UAmHjcVIbnicinxbH1wS
	InQ+a6xfPkWl2g5PHAqVWSwpAxJtlBLErr3phKyQ3bKJYmkolnmDx5SoHwL2Sy3W3eFmgFW31Qn
	0tzxOAI1poVImjUGtiKI2WOGi/OBqu50=
X-Gm-Gg: AZFdTZcIPysqJr4tmKQi6mZjsbJEw6sPb49b86yHFMMl+iUk75yHyfFLM+7hN2nqRlW
	JCCpRXocMpzKCoe7CZIGdvbLQwdfILNKV5iouNMkv+SdVGac91OywubC/tNHaXtIgXsCsRIcj5K
	4OgVJrgCSHdL3e9ITZ2LKchJYqcALUvjzJGfUlY//XUtJNFYDDdOF8dud5x/tugll1LFkPYGYH0
	ZLHHmxMw/IE4qdA/I/O7eaBwET0pkabah6LKzHSfVFXMPWHysBUBsZKYHNrS1mUEqOAEGHSW4cJ
	b/jAVyKId49fNdZajRZtN/mUoEqWDuUpkqi4/1mia2uOxA99W6s06j2v0xKhtXP45el4W6czHeg
	gwlvcszOfsNk8wh+cQU06p0dBUVwS86X4YKLtPR8NZPQR7sao6VNdJQTBQiPiEJzl7lQFpW1+DY
	m8gfATXObtw/Ug6Oovd2CIXOktAnnV/Cmzrw==
X-Received: by 2002:a17:907:fd8a:b0:c50:475d:980e with SMTP id
 a640c23a62f3a-c56a36f77f7mr113981966b.38.1797508738157; Thu, 17 Dec 2026
 03:58:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260514174008.4515-1-ms.bulatov7@gmail.com>
 <CAEyM3Y1QBGHedKixcW7o+9F=p7wQfDow6p2vzaK3fS4ZWP5Fxg@mail.gmail.com>
 <13c1438d479b292a81db412766a499a771ff7a85.camel@maintainer.cc>
In-Reply-To: <13c1438d479b292a81db412766a499a771ff7a85.camel@maintainer.cc>
From: =?UTF-8?B?0JzQsNGA0Log0JHRg9C70LDRgtC+0LI=?= <ms.bulatov7@gmail.com>
Date: Thu, 17 Dec 2026 14:58:46 +0300
X-Gm-Features: Aa3M54oz-JXXnvYIWdWdmYWoj93piNaWl4cxUMf-9ttSmgOvHTPNJELphsD-VSE
Message-ID: 
 <CAEyM3Y0E4crMfz7BWZwE3bU3TVVbXbeTZ4xuNuKem20fdoztmA@mail.gmail.com>
Subject: Re: [PATCH] drm/nouveau: handle nouveau_hw_get_clock() return value
To: Lyude Paul <lyude.paul@maintainer.cc>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Message-ID-Hash: FIN5MYNX4QX4UHU5MFEAK4LH6D7OYSNS
X-Message-ID-Hash: FIN5MYNX4QX4UHU5MFEAK4LH6D7OYSNS
X-MailFrom: ms.bulatov7@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Ben Skeggs <bskeggs@redhat.com>, Dave Airlie <airlied@redhat.com>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/FIN5MYNX4QX4UHU5MFEAK4LH6D7OYSNS/>
Archived-At: 
 <https://lore.freedesktop.org/CAEyM3Y0E4crMfz7BWZwE3bU3TVVbXbeTZ4xuNuKem20fdoztmA@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No problem, thanks for the feedback.

I=E2=80=99ll look forward to the review, then.

On Sat, 5 Dec 2026 at 00:51, Lyude Paul <lyude.paul@maintainer.cc> wrote:
>
> Sorry about the delay btw! I spent pretty much all of November moving
> into a new house so I'm only just catching up with the huge patch queue
> for nouveau. Will review this in one moment
>
> On Wed, 2026-11-25 at 15:46 +0300, =D0=9C=D0=B0=D1=80=D0=BA =D0=91=D1=83=
=D0=BB=D0=B0=D1=82=D0=BE=D0=B2 wrote:
> > Hi,
> > Gentle ping on this patch. Please let me know if any changes or
> > further
> > information are needed.
> > Thanks,
> > Mark.
> >
> >
> > On Thu, 14 May 2026 at 20:41, Bulatov Mark <ms.bulatov7@gmail.com>
> > wrote:
> > >
> > > From: Mark Bulatov <ms.bulatov7@gmail.com>
> > >
> > > In the nv04_update_arb() function, MClk and NVClk are passed to
> > > nv04_calc_arb() or nv10_calc_arb(), where they are used as
> > > divisors.
> > > MClk and NVClk are calculated using nouveau_hw_get_clock(), which,
> > > via
> > > nouveau_hw_pllvals_to_clk(), can return 0, resulting in division by
> > > 0.
> > >
> > > The result of nouveau_hw_get_pllvals() in the
> > > nouveau_hw_get_clock()
> > > function can also return -ENOENT, which is not checked anywhere.
> > >
> > > Fix all this by adding a check.
> > >
> > > Found by Linux Verification Center (linuxtesting.org) with SVACE.
> > >
> > > Fixes: 6ee738610f41 ("drm/nouveau: Add DRM driver for NVIDIA GPUs")
> > > Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
> > > ---
> > >  drivers/gpu/drm/nouveau/dispnv04/arb.c | 3 +++
> > >  1 file changed, 3 insertions(+)
> > >
> > > diff --git a/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > > b/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > > index 1d3542d6006b..2f59b8739fc1 100644
> > > --- a/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > > +++ b/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > > @@ -202,6 +202,9 @@ nv04_update_arb(struct drm_device *dev, int
> > > VClk, int bpp,
> > >         uint32_t cfg1 =3D nvif_rd32(device, NV04_PFB_CFG1);
> > >         struct pci_dev *pdev =3D to_pci_dev(dev->dev);
> > >
> > > +       if (MClk <=3D 0 || NVClk <=3D 0)
> > > +               return;
> > > +
> > >         sim_data.pclk_khz =3D VClk;
> > >         sim_data.mclk_khz =3D MClk;
> > >         sim_data.nvclk_khz =3D NVClk;
> > > --
> > > 2.39.5
> > >
