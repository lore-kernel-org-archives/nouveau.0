Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBDD606A321
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 16:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omsq2Qa8
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 37C7C10EE54;
	Sun,  6 Dec 2026 16:41:44 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 52CA240503;
	Sun, 06 Dec 2026 16:41:42 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796575302;
 b=ozKSgaGaNKAx49JM8bp5EPw/OporTYuwa7cXzsZpd7P11p+UuKL0IDv6VJufh1MU9mdkF
 XbMsgkIPG8NvTHQE2gHCtnPy+w5rLCwErIC6qtiWex1mxVri2kveD/pEsxGaFZAJDCjUvc7
 uEXG6ujA0fHJRqoo9xyJenu0lI2Uf+tfskq+QPrDtU8dk/fTLBe7rDJ0kaaMCllaL7RfG/m
 CIP0KWBP9E1aZosn+5bQXu7EAjFEYbsRGotkCzJrYdGmtuVsjbGxty2gUSNNMh9N5c3NOt8
 b2QjuLeR8ghTB+jMC5emjw/VA0WHJ5Dw9VBLLkMzGSmmAUTKxzZimft/JjXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796575302; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=x67E5H0es2JTQYrw0icnNTe/DHefUEGQqO0hp65lACk=;
 b=y7ppT1ZGbZR4uevMKJh8W1lAYGVwrdOc763yvzjs9X+8BOMFirIBwojxd4EUk8jHvl/F0
 XzbnQG8Xb8ZCURUw0iVCDh+NU3gneyVth7IFZhrjr0V+JVDPYCc1n2cs7/6UGifYFp8M3Xm
 ThKvHiib91+qxLpwQkCJro7yzWUmuXkkhZxa/NJv+7rCND3pqpqiONlmBtpStbDmIgFI3jX
 pGVANkGpNqVME/Dfo/xKU5ZPZ9kpy+uIL5Q0Xlnq2cNz18v1mIPdyclMkKw31XesRHZSBoD
 VLGo8IuQySVTXibSr6eKFt1P2rW+/V1OxLzd0VOTtl0Tgu5f7XTpkWvjXGrA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 3CB41402ED
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 16:41:39 +0000 (UTC)
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com
 [74.125.82.53])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0CBF610EE39
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 16:41:34 +0000 (UTC)
Received: by mail-dl1-f53.google.com with SMTP id
 a92af1059eb24-1b5d5df1f13so3062742c88.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 08:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575293; x=1797180093;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x67E5H0es2JTQYrw0icnNTe/DHefUEGQqO0hp65lACk=;
        b=omsq2Qa8+xT/mbVcQWA2fgyIZoTam/Arulr59Dx+tD83PEoNsB7itXVigPwK9mWrfZ
         kAI5eu6KKJNC8ANqKAPQZ48TWIFKrQM/9j7+BvLWnWkDJbKNSeEzgHET4Fx890zD8l+/
         JwgNHKA9Do7UJO/b0w6n3xvLd90GxggwBV5g0Bj80u0JA4bwOddYQY+9cP8fvIdI8ThG
         p6MQX3q/LBtUb4tTqpe/fLY2YR6xJ8EBhvICXZDvGOEL1K5uoI8uSOtPa1E0HZNXtSBK
         7g7lih/cDOh6E7VtAcfUJRIrfUEtvhTCXhI/TKPUng0s1CmwXRv5FEzQeHEO51qQWNyA
         jLDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575293; x=1797180093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x67E5H0es2JTQYrw0icnNTe/DHefUEGQqO0hp65lACk=;
        b=QjvbjaknVCfTk6O2o9mF2PwM7pvPiAfooQIVsFLHhY7I5ab690a7W90EikMe0vhOKg
         +Ykvty11NKWBaMOSI/3PcWqRcAXSCBEpekAa0XZiaPQV3JlytY4KtbbSp/Stl1LDlQKa
         JPmyJKGgG661ZCOH8gEleLwmkVjiJ+3E5m85PLkWpTmb8JYBc1gY0e0xK3NcqzoPPTzm
         p9SvOIsHNBLk+puejcZDXjYdsd3YSELlC3goGpDjy7G+1zOm73gkv+oLNtMawaWAZQ+m
         4L8Lyi5//9C/g48+JX3llZ9Ta5Kz7K/nHQ4IOltJoDh+gA4QYJkJZ5vr7PYeBMYphi7R
         trSg==
X-Forwarded-Encrypted: i=1;
 AL+hErHKaFatGjgfe9BwgEYqCbljcRvbQDsBIw7YKHJtToESOKip7nQCd3t83pM9vJOs1wVmJ5YNaDUv@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8kzL3DYOgLZKTTbAxBCkN4mjih6I/eu59TzzdAF1b5n7QmFF/s
	jx5DE9Ymq/oxv2woTRGyZTsaHl6AAHT7P8MRiPCewsDXHFLZNIrhLoyS
X-Gm-Gg: AZFdTZePxJZXrt8I2iD+kgwFpGCn6JNeVqy3+RmipFZ6plvQB0EYKOGzBcm527u7C1E
	fFj8wLtrAK7Lwh7o9X7QMHRmCOXxsFB5lbxPPvqHT1zEAXzeoFX2oPOMi8vx2kvg4/YA8FS9OK5
	rjdyW4T4jUrBb49Vj+RmbNOSVDlN8qRqVuzTG7dbNU857D267vLfAKeTxxsr+jZt8z2k0IW/0sl
	7QiTVPsLql0WpvdBKDkHJWI7a5Vz/st5M8PKddxGhLIQKifPGXpHtQsVt9AkPV62Xe9hdoGVY+p
	Pk6gRxzhttO4V6Ppd1MKhM0qnHrh+6wxSJt6zwUZlCsx/1f9cU/GAArKYEMSyizcs5kuFzFGrdb
	t3Fs99URXZUyWorpf9zVrKO+EMBzOlp/t1PhawQjxOCQYW5862ruieFgHFCyurb1EI8pPpsZ8Au
	k8TWd+XnxD4ox9XnaWo4qlODDjmOSWMqMt0gVxl90xaKUTRN9iWD/OOWT2DXoB/foLseKOTht9j
	CPVqbnl9fkbAjCnbv88wRPapDXN6bf3NyCbTrK2g+F3bW8r0M16fQ0+/j6f7qQX1cU4QsX8oLlW
	L51WjZdUx/jcF0AUiKfJdk9iABo24OaNjsB38GEsVhyGmpjD+F1ZjH7G1FI=
X-Received: by 2002:a05:701a:c9ca:20b0:1b2:557a:aa12 with SMTP id
 a92af1059eb24-1b5d7114ec7mr7426230c88.15.1796575293041;
        Sun, 06 Dec 2026 08:41:33 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6451976sm25245799c88.10.2026.12.06.08.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:41:32 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v4 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for
 head timing readback
Date: Sun,  6 Dec 2026 13:41:15 -0300
Message-ID: <20261206164116.172555-2-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206164116.172555-1-muniquefeitoz4@gmail.com>
References: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
 <20261206164116.172555-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: XHYARP2RFFBYC4QSRTFPEKLECAWESUVM
X-Message-ID-Hash: XHYARP2RFFBYC4QSRTFPEKLECAWESUVM
X-MailFrom: muniquefeitoz4@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Munique Feitoza <muniquefeitoz4@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/XHYARP2RFFBYC4QSRTFPEKLECAWESUVM/>
Archived-At: 
 <https://lore.freedesktop.org/20261206164116.172555-2-muniquefeitoz4@gmail.com/>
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

Add NVIF_HEAD_V0_STATE and nvif_head_state() to expose the hardware head
timings and pixel clock already read by nvkm_head_func.state() to the
DRM client layer.

Widen nvkm_head_state.hz to 64 bits for Blackwell+ clocks, mask and
apply the ADJ1000DIV1001 bit in gf119_head_state()/gv100_head_state(),
and drop the spurious WARN_ON(1) on valid non-18/24/30-bit PIXEL_DEPTH
encodings during firmware readout.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/include/nvif/head.h   | 14 ++++++++++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h | 18 +++++++++++++
 drivers/gpu/drm/nouveau/nvif/head.c           | 25 +++++++++++++++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  | 16 ++++++-----
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  | 11 ++++++--
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  | 11 ++++++--
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  3 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   | 27 +++++++++++++++----
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  | 26 ++++++++++++++++++
 9 files changed, 134 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvif/head.h b/drivers/gpu/drm/nouveau/include/nvif/head.h
index 3ec36999e9560d..207021697a40e9 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/head.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/head.h
@@ -18,6 +18,20 @@ nvif_head_id(struct nvif_head *head)
 	return head->object.handle;
 }
 
+struct nvif_head_state {
+	u64 hz;
+	u16 htotal;
+	u16 hsynce;
+	u16 hblanke;
+	u16 hblanks;
+	u16 vtotal;
+	u16 vsynce;
+	u16 vblanke;
+	u16 vblanks;
+	bool interlaced;
+};
+
+int nvif_head_state(struct nvif_head *head, struct nvif_head_state *state);
 int nvif_head_vblank_event_ctor(struct nvif_head *, const char *name, nvif_event_func, bool wait,
 				struct nvif_event *);
 #endif
diff --git a/drivers/gpu/drm/nouveau/include/nvif/if0013.h b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
index 6756c7467ae4ef..2bb3735600a2c1 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/if0013.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
@@ -16,6 +16,7 @@ union nvif_head_event_args {
 };
 
 #define NVIF_HEAD_V0_SCANOUTPOS 0x00
+#define NVIF_HEAD_V0_STATE      0x01
 
 union nvif_head_scanoutpos_args {
 	struct nvif_head_scanoutpos_v0 {
@@ -32,4 +33,21 @@ union nvif_head_scanoutpos_args {
 		__u16 hline;
 	} v0;
 };
+
+union nvif_head_state_args {
+	struct nvif_head_state_v0 {
+		__u8  version;
+		__u8  interlaced;
+		__u8  pad02[6];
+		__u64 hz;
+		__u16 htotal;
+		__u16 hsynce;
+		__u16 hblanke;
+		__u16 hblanks;
+		__u16 vtotal;
+		__u16 vsynce;
+		__u16 vblanke;
+		__u16 vblanks;
+	} v0;
+};
 #endif
diff --git a/drivers/gpu/drm/nouveau/nvif/head.c b/drivers/gpu/drm/nouveau/nvif/head.c
index f00e01d232db43..e00780918366d6 100644
--- a/drivers/gpu/drm/nouveau/nvif/head.c
+++ b/drivers/gpu/drm/nouveau/nvif/head.c
@@ -26,6 +26,31 @@
 #include <nvif/class.h>
 #include <nvif/if0013.h>
 
+int
+nvif_head_state(struct nvif_head *head, struct nvif_head_state *state)
+{
+	struct nvif_head_state_v0 args;
+	int ret;
+
+	args.version = 0;
+
+	ret = nvif_object_mthd(&head->object, NVIF_HEAD_V0_STATE, &args, sizeof(args));
+	if (ret)
+		return ret;
+
+	state->hz      = args.hz;
+	state->htotal  = args.htotal;
+	state->hsynce  = args.hsynce;
+	state->hblanke = args.hblanke;
+	state->hblanks = args.hblanks;
+	state->vtotal  = args.vtotal;
+	state->vsynce  = args.vsynce;
+	state->vblanke = args.vblanke;
+	state->vblanks = args.vblanks;
+	state->interlaced = args.interlaced;
+	return 0;
+}
+
 int
 nvif_head_vblank_event_ctor(struct nvif_head *head, const char *name, nvif_event_func func,
 			    bool wait, struct nvif_event *event)
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
index d0360610f9fad3..f6a568dd4b53ce 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
@@ -92,7 +92,8 @@ gb202_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 {
 	struct nvkm_device *device = head->disp->engine.subdev.device;
 	const u32 hoff = (state == &head->arm) * 0x8000 + head->id * 0x800;
-	u32 data;
+	u32 data, lo, hi;
+	u64 hz;
 
 	data = nvkm_rd32(device, 0x682064 + hoff);
 	state->vtotal = (data & 0xffff0000) >> 16;
@@ -106,11 +107,13 @@ gb202_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	data = nvkm_rd32(device, 0x682070 + hoff);
 	state->vblanks = (data & 0xffff0000) >> 16;
 	state->hblanks = (data & 0x0000ffff);
-	/* Bit 31 is ADJ1000DIV1001, not a HERTZ bit. We don't have enough bits
-	 * to add the full clock in hz on Blackwell (35 bits), but state->hz
-	 * is unused and obsolete under GSP so this is fine.
-	 */
-	state->hz = nvkm_rd32(device, 0x68200c + hoff) & 0x7fffffff;
+	state->interlaced = (nvkm_rd32(device, 0x682008 + hoff) & 0x3) == 1;
+	lo = nvkm_rd32(device, 0x68200c + hoff);
+	hi = nvkm_rd32(device, 0x6820c0 + hoff);
+	hz = (u64)(hi & 0xf) << 31 | (lo & 0x7fffffff);
+	if (lo & BIT(31))
+		hz = DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
+	state->hz = hz;
 
 	data = nvkm_rd32(device, 0x682004 + hoff);
 	switch ((data & 0x000000f0) >> 4) {
@@ -119,7 +122,6 @@ gb202_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	case 1: state->or.depth = 18; break;
 	default:
 		state->or.depth = 18;
-		WARN_ON(1);
 		break;
 	}
 }
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
index 83a1323600ae78..a0c6332e06d209 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
@@ -438,7 +438,15 @@ gf119_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	data = nvkm_rd32(device, 0x640420 + hoff);
 	state->vblanks = (data & 0xffff0000) >> 16;
 	state->hblanks = (data & 0x0000ffff);
-	state->hz = nvkm_rd32(device, 0x640450 + hoff);
+	state->interlaced = (nvkm_rd32(device, 0x640408 + hoff) & 0x1) == 1;
+	data = nvkm_rd32(device, 0x640450 + hoff);
+	{
+		u64 hz = data & 0x7fffffff;
+
+		if (data & BIT(31))
+			hz = DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
+		state->hz = hz;
+	}
 
 	data = nvkm_rd32(device, 0x640404 + hoff);
 	switch ((data & 0x000003c0) >> 6) {
@@ -448,7 +456,6 @@ gf119_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	case 0: state->or.depth = 18; break; /*XXX: "default" */
 	default:
 		state->or.depth = 18;
-		WARN_ON(1);
 		break;
 	}
 }
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
index 0608266188d3ea..c3b2fffc427410 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
@@ -282,7 +282,15 @@ gv100_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	data = nvkm_rd32(device, 0x682070 + hoff);
 	state->vblanks = (data & 0xffff0000) >> 16;
 	state->hblanks = (data & 0x0000ffff);
-	state->hz = nvkm_rd32(device, 0x68200c + hoff);
+	state->interlaced = (nvkm_rd32(device, 0x682008 + hoff) & 0x3) == 1;
+	data = nvkm_rd32(device, 0x68200c + hoff);
+	{
+		u64 hz = data & 0x7fffffff;
+
+		if (data & BIT(31))
+			hz = DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
+		state->hz = hz;
+	}
 
 	data = nvkm_rd32(device, 0x682004 + hoff);
 	switch ((data & 0x000000f0) >> 4) {
@@ -291,7 +299,6 @@ gv100_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	case 1: state->or.depth = 18; break;
 	default:
 		state->or.depth = 18;
-		WARN_ON(1);
 		break;
 	}
 }
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h b/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
index 5976498da90947..6c0669eff23a70 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
@@ -20,7 +20,8 @@ struct nvkm_head {
 		u16 vsynce;
 		u16 vblanke;
 		u16 vblanks;
-		u32 hz;
+		u64 hz;
+		bool interlaced;
 
 		/* Prior to GF119, these are set by the OR. */
 		struct {
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
index 03a5f88a4b993c..f7abf9e366d004 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
@@ -408,7 +408,10 @@ nv50_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	struct nvkm_device *device = head->disp->engine.subdev.device;
 	const u32 hoff = head->id * 0x540 + (state == &head->arm) * 4;
 	u32 data;
+	u64 hz;
 
+	data = nvkm_rd32(device, 0x610a48 + hoff);
+	state->interlaced = ((data >> 1) & 0x3) == 1;
 	data = nvkm_rd32(device, 0x610ae8 + hoff);
 	state->vblanke = (data & 0xffff0000) >> 16;
 	state->hblanke = (data & 0x0000ffff);
@@ -421,7 +424,21 @@ nv50_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	data = nvkm_rd32(device, 0x610b00 + hoff);
 	state->vsynce = (data & 0xffff0000) >> 16;
 	state->hsynce = (data & 0x0000ffff);
-	state->hz = (nvkm_rd32(device, 0x610ad0 + hoff) & 0x003fffff) * 1000;
+	data = nvkm_rd32(device, 0x610ad0 + hoff);
+	switch ((data & 0x00c00000) >> 22) {
+	case 0:
+		hz = 25175000;
+		break;
+	case 1:
+		hz = 28322000;
+		break;
+	default:
+		hz = (u64)(data & 0x003fffff) * 1000;
+		break;
+	}
+	if (data & BIT(24))
+		hz = DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
+	state->hz = hz;
 }
 
 static const struct nvkm_head_func
@@ -1146,7 +1163,7 @@ nv50_disp_super_3_0(struct nvkm_disp *disp, struct nvkm_head *head)
 		return;
 
 	/* Execute OnInt3 IED script. */
-	nv50_disp_super_ied_on(head, ior, 1, head->asy.hz / 1000);
+	nv50_disp_super_ied_on(head, ior, 1, div_u64(head->asy.hz, 1000));
 
 	/* OR-specific handling. */
 	if (ior->func->war_3)
@@ -1157,7 +1174,7 @@ static void
 nv50_disp_super_2_2_dp(struct nvkm_head *head, struct nvkm_ior *ior)
 {
 	struct nvkm_subdev *subdev = &head->disp->engine.subdev;
-	const u32      khz = head->asy.hz / 1000;
+	const u32      khz = div_u64(head->asy.hz, 1000);
 	const u32 linkKBps = ior->dp.bw * 27000;
 	const u32   symbol = 100000;
 	int bestTU = 0, bestVTUi = 0, bestVTUf = 0, bestVTUa = 0;
@@ -1262,7 +1279,7 @@ nv50_disp_super_2_2_dp(struct nvkm_head *head, struct nvkm_ior *ior)
 void
 nv50_disp_super_2_2(struct nvkm_disp *disp, struct nvkm_head *head)
 {
-	const u32 khz = head->asy.hz / 1000;
+	const u32 khz = div_u64(head->asy.hz, 1000);
 	struct nvkm_outp *outp;
 	struct nvkm_ior *ior;
 
@@ -1308,7 +1325,7 @@ void
 nv50_disp_super_2_1(struct nvkm_disp *disp, struct nvkm_head *head)
 {
 	struct nvkm_devinit *devinit = disp->engine.subdev.device->devinit;
-	const u32 khz = head->asy.hz / 1000;
+	const u32 khz = div_u64(head->asy.hz, 1000);
 	HEAD_DBG(head, "supervisor 2.1 - %d khz", khz);
 	if (khz)
 		nvkm_devinit_pll_set(devinit, PLL_VPLL0 + head->id, khz);
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
index f072cec1604028..6a95df87a03a88 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
@@ -71,6 +71,31 @@ nvkm_uhead_mthd_scanoutpos(struct nvkm_head *head, void *argv, u32 argc)
 	return 0;
 }
 
+static int
+nvkm_uhead_mthd_state(struct nvkm_head *head, void *argv, u32 argc)
+{
+	union nvif_head_state_args *args = argv;
+
+	if (argc != sizeof(args->v0) || args->v0.version != 0)
+		return -ENOSYS;
+
+	if (!head->func->state)
+		return -EOPNOTSUPP;
+
+	head->func->state(head, &head->arm);
+	args->v0.hz      = head->arm.hz;
+	args->v0.htotal  = head->arm.htotal;
+	args->v0.hsynce  = head->arm.hsynce;
+	args->v0.hblanke = head->arm.hblanke;
+	args->v0.hblanks = head->arm.hblanks;
+	args->v0.vtotal  = head->arm.vtotal;
+	args->v0.vsynce  = head->arm.vsynce;
+	args->v0.vblanke = head->arm.vblanke;
+	args->v0.vblanks = head->arm.vblanks;
+	args->v0.interlaced = head->arm.interlaced;
+	return 0;
+}
+
 static int
 nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv, u32 argc)
 {
@@ -78,6 +103,7 @@ nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv, u32 argc)
 
 	switch (mthd) {
 	case NVIF_HEAD_V0_SCANOUTPOS: return nvkm_uhead_mthd_scanoutpos(head, argv, argc);
+	case NVIF_HEAD_V0_STATE:      return nvkm_uhead_mthd_state(head, argv, argc);
 	default:
 		return -EINVAL;
 	}
-- 
2.56.1

