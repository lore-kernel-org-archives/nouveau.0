Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D668D606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 18:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6mIUmt4
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B9E6410EEB2;
	Sun,  6 Dec 2026 18:00:47 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id E6DBD40521;
	Sun, 06 Dec 2026 18:00:39 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796580039;
 b=qM/NzZSisbVWI34YFW0pF662AQaUdE225v/4QgmrATQmXTzJ5BBjrGMexUybY7tPjzyXT
 YRtCL/mOnB/JTLeTpziAhdB0N/XgOfCOEwjGNpfFHdhmPNmyiwIPALmsL+TU2WVvAYIaIhx
 AM7gBzsCZr6g2gRNq81Xese6r5LZ7+CSvQbpHqnrM2Ta9hU0fKTjEZOpJrd/xd56Oukr5F6
 pXxMLdfBCAUjBnLQAUTMfxJNdHn7GrUpK79SDG1YdQtkjaPA3JE8nS99j/2UFbxD8Y1boZx
 mViffI++JTg2P8Ulu/1n6H76lu4QD4fJ70es3s20vYFsjWmOce0JAIJFx7EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796580039; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=qpkGVZ7f7SEvJhehRt2gdRmSoS5IalAMPGIFgzKHSCc=;
 b=k7T6Wl5cBlChKSaAuuCElSRMekYDLJxsCjFRFtfAIyS4bEUb0unBQd0oXV7/zQT+2LvkT
 uWnMn7lexEcMD52ya8tSiWkVvbmdSNGY16B7HGtKdotKctcuydW+1Q7nkaSD+ZtG2rFsh7u
 UWLGyZbH6qTLkNAT21zodekUHTzGz9PuDa3GznP58u+5qxwUD5fQAB22/qXOWqTj9IpQJ5j
 Tcn7vUiT4g1yOwTbS91PI4GE/cFEtIKcT+lFl+dYHBGZ9YRDKy3nObhGiVkbhRX2ojLovDI
 AEzFzjbLUrUjUUSdUwTz6INM9EAXrG+EJX2GOyPsEixb2pisEw9dLCuL/LmA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 2CCB5402ED
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 18:00:37 +0000 (UTC)
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com
 [74.125.82.54])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2057810EE77
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 18:00:32 +0000 (UTC)
Received: by mail-dl1-f54.google.com with SMTP id
 a92af1059eb24-1b5d5df1f13so3117833c88.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 10:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796580031; x=1797184831;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qpkGVZ7f7SEvJhehRt2gdRmSoS5IalAMPGIFgzKHSCc=;
        b=G6mIUmt4EtiDH56+0fYOql0YTxCFkdmHduKtOdFA+Mpq9wLsNFg/67RSbqXDY52fun
         8HrN93vp4G9q6tmnfOztEfn9rqhHoD4AsNW3N8SDvYBtFsW2Ww9RRocX0awD43wYp6GZ
         Ewhp4uv2Lw/qsb9cwSvgSnKNq1oeL75GJoYRGG7HhkszAvxWgO96IuJdu6wPZEXDIpMG
         oHoyYY25XY+J+O9nxky5fF7rkTZ6Ot5SoW8/ykahmkOZyMjhd5JwP6iv4zh18pt8APxS
         Zfrona3AQEh3ecOMPRgOeETVR8X0btU4P/EFZnrj9/VHqOVjOVZWlHmfvCrQEb0T1Qkp
         l3Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796580031; x=1797184831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qpkGVZ7f7SEvJhehRt2gdRmSoS5IalAMPGIFgzKHSCc=;
        b=G5pq4smBRM8xWhZKvXoDNkAkTf8uCtwJhUsC47CUFAw70ZJWeEZwW+/khERaljbwUE
         xu6ekJotvecJpNWMYZTA5IammTuCDCyvsNOHIjNjbCHHfZfea5P2mci6e1YjYFrQxDcs
         jknBTRqX1iQv/tJK5oxeRPCjq3U5ISXawLh/j16zsUclN4K6ah50ijJJXgtQrxrhvC98
         1tbgSwwxd5ihqwZnBY0hb72oCdFN0SL65mNtbwVo1jfpn74/a3pVeHjl0BIBE7PG0lmn
         PtPsnWx2XiVEPfKZ55lNU4LfYcqlNBkyMDFPShwUdNqTrOU3pRyBDY0eRmciHpaAhNxX
         YDKw==
X-Forwarded-Encrypted: i=1;
 AL+hErE5M5ZiPzGu7GbeyIgg5AKMDz+QFdDPEjl2F5HHnSDJcI8DWJJuX9/VRXE8cu0TJLlf4N4QlyxA@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+MjnoHiyMB4uuNnLS/UgLo1aRVbPxhSM8zMGBJb+Llcf++hc5o
	8BonG/QKR89OeWZTHiP/VS7/szO64xsV/K29egV/oqmqZAMdxTqRBGNN
X-Gm-Gg: AZFdTZccoNCq4bFpSYrmUm78Js+rMVE82ydPYnEa2Dvw16ZH1/GT1alw7GSbbJzWbZk
	ysPTy0tAv3cde2gNBsVct+x4TmvCtrumsZoc72WqiIg+i60/6QbvzHfv13LYeypGRc7Z5v2825W
	GHYTJ3obouQMmbVuv4plgstnNC7fyZgHeJRnoE0eUBWgmskS6pN1T7LfLznsX+KApCCmn8Yp2wW
	CcjoKEoE0zJ6ltA6y/Eh+H8jgwqmsmfnHshyZt6Fb3O4kih/yu5wTptTbaAD7ki8ZLmhycPDi8G
	s4tT5AIMeWFek2FaEA+AN4iyfmeHbhfHabRTMd6ROAHoHLNl3vB9GSvZsiKICDu3xedpnZo0+7T
	G9mV0SEYs54ROsXL+T5h6gGYn66un8zjnjjBZV1/2cN/VkqHob8VLMMN0TXlOVNKpMSmrcurZ0s
	aERJtOSDNC2GQLxWWFUR2P9erFCyG1KwdFY9IVdCzaLGfJRZt6GDP/sSzcqHtl/i+vUKRX66WJM
	39Mwn+uN2H/x6SzuwVjbPtAXohEv2LCciGFy6O879hO1sFA0W+9W9STArpA6Yjdio9GMwkQc8ed
	GPOxoU2c53twUqfpOpD8GuZKMSEO/HZoVr9oFiAMSU0iOr3RYl5SiIBYVgQ=
X-Received: by 2002:a05:701a:c9ca:20b0:1b2:557a:aa12 with SMTP id
 a92af1059eb24-1b5d7114ec7mr7585503c88.15.1796580031035;
        Sun, 06 Dec 2026 10:00:31 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6451976sm25680653c88.10.2026.12.06.10.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:00:30 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v5 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for
 head timing readback
Date: Sun,  6 Dec 2026 15:00:07 -0300
Message-ID: <20261206180008.3847-2-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206180008.3847-1-muniquefeitoz4@gmail.com>
References: <20261206164116.172555-1-muniquefeitoz4@gmail.com>
 <20261206180008.3847-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: DK5AULHIXENM5QGKAXIHAOXPUTJHMW5T
X-Message-ID-Hash: DK5AULHIXENM5QGKAXIHAOXPUTJHMW5T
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/DK5AULHIXENM5QGKAXIHAOXPUTJHMW5T/>
Archived-At: 
 <https://lore.freedesktop.org/20261206180008.3847-2-muniquefeitoz4@gmail.com/>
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
DRM client layer, together with the scanout structure (interlaced or
progressive), the sync polarities and the output pixel depth.

To make the readout usable:
- widen nvkm_head_state.hz to 64 bits for Blackwell's 35-bit pixel
  clock, read the upper bits and ADJ1000DIV1001 in gb202_head_state(),
  and use div_u64() on it in nv50.c so 32-bit builds still link;
- apply ADJ1000DIV1001 in the nv50, gf119 and gv100 head state,
  computing the clock in a local variable before a single store so
  concurrent readers cannot scale an already scaled value;
- decode the pixel clock MODE field (CLK_25/CLK_28/CLK_CUSTOM) on nv50
  and gf119, reporting 0 Hz for a head without a raster so that
  nv50_disp_super_2_1() keeps skipping the PLL programming for it;
- read the interlaced state on all chips, and the sync polarities and
  pixel depth on gf119 and later (earlier chips set them from the OR);
- drop the spurious WARN_ON(1) on valid PIXEL_DEPTH encodings that can
  be seen when reading back firmware state.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/include/nvif/head.h   | 17 ++++++++++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h | 21 +++++++++++++
 drivers/gpu/drm/nouveau/nvif/head.c           | 28 +++++++++++++++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  | 18 ++++++-----
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  | 15 +++++++--
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  | 13 ++++++--
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   | 31 +++++++++++++++++--
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   | 18 ++++++++---
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  | 29 +++++++++++++++++
 9 files changed, 171 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvif/head.h b/drivers/gpu/drm/nouveau/include/nvif/head.h
index 3ec36999e9560d..156ce72d9c6582 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/head.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/head.h
@@ -18,6 +18,23 @@ nvif_head_id(struct nvif_head *head)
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
+	bool nhsync;
+	bool nvsync;
+	u8 depth;
+};
+
+int nvif_head_state(struct nvif_head *head, struct nvif_head_state *state);
 int nvif_head_vblank_event_ctor(struct nvif_head *, const char *name, nvif_event_func, bool wait,
 				struct nvif_event *);
 #endif
diff --git a/drivers/gpu/drm/nouveau/include/nvif/if0013.h b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
index 6756c7467ae4ef..564ace14df69d1 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/if0013.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
@@ -16,6 +16,7 @@ union nvif_head_event_args {
 };
 
 #define NVIF_HEAD_V0_SCANOUTPOS 0x00
+#define NVIF_HEAD_V0_STATE      0x01
 
 union nvif_head_scanoutpos_args {
 	struct nvif_head_scanoutpos_v0 {
@@ -32,4 +33,24 @@ union nvif_head_scanoutpos_args {
 		__u16 hline;
 	} v0;
 };
+
+union nvif_head_state_args {
+	struct nvif_head_state_v0 {
+		__u8  version;
+		__u8  interlaced;
+		__u8  nhsync;
+		__u8  nvsync;
+		__u8  depth;
+		__u8  pad05[3];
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
index f00e01d232db43..320dcbbe32ae64 100644
--- a/drivers/gpu/drm/nouveau/nvif/head.c
+++ b/drivers/gpu/drm/nouveau/nvif/head.c
@@ -26,6 +26,34 @@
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
+	state->nhsync = args.nhsync;
+	state->nvsync = args.nvsync;
+	state->depth = args.depth;
+	return 0;
+}
+
 int
 nvif_head_vblank_event_ctor(struct nvif_head *head, const char *name, nvif_event_func func,
 			    bool wait, struct nvif_event *event)
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
index d0360610f9fad3..6ec3a5fb40a9b6 100644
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
@@ -106,20 +107,23 @@ gb202_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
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
+	state->or.nhsync = !!(data & 0x00000004);
+	state->or.nvsync = !!(data & 0x00000008);
 	switch ((data & 0x000000f0) >> 4) {
 	case 5: state->or.depth = 30; break;
 	case 4: state->or.depth = 24; break;
 	case 1: state->or.depth = 18; break;
 	default:
 		state->or.depth = 18;
-		WARN_ON(1);
 		break;
 	}
 }
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
index 83a1323600ae78..7f8b204da51d30 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
@@ -424,7 +424,8 @@ gf119_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 {
 	struct nvkm_device *device = head->disp->engine.subdev.device;
 	const u32 hoff = (state == &head->asy) * 0x20000 + head->id * 0x300;
-	u32 data;
+	u32 data, mode;
+	u64 hz;
 
 	data = nvkm_rd32(device, 0x640414 + hoff);
 	state->vtotal = (data & 0xffff0000) >> 16;
@@ -438,9 +439,18 @@ gf119_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	data = nvkm_rd32(device, 0x640420 + hoff);
 	state->vblanks = (data & 0xffff0000) >> 16;
 	state->hblanks = (data & 0x0000ffff);
-	state->hz = nvkm_rd32(device, 0x640450 + hoff);
+	state->interlaced = (nvkm_rd32(device, 0x640408 + hoff) & 0x1) == 1;
+	data = nvkm_rd32(device, 0x640454 + hoff);
+	mode = (data & 0x00300000) >> 20;
+	data = nvkm_rd32(device, 0x640450 + hoff);
+	hz = nvkm_head_clk_hz(state, mode, data & 0x7fffffff);
+	if (data & BIT(31))
+		hz = DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
+	state->hz = hz;
 
 	data = nvkm_rd32(device, 0x640404 + hoff);
+	state->or.nhsync = !!(data & 0x00000008);
+	state->or.nvsync = !!(data & 0x00000010);
 	switch ((data & 0x000003c0) >> 6) {
 	case 6: state->or.depth = 30; break;
 	case 5: state->or.depth = 24; break;
@@ -448,7 +458,6 @@ gf119_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	case 0: state->or.depth = 18; break; /*XXX: "default" */
 	default:
 		state->or.depth = 18;
-		WARN_ON(1);
 		break;
 	}
 }
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
index 0608266188d3ea..ee2da0121aeea0 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
@@ -282,16 +282,25 @@ gv100_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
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
+	state->or.nhsync = !!(data & 0x00000004);
+	state->or.nvsync = !!(data & 0x00000008);
 	switch ((data & 0x000000f0) >> 4) {
 	case 5: state->or.depth = 30; break;
 	case 4: state->or.depth = 24; break;
 	case 1: state->or.depth = 18; break;
 	default:
 		state->or.depth = 18;
-		WARN_ON(1);
 		break;
 	}
 }
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h b/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
index 5976498da90947..651a8ec3a3e68b 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
@@ -20,11 +20,16 @@ struct nvkm_head {
 		u16 vsynce;
 		u16 vblanke;
 		u16 vblanks;
-		u32 hz;
+		u64 hz;
+		bool interlaced;
 
-		/* Prior to GF119, these are set by the OR. */
+		/* Prior to GF119, these are set by the OR and are not read
+		 * back by head->func->state(); they are left zeroed.
+		 */
 		struct {
 			u8 depth;
+			bool nhsync;
+			bool nvsync;
 		} or;
 	} arm, asy;
 
@@ -43,6 +48,28 @@ struct nvkm_head_func {
 	void (*vblank_put)(struct nvkm_head *);
 };
 
+/* The pixel clock MODE field selects CLK_25 (0), CLK_28 (1) or CLK_CUSTOM (2).
+ * The fixed VGA presets make the FREQUENCY field meaningless.  A head without
+ * a raster (htotal or vtotal of zero) is inactive, so report 0 Hz for it
+ * rather than a preset, as nv50_disp_super_2_1() relies on that.
+ * Must be called after htotal and vtotal have been read into @state.
+ * @custom_hz is the decoded FREQUENCY field, used for CLK_CUSTOM.
+ */
+static inline u64
+nvkm_head_clk_hz(const struct nvkm_head_state *state, u32 mode, u64 custom_hz)
+{
+	const bool active = state->htotal && state->vtotal;
+
+	switch (mode) {
+	case 0:
+		return active ? 25175000 : 0;
+	case 1:
+		return active ? 28322000 : 0;
+	default:
+		return custom_hz;
+	}
+}
+
 int nv50_head_cnt(struct nvkm_disp *, unsigned long *);
 int nv50_head_new(struct nvkm_disp *, int id);
 void nv50_head_rgpos(struct nvkm_head *, u16 *, u16 *);
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
index 03a5f88a4b993c..a407d04b7d1653 100644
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
@@ -421,7 +424,12 @@ nv50_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	data = nvkm_rd32(device, 0x610b00 + hoff);
 	state->vsynce = (data & 0xffff0000) >> 16;
 	state->hsynce = (data & 0x0000ffff);
-	state->hz = (nvkm_rd32(device, 0x610ad0 + hoff) & 0x003fffff) * 1000;
+	data = nvkm_rd32(device, 0x610ad0 + hoff);
+	hz = nvkm_head_clk_hz(state, (data & 0x00c00000) >> 22,
+			      (u64)(data & 0x003fffff) * 1000);
+	if (data & BIT(24))
+		hz = DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
+	state->hz = hz;
 }
 
 static const struct nvkm_head_func
@@ -1146,7 +1154,7 @@ nv50_disp_super_3_0(struct nvkm_disp *disp, struct nvkm_head *head)
 		return;
 
 	/* Execute OnInt3 IED script. */
-	nv50_disp_super_ied_on(head, ior, 1, head->asy.hz / 1000);
+	nv50_disp_super_ied_on(head, ior, 1, div_u64(head->asy.hz, 1000));
 
 	/* OR-specific handling. */
 	if (ior->func->war_3)
@@ -1157,7 +1165,7 @@ static void
 nv50_disp_super_2_2_dp(struct nvkm_head *head, struct nvkm_ior *ior)
 {
 	struct nvkm_subdev *subdev = &head->disp->engine.subdev;
-	const u32      khz = head->asy.hz / 1000;
+	const u32      khz = div_u64(head->asy.hz, 1000);
 	const u32 linkKBps = ior->dp.bw * 27000;
 	const u32   symbol = 100000;
 	int bestTU = 0, bestVTUi = 0, bestVTUf = 0, bestVTUa = 0;
@@ -1262,7 +1270,7 @@ nv50_disp_super_2_2_dp(struct nvkm_head *head, struct nvkm_ior *ior)
 void
 nv50_disp_super_2_2(struct nvkm_disp *disp, struct nvkm_head *head)
 {
-	const u32 khz = head->asy.hz / 1000;
+	const u32 khz = div_u64(head->asy.hz, 1000);
 	struct nvkm_outp *outp;
 	struct nvkm_ior *ior;
 
@@ -1308,7 +1316,7 @@ void
 nv50_disp_super_2_1(struct nvkm_disp *disp, struct nvkm_head *head)
 {
 	struct nvkm_devinit *devinit = disp->engine.subdev.device->devinit;
-	const u32 khz = head->asy.hz / 1000;
+	const u32 khz = div_u64(head->asy.hz, 1000);
 	HEAD_DBG(head, "supervisor 2.1 - %d khz", khz);
 	if (khz)
 		nvkm_devinit_pll_set(devinit, PLL_VPLL0 + head->id, khz);
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
index f072cec1604028..d31730d997cc6e 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
@@ -71,6 +71,34 @@ nvkm_uhead_mthd_scanoutpos(struct nvkm_head *head, void *argv, u32 argc)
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
+	args->v0.nhsync = head->arm.or.nhsync;
+	args->v0.nvsync = head->arm.or.nvsync;
+	args->v0.depth = head->arm.or.depth;
+	return 0;
+}
+
 static int
 nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv, u32 argc)
 {
@@ -78,6 +106,7 @@ nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv, u32 argc)
 
 	switch (mthd) {
 	case NVIF_HEAD_V0_SCANOUTPOS: return nvkm_uhead_mthd_scanoutpos(head, argv, argc);
+	case NVIF_HEAD_V0_STATE:      return nvkm_uhead_mthd_state(head, argv, argc);
 	default:
 		return -EINVAL;
 	}
-- 
2.56.1

