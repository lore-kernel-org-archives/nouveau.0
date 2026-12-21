Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE31606A31A
	for <nouveau@archiver.kernel.org>; Tue, 22 Dec 2026 15:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ApNsA+AZ
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 46D5010FB72;
	Tue, 22 Dec 2026 15:55:30 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 631AE4073E;
	Tue, 22 Dec 2026 15:55:20 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797954920;
 b=WOrP+0fue8a52QEt8gibrlevRU3QpsB6db5aG98vS57zGSMC8MrntydtXveKhu2QgVQig
 Ow3L6KER8qgT7OdWNiaVjPyXqLuyZ1pS6vr96NXN3HLSfgLrvf+VbAzkt8JIxy34fz/c8El
 RHlOOaGwLshpkTgYYxadQRnuGvmak9Sbw3hvM5kxnt8UnsQSOxknwD75G4Qn+UoBtCcUBe6
 slbhKQiAxeadm9fx9ds/DIx9wS7sNVLQ1CfpiXBbOaW4HqUdmiLiozvBI077ol3yRi6MfSD
 UF7p4F1MUbS1NmlTgjCDaNMLouYTeCgKyHvdto8XmT6lpb30/fyqtZj698YA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797954920; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=mDSBpwuhR5Yi//0fJGv0iaL6q1U86o16HTsmyHx0l90=;
 b=I4F8tO3Nj/FKABx/BJS1uz52IRn8cQ9Yi6+0CKb69MhYQuzV3jnRKhwCiuu64QIiZvq37
 XT2mtwZE0fqxzcrnTqlR8Sl0KSlTsGR8e1MJDnjV/WRCl/bK+Z7NcrEbRHt6xiPKhb0zNHC
 aATZQiSEHRQUCiXg+az6yAqc3rWdvtENw7P+DNh/2w339l3cEHlTQXLy3MAJfri0Recbxed
 Q/KCt51o61u67Nr/ft4V0TTfEHgLDOhusqEW/wnhjzU7ZEslXVs57cN+qLUjU5SkIRVfU4X
 v6rcSFZ+oExmaxcVxqHIj+3ooZnljPunkIis+OICXgOiCZnMmA2LMqyKxE+A==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id A0F4F40348
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:04 +0000 (UTC)
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com
 [209.85.208.44])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9C27810E421
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:51:59 +0000 (UTC)
Received: by mail-ed1-f44.google.com with SMTP id
 4fb4d7f45d1cf-6c30ea07359so285455a12.2
        for <nouveau@lists.freedesktop.org>;
 Mon, 21 Dec 2026 15:51:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897118; cv=none;
        d=google.com; s=arc-20260327;
        b=s5XgOlVLlzyHFCXD8KdmIzRHZT9QSexcgHP99he90Vq4lxbxafSOvvIJWcA+ISpcYM
         inPqonzQUHxEptBAxKiNG61uGmr/pmC9DFEMvBAlKxg+DB5+k5NAHVi+3bMphYp+bHi3
         NO6iwO3Ti0MciO9JaW9RqN4//F1KEtQGQFXXjzxRbHuBpORbL5TG8Kfv+k+MfoctuARI
         0iuX+S1NGR+/UHG26PXOlucgCFV/CWhEiq+POBsPlutsWXWVwW42yzr5l3fwnPRnJrX1
         A3HbjUCLeKfVFd8kCwEEzX93c8v2HrDbHo2eDlrv2o+GcufAQSeDz2PR9WHeR+84rrr9
         xDuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mDSBpwuhR5Yi//0fJGv0iaL6q1U86o16HTsmyHx0l90=;
        fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
        b=MX3tc9AjnKfIHuVa2Z0zdQpP9xYm+I3CmbE38Iuq4v8MM27csFNWmcHRTOdSbacHg7
         7fZGdFldOld5LMnsAIf2pltWwR248SA/Xp7WI6AHtL+E4vTaTpbsAdBtA28prM2m/7H/
         JnoPeDrHuqkS60nnVyNEQveMDnPGncMQ/F+UtUrJB5YlJ3CyFASQCot4BvBCjdQ/h8vC
         1JWK25SDUY5EO5bKEt4llZrDrA/zlGNe9sBojWbbVYHBNLnta7RlY2uSFCGxxPVSg+xV
         piDnKEfoKDNSCWNrNxkKaKpRXM7cXIzeGLXSeDZFPzEr/OlP8uVJ4+k+a01FOaQ1FEkQ
         oQtA==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897118; x=1798501918;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mDSBpwuhR5Yi//0fJGv0iaL6q1U86o16HTsmyHx0l90=;
        b=ApNsA+AZtUlcpmVt9j3QLnO5tozx6H+1tJyK+WOtZGhruPuCxA0VkKDVfqYQH8V6t/
         9VaE/yO2E7u84DYwnBo4wAkNXNgyjAApZM+BNNHb14pgBX6p8fK/0pbU053F84QQVs8H
         llXh3HeuEitR0a6IGSEAroLnYFiqSRT+Ix7Dl53Ikan5S2axLuGs/vvhMSC6s4QbfNKG
         yxtQ2vI37E/fz/+8fzygLgFvTeWtAAMKbV7Jhb9jNNPBC2FurTTkTFu1rcFCnsSrXi1Y
         UxABwj6jlLMdkmsoxKQPFdeg/f4h4QgaX1EJDxa+BJEl94AG7YLjyNp8f/TCcWrMsgAg
         smag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897118; x=1798501918;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mDSBpwuhR5Yi//0fJGv0iaL6q1U86o16HTsmyHx0l90=;
        b=eYICwZ2N9G2I/i36G7ljkvoXkwajpcCcSy4OLdyUypQ9A8Rg4mimRFGpbjH9iZd6dn
         hGJIEN+rMzCNK5eSsMqUKtc2NSnOvzP83TrNpiKHTNVg7RcWsyNEavFqUIoSo3gaUMFb
         txZyOPKllfl/Q/Wtd+O1NIWKvBP89TZbfoV/dhCvzEKT1mEcaayIsfQbjxXRqhvkieSR
         emaevuRCb9BKehhWoTbx8UXAkWRxtX1Fw8waiCv+/jyXWvaWUgwQYxDdXn7BG6qcqXFT
         dZHVKod321o8ucY8a2sTAqzeiSNbf3Y+3NBSb+k5yg/YaeljSKSZNkEgDh3ROm7WTFaB
         MyEA==
X-Gm-Message-State: AB4q+uHInGtR/WHXQTHM/KHBQpOWl0dE6sIvhoUNqMpinFG1oecS/1LE
	wLSI/o8EEv7bhVeInofy/eRa1MNP1ayqKtDhinRlzuiJs1Jnt949nql2R0EarhBJ1S7rTC57yqt
	enyxkK77pzyZt3YEkAD+RcLSN6IyeSGaweQ==
X-Gm-Gg: AZFdTZdWSxsflFBtPgB90dBQiSdp/ID+ZsrBfP5GJ7cDjkz2irm4rzNrHM4rhnZXw1f
	7gD/nerZWTE27f3ZkXiwJjHkJ9LbGCsHDcAeZXRa7yc3Fq4Dms1RsKhUXq1rxBnkSF2TXUQB88n
	c98g+i5UqVr8zNJlIcFJqCkO3G2DPGlWGd4OA/GatCTM29/fOcH7hII9i9zhQIY1b6zibE8157J
	awZtBaNvmXpwZPaVXFV69XUfZheiM8o6R8XrEpx7XJ+PjkaJmJ1qUW008OqR4Z4V1Q0JbR2UK9g
	yXqXA2iOhzJ63Flg4Az0U1U0oOQ85iR7ZXzzxVvvvnTmSY62Me9YzwXJtNS+iDjQO2dC7z40KgK
	2ebYHLJaVjnjRr5wY1rPfZryromwt/wrDQa++QvQn+AgHrHB53UvrvkWJjSz2
X-Received: by 2002:a05:6402:5106:b0:6b7:8ace:4be0 with SMTP id
 4fb4d7f45d1cf-6d2fed37720mr104314a12.15.1797897117653; Mon, 21 Dec 2026
 15:51:57 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 15:51:57 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:51:57 -0800
X-Gm-Features: Aa3M54qxE8I_OJIQNAk1igqEh2uczpM-vGf25UFVsYHmFV2Fmpft_VhsG3oUdpE
Message-ID: 
 <CAG_2M5-uHSv08xvEatC2-LTQEuwVEXJbnEvmPOuc3zL098cCeg@mail.gmail.com>
Subject: [RFC PATCH 02/13] drm/nouveau: check VRAM evacuation and suspend
 errors
To: nouveau@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-MailFrom: john3909@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: ZZ6GAU65O5T4NLA2FGOVD2FH67SDLS2L
X-Message-ID-Hash: ZZ6GAU65O5T4NLA2FGOVD2FH67SDLS2L
X-Mailman-Approved-At: Tue, 22 Dec 2026 15:55:17 +0000
CC: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/ZZ6GAU65O5T4NLA2FGOVD2FH67SDLS2L/>
Archived-At: 
 <https://lore.freedesktop.org/CAG_2M5-uHSv08xvEatC2-LTQEuwVEXJbnEvmPOuc3zL098cCeg@mail.gmail.com/>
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

Check and propagate evacuation and runtime suspend failures. Add
instrumentation to identify failures in the suspend path during the
GK107 investigation.

Signed-off-by: John Syne <john3909@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_display.c     |  1 +
 drivers/gpu/drm/nouveau/nouveau_drm.c         | 22 ++++++++++++--
 .../drm/nouveau/nvkm/subdev/instmem/nv04.c    | 30 +++++++++++++++++--
 3 files changed, 49 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_display.c
b/drivers/gpu/drm/nouveau/nouveau_display.c
index d71dcfc..d57a3c0 100644
--- a/drivers/gpu/drm/nouveau/nouveau_display.c
+++ b/drivers/gpu/drm/nouveau/nouveau_display.c
@@ -773,6 +773,7 @@ nouveau_display_suspend(struct drm_device *dev,
bool runtime)
 			if (IS_ERR(disp->suspend)) {
 				int ret = PTR_ERR(disp->suspend);
 				disp->suspend = NULL;
+				drm_client_dev_resume(dev);
 				return ret;
 			}
 		}
diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c
b/drivers/gpu/drm/nouveau/nouveau_drm.c
index 2c7077a..faca4fd 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -945,6 +945,8 @@ nouveau_do_suspend(struct nouveau_drm *drm, bool runtime)
 {
 	struct drm_device *dev = drm->dev;
 	struct ttm_resource_manager *man;
+	bool gk107 = drm->client.device.info.chipset == 0xe7;
+	u64 vram_before = 0;
 	int ret;

 	nouveau_svm_suspend(drm);
@@ -955,13 +957,22 @@ nouveau_do_suspend(struct nouveau_drm *drm, bool runtime)
 		NV_DEBUG(drm, "suspending display...\n");
 		ret = nouveau_display_suspend(dev, runtime);
 		if (ret)
-			return ret;
+			goto fail_subsystems;
 	}

 	NV_DEBUG(drm, "evicting buffers...\n");

 	man = ttm_manager_type(&drm->ttm.bdev, TTM_PL_VRAM);
-	ttm_resource_manager_evict_all(&drm->ttm.bdev, man);
+	if (gk107)
+		vram_before = ttm_resource_manager_usage(man);
+	ret = ttm_resource_manager_evict_all(&drm->ttm.bdev, man);
+	if (gk107)
+		NV_INFO(drm, "GK107 suspend VRAM: before=%llu after=%llu eviction=%d\n",
+			vram_before, ttm_resource_manager_usage(man), ret);
+	if (ret) {
+		NV_ERROR(drm, "VRAM eviction failed during suspend: %d\n", ret);
+		goto fail_display;
+	}

 	NV_DEBUG(drm, "waiting for kernel channels to go idle...\n");
 	if (drm->cechan) {
@@ -1000,6 +1011,11 @@ fail_display:
 		NV_DEBUG(drm, "resuming display...\n");
 		nouveau_display_resume(dev, runtime);
 	}
+
+fail_subsystems:
+	nouveau_led_resume(dev);
+	nouveau_dmem_resume(drm);
+	nouveau_svm_resume(drm);
 	return ret;
 }

@@ -1171,6 +1187,8 @@ nouveau_pmops_runtime_suspend(struct device *dev)

 	nouveau_switcheroo_optimus_dsm();
 	ret = nouveau_do_suspend(drm, true);
+	if (ret)
+		return ret;
 	pci_save_state(pdev);
 	pci_disable_device(pdev);
 	pci_ignore_hotplug(pdev);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/nv04.c
b/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/nv04.c
index c6859a7..27444bf 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/nv04.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/nv04.c
@@ -159,30 +159,49 @@ void
 nv04_instmem_resume(struct nvkm_instmem *imem)
 {
 	struct nvkm_instobj *iobj;
+	unsigned int restored = 0;
+	u64 bytes = 0;

 	list_for_each_entry(iobj, &imem->boot, head) {
-		if (iobj->suspend)
+		if (iobj->suspend) {
+			bytes += nvkm_memory_size(&iobj->memory);
+			restored++;
 			nvkm_instobj_load(iobj);
+		}
 	}

 	nvkm_bar_bar2_init(imem->subdev.device);

 	list_for_each_entry(iobj, &imem->list, head) {
-		if (iobj->suspend)
+		if (iobj->suspend) {
+			bytes += nvkm_memory_size(&iobj->memory);
+			restored++;
 			nvkm_instobj_load(iobj);
+		}
 	}
+
+	if (imem->subdev.device->chipset == 0xe7)
+		nvkm_info(&imem->subdev, "GK107 resume: restored %u instance
objects (%llu bytes)\n",
+			  restored, bytes);
 }

 int
 nv04_instmem_suspend(struct nvkm_instmem *imem)
 {
 	struct nvkm_instobj *iobj;
+	unsigned int saved = 0, skipped = 0;
+	u64 bytes = 0, skipped_bytes = 0;

 	list_for_each_entry(iobj, &imem->list, head) {
 		if (iobj->preserve) {
 			int ret = nvkm_instobj_save(iobj);
 			if (ret)
 				return ret;
+			bytes += nvkm_memory_size(&iobj->memory);
+			saved++;
+		} else {
+			skipped_bytes += nvkm_memory_size(&iobj->memory);
+			skipped++;
 		}
 	}

@@ -192,8 +211,15 @@ nv04_instmem_suspend(struct nvkm_instmem *imem)
 		int ret = nvkm_instobj_save(iobj);
 		if (ret)
 			return ret;
+		bytes += nvkm_memory_size(&iobj->memory);
+		saved++;
 	}

+	if (imem->subdev.device->chipset == 0xe7)
+		nvkm_info(&imem->subdev,
+			  "GK107 suspend: saved %u instance objects (%llu bytes), skipped
%u (%llu bytes)\n",
+			  saved, bytes, skipped, skipped_bytes);
+
 	return 0;
 }

-- 
2.55.0
