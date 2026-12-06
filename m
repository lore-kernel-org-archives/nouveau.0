Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89032606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 16:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHzV0FTw
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 6FEC910EE21;
	Sun,  6 Dec 2026 16:02:43 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 9C77040516;
	Sun, 06 Dec 2026 16:02:36 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796572956;
 b=gzU9P+jknaz9TRmmsPwgFHwKTgacfZ00VKQ2EuHVF0E/MCmQ+3OIbAAh++pHEFAwtPrRM
 /ot6FQpIhfIK90HjbPo5dYSGJfNsq965Q8E1us4cT7i4qapVW2ka48OQ1cuzo5CfbT2H3a1
 YM9Vw7zo/YhxXi3UZnjago8HTUg2H2XDPgzRWT5WT8XgaWawYEwVgq/FWvUzchppe1EHaPf
 JNW4Xjq0wZIG8wittJbIbDaiD1i8+IUkGXu5G5M9J+NDibrDuLHp83V0JgyC8TFGupZiMde
 suO76reC7KlmuAxvpt2WVjYvRwpt4ojhKC4Ca6RV1YxzT3jchVjDPBOYkIjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796572956; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=C2JnTbWK05oah6P6aY2N3UQpBbkaNNx36u/Wr7Ddw2Q=;
 b=y9zfDYKlcnMPnahrErNURi4BTBI16M8FPFVm269BNPEe57m7/MgQi1oMTid70Az4FoV6P
 XyUuBfmSixtOFNmJhymUwIr3dB0qSyjFhx93ZSim38J8RQxKZBQgoEsSxz00VT311nwXZU3
 DzXQXx20NEaGmZTMAD6Tl9LJHHKLNDNItgkN7EOY2XK84gCnUgVFd104a2UsJQAGpWIVL5Y
 65icQouvfHUqotVZ25nvPzG/bQxMtqjWsowZhrSBicCXysGYwNtQUMSgoWjPqrcLCku970o
 kH4oDznJ5MIhmb6d7Ds2QKkgnonODV/pKL0ZrL1cfS8/YBU2LQZlknMDO80w==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 5C04640466
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 16:02:33 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4F6A210E35E
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 16:02:28 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-38692f62b22so5404209eec.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 08:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572948; x=1797177748;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C2JnTbWK05oah6P6aY2N3UQpBbkaNNx36u/Wr7Ddw2Q=;
        b=NHzV0FTwonqawBZfB/N4/P5SlyqXvbtDQxftT4c6oUyYAaFT678xR4BGIbrP7qpqs/
         gbyyC88Ce38XL1Z1m8g0+gbztrNzQC1tw8eJLncNzCLB4O4uC4CCSWsUpVdLO/ybSyHt
         /8jim74WEzeggO3VJY8ItqU8dH2OD8ssw140CV4BLsPLuxHDZZiCTVgGuBM0kb4xwYFu
         asq5Ms3McbLQ9eZ86J+D6eqTS464DdNO279YyakCp6ijZnh5THbAKyPXxmaI6inYQY5P
         BE88SRP53jyGZoCK2kmJTibx/gA8wGCvsoW514yu9/rpyizUANmrTsuApwhOZdJgYF41
         Mvog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572948; x=1797177748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C2JnTbWK05oah6P6aY2N3UQpBbkaNNx36u/Wr7Ddw2Q=;
        b=scOu3iwiC2EFpK+CDw4e4M/VJjyYKwotHSkyDb8CxRacPlf904XMGOe9yjGTKlhKxi
         C2FfvZxUrhOJ/JBV3yF+jOpsjVWi4fMkDtP8W9FU6XRLDtzZMn7hNBo596IzHbHndePA
         iNYtgcl+CNJvUm3NWEnLIuYCEqvlbAheeQJpnRxowgnx7zGkGtZlbivRtFnGDR09kSvE
         J7KISXl8zwrqYJeuwc5lELBnLIfwOKOz5Is2b3lVTYHkkjE1kIMbHj+mO/h9zrtdm2X/
         BWScgwpC7QAJbFFgO7QQkk/jUFsZNBh1ZWci0ehySMHA4uixFjWsMPvRW8bX6oUUNdMh
         aYTg==
X-Forwarded-Encrypted: i=1;
 AL+hErF0c+JQiBy7VG91dgwhMRjujUdlYcTPezMvKp/PHWJcG8XYOJVw9YyQmLrkpChwgYh6tFQt5Ytb@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHT314BCJO75r9u/IcamQd0qyOCuRqL7/H/bcC+kgXxRlv5wVpe
	l9UXo6/MvVuxym3D1ckx/CxfCtz/fZAcHZB7UMa2cLUZkwmfB56qT8kcEZA9KmuTQH4=
X-Gm-Gg: AZFdTZeZYRs5+lsExQuP6Ij36k3oVyV8LQKRHnp8k6HhCcZt81TBul1IZ2qnUtNq78+
	FibSLL2PH8CV67PkcHsScIOHAplmzPZGvp26fft193uzEf1geUvbCYJLXZXyBBwRXCIkmy0hfsI
	tZbqEW1+3YuuNQwsjcrkyLsfWcMSqkMMP9h0mQxymBMUNPKAK/oQ7wenjXOUg6TsavLXNPgRNRl
	rbQLUsFx31YV6GHOde7RiamvhJH3K8IGPf5+3L6re30AzK9q6S6crKfXeKHzIkN3+WKDmKPIOUc
	eDmOAxxo6MJNKDVBXUzTDwpvT1/jVHT7hEOdMQeUeqxKa3vLXh9H1U5nJDKJmZSK0rmCzowVXwa
	yKb7Uob8aSrN8LvNhs63aTCRB7AExrWMKE7e7wBFf+U9fNIGKlO3WC4XHItUsmNIV/dI6mnuuJm
	uC5a3PYe2g0abYpGQ7GAXjinGxtDa0+G8PYFIDaQptaph4u4/LWYmWLZ9RYdNNHCKAJFD++1N7/
	qs5KeZICa8PET33EkVansy9hRMdUXsFJFtbxjwe//uuC/59MEebNqJj12BA1EOYIyceh8m8/hnV
	VWU93iwYgyEijPNaDpspms+pgOqGgTXvHKBjLA==
X-Received: by 2002:a05:7301:6191:10b0:389:9b9e:15e2 with SMTP id
 5a478bee46e88-3899b9e19c4mr708690eec.13.1796572947411;
        Sun, 06 Dec 2026 08:02:27 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218bd23sm33058366eec.8.2026.12.06.08.02.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:02:27 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v2 1/2] drm/nouveau: add KUnit tests for dispnv50 head helpers
Date: Sun,  6 Dec 2026 13:02:16 -0300
Message-ID: <20261206160217.108624-2-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206160217.108624-1-muniquefeitoz4@gmail.com>
References: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
 <20261206160217.108624-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: WG4PSYGXSZWFUUIYMAPEMOH2FOT6UPLR
X-Message-ID-Hash: WG4PSYGXSZWFUUIYMAPEMOH2FOT6UPLR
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/WG4PSYGXSZWFUUIYMAPEMOH2FOT6UPLR/>
Archived-At: 
 <https://lore.freedesktop.org/20261206160217.108624-2-muniquefeitoz4@gmail.com/>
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

Add CONFIG_DRM_NOUVEAU_KUNIT_TEST and initial KUnit test suite for
dispnv50 head mode and view calculations (nv50_head_atomic_check_mode()
and nv50_head_atomic_check_view()).

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 drivers/gpu/drm/nouveau/Kconfig               |  10 +
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   7 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |  10 +
 drivers/gpu/drm/nouveau/tests/Makefile        |   8 +
 .../gpu/drm/nouveau/tests/nv50_head_test.c    | 260 ++++++++++++++++++
 6 files changed, 294 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
 create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c

diff --git a/drivers/gpu/drm/nouveau/Kbuild b/drivers/gpu/drm/nouveau/Kbuild
index 385d24530d1e60..cee8616bdad649 100644
--- a/drivers/gpu/drm/nouveau/Kbuild
+++ b/drivers/gpu/drm/nouveau/Kbuild
@@ -72,3 +72,4 @@ nouveau-y += nvc0_fence.o
 nouveau-y += gv100_fence.o
 
 obj-$(CONFIG_DRM_NOUVEAU) += nouveau.o
+obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += tests/
diff --git a/drivers/gpu/drm/nouveau/Kconfig b/drivers/gpu/drm/nouveau/Kconfig
index 3b5757aed9c842..7bf606213a633b 100644
--- a/drivers/gpu/drm/nouveau/Kconfig
+++ b/drivers/gpu/drm/nouveau/Kconfig
@@ -120,3 +120,13 @@ config DRM_NOUVEAU_SIL164
 	help
 	  Support for sil164 and similar single-link (or dual-link
 	  when used in pairs) TMDS transmitters.
+
+config DRM_NOUVEAU_KUNIT_TEST
+	tristate "KUnit tests for Nouveau" if !KUNIT_ALL_TESTS
+	depends on DRM_NOUVEAU && KUNIT
+	default KUNIT_ALL_TESTS
+	help
+	  This builds KUnit unit tests for the Nouveau DRM driver, covering
+	  dispnv50 head mode and view calculations without requiring physical
+	  NVIDIA GPU hardware. This option is not useful for distributions
+	  or general kernels, only for kernel developers working on Nouveau.
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head.c b/drivers/gpu/drm/nouveau/dispnv50/head.c
index 6a3a93de0cbfe7..a297a59953a9bd 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head.c
@@ -33,6 +33,7 @@
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_edid.h>
+#include <kunit/visibility.h>
 #include <drm/drm_vblank.h>
 #include "nouveau_connector.h"
 
@@ -123,7 +124,7 @@ nv50_head_atomic_check_dither(struct nv50_head_atom *armh,
 	asyh->set.dither = true;
 }
 
-static void
+VISIBLE_IF_KUNIT void
 nv50_head_atomic_check_view(struct nv50_head_atom *armh,
 			    struct nv50_head_atom *asyh,
 			    struct nouveau_conn_atom *asyc)
@@ -220,6 +221,7 @@ nv50_head_atomic_check_view(struct nv50_head_atom *armh,
 
 	asyh->set.view = true;
 }
+EXPORT_SYMBOL_IF_KUNIT(nv50_head_atomic_check_view);
 
 static int
 nv50_head_atomic_check_lut(struct nv50_head *head,
@@ -279,7 +281,7 @@ nv50_head_atomic_check_lut(struct nv50_head *head,
 	return 0;
 }
 
-static void
+VISIBLE_IF_KUNIT void
 nv50_head_atomic_check_mode(struct nv50_head *head, struct nv50_head_atom *asyh)
 {
 	struct drm_display_mode *mode = &asyh->state.adjusted_mode;
@@ -328,6 +330,7 @@ nv50_head_atomic_check_mode(struct nv50_head *head, struct nv50_head_atom *asyh)
 	asyh->set.or = head->func->or != NULL;
 	asyh->set.mode = true;
 }
+EXPORT_SYMBOL_IF_KUNIT(nv50_head_atomic_check_mode);
 
 static int
 nv50_head_atomic_check(struct drm_crtc *crtc, struct drm_atomic_commit *state)
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head.h b/drivers/gpu/drm/nouveau/dispnv50/head.h
index 8bd2fcb1eff5eb..dbfc8aa9f87dc4 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head.h
+++ b/drivers/gpu/drm/nouveau/dispnv50/head.h
@@ -27,6 +27,16 @@ void nv50_head_flush_set_wndw(struct nv50_head *head, struct nv50_head_atom *asy
 void nv50_head_flush_clr(struct nv50_head *head,
 			 struct nv50_head_atom *asyh, bool flush);
 
+#if IS_ENABLED(CONFIG_KUNIT)
+struct nouveau_conn_atom;
+
+void nv50_head_atomic_check_view(struct nv50_head_atom *armh,
+				 struct nv50_head_atom *asyh,
+				 struct nouveau_conn_atom *asyc);
+void nv50_head_atomic_check_mode(struct nv50_head *head,
+				 struct nv50_head_atom *asyh);
+#endif
+
 struct nv50_head_func {
 	int (*view)(struct nv50_head *, struct nv50_head_atom *);
 	int (*mode)(struct nv50_head *, struct nv50_head_atom *);
diff --git a/drivers/gpu/drm/nouveau/tests/Makefile b/drivers/gpu/drm/nouveau/tests/Makefile
new file mode 100644
index 00000000000000..a22e8e3a0df12f
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/tests/Makefile
@@ -0,0 +1,8 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+ccflags-y += -I $(src)/../include
+ccflags-y += -I $(src)/../include/nvkm
+ccflags-y += -I $(src)/../nvkm
+ccflags-y += -I $(src)/..
+
+obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nv50_head_test.o
diff --git a/drivers/gpu/drm/nouveau/tests/nv50_head_test.c b/drivers/gpu/drm/nouveau/tests/nv50_head_test.c
new file mode 100644
index 00000000000000..a54a2cebfed3a6
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/tests/nv50_head_test.c
@@ -0,0 +1,260 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <kunit/test.h>
+
+#include <drm/drm_connector.h>
+#include <drm/drm_modes.h>
+
+#include "../dispnv50/head.h"
+#include "../nouveau_connector.h"
+
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
+
+static const struct nv50_head_func test_head_func_with_or = {
+	.or = (void *)0x1,
+};
+
+static struct drm_display_mode make_1080p_mode(void)
+{
+	return (struct drm_display_mode) {
+		.clock = 148500,
+		.hdisplay = 1920,
+		.hsync_start = 2008,
+		.hsync_end = 2052,
+		.htotal = 2200,
+		.vdisplay = 1080,
+		.vsync_start = 1084,
+		.vsync_end = 1089,
+		.vtotal = 1125,
+		.flags = DRM_MODE_FLAG_PHSYNC | DRM_MODE_FLAG_PVSYNC,
+	};
+}
+
+static void nv50_head_test_mode_progressive(struct kunit *test)
+{
+	struct nv50_head *head;
+	struct nv50_head_atom *asyh;
+
+	head = kunit_kzalloc(test, sizeof(*head), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, head);
+	asyh = kunit_kzalloc(test, sizeof(*asyh), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, asyh);
+
+	head->func = &test_head_func_with_or;
+	asyh->state.adjusted_mode = make_1080p_mode();
+
+	nv50_head_atomic_check_mode(head, asyh);
+
+	KUNIT_EXPECT_EQ(test, asyh->mode.h.active, 2200);
+	KUNIT_EXPECT_EQ(test, asyh->mode.h.synce, 2052 - 2008 - 1);
+	KUNIT_EXPECT_EQ(test, asyh->mode.h.blanke, 2200 - 2008 - 1);
+	KUNIT_EXPECT_EQ(test, asyh->mode.h.blanks, (2200 - 2008 - 1) + 1920);
+
+	KUNIT_EXPECT_EQ(test, asyh->mode.v.active, 1125);
+	KUNIT_EXPECT_EQ(test, asyh->mode.v.synce, 1089 - 1084 - 1);
+	KUNIT_EXPECT_EQ(test, asyh->mode.v.blanke, 1125 - 1084 - 1);
+	KUNIT_EXPECT_EQ(test, asyh->mode.v.blanks, (1125 - 1084 - 1) + 1080);
+	KUNIT_EXPECT_EQ(test, asyh->mode.v.blank2e, 0);
+	KUNIT_EXPECT_EQ(test, asyh->mode.v.blank2s, 1);
+
+	KUNIT_EXPECT_FALSE(test, asyh->mode.interlace);
+	KUNIT_EXPECT_EQ(test, asyh->mode.clock, 148500);
+	KUNIT_EXPECT_FALSE(test, asyh->or.nhsync);
+	KUNIT_EXPECT_FALSE(test, asyh->or.nvsync);
+	KUNIT_EXPECT_TRUE(test, asyh->set.or);
+	KUNIT_EXPECT_TRUE(test, asyh->set.mode);
+}
+
+static void nv50_head_test_mode_interlaced_neg_sync(struct kunit *test)
+{
+	struct nv50_head *head;
+	struct nv50_head_atom *asyh;
+	struct drm_display_mode mode = make_1080p_mode();
+
+	head = kunit_kzalloc(test, sizeof(*head), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, head);
+	asyh = kunit_kzalloc(test, sizeof(*asyh), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, asyh);
+
+	head->func = &test_head_func_with_or;
+	mode.flags = DRM_MODE_FLAG_INTERLACE |
+		     DRM_MODE_FLAG_NHSYNC |
+		     DRM_MODE_FLAG_NVSYNC;
+	asyh->state.adjusted_mode = mode;
+
+	nv50_head_atomic_check_mode(head, asyh);
+
+	KUNIT_EXPECT_TRUE(test, asyh->mode.interlace);
+	/* CRTC_INTERLACE_HALVE_V halves vertical timings before doubling */
+	KUNIT_EXPECT_EQ(test, asyh->mode.v.blank2e,
+			(1125 / 2) + ((1125 / 2) - (1084 / 2) - 1));
+	KUNIT_EXPECT_EQ(test, asyh->mode.v.blank2s,
+			asyh->mode.v.blank2e + (1080 / 2));
+	KUNIT_EXPECT_EQ(test, asyh->mode.v.active, ((1125 / 2) * 2) + 1);
+	KUNIT_EXPECT_TRUE(test, asyh->or.nhsync);
+	KUNIT_EXPECT_TRUE(test, asyh->or.nvsync);
+}
+
+static void alloc_view_fixtures(struct kunit *test,
+				struct drm_connector **conn,
+				struct nv50_head_atom **armh,
+				struct nv50_head_atom **asyh,
+				struct nouveau_conn_atom **asyc)
+{
+	*conn = kunit_kzalloc(test, sizeof(**conn), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, *conn);
+	*armh = kunit_kzalloc(test, sizeof(**armh), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, *armh);
+	*asyh = kunit_kzalloc(test, sizeof(**asyh), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, *asyh);
+	*asyc = kunit_kzalloc(test, sizeof(**asyc), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, *asyc);
+	(*asyc)->state.connector = *conn;
+}
+
+static void nv50_head_test_view_scale_none(struct kunit *test)
+{
+	struct drm_connector *conn;
+	struct nv50_head_atom *armh, *asyh;
+	struct nouveau_conn_atom *asyc;
+
+	alloc_view_fixtures(test, &conn, &armh, &asyh, &asyc);
+	asyc->scaler.mode = DRM_MODE_SCALE_NONE;
+	asyc->scaler.full = false;
+
+	asyh->state.mode = (struct drm_display_mode) {
+		.hdisplay = 1280,
+		.vdisplay = 720,
+		.vtotal = 750,
+	};
+	asyh->state.adjusted_mode = make_1080p_mode();
+
+	nv50_head_atomic_check_view(armh, asyh, asyc);
+
+	KUNIT_EXPECT_EQ(test, asyh->view.iW, 1280);
+	KUNIT_EXPECT_EQ(test, asyh->view.iH, 720);
+	KUNIT_EXPECT_EQ(test, asyh->view.oW, 1280);
+	KUNIT_EXPECT_EQ(test, asyh->view.oH, 720);
+	KUNIT_EXPECT_TRUE(test, asyh->set.view);
+}
+
+static void nv50_head_test_view_scale_center(struct kunit *test)
+{
+	struct drm_connector *conn;
+	struct nv50_head_atom *armh, *asyh;
+	struct nouveau_conn_atom *asyc;
+
+	alloc_view_fixtures(test, &conn, &armh, &asyh, &asyc);
+	asyc->scaler.mode = DRM_MODE_SCALE_CENTER;
+
+	/* Smaller input than output: centered 1:1 */
+	asyh->state.mode = (struct drm_display_mode) {
+		.hdisplay = 800,
+		.vdisplay = 600,
+		.vtotal = 628,
+	};
+	asyh->state.adjusted_mode = make_1080p_mode();
+
+	nv50_head_atomic_check_view(armh, asyh, asyc);
+
+	KUNIT_EXPECT_EQ(test, asyh->view.iW, 800);
+	KUNIT_EXPECT_EQ(test, asyh->view.iH, 600);
+	KUNIT_EXPECT_EQ(test, asyh->view.oW, 800);
+	KUNIT_EXPECT_EQ(test, asyh->view.oH, 600);
+
+	/* Larger input than output: clamped to output dimensions */
+	asyh->state.mode = (struct drm_display_mode) {
+		.hdisplay = 2560,
+		.vdisplay = 1440,
+		.vtotal = 1481,
+	};
+
+	nv50_head_atomic_check_view(armh, asyh, asyc);
+
+	KUNIT_EXPECT_EQ(test, asyh->view.oW, 1920);
+	KUNIT_EXPECT_EQ(test, asyh->view.oH, 1080);
+}
+
+static void nv50_head_test_view_scale_aspect(struct kunit *test)
+{
+	struct drm_connector *conn;
+	struct nv50_head_atom *armh, *asyh;
+	struct nouveau_conn_atom *asyc;
+
+	alloc_view_fixtures(test, &conn, &armh, &asyh, &asyc);
+	asyc->scaler.mode = DRM_MODE_SCALE_ASPECT;
+
+	/* 4:3 input on 16:9 output -> letterbox left/right (1440x1080) */
+	asyh->state.mode = (struct drm_display_mode) {
+		.hdisplay = 800,
+		.vdisplay = 600,
+		.vtotal = 628,
+	};
+	asyh->state.adjusted_mode = make_1080p_mode();
+
+	nv50_head_atomic_check_view(armh, asyh, asyc);
+
+	KUNIT_EXPECT_EQ(test, asyh->view.oW, 1440);
+	KUNIT_EXPECT_EQ(test, asyh->view.oH, 1080);
+
+	/* 16:9 input on 4:3 output -> letterbox top/bottom (1024x576) */
+	asyh->state.mode = make_1080p_mode();
+	asyh->state.adjusted_mode = (struct drm_display_mode) {
+		.hdisplay = 1024,
+		.vdisplay = 768,
+		.vtotal = 806,
+	};
+
+	nv50_head_atomic_check_view(armh, asyh, asyc);
+
+	KUNIT_EXPECT_EQ(test, asyh->view.oW, 1024);
+	KUNIT_EXPECT_EQ(test, asyh->view.oH, 576);
+}
+
+static void nv50_head_test_view_underscan_and_3d(struct kunit *test)
+{
+	struct drm_connector *conn;
+	struct nv50_head_atom *armh, *asyh;
+	struct nouveau_conn_atom *asyc;
+
+	alloc_view_fixtures(test, &conn, &armh, &asyh, &asyc);
+	asyc->scaler.mode = DRM_MODE_SCALE_FULLSCREEN;
+	asyc->scaler.underscan.mode = UNDERSCAN_ON;
+	asyc->scaler.underscan.hborder = 40;
+	asyc->scaler.underscan.vborder = 20;
+
+	asyh->state.mode = (struct drm_display_mode) {
+		.hdisplay = 1920,
+		.vdisplay = 1080,
+		.vtotal = 1125,
+		.flags = DRM_MODE_FLAG_3D_FRAME_PACKING,
+	};
+	asyh->state.adjusted_mode = make_1080p_mode();
+
+	nv50_head_atomic_check_view(armh, asyh, asyc);
+
+	KUNIT_EXPECT_EQ(test, asyh->view.iW, 1920);
+	KUNIT_EXPECT_EQ(test, asyh->view.iH, 1080 + 1125);
+	KUNIT_EXPECT_EQ(test, asyh->view.oW, 1920 - 80);
+	KUNIT_EXPECT_EQ(test, asyh->view.oH, 1080 - 40);
+}
+
+static struct kunit_case nv50_head_test_cases[] = {
+	KUNIT_CASE(nv50_head_test_mode_progressive),
+	KUNIT_CASE(nv50_head_test_mode_interlaced_neg_sync),
+	KUNIT_CASE(nv50_head_test_view_scale_none),
+	KUNIT_CASE(nv50_head_test_view_scale_center),
+	KUNIT_CASE(nv50_head_test_view_scale_aspect),
+	KUNIT_CASE(nv50_head_test_view_underscan_and_3d),
+	{ }
+};
+
+static struct kunit_suite nv50_head_test_suite = {
+	.name = "nouveau-nv50-head",
+	.test_cases = nv50_head_test_cases,
+};
+
+kunit_test_suite(nv50_head_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for Nouveau dispnv50 head helpers");
+MODULE_LICENSE("GPL");
-- 
2.56.1

