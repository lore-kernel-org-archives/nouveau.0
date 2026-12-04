Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15498606A32C
	for <nouveau@archiver.kernel.org>; Fri,  4 Dec 2026 11:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAaFWg+5
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9C6CF112F08;
	Fri,  4 Dec 2026 11:34:25 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 816D14049D;
	Fri, 04 Dec 2026 11:34:20 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796384060;
 b=F/rwqhl7b13dMvYcFGB40u6TwicbU5hGjo+NbjGU4W4E+6pcOLwzrvi2FpoFE8Kszbxv2
 AD70CHCvAX+ocHYeiV7e9t/D6g5cfdkUo9So/WAUr2M6a2cp5X9AqDmJMexAbA1BGYFfRYt
 yRuizOR/PLRHyNTbOTeUwmyiLgbJwgRp924xfVhi2z3x093vIp9mMA5y8rDRRG0T5Bm/I94
 bEpNxELCqe2sKbC174Ipn/EMUNtK/NzdJZ2OwbiTCPcwjycOzZvTJIscAJqCDLAlT70lvR4
 0MsDiik/gMsTAynYRquS8XfwWo4ltGIF6+FQB2UdPfSdlOgX+1ATIRdFM1/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796384060; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=+7glOZ0zLYIMnCZAObc0ag89dZNgFfouVZnezYuJbEQ=;
 b=gDBHLvdWLxuSimBBoOCQg4fuwz3cYav5Eej/ybJOt6AL859zAgsSmUatGSfDPfe6BxKgN
 0Z2UYuZ6Zd01Q0sApxKiofqnAWLOQG1fuQ2zwPCvjTJ+DDgbNKtKpcmgBQ/q3Q97kLmSpOv
 T5knbALDBr3euES9OTCzV/iB+De4BKvoakyoMJQjYm9cQof/QXrBTnmIrTlnIo4Eh5J6Ccb
 deW/6nORGwG+0xmQ3bNxpsozhEmtHLpYTsp8PaGCZdWXjpjc1LwahA42nLX960SKZFebB6k
 IMUM04/13KvJ/SFXN7SkqlXDPwtkKlLew/b5DHw1dxX104DAsIZuGmAp0GWQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 63138403A3
	for <nouveau@lists.freedesktop.org>; Fri, 04 Dec 2026 11:34:17 +0000 (UTC)
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com
 [74.125.231.130])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4FA5C10E1DB
	for <nouveau@lists.freedesktop.org>; Fri,  4 Dec 2026 11:34:12 +0000 (UTC)
Received: by mail-oo2-f2.google.com with SMTP id
 46e09a7af769-862a00144f1so275175a34.0
        for <nouveau@lists.freedesktop.org>;
 Fri, 04 Dec 2026 03:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796384051; x=1796988851;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+7glOZ0zLYIMnCZAObc0ag89dZNgFfouVZnezYuJbEQ=;
        b=GAaFWg+5I6vhXnw5t0eDTQAeo/wzzECZxZ2GDdiUwU1kdfsOZ3cL8vvV3zE8zZ7a/X
         npCVp4NeraM2Y6FWEqHJqaUAGWKJH/Pm5wSs2h2qda/rk4fOzEDQCR/1RqRkBTVPtQCZ
         wiTy3F53x/gZDInvE34pgfc194bhvAlnJOnePvnL4q4lBI25Hc6lp0aedB60jEgfo/6c
         N/cp0GprXAH2x8iO+NIhuKXGSE9rrieMhgro7hTrn95T3c+1TnNIoVo1gWdA+XGv0J7n
         sjEjBEUUxVWbn3NpuCsLaSgdKN33PjySBCkCzfY1MlMaOmQqpYPs/Z+s9IqIVGq2lpOu
         P6zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384051; x=1796988851;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+7glOZ0zLYIMnCZAObc0ag89dZNgFfouVZnezYuJbEQ=;
        b=FfG3Boyye7zP0a5BvPJqzfzsJigkedQY5eJbIi9AGxMAfFpX0gVC4PLGMsPnerTZYa
         VXDAMdRn17ChtQXmP00sisn2piPMeVP882GT05Gu7Z+jFdqxCv7TIRoEWWuDedkVnIVQ
         NrUbUl0EXXWHWkyq95GJL8Az726vRk3hXPc3FWJ4eX/NvMR4fNVfyH88RTHiOsotqwkh
         wj3NHRdm14Duml1Y7gpcDAV4eFibGtGdJBIsJbx0hyhDTImyfM0t3N3dlfT7qdrl99D6
         Ua0sBe9wxUaLn6UG6MqP9FGcM7jIqwKz6fEj0a0A2ROSOodEsbLvcie3vQrG3nU9+wwP
         /BMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHV922yZeK/AfCJZVzyP1qCgjY5yf1WGMeMQ6EeDPjLf8K0MAF3Xg3Jf2lhBRWNS82+3ezySl5B@lists.freedesktop.org
X-Gm-Message-State: APuU4Z87fDmgmtzqc6dRbQJzUmj/5PksJfH1C3lrQw+fmkc3b/sPKXLZ
	/gxKCHXkSpFThpARMTdmhqRT79F1GjVwiMEvUvEYOtoWMgyn4YE7/d6s
X-Gm-Gg: AZFdTZedJafgrA4Gvu+j2z4nmCvhxHWdIrAlkPkgiMLP6NyCRzGyGY5FWaF1TWSdHc0
	V2efzXn7xSOkQlGoUNsM+Y3Opx8M741fUyh82Uv3Q/DD/92UtOWbN5APrYl02JdmmzaUVLmMI/3
	edMmQRwwWv4slTlR8NbVkNQjvh3uCn2rPXCnNLCufteOb0pGcObVPz5BT6zC8lcfAK22NaKo3ua
	Xx9W32QlB8deERPST8h10XYv+IOW5fRn/rcBvjZTrkqz1x+Cfsm4UBr/mGkXdkDkD21fD/C9eb3
	/nXUWuY/kF/GV8V4c4xqyZCNf4E5JbyLn4S/lhp63zqsPRZ9AdLNh9N74Pbz1MfKGz7Z7YT+tk6
	R5l/lMlJ017bqhw3RogUMhmzUHFBkuhY5FLHQLX5wuOalgL/Z6AnmV2xeToluqjAmOdezGfGgdk
	MopeU58F36A0eRqhWT3w7kR0hwvF3+qxXnLLy+208gDr8PIH8SZnw4azPYCdVoK9I8wJ0WIYOIJ
	fbLEgCWGTvVBM+isY5+ZJiVPnqsHLSJbq65R15ohl6P34B7JgGCnQjHNuADTDxhtFoJ7XhQfeW5
	9H7s+4zu6xt48jq9LJVe19hwM+I85akfqKB6hYQ3AUp7wg==
X-Received: by 2002:a05:6830:2303:b0:862:ca2e:91a6 with SMTP id
 46e09a7af769-863f89caf14mr1835596a34.19.1796384051076;
        Fri, 04 Dec 2026 03:34:11 -0800 (PST)
Received: from AERO17.orionisli.com ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f8312e24sm1928955a34.17.2026.12.04.03.34.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:34:10 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Lyude Paul <lyude@redhat.com>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Subject: [PATCH v2] drm/nouveau/intr: do not unmask hardware interrupts while
 unarmed
Date: Fri,  4 Dec 2026 19:33:58 +0800
Message-ID: <20261204113358.191974-1-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 673PSX6HZ2M3GCTFMUVM3ER75GOV7F3F
X-Message-ID-Hash: 673PSX6HZ2M3GCTFMUVM3ER75GOV7F3F
X-MailFrom: cyan2254650260@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/673PSX6HZ2M3GCTFMUVM3ER75GOV7F3F/>
Archived-At: 
 <https://lore.freedesktop.org/20261204113358.191974-1-cyan2254650260@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During device initialization in nvkm_device_init(), nvkm_intr_rearm()
iterates through legacy subdevices and calls nvkm_intr_subdev_add(),
which calls nvkm_inth_allow() -> nvkm_intr_allow_locked().

nvkm_intr_allow_locked() directly writes to the hardware interrupt
allow registers (e.g. PMC register 0x160 on GP100/GP10B) to unmask
the subdevice's interrupt in hardware, and nvkm_inth_allow() then
restores CPU interrupts via spin_unlock_irqrestore().

However, at this point, device->intr.armed is still false because arming
is performed only at the end of nvkm_intr_rearm(). On platforms where
the GPU interrupt is level-triggered and directly wired to an interrupt
controller (such as Tegra GP10B using GIC SPI 70), any pending interrupt
assertion immediately triggers the top-level interrupt handler
nvkm_intr().

In nvkm_intr(), because device->intr.armed is false, the handler bails
out early and returns IRQ_NONE without reading or clearing the interrupt:

    spin_lock(&device->intr.lock);
    if (!device->intr.armed)
        goto done_unlock;

Because the level-triggered line remains continuously asserted, this
causes an immediate interrupt storm, leading the kernel to disable
the IRQ line with "nobody cared":

    irq 142: nobody cared (try booting with the "irqpoll" option)
    handlers:
    [<...>] nvkm_intr [nouveau]
    Disabling IRQ #142

Fix this by only writing to the hardware allow/block registers in
nvkm_intr_allow_locked() and nvkm_intr_block_locked() when
device->intr.armed is true. While unarmed, only the software interest
mask (intr->mask) is updated, and nvkm_intr_rearm() will later program
and unmask the accumulated mask under spin_lock_irq() when arming the
device.

Fixes: 3ebd64aa3c4f ("drm/nouveau/intr: support multiple trees, and explicit interfaces")
Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
Changes in v2:
- Drop the nvkm_intr_unarm_locked() call from the !device->intr.armed
  path in nvkm_intr() to avoid BAR0 MMIO accesses while suspended in
  D3 and racing with nvkm_intr_dtor().
- Drop setting ret = IRQ_HANDLED in the unhandled-interrupt storm
  mitigation path so spurious IRQ detection still works on GPUs
  without intr->func->block (such as nv04_mc_intr).
- Add Fixes tag for commit 3ebd64aa3c4f.

 drivers/gpu/drm/nouveau/nvkm/core/intr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/core/intr.c b/drivers/gpu/drm/nouveau/nvkm/core/intr.c
index f31aca949e..ff9f1c36f1 100644
--- a/drivers/gpu/drm/nouveau/nvkm/core/intr.c
+++ b/drivers/gpu/drm/nouveau/nvkm/core/intr.c
@@ -91,7 +91,7 @@ static void
 nvkm_intr_allow_locked(struct nvkm_intr *intr, int leaf, u32 mask)
 {
 	intr->mask[leaf] |= mask;
-	if (intr->func->allow) {
+	if (intr->subdev->device->intr.armed && intr->func->allow) {
 		if (intr->func->reset)
 			intr->func->reset(intr, leaf, mask);
 		intr->func->allow(intr, leaf, mask);
@@ -120,7 +120,7 @@ static void
 nvkm_intr_block_locked(struct nvkm_intr *intr, int leaf, u32 mask)
 {
 	intr->mask[leaf] &= ~mask;
-	if (intr->func->block)
+	if (intr->subdev->device->intr.armed && intr->func->block)
 		intr->func->block(intr, leaf, mask);
 }
 
-- 
2.56.1
