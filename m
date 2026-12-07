Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF11606A31F
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 01:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Axz3Qnl5
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 24BD010EB77;
	Mon,  7 Dec 2026 01:07:45 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 0B0BC404D6;
	Mon, 07 Dec 2026 01:07:40 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796605659;
 b=qZ34cZm0sNHb/mgFQaxPwqhAfwBNtR2NSl/KytgTb7GOj7K/L2ygUVpCf54wiqrTAgb/R
 WVu/RGhKlD1himGdYmMlobr+reNhUNchegHJpy7RW3L3cZCBXcBY1hLWNqAz6WJkJi53RYc
 xf94D9lQTI+iPAoqCiJwsl2VYD13h70LNSv2+dmKNQZAYQmZVcX8gHync8Gg2OWdTmPMBqB
 W6OXGkc3dBfWuN/p9cxSQ2heMKPFMKWfmcpCkyb1MABg5j9Sl6DnzFqwvnJritBy817p232
 eUxZC0zCK+o8nnEFSIz5cGIOmk16IItJOF5x3mjYb5FwefNyeBM4yP1EswYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796605659; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=vvP6JXmrGcXpNNHgiSqYj/zOm598uA/RQJn52QOkGlU=;
 b=anuQ5dM+tQUNTnU9eRjkIGi5rffhUOdu4Xwq1olzUdMyN12uGKD/uYtaZ5lkz48rgrKJK
 S5h9UDWNM6Zn7fAcoYhAc3l1D0PKk5AdV15UuHpRhmK3gIr9xT13znaXwqQSWRYx3INQ/hE
 Yefj0CqZZvvX64p48tzNy0oh+hXtoVynMTxBLsm+X7Sg6RwLSYwzeLk4S9/LfBR2zGBZ/kS
 GKrZIF7a2THSo61zzQS32ogbQ5ze2taUL7qZOqsKn+JyTS8+Ipnn7ICVb0nAhwCWGYLBzkc
 cyubAsl70VNx1luohO0nENRh5U/cd3HDmtzXqB7Zqs2GUr8qdptK7DOT+fVw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 2A41E4035E
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 01:07:37 +0000 (UTC)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com
 [74.125.82.174])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 1A23810E9A9
	for <nouveau@lists.freedesktop.org>; Mon,  7 Dec 2026 01:07:32 +0000 (UTC)
Received: by mail-dy1-f174.google.com with SMTP id
 5a478bee46e88-38699cf08dfso4239034eec.1
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 17:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605651; x=1797210451;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vvP6JXmrGcXpNNHgiSqYj/zOm598uA/RQJn52QOkGlU=;
        b=Axz3Qnl5jlcQVMUdIWhbJIEfLQivCfPyFbIIQioOcKxeM6FTvSoUQ28ZxL5mmt3WI3
         VWqBRu/S/RXH7Y6wJUDEpWGyFoVet9twbWFuCRGdMbkRbMbhNvn5onvbsUTq4oTsrJ3A
         8HQFnx/9XYL2S0SdwZpzggCTu9fPHeSCAuXqAcNG+eGaHt6CxeQwiwVoe9u/fKQHkHnI
         gqe0oMWzvvyAQMC54GDnlsu8U42gDPxu+1y6r00C5DY5XiQVBIQS3gy41CEAku/IxW8B
         expoFugndvO8R7K6WndGJu1Na8XquCLYBWKyKaMp/WCmkskS5rIuPt/t889fN32WQMpM
         DBhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605651; x=1797210451;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vvP6JXmrGcXpNNHgiSqYj/zOm598uA/RQJn52QOkGlU=;
        b=z0i8t3LAeodYKUb4CndHXlLRwMD6A1Jt/RUB3H+keq1iZl+xr2GEHOHnf9KO8EyAK/
         55aZ8iDZxXIvJsBfPwAmvop+hA/12PpY5hu8sOmZouyN6sN5R0VfcF6vITjIa4Et9RmH
         pZ+Or5+kDRlTK/cu+wc4lNZ+mgPKHytpIhyAG6l9L3bt3zutV2WVImg4bAISq9GyQAcW
         bFK9m3dmC8T2gx8xfSYLqis8ufW6gqt81y3TCswy7+I+RDvwnKfcU25JgPicBgg8Ruxn
         RC9aoMQIwLf8qiJH/r1KUXJrw92ZSiCmDUfOCLFoSx3np+vhAefG8e/iJTuGSWfiU2xg
         KNpw==
X-Gm-Message-State: APuU4Z/tW0ov3HNDF3pL3PdxxRR3AZdqoPYha5VPrIHVTyS9Lvi18aQy
	zlnylP4jTCqtSt7DvlBvkIQ4q/FUEbZJe8HaDQM4Y2mB1Yddu/ZMQo2EGbFePdId
X-Gm-Gg: AZFdTZfkSaGuuVR3Y6Q0amnV5lnrnHQF6BArag9r2OdbuvfuFGRD51WCY7gT/xQT/6D
	K/fyGdiB/9UXQ7QrdiDriVMsPStofgHYtmf+XKu0/EddTxMcAD2kEbISk0BVc22s56rEN7phwUw
	ct+6daG2CAhk2fxWT4yutRRjf1V/RHUdhExYSUNBJL802zoQDjzPSjkBGBwySGbxkUdnbqzN2Zx
	JLhMAHzC6aaY33Jvpan/ATWcjqlL618ZCulCfKDnNvLbUiRmG/7hK9iWOuFjfBOX6LvJ1WRW7eS
	rD5bGNH67DxKJc/3qyCyeHTphQIZZ2Wct1ISfNvvX2jhVS7EmUsjNbinuP1ia/Y7lPzEHdQwGYA
	YBLdcuYIRXG/Ms9iexYCjtshzrZBMFED/O+nuz+bvfMQgbuKnSsaOKwEqWu+j2OpDWqYM42U+bD
	k2Uvrs7qEmJ6hJeNphJddrWvKR2TMXo3qdl90c52MZsj+t924btM1VFXNDtv13EgCOAZmk0ZdK3
	uCSTYGgcXunyD9tcuqYHMLZYDUvvgY+ZN3oQG8Byk+szrj9HyxGuwHCpUeCPR9zZeik/kdOYNa7
	fs1/kn5OGV4Ca+4BPFcyFnbLO+GsWuLdK/KFDg==
X-Received: by 2002:a05:693c:60c6:b0:387:428e:611e with SMTP id
 5a478bee46e88-38752147b1bmr9735121eec.23.1796605651099;
        Sun, 06 Dec 2026 17:07:31 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38751f0f658sm40990618eec.0.2026.12.06.17.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:07:30 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v11 0/2] drm/nouveau: read back hardware mode timings on probe
Date: Sun,  6 Dec 2026 22:07:23 -0300
Message-ID: <20261207010725.4103-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207001617.7384-1-muniquefeitoz4@gmail.com>
References: <20261207001617.7384-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: FY24DCE237DODQFFCSE2R2Q5YETYJ7XJ
X-Message-ID-Hash: FY24DCE237DODQFFCSE2R2Q5YETYJ7XJ
X-MailFrom: muniquefeitoz4@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Danilo Krummrich <dakr@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Munique Feitoza <muniquefeitoz4@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/FY24DCE237DODQFFCSE2R2Q5YETYJ7XJ/>
Archived-At: 
 <https://lore.freedesktop.org/20261207010725.4103-1-muniquefeitoz4@gmail.com/>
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

Changes in v11:
- Guard `nv50_disp_super_2_2_dp()` against zero `ior->dp.nr` /
  `ior->dp.bw` on inherited DP outputs, and only override LVDS depth and
  link count in `nv50_disp_super_2_2()` once `nvkm_uoutp_mthd_lvds()` has
  populated `outp->lvds`.
- Extract `nvkm_disp_pixel_depth()` in `head.h` and share it across
  `nv50.c`, `g94.c`, `gf119.c`, `gv100.c` and `gb202.c`.
- Allow >2.147 GHz pixel clocks on Blackwell (`GB202_DISP`) while keeping
  the `INT_MAX / 1000` kHz cap for 31-bit `HERTZ` generations.
- Skip inheriting a second firmware-cloned output when `armh->state.active`
  is already set, preserving DRM's single-encoder-per-CRTC
  (`possible_clones`) invariant, `HEAD_SET_DISPLAY_ID` slot 0, and
  first-OR state.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 261 ++++++++++++++++--
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  18 ++
 drivers/gpu/drm/nouveau/include/nvif/if0012.h |   5 +
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  22 ++
 drivers/gpu/drm/nouveau/include/nvif/outp.h   |  20 +-
 drivers/gpu/drm/nouveau/nvif/head.c           |  29 ++
 drivers/gpu/drm/nouveau/nvif/outp.c           |  37 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/g94.c    |   4 +
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  44 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  40 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  40 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  53 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |   4 +
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  64 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.c   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.h   |   5 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/tu102.c  |   1 +
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  35 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uoutp.c  |  17 +-
 .../nouveau/nvkm/subdev/gsp/rm/r535/disp.c    |   5 +-
 24 files changed, 640 insertions(+), 105 deletions(-)

-- 
2.56.1

