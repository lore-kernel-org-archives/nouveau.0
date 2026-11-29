Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7381606A31C
	for <nouveau@archiver.kernel.org>; Sun, 29 Nov 2026 16:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTxZziOJ
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 96E3810EC19;
	Sun, 29 Nov 2026 16:49:16 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 8FBC940490;
	Sun, 29 Nov 2026 16:49:11 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1795970951;
 b=pUTxPmN3UwmghCdFho5qOsxT1269QMA81IcBuhR8d2XAMKQGdH1jm9XBTKfVIVKZ9DQXS
 wTkyLXXutqyZgZMg7qdtuvbVi1kcmIwaS+uUsrnULMQQKtXwzxI6TUOWmHlNpTHKHI4EpKa
 vbxmaH0lxkQsgOTIGT+ijkucuSxE1jRAfN2L6nxHZxyjb6f6i/uqQAK69ybp5CiGN7Ug6Td
 /qgphbLIANG4TlVBMDFLXgY4+Y8R+FHQ92AcSg+2vEhwE3AVpDOXJOtKUyxAPZ7zG4OhZKE
 W+u+cr4xG9+ksCOJ9dtSYYCy3UdHemnliG8grpWNnwq8mXLxaqwZ0BeQm8Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1795970951; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=IWCQefgF3C0dqW0GrC5nlMJQqORgP8aj0vRQq4BIZyo=;
 b=oNxgI7v4/Ble8OPuMM3uEzL1GfiAt3uxIx2xOcKuCGy7kRwteItshpVy0VSAn3GAsh/fG
 xeb1MwITAS+9Fk5gymELJHqYngWhvd9cxuGR/5WF1dPv33XQxxGHsDhWNnSpvygTUpHSrf7
 e3jkqyVp3nH2zBuTfJN498/bezRsTrRI+epU2Z8k2IJvOfoyqhAW5k6PP+dELD+W2q9fj6d
 mDlCdkmV8dlDD+3l6kigKuvhSvqq0FM1lqFQ9yIwgG6IKhW5I5N+aHj5LAE5xJgCmbBMOlL
 NoS73z5DbCVW8tI/iJvqBfpUCXZEckmXXx534i3F5rQj6AONPktBEvYNfgKw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 0ED7B4015C
	for <nouveau@lists.freedesktop.org>; Sun, 29 Nov 2026 05:30:26 +0000 (UTC)
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com
 [74.125.227.138])
	by gabe.freedesktop.org (Postfix) with ESMTPS id F335710E11F
	for <nouveau@lists.freedesktop.org>; Sun, 29 Nov 2026 05:30:20 +0000 (UTC)
Received: by mail-pj2-f10.google.com with SMTP id
 d9443c01a7336-2effa00323fso38019205ad.1
        for <nouveau@lists.freedesktop.org>;
 Sat, 28 Nov 2026 21:30:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795930220; x=1796535020;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWCQefgF3C0dqW0GrC5nlMJQqORgP8aj0vRQq4BIZyo=;
        b=DTxZziOJTmwS7OkxjCkEXEhwM1c9K8opp9WxlQyBBgQTNdpMWxLjCC7aQN/Am9UUh9
         4klOarQglgJzhue1uS+VXvJnnc4MTs26c7xtynNE/VPto12UZvFT+jNDcl4HmrwkrQQ5
         0ds/birjZsm+aDmlKP+7Jq87j9eW8GNr64CjVfnCP7f6L8ko8RMPVb9UlnFydk5FrzSR
         rrE82S8nw8AQJqcd/8KOnNxac9Vw9dlf3yE21BRu6s2iYzkzWAoLVNGnuBk3tPggD15L
         THOCVXaPEW0rxRQtrdpa+E1xWdSOhHop6j2ptTjgqgeMvt2i6XJR5Pm0Jgut36wFGvUa
         qXmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930220; x=1796535020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWCQefgF3C0dqW0GrC5nlMJQqORgP8aj0vRQq4BIZyo=;
        b=oACM71IzKh6ihm9W+g8MVRHEoHKj66Tu2UpxD1L6oxaJqzCdwontSSBRvr7JxuWQDV
         egs6dGO6/fiGJoB5m/1RSIsIho24XXgaUGxlyvyO3VmlR3bIyGwkPb3VSzMz+LgzJjZY
         +JXPodcbogtzI8MtKBixboXbvtW7Di1NzOLWr8jdkHGjcnMxbQBYDHveZVM3pocHqD8s
         8Ty65vrQihjvWGj2Chn5796xMS6S0e1lQP9VZU43+codYgSSOV+8rndAsDv4i6Pmcpbe
         NoA0C17lGzM1OMMECQq3yYx9Lw+RwDxVm9b10kFl3pq8TmyVGhEaIg+LxBB43nstCI0U
         kXUw==
X-Forwarded-Encrypted: i=1;
 AL+hErHcAW5RrSmk9ph3yZA7i2L6nPOTRnTR4rBhaPPvj5LFtQhjUUZNJnJ3Zj+OjGhVbC7mbu9nkaBz@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9PtRmHOq9luaMe0rnuvrnGyels51AE6f86dYLE1z7Cr9wVvczy
	Jh1nfx9lP3u3ZCSDGnhgA/uMBaV5Hd+7GC6cudRuFA3CftLm6OZIJZFE
X-Gm-Gg: AZFdTZeWk7Ar4ge6P90NBi6xZ5xyX7DyT9mpuJa8cRmKOqq+TXD+mEUE4J1xehgTjU1
	/mnLFFqrRFCwVb5O4ERkdRizh8VtvstUJl7Vbp057XIedUzE1MQjrgC3bJfqpNzAAxLXYdZnixx
	DbgRdeI1ymwSrVONElYGDjwdwVkUjsyIKIoZWF3FZwOQBY9URaMTv+iSbfbIUx/h8u2UAZu6rLr
	22a1tS76i3o023i7RQReWMMS3FYfbfAqo22iVxiJ+O/Q0IKi81sOAaH8fSFUR1hxCqDuAL8CanJ
	skjmwRQGSUVOMvVR8rHCqw87heyD/QF16OwSZcq2vNlL39r8nfFS3ZK1AY3LAs4tyYbvUpIYWJK
	DtYjQCIZrP4sSW3ld3ztSERBjb2FsTOmjcz2fe1U50SDxh1dKoHz/T1IeFV0+PBUV3Q0a6OY5bt
	Fqhh2aLgTk2rZaffX3InSbOEfXLU+NsU9mR7HevxasxZLlu67EfunrtKYoLOgA5s2NX0iDMBq56
	MQC2ZVUZaYfGjj62VIb08v3apHq+Efv9u0FXJkZSquvNMPHkN+IDfflY5nBVXoPZM/mIrPXGGPq
	gGq8UMrwyrO45ya4m5Ox+y2VqRamIJ8zf5VF6CAdK4Wej7U=
X-Received: by 2002:a17:902:ea0c:b0:2f0:3123:899c with SMTP id
 d9443c01a7336-2f03f0c1f37mr287938635ad.5.1795930220102;
        Sat, 28 Nov 2026 21:30:20 -0800 (PST)
Received: from AERO17.orionisli.com ([64.118.142.212])
        by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c1a8asm143959965ad.24.2026.11.28.21.30.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:30:19 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Lyude Paul <lyude@redhat.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH] drm/nouveau/intr: do not unmask hardware interrupts while
 unarmed
Date: Sun, 29 Nov 2026 13:30:08 +0800
Message-ID: <20261129053008.70733-1-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailFrom: cyan2254650260@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: 7TTF6Y2QHS2M5GEL3ETB5OSEQW6BMNLE
X-Message-ID-Hash: 7TTF6Y2QHS2M5GEL3ETB5OSEQW6BMNLE
X-Mailman-Approved-At: Sun, 29 Nov 2026 16:49:09 +0000
CC: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/7TTF6Y2QHS2M5GEL3ETB5OSEQW6BMNLE/>
Archived-At: 
 <https://lore.freedesktop.org/20261129053008.70733-1-cyan2254650260@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During device initialization in nvkm_device_init(), nvkm_intr_rearm()
iterates through all legacy subdevices and calls nvkm_intr_subdev_add(),
which in turn calls nvkm_inth_allow() -> nvkm_intr_allow_locked().

nvkm_intr_allow_locked() directly writes to the hardware interrupt
enable registers (e.g. PMC register 0x160 on GP100/GP10B) to unmask the
subdevice's interrupt, and nvkm_inth_allow() then restores local CPU
interrupts via spin_unlock_irqrestore().

However, at this point, device->intr.armed is still false because arming
is performed only at the end of nvkm_intr_rearm(). On platforms where
the GPU interrupt is level-triggered and directly wired to an interrupt
controller (such as Tegra GP10B using GIC SPI 70), any pending interrupt
assertion immediately triggers the top-level interrupt handler
nvkm_intr().

In nvkm_intr(), because device->intr.armed is false, the handler bails
out early and returns IRQ_NONE without reading, acknowledging, or
masking the interrupt source:

  spin_lock(&device->intr.lock);
  if (!device->intr.armed)
      goto done_unlock;

Because the interrupt line remains continuously asserted, this causes an
immediate, tight interrupt storm (100,000 unhandled interrupts), leading
the kernel to disable the IRQ line with "nobody cared":

  irq 142: nobody cared (try booting with the "irqpoll" option)
  CPU: 0 UID: 0 PID: 361 Comm: (udev-worker)
  Hardware name: NVIDIA Jetson TX2 Developer Kit (DT)
  Call trace:
   ...
   handle_fasteoi_irq+0xe0/0x180
   gic_handle_irq+0x3c/0xc0
   _raw_spin_unlock_irqrestore+0x18/0x40 (P)
   nvkm_intr_subdev_add_dev+0x6c/0x88 [nouveau]
   nvkm_intr_rearm+0x138/0x1f8 [nouveau]
   nvkm_device_init+0x118/0x290 [nouveau]
  handlers:
  [<...>] nvkm_intr [nouveau]
  Disabling IRQ #142

Fix this issue by:
1. Only writing to the hardware allow/block registers in
   nvkm_intr_allow_locked() and nvkm_intr_block_locked() when
   device->intr.armed is true. While unarmed, only the software interest
   mask (intr->mask) is updated, and nvkm_intr_rearm() will program the
   accumulated mask under spin_lock_irq() when arming the device.
   
2. If an unexpected interrupt arrives while unarmed, explicitly calling
   nvkm_intr_unarm_locked() in nvkm_intr() to silence top-level
   interrupt generation immediately.
3. Marking ret = IRQ_HANDLED when unhandled interrupts are blocked by the
   IRQ storm mitigation logic in nvkm_intr().

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/core/intr.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/core/intr.c b/drivers/gpu/drm/nouveau/nvkm/core/intr.c
index f31aca949..0397a630a 100644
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
 
@@ -172,8 +172,10 @@ nvkm_intr(int irq, void *arg)
 
 	/* Disable all top-level interrupt sources, and re-arm MSI interrupts. */
 	spin_lock(&device->intr.lock);
-	if (!device->intr.armed)
+	if (!device->intr.armed) {
+		nvkm_intr_unarm_locked(device);
 		goto done_unlock;
+	}
 
 	nvkm_intr_unarm_locked(device);
 	nvkm_pci_msi_rearm(device);
@@ -215,6 +217,7 @@ nvkm_intr(int irq, void *arg)
 					nvkm_debug(intr->subdev, "intr%d: %08x\n",
 						   leaf, intr->stat[leaf]);
 					nvkm_intr_block_locked(intr, leaf, intr->stat[leaf]);
+					ret = IRQ_HANDLED;
 				}
 			}
 		}
-- 
2.56.1

