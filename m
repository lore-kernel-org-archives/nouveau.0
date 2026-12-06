Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA1B4606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 16:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9rXNDhl
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 904C510EE74;
	Sun,  6 Dec 2026 16:42:43 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 3C03C4057A;
	Sun, 06 Dec 2026 16:42:33 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796575352;
 b=UmN5yj1Qb9+ZXJeYWUWjYGCap1EpkOQU+N5pvEyyhimMG8D8HcfAAsHRGctjCdHRAmYOm
 JHzOq4pJVTHx3unDzR6qSFHQHvAl9EcZMdsOT5RleBEs5TTMwqBmy7UJ8UHM9SOhqDoRm1K
 THugRui9IPtXgkTbCHvN+Lur5318uoAhU2c7C4xZBBqyOPHWCCVo7A9xtDxObIUzxtsZI/E
 vxQ7su9VPse2V/DQ08LcE/Audpbu/4jqrjy1z4VCJ7k9SANdXzBLNOJqMUzeVgU18MdoY2q
 AJTeCwd1ykJktkelgkQnL3On4wefWFmt42ZWdWzsueazJFRZ6eQ/x19KMJgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796575352; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=tlf20MwAmG5WgLbPSaEtQZZcIqlTXbjBtvdJAHOjnuk=;
 b=Kug0wya7P7rEPDO2WjgXYxP/SzCNxbunQzAKfoF5b4i1NNhyjFlQ//Qs3KrSALsmtQk8P
 LHthM7BnCD1xCU8HecH6V6gK2Wm1lTtBmXKrzdY9Ag0DCAMxv4AkNL5YWx8/m3s7Sn6/8U4
 g8Xj1QXbrNe8OKfr74f1JOCk6unZtSuY81XpNjGRvA2lF2C2FiqBSPMWmBQEgxddK7yVsEo
 ily3/RG5XR7E4YT5jMMhm1KhF5N5+ITDLoY0AM/Fjj2iN7+UIQSar01jpBQ4GJnzeAWqCaJ
 0gLQHS8PTQWTLGLA8NSd3cd8rkzxUFzYv1gcGnwS9y1aiXKTHI8KCqbfPEbQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 5E0AE404B0
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 16:42:31 +0000 (UTC)
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com
 [74.125.82.47])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4FE9C10EE26
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 16:42:26 +0000 (UTC)
Received: by mail-dl1-f47.google.com with SMTP id
 a92af1059eb24-1b5d5fdefe2so2757525c88.1
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 08:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575346; x=1797180146;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tlf20MwAmG5WgLbPSaEtQZZcIqlTXbjBtvdJAHOjnuk=;
        b=L9rXNDhlydFPHxrggxATZlfa9YhuTFYpOknSoUJN/BVRd+YwQa+IDutCetHFz0Kkmp
         aeVHWlnhnOTmkn5jyHo4bBsVF4VS82YVqpdo+MYhpkLQ7TJki0bnwbE/jLzTOn3TFaMV
         ltIug4TT0cNUHr6VFVs3+D6tRQ5tPbzMCfMuUucJQV2eXTzSH8eay+Bdt3CixH81tU63
         VyaZ3Kj3/9sDIt+MYhNKc9WHCZlgioW4AH0BuGLE58bg3R+LSZGY/ZjcfxStsQrMK9dZ
         90oOb96Ygmg2GuOfPsJec8q4Xmr+C0QBOCXFviSbdi33d67sfcXgaeFIPgTxLnTxUK5f
         Vq8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575346; x=1797180146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tlf20MwAmG5WgLbPSaEtQZZcIqlTXbjBtvdJAHOjnuk=;
        b=mTJPAantb8h1ztlNAZ+esTUJ2oSYFBvrP20r7IBYkkIX5u5aV6WQIMAdbgVIt9HZZx
         n2A+xiwuUujYW+79R3nJskE7qgt6NdqQJH4HjzXwwhJuP4rIoCQwyuOR4k5gFfvFwTLi
         wOLjtlgk7vGjee0Bckvq+xmmjYvIyooqLxvDEVRIHxGtWE8hPoeKUQgR7dWpuZJJXUs5
         HdY2wljcxkLGYHMq/cZWHpL/nw0Uwm+nIhbzrnLlU9DdwKErxFaAN8Vg6Iu5I1B08pW1
         QC6t80co6GLikB4JC8A+tc1wi7B5/0LXyBNAtnT2VDc9sEZ9/xcTeUlrNAaJ5flT79M6
         Fzgg==
X-Forwarded-Encrypted: i=1;
 AL+hErG7ak9NQlofkf5JhN0rUmZ5h7jestUE/XG+WGAwISis75X4IvcKe1V6NCSq/WZNJpXIFAg93hm1@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8ZRCfPpCnR3aqOE9IxkY9Aa+kWPW79WKGHR0wBknjM0nCs9MQ/
	gBPpOpAD4TSDbizXNP+PzlrgpNdqmaUMi5ZHxDxZjALnTzyfMyVatEyS
X-Gm-Gg: AZFdTZcLxdu8X+D/kp/F6uvz++3VNQSBvMpYevfajvxed9aRP7m8kCGl+LcVAhZ3YrS
	/mYu8IIfh4+/fYuv3oGCOmS4c/Ziyajzqj9tluv+Mp20GhijymWwdHRvv/NWqRGPRUrJs8eeWJ6
	KyNfHoIrGX+Ttsqqg4ILtX1LXlCBHHzTe0t/Z7mCHQmrjFF+5EcG8sksU0Ho88r3szuElbUh4Ue
	MqJHeeMMDgf3UzLUw81r0upkdiAKxOk+2Xto5GlsSbEMxyQCEY+2qnzc6CY7O6iUmiM9KUy3LBw
	U+25mgWS41jAtaNyXswIv0/LAjy0cX7FCibzPrfbn49RxiLCpjgmRnIZK2WYq3RGuOM98ef7VJD
	983TYPqSiwhHOZ6hm0omyUgeABxn5njW+lu3z+Eni8HONMOTrLlV759juOg4YbonAtERWhDzvCf
	Et03V2GJ9f5P05iFdOgEKwl03wBHltawLPYeZYGtdY6QR70X9fNQoYmcfe9b/IBbBeat2BaU3Ak
	NgNcW/QNw907jIpQ0tNEaoLu7TNXGBKCIYM0Bd5yMDvPP0pjSvy8G9ay99At948lf5iuPVIcG9O
	+Uag5AhYYZy9VCjkvGZy6k3P/2ZfjSZs13BdNS01aO+kHKLZ7iJSWQ1SSmiS
X-Received: by 2002:a05:701a:844d:10b0:1b5:c7e9:9510 with SMTP id
 a92af1059eb24-1b5d70f3952mr7579615c88.22.1796575345359;
        Sun, 06 Dec 2026 08:42:25 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387522491dasm34069654eec.28.2026.12.06.08.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:42:25 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v4 2/2] drm/nouveau: add KUnit tests for gt215_pll_calc()
Date: Sun,  6 Dec 2026 13:42:05 -0300
Message-ID: <20261206164205.172896-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206164205.172896-1-muniquefeitoz4@gmail.com>
References: <20261206162110.136454-1-muniquefeitoz4@gmail.com>
 <20261206164205.172896-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 6AAFBBEIPY4NU3Q4WF32CQZNARF2GP34
X-Message-ID-Hash: 6AAFBBEIPY4NU3Q4WF32CQZNARF2GP34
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/6AAFBBEIPY4NU3Q4WF32CQZNARF2GP34/>
Archived-At: 
 <https://lore.freedesktop.org/20261206164205.172896-3-muniquefeitoz4@gmail.com/>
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
 drivers/gpu/drm/nouveau/tests/Makefile        |   6 +-
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 ++++++++++++++++++
 4 files changed, 135 insertions(+), 4 deletions(-)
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
index a22e8e3a0df12f..a6ebf7712791be 100644
--- a/drivers/gpu/drm/nouveau/tests/Makefile
+++ b/drivers/gpu/drm/nouveau/tests/Makefile
@@ -5,4 +5,8 @@ ccflags-y += -I $(src)/../include/nvkm
 ccflags-y += -I $(src)/../nvkm
 ccflags-y += -I $(src)/..
 
-obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nv50_head_test.o
+nouveau_nv50_head_kunit-y := nv50_head_test.o
+nouveau_nvkm_pll_kunit-y := nvkm_pll_test.o
+
+obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nouveau_nv50_head_kunit.o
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

