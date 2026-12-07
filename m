Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6F7606A33B
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 21:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEVQctmJ
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id BF1F110F6D8;
	Mon,  7 Dec 2026 21:28:56 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 2385B40663;
	Mon, 07 Dec 2026 21:28:51 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796678930;
 b=n6TzUXYVONH74g4J5095CsQaias6XJfoPhKX9FO87f21NIFZKvJ8kOkc9O2u0vhQCKEKe
 umMj0m7qsAwmNHaZPmETCNOq8wllPCQF5Zn1wzeszwYLP+wn7fC5BlT7levRY8lAsdJQk6s
 q37eXLezmrP99tG7eyUHQFefmjAaVHGv5FazyOtJ0vSNDv2jhha7cs/4eq4bl6khKEejQg3
 U+zf1tXtfXLXOWBns4AYyFfaWmyzrabph/gg0vrOZcSvxFvuk05jdDCAbFWfiBtPcwS2p4p
 tqW6VDs2Y0lT2a9Gc0Cx9eEysqeC/gTHyNo9af2+DmUf/nsAnzpBCArjq/Yw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796678930; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=hQ5qaVVlUp5wLphtZr5IvkDmJNTyMQlHS6rfJV4rYjQ=;
 b=zSlFtwEBAzAPgr4tyTSWsmIYrPuR/Ws/0+hADnfr+N1AsBqDFedjWSQqG6+v6tGJHco3+
 OglvdnYUzZbxfKB29V2J8emomKYJGAIZfHXsCISA37U3dMk14q4WL9dXlrvgEYPzgBon+ff
 zq5mr3JPgzPDGhtfbYQOul/vyaIFPDbiuiq+2ei92qewvTq5aHz1rU74WYySyco69L+qsmU
 TOaYcwPPMs5KdtNj2qwyBF16BYHucdS3DVwFZ3GfTHtADledGx/GEi4S43tSBeAAtyp1hdJ
 iv6gGUwaEzReO/Cq0BCLOExaPay+tD4SPQH7vVE4eI9OzIMnmPAW0EeTq86w==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 18B5140183
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 21:28:49 +0000 (UTC)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 11D2810F6AE
	for <nouveau@lists.freedesktop.org>; Mon,  7 Dec 2026 21:28:43 +0000 (UTC)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8dfd7870927so1332616b3a.1
        for <nouveau@lists.freedesktop.org>;
 Mon, 07 Dec 2026 13:28:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796678923; cv=none;
        d=google.com; s=arc-20260327;
        b=rH/n+dC0yQyHDt73SuBvYTGExoX9ZBjjFopT+IAVbeQ3MKmL59A9AsfzdkdTeyGpzU
         n/FbfLKrggUjqWZIfc7bzFlmRXkzbpWZD/ez7JII6V31BSk3jlcVM5qNvMDqP9vfr/M8
         1NRux1Wej7a7EZIZcuEhAOGSS0Y6zZyMLoSa1bqRMuLlcJh1EN6VaWJTiROTYVZuuiHV
         sqBviDGM8VSHDRSixXU1E4NEwWk23EXfsQBQXF1QtILULNZ8SwxWSJ6FRqS+Wd8uqD00
         ZMKkwE2GC23YMWXSBeWXZdPL3Ie2iMA2Ah4pp9MuTOdoPka7XsvVE0VTIVkq3upAokeL
         idXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hQ5qaVVlUp5wLphtZr5IvkDmJNTyMQlHS6rfJV4rYjQ=;
        fh=fYcfLBuwvh61feXx93TGUDnAwCtr6YZHudklEL1aEBU=;
        b=sftMQYseU77Vsn5JGq4YIXwY5kZ0bmN9by9JjMMA1SYDRjpiSMAcmS5c5x+5APWeXa
         NaHLv/3G5t9iH+jSvzCH1zuReD4j7cK8C/DHD/BdCNMdMVMmjlf0U3npCxDZa4Y1p/G7
         qBvyX0KzpFzjC3jdY3up92i6Yz1V4jAupmNoLB78XYeHwuyQ2Zf0FPA2C67rrMz80ID8
         NipLpS7BVvxOMqTzL+qP2Oat47vwYC2fTyWXLvloHmVEBsBigA4odna9UlNqYPMedhXL
         s+IQqrwf/jd2ezXpHWyFCVCTmZXf3ejLW/B57L0FXBzY00iloLQRB1b4GI/GNgCqAdDx
         6q3w==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796678923; x=1797283723;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hQ5qaVVlUp5wLphtZr5IvkDmJNTyMQlHS6rfJV4rYjQ=;
        b=qEVQctmJLFQ6CVF8acFADUmzCOOosV1sussKhv/u0owciZzrXnBEYOHg1yK2AjTZBN
         y5QNMLI7UNjj6jk9HkuhCttGHOVdsURmf/N3n+uBgJtkV/Txmx2EeH90HWB9OiPNf3is
         Qyh3zsoFZTdb5l298jP8Xpymly5lo6moquXZgth6m4ZERGj05TNwQL9k6rW29zF8Lmfv
         jFdKx+1pg9jekODYYQPiMejsQ5FrVMpkYbPsvfB+7Lkz05lfRH7kgcB38aDHPg34VMl7
         u3WwwnEJrbZEItnsaVEP96yPDNAO0mrMCTL1HYRT3wOU9Pv4IL2WzK8qDM9b5EW62wg+
         p+Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678923; x=1797283723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hQ5qaVVlUp5wLphtZr5IvkDmJNTyMQlHS6rfJV4rYjQ=;
        b=GhFNVmA5/a5Neh/aAZSP/SKlLGCOQzggrssVXVdNJuMEf68K5CZNhHuUVF15aQOrVV
         nUG9BhPBmxTg7aOdEsEHmja6vZl5U2D2qGpYnRICklgscrqR5ZCvpavSVnVqlCFK93LM
         zc2lDmErmEYytlnZTZA45gSlBSCyq4zuQGdo9VSk7x+Crcs86NDPn4jcdhywTMxBR/UX
         HAXctYEtzgEyZtRHPhMve96lupBGzatgRDnW6o/cZ3bn1n3DPoygnDWB5If9VEMcNR9H
         6WafEb9PCKrDcaflaR4bNehN4g6X+qyV1aNY8UCL+GZWOJsKn45aKMW7yFQjkGcWiHlP
         6h7w==
X-Gm-Message-State: APuU4Z91i1/s8CRwo+okmwOR/YDtWvUFdPoxFze8nFNQhFMIT+1feNZ/
	P2/TmXsvII90qclu8FDlmP1pTkI3/HpVtWby2SbMAKd8FEWjVZGAdHLnwbyw8uprtnLgtBQls4F
	uarlV0LiU7l0qB3VbXadBSeL6OQP17Io=
X-Gm-Gg: AZFdTZcj/OoD3xwlykxpLtw7gxnnAlFq4YxaxnlaO95PT0o1hOUos8EUhv89YZLGiGv
	7WjyAtSGhh0Zm0oBW6T4ExA6PjD6uKjvLDAX+P4o5Ipm2RkE4lPams3+Dk/N54Hh2jPLCB0MyVW
	YZ8VeatLl+XEup4zyARFJzGZwsq+aG0r5QNbTx1sKVnOscqx4+MO2sJmYDthw6D525UWzm6hQPw
	2LAMdVlATq9AQoQ/bjTh67r4B9ckfiJQjPjiP42sip+LL7N0l18RoXSE8pICAymKwipQxnR6CET
	R9yZr7srlRCSnzSr9KcfSb8Cj0Ya4K2vtBw4QF7GPef14mtsPfpvaxcfsGtAAqZviiSVBAlUD3b
	fgpirUEMNy3laTS9maWTqjuYniSxcWnZpyWCGmNpPN3eaxiCv6ujK+mmq3zNGO5QKLWQDrGk=
X-Received: by 2002:a05:6a00:9485:b0:8df:7343:746c with SMTP id
 d2e1a72fcca58-8df734377c6mr7439351b3a.18.1796678922838; Mon, 07 Dec 2026
 13:28:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207185448.18860-1-muniquefeitoz4@gmail.com>
 <20261207195943.6803-1-muniquefeitoz4@gmail.com>
 <20261207195943.6803-2-muniquefeitoz4@gmail.com>
 <d1afe795a97ae88bdb5c14ec7a44d28ece6acce9.camel@maintainer.cc>
In-Reply-To: <d1afe795a97ae88bdb5c14ec7a44d28ece6acce9.camel@maintainer.cc>
From: Munique Feitoza <muniquefeitoz4@gmail.com>
Date: Mon, 7 Dec 2026 18:28:30 -0300
X-Gm-Features: Aa3M54oHuCWpKZkOE7r7XXp8Qi5g3sukVqmxwwjp0Z47Zf3LOr9Ce7UaPlNiO-I
Message-ID: 
 <CANA1Db=5xA5WLhapzUfTi2jNe0ZQuW9mSqzAREUbfaRFMfEzrA@mail.gmail.com>
Subject: Re: [PATCH v14 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method
 for head timing readback
To: Lyude Paul <lyude.paul@maintainer.cc>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Message-ID-Hash: 6J52V4FMHO5CO57FLFNUMAGMNCR66FLZ
X-Message-ID-Hash: 6J52V4FMHO5CO57FLFNUMAGMNCR66FLZ
X-MailFrom: muniquefeitoz4@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Danilo Krummrich <dakr@kernel.org>, Simona Vetter <simona@ffwll.ch>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/6J52V4FMHO5CO57FLFNUMAGMNCR66FLZ/>
Archived-At: 
 <https://lore.freedesktop.org/CANA1Db=5xA5WLhapzUfTi2jNe0ZQuW9mSqzAREUbfaRFMfEzrA@mail.gmail.com/>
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

Hi Lyude,

I want to be completely honest with you. Yes, I used an LLM to help me
write and iterate on these patches. My English is not very good, and I
leaned on it to try to fix a real bug I hit on my own machine:

  nouveau 0000:01:00.0: [drm] *ERROR* crtc 62: Can't calculate
constants, dotclock =3D 0!
  (followed by the
drm_crtc_vblank_helper_get_vblank_timestamp_internal warning on boot)

The only real hardware I have and tested on is my desktop GPU, an NVIDIA
GF108 (Fermi) connected over HDMI (HDMI-A-1 / HDMI-A-2). I do not have DP,
DP MST, LVDS, or Turing+ / GSP-RM hardware to test on.

The patches became huge because every time sashiko-bot flagged issues in
other GPU generations and paths outside what I can actually test, I kept
trying to patch those areas too, which ended up generating way too much
noise on the list.

I sincerely apologize for not using a proper separate cover letter thread,
for the size of the patches, and for disrupting your workflow with so many
revisions. I will stop sending updates for this series so I don't keep
cluttering the mailing list.

Sorry for the trouble, and thank you for your time.

Munique

On Mon, Dec 7, 2026 at 6:22=E2=80=AFPM Lyude Paul <lyude.paul@maintainer.cc=
> wrote:
>
> - Please use a cover letter in the future
> - These patches are huge.
> - How was this written? Was an LLM used here?
> - What kind of testing have you (please, without asking an LLM) done on
> real hardware?
> - What kind of setups have you actually tested this on (e.g. with DP,
> HDMI, DP MST, etc.?
>
> On Mon, 2026-12-07 at 16:59 -0300, Munique Feitoza wrote:
> > Add NVIF_HEAD_V0_STATE and nvif_head_state() to expose the hardware
> > head
> > timings and pixel clock already read by nvkm_head_func.state() to the
> > DRM client layer, together with the scanout structure (interlaced or
> > progressive), the sync polarities and the output pixel depth.
> >
> > To make the readout usable without regressing runtime paths:
> > - split out a lightweight nvkm_head_func.timing() callback for
> >   nvkm_uhead_mthd_scanoutpos() so vblank hardirq only performs the
> >   existing raster timing BAR0 reads without extra clock/OR reads or
> >   64-bit divisions;
> > - widen nvkm_head_state.hz to 64 bits for Blackwell's 35-bit pixel
> >   clock, read the upper bits and ADJ1000DIV1001 in
> > gb202_head_state(),
> >   and use div_u64() on it in nv50.c so 32-bit builds still link;
> > - apply ADJ1000DIV1001 only to custom pixel clocks in nv50, gf119 and
> >   gv100 head state, computing the clock and depth_valid in local
> >   variables before single stores so concurrent readers cannot race;
> > - decode the pixel clock MODE field (CLK_25/CLK_28/CLK_CUSTOM) on
> > nv50
> >   and gf119, reporting 0 Hz for a head without a raster so that
> >   nv50_disp_super_2_1() keeps skipping PLL programming for it;
> > - read the interlaced state on all chips, and all valid PIXEL_DEPTH
> >   encodings and sync polarities on gf119 and later;
> > - expose sync polarities, pixel depth (with depth_valid so BPP_24_422
> >   and BPP_18_444NP are not confused with DEFAULT or 4:4:4), GSP-RM
> >   status, and a peek mode via nvif_outp_inherit_*() so callers can
> >   validate head/OR state before acquiring the IOR;
> > - guard nv50_disp_super_2_2_dp() against zero dp.nr/dp.bw and update
> >   ior->tmds.high_speed for single-link SCDC-capable TMDS outputs in
> >   nv50_disp_super_2_2() so Supervisor 2 handles inherited modes;
> > - drop the spurious WARN_ON(1) on valid PIXEL_DEPTH encodings that
> > can
> >   be seen when reading back firmware state.
> >
> > Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
> > ---
> >  drivers/gpu/drm/nouveau/dispnv50/disp.c       | 13 ++-
> >  drivers/gpu/drm/nouveau/include/nvif/head.h   | 19 +++++
> >  drivers/gpu/drm/nouveau/include/nvif/if0012.h |  7 ++
> >  drivers/gpu/drm/nouveau/include/nvif/if0013.h | 23 ++++++
> >  drivers/gpu/drm/nouveau/include/nvif/outp.h   | 22 +++++-
> >  drivers/gpu/drm/nouveau/nvif/head.c           | 30 +++++++
> >  drivers/gpu/drm/nouveau/nvif/outp.c           | 39 ++++++---
> >  .../gpu/drm/nouveau/nvkm/engine/disp/g94.c    | 11 +++
> >  .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  | 44 +++++++----
> >  .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  | 41 +++++++---
> >  .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  | 40 +++++++---
> >  .../gpu/drm/nouveau/nvkm/engine/disp/head.h   | 63 ++++++++++++++-
> >  .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |  5 ++
> >  .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   | 79 ++++++++++++++++-
> > --
> >  .../gpu/drm/nouveau/nvkm/engine/disp/outp.c   |  4 +-
> >  .../gpu/drm/nouveau/nvkm/engine/disp/outp.h   |  4 +-
> >  .../gpu/drm/nouveau/nvkm/engine/disp/tu102.c  |  1 +
> >  .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  | 36 ++++++++-
> >  .../gpu/drm/nouveau/nvkm/engine/disp/uoutp.c  | 18 ++++-
> >  .../nouveau/nvkm/subdev/gsp/rm/r535/disp.c    |  5 +-
> >  20 files changed, 422 insertions(+), 82 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> > b/drivers/gpu/drm/nouveau/dispnv50/disp.c
> > index e91130f93db670..5a8dbd5c73317b 100644
> > --- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> > +++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
> > @@ -2695,22 +2695,27 @@ nv50_display_read_hw_or_state(struct
> > drm_device *dev, struct nv50_disp *disp,
> >       struct nv50_head_atom *armh;
> >       const u32 encoder_mask =3D drm_encoder_mask(&outp->base.base);
> >       bool found_conn =3D false, found_head =3D false;
> > +     struct nvif_outp_inherit_info info;
> >       u8 proto;
> >       int head_idx;
> >       int ret;
> >
> >       switch (outp->dcb->type) {
> >       case DCB_OUTPUT_TMDS:
> > -             ret =3D nvif_outp_inherit_tmds(&outp->outp, &proto);
> > +             ret =3D nvif_outp_inherit_tmds(&outp->outp, false,
> > &info);
> > +             proto =3D info.proto;
> >               break;
> >       case DCB_OUTPUT_DP:
> > -             ret =3D nvif_outp_inherit_dp(&outp->outp, &proto);
> > +             ret =3D nvif_outp_inherit_dp(&outp->outp, false,
> > &info);
> > +             proto =3D info.proto;
> >               break;
> >       case DCB_OUTPUT_LVDS:
> > -             ret =3D nvif_outp_inherit_lvds(&outp->outp, &proto);
> > +             ret =3D nvif_outp_inherit_lvds(&outp->outp, false,
> > &info);
> > +             proto =3D info.proto;
> >               break;
> >       case DCB_OUTPUT_ANALOG:
> > -             ret =3D nvif_outp_inherit_rgb_crt(&outp->outp,
> > &proto);
> > +             ret =3D nvif_outp_inherit_rgb_crt(&outp->outp, false,
> > &info);
> > +             proto =3D info.proto;
> >               break;
> >       default:
> >               drm_dbg_kms(dev, "Readback for %s not implemented
> > yet, skipping\n",
> > diff --git a/drivers/gpu/drm/nouveau/include/nvif/head.h
> > b/drivers/gpu/drm/nouveau/include/nvif/head.h
> > index 3ec36999e9560d..5f0ce740b88644 100644
> > --- a/drivers/gpu/drm/nouveau/include/nvif/head.h
> > +++ b/drivers/gpu/drm/nouveau/include/nvif/head.h
> > @@ -18,6 +18,25 @@ nvif_head_id(struct nvif_head *head)
> >       return head->object.handle;
> >  }
> >
> > +struct nvif_head_state {
> > +     u64 hz;
> > +     u16 htotal;
> > +     u16 hsynce;
> > +     u16 hblanke;
> > +     u16 hblanks;
> > +     u16 vtotal;
> > +     u16 vsynce;
> > +     u16 vblanke;
> > +     u16 vblanks;
> > +     bool interlaced;
> > +     bool sync_valid;
> > +     bool nhsync;
> > +     bool nvsync;
> > +     u8 depth;
> > +     bool depth_valid;
> > +};
> > +
> > +int nvif_head_state(struct nvif_head *head, struct nvif_head_state
> > *state);
> >  int nvif_head_vblank_event_ctor(struct nvif_head *, const char
> > *name, nvif_event_func, bool wait,
> >                               struct nvif_event *);
> >  #endif
> > diff --git a/drivers/gpu/drm/nouveau/include/nvif/if0012.h
> > b/drivers/gpu/drm/nouveau/include/nvif/if0012.h
> > index bde9bfae8d11f4..3c4b32af160ed0 100644
> > --- a/drivers/gpu/drm/nouveau/include/nvif/if0012.h
> > +++ b/drivers/gpu/drm/nouveau/include/nvif/if0012.h
> > @@ -129,6 +129,13 @@ union nvif_outp_inherit_args {
> >               __u8 or;
> >               __u8 link;
> >               __u8 head;
> > +             __u8 peek;
> > +             __u8 sync_valid;
> > +             __u8 nhsync;
> > +             __u8 nvsync;
> > +             __u8 depth;
> > +             __u8 depth_valid;
> > +             __u8 gsp;
> >               union {
> >                       struct {
> >                               // TODO: Figure out padding, and
> > whether we even want this field
> > diff --git a/drivers/gpu/drm/nouveau/include/nvif/if0013.h
> > b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
> > index 6756c7467ae4ef..7f6c319b388189 100644
> > --- a/drivers/gpu/drm/nouveau/include/nvif/if0013.h
> > +++ b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
> > @@ -16,6 +16,7 @@ union nvif_head_event_args {
> >  };
> >
> >  #define NVIF_HEAD_V0_SCANOUTPOS 0x00
> > +#define NVIF_HEAD_V0_STATE      0x01
> >
> >  union nvif_head_scanoutpos_args {
> >       struct nvif_head_scanoutpos_v0 {
> > @@ -32,4 +33,26 @@ union nvif_head_scanoutpos_args {
> >               __u16 hline;
> >       } v0;
> >  };
> > +
> > +union nvif_head_state_args {
> > +     struct nvif_head_state_v0 {
> > +             __u8  version;
> > +             __u8  interlaced;
> > +             __u8  sync_valid;
> > +             __u8  nhsync;
> > +             __u8  nvsync;
> > +             __u8  depth;
> > +             __u8  depth_valid;
> > +             __u8  pad07;
> > +             __u64 hz;
> > +             __u16 htotal;
> > +             __u16 hsynce;
> > +             __u16 hblanke;
> > +             __u16 hblanks;
> > +             __u16 vtotal;
> > +             __u16 vsynce;
> > +             __u16 vblanke;
> > +             __u16 vblanks;
> > +     } v0;
> > +};
> >  #endif
> > diff --git a/drivers/gpu/drm/nouveau/include/nvif/outp.h
> > b/drivers/gpu/drm/nouveau/include/nvif/outp.h
> > index bc122a5ba7df78..5ebd4548f43224 100644
> > --- a/drivers/gpu/drm/nouveau/include/nvif/outp.h
> > +++ b/drivers/gpu/drm/nouveau/include/nvif/outp.h
> > @@ -71,10 +71,24 @@ int nvif_outp_load_detect(struct nvif_outp *, u32
> > loadval);
> >  int nvif_outp_acquire_dac(struct nvif_outp *);
> >  int nvif_outp_acquire_sor(struct nvif_outp *, bool hda);
> >  int nvif_outp_acquire_pior(struct nvif_outp *);
> > -int nvif_outp_inherit_rgb_crt(struct nvif_outp *outp, u8
> > *proto_out);
> > -int nvif_outp_inherit_lvds(struct nvif_outp *outp, u8 *proto_out);
> > -int nvif_outp_inherit_tmds(struct nvif_outp *outp, u8 *proto_out);
> > -int nvif_outp_inherit_dp(struct nvif_outp *outp, u8 *proto_out);
> > +struct nvif_outp_inherit_info {
> > +     u8 proto;
> > +     bool sync_valid;
> > +     bool nhsync;
> > +     bool nvsync;
> > +     u8 depth;
> > +     bool depth_valid;
> > +     bool gsp;
> > +};
> > +
> > +int nvif_outp_inherit_rgb_crt(struct nvif_outp *outp, bool peek,
> > +                           struct nvif_outp_inherit_info *info);
> > +int nvif_outp_inherit_lvds(struct nvif_outp *outp, bool peek,
> > +                        struct nvif_outp_inherit_info *info);
> > +int nvif_outp_inherit_tmds(struct nvif_outp *outp, bool peek,
> > +                        struct nvif_outp_inherit_info *info);
> > +int nvif_outp_inherit_dp(struct nvif_outp *outp, bool peek,
> > +                      struct nvif_outp_inherit_info *info);
> >
> >  void nvif_outp_release(struct nvif_outp *);
> >
> > diff --git a/drivers/gpu/drm/nouveau/nvif/head.c
> > b/drivers/gpu/drm/nouveau/nvif/head.c
> > index f00e01d232db43..c2b4ca699a2eaf 100644
> > --- a/drivers/gpu/drm/nouveau/nvif/head.c
> > +++ b/drivers/gpu/drm/nouveau/nvif/head.c
> > @@ -26,6 +26,36 @@
> >  #include <nvif/class.h>
> >  #include <nvif/if0013.h>
> >
> > +int
> > +nvif_head_state(struct nvif_head *head, struct nvif_head_state
> > *state)
> > +{
> > +     struct nvif_head_state_v0 args;
> > +     int ret;
> > +
> > +     args.version =3D 0;
> > +
> > +     ret =3D nvif_object_mthd(&head->object, NVIF_HEAD_V0_STATE,
> > &args, sizeof(args));
> > +     if (ret)
> > +             return ret;
> > +
> > +     state->hz      =3D args.hz;
> > +     state->htotal  =3D args.htotal;
> > +     state->hsynce  =3D args.hsynce;
> > +     state->hblanke =3D args.hblanke;
> > +     state->hblanks =3D args.hblanks;
> > +     state->vtotal  =3D args.vtotal;
> > +     state->vsynce  =3D args.vsynce;
> > +     state->vblanke =3D args.vblanke;
> > +     state->vblanks =3D args.vblanks;
> > +     state->interlaced =3D args.interlaced;
> > +     state->sync_valid =3D args.sync_valid;
> > +     state->nhsync =3D args.nhsync;
> > +     state->nvsync =3D args.nvsync;
> > +     state->depth =3D args.depth;
> > +     state->depth_valid =3D args.depth_valid;
> > +     return 0;
> > +}
> > +
> >  int
> >  nvif_head_vblank_event_ctor(struct nvif_head *head, const char
> > *name, nvif_event_func func,
> >                           bool wait, struct nvif_event *event)
> > diff --git a/drivers/gpu/drm/nouveau/nvif/outp.c
> > b/drivers/gpu/drm/nouveau/nvif/outp.c
> > index 8cf4775a0a1eb5..8676bfae104382 100644
> > --- a/drivers/gpu/drm/nouveau/nvif/outp.c
> > +++ b/drivers/gpu/drm/nouveau/nvif/outp.c
> > @@ -352,54 +352,66 @@ nvif_outp_acquire_dac(struct nvif_outp *outp)
> >
> >  static int
> >  nvif_outp_inherit(struct nvif_outp *outp,
> > -               u8 proto,
> > +               u8 proto, bool peek,
> >                 struct nvif_outp_inherit_v0 *args,
> > -               u8 *proto_out)
> > +               struct nvif_outp_inherit_info *info)
> >  {
> >       int ret;
> >
> >       args->version =3D 0;
> >       args->proto =3D proto;
> > +     args->peek =3D peek;
> >
> >       ret =3D nvif_mthd(&outp->object, NVIF_OUTP_V0_INHERIT, args,
> > sizeof(*args));
> >       if (ret)
> >               return ret;
> >
> > -     outp->or.id =3D args->or;
> > -     outp->or.link =3D args->link;
> > -     *proto_out =3D args->proto;
> > +     if (!peek) {
> > +             outp->or.id =3D args->or;
> > +             outp->or.link =3D args->link;
> > +     }
> > +     info->proto =3D args->proto;
> > +     info->sync_valid =3D args->sync_valid;
> > +     info->nhsync =3D args->nhsync;
> > +     info->nvsync =3D args->nvsync;
> > +     info->depth =3D args->depth;
> > +     info->depth_valid =3D args->depth_valid;
> > +     info->gsp =3D args->gsp;
> >       return 0;
> >  }
> >
> >  int
> > -nvif_outp_inherit_lvds(struct nvif_outp *outp, u8 *proto_out)
> > +nvif_outp_inherit_lvds(struct nvif_outp *outp, bool peek,
> > +                    struct nvif_outp_inherit_info *info)
> >  {
> >       struct nvif_outp_inherit_v0 args;
> >       int ret;
> >
> > -     ret =3D nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_LVDS,
> > &args, proto_out);
> > +     ret =3D nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_LVDS,
> > peek, &args, info);
> >       NVIF_ERRON(ret && ret !=3D -ENODEV, &outp->object, "[INHERIT
> > proto:LVDS] ret:%d", ret);
> >       return ret ?: args.head;
> >  }
> >
> >  int
> > -nvif_outp_inherit_tmds(struct nvif_outp *outp, u8 *proto_out)
> > +nvif_outp_inherit_tmds(struct nvif_outp *outp, bool peek,
> > +                    struct nvif_outp_inherit_info *info)
> >  {
> >       struct nvif_outp_inherit_v0 args;
> >       int ret;
> >
> > -     ret =3D nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_TMDS,
> > &args, proto_out);
> > +     ret =3D nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_TMDS,
> > peek, &args, info);
> >       NVIF_ERRON(ret && ret !=3D -ENODEV, &outp->object, "[INHERIT
> > proto:TMDS] ret:%d", ret);
> >       return ret ?: args.head;
> >  }
> >
> >  int
> > -nvif_outp_inherit_dp(struct nvif_outp *outp, u8 *proto_out)
> > +nvif_outp_inherit_dp(struct nvif_outp *outp, bool peek,
> > +                  struct nvif_outp_inherit_info *info)
> >  {
> >       struct nvif_outp_inherit_v0 args;
> >       int ret;
> >
> > -     ret =3D nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_DP,
> > &args, proto_out);
> > +     ret =3D nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_DP, peek,
> > &args, info);
> >       NVIF_ERRON(ret && ret !=3D -ENODEV, &outp->object, "[INHERIT
> > proto:DP] ret:%d", ret);
> >
> >       // TODO: Get current link info
> > @@ -408,12 +420,13 @@ nvif_outp_inherit_dp(struct nvif_outp *outp, u8
> > *proto_out)
> >  }
> >
> >  int
> > -nvif_outp_inherit_rgb_crt(struct nvif_outp *outp, u8 *proto_out)
> > +nvif_outp_inherit_rgb_crt(struct nvif_outp *outp, bool peek,
> > +                       struct nvif_outp_inherit_info *info)
> >  {
> >       struct nvif_outp_inherit_v0 args;
> >       int ret;
> >
> > -     ret =3D nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_RGB_CRT,
> > &args, proto_out);
> > +     ret =3D nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_RGB_CRT,
> > peek, &args, info);
> >       NVIF_ERRON(ret && ret !=3D -ENODEV, &outp->object, "[INHERIT
> > proto:RGB_CRT] ret:%d", ret);
> >       return ret ?: args.head;
> >  }
> > diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/g94.c
> > b/drivers/gpu/drm/nouveau/nvkm/engine/disp/g94.c
> > index 843a2661ce9d8e..37043a7f8d787f 100644
> > --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/g94.c
> > +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/g94.c
> > @@ -285,6 +285,17 @@ g94_sor_state(struct nvkm_ior *sor, struct
> > nvkm_ior_state *state)
> >       }
> >
> >       state->head =3D ctrl & 0x00000003;
> > +     state->sync_valid =3D true;
> > +     state->nhsync =3D !!(ctrl & BIT(12));
> > +     state->nvsync =3D !!(ctrl & BIT(13));
> > +     {
> > +             u8 depth;
> > +             bool valid;
> > +
> > +             nvkm_ior_state_depth(ctrl, &depth, &valid);
> > +             state->depth =3D depth;
> > +             state->depth_valid =3D valid;
> > +     }
> >       nv50_pior_depth(sor, state, ctrl);
> >  }
> >
> > diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
> > b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
> > index d0360610f9fad3..cba954b799d93c 100644
> > --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
> > +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
> > @@ -88,7 +88,7 @@ gb202_sor_hdmi_gcp(struct nvkm_ior *sor, int head,
> > bool enable)
> >   * heads 0x800 apart (see NVCA7D_HEAD_SET_*(a) in clca7d.h).
> >   */
> >  static void
> > -gb202_head_state(struct nvkm_head *head, struct nvkm_head_state
> > *state)
> > +gb202_head_timing(struct nvkm_head *head, struct nvkm_head_state
> > *state)
> >  {
> >       struct nvkm_device *device =3D head->disp-
> > >engine.subdev.device;
> >       const u32 hoff =3D (state =3D=3D &head->arm) * 0x8000 + head->id =
*
> > 0x800;
> > @@ -106,21 +106,36 @@ gb202_head_state(struct nvkm_head *head, struct
> > nvkm_head_state *state)
> >       data =3D nvkm_rd32(device, 0x682070 + hoff);
> >       state->vblanks =3D (data & 0xffff0000) >> 16;
> >       state->hblanks =3D (data & 0x0000ffff);
> > -     /* Bit 31 is ADJ1000DIV1001, not a HERTZ bit. We don't have
> > enough bits
> > -      * to add the full clock in hz on Blackwell (35 bits), but
> > state->hz
> > -      * is unused and obsolete under GSP so this is fine.
> > -      */
> > -     state->hz =3D nvkm_rd32(device, 0x68200c + hoff) & 0x7fffffff;
> > +}
> > +
> > +static void
> > +gb202_head_state(struct nvkm_head *head, struct nvkm_head_state
> > *state)
> > +{
> > +     struct nvkm_device *device =3D head->disp-
> > >engine.subdev.device;
> > +     const u32 hoff =3D (state =3D=3D &head->arm) * 0x8000 + head->id =
*
> > 0x800;
> > +     u32 data, lo, hi;
> > +     u64 hz;
> > +
> > +     gb202_head_timing(head, state);
> > +     state->interlaced =3D (nvkm_rd32(device, 0x682008 + hoff) &
> > 0x3) =3D=3D 1;
> > +     lo =3D nvkm_rd32(device, 0x68200c + hoff);
> > +     hi =3D nvkm_rd32(device, 0x6820c0 + hoff);
> > +     hz =3D (u64)(hi & 0xf) << 31 | (lo & 0x7fffffff);
> > +     if (lo & BIT(31))
> > +             hz =3D DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
> > +     state->hz =3D hz;
> >
> >       data =3D nvkm_rd32(device, 0x682004 + hoff);
> > -     switch ((data & 0x000000f0) >> 4) {
> > -     case 5: state->or.depth =3D 30; break;
> > -     case 4: state->or.depth =3D 24; break;
> > -     case 1: state->or.depth =3D 18; break;
> > -     default:
> > -             state->or.depth =3D 18;
> > -             WARN_ON(1);
> > -             break;
> > +     state->or.sync_valid =3D true;
> > +     state->or.nhsync =3D !!(data & 0x00000004);
> > +     state->or.nvsync =3D !!(data & 0x00000008);
> > +     {
> > +             u32 enc =3D (data & 0x000000f0) >> 4;
> > +             u8 depth =3D enc <=3D 8 ? nvkm_disp_pixel_depth(enc + 1)
> > :
> > +                        enc =3D=3D 9 ? 16 : enc =3D=3D 10 ? 18 : 0;
> > +
> > +             state->or.depth =3D (enc =3D=3D 3 || enc =3D=3D 10) ? 0 :
> > depth;
> > +             state->or.depth_valid =3D true;
> >       }
> >  }
> >
> > @@ -160,6 +175,7 @@ gb202_disp_intr(struct nvkm_inth *inth)
> >
> >  static const struct nvkm_head_func
> >  gb202_gsp_head =3D {
> > +     .timing =3D gb202_head_timing,
> >       .state =3D gb202_head_state,
> >       .rgpos =3D gv100_head_rgpos,
> >       .vblank_get =3D gb202_head_vblank_get,
> > diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
> > b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
> > index 83a1323600ae78..54dfa453f0ae40 100644
> > --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
> > +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
> > @@ -420,7 +420,7 @@ gf119_head_rgclk(struct nvkm_head *head, int div)
> >  }
> >
> >  static void
> > -gf119_head_state(struct nvkm_head *head, struct nvkm_head_state
> > *state)
> > +gf119_head_timing(struct nvkm_head *head, struct nvkm_head_state
> > *state)
> >  {
> >       struct nvkm_device *device =3D head->disp-
> > >engine.subdev.device;
> >       const u32 hoff =3D (state =3D=3D &head->asy) * 0x20000 + head->id
> > * 0x300;
> > @@ -438,23 +438,42 @@ gf119_head_state(struct nvkm_head *head, struct
> > nvkm_head_state *state)
> >       data =3D nvkm_rd32(device, 0x640420 + hoff);
> >       state->vblanks =3D (data & 0xffff0000) >> 16;
> >       state->hblanks =3D (data & 0x0000ffff);
> > -     state->hz =3D nvkm_rd32(device, 0x640450 + hoff);
> > +}
> > +
> > +static void
> > +gf119_head_state(struct nvkm_head *head, struct nvkm_head_state
> > *state)
> > +{
> > +     struct nvkm_device *device =3D head->disp-
> > >engine.subdev.device;
> > +     const u32 hoff =3D (state =3D=3D &head->asy) * 0x20000 + head->id
> > * 0x300;
> > +     u32 data, mode;
> > +     u64 hz;
> > +
> > +     gf119_head_timing(head, state);
> > +     state->interlaced =3D (nvkm_rd32(device, 0x640408 + hoff) &
> > 0x1) =3D=3D 1;
> > +     data =3D nvkm_rd32(device, 0x640454 + hoff);
> > +     mode =3D (data & 0x00300000) >> 20;
> > +     data =3D nvkm_rd32(device, 0x640450 + hoff);
> > +     hz =3D data & 0x7fffffff;
> > +     if (data & BIT(31))
> > +             hz =3D DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
> > +     state->hz =3D nvkm_head_clk_hz(state, mode, hz);
> >
> >       data =3D nvkm_rd32(device, 0x640404 + hoff);
> > -     switch ((data & 0x000003c0) >> 6) {
> > -     case 6: state->or.depth =3D 30; break;
> > -     case 5: state->or.depth =3D 24; break;
> > -     case 2: state->or.depth =3D 18; break;
> > -     case 0: state->or.depth =3D 18; break; /*XXX: "default" */
> > -     default:
> > -             state->or.depth =3D 18;
> > -             WARN_ON(1);
> > -             break;
> > +     state->or.sync_valid =3D true;
> > +     state->or.nhsync =3D !!(data & 0x00000008);
> > +     state->or.nvsync =3D !!(data & 0x00000010);
> > +     {
> > +             u32 enc =3D (data & 0x000003c0) >> 6;
> > +             u8 depth =3D nvkm_disp_pixel_depth(enc);
> > +
> > +             state->or.depth =3D enc =3D=3D 0 ? 18 : (enc =3D=3D 4 ? 0=
 :
> > depth);
> > +             state->or.depth_valid =3D enc !=3D 0;
> >       }
> >  }
> >
> >  static const struct nvkm_head_func
> >  gf119_head =3D {
> > +     .timing =3D gf119_head_timing,
> >       .state =3D gf119_head_state,
> >       .rgpos =3D nv50_head_rgpos,
> >       .rgclk =3D gf119_head_rgclk,
> > diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
> > b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
> > index 0608266188d3ea..023d5fa459559a 100644
> > --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
> > +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
> > @@ -264,7 +264,7 @@ gv100_head_rgpos(struct nvkm_head *head, u16
> > *hline, u16 *vline)
> >  }
> >
> >  void
> > -gv100_head_state(struct nvkm_head *head, struct nvkm_head_state
> > *state)
> > +gv100_head_timing(struct nvkm_head *head, struct nvkm_head_state
> > *state)
> >  {
> >       struct nvkm_device *device =3D head->disp-
> > >engine.subdev.device;
> >       const u32 hoff =3D (state =3D=3D &head->arm) * 0x8000 + head->id =
*
> > 0x400;
> > @@ -282,22 +282,42 @@ gv100_head_state(struct nvkm_head *head, struct
> > nvkm_head_state *state)
> >       data =3D nvkm_rd32(device, 0x682070 + hoff);
> >       state->vblanks =3D (data & 0xffff0000) >> 16;
> >       state->hblanks =3D (data & 0x0000ffff);
> > -     state->hz =3D nvkm_rd32(device, 0x68200c + hoff);
> > +}
> > +
> > +void
> > +gv100_head_state(struct nvkm_head *head, struct nvkm_head_state
> > *state)
> > +{
> > +     struct nvkm_device *device =3D head->disp-
> > >engine.subdev.device;
> > +     const u32 hoff =3D (state =3D=3D &head->arm) * 0x8000 + head->id =
*
> > 0x400;
> > +     u32 data;
> > +
> > +     gv100_head_timing(head, state);
> > +     state->interlaced =3D (nvkm_rd32(device, 0x682008 + hoff) &
> > 0x3) =3D=3D 1;
> > +     data =3D nvkm_rd32(device, 0x68200c + hoff);
> > +     {
> > +             u64 hz =3D data & 0x7fffffff;
> > +
> > +             if (data & BIT(31))
> > +                     hz =3D DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
> > +             state->hz =3D hz;
> > +     }
> >
> >       data =3D nvkm_rd32(device, 0x682004 + hoff);
> > -     switch ((data & 0x000000f0) >> 4) {
> > -     case 5: state->or.depth =3D 30; break;
> > -     case 4: state->or.depth =3D 24; break;
> > -     case 1: state->or.depth =3D 18; break;
> > -     default:
> > -             state->or.depth =3D 18;
> > -             WARN_ON(1);
> > -             break;
> > +     state->or.sync_valid =3D true;
> > +     state->or.nhsync =3D !!(data & 0x00000004);
> > +     state->or.nvsync =3D !!(data & 0x00000008);
> > +     {
> > +             u32 enc =3D (data & 0x000000f0) >> 4;
> > +             u8 depth =3D enc <=3D 8 ? nvkm_disp_pixel_depth(enc + 1)
> > : 0;
> > +
> > +             state->or.depth =3D enc =3D=3D 3 ? 0 : depth;
> > +             state->or.depth_valid =3D true;
> >       }
> >  }
> >
> >  static const struct nvkm_head_func
> >  gv100_head =3D {
> > +     .timing =3D gv100_head_timing,
> >       .state =3D gv100_head_state,
> >       .rgpos =3D gv100_head_rgpos,
> >       .rgclk =3D gf119_head_rgclk,
> > diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
> > b/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
> > index 5976498da90947..a846931e5436da 100644
> > --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
> > +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
> > @@ -20,11 +20,18 @@ struct nvkm_head {
> >               u16 vsynce;
> >               u16 vblanke;
> >               u16 vblanks;
> > -             u32 hz;
> > +             u64 hz;
> > +             bool interlaced;
> >
> > -             /* Prior to GF119, these are set by the OR. */
> > +             /* Prior to GF119, these are set by the OR and are
> > not read
> > +              * back by head->func->state(); they are left
> > zeroed.
> > +              */
> >               struct {
> >                       u8 depth;
> > +                     bool depth_valid;
> > +                     bool sync_valid;
> > +                     bool nhsync;
> > +                     bool nvsync;
> >               } or;
> >       } arm, asy;
> >
> > @@ -36,6 +43,7 @@ void nvkm_head_del(struct nvkm_head **);
> >  struct nvkm_head *nvkm_head_find(struct nvkm_disp *, int id);
> >
> >  struct nvkm_head_func {
> > +     void (*timing)(struct nvkm_head *head, struct
> > nvkm_head_state *state);
> >       void (*state)(struct nvkm_head *, struct nvkm_head_state *);
> >       void (*rgpos)(struct nvkm_head *, u16 *hline, u16 *vline);
> >       void (*rgclk)(struct nvkm_head *, int div);
> > @@ -43,6 +51,56 @@ struct nvkm_head_func {
> >       void (*vblank_put)(struct nvkm_head *);
> >  };
> >
> > +/* The pixel clock MODE field selects CLK_25 (0), CLK_28 (1) or
> > CLK_CUSTOM (2).
> > + * The fixed VGA presets make the FREQUENCY field meaningless.  A
> > head without
> > + * a raster (htotal or vtotal of zero) is inactive, so report 0 Hz
> > for it
> > + * rather than a preset, as nv50_disp_super_2_1() relies on that.
> > + * Must be called after htotal and vtotal have been read into
> > @state.
> > + * @custom_hz is the decoded FREQUENCY field, used for CLK_CUSTOM.
> > + */
> > +static inline u64
> > +nvkm_head_clk_hz(const struct nvkm_head_state *state, u32 mode, u64
> > custom_hz)
> > +{
> > +     const bool active =3D state->htotal && state->vtotal;
> > +
> > +     switch (mode) {
> > +     case 0:
> > +             return active ? 25175000 : 0;
> > +     case 1:
> > +             return active ? 28322000 : 0;
> > +     default:
> > +             return custom_hz;
> > +     }
> > +}
> > +
> > +static inline u8
> > +nvkm_disp_pixel_depth(u32 enc)
> > +{
> > +     static const u8 depths[] =3D {
> > +             [1] =3D 16,
> > +             [2] =3D 18,
> > +             [3] =3D 20,
> > +             [4] =3D 24,
> > +             [5] =3D 24,
> > +             [6] =3D 30,
> > +             [7] =3D 32,
> > +             [8] =3D 36,
> > +             [9] =3D 48,
> > +     };
> > +
> > +     return enc < ARRAY_SIZE(depths) ? depths[enc] : 0;
> > +}
> > +
> > +static inline void
> > +nvkm_ior_state_depth(u32 ctrl, u8 *depth_out, bool *valid_out)
> > +{
> > +     u32 enc =3D (ctrl & 0x000f0000) >> 16;
> > +     u8 depth =3D nvkm_disp_pixel_depth(enc);
> > +
> > +     *depth_out =3D enc =3D=3D 4 ? 0 : depth;
> > +     *valid_out =3D !!depth || enc > 9;
> > +}
> > +
> >  int nv50_head_cnt(struct nvkm_disp *, unsigned long *);
> >  int nv50_head_new(struct nvkm_disp *, int id);
> >  void nv50_head_rgpos(struct nvkm_head *, u16 *, u16 *);
> > @@ -53,6 +111,7 @@ void gf119_head_rgclk(struct nvkm_head *, int);
> >
> >  int gv100_head_cnt(struct nvkm_disp *, unsigned long *);
> >  int gv100_head_new(struct nvkm_disp *, int id);
> > +void gv100_head_timing(struct nvkm_head *head, struct
> > nvkm_head_state *state);
> >  void gv100_head_state(struct nvkm_head *head, struct nvkm_head_state
> > *state);
> >  void gv100_head_rgpos(struct nvkm_head *head, u16 *hline, u16
> > *vline);
> >
> > diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
> > b/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
> > index 5d682a774f2dd3..300c29e1568b0b 100644
> > --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
> > +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
> > @@ -33,6 +33,11 @@ struct nvkm_ior {
> >               } proto:3;
> >               unsigned link:2;
> >               unsigned head:8;
> > +             bool sync_valid:1;
> > +             bool nhsync:1;
> > +             bool nvsync:1;
> > +             bool depth_valid:1;
> > +             u8 depth;
> >       } arm, asy;
> >
> >       /* Armed DP state. */
> > diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
> > b/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
> > index 03a5f88a4b993c..9ab707c9979c9a 100644
> > --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
> > +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
> > @@ -101,15 +101,15 @@ nv50_pior_depth(struct nvkm_ior *ior, struct
> > nvkm_ior_state *state, u32 ctrl)
> >
> >               if (!WARN_ON(!head)) {
> >                       struct nvkm_head_state *state =3D &head->asy;
> > -                     switch ((ctrl & 0x000f0000) >> 16) {
> > -                     case 6: state->or.depth =3D 30; break;
> > -                     case 5: state->or.depth =3D 24; break;
> > -                     case 2: state->or.depth =3D 18; break;
> > -                     case 0: state->or.depth =3D 18; break; /*XXX*/
> > -                     default:
> > +                     u8 depth =3D nvkm_disp_pixel_depth((ctrl &
> > 0x000f0000) >> 16);
> > +
> > +                     if (depth) {
> > +                             state->or.depth =3D depth;
> > +                     } else if ((ctrl & 0x000f0000) =3D=3D 0) {
> > +                             state->or.depth =3D 18; /*XXX*/
> > +                     } else {
> >                               state->or.depth =3D 18;
> >                               WARN_ON(1);
> > -                             break;
> >                       }
> >               }
> >       }
> > @@ -132,6 +132,17 @@ nv50_pior_state(struct nvkm_ior *pior, struct
> > nvkm_ior_state *state)
> >       }
> >
> >       state->head =3D ctrl & 0x00000003;
> > +     state->sync_valid =3D true;
> > +     state->nhsync =3D !!(ctrl & BIT(12));
> > +     state->nvsync =3D !!(ctrl & BIT(13));
> > +     {
> > +             u8 depth;
> > +             bool valid;
> > +
> > +             nvkm_ior_state_depth(ctrl, &depth, &valid);
> > +             state->depth =3D depth;
> > +             state->depth_valid =3D valid;
> > +     }
> >       nv50_pior_depth(pior, state, ctrl);
> >  }
> >
> > @@ -246,6 +257,17 @@ nv50_sor_state(struct nvkm_ior *sor, struct
> > nvkm_ior_state *state)
> >       }
> >
> >       state->head =3D ctrl & 0x00000003;
> > +     state->sync_valid =3D true;
> > +     state->nhsync =3D !!(ctrl & BIT(12));
> > +     state->nvsync =3D !!(ctrl & BIT(13));
> > +     {
> > +             u8 depth;
> > +             bool valid;
> > +
> > +             nvkm_ior_state_depth(ctrl, &depth, &valid);
> > +             state->depth =3D depth;
> > +             state->depth_valid =3D valid;
> > +     }
> >  }
> >
> >  static const struct nvkm_ior_func
> > @@ -342,6 +364,13 @@ nv50_dac_state(struct nvkm_ior *dac, struct
> > nvkm_ior_state *state)
> >       }
> >
> >       state->head =3D ctrl & 0x00000003;
> > +     {
> > +             u32 pol =3D nvkm_rd32(device, 0x610bdc + coff);
> > +
> > +             state->sync_valid =3D true;
> > +             state->nhsync =3D !!(pol & BIT(0));
> > +             state->nvsync =3D !!(pol & BIT(1));
> > +     }
> >  }
> >
> >  static const struct nvkm_ior_func
> > @@ -403,7 +432,7 @@ nv50_head_rgpos(struct nvkm_head *head, u16
> > *hline, u16 *vline)
> >  }
> >
> >  static void
> > -nv50_head_state(struct nvkm_head *head, struct nvkm_head_state
> > *state)
> > +nv50_head_timing(struct nvkm_head *head, struct nvkm_head_state
> > *state)
> >  {
> >       struct nvkm_device *device =3D head->disp-
> > >engine.subdev.device;
> >       const u32 hoff =3D head->id * 0x540 + (state =3D=3D &head->arm) *
> > 4;
> > @@ -421,11 +450,29 @@ nv50_head_state(struct nvkm_head *head, struct
> > nvkm_head_state *state)
> >       data =3D nvkm_rd32(device, 0x610b00 + hoff);
> >       state->vsynce =3D (data & 0xffff0000) >> 16;
> >       state->hsynce =3D (data & 0x0000ffff);
> > -     state->hz =3D (nvkm_rd32(device, 0x610ad0 + hoff) &
> > 0x003fffff) * 1000;
> > +}
> > +
> > +static void
> > +nv50_head_state(struct nvkm_head *head, struct nvkm_head_state
> > *state)
> > +{
> > +     struct nvkm_device *device =3D head->disp-
> > >engine.subdev.device;
> > +     const u32 hoff =3D head->id * 0x540 + (state =3D=3D &head->arm) *
> > 4;
> > +     u32 data;
> > +     u64 hz;
> > +
> > +     nv50_head_timing(head, state);
> > +     data =3D nvkm_rd32(device, 0x610a48 + hoff);
> > +     state->interlaced =3D ((data >> 1) & 0x3) =3D=3D 1;
> > +     data =3D nvkm_rd32(device, 0x610ad0 + hoff);
> > +     hz =3D (u64)(data & 0x003fffff) * 1000;
> > +     if (data & BIT(24))
> > +             hz =3D DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
> > +     state->hz =3D nvkm_head_clk_hz(state, (data & 0x00c00000) >>
> > 22, hz);
> >  }
> >
> >  static const struct nvkm_head_func
> >  nv50_head =3D {
> > +     .timing =3D nv50_head_timing,
> >       .state =3D nv50_head_state,
> >       .rgpos =3D nv50_head_rgpos,
> >       .rgclk =3D nv50_head_rgclk,
> > @@ -1146,7 +1193,7 @@ nv50_disp_super_3_0(struct nvkm_disp *disp,
> > struct nvkm_head *head)
> >               return;
> >
> >       /* Execute OnInt3 IED script. */
> > -     nv50_disp_super_ied_on(head, ior, 1, head->asy.hz / 1000);
> > +     nv50_disp_super_ied_on(head, ior, 1, div_u64(head->asy.hz,
> > 1000));
> >
> >       /* OR-specific handling. */
> >       if (ior->func->war_3)
> > @@ -1157,7 +1204,7 @@ static void
> >  nv50_disp_super_2_2_dp(struct nvkm_head *head, struct nvkm_ior *ior)
> >  {
> >       struct nvkm_subdev *subdev =3D &head->disp->engine.subdev;
> > -     const u32      khz =3D head->asy.hz / 1000;
> > +     const u32      khz =3D div_u64(head->asy.hz, 1000);
> >       const u32 linkKBps =3D ior->dp.bw * 27000;
> >       const u32   symbol =3D 100000;
> >       int bestTU =3D 0, bestVTUi =3D 0, bestVTUf =3D 0, bestVTUa =3D 0;
> > @@ -1166,6 +1213,9 @@ nv50_disp_super_2_2_dp(struct nvkm_head *head,
> > struct nvkm_ior *ior)
> >       u32 best_diff =3D 64 * symbol;
> >       u64 h, v;
> >
> > +     if (!ior->dp.nr || !ior->dp.bw)
> > +             return;
> > +
> >       /* symbols/hblank - algorithm taken from comments in tegra
> > driver */
> >       h =3D head->asy.hblanke + head->asy.htotal - head->asy.hblanks
> > - 7;
> >       h =3D h * linkKBps;
> > @@ -1262,7 +1312,7 @@ nv50_disp_super_2_2_dp(struct nvkm_head *head,
> > struct nvkm_ior *ior)
> >  void
> >  nv50_disp_super_2_2(struct nvkm_disp *disp, struct nvkm_head *head)
> >  {
> > -     const u32 khz =3D head->asy.hz / 1000;
> > +     const u32 khz =3D div_u64(head->asy.hz, 1000);
> >       struct nvkm_outp *outp;
> >       struct nvkm_ior *ior;
> >
> > @@ -1299,6 +1349,9 @@ nv50_disp_super_2_2(struct nvkm_disp *disp,
> > struct nvkm_head *head)
> >               nv50_disp_super_2_2_dp(head, ior);
> >
> >       /* OR-specific handling. */
> > +     if (ior->type =3D=3D SOR && ior->asy.proto =3D=3D TMDS &&
> > +         ior->asy.link !=3D 3 && ior->func->hdmi && ior->func-
> > >hdmi->scdc)
> > +             ior->tmds.high_speed =3D khz > 340000;
> >       ior->func->clock(ior);
> >       if (ior->func->war_2)
> >               ior->func->war_2(ior);
> > @@ -1308,7 +1361,7 @@ void
> >  nv50_disp_super_2_1(struct nvkm_disp *disp, struct nvkm_head *head)
> >  {
> >       struct nvkm_devinit *devinit =3D disp->engine.subdev.device-
> > >devinit;
> > -     const u32 khz =3D head->asy.hz / 1000;
> > +     const u32 khz =3D div_u64(head->asy.hz, 1000);
> >       HEAD_DBG(head, "supervisor 2.1 - %d khz", khz);
> >       if (khz)
> >               nvkm_devinit_pll_set(devinit, PLL_VPLL0 + head->id,
> > khz);
> > diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.c
> > b/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.c
> > index 5360b4e223af8a..bcd546f3d7bfb6 100644
> > --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.c
> > +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.c
> > @@ -288,7 +288,7 @@ nvkm_outp_acquire(struct nvkm_outp *outp, bool
> > hda)
> >  }
> >
> >  struct nvkm_ior *
> > -nvkm_outp_inherit(struct nvkm_outp *outp)
> > +nvkm_outp_inherit(struct nvkm_outp *outp, bool acquire)
> >  {
> >       struct nvkm_disp *disp =3D outp->disp;
> >       struct nvkm_ior *ior;
> > @@ -334,7 +334,7 @@ nvkm_outp_init(struct nvkm_outp *outp)
> >
> >       /* Find any OR from the class that is able to support this
> > device. */
> >       proto =3D nvkm_outp_xlat(outp, &type);
> > -     ior =3D outp->func->inherit(outp);
> > +     ior =3D outp->func->inherit(outp, true);
> >       if (!ior)
> >               return;
> >
> > diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.h
> > b/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.h
> > index ebd2f499b4b1db..46b5dae3373a3e 100644
> > --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.h
> > +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.h
> > @@ -78,7 +78,7 @@ void nvkm_outp_fini(struct nvkm_outp *);
> >
> >  int nvkm_outp_detect(struct nvkm_outp *);
> >
> > -struct nvkm_ior *nvkm_outp_inherit(struct nvkm_outp *);
> > +struct nvkm_ior *nvkm_outp_inherit(struct nvkm_outp *, bool
> > acquire);
> >  int nvkm_outp_acquire(struct nvkm_outp *, bool hda);
> >  int nvkm_outp_acquire_or(struct nvkm_outp *, u8 user, bool hda);
> >  int nvkm_outp_acquire_ior(struct nvkm_outp *, u8 user, struct
> > nvkm_ior *);
> > @@ -96,7 +96,7 @@ struct nvkm_outp_func {
> >       int (*detect)(struct nvkm_outp *);
> >       int (*edid_get)(struct nvkm_outp *, u8 *data, u16 *size);
> >
> > -     struct nvkm_ior *(*inherit)(struct nvkm_outp *);
> > +     struct nvkm_ior *(*inherit)(struct nvkm_outp *, bool
> > acquire);
> >       int (*acquire)(struct nvkm_outp *, bool hda);
> >       void (*release)(struct nvkm_outp *);
> >
> > diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/tu102.c
> > b/drivers/gpu/drm/nouveau/nvkm/engine/disp/tu102.c
> > index f6c163072ff666..a661b18088a61f 100644
> > --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/tu102.c
> > +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/tu102.c
> > @@ -142,6 +142,7 @@ tu102_head_vblank_get(struct nvkm_head *head)
> >
> >  const struct nvkm_head_func
> >  tu102_gsp_head =3D {
> > +     .timing =3D gv100_head_timing,
> >       .state =3D gv100_head_state,
> >       .rgpos =3D gv100_head_rgpos,
> >       .vblank_get =3D tu102_head_vblank_get,
> > diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
> > b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
> > index f072cec1604028..5d19f841715ac9 100644
> > --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
> > +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
> > @@ -50,7 +50,10 @@ nvkm_uhead_mthd_scanoutpos(struct nvkm_head *head,
> > void *argv, u32 argc)
> >       if (argc !=3D sizeof(args->v0) || args->v0.version !=3D 0)
> >               return -ENOSYS;
> >
> > -     head->func->state(head, &head->arm);
> > +     if (head->func->timing)
> > +             head->func->timing(head, &head->arm);
> > +     else
> > +             head->func->state(head, &head->arm);
> >       args->v0.vtotal  =3D head->arm.vtotal;
> >       args->v0.vblanks =3D head->arm.vblanks;
> >       args->v0.vblanke =3D head->arm.vblanke;
> > @@ -71,6 +74,36 @@ nvkm_uhead_mthd_scanoutpos(struct nvkm_head *head,
> > void *argv, u32 argc)
> >       return 0;
> >  }
> >
> > +static int
> > +nvkm_uhead_mthd_state(struct nvkm_head *head, void *argv, u32 argc)
> > +{
> > +     union nvif_head_state_args *args =3D argv;
> > +
> > +     if (argc !=3D sizeof(args->v0) || args->v0.version !=3D 0)
> > +             return -ENOSYS;
> > +
> > +     if (!head->func->state)
> > +             return -EOPNOTSUPP;
> > +
> > +     head->func->state(head, &head->arm);
> > +     args->v0.hz      =3D head->arm.hz;
> > +     args->v0.htotal  =3D head->arm.htotal;
> > +     args->v0.hsynce  =3D head->arm.hsynce;
> > +     args->v0.hblanke =3D head->arm.hblanke;
> > +     args->v0.hblanks =3D head->arm.hblanks;
> > +     args->v0.vtotal  =3D head->arm.vtotal;
> > +     args->v0.vsynce  =3D head->arm.vsynce;
> > +     args->v0.vblanke =3D head->arm.vblanke;
> > +     args->v0.vblanks =3D head->arm.vblanks;
> > +     args->v0.interlaced =3D head->arm.interlaced;
> > +     args->v0.sync_valid =3D head->arm.or.sync_valid;
> > +     args->v0.nhsync =3D head->arm.or.nhsync;
> > +     args->v0.nvsync =3D head->arm.or.nvsync;
> > +     args->v0.depth =3D head->arm.or.depth_valid ? head-
> > >arm.or.depth : 0;
> > +     args->v0.depth_valid =3D head->arm.or.depth_valid;
> > +     return 0;
> > +}
> > +
> >  static int
> >  nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv,
> > u32 argc)
> >  {
> > @@ -78,6 +111,7 @@ nvkm_uhead_mthd(struct nvkm_object *object, u32
> > mthd, void *argv, u32 argc)
> >
> >       switch (mthd) {
> >       case NVIF_HEAD_V0_SCANOUTPOS: return
> > nvkm_uhead_mthd_scanoutpos(head, argv, argc);
> > +     case NVIF_HEAD_V0_STATE:      return
> > nvkm_uhead_mthd_state(head, argv, argc);
> >       default:
> >               return -EINVAL;
> >       }
> > diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uoutp.c
> > b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uoutp.c
> > index 9887b3898505b0..1ffc6be0b12158 100644
> > --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uoutp.c
> > +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uoutp.c
> > @@ -383,7 +383,7 @@ nvkm_uoutp_mthd_inherit(struct nvkm_outp *outp,
> > void *argv, u32 argc)
> >               return -ENOSYS;
> >
> >       /* Ensure an ior is hooked up to this outp already */
> > -     ior =3D outp->func->inherit(outp);
> > +     ior =3D outp->func->inherit(outp, !args->v0.peek);
> >       if (!ior || !ior->arm.head)
> >               return -ENODEV;
> >
> > @@ -423,14 +423,24 @@ nvkm_uoutp_mthd_inherit(struct nvkm_outp *outp,
> > void *argv, u32 argc)
> >               return -EBUSY;
> >       }
> >
> > -     /* Mark the outp acquired by userspace now that we've
> > confirmed it's already active */
> > -     OUTP_TRACE(outp, "inherit %02x |=3D %02x %p", outp->acquired,
> > NVKM_OUTP_USER, ior);
> > -     nvkm_outp_acquire_ior(outp, NVKM_OUTP_USER, ior);
> > +     if (!args->v0.peek) {
> > +             /* Mark the outp acquired by userspace now that
> > we've confirmed
> > +              * it's already active.
> > +              */
> > +             OUTP_TRACE(outp, "inherit %02x |=3D %02x %p", outp-
> > >acquired, NVKM_OUTP_USER, ior);
> > +             nvkm_outp_acquire_ior(outp, NVKM_OUTP_USER, ior);
> > +     }
> >
> >       args->v0.or =3D ior->id;
> >       args->v0.link =3D ior->arm.link;
> >       args->v0.head =3D ffs(ior->arm.head) - 1;
> >       args->v0.proto =3D ior->arm.proto_evo;
> > +     args->v0.sync_valid =3D ior->arm.sync_valid;
> > +     args->v0.nhsync =3D ior->arm.nhsync;
> > +     args->v0.nvsync =3D ior->arm.nvsync;
> > +     args->v0.depth =3D ior->arm.depth;
> > +     args->v0.depth_valid =3D ior->arm.depth_valid;
> > +     args->v0.gsp =3D !!outp->disp->rm.client.gsp;
> >
> >       return ret;
> >  }
> > diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
> > b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
> > index f5f22173fc2c12..bee1de05d8a472 100644
> > --- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
> > +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
> > @@ -750,7 +750,7 @@ r535_disp_get_active(struct nvkm_disp *disp,
> > unsigned head, u32 *displayid)
> >  }
> >
> >  static struct nvkm_ior *
> > -r535_outp_inherit(struct nvkm_outp *outp)
> > +r535_outp_inherit(struct nvkm_outp *outp, bool acquire)
> >  {
> >       struct nvkm_disp *disp =3D outp->disp;
> >       struct nvkm_head *head;
> > @@ -820,7 +820,8 @@ r535_outp_inherit(struct nvkm_outp *outp)
> >
> >                       ior->arm.proto_evo =3D proto;
> >                       ior->arm.head =3D BIT(head->id);
> > -                     disp->rm.assigned_sors |=3D BIT(ior->id);
> > +                     if (acquire)
> > +                             disp->rm.assigned_sors |=3D BIT(ior-
> > >id);
> >                       return ior;
> >               }
> >       }
