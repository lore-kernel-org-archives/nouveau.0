Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6643C606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 16:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLYXbS/G
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4F18D10EDA1;
	Sun,  6 Dec 2026 16:02:38 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 3D45E404C0;
	Sun, 06 Dec 2026 16:02:33 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796572952;
 b=BkL+AzSqrYHtbwjnJRp7tetmzWMUW1FFgFv7bTDjnp1Kg50Z1NrO83i+eb8OYRqPbKi0v
 bDIFOro1N7tWXLYx4I1l8GHyIqK0Sy/LlhfA43wGVy5Dy8xN/u1B0E28Wnpk9J2caq3Qu7F
 2Z0HT9mcpypzWrI7EFxbgjco31S0mFkuiuQfU+eUiL7xlsSPG8JnGzCYa1MlrjkCbHTHzHT
 GwK1XN0tnqMJMxS1to7RYkBYddQcKLCLC8WpNSpwYybiMdlCLiZQubPFDsiSgR81teC5/b9
 MC0Z/k5bDfFdqT7pGHP6e0JvnLONEDqlC+zdfPLi+VhXqRlkAfgNiV/VJcVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796572952; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=eKMPF4x5BMWeplWCrL0dyIRaZhq6ejhv6G+liaZte5s=;
 b=WHOe/8B29xSTP4+dFLF39PVuHf+VRaRs/2juwsUbtKZ+67KxWDwZpRX9ajF3LELr1Pp3P
 81gT2gCvldZJDS/92rxwndlCZmVANWBW7hSbTyhIYek5/tuZncVePwJQGQRNYfPc8qKe+yt
 xiaUEBS1c5ch9gAVrKsp29PapdTWrAhzj59a0G61bVeND4XE7mnecCQOw+8Yhn3MOE9jXTE
 MJQd+y1DtcvbjLGY+vwPeiuuanbj6Z3ZIMT/U4Vh8F0tIwkrJO6tVd4Z2ZQdX7m9zeP9zVn
 ftjJjATJcwyg6/Kg6oZ/wQqMjOGJlKe3I5wHlWpPyhalXIzAxeWR9PLPGMvQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 9DDA5402ED
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 16:02:30 +0000 (UTC)
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com
 [74.125.82.44])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 8BB3310EE21
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 16:02:25 +0000 (UTC)
Received: by mail-dl1-f44.google.com with SMTP id
 a92af1059eb24-1b5ade5e0c1so4275313c88.1
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 08:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572945; x=1797177745;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKMPF4x5BMWeplWCrL0dyIRaZhq6ejhv6G+liaZte5s=;
        b=LLYXbS/GUKr2TWGoyZJ90KOXA3ev93mxQYt2SsgUGflawygq68sI3QEbSYfVE77h7B
         cXBT+LmT22aimXcyvAooyu9WsYKWxmYdEmo35SS/5pBmCTxoCN7kpwJLXK6tJkzRWD2n
         9k7sDZE18wOMJ+ksh9PqQXTtTdpr0Ij66y3oz92LGDRHNRIvhLoG8ywmVnNmrmqTOHLV
         oLq9E7U069/SPTNN9FUr7NPEv6rbMNcWDg56M24j/5dE6Z4QNCQpdck09lRhtUBk87hF
         ko+nHT6btc6NjS7kh2ewCGBMEfw5oisIjiLukozJgokMRd4a1feMEiNoesRfWmCD6ZxX
         pg1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572945; x=1797177745;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eKMPF4x5BMWeplWCrL0dyIRaZhq6ejhv6G+liaZte5s=;
        b=zxVMaeJJuh6PSPTmVPUWlLV1MeUFRixMwL8EfG+VhNEpCPqceiMyrTGG6EzV66/khm
         lG6aprgw7IJPtdxRKcdgV5hBdvN5occbdL3erO3ZBawRwa2nom4wxmZvB8SS44a6yynW
         QWmj32EaGNemNkSmCScyOMgwNlEh1JaF9ORDkfPxZ9T/b/oTOlhJD5jan/bI9eKYyD+1
         n6bxhNRhqASnQ8c/BCZWqHXZIyCPvlHLAn+TVjqdyw6tB43MBT9E1J2cTJM4VjM6K014
         O64VwIfgw8BxNnjhvy5BOzz5yicdKXYlJ5Rt4uL/Usn1DWAfXKdPUE5zL+FNjpvuvtNQ
         hOTw==
X-Forwarded-Encrypted: i=1;
 AL+hErFBqRPqOH2eT7q78Ei+m+RkeeDRZ4Ur5sscj84Rk2W02UqqLx7V6zUOTVlesR6YftEBGvoSR889@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEHqGFfqkg2Thyr2usqwFeB3nyoJ+w5+TSsdsbBk30DLYWoXMLF
	VdeYoyCSKSj3WS5J6wI/BYY9lNwfvRPdO5450J4o92aQCOxBWiFDQT1D
X-Gm-Gg: AZFdTZdkt8WCJJuowUERP6k60lcGDHCCAY/t3h5nMGqgKLXK7QLgwZze15kKpk4mlzA
	Gjat8rqIktEwa99ZB1LP3QDqoOqrd8dAm9jXXyWT9/X/T4DNPgSoZz3oWFKqc9zbRmYJJmtIkdm
	kpgTVzuLA9S6R0rI3S4O1B7ySk5akkQgfKC9dwZbd2H8PA87n9FPFcPt3VCDaxe3QsOVnxyKmvf
	gH3Kx4xmj9sXDLTzZx+Da/FB6ww7u4n2hOx7rGwOXpLJhvW031IpnQHxfgujKvcvcWfLCdtPheP
	Av+Mi5gJKV8K5D86N1ybj4IkZs2Cdtlev+c7UQQ2nqTdqWcnIhTy9JOWN9oObH4mra7f/XYKgMd
	NzDfvwMI792XhIkq+9lQbFs00EvLB9lNx4d5tGA6R/LajB4e3nAfNSBxsBeQs38h/fE4B6regZ9
	gt3J79H6/3c+YHgvhxcsbCQU88Ti/6PTZJ/UIMWZ4WgGlwlUNLTQ7E7tC6Pv5vXu8QwRzCbdct8
	EMTzDRzd2u9ihsEj2O6rUkFPWhYDqBRAVfYblWZdpBcQSC2NVH+xvwQA+qGnQIzCvYMv9RGHm7C
	5mhSrffeKB6LU8W9mbRzBl9g9YnbnnrYR+7IRXBtmoRT32t1d5LDdcOn4yY=
X-Received: by 2002:a05:7300:d406:b0:386:b006:c8 with SMTP id
 5a478bee46e88-387521ca799mr8270983eec.35.1796572944458;
        Sun, 06 Dec 2026 08:02:24 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218bd23sm33058366eec.8.2026.12.06.08.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:02:24 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v2 0/2] drm/nouveau: add initial KUnit test suite
Date: Sun,  6 Dec 2026 13:02:15 -0300
Message-ID: <20261206160217.108624-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
References: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: UKKPKHZVXIKQ5R773KHXG52CTQ4PBLYG
X-Message-ID-Hash: UKKPKHZVXIKQ5R773KHXG52CTQ4PBLYG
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/UKKPKHZVXIKQ5R773KHXG52CTQ4PBLYG/>
Archived-At: 
 <https://lore.freedesktop.org/20261206160217.108624-1-muniquefeitoz4@gmail.com/>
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

Changes in v2:
- Pass a non-NULL nvkm_subdev to gt215_pll_calc().
- Use KUNIT_ASSERT_* before dividing by M/P.
- Verify fN and reconstructed fractional frequencies on both sides of refclk/2.
- Build each test file as its own module to avoid duplicate MODULE_* metadata.

Munique Feitoza (2):
  drm/nouveau: add KUnit tests for dispnv50 head helpers
  drm/nouveau: add KUnit tests for gt215_pll_calc()

 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 drivers/gpu/drm/nouveau/Kconfig               |  10 +
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   7 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |  10 +
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |   9 +
 .../gpu/drm/nouveau/tests/nv50_head_test.c    | 260 ++++++++++++++++++
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 +++++++++
 8 files changed, 421 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
 create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

-- 
2.56.1

