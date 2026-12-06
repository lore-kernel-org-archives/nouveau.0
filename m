Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86238606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 16:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0vlvnO5
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 682A810EE58;
	Sun,  6 Dec 2026 16:42:33 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 54B7C404EA;
	Sun, 06 Dec 2026 16:42:28 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796575348;
 b=k+uYgE3X83vxOc+Wzr2UoR6sCKEWY89+ALB6pPg8RkeLI4urYzFic8X2M4n4uxVUfmIXj
 3+FtjqNtTJtv3gdi0FVZITLJN0y/ZhPhUCPngPh+g2tnmKMHTSDFuNj0a6jR/Seoi0QomjR
 qxiDT8d+5Gchtktl+Iuix0ct/7+REGfZzJ9DZfq5vIBIQLPiqahebyuhn/dRxel+eSBBdlf
 rftG+N+pinKm1BWqQwvJlia1kSGaHv2ne2S6jrkuA9+U8kbnTAR746XkiiRLJ/5ShjT3qtF
 Z2oh7QK+T9/5vsTsDcJiV5P8R/fpveuUx1XpefO/iW7+tfuAhYPH6sxSouuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796575348; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=jyScFJJ6B7hmENjphWDbhcDvooz1GD5CcA6dQ0iDWlQ=;
 b=otLy7cFx3+RxuQ25WiQ6+PeOFsLsRUT2tEA0amuLZcAMv9uGL8/rnvOFpasx97MKMfrCj
 w1p8tbvXyaRxkjx/ZHHdCoNSMFylNWUGA+dXeEmUMDOeVTsiJ30GuG65DpHVBmcbSDseDXf
 lBlhR9jJ8GELo9qs+RLr5QuivYjnRGbzcye70m7LlaAvq67XYQFTAiBc/4LaOPoY9g10dJN
 SkUv0UO8xoNKv/eQ3fEE5mUIoDGvomY151OOgOPK//ZrvzyCcblCn1wJt4M6/a/3CKhcZKM
 sTPpp5iW19i1lzStPQ7aKXoMg2lNLlG6Ygwk6pIbu5y+02b9tPbbvQAQdo8w==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 69C25404A4
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 16:42:25 +0000 (UTC)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com
 [74.125.82.179])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 63D0D10EE26
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 16:42:20 +0000 (UTC)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-3866a784546so3550259eec.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 08:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575340; x=1797180140;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jyScFJJ6B7hmENjphWDbhcDvooz1GD5CcA6dQ0iDWlQ=;
        b=V0vlvnO5pSpVZPhEJgqB55L6U/Db3+3pKJiuRTva7Ct9kGB/xCN8i741n3Lf+u5Dzw
         rFH92cmhl4kHWgMJ3HwUMH2Za5xKlHZgdPA+/v3FHq9Mr4Hsmvq7/+FTx/Un4e8ZBMGq
         ZmoeWfYfE2Yan2dxgTiq9vFRqHCA+5yCm3TIjXe3vI0GCnVBQbR1VpHnzAWor6Jjy+hT
         mfPb5fOlUs/UgtrUFzA/EzhLqtEi4t8rvdfcHh3ZVN8GnlvojSH4s1RwmSszoi+sZ5Or
         xfIcvubanFyO2FtOJ2mdo/BcVszkgBET8xw+ihIiAbaAo9kzR1rKQvayrSUe/zKjz08+
         jyFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575340; x=1797180140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jyScFJJ6B7hmENjphWDbhcDvooz1GD5CcA6dQ0iDWlQ=;
        b=BJ2TStlRAR7A6yL4oAxA/538hDhWqy3JGLGcJC6AUQThU2WukqOWfTzuhfTW8m0E0q
         UMii3Xn6M99XGhckkS+h/M2YaklWAaSgr1S5zMpLXbnryV2SJaS3NzuRqOOW2/eI/K7x
         ijSPSlfIgkkD/w18wF+9IYAqRKnKsh82IFNR0rN2bN2PPa3rARI9eVRdaM2IWvu0X5Pi
         PYs7eIdcfl6pc94GU420nROV53THm7C5GRhJ3cdt/CV8Z8c3PlBovhR0Pga/dHY7ckTA
         igS6ru1BKUeNU2ff1zpZQQxhIL+E/Grzrb4ZTfcDPVieGyKCk4c0irQaE+ZcLl6ilqmm
         IpLA==
X-Forwarded-Encrypted: i=1;
 AL+hErGotN49on8NBGByf3YbHx43NSSk3fPXGB/WeavA/GSTNGzbZkbuBcmBTXPfzrNS3qir5pvXDF+N@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHVH27VUz8P1703etUArxh0vBi9rLEPN8tC6Y3z4jQt83eifFuL
	7PQPnsJzaXOdeqfto7qB8/MWopr0UNrWRjmwtV1RbIdGf/QdKe8DhxFr
X-Gm-Gg: AZFdTZeeZDlXpyoXC56dMaTvUoOj9YdxqN9ZERYmFBghSOupBgCl0GhOW0ZRXubOCfq
	2bt7Ka6ClWHvOKImtDNTmuNDTy3VxEQ2a0vbd/Gg8FQL2LUrTWpByizkTOkKym1FxaNC89mAIxO
	eeNF0skxYnysRApvY5zqIdFOhdaO5pb0B9txgsXDwwJZ0KYUxc9lw/Ja9jI5IrS8GAGKk0Sy+hq
	2v8yhGKtyc8fOOUTNha05zTcUYgXhypuM3h2ryaEPIFGLUd6HP+QXNw1GoTjE0kIlqZnkVgWCWj
	HD3Icds+OMreWxaTH3oL4VczbzybcTs/05ARMxAkFYObZ9/98YYsg+wfbz5wXrNi5KEhSQgxGCr
	jDi5E7O9xm51vVAsfSyi63zhPmSycu+rLlzMRRG2432ZzpMTBu7Fv92FUDrct80j3p9ElghnmKC
	whffjzjdT5gggWsTb6O2VzssWBvyRQW777i2KQTEN+77vu8h7z41dSrOabmadegovJW5o91spXf
	EaXIEpuazEICjdFQkggpYk2Lxl1NA8lPWMy9eDYWEFBMpBxinp+DlhmurVY2KDfQ6TiJIfpZ8LT
	6nHXl2hvrYv2aVmA2UpiQgDO1RGNWZl9T9x1vg==
X-Received: by 2002:a05:693c:83da:20b0:385:cbc5:7eeb with SMTP id
 5a478bee46e88-387520dc6a0mr7719806eec.15.1796575339429;
        Sun, 06 Dec 2026 08:42:19 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387522491dasm34069654eec.28.2026.12.06.08.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:42:19 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v4 0/2] drm/nouveau: add initial KUnit test suite
Date: Sun,  6 Dec 2026 13:42:03 -0300
Message-ID: <20261206164205.172896-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206162110.136454-1-muniquefeitoz4@gmail.com>
References: <20261206162110.136454-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: KWZTEH24BYK6JJKVZT5DISJZHSHUDBIK
X-Message-ID-Hash: KWZTEH24BYK6JJKVZT5DISJZHSHUDBIK
X-MailFrom: muniquefeitoz4@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/KWZTEH24BYK6JJKVZT5DISJZHSHUDBIK/>
Archived-At: 
 <https://lore.freedesktop.org/20261206164205.172896-1-muniquefeitoz4@gmail.com/>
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

Changes in v4:
- Prefix test modules as nouveau_*_kunit and use underscores in KUnit suite names per Documentation/dev-tools/kunit/style.rst.

Munique Feitoza (2):
  drm/nouveau: add KUnit tests for dispnv50 head helpers
  drm/nouveau: add KUnit tests for gt215_pll_calc()

 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 drivers/gpu/drm/nouveau/Kconfig               |  11 +
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   7 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |  10 +
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |  12 +
 .../gpu/drm/nouveau/tests/nv50_head_test.c    | 260 ++++++++++++++++++
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 +++++++++
 8 files changed, 425 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
 create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

-- 
2.56.1

