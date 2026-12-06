Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A428606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 18:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igkl6m+K
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 80C8D10EEC2;
	Sun,  6 Dec 2026 18:01:28 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 090A340589;
	Sun, 06 Dec 2026 18:01:20 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796580079;
 b=jCh6lBGRcREPNnaWlxeUgfObDgjK//VluC+q+8zboa+aDLYU5W2uFCtF7vmP3iHuHLsO6
 iQyU0nyyoSJGj/Ktutv1fgsZwJxPCPXRg8wwMO6qaoBR5+AuF151DVwLvdAB491dj0kd+1g
 MfZue8/Yx18EsY2uCt0E+QMqYJd8CYzi7PQPM6KxYQbaPpkDZdFIUzzSrZTewhDw9+EwPdz
 sNm3U9NhybcmhQkG15ylOx76UYO1CcWzeEmEMSu0hxnby4JvFYYqp87I9/tdKeGygaXoH7B
 O85EpI7/PhE7qcZNQxDRlcbNuMj4UZmkHKX6PVXJn7qzMBQShBCj6Mw/Lr0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796580079; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=hnLQiyX02EMmi3j5tcTSeR98rr2ahLyPqWSMZmMJFvE=;
 b=qE36KFQUKt/M1menEIcHEbaokyWO5V4hOx4ojZHWgjX8vuGWrKznY/HFHH5zV8z3gbefP
 GVubgso64xs9LyexlS/cDZCtPKgwaBNkfLQ5Sr9cUFI1Sl4NXCURlsaEacmCEgwCb4fYJ1N
 QUnmL/6MkBF6+Qt0+UZY11as5gsIoFKvgNRgbxMVxkWXBezWgVxEONYljlnBk4oMMsUp1Pz
 sRqS/y/9hzCMNHsMXRv59YzgAETD6C+9xV5NTracOa6504QITybIPQdpI3yvkADA0n/8gi/
 8IR7mGao/JgJBvzuUaRhEpARxGM1vgrsGBWWZoUjMkw9rW4iAK+0oiPgbiQQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id CEECA4054E
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 18:01:16 +0000 (UTC)
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com
 [74.125.82.53])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C5E9510EA5B
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 18:01:11 +0000 (UTC)
Received: by mail-dl1-f53.google.com with SMTP id
 a92af1059eb24-170135e43c7so6672773c88.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 10:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796580071; x=1797184871;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnLQiyX02EMmi3j5tcTSeR98rr2ahLyPqWSMZmMJFvE=;
        b=igkl6m+KyJKYJfWDAsCP6fIv2zqj7n7+VAQ4l/4R7MLEXPqNZ5xl1qV9lnNU1SlBI6
         nEdLon/QioHJGsNvEL1MuKucNQ8qaXa1Bev3hJ4BD3Fj9Co4/M7G1ZBjckhKAWhkRrWL
         /WTRfihZ0LiYF0sMOxEaX0nRxykURQc6Zb2FoXF9pT+QySFwE1mR+Za5h17Y2FKOuvO9
         XTAcbXwKQjXMWfmWqR4Ob96SgrTyaikgc8ZDkiyKmWtehYdssujk138LouclV8k1U+gr
         ed5+d3nVu7QRSHfNBCWr3RG3iQWnVHHzf0VOaAqIemE3QiE2q2uJW3WCqZ2kdDiM7Glp
         g5Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796580071; x=1797184871;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnLQiyX02EMmi3j5tcTSeR98rr2ahLyPqWSMZmMJFvE=;
        b=CI4sLrdSPEL+2nSXdDoJKpSlIcN5HIKdP/ZH4A4JiLDERNXDNIU0QVu8QqHK9RiaM/
         dHm+h+fNz4P2zRD/5gC974nwCIhhRZ+ZdcI6hSmP9uqrQJ2CaRNCLPnyYCIpocDGmG6F
         HnQbkuB3FW9dKJ8d/abqnoRcGgLiWcWn3LJUlE3StwKZhnt+a/1S9jWVBqvE6uITeW8l
         ivTys4fwL0akTTl8bAyz/lylJEf6UfnHR4n15+WGQOdaLyhRo5MR7jRnXPVdiL02F5Cg
         Da6qujp8iHzwp3T2QHRonYg+QMl6X0Z1jFBqvXPovcgIE/e6dAAs0a/5fpbaOCARF1GV
         fbRw==
X-Forwarded-Encrypted: i=1;
 AL+hErFuYJk0EyY26dALgegSacBHIdjCCfksnYnVmK636e1Yzpsruwp1J0TIswCqJNfi1wF+/24Otkms@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEr9M79uw3urnMFrjmYQ8VStdOS/wr9zGnSNK1MBdPlCH3qcOxo
	iyK9972++08G8jGQiQQ2WJpp+gUcMD8mClr579eZCRz2clnFjF3deNpb
X-Gm-Gg: AZFdTZdIecUQdaqQpakPoObUt60hSuG1XHxtp49veIA/yGnk1EyUHLKh+izmCL1ELfv
	bg+v0Mgc4QT0CCZdq6CAA4FX/vvicHSB4FGn25vwwltztABUc3t+oPz/YRdbg55Zs8nXX1v9w/j
	b72arWuRqM86BSShJ/faWPUvLx+V86pnrUVC5iJZk6P09wRDtwSFtza1ZlzDFCSmBe9EMoRpV/M
	5gZW8cnLWsIWohcS1+USlBKqSobNFsXVeUy9cBML9UFhk5kZJeCpHZrMbKo+QjAu0gJn0coW3HD
	7N3rbMrDdJVbZkW6gWNsqZ4/QQnSzn0yW90IIc/X4OZ9isGFru0hjOR2Pm8q2AxZxO8ebIzuh0k
	DjRlFsPDxg5PkTHst5yKkZGzJnJCepEa1hab8rvFXZvPK9tx8W+pK4bWPLbEKffDlygVo3skQ3C
	WL/nNCvBErFIT0s+B0w02Czh+Zn9AaZ8ssv3qQFXAA2LwjlY+UsrfnvJB0YZyI9jdtd67wxfGCr
	x534nXIYvXryQzSz5FS6itBtgpniJfPsJgVmw1W675SzyVlFvLDEunEtHoFPJxMgYRFlStKhLuU
	My5G4/dnqnIVcU9Eian9WxAahYFVrLhJpjxwBA==
X-Received: by 2002:a05:693c:8843:b0:381:c532:3d88 with SMTP id
 5a478bee46e88-3875212ff71mr9368434eec.23.1796580070675;
        Sun, 06 Dec 2026 10:01:10 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875222ff7fsm36023443eec.25.2026.12.06.10.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:01:10 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v5 2/2] drm/nouveau: add KUnit tests for gt215_pll_calc()
Date: Sun,  6 Dec 2026 15:00:58 -0300
Message-ID: <20261206180058.4148-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206180058.4148-1-muniquefeitoz4@gmail.com>
References: <20261206164205.172896-1-muniquefeitoz4@gmail.com>
 <20261206180058.4148-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 6DFZBZPLLINMJHKFLWCP43OMTZDHO2VS
X-Message-ID-Hash: 6DFZBZPLLINMJHKFLWCP43OMTZDHO2VS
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/6DFZBZPLLINMJHKFLWCP43OMTZDHO2VS/>
Archived-At: 
 <https://lore.freedesktop.org/20261206180058.4148-3-muniquefeitoz4@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Export gt215_pll_calc() for KUnit testing and add unit tests covering
integer mode, fractional mode (including fN verification on both sides
of refclk / 2), and post-divider P clamping.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/Kconfig               |   7 +-
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |   2 +
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 ++++++++++++++++++
 4 files changed, 132 insertions(+), 3 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

diff --git a/drivers/gpu/drm/nouveau/Kconfig b/drivers/gpu/drm/nouveau/Kconfig
index 7bf606213a633b..3d723b1bcb9a6e 100644
--- a/drivers/gpu/drm/nouveau/Kconfig
+++ b/drivers/gpu/drm/nouveau/Kconfig
@@ -127,6 +127,7 @@ config DRM_NOUVEAU_KUNIT_TEST
 	default KUNIT_ALL_TESTS
 	help
 	  This builds KUnit unit tests for the Nouveau DRM driver, covering
-	  dispnv50 head mode and view calculations without requiring physical
-	  NVIDIA GPU hardware. This option is not useful for distributions
-	  or general kernels, only for kernel developers working on Nouveau.
+	  dispnv50 head mode/view calculations and nvkm PLL calculations
+	  without requiring physical NVIDIA GPU hardware. This option is not
+	  useful for distributions or general kernels, only for kernel
+	  developers working on Nouveau.
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/pllgt215.c b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/pllgt215.c
index c6fccd600db4d0..b236d50d627ffc 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/pllgt215.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/pllgt215.c
@@ -23,6 +23,7 @@
  */
 #include "pll.h"
 
+#include <kunit/visibility.h>
 #include <subdev/bios.h>
 #include <subdev/bios/pll.h>
 
@@ -85,3 +86,4 @@ gt215_pll_calc(struct nvkm_subdev *subdev, struct nvbios_pll *info,
 
 	return info->refclk * *pN / *pM / *P;
 }
+EXPORT_SYMBOL_IF_KUNIT(gt215_pll_calc);
diff --git a/drivers/gpu/drm/nouveau/tests/Makefile b/drivers/gpu/drm/nouveau/tests/Makefile
index 31d04013fa1bd0..a6ebf7712791be 100644
--- a/drivers/gpu/drm/nouveau/tests/Makefile
+++ b/drivers/gpu/drm/nouveau/tests/Makefile
@@ -6,5 +6,7 @@ ccflags-y += -I $(src)/../nvkm
 ccflags-y += -I $(src)/..
 
 nouveau_nv50_head_kunit-y := nv50_head_test.o
+nouveau_nvkm_pll_kunit-y := nvkm_pll_test.o
 
 obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nouveau_nv50_head_kunit.o
+obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nouveau_nvkm_pll_kunit.o
diff --git a/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c b/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c
new file mode 100644
index 00000000000000..85e17d7f312d62
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c
@@ -0,0 +1,124 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <kunit/test.h>
+
+#include <core/subdev.h>
+#include <subdev/bios.h>
+#include <subdev/bios/pll.h>
+#include <subdev/clk/pll.h>
+
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
+
+static struct nvbios_pll make_gf108_vpll(void)
+{
+	return (struct nvbios_pll) {
+		.refclk = 27000,
+		.min_p = 1,
+		.max_p = 16,
+		.vco1 = {
+			.min_freq = 400000,
+			.max_freq = 1000000,
+			.min_inputfreq = 1000,
+			.max_inputfreq = 27000,
+			.min_m = 1,
+			.max_m = 14,
+			.min_n = 8,
+			.max_n = 255,
+		},
+	};
+}
+
+static void nvkm_pll_test_gt215_integer(struct kunit *test)
+{
+	struct nvkm_subdev subdev = { };
+	struct nvbios_pll info = make_gf108_vpll();
+	int N = 0, M = 0, P = 0;
+	int ret;
+
+	ret = gt215_pll_calc(&subdev, &info, 148500, &N, NULL, &M, &P);
+
+	KUNIT_ASSERT_GT(test, ret, 0);
+	KUNIT_ASSERT_GE(test, P, (int)info.min_p);
+	KUNIT_ASSERT_LE(test, P, (int)info.max_p);
+	KUNIT_ASSERT_GE(test, M, (int)info.vco1.min_m);
+	KUNIT_ASSERT_LE(test, M, (int)info.vco1.max_m);
+	KUNIT_EXPECT_GE(test, N, (int)info.vco1.min_n);
+	KUNIT_EXPECT_LE(test, N, (int)info.vco1.max_n);
+	KUNIT_EXPECT_EQ(test, ret, (int)(info.refclk * N / M / P));
+	/* 148500 kHz from 27000 kHz refclk: exact match with N=66, M=2, P=6 */
+	KUNIT_EXPECT_EQ(test, ret, 148500);
+}
+
+static void check_fractional_freq(struct kunit *test, struct nvbios_pll *info,
+				  u32 freq)
+{
+	struct nvkm_subdev subdev = { };
+	int N = 0, fN = 0, M = 0, P = 0;
+	s64 num, den, actual_khz;
+	int ret;
+
+	ret = gt215_pll_calc(&subdev, info, freq, &N, &fN, &M, &P);
+
+	KUNIT_ASSERT_EQ(test, ret, (int)freq);
+	KUNIT_ASSERT_GE(test, P, (int)info->min_p);
+	KUNIT_ASSERT_LE(test, P, (int)info->max_p);
+	KUNIT_ASSERT_GE(test, M, (int)info->vco1.min_m);
+	KUNIT_ASSERT_LE(test, M, (int)info->vco1.max_m);
+	KUNIT_EXPECT_GE(test, N, (int)info->vco1.min_n);
+	KUNIT_EXPECT_LE(test, N, (int)info->vco1.max_n);
+	KUNIT_EXPECT_GE(test, fN, 0);
+	KUNIT_EXPECT_LE(test, fN, 0xffff);
+
+	/* Reconstruct frequency: refclk * (N + (s16)fN / 8192 + 0.5) / M / P */
+	num = (s64)info->refclk * (((s64)N << 13) + (s16)fN + 4096);
+	den = (s64)M * P << 13;
+	actual_khz = div64_s64(num + (den / 2), den);
+	KUNIT_EXPECT_LE(test, abs(actual_khz - (s64)freq), 1);
+}
+
+static void nvkm_pll_test_gt215_fractional(struct kunit *test)
+{
+	struct nvbios_pll info = make_gf108_vpll();
+
+	/* Exact integer multiple (remainder == 0) */
+	check_fractional_freq(test, &info, 106500);
+	/* Non-zero remainder below refclk / 2 */
+	check_fractional_freq(test, &info, 100000);
+	/* Non-zero remainder at/above refclk / 2 (107500 * 9 * 2 % 27000 = 18000) */
+	check_fractional_freq(test, &info, 107500);
+}
+
+static void nvkm_pll_test_gt215_p_clamping(struct kunit *test)
+{
+	struct nvkm_subdev subdev = { };
+	struct nvbios_pll info = make_gf108_vpll();
+	int N = 0, M = 0, P = 0;
+	int ret;
+
+	/* High frequency forces P down to min_p (1) */
+	ret = gt215_pll_calc(&subdev, &info, 1200000, &N, NULL, &M, &P);
+	KUNIT_ASSERT_GT(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, P, (int)info.min_p);
+
+	/* Low frequency forces P up to max_p (16) */
+	ret = gt215_pll_calc(&subdev, &info, 25175, &N, NULL, &M, &P);
+	KUNIT_ASSERT_GT(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, P, (int)info.max_p);
+}
+
+static struct kunit_case nvkm_pll_test_cases[] = {
+	KUNIT_CASE(nvkm_pll_test_gt215_integer),
+	KUNIT_CASE(nvkm_pll_test_gt215_fractional),
+	KUNIT_CASE(nvkm_pll_test_gt215_p_clamping),
+	{ }
+};
+
+static struct kunit_suite nvkm_pll_test_suite = {
+	.name = "nouveau_nvkm_pll",
+	.test_cases = nvkm_pll_test_cases,
+};
+
+kunit_test_suite(nvkm_pll_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for Nouveau nvkm PLL helpers");
+MODULE_LICENSE("GPL");
-- 
2.56.1

