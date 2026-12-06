Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E93606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 16:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQJR2V0K
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C4E1110EE21;
	Sun,  6 Dec 2026 16:03:15 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 5544540586;
	Sun, 06 Dec 2026 16:03:05 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796572985;
 b=R7gCCh2fFazaEsKuHH093S/Wux1GhRjHCJvd+RaqY+8I2BIm1AYhhKNRBcgmEzBcaVMP9
 LLy9luAI85oAmEd/Y/phnbywrdNIinAhHIKrPsMChyg4+eHUcEXwN8CxY4jpRgTcp7ea8/V
 M3mxwDVzJ3stafsy1QNaXDVDdDqm0RqmkJb5v/+Sct6s+xZMuQYoM4vVFzM7I93kbtUvZmd
 TMEllwPdKp6UUpBbv3FZ8dr4fvL4glk9956oWUMlerp6elSawDw4dru15P8QsMzN/Xkwknv
 m9jgBm3jcUur47xLYZKajudBdJ6K9zipGrV2ofJmXH0XkYq4azFYsIkzYCaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796572985; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=jrHxII+xmNOg/BToE4jhAAPbmpSiG3OgIpIApfEBI/s=;
 b=qJKgUjEv5nSyJWFeHZmzhSiirAyJUeGYDKBdpNUBdfCYz8JIz/dHwEY3XuOO1D30VB8Rv
 nPIzK28Q9qBNr9BNsu7YIX4CBaS8XvHFFJAOMRqjgbHxrBzhJ7CaLjJrINmZkEwLIsi3YlB
 NA5G7oGxtgNg63BINd193EeH9Qik99m+Ztn3h03p48ivgGAniMoAmtbrqbzQE+VaBNaqYgh
 I8Cn+Db8FO3FIcESVU0nB6ut/J10JLM9cFsaG5Wm6DVEnv0xznITaCKVcZEY8cAp8eHljkU
 WVsb8zr3QMfP0bPwgkd8Eku3ZVWOqmKVNk/Q2BEJx2T14BWdRw6maPT7bRyQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id CD51140532
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 16:03:03 +0000 (UTC)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com
 [74.125.82.180])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C304010E9C3
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 16:02:58 +0000 (UTC)
Received: by mail-dy1-f180.google.com with SMTP id
 5a478bee46e88-386c336eab8so4319448eec.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 08:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572978; x=1797177778;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jrHxII+xmNOg/BToE4jhAAPbmpSiG3OgIpIApfEBI/s=;
        b=UQJR2V0KVi2O9aRNoUQ0mBwjrWARhG6yu7WiZhIXNMXWstJ5FTgUZ9Y5IQquvptKFS
         wgcMQBm4zsgB96b3BTQsePVxrqoBxTqkJ25aFbJET4Yh449Sn0Zg2kYKcrLnpy6RxShK
         j2fvYAhWgr10FtEBc8dDuRSJXH5qG17LEzWstSezF2JJDEkiacHJ5XHCYJqL3mZ4FZPs
         uI2H8pDbYg855SrsDVXBqgrNLP9Y/URpre1rsc67GgKXMh6d4NSJIDoC/a6SoxjYOXTb
         52LeA2MQZZODIv0UUPLVWjcOxub5MRmms8BmAM/hvQq2kcXnqjW5ONgGJg0+VM25P5Y6
         s+ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572978; x=1797177778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jrHxII+xmNOg/BToE4jhAAPbmpSiG3OgIpIApfEBI/s=;
        b=V15fwvX5LFfEd09hvIOZoenTe8KlsUI+dN6LNuA7OkckM9CXQldvPn+gXasJVdr47G
         oYatswrpbhWoFKx8sUNnAxH4ngSHBzbtMB7KmEqPKuvMWfl0NMqe6W2rBy/GpDZUjldX
         RD3vkN/BkJ8TLEN82Cy6IqZilhP6SaQ+LbVwavwwvbi+4g1C9Lz2u3MufIYjPIA6UhOG
         7KhSXprRbFC+ChoFbmJiCpoXoy2AB9QOweFWTJauvkvcHEgfNv9U+eMTJTIstRxbf1Hm
         T3iuw6GfNHOT5E7YlWdhjKOleMxHUNeJSgV3AEJjxnlzrox8eFzrFIK+JN+4tC6er4S6
         Ev3A==
X-Forwarded-Encrypted: i=1;
 AL+hErEDSX1vhryBPo6lNSPvkikFC4IfAE72et0yNsIHFhWg1TSthheB9F4x6U8GkNdlCfwLhw2tMNKF@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH5w80Z0Kh8/bRy8qSOBsMsDWR/no9EWxl7Qu7fPYkjcLdsFZlf
	3E9lhcqysZ8Gk/PTi1LLrzz8+kCTpaAYHP6fHy/5n7PK3T0rXkR5P2t2
X-Gm-Gg: AZFdTZfv0N1hLJ3BAa9ZQyf31cjNtiiXMtNDl2Dt7/+6BdFbyAI2/c5u3GAUPBPLuym
	nMfFw0UaG82/Gpw+BEcL1EcaOH1CfrfX+7V98G0n+189VCWc5d8SN7fz+rASQzZp7GUurCp2Lcb
	HeK7Y/PGOv+71MMa0Ebjc9CRFlMrCwAZxJp+vzetE3BrWNIi8nColLj6zackmKr4kSUJ30D74Jl
	a6VqqO2R2eahuOjmY14FLPd0CBNl9sbt2D1YYfooon0brNgeSV4GIq5kBPMGaqZJSUS/JBTGcKW
	xsUfB9Lq/fKiPeEPgJldbeGlIVkMeCA/LbQHAbusqzBTOsV6k/M/2jEgKSfSx2449tBjh00Sy2j
	TDJpvQaxECgC2Jr3arQtKsUzD80gaRwZSjW1hbJOr67pTfxGHMysdc05in0e3yZ/hWncj4PjQ5w
	Zz1QSIPdZpZXn7cMOxiS4NExEBnHBxpBFowqntKtNqqvlGVuiFNU9mMMxTe/Ve08m7LrT6+qdKf
	O1o+OUAm9m3zAbSaagY9jmC/gL5mlMFHUY6r/dNAVeFyaNj9yz5BSWL59dQi3LgGbBMXR5Rf7Qi
	K3yCocAkN4flGD492c3tZUu77C34b6qB0LA9qQ==
X-Received: by 2002:a05:7300:881c:b0:387:174a:3905 with SMTP id
 5a478bee46e88-38742cf7d3emr11698810eec.9.1796572977745;
        Sun, 06 Dec 2026 08:02:57 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875207adecsm35775940eec.3.2026.12.06.08.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:02:57 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v3 2/2] drm/nouveau/dispnv50: read back hardware mode timings
 on probe
Date: Sun,  6 Dec 2026 13:02:45 -0300
Message-ID: <20261206160245.108965-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
References: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
 <20261206160245.108965-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: NL3R67YYC7ICIOMKYRMMDWZ6JTMC36VG
X-Message-ID-Hash: NL3R67YYC7ICIOMKYRMMDWZ6JTMC36VG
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/NL3R67YYC7ICIOMKYRMMDWZ6JTMC36VG/>
Archived-At: 
 <https://lore.freedesktop.org/20261206160245.108965-3-muniquefeitoz4@gmail.com/>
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
 drivers/gpu/drm/nouveau/dispnv50/disp.c | 66 +++++++++++++++++++++++--
 1 file changed, 63 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index e91130f93db670..3c4244571401d3 100644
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
@@ -2685,6 +2686,62 @@ nv50_display_fini(struct drm_device *dev, bool runtime, bool suspend)
 		cancel_work_sync(&drm->hpd_work);
 }
 
+static void
+nv50_head_read_hw_mode(struct drm_crtc *crtc, struct nv50_head_atom *armh)
+{
+	struct drm_display_mode mode = { };
+	struct nvif_head_state hw;
+	u32 hsync_start, hsync_end, vsync_start, vsync_end;
+	u64 clock;
+	int ret;
+
+	ret = nvif_head_state(&nv50_head(crtc)->base.head, &hw);
+	if (ret)
+		return;
+
+	if (!hw.htotal || !hw.vtotal || !hw.hz ||
+	    hw.hblanks <= hw.hblanke || hw.vblanks <= hw.vblanke ||
+	    hw.hblanks >= hw.htotal || hw.vblanks >= hw.vtotal ||
+	    hw.hblanke + 1 >= hw.htotal || hw.vblanke + 1 >= hw.vtotal)
+		return;
+
+	hsync_start = hw.htotal - hw.hblanke - 1;
+	hsync_end = hsync_start + hw.hsynce + 1;
+	vsync_start = hw.vtotal - hw.vblanke - 1;
+	vsync_end = vsync_start + hw.vsynce + 1;
+
+	if (hsync_end > hw.htotal || vsync_end > hw.vtotal)
+		return;
+
+	clock = DIV_ROUND_CLOSEST_ULL(hw.hz, 1000);
+	if (!clock || clock > INT_MAX)
+		return;
+
+	mode.hdisplay = hw.hblanks - hw.hblanke;
+	mode.hsync_start = hsync_start;
+	mode.hsync_end = hsync_end;
+	mode.htotal = hw.htotal;
+
+	mode.vdisplay = hw.vblanks - hw.vblanke;
+	mode.vsync_start = vsync_start;
+	mode.vsync_end = vsync_end;
+	mode.vtotal = hw.vtotal;
+
+	mode.clock = clock;
+	mode.type = DRM_MODE_TYPE_DRIVER;
+	drm_mode_set_name(&mode);
+	drm_mode_set_crtcinfo(&mode, CRTC_INTERLACE_HALVE_V | CRTC_STEREO_DOUBLE);
+
+	ret = drm_atomic_set_mode_for_crtc(&armh->state, &mode);
+	if (ret)
+		return;
+
+	armh->state.mode_changed = false;
+	drm_mode_copy(&armh->state.adjusted_mode, &mode);
+	drm_calc_timestamping_constants(crtc, &armh->state.adjusted_mode);
+	drm_crtc_vblank_on(crtc);
+}
+
 static inline void
 nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 			      struct nouveau_encoder *outp)
@@ -2749,9 +2806,12 @@ nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 
 	armh->state.encoder_mask = encoder_mask;
 	armh->state.connector_mask = drm_connector_mask(conn);
-	armh->state.active = true;
-	armh->state.enable = true;
-	pm_runtime_get_noresume(dev->dev);
+	if (!armh->state.active) {
+		nv50_head_read_hw_mode(crtc, armh);
+		armh->state.active = true;
+		armh->state.enable = true;
+		pm_runtime_get_noresume(dev->dev);
+	}
 
 	outp->crtc = crtc;
 	outp->ctrl = NVVAL(NV507D, SOR_SET_CONTROL, PROTOCOL, proto) | BIT(crtc->index);
-- 
2.56.1

