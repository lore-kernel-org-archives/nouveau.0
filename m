Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEE8606A31A
	for <nouveau@archiver.kernel.org>; Tue, 22 Dec 2026 15:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8Ad7/Yi
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id ECA7110FB6B;
	Tue, 22 Dec 2026 15:56:10 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 3302C413AC;
	Tue, 22 Dec 2026 15:55:33 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797954932;
 b=KGKGm13OsfpDZxwUOwUttbCFVvUANcg89EYZgE3xIJwS2zqVPMZ15py16J2hhdSN3GLiI
 ksXztWWX2sFRNI+DRo76g91POebpTZwv2H9tQJeV1ylWmG6H7U8f9eV0/dqbQSOefV7WuA2
 A9sVALXmIpJXhmTt47l9FEyI2pZ7CYMOcrfRPVpNMVBG4mRlXTILX347BPa118woObmB0ae
 I7PphVmZ1geu163TPOKUrODjQTO6wmI0ZJt2GHCq5JDxC11FbUfQZDjD4uMAEVqJI25kfcm
 4x4NphL8cLDDShc7iCpWelgD9rxVA/s5O5Jzhug1AGc/xlpF1gLnPX8Bla0Q==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797954932; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=LRFDFH9QHYrFMXz+yC46YSsmdha8B/kDGMhwghCuj8k=;
 b=dzi4RjcXLf2R3SfNnxWZYrUQosBlNUDHrV6tq9RHOYdq+Ec9fvnIhj89WDVY+8R0/dXwz
 r2UILmaxkPJpqECbkYGROXldt9OB2GLuGjkf1FvNEGCp3FlEnBcf1TNLhJ+Y60X3BTXBp7j
 oqpyNkWId8Ko44W01JmJvGU3xUWrulcJqYMihANncB8aMKUJpZ0jWcKrkLaTdLQAwsqrU4a
 bNcR/jLpQ/IBQPjk1EB65DeZQJS9BqPILQNQpWk0B3Q6H87kpNR8V+zb+6+VK8DOnKsi2wX
 fV6RaYAo3R3YOxH8ddYDVH+Ln//RA1QtGX2ekinuiZUX/dcUty3wKQJs+Tfg==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id DE7BB40348
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:34 +0000 (UTC)
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com
 [209.85.208.44])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D6C1610EE52
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:29 +0000 (UTC)
Received: by mail-ed1-f44.google.com with SMTP id
 4fb4d7f45d1cf-6b8a2518f7cso195245a12.2
        for <nouveau@lists.freedesktop.org>;
 Mon, 21 Dec 2026 15:52:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897148; cv=none;
        d=google.com; s=arc-20260327;
        b=Ro5FpLS8gcmt9vckNUFNBSLogx4FmRcKKM1+dBaGx5F1Iz/5GzO1svmngcA16mqqnF
         pcTDRFkQ2yhkSxjaeNW0CWgwfc+IcdIwElxz2uXDU7XHQauRc5zRLiaQoWJZIlylq44X
         bYD+gpZPGiZqnQ8CV3Cg5yVa1HxBk4rv554d876//60C5V0lgL2TQr0fj7Fm7EMxMzfs
         GcOrjhA3P1wgkeCXpOXOntDgMDeU3iMGL6vgH4U9SUWjIMKAtbzk1UWQZijliaPOMCVk
         XRDMJOMh279bA7eavfXar9uXkP5ao7bumOqS61FzkmY/hsltOFrFmVvzVyNqGzhlWlWE
         hNng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=LRFDFH9QHYrFMXz+yC46YSsmdha8B/kDGMhwghCuj8k=;
        fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
        b=BMybmLV09Ualai+D0fC4vEIqB6yJrgGQB3tsj9MvHxyz/DVWtfMsXGb7YU23svu7tW
         77iyudxdEQuY2OHBp3D8CJ3PwFefQGKxa+wfqsZ9JvEyv7DsLt2o9aYnKWM4EEc8MSN2
         sclJGfJwf3BUNVP/rVZlzn4wzPUbUnlAJ3JwcCq5/XHytbIpzqcrmucRTsMpbEX70qz+
         uQBD8vc39N1e0H2CqbWzadW4WV3mJeRMk337TNitB3FOsTF/S0co3JOUBJOoe1PPPfI5
         IAvA9VG1z2jWhJoXkcRpA8MXfJWMwByx7ZEp1BXDiz90SkMdzmfNeJof39h5wWTbwcib
         XMcw==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897148; x=1798501948;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LRFDFH9QHYrFMXz+yC46YSsmdha8B/kDGMhwghCuj8k=;
        b=p8Ad7/YiHMn9uzlzq4mBPLoYh4Hz7QXu778eivPK4FoVQsIrd8MIwqkB2TdTFuNOZE
         vyN1/uqw5CjVeegbapx+mN8AyKE4QB9u7DL0a4NjKDER/eAWBqN4pFfXEHGCzzqiwjRp
         ayJnKo+ORbdzxo7fqQWEk+Wnyy/yieqF/inSIBoN+hkKNPtwS5upI6kq27WAU8MFYdGk
         IbYufNy9o/NqvVVVNo4yFOUGdx20MAljauBMjiJzUTSfMyKm0GooKYbzCXzxbgr5l8NY
         UEErgd0epe9a4fkWTgICPPyw0ocHljctBuTRAH4JcnIFIo5FX1fp0K5FlKAPYO6VkoIu
         AWGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897148; x=1798501948;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LRFDFH9QHYrFMXz+yC46YSsmdha8B/kDGMhwghCuj8k=;
        b=seCyjvkXIEolXx3vpVn9LGw4jjfwmPX5DJe90/V3FzopuLD+Nc0pyKomS0J+zlyVNE
         a0K14PGLTtHfcg/dc3KfKKMvukGc4qwo6SIzJ6uo2oOTJCKiklkW6TJrPYxKa/6Iit4z
         MCaxM3OrXclbptPbqgssSu2tGmu4O92kbryOMuYVXRRkROqy67ZgoFrMCcdykC7zxz7H
         hr1WJaX2FxovctBlAeO2vk7wyMZlrFI9XE8bkWm1GOl8UpdMNRpRB3lDPFm9AYS7Lo8j
         IvmSqYi7tyhD1ZAewh7vJ0MMRIBwYCYlutWhv3OCjJMJ6DryMaTX/bMrhaBngzepp8g0
         XGTQ==
X-Gm-Message-State: AB4q+uHc54cmaB8LuPk8+JXCTsuaOCM3ifYSPXkYjumGNEofMJLdkJ/H
	EYiRqKnTdLyqcGNHZJ1wD2aooVRUwkeyjPQpc/HXzUMsAM/RcMaFpJ/FPOa773aSqB9elovC787
	GfgdYopIxJqm1J/TV1QGJqGpGMUwTjAJy3Q==
X-Gm-Gg: AZFdTZcTjfdPC7LQeF/cOrmEYLC/oIRIjjsLW84DbuS5YlWzhrVVDw5qKVJDF5QQZZa
	So7quqPfXTO6Zx1pd1SKAXtjXlcap+sEgolVPWW54eNHcv/ELgSBzvCYBPBlzoF5Zjyhda7KXa2
	qJ2m+rimFvV6JWT3PN1eQif0fS2E5NkHcYLukB2F7v6nF8UFI83Wn/cQmu2B1Yyym8fLUnX+KBv
	mUFOz/VtiQ7u46Ehr2nRPqVG5c2z/tLONSKpLdHKh4vboHubATyVzwXB24NY7NzKQd69dvBOGSd
	4RiA9pn6Flg4GWRT2mD6IuwSWUVAFC+8XgOvk5QpCmVKzhAqbYfL5bjCnQL4owJoQytDgWnTj0e
	hmB8nfkqoRlOBvKxdEJiTZor22C3wyd5HUps0k3JCmWgCAl5hGYCrVir3n/Y=
X-Received: by 2002:a05:6402:13d5:b0:6b7:1d67:eeec with SMTP id
 4fb4d7f45d1cf-6d2ff5e4c19mr119027a12.14.1797897148230; Mon, 21 Dec 2026
 15:52:28 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 15:52:27 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:52:27 -0800
X-Gm-Features: Aa3M54omrOYx7_Z66FsTzymb-Wd9byWA3-JCbsmUUwL5orCOtLGyozRshevC2Nw
Message-ID: 
 <CAG_2M59y_0_ivKg+uGkH2co_0f3DFdBqEjAZ07Acrss6=Czysw@mail.gmail.com>
Subject: [RFC PATCH 12/13] drm/nouveau/ltc: arm GK107 L2 invalidation only for
 wake
To: nouveau@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-MailFrom: john3909@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: T3GIDBZ5J7TU5TIXOXTQHGDJBQLBVBYQ
X-Message-ID-Hash: T3GIDBZ5J7TU5TIXOXTQHGDJBQLBVBYQ
X-Mailman-Approved-At: Tue, 22 Dec 2026 15:55:29 +0000
CC: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/T3GIDBZ5J7TU5TIXOXTQHGDJBQLBVBYQ/>
Archived-At: 
 <https://lore.freedesktop.org/CAG_2M59y_0_ivKg+uGkH2co_0f3DFdBqEjAZ07Acrss6=Czysw@mail.gmail.com/>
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

Move the resume-specific invalidation trigger to the actual system
resume path so normal initialization and runtime activity avoid this
extra operation.

Signed-off-by: John Syne <john3909@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_drm.c          |  9 +++++++++
 drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c | 12 ------------
 2 files changed, 9 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c
b/drivers/gpu/drm/nouveau/nouveau_drm.c
index 595e826..f8f9b83 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -44,6 +44,7 @@
 #include <core/pci.h>
 #include <core/tegra.h>
 #include <subdev/bar.h>
+#include <subdev/ltc.h>
 #include <subdev/mmu.h>

 #include <nvif/driver.h>
@@ -1105,7 +1106,15 @@ nouveau_pmops_resume(struct device *dev)
 	}
 	pci_set_master(pdev);

+	/* Arm invalidation only after the device has actually returned to D0. */
+	if (drm->nvkm->chipset == 0xe7 && drm->nvkm->ltc)
+		drm->nvkm->ltc->resume_invalidate = true;
 	ret = nouveau_do_resume(drm, false);
+	if (drm->nvkm->chipset == 0xe7 && drm->nvkm->ltc) {
+		if (!ret && drm->nvkm->ltc->resume_invalidate)
+			NV_WARN(drm, "GK107 resume L2 invalidate was not executed\n");
+		drm->nvkm->ltc->resume_invalidate = false;
+	}
 	if (!ret) {
 		nouveau_bo_suspend_vram_restore(drm);
 		if (drm->nvkm->chipset == 0xe7) {
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c
b/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c
index 74d6014..edac464 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c
@@ -116,17 +116,6 @@ nvkm_ltc_init(struct nvkm_subdev *subdev)
 	return 0;
 }

-static int
-nvkm_ltc_fini(struct nvkm_subdev *subdev, enum nvkm_suspend_state suspend)
-{
-	struct nvkm_ltc *ltc = nvkm_ltc(subdev);
-
-	if (subdev->device->chipset == 0xe7 && suspend == NVKM_SUSPEND &&
-	    subdev->use.enabled)
-		ltc->resume_invalidate = true;
-	return 0;
-}
-
 static void *
 nvkm_ltc_dtor(struct nvkm_subdev *subdev)
 {
@@ -141,7 +130,6 @@ nvkm_ltc = {
 	.dtor = nvkm_ltc_dtor,
 	.oneinit = nvkm_ltc_oneinit,
 	.init = nvkm_ltc_init,
-	.fini = nvkm_ltc_fini,
 	.intr = nvkm_ltc_intr,
 };

-- 
2.55.0
