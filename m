Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E33606A335
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 16:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C15zPENQ
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 469BE10EE25;
	Sun,  6 Dec 2026 16:21:31 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 26CBE404C3;
	Sun, 06 Dec 2026 16:21:26 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796574085;
 b=dpEvaX1SYEnuNl/ovpbZisJuKdJhuiApse2dOdbMDzD3YgzgAb4aqdlCN10U7T1Qot9ph
 Qx7KrbqfpDYnIERUWOE3f8uvyHhMLcqWYwxXECZbcEJSyfUxFX1OsQHS2SiSE05JLOlCoQ4
 6DnBE6o3dO5ZWtxa9n29/Aw4bCXOoDdrB6BfbAuKtUBR0EHg/Jh9nVmqQ7wMJ9oq4PuF1pj
 jPiM+tj73Kw5Ul2SkxnE23W4F1cwxCJPJyJtcXsL/7A8NdLjLF56Eny5VA8Xf1IvRbGFE+W
 cQIGui6nKfXMQDMUNDfDCcW3/tpn62gyLMJpd8JGT+J8fb4ripttzDPivBOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796574085; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=IiPrN/s5sVlxQsofqiFsDm8HmTSJQ1xxiBIN01Qey58=;
 b=b2YGDGN7RGbJKuJo2zGBYb83x+1KRbUfi1lyxzhB5dcNCHxc0qTVgpbKh56JQC1y27PuP
 C5iU1wyrbXga6e4ATTg01rf/kd9xbhksKilxveI93oD4McQ99sb+xclBoWpmSSfzU3ZPkJt
 nOeFK+P6lDOIPGeMxa0uM2uFxMv5cBsDAlAsgbg8+JGlCnun0soLvdBIlLUA+m6zdXF+ssu
 3g4GitiQaftMBmEEDztNTb+ZXATpwMcKe2aruRIfqSB57CL1Ix9yoMp1yoIiraWBEJGsJyz
 /B7sAsfQTBnOHDn39SzsldxTf8Kz+zEzHmNvaiZls8Y4o1dybTaNgirRKouQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id A28AD402ED
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 16:21:23 +0000 (UTC)
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com
 [74.125.82.49])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 902FF10EA39
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 16:21:18 +0000 (UTC)
Received: by mail-dl1-f49.google.com with SMTP id
 a92af1059eb24-1b589050416so2534416c88.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 08:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796574078; x=1797178878;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IiPrN/s5sVlxQsofqiFsDm8HmTSJQ1xxiBIN01Qey58=;
        b=C15zPENQd+AWyY6iPYJ7emal/3iTHtcsOAuACwnZ4EHiUhTF6mghkgzkDtfo5f2a9j
         REi7xWQHIeBICFO9EdGymG+r3s7hgz2bWyuTKRzCfRC3+RoPMCFCqvmc3BByUhCoalsA
         sDZeuDUEkooX1JT7rzMBq/NNvmlj8Faymt23etfxIkN71G8hT/3rV7LO5nmLEjp5DYgK
         O3X6Tmya1rPNwRobbvmcY9DQt8E6KR5gxp5zE2c9DksMyrbvT5rD7lYJXTeffylGG56D
         yu74++wr/ym2YS95VK6ns9v0z2f8mFzW4H9poKJU7pTzPtDvFm2Q58teK6GgnIQm/JdB
         tuCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574078; x=1797178878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IiPrN/s5sVlxQsofqiFsDm8HmTSJQ1xxiBIN01Qey58=;
        b=W5Qsdgfq/Mf760khL/8y48L+Uewjh7LGgdAW7rEsPfVCOL3s0C/UkYQGZ04qlwsqKL
         8mwBgQNNa/FX1iQibRoMeXC24K6ULWEDDBJxW5Y7qR1bkgSEjSAZsRMqZcRaaOPHGYuc
         AunJpEwfP2OJxw7gmVI7Hp42UKwNCKeJb9fHi8vy/x6iJaDHNKA80WZduHnHsuJjMyu6
         DTfb7ESOotIALxxGz5KqquvP2vs0A+utIvOyho+od1o0Bl2YgLejoVVDsO0tIHMAZSId
         AZYM9A1AzOX9MF2fsEpd67B/oEEhzGCtlXCNARUKTKc4oOcwpGYpw0Dyp/nKsLJaJ8st
         NgTA==
X-Forwarded-Encrypted: i=1;
 AL+hErGZ8K2UOEyPqjmJ3/qoL3gjv2v/2d9uN7SGDVMEMomZcPEwhTUVOfW+T5u8ZNuxbVaqcw/XdiA+@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9tllEXW/HVoA2u6SSM0vJEAw0EDstCbWscXjQRR+KBhRuVlJWW
	A+g+rVAJzTUaDjfep4dNDAE4bwgbplIk4MWBeI1tjlFI5rgAVzws+4Fq
X-Gm-Gg: AZFdTZcH4H5CAvR585a/IkbfI5jovIcTWF1p/lGjVZBdN+obCaWpYJkygX5TOyom6ok
	pc2JkTKYFJ6+iEqR3eQP0zD9MB6FoJyaLI8XV/0mxJGxpv3GBFizSO+YygN+j9yK4Um/BvNjBIA
	kVkHT2bEt4RRthwBTjV05SQk+u6GuZzBX1+Rt7rnS6hrB/vMupeFVTvevH6yumiE8e2stMte2c4
	w2XIBvGJFdLDXMk4a8hEyA90x1X2WeNmTWJEDmek2erwYpwE/Acm1obGTqgZ30VGhTo+cKeidTA
	r3fgsPiSf2MYFkafpuquoaQCyBzqcYldQfFCxR7Ydw0DJxsDwuOPHBBCBSqXeKCjHD2BuesVYuM
	/LmG7OB8miVPuanW4PqC0Ub0X0OiEQRomtuq6gJvJfY/BnoRLHX72gOkVQkHj1u/yS5wHO6KsoX
	RP+l5+g/rqNv4XpcmtwUjNJFp2daHEfL80ecb9K2ZL5X2XTu+teq1KrH2hysaEA7Ys0CnKzVn8f
	krBV+qqXglfUFPdBoBBXzKCZjZK84kQiql6uvUTRA118jQAFZmPyuQOXyKs54Q9Q6qUswEnHECg
	GlX5P2b5SjDi/nnvXIT4XRedtkZEqWZhrnTDww==
X-Received: by 2002:a05:701a:ca04:b0:1b2:6a1d:bf58 with SMTP id
 a92af1059eb24-1b5d7118c60mr8303383c88.38.1796574077789;
        Sun, 06 Dec 2026 08:21:17 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d646217esm24288716c88.11.2026.12.06.08.21.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:21:17 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v3 0/2] drm/nouveau: add initial KUnit test suite
Date: Sun,  6 Dec 2026 13:21:08 -0300
Message-ID: <20261206162110.136454-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206160217.108624-1-muniquefeitoz4@gmail.com>
References: <20261206160217.108624-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: E2BYUNPMYXVPTUWINXHRFYXD6BHWUFLI
X-Message-ID-Hash: E2BYUNPMYXVPTUWINXHRFYXD6BHWUFLI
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/E2BYUNPMYXVPTUWINXHRFYXD6BHWUFLI/>
Archived-At: 
 <https://lore.freedesktop.org/20261206162110.136454-1-muniquefeitoz4@gmail.com/>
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

Changes in v3:
- Update nvkm_pll_test_gt215_fractional() to also exercise fN >= refclk / 2.
- Mention nvkm PLL tests in DRM_NOUVEAU_KUNIT_TEST Kconfig help text.

Munique Feitoza (2):
  drm/nouveau: add KUnit tests for dispnv50 head helpers
  drm/nouveau: add KUnit tests for gt215_pll_calc()

 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 drivers/gpu/drm/nouveau/Kconfig               |  11 +
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   7 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |  10 +
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |   9 +
 .../gpu/drm/nouveau/tests/nv50_head_test.c    | 260 ++++++++++++++++++
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 +++++++++
 8 files changed, 422 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
 create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

-- 
2.56.1

