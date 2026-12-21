Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2019606A31A
	for <nouveau@archiver.kernel.org>; Tue, 22 Dec 2026 15:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nV+EDipW
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id CD76010FB64;
	Tue, 22 Dec 2026 15:56:15 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id CEA28413EA;
	Tue, 22 Dec 2026 15:55:33 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797954933;
 b=ph20XKGNmdAfaet4LvFRYc8bu4b0k8ozWnkR4aNeS68+XTcYyQLw7tJLfaB6MiyQ2NK2e
 S7x9h1hNdedSx9DWyLWnL6Xgl0WO2Y/361PHlA52aZl8SMAxlgOcOp5Z6E/rPNZw8IzZFjr
 VLqiV1+cpxyH09tIA9PVPNt6yBKkar5eg22HYr3q8s2AGKU+5uqh0yvNAyoqJX4N9sNDPo+
 YqqY229XylAHh7LjWl87CVTOpG/Pcc1Mh7hksFxaaT1qm3+0zOl3b9Pm2cTwXR+gVxzfRJ4
 ZIivuXhjszlL1moTxgUdxFPz1YHaQt1Lq1PjObAEo/p4FAq1xO2awHjRYY5A==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797954933; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=qWidOXj6UlqaZKL9pS4hhKH+alpDOex6Kp164Y2MBFs=;
 b=RupdVj1T8bnFFoweYIongeP3DvxsAomNgQ1fna+iTlrmjcmMHF/zxyuTJ26H2sgI+YNfQ
 stFfEi4hpPoYE2j7+/87Y2YewFzqrvWRhHgn5ZYKr1yZfq/RW+itKWiOB9XT2VvX2m9WjBT
 THEzqv2ClXxDOPT0rcgLUfbds669P2TnAN/yi+vwwvqkeFkU6/x3f3mIBVMv9VzP47uKZXm
 Mnaw7+CX/wlzpKSM1aLl8IHxfUfplmmuFEQNLdPQapNkHOh2xb7GY1yZ/WDkVoS94vZYiq9
 SvNw285O2LOvJvcg+X1EutpTzu5/0VBTM/L3k4k9X2mZVG9PQ2zzh/AT503g==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 52F7F40348
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:37 +0000 (UTC)
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com
 [209.85.218.53])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 47CBE10E3E7
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:32 +0000 (UTC)
Received: by mail-ej1-f53.google.com with SMTP id
 a640c23a62f3a-c56c8410f28so65526966b.0
        for <nouveau@lists.freedesktop.org>;
 Mon, 21 Dec 2026 15:52:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897151; cv=none;
        d=google.com; s=arc-20260327;
        b=eB/sa9WqeLEItXM8cNveRr5mUhW2GrD+eRBjeGleADN2KCAOdS8GTbEnVqQxGw4rbZ
         kNrGFE4CXoUPoOelvfNa9/YGC+oe77QPJskiV88yHaKMibM3K1rhRmt3ReeHVRpphKZo
         V1JWFDYEzIJi1XiIjYTTFHcKKBhVzcAjgfFDi0IeEkfUkwrD8d+jDLVqSFulYaOb50k5
         PTuP84PyTynp3G9Kr0yWp4dtaP46CEevjD4ADA+DgpauawzLAVa6NQ0QtRQvGRGfTHim
         hEhczGzfX+yi7ksw/mJ0JgG+F0XxQcF4JZIqDkI4nk0MSXuCC+9Qm+jHj7jV13J5aoeK
         6tfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qWidOXj6UlqaZKL9pS4hhKH+alpDOex6Kp164Y2MBFs=;
        fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
        b=bzC+tkcPmttemtcKb/wtjW+nzG3+APxHW5is55qa7t7rcbf09OyXer1Nz/Lbj09eqc
         S4MO5kQv+mSfTFVOvzua6mDwSTb286WcGI8rxE+lVaI8XjOT1PHH2EvpqWMjklMXLtQP
         Ui+HSEtH3Aq0IbqJUlWtFSYEQxntr4FKmBwRllRZcJ8FHNKHWbuKAx48DDGHWKPQ6oa1
         zmOaaH47CIdlGoqyYQNoxzGJ8Y53RIgjmiY7BqcUmLi2s9b5KKTXMBJ4BKmSTdntwm/d
         B+1d/TRQEUNSkjiYKG1IarBRrWTjRhRY5Za2SsSF5gbYH5WAZ5YZa3SVdm/dlCTIQ1HJ
         K3bA==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897151; x=1798501951;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qWidOXj6UlqaZKL9pS4hhKH+alpDOex6Kp164Y2MBFs=;
        b=nV+EDipW9GmKG2ZqD6QuEmi6aubNDOJcUcPa7Bfv3BpYVr6CsWvfyhqy+60VSviVUs
         fWmEIPpbgrpzxGEfMXZ09RarmqQ1mwzRjK+AHSXifiZWUwq7cq1o2rmHC3k8uMiwTXIQ
         0Yd9MOmHJ10v5kmFHlV5bLkHIst7VuCKmBaZZMz5OXwV76MT7PKcxdA1b1uazJxvET2w
         6AXJHf/VfZM7cbif4rYdn52PYxhOCLjmoI1tBvphVkuppsyIpH+3a10OhniCRuk9tbtj
         mgOsTVoWDbc3/ohxBMOni4oUk1zX91oV1tC1t6WOLPNZOnqv+hDSYJd9Ch5SIfD/zra2
         1SzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897151; x=1798501951;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qWidOXj6UlqaZKL9pS4hhKH+alpDOex6Kp164Y2MBFs=;
        b=tfDNb9Aysr+Teo7b/AtTM5s0aqkClgDshY3ElhmUdzWUb81mnlMBk2LU7diZifw3P2
         g373x/dkSQGTsPXOoruI0dFbtjWbltptykNaR6CnAiqDksIyBy7nuswSMd7md+s7sXyb
         DwyezlqHU+vb0XbIZSRlrjncquwZi5h4CQQoXoHHa4ZR6UeZRSrx8aXOLlBxALe7HmKg
         cT4oTcikp0n8CVizS+LFd29VkKV15dEhxHiMhIcvBQ88Ksg1CIuR+73v9SWttyKDwxas
         ++fCifENENolZ85Npz+9iieLldZv+k92A9fo2TXnM7lk9NXWuPjy0GKCvuIsxbR0pzbi
         dr+w==
X-Gm-Message-State: AB4q+uEitwPeCd5fi1PdGtRkZ9L/TqikLRXmMV4ESAZR+OqapN7Wwdyy
	Ti8496ddyvmZvITpMAcYhqX+UvAD7ENCc/mGizpxJ148ogKtit1N37L3RxOZrB1YlFlxpRN+WwU
	BawWkOD4TOhqX5U+zBWNfEYiJprwtjJzvww==
X-Gm-Gg: AZFdTZemhpmKWPCW+bVN9aOEVp3JIxIcBA6KCi8tO2dqQ7yzMaBk7dkFQeYdMH2ILxl
	+hu+IZAJr1ouYPACSemN5LOwxPu1gYlVR3uIkH5p2+At82nzp68tO9NvJAfmybiFZbjMDwLKpcm
	vHttqNCQzsNEb+c2JzzLACnU42cIN+Cuj+5NWOUPrIn6O0fgnZ8pbJJQyiSxxWlUn2DShC34Oy1
	lVlWypgdrzUMCuGIVErlNgaap2iV6yj/N5SuhKEukgbKbq05GjgwVdMLsL41SUgEizZDNR86fL7
	U4GmFTjp3aSDYr8BrNfQriiS+UdQP7RftG5XWUKMDqh6IZqzPfsNUBlXum4tgPZRHrTrtKm7i1M
	SY3l4p3RpZBRAyhyOkc48teGB/82iv2Cz4BTfYLayPyVCYZY3vPgKCFkDAnJYJ3EqcJn9olhmOU
	yi7N4T
X-Received: by 2002:a17:906:630c:b0:c59:a638:775b with SMTP id
 a640c23a62f3a-c59e126d839mr90325666b.8.1797897150566; Mon, 21 Dec 2026
 15:52:30 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 15:52:29 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:52:29 -0800
X-Gm-Features: Aa3M54p101f9g4aA_JIn2u61lPWRyCgvHMlFyEd9RJyvH2Ux-VLQmz00aPKSOgA
Message-ID: 
 <CAG_2M58H1gigS19FaVGepLFrMsNRa6y4nHBzCfNgZEB2nNkXGg@mail.gmail.com>
Subject: [RFC PATCH 13/13] drm/nouveau: flush and invalidate GK107 L2 after
 VRAM restoration
To: nouveau@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-MailFrom: john3909@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: QPAI726RPYP5KVJDVIJIEHCXPJGIAW3P
X-Message-ID-Hash: QPAI726RPYP5KVJDVIJIEHCXPJGIAW3P
X-Mailman-Approved-At: Tue, 22 Dec 2026 15:55:29 +0000
CC: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/QPAI726RPYP5KVJDVIJIEHCXPJGIAW3P/>
Archived-At: 
 <https://lore.freedesktop.org/CAG_2M58H1gigS19FaVGepLFrMsNRa6y4nHBzCfNgZEB2nNkXGg@mail.gmail.com/>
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

Drain kernel channels, flush BAR writes and synchronize the L2 cache
after VRAM migration. Flush dirty contents before invalidation and
queue the global translation invalidation. On the tested
MacBookPro10,1, the cumulative series including this change produced
two consecutive clear suspend-to-idle resumes.

Signed-off-by: John Syne <john3909@gmail.com>
---
 .../gpu/drm/nouveau/include/nvkm/subdev/ltc.h |  1 +
 drivers/gpu/drm/nouveau/nouveau_drm.c         | 13 +++++-
 .../gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c   | 41 ++++++++++++++-----
 3 files changed, 44 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/ltc.h
b/drivers/gpu/drm/nouveau/include/nvkm/subdev/ltc.h
index 370672f..3b6969e 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/ltc.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/ltc.h
@@ -37,6 +37,7 @@ int nvkm_ltc_zbc_stencil_get(struct nvkm_ltc *, int
index, const u32);

 void nvkm_ltc_invalidate(struct nvkm_ltc *);
 void nvkm_ltc_flush(struct nvkm_ltc *);
+void gf100_ltc_resume_sync(struct nvkm_ltc *);

 int gf100_ltc_new(struct nvkm_device *, enum nvkm_subdev_type, int
inst, struct nvkm_ltc **);
 int gk104_ltc_new(struct nvkm_device *, enum nvkm_subdev_type, int
inst, struct nvkm_ltc **);
diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c
b/drivers/gpu/drm/nouveau/nouveau_drm.c
index f8f9b83..2c58019 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -1118,12 +1118,23 @@ nouveau_pmops_resume(struct device *dev)
 	if (!ret) {
 		nouveau_bo_suspend_vram_restore(drm);
 		if (drm->nvkm->chipset == 0xe7) {
-			int invalidate;
+			int idle, invalidate;
+
+			/* Serialize with kernel buffer copies and drain both kernel channels. */
+			mutex_lock(&drm->client.mutex);
+			idle = nouveau_channel_idle(drm->cechan);
+			if (!idle)
+				idle = nouveau_channel_idle(drm->channel);

 			/* Commit the final page-table writes before invalidating stale
translations. */
 			wmb();
 			nvkm_bar_flush(drm->nvkm->bar);
+			if (idle)
+				NV_ERROR(drm, "GK107 resume final L2 synchronization skipped:
channel idle failed: %d\n", idle);
+			else if (drm->nvkm->ltc)
+				gf100_ltc_resume_sync(drm->nvkm->ltc);
 			invalidate = gf100_mmu_invalidate_all(drm->nvkm->mmu);
+			mutex_unlock(&drm->client.mutex);
 			if (invalidate)
 				NV_ERROR(drm, "GK107 resume MMU invalidate failed: %d\n", invalidate);
 			else
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c
b/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c
index c824fb3..5a76c50 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c
@@ -122,14 +122,19 @@ gf100_ltc_intr(struct nvkm_ltc *ltc)
 	}
 }

-void
-gf100_ltc_invalidate(struct nvkm_ltc *ltc)
+static s64
+gf100_ltc_cache_op(struct nvkm_ltc *ltc, u32 reg)
 {
 	struct nvkm_device *device = ltc->subdev.device;
-	s64 taken;

-	nvkm_wr32(device, 0x70004, 0x00000001);
-	taken = nvkm_wait_msec(device, 2000, 0x70004, 0x00000003, 0x00000000);
+	nvkm_wr32(device, reg, 0x00000001);
+	return nvkm_wait_msec(device, 2000, reg, 0x00000003, 0x00000000);
+}
+
+void
+gf100_ltc_invalidate(struct nvkm_ltc *ltc)
+{
+	s64 taken = gf100_ltc_cache_op(ltc, 0x70004);

 	if (ltc->resume_invalidate) {
 		if (taken < 0)
@@ -144,16 +149,32 @@ gf100_ltc_invalidate(struct nvkm_ltc *ltc)
 void
 gf100_ltc_flush(struct nvkm_ltc *ltc)
 {
-	struct nvkm_device *device = ltc->subdev.device;
-	s64 taken;
-
-	nvkm_wr32(device, 0x70010, 0x00000001);
-	taken = nvkm_wait_msec(device, 2000, 0x70010, 0x00000003, 0x00000000);
+	s64 taken = gf100_ltc_cache_op(ltc, 0x70010);

 	if (taken > 0)
 		nvkm_debug(&ltc->subdev, "LTC flush took %lld ns\n", taken);
 }

+void
+gf100_ltc_resume_sync(struct nvkm_ltc *ltc)
+{
+	s64 taken;
+
+	/* Preserve anything written by VRAM restoration before dropping
cache lines. */
+	taken = gf100_ltc_cache_op(ltc, 0x70010);
+	if (taken < 0) {
+		nvkm_error(&ltc->subdev, "GK107 resume final L2 flush failed: %lld;
invalidate skipped\n", taken);
+		return;
+	}
+	nvkm_info(&ltc->subdev, "GK107 resume final L2 flush completed in
%lld ns\n", taken);
+
+	taken = gf100_ltc_cache_op(ltc, 0x70004);
+	if (taken < 0)
+		nvkm_error(&ltc->subdev, "GK107 resume final L2 invalidate failed:
%lld\n", taken);
+	else
+		nvkm_info(&ltc->subdev, "GK107 resume final L2 invalidate completed
in %lld ns\n", taken);
+}
+
 /* TODO: Figure out tag memory details and drop the over-cautious allocation.
  */
 int
-- 
2.55.0
