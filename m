Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16818606A31A
	for <nouveau@archiver.kernel.org>; Wed, 23 Dec 2026 11:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QEe6KFfU
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 6E7DC10F1C0;
	Wed, 23 Dec 2026 11:19:41 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 48F034067F;
	Wed, 23 Dec 2026 11:19:36 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798024775;
 b=D4dqB7N8kc6iluhDZdkHMkDBE17ud82pv97mlBQTENwe6qHAcyv0OeVzun/uuMmAPPmXN
 YvEVGPFje1E1eGm2Opv4R6x1dwLqJOXDkU52l0jCCmcMsFdCgCOwtHJdTiC0YCBSlPCPUMp
 nxZHSlpdCzJbxbpcVYLwQf0MA59Ny7xHHlp33tNEQJAp9zSffm0Nomu3/EH9f+g/n2mTC/2
 B24QrQi8VOZsJEydhH7dBqFfHB7Jgxwr57eJjdxxCD/CZudRRGFdBoc1DvQx2dFVHLYTmwr
 ivaBeACvVQIZ5NErIPJHCb2Y17izBM2cS35+gr4pIrS1qDavVc5o0SeaRzDw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798024775; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=HuSN4VXhn0aoA/DzprOLy7FU30Wnx3IS5JRzM+oz+2A=;
 b=iSFKxK4y1r7fdTbPp+BvA6RrXuiB7e/J09z/4L7Aar+saxPLgVs2D+7G7d43hBggYjsZ8
 cavaguBHS7kMMlOuRhEpsfCDfAm/hMb52IvDPS9lPz2fMp5kEBtEO47rMlHxHYx2W/DvXVK
 Y0BhuA2CnWm0OpcZWt3NL/+2vgClOU0NIFgmHeieXd+nDAdIGzBEWBM8uR1o+wHp+jwk3co
 I5i3Q5GlqdclYJBGVCcfFRDlYw3RmsXAK0dkmAZRf041yytW7NVM/5qFu7j6onpOUs4d7b7
 BGmUf4bHgecRelA4jZII15vWqFSx57nGQKk2rgEg8Ip1N/amNFOBsfrv6xog==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id DE89A403AC
	for <nouveau@lists.freedesktop.org>; Wed, 23 Dec 2026 11:19:32 +0000 (UTC)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com
 [209.85.218.45])
	by gabe.freedesktop.org (Postfix) with ESMTPS id CC5EE10E801
	for <nouveau@lists.freedesktop.org>; Wed, 23 Dec 2026 11:19:27 +0000 (UTC)
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c55ca0025c1so285672166b.0
        for <nouveau@lists.freedesktop.org>;
 Wed, 23 Dec 2026 03:19:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798024766; cv=none;
        d=google.com; s=arc-20260327;
        b=pAgh5S2e/WvEZx6NeYF2N1pHW0Kmiyqc2jDmqMyYnbW7sTlOkHk0PFVe5xpRoEifRp
         v/LX4Af5qNDIc7g2JTgyJgsB2RtjmGZMl5M2LUkgXXGcaX1BUQIN9jh6bjtU0AgLdC+B
         08EaYeeYygVDMC6Xidfe9dqjAJ9AY2eQWhorbt6dW72SzzvUsOnQ4K9nMx7NeZFluCsU
         x+CjOWMbXqhQPmVCcw9VssTWCuDP7Sv+1/2Q+2/k4F1kWoYq+VxbuzO8HUUC24hu7VmD
         ik+hr/diUm2AhhU8eTwFWWaDHUH266KRAx/Q2v02vAwKbnyE7LVsEeqy1EybPQnpIagZ
         6AFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :references:in-reply-to:mime-version:dkim-signature;
        bh=HuSN4VXhn0aoA/DzprOLy7FU30Wnx3IS5JRzM+oz+2A=;
        fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
        b=mztXJ8SzIyRcyQwIKxNAWkoxiVgjE3eeb7rJDOz0X5ZfAQEcf5BnSt+AIP2+740bsT
         x6/Ld+uHCEFyU2mofgDNiS0bXmCsh6IwbZf8SL8I3RLW/9w4cV6FkSKm3xSObVl5TBUd
         ChoIRXk+F7TiZ7BOjoqYF31DQHlfwBn/sPbbC2cE0GA1Pu9yfZoRCLeSTMGwqQClsY9h
         tiwQ0RQRvArTPSNqNxZ4L/XxThT4aal2EfF7tQTdiTIVxTwBsYhrY6/9jdtlQcRm5L5v
         QQbwaXRv+jF+ot/UMED86T+roXJ95/uZAGGunc1hHkNx6y3FdB19ZVjo8Yy5DZvYSREq
         p3Uw==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024766; x=1798629566;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HuSN4VXhn0aoA/DzprOLy7FU30Wnx3IS5JRzM+oz+2A=;
        b=QEe6KFfUImYJQwXRmp3NHS+AYUGaxLriSHf/ZQHv0gQgIgPew16TzNyVCO+jZpnH5o
         hrhjnCXUQedwNN+ScakkZBRJLSC1rAqgZPSJ7V7EHJz39JaCfDd7emtS5T+ebHYxXyyd
         z5wfhYYKJU8J2LnoCFnSV+4i3upEUpjcSn/eGX56vykE8IkMa5lz+wOQPR0j8PCEjAPU
         /Ow/gPG0ab4F76OilExtHhE1kXJToYIwfhbmdqxv7P/kvczRIjYLK7KxJq89jyruzGmX
         p+ANaf0++qdDmoKfMd9FgUnQKeXvU8CyzhD5GQGiziOS8ctR06fBwvPcZOhjRABz41Ej
         YjJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024766; x=1798629566;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HuSN4VXhn0aoA/DzprOLy7FU30Wnx3IS5JRzM+oz+2A=;
        b=mGXxy0Ddmswf7seSus1wqa/HAp7D8zw+mPhTNIYRwxxShfTYMURGNkMgL8kNNAH1PA
         NWm8sW8eeIOYg6h1b+wVIrvrx7o3v3mUaDOYd6rzYlZd6Ca6ITf3frBsiJ3VmuSie7fo
         NX70gcdYg/88oNrdZdVEKAOlxt0m41Uair34wg2HtvxpbWe/BIxKeIxJLxsKUyasOP89
         KiDmqbYhKpW4diQs4lrcyfYc64l7uazBszNm2N15Babu9rM/lPcOdePJs8o/aUezzcGS
         Q9275jXamhzmsGoV2ez4kyL4BRoFwCcA+D4XQFxkxeYM9HvDgQyHFqERdRyqqHy0mOLA
         +fdA==
X-Gm-Message-State: AB4q+uHJbqkXNqMDoetwUwHVaK7PSNOy/+dQbgjkho4IfObYa2/KMD/L
	nO9dLPk+RtoPyGHLVV0QpIFarJYrIUp9QleWN5mKj9NkNCLsLs2nsyOMkw5lK0Vmo8tsRV4BKuP
	ZlcVGRKeGChN5ww79S+F/HUWsL/ArqFKW6w==
X-Gm-Gg: AZFdTZeb09zI9GFDfA4NXJPtlIy9EmJDwTih+W9dxEfs4vBCFkVUoqFeNPrrXe/lfeE
	Fk3AWeI08XgKQmi1pG06j2RuDmFXXYZ5pe/ZCtyaZ1em7SWk1r9x8fepAb+eHIv2PLEg0qs+l9O
	35PtVtv672k10sxo5uvr2huVfbyGNswhmxNKY/L80nLibZKS/XyodWxz75tRH//SwXKK55vB+1c
	wXp72j/cPD5va0H7UCLw0NOURxdqz1AqEMG5uG7dbnNyZo2om7KNncspZbSWWP2X4pqLpy9Ky1V
	foKpmBiRpigEzybP7gP2XAdLWWUedQK76DoXg59P3ySbZcHlojK3nqVBvdsh7UN16Po+AhrY1HD
	2RAu2FaQniq7KstsFoE3KWMm70ZXb2l5lZXs3HW5zvIA7izK+bZd+YHqSKA/GWkOBKtHlhKOi3P
	vR4DYu
X-Received: by 2002:a17:906:478c:b0:c56:b12c:c538 with SMTP id
 a640c23a62f3a-c59ea81a87amr402972466b.29.1798024765495; Wed, 23 Dec 2026
 03:19:25 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 23 Dec 2026 03:19:23 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 23 Dec 2026 03:11:59 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: 
 <CAG_2M5_4iW0rsveq58qDRN0ZEhK-9fx33qrqVSCsi8XzzvPk1w@mail.gmail.com>
References: 
 <CAG_2M5_4iW0rsveq58qDRN0ZEhK-9fx33qrqVSCsi8XzzvPk1w@mail.gmail.com>
From: John Syne <john3909@gmail.com>
Date: Wed, 23 Dec 2026 03:19:23 -0800
X-Gm-Features: Aa3M54p32xq5iHE5WKlejeTEtg-tgm_6nV5wPdPLkV3mXf3J1BwSwnOpWt4_OrE
Message-ID: 
 <CAG_2M58V4-poYfO6vxyXv7OMemj8_iRC3TurzjEnWpUPEm0HxQ@mail.gmail.com>
Subject: Re: [RFC PATCH 00/13] drm/nouveau: GK107 suspend/resume corruption on
 MacBookPro10,1
To: nouveau@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Message-ID-Hash: WE5P5WBDZUDWJVYAJH5FVXW5ERLLPQLX
X-Message-ID-Hash: WE5P5WBDZUDWJVYAJH5FVXW5ERLLPQLX
X-MailFrom: john3909@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/WE5P5WBDZUDWJVYAJH5FVXW5ERLLPQLX/>
Archived-At: 
 <https://lore.freedesktop.org/CAG_2M58V4-poYfO6vxyXv7OMemj8_iRC3TurzjEnWpUPEm0HxQ@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Nouveau maintainers,

Following my 21 December RFC on GK107 suspend/resume, I have more
specific evidence from deterministic Vulkan image-retention tests.
The thirteen kernel changes improved resume reliability, but subsequent
testing reproduced rendering corruption with the complete kernel series
installed. The earlier cache-corruption assessment was provisional.

Hardware/software:
  MacBookPro10,1, GeForce GT 650M (GK107, 10de:0fd5), 1 GiB VRAM
  Intel HD 4000, Apple GMUX 3.2.19, internal display on NVIDIA
  Linux 7.3.0-15-generic (Ubuntu 7.3.0-15.15), s2idle
  Nouveau srcversion 18D91F14459431B838D8A5E
  Mesa 26.2.4-1ubuntu1, NVK

There were two observable defects. First, R8_UNORM uploads using
vkCmdCopyBufferToImage returned all 0xff before any suspend. Selecting
the copy engine for uploads passed both tested R8 sizes. RGBA8 also
passed. Mesa 26.3.2 lists a fix for the Kepler R8 upload issue:
https://docs.mesa3d.org/relnotes/26.3.2.html

With that local upload workaround applied, all four image baselines
passed, but after s2idle, 14,523,205 of 16,909,057 retained image bytes
differed on direct readback. A flipped blit produced the same mismatch
counts. The kernel reported successful restoration of VRAM residency.

The next experiment compared ordinary allocations against dedicated
allocations whose backing BO kind and image PTE kind both were 0xfe.
Both configurations passed before suspend and were tested in the same
wake cycle. Direct readback after wake gave:

                     Ordinary allocation   Matching-kind allocation
  R8   513x257                   125206                         0
  RGBA 1024x1024                3398446                         0

Flipped blit readback gave the same mismatch counts. All 310 recorded
VRAM BOs were present after resume, and the kernel logged completion of
L2 flush/invalidate and the queued MMU invalidation.

In Mesa 26.2.4, nvk_AllocateMemory normally creates BOs with kind 0,
while nvk_image_plane_bind can map an optimal image with kind 0xfe.
The Nouveau migration path (nouveau_bo_move_prep, nouveau_mem_map and
the A0B5 copy implementation) uses the backing object's kind. The
same-cycle comparison implicates this mismatch in the observed image
corruption. The dedicated experiment also sets the image tile mode.

A local NVK candidate gives supported optimal color images on GK107 a
separate device-local memory type using backing kind 0xfe. This also
covers ordinary pooled image allocations at nonzero offsets. Four
R8/RGBA8 pooled and dedicated cases passed byte-for-byte after 24.6 s
and 1193.3 s of s2idle. Two patched Vulkan GTK terminals stayed clear
during the longer test while an original-library terminal distorted.
Following system-wide installation and reboot, two further wakes were
visually clear. The patched kernel remained installed throughout.

I would appreciate guidance on the intended contract between VM_BIND
image kinds and TTM migration, especially for a BO containing ranges
mapped with different kinds. Should migration preserve a raw layout
regardless of image aliases, or should NVK ensure matching backing
kinds on this hardware? I am preparing the reproducer and experimental
Mesa delta for NVK review.

Please treat the existing kernel RFC as experimental pending that
discussion. The original deep-sleep hard lockup remains unverified
and other GPU models and individual kernel patches have not been
tested independently. The new data does establish a concrete
migration-related contributor to the s2idle image corruption.

I can provide the exact local Mesa diffs, standalone Vulkan tests and
paired kernel/retention logs. OpenAI Codex assisted with source review,
test and patch development, and preparation of this follow-up. I
directed and performed the MacBook hardware tests.

Regards,
John Syne
john3909@gmail.com


On Mon, 21 Dec 2026 15:51:29 -0800, john3909@gmail.com wrote:
> Hello Nouveau maintainers,
>
> I am requesting review of a series developed while investigating suspend =
and
> resume failures on a 2012 Retina MacBook Pro (MacBookPro10,1). The machin=
e has
> an NVIDIA GeForce GT 650M (GK107M, chipset 0xe7, PCI 10de:0fd5) and Intel=
 HD
> Graphics 4000 (i915). GMUX routed the internal panel to NVIDIA at both en=
ds of
> the recorded suspend cycles.
>
> The original symptom was a hard hang on wake from deep sleep, requiring a
> long press of the power button. Switching to s2idle made resume possible,
> but GTK terminal and editor windows still showed scrambled glyphs and win=
dow
> decorations. Focusing or typing in a window could reproduce the corruptio=
n.
> There was also one Vulkan device-loss episode, requiring force-closing th=
e
> terminal windows.
>
> The series was developed against Ubuntu 26.10's Linux 7.3.0-15.15 source =
and
> prepared headers, with Mesa 26.2.4-1ubuntu1. It covers global graphics co=
ntext
> preservation, migration ordering and VRAM residency, diagnostic snapshots=
,
> and GPU cache synchronization. The final patch drains the kernel channels=
,
> flushes pending BAR writes, flushes dirty L2 contents, invalidates L2, an=
d
> queues the all-page-directory GPU translation invalidation after VRAM
> restoration. The last operation was the change most closely associated wi=
th
> consistent visual recovery.
>
> Testing: seven recorded s2idle cycles on the same machine. On the last tw=
o,
> all windows stayed clear, including when focusing a terminal and entering
> commands. All 414 originally VRAM-resident buffers returned to VRAM and a=
ll
> 149 saved instance-memory objects compared byte-for-byte on readback. The
> logs reported early L2 invalidation, final flush and invalidation complet=
ed,
> and the MMU invalidation queued. The rebuilt module matched all 672 impor=
ted
> symbol version CRCs for 7.3.0-15-generic. Its srcversion was
> 18D91F14459431B838D8A5E.
>
> This is a request for technical feedback on the cumulative experimental
> series and on which changes would make sense upstream. Patches 4=E2=80=93=
7 are
> investigation instrumentation and may be inappropriate for merging as-is.
> The changes have only been built and hardware-tested as a cumulative seri=
es
> on the Ubuntu kernel. I have not established which subset is sufficient,
> validated deep-sleep resume, or tested a second Kepler system. I have not
> rebased the series onto drm-misc-next. I would particularly appreciate
> feedback on the ordering and scope of the final LTC and MMU operations.
>
> The investigation and patch implementation were assisted by OpenAI Codex.
> I directed the investigation, performed the lid-close/wake and focus test=
s,
> and supplied the screenshots and logs. Codex assisted with the source
> audit, code changes, diagnostic scripts, builds, and preparation of this
> submission. The patch descriptions and this cover letter were also prepar=
ed
> with Codex assistance.
>
> Thank you for reviewing the findings.
>
> John Syne
>
> John Syne (13):
>   drm/nouveau/gr: preserve GK107 global context buffers during suspend
>   drm/nouveau: check VRAM evacuation and suspend errors
>   drm/nouveau/bo: wait before remapping migrated buffers
>   drm/nouveau: capture paired GK107 suspend and resume state
>   drm/nouveau: extend GK107 engine state diagnostics
>   drm/nouveau/instmem: verify resumed instance memory contents
>   drm/nouveau: omit GK107 diagnostic register reads that fault
>   drm/nouveau/bo: restore GK107 VRAM residency after resume
>   drm/nouveau/bo: handle unavailable VRAM restore buffers
>   drm/nouveau/ltc: invalidate GK107 L2 cache during system resume
>   drm/nouveau/mmu: invalidate all GK107 GPU translations after resume
>   drm/nouveau/ltc: arm GK107 L2 invalidation only for wake
>   drm/nouveau: flush and invalidate GK107 L2 after VRAM restoration
>
>  drivers/gpu/drm/nouveau/Kbuild                |   1 +
>  .../drm/nouveau/include/nvkm/subdev/instmem.h |   2 +
>  .../gpu/drm/nouveau/include/nvkm/subdev/ltc.h |   2 +
>  .../gpu/drm/nouveau/include/nvkm/subdev/mmu.h |   1 +
>  drivers/gpu/drm/nouveau/nouveau_bo.c          | 217 ++++++++-
>  drivers/gpu/drm/nouveau/nouveau_bo.h          |  10 +
>  drivers/gpu/drm/nouveau/nouveau_debugfs.c     |  19 +
>  drivers/gpu/drm/nouveau/nouveau_display.c     |   1 +
>  drivers/gpu/drm/nouveau/nouveau_drm.c         |  78 +++-
>  drivers/gpu/drm/nouveau/nouveau_drv.h         |   3 +
>  .../drm/nouveau/nouveau_suspend_snapshot.c    | 420 ++++++++++++++++++
>  .../drm/nouveau/nouveau_suspend_snapshot.h    |  14 +
>  drivers/gpu/drm/nouveau/nouveau_uvmm.c        |   5 +-
>  .../gpu/drm/nouveau/nvkm/engine/gr/gf100.c    |   9 +-
>  .../drm/nouveau/nvkm/subdev/instmem/base.c    |   7 +-
>  .../drm/nouveau/nvkm/subdev/instmem/nv04.c    | 112 ++++-
>  .../drm/nouveau/nvkm/subdev/instmem/priv.h    |   1 +
>  .../gpu/drm/nouveau/nvkm/subdev/ltc/base.c    |   6 +
>  .../gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c   |  47 +-
>  .../drm/nouveau/nvkm/subdev/mmu/vmmgf100.c    |  20 +
>  20 files changed, 950 insertions(+), 25 deletions(-)
>  create mode 100644 drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
>  create mode 100644 drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.h
>
> --
> 2.55.0
