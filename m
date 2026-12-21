Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3D3606A33F
	for <nouveau@archiver.kernel.org>; Tue, 22 Dec 2026 15:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mC0slW5x
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D0C7510FB5A;
	Tue, 22 Dec 2026 15:55:11 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id B58C74067D;
	Tue, 22 Dec 2026 15:55:06 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797954906;
 b=VXI4UtufhsNGUvJyOjzPRNE/GfaZdQliuIqE2x+zCFY/IVgggzBL4Tv3vefCp/WlIdQ2Z
 RarIXP66jtJFIDkei8AN1p9ABwsUSNMCKRMuGr7EONCe0aApUvozuXSUy4ZeC49t47T8PeI
 PKX9NGtD8wj18CxtZVZtdwFl08OIeNYcmlZ7tmE40I7aYULkbog4Ak0gVPJ04Ez/cRHahgi
 9vhs5yEYf4k65P8a8zqVWzbuCsJHpKCtMfAav1Wm6qb+fJD56dXaqXZ3L2XHE/bu80DWKuJ
 XHBRxyUJ/6skqT3hTrfnjPXgCrEGErv2xN7B+nPYw1YH7qdQxfXxNJ0ZU/4w==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797954906; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=TJtTwIVEtCGQyAbyr0i7c29Q/jENx4zLUE/tcTT9bSM=;
 b=ZmfzUX7ZsknsqQH0h1Y/RTOWZilWJDBeF2g2kSVPtucFGHEaxmgjK/7GTQ/y5OqzONJW2
 rMOOZL4z1SQ4Uh0r+stP8QagtJJ6rV/whniSeeCtXtegKgyVOp2Re/6/UficHSs7ix8fF6S
 YZesTasL+CD1guf1pljzrOBUZyj+hX2GzQYdc/e2JKTMlILynGwIzRzCKOeu3+JL/xBBRwA
 H2NLURFhPbuUWeig3k77BMufv/WTebNwS6npony7/l+JsnkZlxe4W3+wTtRqEEOgyyQsTzU
 WDfVQCK/bgKKopCC0y0MyFkXE2g8Qr/IEcMf4a13GxcCb9OgDybSh/r36szg==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id F2FA240348
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:51:37 +0000 (UTC)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com
 [209.85.218.42])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E04E210E421
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:51:32 +0000 (UTC)
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c5588e01920so108103966b.0
        for <nouveau@lists.freedesktop.org>;
 Mon, 21 Dec 2026 15:51:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897091; cv=none;
        d=google.com; s=arc-20260327;
        b=RqClXTeCinDn8Nj8KxXfDO7SujgkOU86EDl+fA7gMwkwE+q3VdFwN8iipcMjDfkhDQ
         fK4YxVmPKtdGqgtLh5Av333912vDGiq2+k4660wEl+c43YCLqZlq4RHC9+n11M5mzxTk
         /FNehg2TGFcqYWrcUufgTjbzLKmVjVWCCd+jnvOIA99GBb2Bb3E89JrLMr+qABqLEyib
         mX8S1sBDqf+D+HRrQ+e+05r80eiQHemIV0hEoB1oSHLyxXVahZrU3I0naS3V2W3FBlmb
         hLYXAlOr8wuBpW17YaRSMyWdrBD02uKn8GrQDvBFUi8wa4JcAAroBiB7eWvY7GK/so7S
         ppCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=TJtTwIVEtCGQyAbyr0i7c29Q/jENx4zLUE/tcTT9bSM=;
        fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
        b=rHI+OttpOWxSVUJLhmfvD/ptC2usAyshZxgftinO/tsFW51ZrgFmpqxB4LbgiOEqe5
         qRgoeV37rcyZsu18jmVp2RFeKZDBpOEQF+NUCFh6fAZL92w2SYE/szUO7eERPcN08hKl
         2PJ5jRFEncKeMx0COor6Ig10KMuahzcDiFkrQ0lcOUfMw0PWDDsKaEu1SndpMKJDc24B
         VxsRzRjNhcN4Fe1qtNLPnJFRBGWHCWyqxZz4MTbRQSid5ayK+kuiGzCUJDNcRYd7wGHc
         IJRLSTa/UJB44R8UieX/bMj/hdfMxVmPNEnxQEBLf86QbJJOiVLvaTAEumVBqkZFPUQY
         SYmA==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897091; x=1798501891;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJtTwIVEtCGQyAbyr0i7c29Q/jENx4zLUE/tcTT9bSM=;
        b=mC0slW5xiL+d4Ks3QWmoemTNUCBiWh7ScO2IH5R8pGWFaCU6HlMgFKy2vHE/zNTF6q
         0CJdoIGd3ciOrRtqLoByqc3KcT5d2eykr/PR6DEe0RVE67kN70qsH78LNUnKqKaQeLGe
         LqH6w7CjLEgFtsPKbpEChJZrS7CSb2gsTqu2j0azR/dBvVB75i8KkJAKbvE4lEGyO4Sg
         ty6LZm1qCF02j5y82DhfUOEcideA7d3hx1G4tvOieJ8fTfR0x46CGYbWxOuevGBL0p/G
         4+5aXFe+nAMGrnlTtU4dI+UfPjYvHC9sgrjNbPr5toMvxpxTlHCXP2EIGiaDUODEQt4w
         CbiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897091; x=1798501891;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TJtTwIVEtCGQyAbyr0i7c29Q/jENx4zLUE/tcTT9bSM=;
        b=efoD5ATPyqoTe09OhNtWss4wMniWszYpgkFUSRIYiYMpXCDb18T3dzD4F9Tvh1ze30
         Uj6siO6pJ8nzt/AjzY11vklN0iS7v2ASbaqR7mCkvfhiLRlN3Q0uxmnUfG/o2m8AcTdG
         tsEbrRRS8rdVstsuARsbueie3QSGFLysAoTX1KR3jNbVyZNapLoj2qD7sy/m1ER/5e75
         Sen4fYIdtk/gxZAqiBfuWcr1Jmxbp3V6IdDMsGIgcfpfFspWdpPcZEXP3S2jup9r9Sse
         RpfYklPulembxRODU2gYMrmKi0AOg1Q8LvOXYvL8c4QB++f2ok6u3zrTq+2/kuvoD29v
         ILKw==
X-Gm-Message-State: AB4q+uEOHRQPzu4zETW2VXcg0ATzdD+y2ajm7PS0PAa4m7SRE9WkaNn9
	Mlc9MZ5Uvh5Kld6f6THMWj2h2Qbkd6nSFUfkw6raoLXqJPOJua6YV/fBIqu+EOYn1S31/7jjDm9
	G2II2HXDQXeTGEVyJTVLMceN+Sw53lP/OYQ==
X-Gm-Gg: AZFdTZfXsph7LNJD7Cam0hWNQhMUF9iyoyvq0FvQUNJbBVH+yRIBfralw6CkLrwMjge
	BvgOUEetgBpcvwgkU5NiaiGldmY2i4gk0cFhXrBX6o3Bt0NLGwT8QFuCdoI3ujr2+YA6Sc8vLij
	cDs9SNEdJk6JYtT3V7bNoyHNMWKY71AGBMYBgvs90+bsR/sANFzgUQ0GETVu+BmHXUPpoUy4UlS
	i7M+meKnvVLq4kHoHgIAFlITjEjYlAjbm8hLcsyJBgDwRrjcZpvUMBifRWhLQE8cnIV1CX58zUp
	aYd4wEo0krV5EpS6mzMJvOUzcD91apBCEKAaVcRQ+NUwWlu2v5nDz58PyGF8n6+McUtRlkai97+
	LbbzAoiRVIxIlzHoPVFEbLxdiVZxJvyckPJjBEOH+cWk99tf6WGmRzamSXLk=
X-Received: by 2002:a17:907:d310:b0:c3e:2224:1b86 with SMTP id
 a640c23a62f3a-c59ea5d4c59mr7672466b.2.1797897091069; Mon, 21 Dec 2026
 15:51:31 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 15:51:29 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:51:29 -0800
X-Gm-Features: Aa3M54r73DTX8jukarE14KFYsL3nwQhhTnyEYxME3dDF5yhics3UKFhUw3uC0A4
Message-ID: 
 <CAG_2M5_4iW0rsveq58qDRN0ZEhK-9fx33qrqVSCsi8XzzvPk1w@mail.gmail.com>
Subject: [RFC PATCH 00/13] drm/nouveau: GK107 suspend/resume corruption on
 MacBookPro10,1
To: nouveau@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MailFrom: john3909@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: GFVGEBSKEMWS3SBXYYDZAQGCZOLJCULR
X-Message-ID-Hash: GFVGEBSKEMWS3SBXYYDZAQGCZOLJCULR
X-Mailman-Approved-At: Tue, 22 Dec 2026 15:55:04 +0000
CC: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/GFVGEBSKEMWS3SBXYYDZAQGCZOLJCULR/>
Archived-At: 
 <https://lore.freedesktop.org/CAG_2M5_4iW0rsveq58qDRN0ZEhK-9fx33qrqVSCsi8XzzvPk1w@mail.gmail.com/>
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

I am requesting review of a series developed while investigating suspend an=
d
resume failures on a 2012 Retina MacBook Pro (MacBookPro10,1). The machine =
has
an NVIDIA GeForce GT 650M (GK107M, chipset 0xe7, PCI 10de:0fd5) and Intel H=
D
Graphics 4000 (i915). GMUX routed the internal panel to NVIDIA at both ends=
 of
the recorded suspend cycles.

The original symptom was a hard hang on wake from deep sleep, requiring a
long press of the power button. Switching to s2idle made resume possible,
but GTK terminal and editor windows still showed scrambled glyphs and windo=
w
decorations. Focusing or typing in a window could reproduce the corruption.
There was also one Vulkan device-loss episode, requiring force-closing the
terminal windows.

The series was developed against Ubuntu 26.10's Linux 7.3.0-15.15 source an=
d
prepared headers, with Mesa 26.2.4-1ubuntu1. It covers global graphics cont=
ext
preservation, migration ordering and VRAM residency, diagnostic snapshots,
and GPU cache synchronization. The final patch drains the kernel channels,
flushes pending BAR writes, flushes dirty L2 contents, invalidates L2, and
queues the all-page-directory GPU translation invalidation after VRAM
restoration. The last operation was the change most closely associated with
consistent visual recovery.

Testing: seven recorded s2idle cycles on the same machine. On the last two,
all windows stayed clear, including when focusing a terminal and entering
commands. All 414 originally VRAM-resident buffers returned to VRAM and all
149 saved instance-memory objects compared byte-for-byte on readback. The
logs reported early L2 invalidation, final flush and invalidation completed=
,
and the MMU invalidation queued. The rebuilt module matched all 672 importe=
d
symbol version CRCs for 7.3.0-15-generic. Its srcversion was
18D91F14459431B838D8A5E.

This is a request for technical feedback on the cumulative experimental
series and on which changes would make sense upstream. Patches 4=E2=80=937 =
are
investigation instrumentation and may be inappropriate for merging as-is.
The changes have only been built and hardware-tested as a cumulative series
on the Ubuntu kernel. I have not established which subset is sufficient,
validated deep-sleep resume, or tested a second Kepler system. I have not
rebased the series onto drm-misc-next. I would particularly appreciate
feedback on the ordering and scope of the final LTC and MMU operations.

The investigation and patch implementation were assisted by OpenAI Codex.
I directed the investigation, performed the lid-close/wake and focus tests,
and supplied the screenshots and logs. Codex assisted with the source
audit, code changes, diagnostic scripts, builds, and preparation of this
submission. The patch descriptions and this cover letter were also prepared
with Codex assistance.

Thank you for reviewing the findings.

John Syne

John Syne (13):
  drm/nouveau/gr: preserve GK107 global context buffers during suspend
  drm/nouveau: check VRAM evacuation and suspend errors
  drm/nouveau/bo: wait before remapping migrated buffers
  drm/nouveau: capture paired GK107 suspend and resume state
  drm/nouveau: extend GK107 engine state diagnostics
  drm/nouveau/instmem: verify resumed instance memory contents
  drm/nouveau: omit GK107 diagnostic register reads that fault
  drm/nouveau/bo: restore GK107 VRAM residency after resume
  drm/nouveau/bo: handle unavailable VRAM restore buffers
  drm/nouveau/ltc: invalidate GK107 L2 cache during system resume
  drm/nouveau/mmu: invalidate all GK107 GPU translations after resume
  drm/nouveau/ltc: arm GK107 L2 invalidation only for wake
  drm/nouveau: flush and invalidate GK107 L2 after VRAM restoration

 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 .../drm/nouveau/include/nvkm/subdev/instmem.h |   2 +
 .../gpu/drm/nouveau/include/nvkm/subdev/ltc.h |   2 +
 .../gpu/drm/nouveau/include/nvkm/subdev/mmu.h |   1 +
 drivers/gpu/drm/nouveau/nouveau_bo.c          | 217 ++++++++-
 drivers/gpu/drm/nouveau/nouveau_bo.h          |  10 +
 drivers/gpu/drm/nouveau/nouveau_debugfs.c     |  19 +
 drivers/gpu/drm/nouveau/nouveau_display.c     |   1 +
 drivers/gpu/drm/nouveau/nouveau_drm.c         |  78 +++-
 drivers/gpu/drm/nouveau/nouveau_drv.h         |   3 +
 .../drm/nouveau/nouveau_suspend_snapshot.c    | 420 ++++++++++++++++++
 .../drm/nouveau/nouveau_suspend_snapshot.h    |  14 +
 drivers/gpu/drm/nouveau/nouveau_uvmm.c        |   5 +-
 .../gpu/drm/nouveau/nvkm/engine/gr/gf100.c    |   9 +-
 .../drm/nouveau/nvkm/subdev/instmem/base.c    |   7 +-
 .../drm/nouveau/nvkm/subdev/instmem/nv04.c    | 112 ++++-
 .../drm/nouveau/nvkm/subdev/instmem/priv.h    |   1 +
 .../gpu/drm/nouveau/nvkm/subdev/ltc/base.c    |   6 +
 .../gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c   |  47 +-
 .../drm/nouveau/nvkm/subdev/mmu/vmmgf100.c    |  20 +
 20 files changed, 950 insertions(+), 25 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
 create mode 100644 drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.h

--=20
2.55.0
