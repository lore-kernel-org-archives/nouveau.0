Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DB6606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 16:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KMHcMxKm
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 48E9D10EE63;
	Sun,  6 Dec 2026 16:41:49 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id B721D40545;
	Sun, 06 Dec 2026 16:41:46 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796575306;
 b=TdPipHr9/Ct0T9yNna6nv7Nqub7wwCgkMy5n4cOlwCIkcIspAZXM4MrKJh1zSOpuoh27g
 RpE+g1VGBj5MqpcYE7BBW2bBqum8Aa1AHdLqNoH0tCbM9aSPxhI86cZIISUtXLjPMcQAgki
 GKWnPyCJd1W8YABM2ZQOC38NBJXUaDjPk5xVuHPVaw4A6N8RaNHa6WY4S/kzqnk1PRxNybN
 GCG8Nov+TrR/XUpwR/NrrLc4QFRQCZbF5Mm0TUAyCW59egY+kKtNXiXDeFDmQBVUkf4dOQM
 iawyxR1CUMou3ReVig5Z+5uVa6otgTJU1kaNe4DQ3VAML2mEo4Q6Ny4cCzYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796575306; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=A3z4tImTdi0e9XNIlOHcxB9NKYQEDlqKrXPRREhq1w8=;
 b=PxpZWKPLEfaDYWWqDk2Srv6a/LhBh6hQlAIXJBtjy6/POGMTtX7akmcrRiQk6CqqF4RWJ
 UwLxCAZa2ccYDOHSb+pHAS6y7vQFqT8MAITMMpofWR/fnYdDPeqZXmJ6ddhLGhnmEg0xUcV
 LI41zvwvptroQsvi6Oe8JaiiEuw4No0iaZnH6QBakvjflrPHQMhhCkRCbGkojOrk8OpcJT0
 ZbnoGNT2xy4eQmoXDwmtAkf4j+6v29hqNRvGz2wVTpFGVkR+4rtIuRz5a05DekHEvNrc0mj
 mrGMBTD/CMrIWO88NWWFP3NX95uYuiUUdwDGyoOoRBzmvGSfU0izo2/t6nLA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 2D9E24047E
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 16:41:43 +0000 (UTC)
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com
 [74.125.82.47])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2748310EE3C
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 16:41:38 +0000 (UTC)
Received: by mail-dl1-f47.google.com with SMTP id
 a92af1059eb24-1b5d5f5a5adso4933434c88.1
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 08:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575297; x=1797180097;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3z4tImTdi0e9XNIlOHcxB9NKYQEDlqKrXPRREhq1w8=;
        b=KMHcMxKmayqgiYXS8F6wbsR0DxrWgNuw8ivnTJzo4hF16LHC/rjYDQWF5+saAMcMBH
         s0r1Z0a+zE1FDAJV43efP6tf6hSfkV3wcYOcs5iDpSCnaPYsnbJDZfyOWjTX7ePryXZ9
         8muGNXf35UIoJJ9w1S/+jOmML/z4jeSUwNSeTkIlJc5zdMJu1L9q18ejGro4kU30YHo6
         QWzYFluTf08Wm+rhRDRl6LUYf+Y4cv4/tMd+WmD4eTDr0UaovuTpmRwB497oSj1Br/NK
         LzojtCcF9JF/MGsgs+SORwh0L+gmN0TvlPd3xTTcbgQ8JkASvbLETqomYrF3vPWFuDrt
         J7Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575297; x=1797180097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A3z4tImTdi0e9XNIlOHcxB9NKYQEDlqKrXPRREhq1w8=;
        b=HH5VGPfTK7R8jGku7JpRVpy8cBvcKFAg7pdc+2b9ZTVNNeCaxFKPvF2Vwc8z5ZdM8V
         MycEQGLlZk3R5idTdWI3Sp+3BtbKAzKXpPF3Y0d8aIfuZaAMVsvoIjyzxxHVl4GERM2t
         aDhq9K5R/4eW+67Jx/jIHqT8linN39zSHyV9jpbMV4i8CWp07G+QXOZsoHIbglff90VS
         JRBVlUJ3TIpDpY8X1RHVii8XODzzgHRYiz+4CnkImLxQHmvBo0gCSyynbNKMYHABuF67
         y3s8DPqa3EU5Jd6s1tyOSM3DQF1JP2y1pjgbLfud9DPxzqE60UfRYbywWIqj+TrVpo82
         8TFg==
X-Forwarded-Encrypted: i=1;
 AL+hErFnXUH816nde0j2biPo8JYreyFNk/xNCnzhvjWIjhWlhD0lTNNBWyFYDNGuwW6t4ZFwfezSG4j+@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+Mkjr6pfVorKaGHjaKODs/iH/b/WgQXyk9Cvu6FdAlV1C9m9YO
	lvjZA5K0xRNDhubiC2uFrifvjb54DO+oROhfCvRwijeVjmVVdlOQguYw
X-Gm-Gg: AZFdTZcx/vI8qBWTFhIHnBI66anOawKJS3eeATeU1kIFrXxPQRyZMpMsI2blDFFjtXD
	jVx2obUTnUf6kQh+j0M7h3ODAsZkw8zxBsiq7HX7qN2G3CnvL8L39uWziFuqIfq7YODecGcqOx/
	cSg1Zq+TpDr6FAVkyLmzgihU5+As/JgLKqvCKwxlvWVbKECrhA6weRAEmr87a3mx6u1ydv+dsFq
	H7mcVGSYJ203NY4hN02zYKE9VrlQ34EZpzuYjtd3q0PZNu45TF1KIOp5Q60hoXnw7fsuNlndPjz
	BBIz3UDn1k6Wq70F3bBx6KcSPDPKBnccIopUILCkvWWVrx7Ht1i1OcgcUTkTV5/JYwm4Ab2jGs5
	VVdHmgz3HAEesKLjMCxzMjMnO7fbAqaSi7/2otw0pT8A5DIZRS8Wr/10K4OVdGCls0BhcFUAFTe
	ARJMhAUhaK/rWvfYmakJqxf4/OhF4ovn1o+yYGxMaSioyca2CesEFVC0FpYCsDxr6C2wi+S9DDA
	WvP7pzigZKreMo5RemAIRa7rqoE22Xfe1zgfxsxd4S3eiKkQejDN4hBlL+qWqPpZbQqS1cxs23m
	gkA0T635nhP4JNv1cPduGALRCbwV7lwTxtc9RZXq641yIeEOkBnxhQlT7AE=
X-Received: by 2002:a05:701b:2509:b0:1ac:91b6:8dfd with SMTP id
 a92af1059eb24-1b5d710622dmr9978597c88.31.1796575297208;
        Sun, 06 Dec 2026 08:41:37 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6451976sm25245799c88.10.2026.12.06.08.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:41:36 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v4 2/2] drm/nouveau/dispnv50: read back hardware mode timings
 on probe
Date: Sun,  6 Dec 2026 13:41:16 -0300
Message-ID: <20261206164116.172555-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206164116.172555-1-muniquefeitoz4@gmail.com>
References: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
 <20261206164116.172555-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: BK43N65F4LZOVBTNWKMAQBV4VN3BS3NI
X-Message-ID-Hash: BK43N65F4LZOVBTNWKMAQBV4VN3BS3NI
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/BK43N65F4LZOVBTNWKMAQBV4VN3BS3NI/>
Archived-At: 
 <https://lore.freedesktop.org/20261206164116.172555-3-muniquefeitoz4@gmail.com/>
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
adjusted_mode from the hardware head timings via nvif_head_state(),
install mode_blob via drm_atomic_set_mode_for_crtc(), initialize
timestamping constants, and enable vblank state.

Avoid u16 wraparound and zero-clock gaps during validation, and skip
re-running readout when armh->state.active is already set on cloned
firmware heads.

Tested on NVIDIA GF108 (Fermi, dispnv50).

Fixes: 1b477f42285e ("drm/nouveau/kms: Add INHERIT ioctl to nvkm/nvif for reading IOR state")
Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/disp.c | 100 +++++++++++++++++++++++-
 drivers/gpu/drm/nouveau/dispnv50/head.c |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h |   1 +
 3 files changed, 99 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index e91130f93db670..a4a99b1e00fcd7 100644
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
@@ -2685,6 +2686,93 @@ nv50_display_fini(struct drm_device *dev, bool runtime, bool suspend)
 		cancel_work_sync(&drm->hpd_work);
 }
 
+static int
+nv50_head_read_hw_mode(struct drm_crtc *crtc, struct nv50_head_atom *armh,
+		       struct drm_connector *conn, struct drm_encoder *encoder)
+{
+	struct drm_display_mode mode = { };
+	struct nvif_head_state hw;
+	u32 vtotal, vdisplay;
+	u32 hsync_start, hsync_end, vsync_start, vsync_end;
+	u64 clock, frame_size;
+	int ret;
+
+	ret = nvif_head_state(&nv50_head(crtc)->base.head, &hw);
+	if (ret)
+		return ret;
+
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
+	hsync_start = hw.htotal - hw.hblanke - 1;
+	hsync_end = hsync_start + hw.hsynce + 1;
+	vsync_start = vtotal - hw.vblanke - 1;
+	vsync_end = vsync_start + hw.vsynce + 1;
+
+	if (hsync_end > hw.htotal || vsync_end > vtotal)
+		return -EINVAL;
+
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
+	vdisplay = hw.vblanks - hw.vblanke;
+	if (hw.interlaced) {
+		mode.vdisplay = vdisplay * 2;
+		mode.vsync_start = vsync_start * 2;
+		mode.vsync_end = vsync_end * 2;
+		mode.vtotal = vtotal * 2;
+		mode.flags |= DRM_MODE_FLAG_INTERLACE;
+	} else {
+		mode.vdisplay = vdisplay;
+		mode.vsync_start = vsync_start;
+		mode.vsync_end = vsync_end;
+		mode.vtotal = vtotal;
+	}
+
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
+	armh->view.iW = mode.hdisplay;
+	armh->view.iH = mode.vdisplay;
+	armh->view.oW = mode.hdisplay;
+	armh->view.oH = mode.vdisplay;
+	armh->or.bpc = conn->display_info.bpc ?: 8;
+	nv50_outp_atomic_fix_depth(encoder, &armh->state);
+	armh->set.mask = 0;
+	armh->state.mode_changed = false;
+
+	drm_calc_timestamping_constants(crtc, &armh->state.adjusted_mode);
+	drm_crtc_vblank_on(crtc);
+	return 0;
+}
+
 static inline void
 nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 			      struct nouveau_encoder *outp)
@@ -2747,11 +2835,17 @@ nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 	if (drm_WARN_ON(dev, !found_conn))
 		return;
 
+	if (!armh->state.active) {
+		ret = nv50_head_read_hw_mode(crtc, armh, conn, &outp->base.base);
+		if (ret)
+			return;
+		armh->state.active = true;
+		armh->state.enable = true;
+		pm_runtime_get_noresume(dev->dev);
+	}
+
 	armh->state.encoder_mask = encoder_mask;
 	armh->state.connector_mask = drm_connector_mask(conn);
-	armh->state.active = true;
-	armh->state.enable = true;
-	pm_runtime_get_noresume(dev->dev);
 
 	outp->crtc = crtc;
 	outp->ctrl = NVVAL(NV507D, SOR_SET_CONTROL, PROTOCOL, proto) | BIT(crtc->index);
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
index 8bd2fcb1eff5eb..b1f6a9338305e3 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head.h
+++ b/drivers/gpu/drm/nouveau/dispnv50/head.h
@@ -26,6 +26,7 @@ void nv50_head_flush_set(struct nv50_head *head, struct nv50_head_atom *asyh);
 void nv50_head_flush_set_wndw(struct nv50_head *head, struct nv50_head_atom *asyh);
 void nv50_head_flush_clr(struct nv50_head *head,
 			 struct nv50_head_atom *asyh, bool flush);
+void nv50_head_atomic_check_mode(struct nv50_head *, struct nv50_head_atom *);
 
 struct nv50_head_func {
 	int (*view)(struct nv50_head *, struct nv50_head_atom *);
-- 
2.56.1

