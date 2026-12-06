Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C88606A322
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 08:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OoQprz1+
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5254C10EC20;
	Sun,  6 Dec 2026 08:51:14 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 059BA404F3;
	Sun, 06 Dec 2026 08:51:10 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796547069;
 b=TjofNuY7AD+157imfWalGDpy11VHuEq/65LH9KUTQ9cnpSNbSAdK7hiyZFUZ3tMAPUKn7
 jKWZLWvH88PoHcZBKvNDSOA4UyUiOxaUQWzVf/E+8m0eRhT02lUlFjP7BD4hxXzo43SoV0J
 YtgcK9jfgxQsXq7SKaG7H604NqtrfLZN0rhcP+n+mEsPA7hwFWw9ujX9kLXCmZ89Vaxlu4F
 yrw1B0H4+Px54T8GTWW2avhK1KLsl2LyQauVfYIuG2ZDZIAPwSGU9LtLCzzZuMl5hWdNZ3W
 TDW1wXhnEuBAcNyLFHAqeDqCBCyMKEzwGnGtTmNq0IBBipiBEbzVSP+YagpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796547069; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=esaepCumoB9ApicWO//R0waopYTDgQb4t7zGOw3j7bI=;
 b=Qm6lleAJYa0bQ1ONUT9f5ojMMu+xtQsRGqO30k4UdLHta9UdTjATm7R4gSSlEjRGrMB5w
 eRfQyt17tF5UlXCDYagXMDkJf8ULKmxUf6Dg/pW9VktuFDUwGA/QcD+g8aCETe9tUE4NEDO
 anEcRSiqw3WCVPOGKZiUHN1hEmJwcuYBILBiGDUPi3UJJtjQaLc5igoHel6Xpa95JDuKJ0r
 7XYBCd5OHzKXUnmQXUwyMYPKyv16+aAIKvkLBKNA5S1fCUde4pABfs+D5DG8OwKqXCOrM3j
 lRo4GV63Cdo3wYHU7vBuhlqPzMpi6l60E2xlNxrskgEDXMHVbX3omiYEmtww==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 7D046404ED
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 08:51:06 +0000 (UTC)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com
 [74.125.82.170])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 778D810E73D
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 08:51:01 +0000 (UTC)
Received: by mail-dy1-f170.google.com with SMTP id
 5a478bee46e88-38190551625so2873506eec.1
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 00:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796547061; x=1797151861;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esaepCumoB9ApicWO//R0waopYTDgQb4t7zGOw3j7bI=;
        b=OoQprz1+FVIJmY55qA/thdq7uiaMBsPTQFwHheJbbsnhJleH95VhhkP8AfQ8W+P8ol
         cGalrGB+7YwXaoI/11DRDcNk7q3ZgdP+C0V25MHGNNHzHMDVBBien3LHyFiDV40P4INP
         RJ0oUPzl9RejxAgQnUyaXbgFV8S6/iC0hSZv3Utp9hgU+y9ndQrAW94fEQp6UMUS+Mzg
         aa7A1UX1zyH0BlvJUYnj8dfKDF4dWyVx9SgBr2HebcyO1OQ0HiTZJTCNjJOLDtlG/j4N
         k4IU+2X3JoXcFJemvAAiTOuEb9K06pqq/IUQmG0kroqM9qZJRNYlpDPe2SACTHZTevd5
         Ju2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796547061; x=1797151861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=esaepCumoB9ApicWO//R0waopYTDgQb4t7zGOw3j7bI=;
        b=u1D10afQFF8IZHIUNeVXHSe1S7dXhLPQo+03XI8SfkUNWAbvp6pUWDGURnqZcWhaZD
         2CLyWFDsaG2WnZy8Ce9ZwSxNFVPrQFrsPPhi7BaGBEFPCWPR9DXdUF2JUnBp2NYkZsKu
         2ZlHxMNAY8dao5rOH2EaopOHWJRHa1KpK/RJY2a1KGiARNj6fR2MvmbS7w8eSFnKQ7zK
         fWu1m5TAnWYdPdKv5G34mkbM5mx942Bnk1EW1YQMXztorM3s/YV5Xmwsi3yM2MqjC9ed
         DYjSBdPUaaM/O8GLWUqL41dZbAEJXgLvmfmYRBgurqH8QtRSGfPd9lZUQARHVz0W468K
         rDpA==
X-Forwarded-Encrypted: i=1;
 AL+hErFGALuLpe7tByD/kF5Y4ZQ4ltButAyqVDKnEE/eXS+KKlAx2T6jc6/XDLIyhaD+MGeZ25ZPOXGr@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHHuDg9aTuM6tAjEQqaoPn7VTjcoqrVJw/AlSNBcoHXz/lUj1nN
	Mar5nCS0WDEj7gQGOp7ZEyBz5++AQIYm6Pl9LwDiX/aAMBJtu0OEATzH
X-Gm-Gg: AZFdTZc/aY+ij0iu9pr8T6TWxs/uiiswsthK6k7WjDhehKax/3GbeU1YfnHa+gGfHtm
	hUlwWBhC6qi4hGAoMwOZcbV26xQVeF0pSq+rI1bMeJZUczv8U9cwGpZ6K1zLwTX17XJHP/flrFL
	nqweuodkFyWyH1a6j2BLYgTBqttD9qZ1ovVOkqfwtQ+hVlMG/2FkF7WZkDeMaJHU8PoJ9E3Fd3+
	e7y131R5ZTNjA5hhwKQ/mDyjRWcMtgBHvRXEulidEqr+saPYCS8jZX5NImzrhzRN0DTNElzN7td
	5txCNgVpeu4MF0clF7G6iPjzWZ8lmlGdbOmUJ5bkSF1SI8QdSx2+NJ3DhSCcTsPEEG4UIKGTRaM
	fCoeZNDCQF00eiqEzWzYQbfgJXpMIIxZta72NWgWiHe5mnB/LCE0FU3cdSC4auCc+ZAmWhPZgNd
	k09YDKnZo5C7U3lQaj1MXuoY20QnYb4MEOy+UdOnehcwB3gWCcZ6/65NTnEbmZtIW9TVUlxL0Xp
	88FQw2NcWl59nQvQD0nT50aV39Jq8Wolrtf14NrzzpEXvh1bMxK6a0elamJnTgo0GoHPv5YeaNz
	O3jEvkBQ2ycc9lPMqH5k3BojAnSizpw92p4+MuztkNf7xvE92qEGVqo0zaI=
X-Received: by 2002:a05:7300:fe45:b0:387:58bf:9f7f with SMTP id
 5a478bee46e88-38758bfa0f9mr5621644eec.35.1796547060428;
        Sun, 06 Dec 2026 00:51:00 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38752211137sm29570328eec.23.2026.12.06.00.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:51:00 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 2/2] drm/nouveau: add KUnit tests for gt215_pll_calc()
Date: Sun,  6 Dec 2026 05:50:43 -0300
Message-ID: <20261206085043.76059-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
References: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: XJO2GM6FNPVCI24HTU25LATHYCCVFGTP
X-Message-ID-Hash: XJO2GM6FNPVCI24HTU25LATHYCCVFGTP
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/XJO2GM6FNPVCI24HTU25LATHYCCVFGTP/>
Archived-At: 
 <https://lore.freedesktop.org/20261206085043.76059-3-muniquefeitoz4@gmail.com/>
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
integer mode, fractional mode, and post-divider P clamping.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |  2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |  3 +-
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 99 +++++++++++++++++++
 3 files changed, 103 insertions(+), 1 deletion(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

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
index e9e16933295a6a..d050e70fde61ad 100644
--- a/drivers/gpu/drm/nouveau/tests/Makefile
+++ b/drivers/gpu/drm/nouveau/tests/Makefile
@@ -6,6 +6,7 @@ ccflags-y += -I $(src)/../nvkm
 ccflags-y += -I $(src)/..
 
 nouveau-kunit-tests-y := \
-	nv50_head_test.o
+	nv50_head_test.o \
+	nvkm_pll_test.o
 
 obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nouveau-kunit-tests.o
diff --git a/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c b/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c
new file mode 100644
index 00000000000000..72ea1831deef6f
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c
@@ -0,0 +1,99 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <kunit/test.h>
+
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
+	struct nvbios_pll info = make_gf108_vpll();
+	int N = 0, M = 0, P = 0;
+	int ret;
+
+	ret = gt215_pll_calc(NULL, &info, 148500, &N, NULL, &M, &P);
+
+	KUNIT_EXPECT_GT(test, ret, 0);
+	KUNIT_EXPECT_GE(test, P, (int)info.min_p);
+	KUNIT_EXPECT_LE(test, P, (int)info.max_p);
+	KUNIT_EXPECT_GE(test, M, (int)info.vco1.min_m);
+	KUNIT_EXPECT_LE(test, M, (int)info.vco1.max_m);
+	KUNIT_EXPECT_GE(test, N, (int)info.vco1.min_n);
+	KUNIT_EXPECT_LE(test, N, (int)info.vco1.max_n);
+	KUNIT_EXPECT_EQ(test, ret, (int)(info.refclk * N / M / P));
+	/* 148500 kHz from 27000 kHz refclk: exact match with N=66, M=2, P=6 */
+	KUNIT_EXPECT_EQ(test, ret, 148500);
+}
+
+static void nvkm_pll_test_gt215_fractional(struct kunit *test)
+{
+	struct nvbios_pll info = make_gf108_vpll();
+	int N = 0, fN = 0, M = 0, P = 0;
+	int ret;
+
+	ret = gt215_pll_calc(NULL, &info, 106500, &N, &fN, &M, &P);
+
+	KUNIT_EXPECT_EQ(test, ret, 106500);
+	KUNIT_EXPECT_GE(test, P, (int)info.min_p);
+	KUNIT_EXPECT_LE(test, P, (int)info.max_p);
+	KUNIT_EXPECT_GE(test, M, (int)info.vco1.min_m);
+	KUNIT_EXPECT_LE(test, M, (int)info.vco1.max_m);
+	KUNIT_EXPECT_GE(test, N, (int)info.vco1.min_n);
+	KUNIT_EXPECT_LE(test, N, (int)info.vco1.max_n);
+}
+
+static void nvkm_pll_test_gt215_p_clamping(struct kunit *test)
+{
+	struct nvbios_pll info = make_gf108_vpll();
+	int N = 0, M = 0, P = 0;
+	int ret;
+
+	/* High frequency forces P down to min_p (1) */
+	ret = gt215_pll_calc(NULL, &info, 1200000, &N, NULL, &M, &P);
+	KUNIT_EXPECT_GT(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, P, (int)info.min_p);
+
+	/* Low frequency forces P up to max_p (16) */
+	ret = gt215_pll_calc(NULL, &info, 25175, &N, NULL, &M, &P);
+	KUNIT_EXPECT_GT(test, ret, 0);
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

