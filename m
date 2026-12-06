Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415E5606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 16:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUHOkEVc
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 225888926D;
	Sun,  6 Dec 2026 16:21:47 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 175B040466;
	Sun, 06 Dec 2026 16:21:42 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796574101;
 b=tJxRvuYgpy9Zm8aW/vSgoTu8AevsWby9b3PEJS8xByMNFYSfOkzDNvJuy5sOUAXgesxqe
 m4gtLIsofVXXSvJkgO6b7qT0f+oJcaK14mOfFVZ9yOt+GlDsAepG/AZGKKXnPsgnBulSUP7
 5pbKXWYb0pqDUswejGQX9ZJaK9+Vfe2FZSnXChIdzENYd4NJ8P5hXar6FZkBbILd4zmYuMj
 uHfeyd6UDXasL+5qHBZ4J1ocP5fr/9TnBiAx6IyhxIdS8/YfFyp3sDgg8i2IEWcE144yVbz
 PvK23J6Z4S+M8jYmrUNtkxamRnck6rsQVLuhMYb2ROaInHJ6SxeTc8vhPTGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796574101; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=s+O8lveHH6kRhLB8JBa+GsBVAeEGTbunF400IompEw8=;
 b=eExj1CE/d/Jxo57f43UkVinM2URHGV9UZGCVFkj2Pa2FWU3F1kpP7+z62ky/LpukfJI0d
 3UnBeVJqemJRy1l2M1j64iW5+MWeFbKHOPkvGdNGYn/5BuhAxT9VyyeD+zEP0DAe7+Nd6Ss
 eKFRBHlJ6SEr7CGYhI1rbO8qFA6O1pNBqysYt6GLs3jKHvKCWFTnDvIpbWvpg6gd+FS0oY4
 JO5vGLJ/lgBfAIe3QVxxiD/9pdKkCQYHlSt6220X9l5bCZuyOsjKGYZt2JPK37/z9DnQDJa
 VbrvDevKIfcBwb8uGeDfn6AUeYQ/VB6iRllzcwqpgVEFEh3H49ndoXbtga5g==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 8E2D4402ED
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 16:21:39 +0000 (UTC)
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com
 [74.125.82.50])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 8895D10EE2D
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 16:21:34 +0000 (UTC)
Received: by mail-dl1-f50.google.com with SMTP id
 a92af1059eb24-1b5d5df1f13so3043974c88.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 08:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796574094; x=1797178894;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+O8lveHH6kRhLB8JBa+GsBVAeEGTbunF400IompEw8=;
        b=sUHOkEVcVHOMLyNb5NtaRMX1aYiRM9cKOcDVvkJfqo/oiISEHHxZjSeCPDQbCXN2Cn
         vlwIpQYyEYMUI8DzRZsZL0fjIl170MDFa38BNya1l9fYIIRhTZgzdjrso3Dpaj8HEJt9
         GFUOW3RsKAC8SWWuiHEh6FxvfOsIaTW0ZtPFy1IGLf+etqVuin2Ulme/R3KBbPWm3Rdh
         3RcZ7Xdb1056bY14qjtX+3U20wC3J62gcwyx+SlNmw2gvv+LnUJrvuWgBu0r+60rqgMZ
         wMEVoZI/NnPVfngWEqy+lnDlknTRTR1t8XAc6aMLGZddxggVpdbEZ76ooywd97SNv9li
         4idA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574094; x=1797178894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s+O8lveHH6kRhLB8JBa+GsBVAeEGTbunF400IompEw8=;
        b=cwmUdJSqAAhlEttN7YBnU3Zn2FpssiyaFv6QfgV36AhXtYra90sMRhlp72+bj8jnVR
         ScBuSHQhZDRntd8vkV2aR5A31nOoV98/43i77COhbdJIzq+5I8G9tUoX5nWBjEa7rlbc
         kO395yeLi2XOAHLUXKomQ5wT98KX+95Fm96xYQdYMAF2wUbtLnCL2MeljY/iC06q0rfM
         abdJ0HFmtKWKQ0QxpyvR9LJluNChRalJUDfXkDpV+SBpfZhiI/KukgOsg0ECH2L7eZHD
         R9Zs00hE2LQ88CnXUMPQHGYV9LwRvgdaiKwnvPrhiQg59aBodRZjGgK7rku09Z48K+ej
         YdoQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGdGYnW0zSvKTdFn1AOAuxE6OqKqcWeVHCZi/07aWQnt96xKjz7ybns5ipOsVunxvL0TsdrqZDO@lists.freedesktop.org
X-Gm-Message-State: APuU4Z95oyTBtMUPh+pkXI2oeTZcGCcGNRXN/hRA39YLlKwNGxdfJN63
	IhRIRk5Dke6GUp87VhCJox+F45RoRL/U3NerjWHPbWUtUg+LL7fHeheJ
X-Gm-Gg: AZFdTZeepKyRiNRkpBmbvTxQPn3wESwYubAB/spAQ26kfPZ7bWf8eBAIjOI+33CJWn3
	MpabOYk+H3mEDHvL3D2quWGVoBnw7/YWZUQeRNIMyNZi8LBrv9q6L+hI4fXdf60IDtNCNwo/2WH
	lKsLFRn8jAhQx6a1sOCgOXz02SUEttEh3bvdl5qDrNaVD16WZuZoqfL8qnyx59jFu8a8uWYKKuo
	Mw7UlncHoibIN+yPZf/5lzf2Vx+b1RM/RWDfKHT5tFEuSQGYa0Q1+USSd+Wk/m/NH4ZeCJckCrv
	NekO9l/k8oj1g7QSi0AJ6Gd/YvD9NgHfxNwZ+QQsU+JrrV2Di0FDNpaLKUeQZO3TQa3TpnO/ZAe
	eigW1vOlYCV96H7cSCP9xXKJ5lbQhgjM6usWUTK7OenzuMzlrXOfP2zXGUzjUpB8onGYHfSUp2C
	yyBYTluPZi6AITK3JAoEDTQ0RdGx/dgKu+XgK+ac7fARL0iaAkMo/1C8lqvFbuTmwO4uRbicZZa
	d74fNbgqm98OMrL9/Wtbf67dS6FhhdeKSE0Q8PxqljZia/UPA+/+07SXfRQhOj0zmimjNdL61HM
	xVR5r9+swN7qo8WvlNnI5rHPuDSyxmM8M9AjqA==
X-Received: by 2002:a05:701a:cc95:20b0:1b5:bcda:2c7e with SMTP id
 a92af1059eb24-1b5d7114b2dmr7473922c88.16.1796574093531;
        Sun, 06 Dec 2026 08:21:33 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d646217esm24288716c88.11.2026.12.06.08.21.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:21:33 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v3 2/2] drm/nouveau: add KUnit tests for gt215_pll_calc()
Date: Sun,  6 Dec 2026 13:21:10 -0300
Message-ID: <20261206162110.136454-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206162110.136454-1-muniquefeitoz4@gmail.com>
References: <20261206160217.108624-1-muniquefeitoz4@gmail.com>
 <20261206162110.136454-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: LB4J3D3HD6HYHJ6ZOXLCOJIGVMF3DW4L
X-Message-ID-Hash: LB4J3D3HD6HYHJ6ZOXLCOJIGVMF3DW4L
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/LB4J3D3HD6HYHJ6ZOXLCOJIGVMF3DW4L/>
Archived-At: 
 <https://lore.freedesktop.org/20261206162110.136454-3-muniquefeitoz4@gmail.com/>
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
 drivers/gpu/drm/nouveau/tests/Makefile        |   1 +
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 ++++++++++++++++++
 4 files changed, 131 insertions(+), 3 deletions(-)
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
index a22e8e3a0df12f..9041a9222a2616 100644
--- a/drivers/gpu/drm/nouveau/tests/Makefile
+++ b/drivers/gpu/drm/nouveau/tests/Makefile
@@ -6,3 +6,4 @@ ccflags-y += -I $(src)/../nvkm
 ccflags-y += -I $(src)/..
 
 obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nv50_head_test.o
+obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nvkm_pll_test.o
diff --git a/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c b/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c
new file mode 100644
index 00000000000000..50cbad33e1142d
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
+	.name = "nouveau-nvkm-pll",
+	.test_cases = nvkm_pll_test_cases,
+};
+
+kunit_test_suite(nvkm_pll_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for Nouveau nvkm PLL helpers");
+MODULE_LICENSE("GPL");
-- 
2.56.1

