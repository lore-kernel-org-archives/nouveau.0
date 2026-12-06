Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8542E606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 16:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j7tUpX/d
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 6F0DA10EE43;
	Sun,  6 Dec 2026 16:21:36 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id A5F6840515;
	Sun, 06 Dec 2026 16:21:32 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796574092;
 b=i0vOB26OiNqYyLsyg6AhVhm5NPT62FiY2V5KruCl2lAu51Hg54Q7lKnWfT0179S6XfU4c
 r5sDUF3GNlgKaqCE/+wBkapdCpwxeC6XTqr6O4OP7dDNIgMGHyIV0+0krYA5OFsNklzWtVK
 u0s82ZotBfTCG8+TWitfL1xUdvPn25COYrqMkVa5R5QSK6jj5Fqu0plry8zNRFtLzTrpb2i
 y6e6nzT1YE+DQUF/uLvVBWf+Bp4n87QOisvnoGWuNuEn9btfyst2eHmgYijOVvUXEzVJuLK
 Q4H6BRLGhSpDw6OYK2qQonHf9PWrd4JxDU75IckKfSCDK97LajToY6dnZg7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796574092; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=C2JnTbWK05oah6P6aY2N3UQpBbkaNNx36u/Wr7Ddw2Q=;
 b=gDLVAiPRNCvWb/1BJpvfl/FLkTfGyuWpLYmraeWwnDJPpEBtiZyYRULy7swMmC2MWwHjj
 sOm2YyMIoBRjZWedfq7KcFK7vq7WQ9XPB1f55DbKFPanU2ngLF/uRHEMi03pCF/xzgwVhR2
 WwG/xaLSljurraUVc1ZNNqo8rOdlUe2w5FyNMrGgdJulWQK5kr11xtmPjACILJ7W40CVJpZ
 nZSk6VtdTc0uzrtUU+CzQ3EyUPg1wZf4ewUReE8acOUiP3igST2Ndx8YgG0plxYfXe5u0nl
 CNRIi/Q8q/icp0/l7/g6tKfgngnOVQI6JK58M/gcqQRoVrVDa34IK9R0UjVg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id B9549404BE
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 16:21:29 +0000 (UTC)
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com
 [74.125.82.51])
	by gabe.freedesktop.org (Postfix) with ESMTPS id AD3EA10ED82
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 16:21:24 +0000 (UTC)
Received: by mail-dl1-f51.google.com with SMTP id
 a92af1059eb24-1a2761c69fbso5916435c88.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 08:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796574084; x=1797178884;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C2JnTbWK05oah6P6aY2N3UQpBbkaNNx36u/Wr7Ddw2Q=;
        b=j7tUpX/dbyaNfsyw40EZ0JFk4nq/mH/ZtFuX9zYBo1vyyvvp+uuJm0SRiG0+fI7nPf
         zoArsoz3hU2B8afZfhgHtT2mEfWTPBhrai/9RhnNVsLNY7+dC89IT2tvsToJZ21z+7jy
         sKvnQLUvWqK11/RylqjceXl9cCjbMqdnqbphjTnr2ZOOKav5YXCr0VHq5aT+TT3JfXIj
         OBiBS6D3soqY7yq7FFDSOX4fRzCSm83XYPjZSCvzXBDlpeBtgOxjvDC8RsjzVoiD3qeC
         jdA2Cbo+N0oetd2DZQsqjCQbULe+bUXXkqB7C0Sgcyw/9pwOo3/5VGPTXaVcS5uBshEE
         ZSPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574084; x=1797178884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C2JnTbWK05oah6P6aY2N3UQpBbkaNNx36u/Wr7Ddw2Q=;
        b=fSIGVOirRNp0SitTvfL0+z9L6YAgrIYbLklb9xglTUjAxzIpwj4AKd4kgsFQneu4xi
         JmEuUCIdaRMBQRpJ7xOQFoMnwmrF4/Z/7wntoT9qIKNF1LGOhSOYCciNjuc4Bj6eKw5Q
         C2JFOB5YJlwvXU2UcVD+dk6BarIpBGETOGvnRttNwPB1SjOoLJL3BWMvgVIge+My6syn
         icLYcEmVjDzf6SXzPFpsK/Lf4zwB8cQgAnTAn3Ul8sS8Obs0LmWOgw07yjagp/7CEXWF
         TucgnZiwK2cWY/B2TtkRe0LUF2Ok8suYemkfoB7MBUf8IKzYiMH2f2fq7wMPNhIFR/km
         oeJw==
X-Forwarded-Encrypted: i=1;
 AL+hErGiUkTOxugW1ZevpZsY5dUSJIMNtUXR1W9XPtSB7VW7UX2zSooEYeIba05PV8VjWph6I1n0B1SO@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/Gp1hPwK6Ua2dS7sQBiTZwqAuiY5lwBAvfntLWfGardH4iBEdM
	6dK2bU1kSpGgjHec0zPUZTMwyKekkXCtlywGzemZ0YBv8jgcuI98YZHa
X-Gm-Gg: AZFdTZdzuHwK1oTu6jJ2AD67e9WimwPPQLx5i5v1lw2na25cOnFoMc1K5mEOKcj4DyA
	cRIdROUcHp3Ldi6UstQPtYDZJqlW6S4QYg73TBHPd/h9cJHkoDt5LX+UACX8f8HBWd0z1d0bRPc
	KLRwY9cfTpiwKk28zb0LCk3uSQAYfR+hyKkW+h77KjBos/GISLKJSP2/eb5WO02G7dYU2V+mRs+
	fePaWz4ESIDT1wXAxNfCNGTg6HToQxCsemRZ8uH5b4cHmuVKchILNRPZz/9BjLwiRw6q61u3vJO
	hGrfftQ+mRkS39fVJNjflX0CQUtBOwnh1dSv5tQgNWM5y6QaKY7p50PNjjgcqWFfosTXGCo4KOt
	Q1+3l9EWw82fvt/4fhJR//hzLq316DMiPkBRofM5N6dok8BEOGAB4VA0r93DhuqVWOiqo8cVOIq
	8RrGQwPyMzgJiTwLcuOyodAwqfSbse2Yck6bx9ocmFDPZ6p6Hte9K2xfr1ewHAwcyGLFa5/vymg
	Md0REk17YWCADUOcg02D0gV8ADy1MA+VAHQAMFLHzF/LUiM+foUnImRlBXvMaCdi/1LCI8ZNgfk
	0xFi22mX+BeXNVvWQ41Ud+tCuB7N8jjz0e3VuT0606svMdEhzDW7pi72ULw=
X-Received: by 2002:a05:701b:2095:10b0:1b2:6855:998a with SMTP id
 a92af1059eb24-1b5d710d668mr8609878c88.34.1796574083756;
        Sun, 06 Dec 2026 08:21:23 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d646217esm24288716c88.11.2026.12.06.08.21.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:21:23 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v3 1/2] drm/nouveau: add KUnit tests for dispnv50 head helpers
Date: Sun,  6 Dec 2026 13:21:09 -0300
Message-ID: <20261206162110.136454-2-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206162110.136454-1-muniquefeitoz4@gmail.com>
References: <20261206160217.108624-1-muniquefeitoz4@gmail.com>
 <20261206162110.136454-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: NA4FET3UU7EN3VNYK574Q5J5JV3SZOFK
X-Message-ID-Hash: NA4FET3UU7EN3VNYK574Q5J5JV3SZOFK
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/NA4FET3UU7EN3VNYK574Q5J5JV3SZOFK/>
Archived-At: 
 <https://lore.freedesktop.org/20261206162110.136454-2-muniquefeitoz4@gmail.com/>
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

