Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2882A606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 20:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gN37v5HQ
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D5F2110EF25;
	Sun,  6 Dec 2026 20:53:41 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 9D783404D9;
	Sun, 06 Dec 2026 20:53:36 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796590416;
 b=agqkhoDE6B3n2nsU/bfrTuh7SXVOtkZofJ+6Gvk+RyjKm5CUqIjbz/lc2OhjqGgD08Tc6
 Qxmr6oF9mMguqbD9W53Nr+AlxaBvWumnwS2Rfet1qt4TUz1757qhsnWGdu9aJ7mFWwTpJ9Z
 uCbyMEh6KyIC3l4VubNjuZyi/YRdWdJ/xvUmHsL3dpM1KX5S9DxrIb/GeM3/Rq3wtDsKRDN
 +rUDgiAlX+hLJSH16SGu8Dwed22myAsq8Znk657AM686cz/QTck2yPPuWXS+JHoDh9PXuIr
 2uq7f8+FckBnDeb7je+wWcUhtLeeqCDIh7ReyvSOxURkrXMILAVHdRC6rl0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796590416; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=utOPq/oDXAxPnThXNVSZWUP1Fd0b/arecz3lw2d7TH0=;
 b=tLLi9ozRrjOD8m4tsmaV7S8esBWiWXJVwzObG/M6LJYgmC79d9zRb/bulrxQjav9uBavY
 DfQwuk0DQKlzKifabjo266KJBqYLEH7fBhW1LEdCKjKFuAkZe1z09f3tDb+atQ9lBLre0ze
 /KxBrYfSdoXXFTvzW2IG1Tri4uXUb3/8RL45w7L40OEnrtTM8/b+SYCQRAW6fACAr4pOnjO
 My9dU5k+ET2glgSr0+isuDllGqADC3tu7eQPg1B3GdFQygWlFP3lvYCMZvyHdjVTE7YdTKT
 pyFSJdiEpbvT+Sz1JiknATviRbB9xuGpkDIZkaB1HRTyPQP4FagzfuKep/FQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id DAD3A402ED
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 20:53:33 +0000 (UTC)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com
 [74.125.82.177])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C97BA10EA17
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 20:53:28 +0000 (UTC)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso5957485eec.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 12:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590408; x=1797195208;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=utOPq/oDXAxPnThXNVSZWUP1Fd0b/arecz3lw2d7TH0=;
        b=gN37v5HQNsdOlG1hFwTf49NbLfCzs1TIBjR5avXKkGg6SPfjWhSwEUuqaC3fWxPEd1
         MArR4jbEU6OXjztiFEDGWbOuXXxN3BgPlrg7ShQi9ekr54GmKJSb2P8RGq3eFmXvT44J
         wmUtwiLeaC/FnbQaKV4SvTKVRWfd9kRUMCU2JJPo4sQaHuxQSe1O9kheZ2KfMOrokSoI
         MSb76PH8TBP0xakcOKwlm176+LokNub3pXnPzBWUL2vtx45XPaVgbBLFnqUkJPnG+1NN
         pwTig9IX2Ra+cV4JfOFy6x5s3Qerzx5mvqnK8t1SbULAO5H2n9ZhlOgy698aXEBJFiNs
         sLYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590408; x=1797195208;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=utOPq/oDXAxPnThXNVSZWUP1Fd0b/arecz3lw2d7TH0=;
        b=nd3AhcHR3np9QqLHfLiw6xqoSb9eRkmgHwLvUp4uewABOsoWIv9Qmbjs0ZqceIYFGm
         Mqu/h+CAQPYWhnQ2fSKThxsmmydwRxNFIFJuEiNtT5ezuhswi/YVFgjbjMnEJunooI0B
         VH6SqjWlCegRBF2B12uMyLXrjXSJetwN7Yn8tpnuyk6C3wPH46RuSnN+DnHbtMuxZHA7
         gF55g1pNnzdgQCTbwoyNNX3nvfxUrGmjkkPgQNjNDkBGlmXWr7BgjIjGomZlxp6CZbHv
         GxXG3n2nNaKIOXu67sRl+GjKvbtIQ2HNOV8B/X2essTK9SJgh7C1kkLEo+IHGDFhoOvT
         D89A==
X-Forwarded-Encrypted: i=1;
 AL+hErHI9WdDATxE9H0e+mqLetEb4bsItvbUKrkJNirDzmbPxirXoCn0SHFjTe4uxZP+b6wBZduoHjdv@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGhBtofX8UuhDtR6S8eRbLKm0k2IhRIXkCfs+BVULv7psRHWC1L
	Q3wCC6fklMTK2lR69uYbSz4bb4kDsi1i0Eo6Y1rA8zU4KDT7V+EJiTrO
X-Gm-Gg: AZFdTZcH8W/MLATx1TuVdAIulyFmvSJ+3gpz/sCPAnadCLFO4KkN1OLvflpQvQQVJT3
	Q+D0cfCtxEYAegnHHybnt6AshPbU926aNNY5maUmCUjFa7XjX2Wrmcat1WHuzEpdxK8oEIRbGPg
	8rmEP9bkM4f03KxWFhKXDvQicrexTHkqqzFWNpFgo1QSFHOEqujDuKfK1xl0FIC3FZugBmxyVOr
	OTLBYe7GQSDkTW5jY+xeXxwR1p7F6+hbdQ4TYuNFLvqq1RzxaMa8DTAgLfTed2LlJM2De1+DwGr
	HkVF0FanhANQAllXolW9ZBnq8Bbo1ucb+KpbP5Bh7X4UtCYoFBL3cWFXQDJIb+HLT5cQ9l8sGL9
	86irKOrZPk+iDJV6p7V8m4Enc4JVo/6fD0DTOXnipGw1cDCGmFjtDw27/GPF2JvtaL7DE+0UcLD
	as/7VGtOwgepEwT+sMQiaYNqCqW3TP8HPLGjM9WzqBQnOC+9toGrsvxrZ/WM7opO7hJBzwD3ZFZ
	A4UUF6Ho0i19MtrdVvf3/jNW3uGuec8sJmLMS7dDtePD3jP6Ut5QQtOUgnOFZGeVKlUqJWK1xi0
	W47558l0DNnGNDBhG8r8IyjVBwsJdYWlr4J3nA==
X-Received: by 2002:a05:693c:88c9:20b0:386:a0c0:5e59 with SMTP id
 5a478bee46e88-38752127c2dmr9534787eec.20.1796590408005;
        Sun, 06 Dec 2026 12:53:28 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875221a4a3sm33911809eec.24.2026.12.06.12.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:53:27 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v7 0/2] drm/nouveau/dispnv50: read back inherited firmware
 head mode timings
Date: Sun,  6 Dec 2026 17:53:20 -0300
Message-ID: <20261206205322.6106-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206201457.19052-1-muniquefeitoz4@gmail.com>
References: <20261206201457.19052-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 4F2R66UJ2FCTYFRNWDXTVLWKB7Y7DPC5
X-Message-ID-Hash: 4F2R66UJ2FCTYFRNWDXTVLWKB7Y7DPC5
X-MailFrom: muniquefeitoz4@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Munique Feitoza <muniquefeitoz4@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/4F2R66UJ2FCTYFRNWDXTVLWKB7Y7DPC5/>
Archived-At: 
 <https://lore.freedesktop.org/20261206205322.6106-1-muniquefeitoz4@gmail.com/>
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

Changes in v7:
- Decode PIXEL_DEPTH encodings above 30 bpp in gv100_head_state() and gb202_head_state().
- Avoid double writes to state->or.depth_valid across gf119/gv100/gb202_head_state().
- Update commit message and comment in nv50_display_read_hw_or_state() regarding error handling and pre-GF119 sync polarity.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 146 +++++++++++++++++-
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  18 +++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  22 +++
 drivers/gpu/drm/nouveau/nvif/head.c           |  29 ++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  67 ++++++--
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  60 +++++--
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  56 +++++--
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  33 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  17 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  30 ++++
 14 files changed, 468 insertions(+), 47 deletions(-)

-- 
2.56.1

