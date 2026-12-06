Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9488B606A337
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 22:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h2o5C83W
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 8EEA910EF93;
	Sun,  6 Dec 2026 22:38:48 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 756D4404E3;
	Sun, 06 Dec 2026 22:38:43 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796596723;
 b=BVzd3z+wrYkfbdBeNHGuKVR2XHlDSEfGuUwiN+ZeQtHB54aeRkbOq/CW1tRPGKGKGqczG
 2hMvA2lvGLaBn06FHqD5bYidGxlM6giOv0uUtx8R3wsau8UUCzNwh6a/JV9HxajOdiOvYP6
 kRchkTupzM+RfGj/AxEoOlnldeWssIRnYGe+1Jfh4aZcdCa7o8ygfg71Vulzj8kKk4K3HEu
 qmfCGSf8ixU/zEIg6oG0DBj56ZCg5wguoYNxgSknGbBIWoiVIlc7jZeNo3VeSIBl5IlyYEC
 fmyt/kA9dvOJyx1wVy3FMCXJi5In3yO2z+Ul0+MIZAJLGhMkld7kr8druJuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796596723; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=hF6oHPUAkLsJOPVzBfaAghIYxmRiAYQNDTy455hqb2c=;
 b=l+rgxvNR1NxT6fLwwF5Q+qKdIUFYRPZsHztFItjAfz4sPFmkEhD2A+23Ogk7h8AIZA9FQ
 gdQWohinvisBsOf7dJHxaZfQP3EWa2/AUitUnuQ57oP1NUHO5y5wjvbm+WtPZWN/r5WXxWS
 WkHCKH4XiWaspyizAigSDj4BSu/Yk/0CMMGWk9uBnxtYJDiwuECe32JIWwKzqw/8JxQ0iZ9
 WGV0tOHKDn75Z9m6jVwIJj1ZK0BWUdlu5vMy9mzqcNblSbY6YJHef1RhvGbbIVXmpJanGFP
 LGMuHePKo0W0UYpDC2IEHpZfByg2QWiZVgJpNDLln670m6Z1zm19+0Dh4FcA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 4EBAC402ED
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 22:38:40 +0000 (UTC)
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com
 [74.125.82.54])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3D33C10EA75
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 22:38:35 +0000 (UTC)
Received: by mail-dl1-f54.google.com with SMTP id
 a92af1059eb24-1a2af4c8d00so3003848c88.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 14:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596714; x=1797201514;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hF6oHPUAkLsJOPVzBfaAghIYxmRiAYQNDTy455hqb2c=;
        b=h2o5C83WfGA4l/UUTLcd286L5v7VzhquTx01yf1+NPDI7lEaT3/p88SS2Havex6G23
         w3AmPRirwRGj4aYG3XUJGpciT7Tuc2RiW7awW/94E9rxrPLIqvSS7hoexaJwzMcL+ids
         tinpRNFoWZv1jNgR6sKePM/htG1jSmIendlZJqOXnc88Hpg9gvNhEKzcgSNT662LX0Fc
         NVSbKZevVhl3bSazQhCObFlcqPR3pMLtSaXfPLs9PEKE2Q1PVkfZ3T78w73pOMH68JEl
         ujV6oMUPU1ssPHJzGPE9CfxVwegBYGAg6hKj6Bri2RyEG8sTeqJ+t5cJIInaBEdodZwo
         WlZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596714; x=1797201514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hF6oHPUAkLsJOPVzBfaAghIYxmRiAYQNDTy455hqb2c=;
        b=NGKP1XRkA+vonSFve17zEgZEpmRiHfP/4oPYfCQx4rW0uF+InmGWVvc2iHA2TTnT4u
         0na7Qz3yHuuVhdnPMCEY++lX8DeJ0syMEYbqnJTUSZK93NeFtMxPVAK8dBI27sTper/y
         KBz7r3pc1RyAYrtvlFXQRBar/4+41t0nAFrjiMnPRT4fUuIcgMevH1OX5G7ffvOz7v2l
         +sJl/A6UG9u8IfDMBH9b+MV69z7btyJkJ2DK52hMUzi0VoJjyxRcuWvfsTcupKWg7mtg
         e7hJkM0YsNmcFumMrljAYqbndHPM83GF6/X8SD5HhJwhR0tbH9i2AM+rAyAZD7B23ZQz
         hLww==
X-Gm-Message-State: APuU4Z8Y17qeQ+yCYugcUSJFqALqRApiunLQ7M3ovohFXjOpL/d+8Wb/
	USR8NhmQTxWvOaTN0GSTW7GiIbVCkiq/YcPLhyDHhO6NuDQMmSNkSHh7pf1VOAlU
X-Gm-Gg: AZFdTZfdpGl+S4iI6yWLGyWHKPbNoDM97BN9exTlF9o1nAYi4Px5+qTdZAoGpU1u2qF
	OsCMy1mqyhNCA4MGvVS1Vyz6BTTBM96kgJCiPwXNqsz1t16sUZS7jvYzpXOCbllrZDMlr9nhLoj
	lJy2q22VXibmXId79vnRjLlmRBT2DZnQaCbmOXgxR8Qu0Ipcbov5/9r6wwXYwjlGPmLqZdAhZW0
	ZuZlo9Rr0VgPTUVC/ccSaOrcIrw7MXECw5APqH8d0LUV+5Io4AAqYSg9K8y/eBUrLiOiFWu/sil
	DQ+6vGj4Ns7Oh3nKQJQ4uLvNXDVrXDyV7Y7vVrTHq+5zALgfymRcnfH1zUm6gavSX5qiCkSARNf
	60ntnCIJEl/cV0YMLOCFFYQDFMyiwJ3Ji/qVUifnt3ZNyhWz+vzJl+eSa+FjM15lMJqyk7VZ/GD
	tmfkLn6oJhV8h96ka8Mmbng8ZeY0jsD8nZJoZzmbptkrkaMBZcTUI2DjB4qs0nL9jy9eCPN7vnS
	ccl+E/q8Bx/wjLJWjnEenPvsw3Pj4jO4NKAZvRHnLg58aE36YCB9hNqbvm8BuH0GbCqQW7fje0x
	C7uq8RT9iPjmPjvaI8BI2C1EWQpjO5ym00sPJg==
X-Received: by 2002:a05:7300:188b:b0:387:2030:3894 with SMTP id
 5a478bee46e88-38752198ff5mr13392508eec.35.1796596714364;
        Sun, 06 Dec 2026 14:38:34 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521e1c55sm31789309eec.16.2026.12.06.14.38.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:38:34 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v9 0/2] drm/nouveau: read back hardware mode timings on probe
Date: Sun,  6 Dec 2026 19:38:26 -0300
Message-ID: <20261206223828.18686-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206215645.7569-1-muniquefeitoz4@gmail.com>
References: <20261206215645.7569-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: D4L7TE7XO3TVLSPRL4HBIHQOC574CMPI
X-Message-ID-Hash: D4L7TE7XO3TVLSPRL4HBIHQOC574CMPI
X-MailFrom: muniquefeitoz4@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Danilo Krummrich <dakr@kernel.org>, Ben Skeggs <bskeggs@nvidia.com>,
 Simona Vetter <simona@ffwll.ch>, Munique Feitoza <muniquefeitoz4@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/D4L7TE7XO3TVLSPRL4HBIHQOC574CMPI/>
Archived-At: 
 <https://lore.freedesktop.org/20261206223828.18686-1-muniquefeitoz4@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds NVIF_HEAD_V0_STATE and uses it in dispnv50 to reconstruct
the active CRTC mode, mode_blob, vblank state and private head atom
during probe when inheriting firmware-initialized display outputs.

Changes in v9:
- Pass `acquire` to `nvkm_outp_inherit()` / `r535_outp_inherit()` so
  peek calls do not leak `disp->rm.assigned_sors` on GSP-RM.
- Read `PIXEL_DEPTH` from pre-GF119 PIOR/SOR control registers into
  `nvkm_ior_state.depth` and expose it in `nvif_outp_inherit_info.depth`
  so pre-GF119 DP readback does not fall back to 0 depth.
- Route `nv50_display_read_hw_or_state()` using `outp->outp.info.type`
  (`NVIF_OUTP_SOR`, `NVIF_OUTP_DAC`, `NVIF_OUTP_PIOR`) so PIOR outputs
  are handled and Turing+ SOR `display_id` is programmed.
- Bounds-check `blank_px` in `nv50_head_read_hw_mode()` to prevent
  `u32`/`u16` overflow in `blankus` calculation.
- Update `nv50_display_read_hw_or_state()` callers in patch 1/2 so
  every commit in the series builds cleanly for `git bisect`.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 252 ++++++++++++++++--
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  18 ++
 drivers/gpu/drm/nouveau/include/nvif/if0012.h |   5 +
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  22 ++
 drivers/gpu/drm/nouveau/include/nvif/outp.h   |  20 +-
 drivers/gpu/drm/nouveau/nvif/head.c           |  29 ++
 drivers/gpu/drm/nouveau/nvif/outp.c           |  37 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/g94.c    |  17 ++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  78 +++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  71 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  69 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  35 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |   4 +
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  57 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.c   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.h   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/tu102.c  |   1 +
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  35 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uoutp.c  |  16 +-
 .../nouveau/nvkm/subdev/gsp/rm/r535/disp.c    |   5 +-
 24 files changed, 715 insertions(+), 101 deletions(-)

-- 
2.56.1

