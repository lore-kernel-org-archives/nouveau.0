Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5904D606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 08:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDNR7EVR
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id BFE4110E95C;
	Sun,  6 Dec 2026 08:32:07 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 36DD240532;
	Sun, 06 Dec 2026 08:32:07 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796545926;
 b=xH+1XtkmDMwajmbkXEJCLPy5QSk5iwADAD9qBvZ0hFbZHN5qc2tGW2FsQgMWNeq6xI6rO
 SXFqhDOV9MtkaPzzq2JPWRkHeeIFF8slKd2KYUVqNZgecKTGSvp/vYjeiyhdSD07ELx1PIV
 stqvUTt5f7uY29nZo7dU1P7L//j2DrO+ljWbP339dupgZKa/nZ5YBo0+UzDWN1bYr+kEI7H
 ZxT0QmVvzkyCieLbwZEesjOPKL4LA+KRH2DGkri9usFMxhjW01F8AOk2PVmvyEYx37u/aWj
 GpEtQIcNPjEmJaFNTQj1zf63hGGpzu4/ctHNEL27sM2XjsNRJRe8ZONkLaBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796545926; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=aADMYOo+KGHRU0GFjR4bkeK6/VG+tDxbLGlQFctDY8Y=;
 b=CMIagCzrL8lhngq82D7rxcMXGTC8x98Wf48ANsFaIit0AA4JIGWU9gUrhVvnkMAMJkoBR
 7e0h4yqHNTHs/X/EoWMVq02w7JHHjsHGf2zuqjX9WJ6GUCAgZRWnAEA8BzEa/O4YP5QG61f
 rg6sYj16Jcl4a/8cLPNGxXwIEZpbJlWhQd+NPDT0TKAUpcjflWgBV4xqyAuPmyXGkWxIUGv
 +MIVs6nH0iguZraa48zHyCIKg7y+2TUDYfCOkS1vIWXCWEng4BgDOdFcbXXYkx3HNTnUd2e
 74ozmxXM6u3s9BN/imTA5Um51rGs2Z1ZS8eBL29aAi+kpThLba6qLQKJHbXw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 1CBD14047E
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 08:32:05 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 80A6810E8B8
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 08:31:59 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-386d1859e1cso2285191eec.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 00:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545919; x=1797150719;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aADMYOo+KGHRU0GFjR4bkeK6/VG+tDxbLGlQFctDY8Y=;
        b=kDNR7EVRU/WyGwiAK0G/IJk2O76QXnW70N1bZXX7S5YBHcOyRBqmHRVWUmlK+fdwG5
         7FYNVuE0rYrGcl1GYwEpw8Y+os4RqtfPrJXgpqljbMdvMMp9JF6S2TLjBVOhYBTLWlyG
         vUpobr9yxh6gHG5hzKfcWFNF3SNN9ENktsiN5ney8I/vCVguXe5ZUM496TRr7QIz61Az
         Ujjv8vo/4847GYLUQVw6W0iG9TNf6N54u7B9e1tgYyzu5nqvVL9cs7V1GpVc1eHy0Z6T
         nKpkcySc1hBu/RQq34g7k6IVv4JXJh1SYGtmDGNRgh1wWGtnBRO6gfQqO/m1k/y95/MP
         d02A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545919; x=1797150719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aADMYOo+KGHRU0GFjR4bkeK6/VG+tDxbLGlQFctDY8Y=;
        b=QJAY2sWRyBC2H7ztiIxaEEFqjrF5euTzww0yHvRcxc/ejffh1MXww9L6rheTOioNOw
         +GtwGgMWrRa2ADos5uUwPyGPHuoA0oh8wAv05vP+vMrK11+pLysY13are9xx0bvGPsqO
         F5PvbYYgoWyEPuZDcAbnbhvez7dL9jdTTsCoKoC82NO98wTjRSqTzA/Jvi/TqSZfzbnZ
         bEHNBZoiNFe/SCQjOe5Fqt+YynzHkhf0AFtfqwMcuDjraVBcPjzy7S+du2ZUGrjEt5Jw
         3rSTKbseQvokhuTBFYBA/EV2GF9vq3i0KDUG7wHtdGDFO96mA0HOnviPwc6yisDWqWAH
         oVpw==
X-Forwarded-Encrypted: i=1;
 AL+hErFqyCM19EE7kNM+e3hSohNCc3e1V/bxKQwLYJCaH24pdXyavppAm92iy3Pv7/1Avuw2UMGxIkia@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHU6aXDIfGQCpJ6pghccORja+6+zTZDiy9Q9EqVQXvkBaWLjktO
	+El9I5YwkXyU5m3Ap4u9TC9NDCfOL+kdVGrx/zIlB3PfIO0FrUeWu7cp
X-Gm-Gg: AZFdTZf1lde0q7vMowD53iV02jk7LVhc1nN2CYhnXK2EbInflT0198RH6M6mHDCrg7E
	OpzEyf/LmfNceukuhzkuBFJ4Er5XHMYZ3Oo9t5OKOYfgz7SAvOB7nIU0QgLDLu7vWAa/nhvOV/k
	Pms8JkmOAWpvcawkYVtGHlJ2vTvw6w3ONjOzXGczv7DVyq6YeeXlWEMfBAzw9u1a9yQ48ayUDr6
	YpCUTv21SYFTXRIecgVmtT0p0G5rQIAOCDhI3ge+J2k3pdRmvAq6Twxdqsn4IxEnERtdCIulLjS
	hUe1kO3uwy1hgIJ//c3t/6FOQYQcYkBbKbXk9SuzzKcTDyEWbgyI9w042xulP/bbjm50z449hZM
	FJdjv9KdXt1xrsKWxKzR06u9eHPTChwFzwW0OmPezJ36QmwU37wsiIR5yJXpgU7h/KtlegAQ9mx
	0oDtDFH3xbaC6M3+ZOYgb//UBCg40s1APvpPZ6N0jm8I0Ilu0rw0MrhlapqMZycLB1pRDS+pNa1
	DPHH4VFZxA+dGnrB25jDdpsuJNR6/iUBimwaVyu9YXocvnuywfroOxj45JMRnHwqxd4pzOgwgIk
	aemy8/KUtNYkJAURj2lG5cHVdre7gOHm2o87FA==
X-Received: by 2002:a05:7300:d516:b0:385:2ea8:aac7 with SMTP id
 5a478bee46e88-38742dd6f90mr14928980eec.23.1796545918659;
        Sun, 06 Dec 2026 00:31:58 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875226fa94sm26304932eec.29.2026.12.06.00.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:31:58 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v2 2/2] drm/nouveau/dispnv50: read back hardware mode timings
 on probe
Date: Sun,  6 Dec 2026 05:31:34 -0300
Message-ID: <20261206083134.6503-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
References: <20261205172532.6461-1-muniquefeitoz4@gmail.com>
 <20261206083134.6503-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: N4JI6DJIXVIGQAL5LD3WDGUVYCUUWHFX
X-Message-ID-Hash: N4JI6DJIXVIGQAL5LD3WDGUVYCUUWHFX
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/N4JI6DJIXVIGQAL5LD3WDGUVYCUUWHFX/>
Archived-At: 
 <https://lore.freedesktop.org/20261206083134.6503-3-muniquefeitoz4@gmail.com/>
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
initialize timestamping constants, and enable vblank state.

This prevents non-modeset atomic commits (such as
drm_mode_gamma_set_ioctl() from plymouthd) before the first modeset
from seeing adjusted_mode.crtc_clock == 0 and triggering dotclock = 0
errors, drm_vblank.c warnings, and vblank refcount mismatches.

Tested on NVIDIA GF108 (Fermi, dispnv50).

Fixes: 1b477f42285e ("drm/nouveau/kms: Add INHERIT ioctl to nvkm/nvif for reading IOR state")
Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/disp.c | 45 +++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index e91130f93db670..671a77166abdd5 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
@@ -2685,6 +2685,50 @@ nv50_display_fini(struct drm_device *dev, bool runtime, bool suspend)
 		cancel_work_sync(&drm->hpd_work);
 }
 
+static void
+nv50_head_read_hw_mode(struct drm_crtc *crtc, struct nv50_head_atom *armh)
+{
+	struct drm_display_mode *mode = &armh->state.mode;
+	struct nvif_head_state hw;
+	u16 hsync_start, hsync_end, vsync_start, vsync_end;
+	int ret;
+
+	ret = nvif_head_state(&nv50_head(crtc)->base.head, &hw);
+	if (ret)
+		return;
+
+	if (!hw.htotal || !hw.vtotal || !hw.hz ||
+	    hw.hblanks <= hw.hblanke || hw.vblanks <= hw.vblanke ||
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
+	mode->hdisplay = hw.hblanks - hw.hblanke;
+	mode->hsync_start = hsync_start;
+	mode->hsync_end = hsync_end;
+	mode->htotal = hw.htotal;
+
+	mode->vdisplay = hw.vblanks - hw.vblanke;
+	mode->vsync_start = vsync_start;
+	mode->vsync_end = vsync_end;
+	mode->vtotal = hw.vtotal;
+
+	mode->clock = DIV_ROUND_CLOSEST(hw.hz, 1000);
+	mode->type = DRM_MODE_TYPE_DRIVER;
+	drm_mode_set_name(mode);
+	drm_mode_set_crtcinfo(mode, CRTC_INTERLACE_HALVE_V | CRTC_STEREO_DOUBLE);
+	drm_mode_copy(&armh->state.adjusted_mode, mode);
+	drm_calc_timestamping_constants(crtc, &armh->state.adjusted_mode);
+	drm_crtc_vblank_on(crtc);
+}
+
 static inline void
 nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 			      struct nouveau_encoder *outp)
@@ -2751,6 +2795,7 @@ nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 	armh->state.connector_mask = drm_connector_mask(conn);
 	armh->state.active = true;
 	armh->state.enable = true;
+	nv50_head_read_hw_mode(crtc, armh);
 	pm_runtime_get_noresume(dev->dev);
 
 	outp->crtc = crtc;
-- 
2.56.1

