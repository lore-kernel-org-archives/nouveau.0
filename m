Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF625606A33F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 08:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dysw0PVe
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 18B6210E936;
	Sun,  6 Dec 2026 08:51:04 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id F0A21404D5;
	Sun, 06 Dec 2026 08:50:58 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796547058;
 b=aBZhjh2A6ZrjCXqO572Yyhw8wubahmvNCMQnJPIjCPHJc1UJynSzP65nOGT2tkyZBe6t6
 4gyfsntpfIB2evyVo26EYwCk4kzN3saXVHSABrWJVZY7+vIb3R/4m5uyBPR1OQ1MGzUsGuT
 K8ncujacnQ3QOBz7UGgbHj4z93ZKxaYYHy1dgso7wn82RJzJgs8irWSRQ02kzFdhhJ9ofHG
 2r9MMlqaxWeNHpeMvKHt0cA8hC9EtxNcR6NopiBzCTqrtaP7VHC2Euivm1hoIknbwPsqDPQ
 a+aQCUw6r8mBqJLgMbI31lJ5icdyZh32yfq/bRms58aGTiA8Jptige8HPHMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796547058; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=XFXuDjVrvAuDixt7HiiV0aGNZ9wSdjWPdKuK5fmJHxg=;
 b=xmZJjRDr4PrdjlE7hays6KQgTe+NEqKalzshj+Yr9BkBUmghWbMFoHqWuK6Vc+nXpwtex
 rE18H2VoGbJUhalLxokYC4IUEHzXonFpJbIOxtHSaxirJyU/o3IJFMoDh5kTVdKJy1FR0Hs
 vlQemdkt8zXOUf2PNQjROoV38WdY6R7DXHHasprAk07c1/Rs4OFBom4FK+1cjpGeAobT8ov
 MVJrMnSqBBGfp8dlCAoaklGDo/htxvODm/RHPq06Iri3VACe0sdZRu/YbwmidrOeleHBgq8
 hzLL4IMk6m7V/EE3HrKCMXZpsbZ0y/CTbPQLS+cahavBxiKZQ3IdYeEWLQKw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id EBC0D4044C
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 08:50:55 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
	by gabe.freedesktop.org (Postfix) with ESMTPS id DB7BF10E2DB
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 08:50:50 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-387486ad5abso3871733eec.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 00:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796547050; x=1797151850;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFXuDjVrvAuDixt7HiiV0aGNZ9wSdjWPdKuK5fmJHxg=;
        b=dysw0PVeZQp1Vv8KfLaZAXjiZN/7HMuyNWAIpdz73cOYqFQXOYc+yS4OiEYGrb4e3j
         Fn1D/4Iju1SGrAnGn54ZtKcSOgKue6udZSfn9uf0pNxu8L64oJOyohv/W9dAmY0LL8+G
         4EE9Wf12RPUnpuQbSyV16Spqq/8kjfbJ/w2VdliDvAU+rU83y/AOS1w6RswdMbwjQNiB
         5XRETZVyheBbrYGI9hcJ7yzrHL47+Fm6iYW9TWsxqLZMoiu3S06sDIk5VzVJ8bLoYZVM
         mXgLEmn7wS920osEmI+GVEOl36ZxYjjtGsDhrrCclhcDtHtMr9J0h/2yw/WQXKH+avkI
         4Bqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796547050; x=1797151850;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFXuDjVrvAuDixt7HiiV0aGNZ9wSdjWPdKuK5fmJHxg=;
        b=0J5/tUXDTmqukn04fkgdHFWFCoIbmt7yMB2jmSfYvrZAzmFI1/+5uCm8sJCI9XLLwv
         +yhYvefL51+GFC2PYUUiIrWbfQrzlyDlrC5hBD3jUiPwLihYVukm1CNjIJc98DE+pWCD
         0yMm5sUmMVU91J6poM3mnFUay4eRIyKbGrYSCKHLk4s4O2MoW0Fk48PSNuNN7dKXwXZE
         UiAlpLMjar8Ac+mf1MACfmX61/a/r376aHWwFBEAPlQDhtYwiMZPrxjpbci8wejGNkAd
         iZAiS4fZuseukulPWQjYd3BRKT/PTi3bAuuiQYF+8bhFnNWXUsubFjcb0Y1dbeMzh3nh
         0vSQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF3zec0dfghgNYCx6jkO3fFNLJNoY6k0r9QA3/hN600UwdAteOqfBlzOVFFct+JMFxQVjdBQfST@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHggWQmTo2LW5IKOGXHPdnSQMu5x3jmcCHr5dJvfl6hP+mt8fD7
	CVrFI0wgfOSNOBQqUfTxOFySDKu/hwCe/w1brBLjEQhlqCsIC6yE6tu+
X-Gm-Gg: AZFdTZdBLXQPxDU1HdGyMRdgYNR56zv3Ti7sqlPiLd41nh3TiWlxjjFzro9PDI8ktGH
	5qVdVYJZubefn6jgUxyVfF/o2mXuThvcjM7IXsWdYIrI2VDuRCjd8NIA2LTX/SsioG3mLBSGrEu
	F6RDkQ4ysUjQRan+UWk4d82RkLdYfxHnZqfjWSdOzRiBb6aotw1D+BISffejwt9rpCZh32tGb53
	I0Eeex8DW4aSvn+QracXzC8QvOvxOevOL2V9k/DGECZuAb9VnVFiXy8KG7ONZp5EN25DZ44G7Ri
	FB+fRFI4iQA1w/GpqDgFTqyo6lv2anmqocRwwgRb8Tfdeka1QS+nugTw+W6g5V7JrlhqlsA5g3w
	Rzv1rfbIZrkfl+bp19Iwb75vK6TKExz1aMDqiXZiUq2T8+Z13vkhQO10dQ7zyJ7fI8YFU1DO/l9
	Xi5bdpWZ9pdGVt3uC0hPL0Pi0zz/YSKB6IGJfmZj9+pRNPGKzW8wqx9jZwXG4IXKWd8EyBvZnQt
	oICQJE7z8jqN/80OdLAr47u33Wsrhcb0OctmFsev/HiMrJNRNuekcABZPiKMfqL7PzIi+XbCQpY
	RmA7DGE1N5/PCzFXA6E7bAxMEqCX4xk9Uv+Gfw==
X-Received: by 2002:a05:7300:4351:b0:383:71a:2b14 with SMTP id
 5a478bee46e88-3875216184emr9340775eec.10.1796547050110;
        Sun, 06 Dec 2026 00:50:50 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38752211137sm29570328eec.23.2026.12.06.00.50.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:50:49 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 0/2] drm/nouveau: add initial KUnit test suite
Date: Sun,  6 Dec 2026 05:50:41 -0300
Message-ID: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: GFNIJY2UC6ZEOFGBY6IOKVNVB5ENVXLR
X-Message-ID-Hash: GFNIJY2UC6ZEOFGBY6IOKVNVB5ENVXLR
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/GFNIJY2UC6ZEOFGBY6IOKVNVB5ENVXLR/>
Archived-At: 
 <https://lore.freedesktop.org/20261206085043.76059-1-muniquefeitoz4@gmail.com/>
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

Add CONFIG_DRM_NOUVEAU_KUNIT_TEST and an initial KUnit test suite for
Nouveau covering dispnv50 head mode/view calculations and nvkm
gt215_pll_calc() (9 tests passing via kunit.py).

Munique Feitoza (2):
  drm/nouveau: add KUnit tests for dispnv50 head helpers
  drm/nouveau: add KUnit tests for gt215_pll_calc()

 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 drivers/gpu/drm/nouveau/Kconfig               |  10 +
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   7 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |  10 +
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |  12 +
 .../gpu/drm/nouveau/tests/nv50_head_test.c    | 260 ++++++++++++++++++
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c |  99 +++++++
 8 files changed, 399 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
 create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

-- 
2.56.1

