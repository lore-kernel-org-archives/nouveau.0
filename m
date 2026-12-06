Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7B0606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 21:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fchx2/ld
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 8AF8A10EF8E;
	Sun,  6 Dec 2026 21:57:14 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 29EFB40572;
	Sun, 06 Dec 2026 21:57:06 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796594225;
 b=XvfLu72zza/AP5/xo0/HMUz6EdcWb+jSODcRdFIqhvwlCZF/lwM5ugqeorCB+1uXy3epK
 n7Kt6Mj8El0u4t80InGzr/V+zbX91fzuT2eL/tw0XLyoOKmnRPShwUJXMgXSmCyMPpwZI6M
 oe4y2e3wsXwtq3i8R2+OhzRvJ5SQ9SVgt0dEaPyp+38J+J+dG5GZmfmFimoLX8hq5sR6iC9
 qZw8rGAxp6RIcAgKBcRYyeASzOeQjzDnFig4QydHWGcYae1edwwe61uxlkFWMEkL9boC/Xd
 9ENRwbYrsr2+GnsNnxna828P9+ybsR9dC94IghVm02OUw6y0jlnalRBqsyOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796594225; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=G3cXvE1byAoOC6GoqCKbPkzjJK2qE93fArY3u3SDP7g=;
 b=Z/tRWhoWKtBg3O5ULaP6pmYbsXrt28xsa4cvpdG6JA+d6X+mlaalaSDXoFTmawUkjzggb
 q4JMOq4rw+SXdwXAdM8CGI57baDLgzLBv32fmscK6sLv19mCsJm7fXA1PZ3PXU/gxsO6Stz
 zIZ29uyh/YaSVtR7fGwFkFmU7SVAoq9DlJWHqrnNFgl29fXDJZ8r8ndyMqJwQiygRuUFXJ3
 w3V8HS1MP5ISucRXJPPFfwqXLwwAF6bPHpUT3IKlkoVlYU5u+ZPNpDiBgUpfZw3MmaKDkFo
 k70mENh4OYkPVjvjNt0W/9vx8L2I7BW3RmGxogcuf8H+Ji27p+226TGr0BAQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 0667D40483
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 21:57:03 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
	by gabe.freedesktop.org (Postfix) with ESMTPS id EE46610E34E
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 21:56:57 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-386d1859e1cso2625509eec.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 13:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796594217; x=1797199017;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G3cXvE1byAoOC6GoqCKbPkzjJK2qE93fArY3u3SDP7g=;
        b=fchx2/ldThUrOqu2wP2IHvW7bEj9htgGrCqnYij3tvS5+an/vVU7rXsV2R663+dnAR
         VK+z9eTR/UK+IxfbjJeV4/6FbW1LS+7KqRDcsHDbFdTKGbmQ3zPm6P4NHbhPd6KeX2Vo
         alhMC0UjliZIm214X7m0QI3xlQpOGhV+LkVOcccISqYS+RUaebWQxBazMIYVGiSSRUCN
         gHk0h2dCKzmggwkA5pzBzn1MXkuyqFwNvflXzEEFrfbk+I4xcd/503HfwojR4uNNa9aB
         UG8SQxHxZmnE3KtBjizAkChBepAM046rq/VD/lVL8s2josYFFUxrfcR1iP/RzoyUBiss
         Or5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796594217; x=1797199017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G3cXvE1byAoOC6GoqCKbPkzjJK2qE93fArY3u3SDP7g=;
        b=Q9axgYT9sA737BBRROzwuLV7YFA/N84VOB2tEOPH8dsBV0atOoWtAz48DiHvatgkxI
         u8nFc3Y1LY0mcV7jT4xVbvGzmbkMD8IA8wgVwQ50iilEyIj1jTVy6G64dDoPQCVMfuf0
         RlvY0SybdIkDMbkuU+do605p1jkCipD5jJ2/PFUyH1MoSZQcHcK7U9eORZKcXU9o7b7t
         k8zf32imPhN8sMocx7N/CYqZpDRkz5zMADTdRLuOsaL/aOkFnhBLKnQ4jHgL33R7OK/u
         TbAzPMN1hLlqpVUTTABkGBb0LoYXkqxk4qaf7nHoUJXTn3JIPLTaEaZizh02rGYnFG+9
         iOiQ==
X-Forwarded-Encrypted: i=1;
 AL+hErELuSWw5eylkn/ft5XqMUTcIXRSv6gglDEhR4DbXMdQJTjWMk/yLMwuvvJXYpN63jIenQJIrZ2H@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGumiQU7UQaRLLEyrDJGvaCb9ez0ArrDY2Z0+bxLo6UTctvcDNk
	z9m5HIokUfx4dGMLIw21JgUUXpb4zQMBF4FGP+LwE9Vw9onhJzkqYcBQ
X-Gm-Gg: AZFdTZfN5KFdvX+WkpA2dwuIpbVZrKIobxj4armdGemCRFhbofWM35n0sUGGw8NY+l3
	UqtM6DaYoG5WXArvOAchTdnjZr3pPKU7jcnhlveI5WA+4Wy+yRAhxfzhZTIP2GiHdLvemRqixZW
	07td2rY0DZRt3uYNWNBNJgcMxPCKyRXNtV06P1Saj526SY7lmb/6CSX4VYyKDkqLpC5JPaaKjm5
	dpLitzrKl0Q1gt25DIKQRX5a8A5SwRvkt0wbgTix8eOyHUHVFTSlXuuPaQsObcVngefb13F4mCj
	U4MsUWUXrH4F6K+Dfbfg1zrFohWdil1I4/7Wt+Ck1caBh9UMbY8uaTi1gpVGMKGHUG3+/fFaCHI
	SvG2W60/n2hGjOVAKwzKtidKFRfADN/8hGL+xSLR7jgMbEvKuV2VBDByFov63Xkg69vT5R+9Ip4
	kwPHo5JdIcxya9wHrt2nd2qsuzb+igfGtgYRkgLNmQET+3OF+sK5OcJn+5tp3uQf/LFbCjKURjW
	JNofZINOzYPBYeDx/kZUvPfv8N31eI6hX/r5gwQR+UuwBSv0XwZRTwhfzSK9yJJxTESEjGfDHG+
	KEj6uBbFTZoOehQrROLjlWsK6I8ROYQVxh0IqA==
X-Received: by 2002:a05:7300:10d:b0:386:96fb:28c with SMTP id
 5a478bee46e88-38742d9b0dfmr12542058eec.18.1796594217079;
        Sun, 06 Dec 2026 13:56:57 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521c102esm35642045eec.13.2026.12.06.13.56.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:56:56 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v8 2/2] drm/nouveau/dispnv50: read back hardware mode timings
 on probe
Date: Sun,  6 Dec 2026 18:56:45 -0300
Message-ID: <20261206215645.7569-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206215645.7569-1-muniquefeitoz4@gmail.com>
References: <20261206205322.6106-1-muniquefeitoz4@gmail.com>
 <20261206215645.7569-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: AEU3DSAYCCRICR4UTWGUXFQUFN3VCICA
X-Message-ID-Hash: AEU3DSAYCCRICR4UTWGUXFQUFN3VCICA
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/AEU3DSAYCCRICR4UTWGUXFQUFN3VCICA/>
Archived-At: 
 <https://lore.freedesktop.org/20261206215645.7569-3-muniquefeitoz4@gmail.com/>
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

When inheriting an active firmware display output in
nv50_display_read_hw_or_state(), reconstruct the CRTC's mode and
adjusted_mode from the head state reported by nvif_head_state(),
install mode_blob via drm_atomic_set_mode_for_crtc(), initialize the
timestamping constants and enable vblank handling. A commit that does
not modeset and runs before the first modeset therefore no longer sees
a zero dotclock.

Fill in the private head atom the way nv50_head_atomic_check() would for
a modeset (raster timings, view, sync polarities when reported by the
head, OR depth and bpc), so that later commits that don't modeset don't
push zeroed state to the hardware. The depth is taken from the head
itself rather than from the connector, whose display_info and DP link
parameters are not valid yet this early in probe. Interlaced rasters
and the fixed VGA clocks are handled, and the readout is validated so
that the timestamping constants and the vertical blanking duration
cannot overflow.

If the readout fails, warn and leave the CRTC inactive instead of
enabling it without a mode blob. Skip the readout when
armh->state.active is already set on cloned firmware heads.

Also program HEAD_SET_HEAD_USAGE_BOUNDS for all active heads at init on
Volta through Ada, as is already done on Blackwell. It was only pushed
as part of a modeset, but with an inherited mode the first commit can
use the cursor or the output LUT without one.

Fixes: 1b477f42285e ("drm/nouveau/kms: Add INHERIT ioctl to nvkm/nvif for reading IOR state")
Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/corec37d.c |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c     | 240 +++++++++++++++++---
 drivers/gpu/drm/nouveau/dispnv50/head.c     |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h     |   2 +
 5 files changed, 247 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/corec37d.c b/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
index 83eec2f091f02e..80f6f694f9a293 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
@@ -128,10 +128,13 @@ static int
 corec37d_init(struct nv50_core *core)
 {
 	struct nvif_push *push = &core->chan.push;
+	const unsigned long head_mask = core->disp->disp->head_mask;
 	const u32 windows = 8; /*XXX*/
+	const u32 heads = hweight_long(head_mask);
 	int ret, i;
 
-	if ((ret = PUSH_WAIT(push, 2 + windows * 5)))
+	ret = PUSH_WAIT(push, 2 + windows * 5 + heads * 2);
+	if (ret)
 		return ret;
 
 	PUSH_MTHD(push, NVC37D, SET_CONTEXT_DMA_NOTIFIER, core->chan.sync.handle);
@@ -153,6 +156,17 @@ corec37d_init(struct nv50_core *core)
 			  NVDEF(NVC37D, WINDOW_SET_WINDOW_USAGE_BOUNDS, UPSCALING_ALLOWED, FALSE));
 	}
 
+	/* Head usage bounds must be in place before anything that uses the
+	 * cursor or output LUT is pushed, which can happen from a commit that
+	 * doesn't modeset (eg. on a head inherited from firmware).
+	 */
+	for_each_set_bit(i, &head_mask, sizeof(head_mask) * 8) {
+		PUSH_MTHD(push, NVC37D, HEAD_SET_HEAD_USAGE_BOUNDS(i),
+			  NVDEF(NVC37D, HEAD_SET_HEAD_USAGE_BOUNDS, CURSOR, USAGE_W256_H256) |
+			  NVDEF(NVC37D, HEAD_SET_HEAD_USAGE_BOUNDS, OUTPUT_LUT, USAGE_1025) |
+			  NVDEF(NVC37D, HEAD_SET_HEAD_USAGE_BOUNDS, UPSCALING_ALLOWED, TRUE));
+	}
+
 	core->assign_windows = true;
 	return PUSH_KICK(push);
 }
diff --git a/drivers/gpu/drm/nouveau/dispnv50/corec57d.c b/drivers/gpu/drm/nouveau/dispnv50/corec57d.c
index 39be576eadcb79..e56f31af2a62ea 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/corec57d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/corec57d.c
@@ -31,10 +31,13 @@ static int
 corec57d_init(struct nv50_core *core)
 {
 	struct nvif_push *push = &core->chan.push;
+	const unsigned long head_mask = core->disp->disp->head_mask;
 	const u32 windows = 8; /*XXX*/
+	const u32 heads = hweight_long(head_mask);
 	int ret, i;
 
-	if ((ret = PUSH_WAIT(push, 2 + windows * 5)))
+	ret = PUSH_WAIT(push, 2 + windows * 5 + heads * 2);
+	if (ret)
 		return ret;
 
 	PUSH_MTHD(push, NVC57D, SET_CONTEXT_DMA_NOTIFIER, core->chan.sync.handle);
@@ -55,6 +58,18 @@ corec57d_init(struct nv50_core *core)
 			  NVDEF(NVC57D, WINDOW_SET_WINDOW_USAGE_BOUNDS, UPSCALING_ALLOWED, FALSE));
 	}
 
+	/* Head usage bounds must be in place before anything that uses the
+	 * cursor or output LUT is pushed, which can happen from a commit that
+	 * doesn't modeset (eg. on a head inherited from firmware).
+	 */
+	for_each_set_bit(i, &head_mask, sizeof(head_mask) * 8) {
+		PUSH_MTHD(push, NVC57D, HEAD_SET_HEAD_USAGE_BOUNDS(i),
+			  NVDEF(NVC57D, HEAD_SET_HEAD_USAGE_BOUNDS, CURSOR, USAGE_W256_H256) |
+			  NVDEF(NVC57D, HEAD_SET_HEAD_USAGE_BOUNDS, OLUT_ALLOWED, TRUE) |
+			  NVDEF(NVC57D, HEAD_SET_HEAD_USAGE_BOUNDS, OUTPUT_SCALER_TAPS, TAPS_2) |
+			  NVDEF(NVC57D, HEAD_SET_HEAD_USAGE_BOUNDS, UPSCALING_ALLOWED, TRUE));
+	}
+
 	core->assign_windows = true;
 	return PUSH_KICK(push);
 }
diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index e91130f93db670..6fa020f8a37fec 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
@@ -38,6 +38,7 @@
 #include <drm/display/drm_scdc_helper.h>
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
+#include <drm/drm_atomic_uapi.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_eld.h>
 #include <drm/drm_fixed.h>
@@ -2685,40 +2686,173 @@ nv50_display_fini(struct drm_device *dev, bool runtime, bool suspend)
 		cancel_work_sync(&drm->hpd_work);
 }
 
-static inline void
-nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
-			      struct nouveau_encoder *outp)
-{
-	struct drm_crtc *crtc;
-	struct drm_connector_list_iter conn_iter;
-	struct drm_connector *conn;
-	struct nv50_head_atom *armh;
-	const u32 encoder_mask = drm_encoder_mask(&outp->base.base);
-	bool found_conn = false, found_head = false;
-	u8 proto;
-	int head_idx;
+static int
+nv50_head_read_hw_mode(struct drm_crtc *crtc, struct nv50_head_atom *armh,
+		       const struct nvif_outp_inherit_info *info)
+{
+	struct drm_display_mode mode = { };
+	struct nvif_head_state hw;
+	u32 vtotal, vdisplay;
+	u32 hsync_start, hsync_end, vsync_start, vsync_end;
+	u64 clock, frame_size;
 	int ret;
 
+	ret = nvif_head_state(&nv50_head(crtc)->base.head, &hw);
+	if (ret)
+		return ret;
+
+	/* Interlaced rasters are programmed as (2 * field vtotal) + 1 lines,
+	 * with all other vertical values in field units.
+	 */
+	if (hw.interlaced) {
+		if (hw.vtotal <= 1 || !(hw.vtotal & 1))
+			return -EINVAL;
+		vtotal = (hw.vtotal - 1) / 2;
+	} else {
+		vtotal = hw.vtotal;
+	}
+
+	if (!hw.htotal || !vtotal || !hw.hz ||
+	    hw.hblanks <= hw.hblanke || hw.vblanks <= hw.vblanke ||
+	    hw.hblanks >= hw.htotal || hw.vblanks >= vtotal ||
+	    hw.hblanke + 1 >= hw.htotal || hw.vblanke + 1 >= vtotal)
+		return -EINVAL;
+
+	vdisplay = hw.vblanks - hw.vblanke;
+
+	/* nv50_head_atomic_check_mode() needs at least two lines of vertical
+	 * blanking to compute a non-negative blanking duration.
+	 */
+	if (vtotal < vdisplay + 2)
+		return -EINVAL;
+
+	hsync_start = hw.htotal - hw.hblanke - 1;
+	hsync_end = hsync_start + hw.hsynce + 1;
+	vsync_start = vtotal - hw.vblanke - 1;
+	vsync_end = vsync_start + hw.vsynce + 1;
+
+	if (hsync_end > hw.htotal || vsync_end > vtotal)
+		return -EINVAL;
+
+	/* drm_calc_timestamping_constants() uses signed 32-bit arithmetic. */
+	clock = DIV_ROUND_CLOSEST_ULL(hw.hz, 1000);
+	frame_size = (u64)hw.htotal * vtotal;
+	if (!clock || clock > INT_MAX || frame_size > INT_MAX ||
+	    div_u64(frame_size * 1000000ULL, clock) > INT_MAX)
+		return -EINVAL;
+
+	mode.hdisplay = hw.hblanks - hw.hblanke;
+	mode.hsync_start = hsync_start;
+	mode.hsync_end = hsync_end;
+	mode.htotal = hw.htotal;
+
+	if (hw.interlaced) {
+		mode.vdisplay = vdisplay * 2;
+		mode.vsync_start = vsync_start * 2;
+		mode.vsync_end = vsync_end * 2;
+		mode.vtotal = hw.vtotal;
+		mode.flags |= DRM_MODE_FLAG_INTERLACE;
+	} else {
+		mode.vdisplay = vdisplay;
+		mode.vsync_start = vsync_start;
+		mode.vsync_end = vsync_end;
+		mode.vtotal = vtotal;
+	}
+
+	if (hw.sync_valid) {
+		mode.flags |= hw.nhsync ? DRM_MODE_FLAG_NHSYNC : DRM_MODE_FLAG_PHSYNC;
+		mode.flags |= hw.nvsync ? DRM_MODE_FLAG_NVSYNC : DRM_MODE_FLAG_PVSYNC;
+	} else if (info->sync_valid) {
+		mode.flags |= info->nhsync ? DRM_MODE_FLAG_NHSYNC : DRM_MODE_FLAG_PHSYNC;
+		mode.flags |= info->nvsync ? DRM_MODE_FLAG_NVSYNC : DRM_MODE_FLAG_PVSYNC;
+	}
+	mode.clock = clock;
+	mode.type = DRM_MODE_TYPE_DRIVER;
+	drm_mode_set_name(&mode);
+	drm_mode_set_crtcinfo(&mode, CRTC_INTERLACE_HALVE_V | CRTC_STEREO_DOUBLE);
+
+	ret = drm_atomic_set_mode_for_crtc(&armh->state, &mode);
+	if (ret)
+		return ret;
+
+	drm_mode_copy(&armh->state.adjusted_mode, &mode);
+	nv50_head_atomic_check_mode(nv50_head(crtc), armh);
+
+	armh->view.iW = mode.hdisplay;
+	armh->view.iH = mode.vdisplay;
+	armh->view.oW = mode.hdisplay;
+	armh->view.oH = mode.vdisplay;
+
+	/* Take the output depth from what the head is actually scanning out
+	 * rather than from the connector, whose display_info and DP link
+	 * parameters are not yet valid this early in probe.  Heads before
+	 * GF119 don't report a depth: assume 8bpc and leave the OR depth to
+	 * be set by the encoder.
+	 */
+	switch (hw.depth) {
+	case 30:
+		armh->or.bpc = 10;
+		armh->or.depth = NV907D_HEAD_SET_CONTROL_OUTPUT_RESOURCE_PIXEL_DEPTH_BPP_30_444;
+		break;
+	case 24:
+		armh->or.bpc = 8;
+		armh->or.depth = NV907D_HEAD_SET_CONTROL_OUTPUT_RESOURCE_PIXEL_DEPTH_BPP_24_444;
+		break;
+	case 18:
+		armh->or.bpc = 6;
+		armh->or.depth = NV907D_HEAD_SET_CONTROL_OUTPUT_RESOURCE_PIXEL_DEPTH_BPP_18_444;
+		break;
+	default:
+		armh->or.bpc = 8;
+		armh->or.depth = 0;
+		break;
+	}
+
+	armh->set.mask = 0;
+	armh->set.view = nv50_head(crtc)->func->view != NULL;
+	armh->set.mode = true;
+	armh->set.or = nv50_head(crtc)->func->or != NULL;
+	armh->state.mode_changed = false;
+	return 0;
+}
+
+static int
+nv50_outp_inherit(struct drm_device *dev, struct nouveau_encoder *outp,
+		  bool peek, struct nvif_outp_inherit_info *info)
+{
 	switch (outp->dcb->type) {
 	case DCB_OUTPUT_TMDS:
-		ret = nvif_outp_inherit_tmds(&outp->outp, &proto);
-		break;
+		return nvif_outp_inherit_tmds(&outp->outp, peek, info);
 	case DCB_OUTPUT_DP:
-		ret = nvif_outp_inherit_dp(&outp->outp, &proto);
-		break;
+		return nvif_outp_inherit_dp(&outp->outp, peek, info);
 	case DCB_OUTPUT_LVDS:
-		ret = nvif_outp_inherit_lvds(&outp->outp, &proto);
-		break;
+		return nvif_outp_inherit_lvds(&outp->outp, peek, info);
 	case DCB_OUTPUT_ANALOG:
-		ret = nvif_outp_inherit_rgb_crt(&outp->outp, &proto);
-		break;
+		return nvif_outp_inherit_rgb_crt(&outp->outp, peek, info);
 	default:
 		drm_dbg_kms(dev, "Readback for %s not implemented yet, skipping\n",
 			    outp->base.base.name);
 		drm_WARN_ON(dev, true);
-		return;
+		return -ENODEV;
 	}
+}
 
+static inline void
+nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
+			      struct nouveau_encoder *outp)
+{
+	struct drm_crtc *crtc;
+	struct drm_connector_list_iter conn_iter;
+	struct drm_connector *conn;
+	struct nv50_head_atom *armh;
+	struct nvif_outp_inherit_info info = { };
+	const u32 encoder_mask = drm_encoder_mask(&outp->base.base);
+	bool found_conn = false, found_head = false;
+	bool enable_head = false;
+	int head_idx;
+	int ret;
+
+	ret = nv50_outp_inherit(dev, outp, true, &info);
 	if (ret < 0)
 		return;
 
@@ -2747,14 +2881,66 @@ nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 	if (drm_WARN_ON(dev, !found_conn))
 		return;
 
-	armh->state.encoder_mask = encoder_mask;
-	armh->state.connector_mask = drm_connector_mask(conn);
-	armh->state.active = true;
-	armh->state.enable = true;
-	pm_runtime_get_noresume(dev->dev);
+	if (!armh->state.active) {
+		ret = nv50_head_read_hw_mode(crtc, armh, &info);
+		if (ret) {
+			drm_warn(dev, "Failed to read back hw mode for %s: %d\n",
+				 crtc->name, ret);
+			return;
+		}
+		enable_head = true;
+	}
+
+	ret = nv50_outp_inherit(dev, outp, false, &info);
+	if (ret < 0) {
+		if (enable_head) {
+			WARN_ON(drm_atomic_set_mode_for_crtc(&armh->state, NULL));
+			armh->set.mask = 0;
+		}
+		return;
+	}
+
+	if (enable_head) {
+		armh->state.active = true;
+		armh->state.enable = true;
+		pm_runtime_get_noresume(dev->dev);
+		drm_calc_timestamping_constants(crtc, &armh->state.adjusted_mode);
+		drm_crtc_vblank_on(crtc);
+	}
+
+	armh->state.encoder_mask |= encoder_mask;
+	armh->state.connector_mask |= drm_connector_mask(conn);
 
 	outp->crtc = crtc;
-	outp->ctrl = NVVAL(NV507D, SOR_SET_CONTROL, PROTOCOL, proto) | BIT(crtc->index);
+	outp->ctrl = NVVAL(NV507D, SOR_SET_CONTROL, PROTOCOL, info.proto) | BIT(crtc->index);
+
+	/* Seed the core channel assembly state with the inherited head and OR
+	 * configuration so the first non-modeset atomic commit (e.g. fbcon or
+	 * plymouthd) does not flush reset/zeroed raster timings to hardware.
+	 */
+	mutex_lock(&disp->mutex);
+	if (enable_head) {
+		nv50_head_flush_set(nv50_head(crtc), armh);
+		armh->set.mask = 0;
+	}
+	switch (outp->dcb->type) {
+	case DCB_OUTPUT_TMDS:
+	case DCB_OUTPUT_DP:
+	case DCB_OUTPUT_LVDS:
+		if (disp->core->func->sor)
+			disp->core->func->sor->ctrl(disp->core, outp->outp.or.id,
+						    outp->ctrl, armh);
+		break;
+	case DCB_OUTPUT_ANALOG:
+		if (disp->core->func->dac)
+			disp->core->func->dac->ctrl(disp->core, outp->outp.or.id,
+						    outp->ctrl, armh);
+		break;
+	default:
+		break;
+	}
+	PUSH_KICK(&disp->core->chan.push);
+	mutex_unlock(&disp->mutex);
 
 	drm_connector_get(conn);
 	conn->state->crtc = crtc;
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head.c b/drivers/gpu/drm/nouveau/dispnv50/head.c
index 6a3a93de0cbfe7..265cd3784442a1 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head.c
@@ -279,7 +279,7 @@ nv50_head_atomic_check_lut(struct nv50_head *head,
 	return 0;
 }
 
-static void
+void
 nv50_head_atomic_check_mode(struct nv50_head *head, struct nv50_head_atom *asyh)
 {
 	struct drm_display_mode *mode = &asyh->state.adjusted_mode;
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head.h b/drivers/gpu/drm/nouveau/dispnv50/head.h
index 8bd2fcb1eff5eb..dcee8931db2b81 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head.h
+++ b/drivers/gpu/drm/nouveau/dispnv50/head.h
@@ -26,6 +26,8 @@ void nv50_head_flush_set(struct nv50_head *head, struct nv50_head_atom *asyh);
 void nv50_head_flush_set_wndw(struct nv50_head *head, struct nv50_head_atom *asyh);
 void nv50_head_flush_clr(struct nv50_head *head,
 			 struct nv50_head_atom *asyh, bool flush);
+void nv50_head_atomic_check_mode(struct nv50_head *head,
+				 struct nv50_head_atom *asyh);
 
 struct nv50_head_func {
 	int (*view)(struct nv50_head *, struct nv50_head_atom *);
-- 
2.56.1

