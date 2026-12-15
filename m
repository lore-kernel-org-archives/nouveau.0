Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D56606A32C
	for <nouveau@archiver.kernel.org>; Tue, 15 Dec 2026 19:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8zu4Jq1
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 40CEA11227E;
	Tue, 15 Dec 2026 19:33:26 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 71E0340695;
	Tue, 15 Dec 2026 19:33:25 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797363205;
 b=fKqzrjs1TAIPOZGeNdP/lsuNDrOY0RYTNV+/VGFjlbZW49RKx0S1n5cjxw7T+eamYe6TE
 YG0eFxqpH199hPfPTFRzRkrEBbNrZJAqwZ8sd7NQ+3YqtA8PKrWfq4rb61J3GNM2zTDc2Bu
 iPbnJf5L8VN396qJl/43Yabpyzr3hFSg1qyao9VP+9f915HaS8ssrCLnT1TIRjtB+VraaR4
 YQwYvVYx/AzwO6vAj0zkyzxl9DdD6GmGsckPoLZxh8JPuoJtbGTRBNuFKManhvF/9XpkLEy
 8+Rep2A+hmfagGfa6bZToIDXgdGDyxFsSbP3TWUZxh94vEa83rMKf7f71jNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797363205; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=RGFFu+v1aUjuQQPmHdbE6cAb4hnX0dHXmqXnCJgk7RE=;
 b=OTYPsFjfYgjbDjPc1MIt8y1RBGvsYvoLTOWMy31KV56i750hihN7LyYwWzq71u8YW96d/
 M+7XD5VyWRxaXye2xyx28TCpxmpl9ieYzrj4n4yQwZx4phL54NFvUm2xnyMPsHv6wF+V+ct
 LXsFsETQ8D9JhkfaP9r6eJtlpg/Vxyxdwq3CRId0HMFD15DhO8m90d6tXNOQL6Bl7sCx3Vu
 r+wGn3N84BYJg+Mp/eRk3zQGna5oMhGs+aObQoHTxlBHdpqRp1ORXqLPOjlpQ0nAgzLO35k
 WY2mQZG+vaAFjgQYZwMPvZkRg1WWl4/Wklk8mddxKSbyWSKUrWp3OJHhZqiQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 4D63640192
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 19:33:22 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3D7D310EDB9
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 19:33:17 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-491971ac844so918523f8f.2
        for <nouveau@lists.freedesktop.org>;
 Tue, 15 Dec 2026 11:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797363196; x=1797967996;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RGFFu+v1aUjuQQPmHdbE6cAb4hnX0dHXmqXnCJgk7RE=;
        b=A8zu4Jq1Bh3msk3GSuHMGXp9khJYy0BiUoMjjcVSnaUp+5HBMVNUbRZFAEgFXYftyX
         sQDCGIErVBX/winDvCF12Q5sgHPdB/JxZjJ08H9xzBulboHcWcODcoM042x5fpCv6tUA
         N46zcOt4X4LZTJxB56rZniTzHqQrZmVpSlxV1hfo2Qkl5LC+rI4e77iOms/HYVxni0Si
         sGoQl6ZAiSpEVI81nBJgUXRpJRhVqNkenNS4/dItZ9mZdqAExnHtin1tSQDznDtYZoU7
         TxO0X2ZquU1jOD++PPj+NXX9wGeNaI0WPCUkZy0VXvdidha+VSJ0rYCTuOAZRjJksaDS
         YYEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363196; x=1797967996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RGFFu+v1aUjuQQPmHdbE6cAb4hnX0dHXmqXnCJgk7RE=;
        b=ph2d55bwGOklzLIKlKC5iHKd87dW+13BuqphvqExyvvKicmMARQKv4hWmHanD+Kfq2
         RKOrMQwrIcRxT+yQp11mcQ05Xu5GWTPNtTOi1uEwu3Ezc7oGZx7MAarM3PR/iNiLX3II
         gEi74AWCBMhgitmUZpHG5Act7rLTzNJ/aphAMBYU1MN3iLdw4KFHj4h/qE68Zpf8EHZk
         5o2WsT5E37Qh4aTlZDnheOQHUCljHo3Ugxc5OSSvZ8/n7JuqHKkvzpQ/M1c4LVv8537A
         k7I0B4BgY8xk6Hdsf9ra04OhxBdZAklOphTLlKBiG0FtRyLRxNTg5GyB7n8FOZthontE
         DREg==
X-Forwarded-Encrypted: i=1;
 AL+hErEKAl6BZJke5tDlBrqBN0wnh3u64oo93aANMZTQTDWd1Lz5MICs2kyZRnD8jgqDYeRGpmw5h12S@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH+f5kigR9sjcuXIwgAtgSF+nAf3cQrtgk2wGd9LY9q7evH68DE
	QenHo4zkL9zkZpu1hrurOUD94TQCQ8wfNuwRdNAzCnOe72dpKnwaua9i
X-Gm-Gg: AZFdTZdEtmYkqR2eoTp4220URdHjYV12oSB/l6cfJbV8cqs1yBV/yL+ChFKalIeo2+U
	3PZfnKdL/+WAfVKifuVpfs1cSPKTMkXuocE2OgCF9hZmFRWmB2OzsnFaVuWdORIShFzVWuMzbsG
	I/vQHOMEYVyIqONUC0x0sAznxyseGMjEzWf1Po0rqCkcns9VQlBjojSgrGU4OdarcqGFo/imSJ8
	Zry+7sQcqPGo+NwUHaEh/1eV3yoeacSDWM9auT89BQwgproURgM9DpSYbbJgCqzRAA1iEYQSQu3
	oGPu+2ksSC0YlzGS3v8hx0bmKXfCzD2jpWZEgBal5AF1T6SAR3GPd1iDXU+FAiMJBeJcljdwq04
	tTDdybK8L2EbmKbvNntrgG68oyh5h85E35Xj/e++8EdZZGEtLqjXefzJexVBewdYfJoBuGTNOda
	PKdIbnTuaYavohGkaGIORBTB6TnGYFNI96jfc99lcBZCYdkEGeHPRQjJeJJ0wu+Bg/+0lOCd5gl
	1bleTntu3TuWT0Ad+cYwTAFP2IiQbDfw9qE3hKkI7R2JEZRAmbbqEJ5I0myhaZwTG8pNrdTPCpO
	KjgkI/Z6XoJap260mi96R1aBpDiVai85SYr+bhaecJzSzsojuwTyLiOHA37I6vpyPg==
X-Received: by 2002:a05:6000:4b12:b0:48e:3697:708d with SMTP id
 ffacd0b85a97d-4ea5d18a7cbmr480654f8f.12.1797363195509;
        Tue, 15 Dec 2026 11:33:15 -0800 (PST)
Received: from alienfox ([87.201.31.233])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5d4cdsm424652f8f.31.2026.12.15.11.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:33:15 -0800 (PST)
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
To: linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper
 and Blackwell
Date: Tue, 15 Dec 2026 23:32:26 +0400
Message-ID: <20261215193227.60877-3-mohamedahmedegypt2001@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
References: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 3JFPORASIRDSVHJFRQICEKIFWJYTMHFF
X-Message-ID-Hash: 3JFPORASIRDSVHJFRQICEKIFWJYTMHFF
X-MailFrom: mohamedahmedegypt2001@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Mary Guillemard <mary@mary.zone>, nouveau@lists.freedesktop.org,
 Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>, stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/3JFPORASIRDSVHJFRQICEKIFWJYTMHFF/>
Archived-At: 
 <https://lore.freedesktop.org/20261215193227.60877-3-mohamedahmedegypt2001@gmail.com/>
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

When BAR2 is disabled during FBSR resume (while restoring BAR2 page
tables through the BAR0 PRAMIN window), r535_bar_flush() falls back to
g84_bar_flush(), which polls 0x070000 (NV_PFLUSH). That register does not
exist on Hopper+. OpenRM instead flushes FB writes via the
NV_XAL_EP_UFLUSH_FB_FLUSH (0x10f800 / 0x10f804) registers.

Store the hardware flush callback on struct nvkm_bar_func for r535 BAR
instances, add gh100_bar_flush() and gh100_bar_new() using the XAL_EP
UFLUSH registers, and wire GH100, GB10x, and GB20x to gh100_bar_new().

Fixes: 53dac0623853 ("drm/nouveau/gsp: add support for 570.144")
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
---
 .../include/nvhw/ref/gh100/pri_nv_xal_ep.h    |  9 +++
 .../gpu/drm/nouveau/include/nvkm/subdev/bar.h |  2 +
 .../gpu/drm/nouveau/nvkm/engine/device/base.c | 16 ++---
 .../gpu/drm/nouveau/nvkm/subdev/bar/Kbuild    |  1 +
 .../gpu/drm/nouveau/nvkm/subdev/bar/gh100.c   | 64 +++++++++++++++++++
 .../gpu/drm/nouveau/nvkm/subdev/bar/priv.h    |  1 +
 .../drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c |  8 ++-
 7 files changed, 90 insertions(+), 11 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c

diff --git a/drivers/gpu/drm/nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h b/drivers/gpu/drm/nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h
index 1a891bd33fa3..f534429d4e4b 100644
--- a/drivers/gpu/drm/nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h
+++ b/drivers/gpu/drm/nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h
@@ -5,6 +5,15 @@
 #ifndef __gh100_pri_nv_xal_ep_h__
 #define __gh100_pri_nv_xal_ep_h__
 
+#define NV_XAL_EP_UFLUSH_FB_FLUSH                                              0x0010f800
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_TOKEN                                              30:0
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED                                    0x0010f804
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED_TOKEN                                    30:0
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED_STATUS                                  31:31
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED_STATUS_IDLE                               0x0
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED_STATUS_BUSY                               0x1
+#define NV_XAL_EP_MEMOP_MAX_OUTSTANDING                                               140
+
 #define NV_XAL_EP_BAR0_WINDOW_BASE_SHIFT                                         0x000010
 #define NV_XAL_EP_BAR0_WINDOW_BASE                                                   21:0
 #define NV_XAL_EP_BAR0_WINDOW                                                  0x0010fd40
diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h b/drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h
index 089cbd506f20..15c61a9ac860 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h
@@ -35,4 +35,6 @@ int gm107_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct
 int gm20b_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_bar **);
 int gv11b_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_bar **);
 int tu102_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_bar **);
+int gh100_bar_new(struct nvkm_device *device, enum nvkm_subdev_type type,
+		  int inst, struct nvkm_bar **pbar);
 #endif
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
index 472fb3bc6f40..913703d69d6c 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
@@ -2710,7 +2710,7 @@ nv177_chipset = {
 static const struct nvkm_device_chip
 nv180_chipset = {
 	.name = "GH100",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fault    = { 0x00000001, tu102_fault_new },
 	.fb       = { 0x00000001, gh100_fb_new },
 	.fsp      = { 0x00000001, gh100_fsp_new },
@@ -2831,7 +2831,7 @@ nv197_chipset = {
 static const struct nvkm_device_chip
 nv1a0_chipset = {
 	.name = "GB100",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb100_fb_new },
 	.fsp      = { 0x00000001, gb100_fsp_new },
 	.gsp      = { 0x00000001, gb100_gsp_new },
@@ -2846,7 +2846,7 @@ nv1a0_chipset = {
 static const struct nvkm_device_chip
 nv1a2_chipset = {
 	.name = "GB102",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb100_fb_new },
 	.fsp      = { 0x00000001, gb100_fsp_new },
 	.gsp      = { 0x00000001, gb100_gsp_new },
@@ -2861,7 +2861,7 @@ nv1a2_chipset = {
 static const struct nvkm_device_chip
 nv1b2_chipset = {
 	.name = "GB202",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
@@ -2877,7 +2877,7 @@ nv1b2_chipset = {
 static const struct nvkm_device_chip
 nv1b3_chipset = {
 	.name = "GB203",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
@@ -2893,7 +2893,7 @@ nv1b3_chipset = {
 static const struct nvkm_device_chip
 nv1b5_chipset = {
 	.name = "GB205",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
@@ -2909,7 +2909,7 @@ nv1b5_chipset = {
 static const struct nvkm_device_chip
 nv1b6_chipset = {
 	.name = "GB206",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
@@ -2925,7 +2925,7 @@ nv1b6_chipset = {
 static const struct nvkm_device_chip
 nv1b7_chipset = {
 	.name = "GB207",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild
index 8faee3317a74..01b3f29ebad2 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild
@@ -7,3 +7,4 @@ nvkm-y += nvkm/subdev/bar/gk20a.o
 nvkm-y += nvkm/subdev/bar/gm107.o
 nvkm-y += nvkm/subdev/bar/gm20b.o
 nvkm-y += nvkm/subdev/bar/tu102.o
+nvkm-y += nvkm/subdev/bar/gh100.o
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c
new file mode 100644
index 000000000000..6d02772e9947
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c
@@ -0,0 +1,64 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Valve Corp.
+ */
+#include "gf100.h"
+
+#include <nvhw/drf.h>
+#include <nvhw/ref/gh100/pri_nv_xal_ep.h>
+#include <subdev/gsp.h>
+#include <subdev/timer.h>
+
+static bool
+check_completed_token(struct nvkm_device *device, u32 start_token)
+{
+	u32 v = nvkm_rd32(device, NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED);
+	u32 completed_token;
+
+	completed_token = NVVAL_GET(v, NV_XAL_EP_UFLUSH, FB_FLUSH_COMPLETED, TOKEN);
+
+	/* Token advanced past ours - our flush is done regardless of BUSY. */
+	if (((start_token - completed_token) &
+	     DRF_MASK(NV_XAL_EP_UFLUSH_FB_FLUSH_TOKEN)) >
+	    NV_XAL_EP_MEMOP_MAX_OUTSTANDING)
+		return true;
+
+	if (NVDEF_TEST(v, NV_XAL_EP_UFLUSH, FB_FLUSH_COMPLETED, STATUS, ==, BUSY))
+		return false;
+
+	return true;
+}
+
+static void
+gh100_bar_flush(struct nvkm_bar *bar)
+{
+	struct nvkm_device *device = bar->subdev.device;
+	u32 start_token;
+
+	start_token = nvkm_rd32(device, NV_XAL_EP_UFLUSH_FB_FLUSH);
+	start_token = NVVAL_GET(start_token, NV_XAL_EP_UFLUSH, FB_FLUSH, TOKEN);
+
+	nvkm_msec(device, 2000,
+		if (check_completed_token(device, start_token))
+			break;
+	);
+}
+
+static const struct nvkm_bar_func
+gh100_bar = {
+	.dtor = gf100_bar_dtor,
+	.oneinit = gf100_bar_oneinit,
+	.bar1.vmm = gf100_bar_bar1_vmm,
+	.bar2.vmm = gf100_bar_bar2_vmm,
+	.flush = gh100_bar_flush,
+};
+
+int
+gh100_bar_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,
+	      struct nvkm_bar **pbar)
+{
+	if (!nvkm_gsp_rm(device->gsp))
+		return -ENODEV;
+
+	return r535_bar_new_(&gh100_bar, device, type, inst, pbar);
+}
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h
index cb898a4d61df..1cfaf6fc35d1 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h
@@ -24,6 +24,7 @@ struct nvkm_bar_func {
 	} bar1, bar2;
 
 	void (*flush)(struct nvkm_bar *);
+	void (*hw_flush)(struct nvkm_bar *bar);
 };
 
 void nv50_bar_bar1_fini(struct nvkm_bar *);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
index 9b907d9e80af..4aa347da9b88 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
@@ -35,11 +35,12 @@
 static void
 r535_bar_flush(struct nvkm_bar *bar)
 {
-	/* Use NV_PFLUSH in resume path - needed on R570 to flush writes before
-	 * BAR2 page tables have been restored.
+	/* Use the hardware PRI flush in resume path - needed on R570 to flush
+	 * writes before BAR2 page tables have been restored.
 	 */
 	if (unlikely(!bar->bar2)) {
-		g84_bar_flush(bar);
+		if (bar->func->hw_flush)
+			bar->func->hw_flush(bar);
 		return;
 	}
 
@@ -205,6 +206,7 @@ r535_bar_new_(const struct nvkm_bar_func *hw, struct nvkm_device *device,
 	rm->bar2.wait = r535_bar_bar2_wait;
 	rm->bar2.vmm = hw->bar2.vmm;
 	rm->flush = r535_bar_flush;
+	rm->hw_flush = hw->flush;
 
 	ret = gf100_bar_new_(rm, device, type, inst, &bar);
 	if (ret) {
-- 
2.56.1

