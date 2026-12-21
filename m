Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C707606A31A
	for <nouveau@archiver.kernel.org>; Tue, 22 Dec 2026 15:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QySDuE9r
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E9BF210FB91;
	Tue, 22 Dec 2026 15:56:05 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id D02244121D;
	Tue, 22 Dec 2026 15:55:31 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797954931;
 b=BgKbENjOA09sd4S5oyjnJkX9olXkQQTH3xv9y33FAdMG81ozLeK6EzxNL4IWiNSAM0oRX
 9lqu6jyLp0Dy8vTR7YJeF5ICWDNste1j4k7mj/00tqTo2BCBrlmeEAuUx1anJ74Tbw+w+Ic
 vASVXh9sQ2J8Aw4FlE5151oqgdQJK65MEUUAxEDCYC66RlrykfLVLDHK7itsJHncXY0LmwN
 m+GwKMRqAn7lOWf3w4mWKA1W8HWBfRWk7f8ajM03zIs7ccq8j+wlRlKvgnW2CJqKEwQTb00
 lV2p6QJyNMobaczS4NCYoZzOupgQ8WhmjHDKjvM9uE0UwcqLI0vq03TtKmNQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797954931; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=JM4vasiPCPdpzDIiElO6lNoBtGGBCPDYFOnQpfFgIVM=;
 b=bCH/cDanuNzN5hkM1sQqwQ62iFaI/pcwQO7naJ7RKmCCvYee50SZnI+Dovgq2MHk5c3kb
 SaYtx9XhExmqA3q4Z0ZhydCQEDe6taOGiRRAVnKNww/92FoCshHN+zjQK08PXp4yPG8VpWa
 f76fWBxjCfdN68FZltI+0tOeiww+lzNOe3VutgxrlukgJn+157+z245NFbl3j5StEZMFD6+
 pnt9dvE4PNQvIWallzxS4bnfAIK8dqrw6KuYZidiwlp+ivyGANl6ZzIoINJjGTZ/n3Sd1Ck
 5LxvatrUWPziM12jEHW6VaDvtVu0pwqnJGyMxmTg0zGsvOBmGOmVLcB66xKQ==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 8DF4F40348
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:33 +0000 (UTC)
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com
 [209.85.208.49])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 85AA110EC3F
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:28 +0000 (UTC)
Received: by mail-ed1-f49.google.com with SMTP id
 4fb4d7f45d1cf-6c8e6b96538so198891a12.2
        for <nouveau@lists.freedesktop.org>;
 Mon, 21 Dec 2026 15:52:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897147; cv=none;
        d=google.com; s=arc-20260327;
        b=mDskWL5uj4cUtNqPArcNUCPJtcUGMQQoOrW2xNzK99GDfoXT2FB5Fz1L414AGgbRtn
         JhRuc74fYY3yh9+fgC1/9tp7EwG+m8PrrV3D4BPUme04/YrN6gscm0Umb66Msv7tH539
         zo/dcXZ8e9rSOP8Qe16sl7mo6sVjw3ZCPs4I9I1fNMhSH3Sdo2tJZXnsNP+8+uZGf7yh
         MXqrcGs9jQaDDuxdqX6EFqiBgqkWiwUiRS+l6kg+CGw4yK4TdiceUBVF2ErcRqm5C27E
         QyO5bV8CBulFEOezCychzH+6jhm+yNN0C5M8+ljF2WwDYKnav5TVaSoEFPDzW5yBnbJY
         tu/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=JM4vasiPCPdpzDIiElO6lNoBtGGBCPDYFOnQpfFgIVM=;
        fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
        b=HeC6q45VpatV9Q6g3cKQ5W8Zig1AUBrn2z9/S4kNrDYpKmQbJc9v0nI+V6NuOiNOGx
         zN026QWYOGxYu+ON+qYHVA3wHm4d6VyYJktyFpNIw/Zg7l5azNbzfVqZaZyPFGyzYJoo
         kwgpPJCtV8WCMBILYCDem2U89WtPVCa8Wnk1rotNfLqJKH89B/MODtXdgh3LO9C1iFWA
         oM+2SPicQ+jwCDgfaacagq1LyfdqZvOcG1osa7341aEW3RDfXce8zTm6W6Bl73bUskQ7
         wErW1HW7dARUH5sYl4ugO6f8YmSsuCGnFO50rCodVj0GLYnroNJolKFiSMC995YOCQou
         ej/g==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897147; x=1798501947;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JM4vasiPCPdpzDIiElO6lNoBtGGBCPDYFOnQpfFgIVM=;
        b=QySDuE9roI6iEoy6rELGpmjkMkut5THJII2dhdxuz/eHzOBH63vtUNPmwiY9nDjwBz
         n29J4UI+rSSC2VdQ4LfSrX7rnYPKSqQVrbIvV590sFq5kvgLCf6dt7oUvmTNCPchKFjE
         GHs0Tb+VyDWKCK0kk4mF1eYukGqOu+8eH2CL4qol0glSQlP3iBmf9wHMbuYkE6dmRntJ
         OLycOKR2HsTbLxWWi5UdZ3kYTq1HOqZFlmmVpETRF/oXV6FeiUoULTRV0TwzpZe1qRTI
         15Q+XVWovkh3jlF6f4k28rXLGnKBanNg8krw5O720uiLKWZGgHFdNoI1XJbr615KyPyo
         U1Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897147; x=1798501947;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JM4vasiPCPdpzDIiElO6lNoBtGGBCPDYFOnQpfFgIVM=;
        b=wPKQ9gdA5quly+JAHZkrOvGoFzzWA2+GbNjrWdcYid35wDEQOai5hiKRai0BqHrMN+
         2eftDN25lkEmwTFfcsHD83ACgoFQ/SuuEJ6mtZmo3pgiMEKPtLlYo5PLmzuJgSJ5gO6i
         qOzQq0U7qg0IXdo/83snDH9SpPnY9dnDlYYHAVxltuQuTy43Iw/vADkqp266BVRrHHyg
         2bQ7ciOe2Hpgh9x5jPBVz/+ONhH8Rh7wxvOsJtX4O9QtXhtLepWsleybpK0MHmlpmFpA
         XE34m3P0rhVnOEFHKq76rcPlQfomMFhWCjGkzf0AiHlUASbMdMVNTBDuH60IO5aX0C/e
         nSBw==
X-Gm-Message-State: AB4q+uHCMquLcH8OSgqq2n5QP/ZqSgPE7M0hMZZdZQ++ThfxF4Vp8RRk
	WtZ9T0mGRVmMr1ZbUQq/MYxX1WJ2QUJw+OJDJtKKcPxSmeMtjoXT1ONjRMX1ErQGEjaFixm7nHB
	vNvjlM1j48YuKmsFSRMVQ9w3Gwjow6hU24A==
X-Gm-Gg: AZFdTZedlWgsxgWU9XTAuBQq2FDteKGMnBZsS1pscpFKNPOD+VE46tHliCkOoWEp2yT
	w01iGSacEGB/xLZa9T6+a4lJcZEyRt6q0LKFM0jXnQiCb/r1kA30VkIdRJHfSXe9Wm6eMbeeDfY
	A8CDwKvtcfxyvLjWLNzZ0CAt2deq6fwhNH9Chj0GlSHdbRmblJ1Iq+qwsC/kje1c/XXQZBQ7vvU
	4/J08QfPfiIPJNX8hXtFSDTdOxuoeSLK7wE9RLuP2Bj/lf88aa6B9QLsGEYRngXjZlqfEcUfJT1
	r7tEVmZVuThqJGMrizcP5LFOqGksmU9OEKzUNxvsjqPB8f4Jcj5HvcHCxNzS4W6A2uTmo8UPeVh
	N+rXTWdClg5r+8ml7k5OhAuDDHzf+lA9tsX3aHxGCKBphqQvMtuX5Jd5hHIQ=
X-Received: by 2002:a05:6402:909:b0:6c4:faf0:111c with SMTP id
 4fb4d7f45d1cf-6d2ff9c74demr112574a12.25.1797897146759; Mon, 21 Dec 2026
 15:52:26 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 15:52:25 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:52:25 -0800
X-Gm-Features: Aa3M54pWdNJVr6kPkL6My-1hGMbffHzCrXxxAMRdU2O7bqwtq7yPdE2vDdBv_6w
Message-ID: 
 <CAG_2M58rMhHZRg3Jf1Bt=cib_N4C6NXZEb1yhJJZpY1O60M6uQ@mail.gmail.com>
Subject: [RFC PATCH 11/13] drm/nouveau/mmu: invalidate all GK107 GPU
 translations after resume
To: nouveau@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-MailFrom: john3909@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: YVFXIPSN343QE5MZW5OEZ7HRDPCKCWJX
X-Message-ID-Hash: YVFXIPSN343QE5MZW5OEZ7HRDPCKCWJX
X-Mailman-Approved-At: Tue, 22 Dec 2026 15:55:29 +0000
CC: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/YVFXIPSN343QE5MZW5OEZ7HRDPCKCWJX/>
Archived-At: 
 <https://lore.freedesktop.org/CAG_2M58rMhHZRg3Jf1Bt=cib_N4C6NXZEb1yhJJZpY1O60M6uQ@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Queue a global page-directory invalidation after VRAM restoration and
pending mapping writes on GK107.

Signed-off-by: John Syne <john3909@gmail.com>
---
 .../gpu/drm/nouveau/include/nvkm/subdev/mmu.h |  1 +
 drivers/gpu/drm/nouveau/nouveau_drm.c         | 19 ++++++++++++++++--
 .../drm/nouveau/nvkm/subdev/mmu/vmmgf100.c    | 20 +++++++++++++++++++
 3 files changed, 38 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/mmu.h
b/drivers/gpu/drm/nouveau/include/nvkm/subdev/mmu.h
index abcb0db..06c4678 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/mmu.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/mmu.h
@@ -157,6 +157,7 @@ int nv44_mmu_new(struct nvkm_device *, enum
nvkm_subdev_type, int inst, struct n
 int nv50_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int
inst, struct nvkm_mmu **);
 int g84_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int
inst, struct nvkm_mmu **);
 int mcp77_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int
inst, struct nvkm_mmu **);
+int gf100_mmu_invalidate_all(struct nvkm_mmu *);
 int gf100_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int
inst, struct nvkm_mmu **);
 int gk104_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int
inst, struct nvkm_mmu **);
 int gk20a_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int
inst, struct nvkm_mmu **);
diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c
b/drivers/gpu/drm/nouveau/nouveau_drm.c
index 0796648..595e826 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -43,6 +43,8 @@
 #include <core/option.h>
 #include <core/pci.h>
 #include <core/tegra.h>
+#include <subdev/bar.h>
+#include <subdev/mmu.h>

 #include <nvif/driver.h>
 #include <nvif/fifo.h>
@@ -1104,10 +1106,23 @@ nouveau_pmops_resume(struct device *dev)
 	pci_set_master(pdev);

 	ret = nouveau_do_resume(drm, false);
-	if (!ret)
+	if (!ret) {
 		nouveau_bo_suspend_vram_restore(drm);
-	else
+		if (drm->nvkm->chipset == 0xe7) {
+			int invalidate;
+
+			/* Commit the final page-table writes before invalidating stale
translations. */
+			wmb();
+			nvkm_bar_flush(drm->nvkm->bar);
+			invalidate = gf100_mmu_invalidate_all(drm->nvkm->mmu);
+			if (invalidate)
+				NV_ERROR(drm, "GK107 resume MMU invalidate failed: %d\n", invalidate);
+			else
+				NV_INFO(drm, "GK107 resume MMU invalidate queued for all page
directories\n");
+		}
+	} else {
 		nouveau_bo_suspend_vram_discard(drm);
+	}

 	/* Monitors may have been connected / disconnected during suspend */
 	nouveau_display_hpd_resume(drm);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmgf100.c
b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmgf100.c
index 5e857c0..86f3a32 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmgf100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmgf100.c
@@ -224,6 +224,26 @@ gf100_vmm_invalidate(struct nvkm_vmm *vmm, u32 type)
 	mutex_unlock(&vmm->mmu->mutex);
 }

+int
+gf100_mmu_invalidate_all(struct nvkm_mmu *mmu)
+{
+	struct nvkm_device *device = mmu->subdev.device;
+	s64 taken;
+
+	mutex_lock(&mmu->mutex);
+	taken = nvkm_msec(device, 2000,
+		if (nvkm_rd32(device, 0x100c80) & 0x00ff0000)
+			break;
+	);
+	if (taken >= 0) {
+		/* Invalidate all pages of all page directories, including the hub
and GPCs. */
+		nvkm_wr32(device, 0x100cbc, 0x80000003);
+		taken = nvkm_wait_msec(device, 2000, 0x100c80, 0x00008000, 0x00008000);
+	}
+	mutex_unlock(&mmu->mutex);
+	return taken < 0 ? (int)taken : 0;
+}
+
 void
 gf100_vmm_flush(struct nvkm_vmm *vmm, int depth)
 {
-- 
2.55.0
