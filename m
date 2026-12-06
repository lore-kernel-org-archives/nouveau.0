Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50DF6606A338
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 20:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGSFHbkI
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 328CC10EF1D;
	Sun,  6 Dec 2026 20:15:28 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id D4A9D40572;
	Sun, 06 Dec 2026 20:15:18 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796588118;
 b=HPWo7JwBbSSdIBVOAhmRa6UxDLt6g7McmKErznJ3E5beiu1aKrSs1KfSjmO3Br3aKjuQ2
 YRaKA/pZuZCRJiQtCYGP0AykuxgehHkY8GFo0Bvfsompe90AcBJ6sraMGsU2SjUJ6UrMB/w
 GToDfzYdjC+VjM2kyV9QkV+Da2iy38EX2f/04TOMkgc++ZJp6y4QICibOdJA3XIGGS6rdTm
 ajM+dIt1gMCgOL5EYR9/WNMa/C7FgC0fStBQ3Cu1wUpRPF1T9FiNJk4GRxs1qmgFRrLT79A
 3qA6Vgj2A8kOXndjR0UOEgL8T5u7f0qWgeOGhGIMze0d822etI5WhTgvSYkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796588118; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=nu1K7G2E3v286kT+ltQZOUEuwXcbnL48XE8Xo9+5bGY=;
 b=mdqmMqtMe3ttVmhESPMZ+8EIv/Qj7efWejEkEm0+zqXLTUN0Ov8dDaHjIeKY8iv4YGXFf
 f6+FChaynrZmeWthcSvEzgT8nZW7GAo/mPvhC+RzzbEvNWju4JO8+wbKZ7LaI6KjMfuGn56
 0gzAu+Ot0Dxp5GZWffHU5M1HN0nMdWh1RGGjZPsBYe4qKiJg58bkDxnMkYd7lOVpycbo487
 X90uZDd29HGd/+xhbVWLpJc01kzpURZQ2Py75VsOHC8FDoN33zL1pW5xZcW2A1wZZx3pGzr
 xo1ZSRV6qvP8FDG6lkcffgDq8wLORhzLJkgKW/d9Ov4zrEHtU2ykQHHIay3g==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id E71914051D
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 20:15:15 +0000 (UTC)
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com
 [74.125.82.42])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E17C210EA26
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 20:15:10 +0000 (UTC)
Received: by mail-dl1-f42.google.com with SMTP id
 a92af1059eb24-1a3c08d6928so3949346c88.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 12:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796588110; x=1797192910;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nu1K7G2E3v286kT+ltQZOUEuwXcbnL48XE8Xo9+5bGY=;
        b=tGSFHbkIS+TfR/1HY0sVPP6jLcT/bG1wJZxxqNjoKFPqI24y3LAC03EvuuuqFgP54R
         9yc6INLrTrQ6tVPdImbSTKFEMejtSlYmH6pYaEog0x7SYrmo+rMTcxrkAEH9Hslyxt06
         pNPDdUK6orA61XZ57dv//TyUBdev+OtPIEJIS17se2AyHdDoVbD70n34K/Fj1w5vtG0x
         CMLotaZZlIsesUz6gcqOSNPwNFEt1Yge2MP5VatNEIH4Hx7U1xrt97/FJvPpScOXznxe
         QrPRLYtPM2gn/BV6XpkXUqB7pkXYmY3PPDTwMZouNYbH5OJqRLHFe8aLN8Io6NCawO5g
         uu4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588110; x=1797192910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nu1K7G2E3v286kT+ltQZOUEuwXcbnL48XE8Xo9+5bGY=;
        b=kAG24ttuFYIsCBbXNW9MvCp5OzjHoriLM8YMekL2AAPHNUTzOMsbisbrfnX7yaY9Vl
         TDNK8G8ab8QMSaBlkU43L1CRQILU+MMbTfO63vVUezIEmWVQ6xjwvKJpCWRiM+VIGGwE
         sjTm89tJXHbL3GY04fQdiDVHJ7KGFFgq5OB7rc78o86jptRUXFLXLLC6xxrc4tLcCBy5
         KAl8gNoKo0xaUktj2YEXbI1cznJyIC8bCJhrQ3stE1fCruXESOmUKlK8XCc8H6pqCFUK
         1+qUWPEfIKOQARrHS61twZH2HmpkH9qAKBX7cw/OZoYfx6ThtZEhqN60hchGF2xG3/Ar
         /QBg==
X-Forwarded-Encrypted: i=1;
 AL+hErHrFNnxwmPO119VHVYShAQxhGE/DODjPjZAZljTUVyqBE8mbyxTKw+jvFUkvbZ8ZmXl5mieeTlT@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHU6IGTh2CgUs4ON0g6fH9pwj4fQ26ULtcvYGp6U6pkB39hmPNk
	feQcnVv8wHXWDPyniTHUHOQdJ/TSWLGlCRSnj6ozJva+55fmsdBVE7ny
X-Gm-Gg: AZFdTZc286j141IV9+xMAJy0KWvfd99JaTVA21ZN34KlppFbZA9InMmClu8BmW94Ypj
	/Kyq3+YVAdh7kAINZIxzTjoAur4tmyANHIOMKXAqu4lEK5EySLjBkeqbVC7Jqa+gh0O+qysLs0r
	QO/cG6aP0rIQyL7AJKBxISWEuEw8dEyy5fN+0MlA0EJF2HzGcxDudRH0iu/eyLn9APrlxaxjC5H
	5oDr9JmyEGhROJoeJGX8PujaVm+EoWmkJ3wGMtkjcGN8xblPlGadh/vWZY9P7HX1vQmv0QX//QA
	dh3/7svSgaUuVLiSQkO0Np86UXUeHTIVAC/TYe+BAxQjKpaPWZtqwhre20de4ECoHf4OBlp8Fvr
	Sl4fxnoUnNTwFE/JKPi2SZQDpAIGIZCi+ixgXfOzk1iNSp0V1e8rn2JH+0HmkFZVxa6ec42wUTh
	FlG2wkPeHHzNhMxFNqVMj8e9k0mKC+MVE4hVRdfbwMZx8Qwn1hSOheZMFrEHEhOFCDQzVVs5xGD
	lIXj44MLefIxvvR5XHsPiA/wCXeQrp+bU9DzrDK5w1Gw1YZDal+lg3Z/vR5C9CPMO+NopSBCgUP
	m52krHkoHCv8K3Bx9iku18yJlzWJ/CUTfNNuGg==
X-Received: by 2002:a05:7301:1804:b0:376:203e:7d7b with SMTP id
 5a478bee46e88-38752015b25mr8846740eec.2.1796588109943;
        Sun, 06 Dec 2026 12:15:09 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521e5e7dsm37576780eec.19.2026.12.06.12.15.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:15:09 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v6 2/2] drm/nouveau/dispnv50: read back hardware mode timings
 on probe
Date: Sun,  6 Dec 2026 17:14:57 -0300
Message-ID: <20261206201457.19052-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206201457.19052-1-muniquefeitoz4@gmail.com>
References: <20261206180008.3847-1-muniquefeitoz4@gmail.com>
 <20261206201457.19052-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: RUW4GHENIHC4LWEWQRMRUKNUDKPJB42I
X-Message-ID-Hash: RUW4GHENIHC4LWEWQRMRUKNUDKPJB42I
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/RUW4GHENIHC4LWEWQRMRUKNUDKPJB42I/>
Archived-At: 
 <https://lore.freedesktop.org/20261206201457.19052-3-muniquefeitoz4@gmail.com/>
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
a modeset (raster timings, view, sync polarities, OR depth and bpc), so
that later commits that don't modeset don't push zeroed state to the
hardware. The depth is taken from the head itself rather than from the
connector, whose display_info and DP link parameters are not valid yet
this early in probe. Interlaced rasters and the fixed VGA clocks are
handled, and the readout is validated so that the timestamping
constants and the vertical blanking duration cannot overflow.

If the readout fails, don't mark the head active and release the OR that
was inherited, instead of leaving an enabled CRTC without a mode blob.
Skip the readout when armh->state.active is already set on cloned
firmware heads.

Also program HEAD_SET_HEAD_USAGE_BOUNDS for all heads at init on
Volta through Ada, as is already done on Blackwell. It was only pushed
as part of a modeset, but with an inherited mode the first commit can
use the cursor or the output LUT without one.

Fixes: 1b477f42285e ("drm/nouveau/kms: Add INHERIT ioctl to nvkm/nvif for reading IOR state")
Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/corec37d.c |  16 ++-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c |  17 ++-
 drivers/gpu/drm/nouveau/dispnv50/disp.c     | 142 +++++++++++++++++++-
 drivers/gpu/drm/nouveau/dispnv50/head.c     |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h     |   2 +
 5 files changed, 173 insertions(+), 6 deletions(-)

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
index e91130f93db670..64360a788e1e3f 100644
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
@@ -2685,6 +2686,132 @@ nv50_display_fini(struct drm_device *dev, bool runtime, bool suspend)
 		cancel_work_sync(&drm->hpd_work);
 }
 
+static int
+nv50_head_read_hw_mode(struct drm_crtc *crtc, struct nv50_head_atom *armh)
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
@@ -2747,11 +2874,20 @@ nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 	if (drm_WARN_ON(dev, !found_conn))
 		return;
 
+	if (!armh->state.active) {
+		ret = nv50_head_read_hw_mode(crtc, armh);
+		if (ret) {
+			drm_warn(dev, "Failed to read back hw mode for %s: %d\n",
+				 crtc->name, ret);
+			return;
+		}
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

