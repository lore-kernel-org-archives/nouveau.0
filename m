Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A899606A31D
	for <nouveau@archiver.kernel.org>; Tue, 15 Dec 2026 22:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x0354DZz
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 661CB11235D;
	Tue, 15 Dec 2026 22:02:44 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 4A13140658;
	Tue, 15 Dec 2026 22:02:39 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797372159;
 b=Gjf3QkfwcDlFlJWdbmsefhvXBhrbAOfo5r/Y93vjv8LS1EJCPoabJagsO3QZ0j0i+1wuu
 74ETWuib6DVeCJ8aByEo0437S+PQUTSRJWubsLnQUtaNAHnN7dOXZdAuy6gIBcuiJCp/mB+
 5j6QXhbEXIhB352cUyATfKK/77uG5jX1NH2TYhgdNRvM2ZDtjXxGv14QR41uGX30RuK7JcQ
 DVdJs74BqpKw7a4Dy0UrpF/IO7xglCQLinK0OOVjirMikIY6Eswr1oYtHye8toUM/vMXl7I
 dMCYLVwZMTI2S9B3dmBbgfOo3bh7qHX3T1TOPplnQ1HiN2RUELOJlPcZRJ0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797372159; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=eZKoQYJCAvg7IdFpiNqn1E2rUthia+D1F2SLitDllH0=;
 b=LyVtEABkMLrrSEPKEoF2wTvgYU9qsR0hzcCVgMY9dJS/P6a+ERwNsqiJFQvviV1ytbmv1
 4mKwQRZ/s6JURFMbEcAicyWPYLFl/aCw/lLLFEGaIH3rcmEOcgXl7726TgUbmMSQkk/PybK
 1EtxifThgHagj6kMS/GPEWP0u2GDRLu8XNWSR+R1pl+8dqgJuXIciGZSvG9CI2xdHIFZRYf
 hRQiOKHuiGxbs/VucAoBOfVqclYriknRby795ft0KGOnluJPLOB8ZUyTuxG+iaXAgVwL8Nx
 4XpS0GeNFcND/uJ4FFGpkJIV/EGcsZfFINZFVezHLksOz2RqETYaeJYW2OPQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 4DA4940192
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 22:02:37 +0000 (UTC)
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com
 [209.85.128.178])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3D07E112352
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 22:02:32 +0000 (UTC)
Received: by mail-yw1-f178.google.com with SMTP id
 00721157ae682-8b4f4095a7aso15745867b3.0
        for <nouveau@lists.freedesktop.org>;
 Tue, 15 Dec 2026 14:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797372151; x=1797976951;
 darn=lists.freedesktop.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eZKoQYJCAvg7IdFpiNqn1E2rUthia+D1F2SLitDllH0=;
        b=x0354DZz29AdlsvdAs1qFRH4ypqklfHWATY7pAcAlt709eRWQuwc09BSSvw1b515ak
         eTvJDhnfzW16g6xCcT0romLKlUNg33GQ0XK2+46y/NcDd6ZaxKEIAHizLv1dUQQPxe00
         X/T6G1nADD+ENjauZ02dycqtocXeq9oV+St4fZFs8p0Ixulex0aFpn2pEet3rDwJ4pTv
         INYNwwtqZm3mOvghwI6XIffD4v1RDckJL0uUib7aL0UXhOOb4KP5MSyD9eEPT2D9euuE
         e07ecDgYrf6vv46F1mTo5WnTIL8cHkgGCH2XE53eV5srtAEGj6QI1OidfIYGisshep9i
         ixEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372151; x=1797976951;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eZKoQYJCAvg7IdFpiNqn1E2rUthia+D1F2SLitDllH0=;
        b=RrGautVT2/19SeYRSSHoJ38UtD63UhLStdl1w/WbS/ujx8/6x6OPsc9VDS3nrauw78
         zn02f7Y7meUkPHow0t3+tC2cMQxdaIviSpEarWAvNAZNQzF/4PwSNpwLVSYHmJgA/WEQ
         JW7HdOsWdOPDYkS5NpPp7Om7Bqg5K9IyWOxy6QkI2OQyGS3zBPMwcJO3EN6enKig/60H
         Nnk2HPDewWqn2pK28YtvJTj9MlqtfiSNvoG9bE+kcKdZEKdbmjNnjYCWl4aqdcMLCuGa
         Ov/dzrEE9deIGf49QxKF2M6JLhJ5JmOhJBLKdGRGuonKorh/RrssXEBXl2kSawJx0Xcm
         SSpg==
X-Forwarded-Encrypted: i=1;
 AL+hErEq3KVNDh1OishlJ/zsJIr99FZUpxdZ1tu1gYIdCC1pvS2fRM8MKuo0KgVF7Yrozgww2QhUa/c0@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGP+CXqoEZhk1z6TNI6Tli1RLeBE4ZAhQtmdmLLWuaJDDvHzc7P
	EL6MJvaWPGhLMybMPjbSkDiTzXy+Ccs1/qsTpiH8eJlyYQ3v3qLIFaeb
X-Gm-Gg: AZFdTZcLDwMGEPy5+v8FpNdm6+jFJg/5LZGjT9psU6LnifRjLcIslLl6s3cW/GUJqDp
	L2wlv4G9R//6XlQcurbA7uDFeOgvptgzQ0vfMBwXktBoPte6cd9MH7tq01pOHkL5wqrHbMT+r0r
	lqtF6W9EO+fgtFM8G17ow9JXuOplrVYNbQg2EpGAbuRv2nQDGZLburM1h1Ln0xa87Hv7XQ2IwXP
	zqT9fRmS2pLrd0VndCSfduf5DCjqyuE196mxZjbhveEL+KsJ+mWaoS7x45VGwZS3qO+WCzIPsLq
	G1WZdEeAD3Y0ubALgJrtBr3Hy6+NTeHt1/IFA1sFbFpQMCrbh0/mrRuflz8eHGSxsTjPJ6hmfh2
	Hqa+74gUFrmoOUm1g3Lt2akKDAhax5xQnq3zpMO2ku+Kve1YPjrc2Xmmalr4sj9x8cm/ESUHm32
	Dsr70QeBS4tD9CJX6g2RUd0sMq5AkA9sSo6QJ/SKTT0tJyhkZ9pCon1coxvUtvIVtt3fOCISOc7
	QscAaS6uv3gJ8yH2mlQ29psOETcEoKdJy77k/oUDv7LHq4cRQ+6AQ2UDnYokkUY8a+T5veUSVz0
	wC9uvHO4If4nDh+Eefg9jE/M7rtNNSP2QXHYnolbmK1iAsT8LqExjZT3vsI5K4yRIu3OGKyRjvn
	bXUvMcr0mSafZ5ePbahwxSNxk67RwGwu3Vod89btoA8bWhEUL/XJUiigVuBiujcI=
X-Received: by 2002:a05:690c:a206:20b0:8b5:341:a107 with SMTP id
 00721157ae682-8b7bb060931mr1868187b3.13.1797372150741;
        Tue, 15 Dec 2026 14:02:30 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a846332fsm14998527b3.29.2026.12.15.14.02.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:02:29 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 17:02:29 -0500
Subject: [PATCH] drm/nouveau: return the bo's offset from GEM_INFO again on
 pre-NV50
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-nouveau-pre-nv50-gem-info-v1-1-39850d21d55f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBCF4auUWTuQDKatXkVc1HTajuBEkiYIp
 Xdv1OUH7/0bJI7CCa7NBpGLJAlaYU8N+GXQmVHGaiBDrSXrUEMuPGR8R0YtzuDMLxSdAjrX0Zk
 uZL3pof7rYpLPr327/53y48l+/QZh3w8TSwdOfQAAAA==
X-Change-ID: 20261215-nouveau-pre-nv50-gem-info-557242921c08
To: Lyude Paul <lyude.paul@maintainer.cc>,
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2653; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=mXU/onf4OC/PZOcrhgpYJ/ek/GfeCb+5Dk4MBHd/0p4=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVd3wVTG3cE7pppunR/6KRG3dq1vB0xAh7TWPyW5wu3
 zFvkoNqx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFwzMZThv5+0qPPuA0
 8kr+3Yn+QWuJ25YUr2mn27Fhyonbftk5xWqSUjw2yFcs1md40FeZwbxeYflk0RqPk/c8JWA8OM3
 Z9071w8wwoA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Message-ID-Hash: ZQCAMTTQTN2LYOJB7XUQ4X3BS6VGUK6G
X-Message-ID-Hash: ZQCAMTTQTN2LYOJB7XUQ4X3BS6VGUK6G
X-MailFrom: mattst88@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 stable@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/ZQCAMTTQTN2LYOJB7XUQ4X3BS6VGUK6G/>
Archived-At: 
 <https://lore.freedesktop.org/20261215-nouveau-pre-nv50-gem-info-v1-1-39850d21d55f@gmail.com/>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Before NV50 there is no GPU virtual memory. Methods address a bo by
its offset into the VRAM or GART DMA object, nvbo->offset. GEM_NEW
and GEM_INFO return that offset, and libdrm and Mesa pass it back as
the bo's presumed offset in GEM_PUSHBUF, so the kernel can skip
relocations that are already correct.

Commit b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI") added
an else branch to nouveau_gem_info() that returns 0 to VM_BIND
clients, but it also catches every client on a pre-NV50 GPU. Since
then, every new bo on these GPUs has a presumed offset of 0: its first
GEM_PUSHBUF always has to apply relocations, and any address userspace
writes without a relocation is 0.

Check for VM_BIND first, so that pre-NV50 clients get nvbo->offset
again.

Tested on NV34 (GeForce FX Go5200, ppc32): GEM_NEW returns the bo's
placement again instead of 0, and piglit's quick_gl and quick_shader
profiles show no regressions.

Fixes: b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
I found this while debugging stale buffer addresses in Mesa's nv30
driver. The Mesa side of that work is in this merge request:

https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46883
---
 drivers/gpu/drm/nouveau/nouveau_gem.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_gem.c b/drivers/gpu/drm/nouveau/nouveau_gem.c
index 51188be57221..2142f0d0767e 100644
--- a/drivers/gpu/drm/nouveau/nouveau_gem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_gem.c
@@ -310,9 +310,9 @@ nouveau_gem_info(struct drm_file *file_priv, struct drm_gem_object *gem,
 		rep->domain = NOUVEAU_GEM_DOMAIN_GART;
 	else
 		rep->domain = NOUVEAU_GEM_DOMAIN_VRAM;
-	rep->offset = nvbo->offset;
-	if (vmm->vmm.object.oclass >= NVIF_CLASS_VMM_NV50 &&
-	    !nouveau_cli_uvmm(cli)) {
+	if (nouveau_cli_uvmm(cli)) {
+		rep->offset = 0;
+	} else if (vmm->vmm.object.oclass >= NVIF_CLASS_VMM_NV50) {
 		int ret;
 
 		ret = ttm_bo_reserve(&nvbo->bo, false, false, NULL);
@@ -327,8 +327,9 @@ nouveau_gem_info(struct drm_file *file_priv, struct drm_gem_object *gem,
 
 		rep->offset = vma->addr;
 		ttm_bo_unreserve(&nvbo->bo);
-	} else
-		rep->offset = 0;
+	} else {
+		rep->offset = nvbo->offset;
+	}
 
 	rep->size = nvbo->bo.base.size;
 	rep->map_handle = drm_vma_node_offset_addr(&nvbo->bo.base.vma_node);

---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261215-nouveau-pre-nv50-gem-info-557242921c08

Best regards,
--  
Matt Turner <mattst88@gmail.com>

