Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A51606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 20:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kEJ+jvZ4
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0011710EF38;
	Sun,  6 Dec 2026 20:53:46 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 04ADD40532;
	Sun, 06 Dec 2026 20:53:40 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796590419;
 b=J3d2D1pwIl646BZWCHRIVc7Eil7Jiy+cXFa3P5Brq3DF7L0mvrNDTZMDN1cgPvGhIBTIr
 SHWIbKG2N0J3rlvMTUSNwfVYiDJtZ3855IGALXhtNV9qS7FUDKGwwuAGHdASCtepySah/qz
 ihDurSdmAfA/QBT4+G5kxqdm+IYGGAiWLi+buy6j7xTJhR2AOp6jMiebYyJUj3SkqwuGjMC
 GMYSHcucZWBnufr9dYluyfO9NWYkmVx3+pQIo9J0+qVw2/2gf+tChwPeNb38pFo0fCfnci6
 XkahvS592RHOkDL/3NHezuE3+LLA38bPyvTLmyQU17Ht/R/LwzQd9fByppHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796590419; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=f7aJzNhI09D1DozAJTI5231EpQ/60apKEUrIf/RseL0=;
 b=iNEa74X+IlkiOrDKRamBaBvL6g462Au+Wzb5tfNRc+mAgRFRhuFGBIWBrr5u7cK5/E8Cp
 f/zb4IzhrGBO77YZT3eKE4JQ8v2P1/gdNvOja1BVfH2jDw5H1OCuTa0jptMggeWO3UPY8Ek
 g3AAki29cDr4thiAWaGV9SAznMsmcvlDn0DBnj0beJHFf1Lix5XtKCFGLoS3y6p9JBelMXl
 1nVJnQpxUyWY+7M4jvu1KMB5MuAZzy6wGRolXvkDfsszV/qaPRgAi4nxxdQL56VwoNQ5Va6
 zsmTAqmYVJngu/gex1DFAmhBWXNenba3KClM4ZElLoylp15dAoZFfhHJhhUw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 05C2C404A4
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 20:53:37 +0000 (UTC)
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com
 [74.125.82.172])
	by gabe.freedesktop.org (Postfix) with ESMTPS id EBC6310EEEB
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 20:53:31 +0000 (UTC)
Received: by mail-dy1-f172.google.com with SMTP id
 5a478bee46e88-387504e1934so2800005eec.1
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 12:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590411; x=1797195211;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f7aJzNhI09D1DozAJTI5231EpQ/60apKEUrIf/RseL0=;
        b=kEJ+jvZ4SUlZKLPNao7YAlEc9W0IqtDWH74ZfFkiLsXlO0Uif1Z/zaXDlmn355jUmP
         IQON4Z8HDb7qLYiVsE2aBN88PuotGNUg2a77bFlaiS6nRO5vTnTiL1FMdBpWlkI4K85d
         e+/+/076+09oaCsTHSQq8Lz7dccMpFMGG8zlmzX9tJagnogZR1P3BTdhvRL3SM5/lmuM
         nC6JjfYEeFkqbmxqdM+b3d9/pWS6SncSAhpGSoz5zebsMObxB47jpHyEkQ+WCjsZ38Qv
         hutEPSW2I72/fLyV3IW5nt4qdZ1N+p022hh0lLwD43D066qdgvGUrtXURRkCna4LR/PK
         iUTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590411; x=1797195211;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f7aJzNhI09D1DozAJTI5231EpQ/60apKEUrIf/RseL0=;
        b=yAslA28X8kqppr6RiC62aJMlPfIUnVeFscdZM0zkZcFaiot/H/FIupERUO5kzFQvNR
         /cZP8SmtYqeKeJn/QIt6o5YOOFJEJlySktDROn57C4k85f/L9zEbO7+4lF+qxdDtLtUA
         GJyjm48+iZ/Q2hBfvQvK5P60WDovnh5V2ik8zoonXvYsrkhl2JcvWH2zYGcADgN4irF8
         PnkeXrGojLYb35WrsQnun4+frE6pIluSCZlaIbBvXMs+Ag1WhgfUoHP/8vBK5zPkbxU6
         Kbo1J/+IxrtF6Lbu4nchK3jBNmt/uE4hzM3aCq1+/SRTivitr9vVmUPPj9OsLS6s/hMR
         o4AQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGX8WUJO0jnDAnjWU5/BaaMMe3qe3qJsa/T+LGpMpVK2tXgvjQGz/HUQfKLJn+rat+IJrj7m5jl@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEW1ICr3DXRRRhOs+Gvjaid/ruvsrbasLJUFkpvToax5Is2rSAF
	b1+8XJk3aTz86bVyVjoAji5m9mlNvxp43mLLikKKbs0J0G/yzAGdCOVO
X-Gm-Gg: AZFdTZdatnwJLYSca3f8yxcsFEmIEP6KuqfYGIRL6ssY63rWi65OHzLXDzUOGaT7r8f
	C++8eu9rKp4+aafGii3e+IY76gTYcdfzms9MkCZKsgD2Wfsp49QYoEOH1PWSDCrjnx+o5mFtkej
	XUbjSvpz2e8ilFQ8RU3s0LfJOqwGeM2dIFl1Btt9R1ww2MrJkMtydWDNRpX2lSKj+GaUNZ3j7kp
	MCwwilB3zn5I4PvBlerFEBx8HQaj/RcHw2Pwm6s4TxQQAhdysRfuHGEY16i/+TJ0bYHKH8uaKEJ
	dstTvNWWD02HE1VTRoBXA5X2oQ605pAdXFMCacWA+jVoNAXx1KMYCSGVvFWFtQESG92KukTjLHM
	0LbSFXhCtCDj01t9cnsp+LXROe3zFPx6Mgo7YM3lT1qGDALuEvALyY3FBo/adIgec6KVmyRh7NB
	UiVwewadXiMCYa3bSqjl2Gd/aCMlVgwjU2FnUoESVP+q6XtzNFlJF0nXsL6m3N1I5q/DoQWPJaa
	Z5WWvx/AQlvRhurZMYfBbGEPA+idYu9VQFfn2z33KCDfd0eIlX7pqqLYKrOUsA7VjrPnZcK7kIg
	vN07yC3ZnnZASOB+hdGq84YvmPpQjBJ+CtIpvA==
X-Received: by 2002:a05:7301:705:b0:386:c6e4:5732 with SMTP id
 5a478bee46e88-38751fbfe04mr9008458eec.3.1796590410908;
        Sun, 06 Dec 2026 12:53:30 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875221a4a3sm33911809eec.24.2026.12.06.12.53.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:53:30 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v7 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for
 head timing readback
Date: Sun,  6 Dec 2026 17:53:21 -0300
Message-ID: <20261206205322.6106-2-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206205322.6106-1-muniquefeitoz4@gmail.com>
References: <20261206201457.19052-1-muniquefeitoz4@gmail.com>
 <20261206205322.6106-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 7NIPD2CUGOKZX2WIQLBGP2MQKKV333IU
X-Message-ID-Hash: 7NIPD2CUGOKZX2WIQLBGP2MQKKV333IU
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/7NIPD2CUGOKZX2WIQLBGP2MQKKV333IU/>
Archived-At: 
 <https://lore.freedesktop.org/20261206205322.6106-2-muniquefeitoz4@gmail.com/>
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
 drivers/gpu/drm/nouveau/include/nvif/head.h   | 18 +++++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h | 22 ++++++
 drivers/gpu/drm/nouveau/nvif/head.c           | 29 ++++++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  | 67 +++++++++++++++----
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  | 60 ++++++++++++++---
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  | 56 +++++++++++++---
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   | 33 ++++++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   | 17 +++--
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  | 30 +++++++++
 9 files changed, 291 insertions(+), 41 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvif/head.h b/drivers/gpu/drm/nouveau/include/nvif/head.h
index 3ec36999e9560d..321571bcb9a699 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/head.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/head.h
@@ -18,6 +18,24 @@ nvif_head_id(struct nvif_head *head)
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
+	bool sync_valid;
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
index 6756c7467ae4ef..9f9628efe5ff14 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/if0013.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
@@ -16,6 +16,7 @@ union nvif_head_event_args {
 };
 
 #define NVIF_HEAD_V0_SCANOUTPOS 0x00
+#define NVIF_HEAD_V0_STATE      0x01
 
 union nvif_head_scanoutpos_args {
 	struct nvif_head_scanoutpos_v0 {
@@ -32,4 +33,25 @@ union nvif_head_scanoutpos_args {
 		__u16 hline;
 	} v0;
 };
+
+union nvif_head_state_args {
+	struct nvif_head_state_v0 {
+		__u8  version;
+		__u8  interlaced;
+		__u8  sync_valid;
+		__u8  nhsync;
+		__u8  nvsync;
+		__u8  depth;
+		__u8  pad06[2];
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
index f00e01d232db43..14d019849139b5 100644
--- a/drivers/gpu/drm/nouveau/nvif/head.c
+++ b/drivers/gpu/drm/nouveau/nvif/head.c
@@ -26,6 +26,35 @@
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
+	state->sync_valid = args.sync_valid;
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
index d0360610f9fad3..530d79d05f9b40 100644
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
@@ -106,21 +107,59 @@ gb202_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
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
-	switch ((data & 0x000000f0) >> 4) {
-	case 5: state->or.depth = 30; break;
-	case 4: state->or.depth = 24; break;
-	case 1: state->or.depth = 18; break;
-	default:
-		state->or.depth = 18;
-		WARN_ON(1);
-		break;
+	state->or.sync_valid = true;
+	state->or.nhsync = !!(data & 0x00000004);
+	state->or.nvsync = !!(data & 0x00000008);
+	{
+		bool depth_valid = true;
+
+		switch ((data & 0x000000f0) >> 4) {
+		case 10:
+			state->or.depth = 18;
+			break;
+		case 9:
+			state->or.depth = 16;
+			break;
+		case 8:
+			state->or.depth = 48;
+			break;
+		case 7:
+			state->or.depth = 36;
+			break;
+		case 6:
+			state->or.depth = 32;
+			break;
+		case 5:
+			state->or.depth = 30;
+			break;
+		case 4:
+		case 3:
+			state->or.depth = 24;
+			break;
+		case 2:
+			state->or.depth = 20;
+			break;
+		case 1:
+			state->or.depth = 18;
+			break;
+		case 0:
+			state->or.depth = 16;
+			break;
+		default:
+			state->or.depth = 18;
+			depth_valid = false;
+			break;
+		}
+		state->or.depth_valid = depth_valid;
 	}
 }
 
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
index 83a1323600ae78..5c8096622ad002 100644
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
@@ -438,18 +439,55 @@ gf119_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	data = nvkm_rd32(device, 0x640420 + hoff);
 	state->vblanks = (data & 0xffff0000) >> 16;
 	state->hblanks = (data & 0x0000ffff);
-	state->hz = nvkm_rd32(device, 0x640450 + hoff);
+	state->interlaced = (nvkm_rd32(device, 0x640408 + hoff) & 0x1) == 1;
+	data = nvkm_rd32(device, 0x640454 + hoff);
+	mode = (data & 0x00300000) >> 20;
+	data = nvkm_rd32(device, 0x640450 + hoff);
+	hz = data & 0x7fffffff;
+	if (data & BIT(31))
+		hz = DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
+	state->hz = nvkm_head_clk_hz(state, mode, hz);
 
 	data = nvkm_rd32(device, 0x640404 + hoff);
-	switch ((data & 0x000003c0) >> 6) {
-	case 6: state->or.depth = 30; break;
-	case 5: state->or.depth = 24; break;
-	case 2: state->or.depth = 18; break;
-	case 0: state->or.depth = 18; break; /*XXX: "default" */
-	default:
-		state->or.depth = 18;
-		WARN_ON(1);
-		break;
+	state->or.sync_valid = true;
+	state->or.nhsync = !!(data & 0x00000008);
+	state->or.nvsync = !!(data & 0x00000010);
+	{
+		bool depth_valid = true;
+
+		switch ((data & 0x000003c0) >> 6) {
+		case 9:
+			state->or.depth = 48;
+			break;
+		case 8:
+			state->or.depth = 36;
+			break;
+		case 7:
+			state->or.depth = 32;
+			break;
+		case 6:
+			state->or.depth = 30;
+			break;
+		case 5:
+		case 4:
+			state->or.depth = 24;
+			break;
+		case 3:
+			state->or.depth = 20;
+			break;
+		case 2:
+			state->or.depth = 18;
+			break;
+		case 1:
+			state->or.depth = 16;
+			break;
+		case 0: /* PIXEL_DEPTH_DEFAULT */
+		default:
+			state->or.depth = 18;
+			depth_valid = false;
+			break;
+		}
+		state->or.depth_valid = depth_valid;
 	}
 }
 
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
index 0608266188d3ea..b4a9fbb7958e6d 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
@@ -282,17 +282,55 @@ gv100_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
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
-	switch ((data & 0x000000f0) >> 4) {
-	case 5: state->or.depth = 30; break;
-	case 4: state->or.depth = 24; break;
-	case 1: state->or.depth = 18; break;
-	default:
-		state->or.depth = 18;
-		WARN_ON(1);
-		break;
+	state->or.sync_valid = true;
+	state->or.nhsync = !!(data & 0x00000004);
+	state->or.nvsync = !!(data & 0x00000008);
+	{
+		bool depth_valid = true;
+
+		switch ((data & 0x000000f0) >> 4) {
+		case 8:
+			state->or.depth = 48;
+			break;
+		case 7:
+			state->or.depth = 36;
+			break;
+		case 6:
+			state->or.depth = 32;
+			break;
+		case 5:
+			state->or.depth = 30;
+			break;
+		case 4:
+		case 3:
+			state->or.depth = 24;
+			break;
+		case 2:
+			state->or.depth = 20;
+			break;
+		case 1:
+			state->or.depth = 18;
+			break;
+		case 0:
+			state->or.depth = 16;
+			break;
+		default:
+			state->or.depth = 18;
+			depth_valid = false;
+			break;
+		}
+		state->or.depth_valid = depth_valid;
 	}
 }
 
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h b/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
index 5976498da90947..ff588f6d5c2195 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
@@ -20,11 +20,18 @@ struct nvkm_head {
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
+			bool depth_valid;
+			bool sync_valid;
+			bool nhsync;
+			bool nvsync;
 		} or;
 	} arm, asy;
 
@@ -43,6 +50,28 @@ struct nvkm_head_func {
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
index 03a5f88a4b993c..5e941be868fe0a 100644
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
@@ -421,7 +424,11 @@ nv50_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	data = nvkm_rd32(device, 0x610b00 + hoff);
 	state->vsynce = (data & 0xffff0000) >> 16;
 	state->hsynce = (data & 0x0000ffff);
-	state->hz = (nvkm_rd32(device, 0x610ad0 + hoff) & 0x003fffff) * 1000;
+	data = nvkm_rd32(device, 0x610ad0 + hoff);
+	hz = (u64)(data & 0x003fffff) * 1000;
+	if (data & BIT(24))
+		hz = DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
+	state->hz = nvkm_head_clk_hz(state, (data & 0x00c00000) >> 22, hz);
 }
 
 static const struct nvkm_head_func
@@ -1146,7 +1153,7 @@ nv50_disp_super_3_0(struct nvkm_disp *disp, struct nvkm_head *head)
 		return;
 
 	/* Execute OnInt3 IED script. */
-	nv50_disp_super_ied_on(head, ior, 1, head->asy.hz / 1000);
+	nv50_disp_super_ied_on(head, ior, 1, div_u64(head->asy.hz, 1000));
 
 	/* OR-specific handling. */
 	if (ior->func->war_3)
@@ -1157,7 +1164,7 @@ static void
 nv50_disp_super_2_2_dp(struct nvkm_head *head, struct nvkm_ior *ior)
 {
 	struct nvkm_subdev *subdev = &head->disp->engine.subdev;
-	const u32      khz = head->asy.hz / 1000;
+	const u32      khz = div_u64(head->asy.hz, 1000);
 	const u32 linkKBps = ior->dp.bw * 27000;
 	const u32   symbol = 100000;
 	int bestTU = 0, bestVTUi = 0, bestVTUf = 0, bestVTUa = 0;
@@ -1262,7 +1269,7 @@ nv50_disp_super_2_2_dp(struct nvkm_head *head, struct nvkm_ior *ior)
 void
 nv50_disp_super_2_2(struct nvkm_disp *disp, struct nvkm_head *head)
 {
-	const u32 khz = head->asy.hz / 1000;
+	const u32 khz = div_u64(head->asy.hz, 1000);
 	struct nvkm_outp *outp;
 	struct nvkm_ior *ior;
 
@@ -1308,7 +1315,7 @@ void
 nv50_disp_super_2_1(struct nvkm_disp *disp, struct nvkm_head *head)
 {
 	struct nvkm_devinit *devinit = disp->engine.subdev.device->devinit;
-	const u32 khz = head->asy.hz / 1000;
+	const u32 khz = div_u64(head->asy.hz, 1000);
 	HEAD_DBG(head, "supervisor 2.1 - %d khz", khz);
 	if (khz)
 		nvkm_devinit_pll_set(devinit, PLL_VPLL0 + head->id, khz);
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
index f072cec1604028..336535f24e167f 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
@@ -71,6 +71,35 @@ nvkm_uhead_mthd_scanoutpos(struct nvkm_head *head, void *argv, u32 argc)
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
+	args->v0.sync_valid = head->arm.or.sync_valid;
+	args->v0.nhsync = head->arm.or.nhsync;
+	args->v0.nvsync = head->arm.or.nvsync;
+	args->v0.depth = head->arm.or.depth_valid ? head->arm.or.depth : 0;
+	return 0;
+}
+
 static int
 nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv, u32 argc)
 {
@@ -78,6 +107,7 @@ nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv, u32 argc)
 
 	switch (mthd) {
 	case NVIF_HEAD_V0_SCANOUTPOS: return nvkm_uhead_mthd_scanoutpos(head, argv, argc);
+	case NVIF_HEAD_V0_STATE:      return nvkm_uhead_mthd_state(head, argv, argc);
 	default:
 		return -EINVAL;
 	}
-- 
2.56.1

