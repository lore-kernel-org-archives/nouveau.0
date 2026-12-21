Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEAD8606A31A
	for <nouveau@archiver.kernel.org>; Tue, 22 Dec 2026 15:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pGwbEC0h
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id AD77D10FB83;
	Tue, 22 Dec 2026 15:55:55 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 9A40840FC6;
	Tue, 22 Dec 2026 15:55:25 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797954925;
 b=MtILxv9ZEkKJigF6fxzYGIvaD5k223IMuK6XVE22Qa2aYhsNQyUh17/1SwK0dTnW78oj/
 61Fizsvd1moVLSu3yX7CNWdyh/4yRcyoOpJYGgg8+P1ExmdJBICXxuoYsm2ISCVWfRf6l61
 aYMbSd0hP9kUF5ski8cL1fh43gz4OO+jKEjywjiVwp9GwklU9192SL3NnzlW3TtupTR8sWf
 FhfnjspmCSFI6fVeYpeRLiZepAwoy3O64G7jSFwzIGj8AQyAPnfF/p4fPRbhLY900x+aA3m
 zsxHnnnY1EtvqyVpWe8Joe0Lelq8QK5/jDAIY7iGOg0BaCr/RcYfR92o9ulA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797954925; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=zjdr8d5wrHr0r0lx5U+F6G6nbRCvQRi9hFKaf+493TM=;
 b=YAz1iSwGZjx4B55yubcPKDt4BxWeMH8D+ZKcdO12AfRz5heVCMhWiJqlPIAzuPxHoAsTx
 nt4Y1B1UjjALvPziFmBFfbJp+8pHpu/fj2bvFhWD+lM6giwPt2pkeXyGg4bm7F4WhMpkCTG
 NYVZmEprOUz3JkMehrCBh8Wiq7nOCqYuT+WF9byBs1fSvXDHPKjakO/SiT24aaH2rBWM7xV
 x2r1xNajEknR5pqVzZVZMsNUsTY+yRd97yMdHgynKhlqZJUf0oYilpbXoI6itjZ0MScx+30
 Gp6eEkF/8dAZNP8Rs4QozZfL1swClJuyi6wKwLiel6vSVnWF8LieisqnlSMg==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 5037F40348
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:28 +0000 (UTC)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com
 [209.85.218.41])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2B87610EC3F
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:23 +0000 (UTC)
Received: by mail-ej1-f41.google.com with SMTP id
 a640c23a62f3a-c567aacc198so50540166b.3
        for <nouveau@lists.freedesktop.org>;
 Mon, 21 Dec 2026 15:52:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897141; cv=none;
        d=google.com; s=arc-20260327;
        b=GE9QMQjS/j64akG464dbh1J+ndEMEIjQWgQFj7+o4esQYJOaoIXiNrga7mLojd/eTP
         Lz1yL9J+ROzN/ouTk7XpM51s7/Eo4PfvEK5IomZ38UDg022T3Ka7T7OadidJJghqmFrL
         FG/5zgcuff9IJwhVh3TJyNDaJJCzaf4WDvMYPqQeGqmSJh5HEMbDLyOYne96rLli4MFz
         JoYuMDqzHGP4FV7T1kFTBCJWplWs4KPFUI+xo5WXQneHJcMAb3spzY+NPTpne4VeAtev
         re9VQ4qvip0+4YSl7e2BtXInacE581l8p5vRfwh6vW99zvTfs6cLJdoJvO2YCKHKKpjs
         zOkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=zjdr8d5wrHr0r0lx5U+F6G6nbRCvQRi9hFKaf+493TM=;
        fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
        b=NL190thTWPGQWL6/hGbuosiE6BjByAZLwpNghdRWAw0BRz0ISt9VtzdRDS+uyuQ2qZ
         WJy4xgLFAjXSOh8eVQJeUg37xqQ+4q8XyZplB3+fB9apG1H5mEo9AZN3Pm5YeMA89k8J
         8945jqLnVUrDzV6pu4Fa5wg6iVFHdKJMRfD+8ZhIbpTE59L+b3EtLZSbcqoRgziWh8qI
         /2dTLPWKI/aQ+IsQTYIlEalrsZvTNIlz2WctHnXPUtjh1L5p0DEkuyoLAssqm21ggVx3
         fOAFnjPF53rWGHF+T7K4/WcwCX4G1LejEnMqu9dl/bzDH6heBV0O+gQFeMrG5uFnFlMX
         krSA==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897141; x=1798501941;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zjdr8d5wrHr0r0lx5U+F6G6nbRCvQRi9hFKaf+493TM=;
        b=pGwbEC0ha4RixLybHCKwlgqrxDWcC8Q0IYoeHZRT6fMNORSZE6mUcH7mqvYI5X1JaI
         DnyT/1T43P4hEObc8D6tAUTHMqAWCjGwavKlNZD9FnfhrBKEYa+ZR/Xzaflk9HlPzB4o
         E8izAXtsy+GiaZtkydZG4pV6/miUFhEIhmacxuBpAhR/eRtLakm4auSZwFJ9IMImjjL4
         B0hTvhIA42NonhbvQHdAUpov17l9VlwD8Hp2gZNZ2Q4f9WhMyNdlh2ZO8sIZZx06/MuT
         Dx0uXa3d+rdiNzUa7hzhr0nwKxCoZhUMau0kKGsONfT4M5pUSDZap8MVKn8XbLmWs8Su
         GovA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897141; x=1798501941;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zjdr8d5wrHr0r0lx5U+F6G6nbRCvQRi9hFKaf+493TM=;
        b=Nlvo8s7EA3cYA37DILYEmOCk7RVE0Pme/jpBhridDphBqk+yK8TuBsSpnbp04lt+H/
         yxZYviKqsmDHln4NtnRM+K4yVsVshYKwR14j0e+BgFw8pxlBs6MI6HGwSfOkfEAJQGM8
         NW8L5/okw68IsISOmUaEqHFrOzlE0fYvirOJFNkG40+f1elATtmaKpGAPAYdKPwZ6HkJ
         wKkt7sJtGGtow048BvhfRMN5StbCHWCngCgL9VoJsQjdyN7+bBmhXFePC4QwbOqER5Bv
         AUyxH8nV0FY65+wLZgpW2S4gtA1b59AVD1DJy96YRACTwIx7FxjsttZWWNZ7Es4JT1Km
         wtIg==
X-Gm-Message-State: AB4q+uFXHL/mVF2fBgXztKhoBojEfMMMgqonlvvorqkP2eUPYjfrw1nU
	t8o2WvXeMXyUeuBdJJly6xzvU9Vwm5DqI6QnNwIylgdb42DCEWIsu2xPSxsr3N9Tg/UTBRw4tAM
	zrOkgOfTgbTFz47nLXjmcaCMlDdd0dyaDvw==
X-Gm-Gg: AZFdTZffWXtYJTxdhWY8XPk67iz7TEqTJ/w8bq7KbroG7e72bz9txQBOMpv7JIHZS9U
	K3WqcmYvg3Tyr+up/mv2psvcL82F3eAzlVREplM4p3gK6hqLrXnjeqYPmSBvrGBH5od0KSGKWH2
	gL/Eo3TX0vaszb5SRrcQba4Dho+/NUvoyVXPNUsZwUDDq8qbSt30st9RRxiu9qRqh7p1bHLQs2l
	40n9zugr5lX5Gfy0cE/WVBQR81cr6UC1bLfK4DlJ/Nt/IwcMMi3HWIuQJ04cJnME2OK7Qf+rgQK
	uMNg4gFwrNfmBZHNvIYqyjcT7xyT4GWYpMM33ALvZwrcFhnPDWLMjH9n0jUKIqeNGJBAaG6dJZb
	DxCKIv6AiWrWHX4iX71uRDy1V6qNDVatWm4lOtprNjtwC8MpnNuq2uav+KTRy
X-Received: by 2002:a17:906:a49c:b0:c50:4b6e:329 with SMTP id
 a640c23a62f3a-c59ea7be6a2mr6161966b.15.1797897141346; Mon, 21 Dec 2026
 15:52:21 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 15:52:20 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:52:20 -0800
X-Gm-Features: Aa3M54qNE6AursxKMinP9IXAbvG4Q8d5v7RkOKa4xYLPBUiLgovGOQcaHqRk3-o
Message-ID: 
 <CAG_2M5-oNsHmL9y6j=Vprjkt_Nq-JH85x-Oqdqn3YykopxXJ8w@mail.gmail.com>
Subject: [RFC PATCH 08/13] drm/nouveau/bo: restore GK107 VRAM residency after
 resume
To: nouveau@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MailFrom: john3909@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: ILHSQ4GDESQLUJ4D7HYBSGMBMIQWPGF7
X-Message-ID-Hash: ILHSQ4GDESQLUJ4D7HYBSGMBMIQWPGF7
X-Mailman-Approved-At: Tue, 22 Dec 2026 15:55:18 +0000
CC: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/ILHSQ4GDESQLUJ4D7HYBSGMBMIQWPGF7/>
Archived-At: 
 <https://lore.freedesktop.org/CAG_2M5-oNsHmL9y6j=Vprjkt_Nq-JH85x-Oqdqn3YykopxXJ8w@mail.gmail.com/>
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

Track native VRAM-resident buffers before system suspend and restore
residency before clients resume. Preserve the buffers=E2=80=99 original
placement policy.

Signed-off-by: John Syne <john3909@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_bo.c  | 207 ++++++++++++++++++++++++++
 drivers/gpu/drm/nouveau/nouveau_bo.h  |  10 ++
 drivers/gpu/drm/nouveau/nouveau_drm.c |  10 ++
 drivers/gpu/drm/nouveau/nouveau_drv.h |   2 +
 4 files changed, 229 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c
b/drivers/gpu/drm/nouveau/nouveau_bo.c
index ac700b0..1bef7bb 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.c
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
@@ -229,6 +229,7 @@ nouveau_bo_alloc(struct nouveau_cli *cli, u64
*size, int *align, u32 domain,
 	INIT_LIST_HEAD(&nvbo->head);
 	INIT_LIST_HEAD(&nvbo->entry);
 	INIT_LIST_HEAD(&nvbo->vma_list);
+	INIT_LIST_HEAD(&nvbo->suspend.head);
 	nvbo->bo.bdev =3D &drm->ttm.bdev;

 	/* This is confusing, and doesn't actually mean we want an uncached
@@ -797,6 +798,212 @@ nouveau_bo_validate(struct nouveau_bo *nvbo,
bool interruptible,
 	return 0;
 }

+/*
+ * Evicting VRAM is necessary to preserve contents across power loss,
+ * but on GK107 leaving previously VRAM-resident images in host memory
+ * after wake is associated with corruption. Hold live GEM references
+ * and restore their previous memory domain before userspace runs.
+ */
+static void
+nouveau_bo_suspend_collect(struct nouveau_drm *drm, struct ttm_lru_item *i=
tem)
+{
+	struct ttm_resource *res;
+	struct ttm_buffer_object *bo;
+	struct nouveau_bo *nvbo;
+
+	if (!ttm_lru_item_is_res(item))
+		return;
+	res =3D ttm_lru_item_to_res(item);
+	bo =3D res->bo;
+	if (!bo || res->mem_type !=3D TTM_PL_VRAM || READ_ONCE(bo->resource) !=3D=
 res ||
+	    bo->destroy !=3D nouveau_bo_del_ttm ||
+	    bo->base.funcs !=3D &nouveau_gem_object_funcs ||
+	    drm_gem_is_imported(&bo->base))
+		return;
+	nvbo =3D nouveau_bo(bo);
+	if (!(nvbo->valid_domains & NOUVEAU_GEM_DOMAIN_VRAM) ||
+	    !list_empty(&nvbo->suspend.head))
+		return;
+
+	/* The LRU lock protects the BO while taking a live GEM reference. */
+	if (kref_get_unless_zero(&bo->base.refcount))
+		list_add_tail(&nvbo->suspend.head, &drm->suspend_vram);
+}
+
+static void
+nouveau_bo_suspend_drop(struct nouveau_bo *nvbo)
+{
+	list_del_init(&nvbo->suspend.head);
+	drm_gem_object_put(&nvbo->bo.base);
+}
+
+void
+nouveau_bo_suspend_vram_discard(struct nouveau_drm *drm)
+{
+	struct nouveau_bo *nvbo, *next;
+
+	list_for_each_entry_safe(nvbo, next, &drm->suspend_vram, suspend.head)
+		nouveau_bo_suspend_drop(nvbo);
+}
+
+void
+nouveau_bo_suspend_vram_save(struct nouveau_drm *drm)
+{
+	struct ttm_device *bdev =3D &drm->ttm.bdev;
+	struct ttm_resource_manager *man =3D ttm_manager_type(bdev, TTM_PL_VRAM);
+	struct ttm_lru_item *item;
+	struct nouveau_bo *nvbo, *next;
+	unsigned int count =3D 0, skipped =3D 0;
+	u64 bytes =3D 0;
+	int priority;
+
+	if (drm->nvkm->chipset !=3D 0xe7)
+		return;
+	nouveau_bo_suspend_vram_discard(drm);
+
+	/* Collect references without allocating or reserving objects under
+	 * the LRU lock. Recheck placement under the reservation afterwards.
+	 */
+	spin_lock(&bdev->lru_lock);
+	for (priority =3D 0; priority < TTM_MAX_BO_PRIORITY; priority++)
+		list_for_each_entry(item, &man->lru[priority], link)
+			nouveau_bo_suspend_collect(drm, item);
+	list_for_each_entry(item, &bdev->unevictable, link)
+		nouveau_bo_suspend_collect(drm, item);
+	spin_unlock(&bdev->lru_lock);
+
+	list_for_each_entry_safe(nvbo, next, &drm->suspend_vram, suspend.head) {
+		struct ttm_buffer_object *bo =3D &nvbo->bo;
+		int ret =3D ttm_bo_reserve(bo, false, false, NULL);
+
+		if (ret) {
+			NV_WARN(drm, "GK107 VRAM save: reserve %p failed: %d\n", bo, ret);
+			skipped++;
+			nouveau_bo_suspend_drop(nvbo);
+			continue;
+		}
+		if (!bo->resource || bo->resource->mem_type !=3D TTM_PL_VRAM ||
+		    nvbo->placement.num_placement > ARRAY_SIZE(nvbo->suspend.placements)=
) {
+			ttm_bo_unreserve(bo);
+			skipped++;
+			nouveau_bo_suspend_drop(nvbo);
+			continue;
+		}
+		nvbo->suspend.num_placement =3D nvbo->placement.num_placement;
+		memcpy(nvbo->suspend.placements, nvbo->placements, sizeof(nvbo->placemen=
ts));
+		bytes +=3D bo->base.size;
+		count++;
+		ttm_bo_unreserve(bo);
+	}
+
+	NV_INFO(drm, "GK107 VRAM residency saved: objects=3D%u bytes=3D%llu skipp=
ed=3D%u\n",
+		count, bytes, skipped);
+}
+
+static int
+nouveau_bo_suspend_restore_one(struct nouveau_bo *nvbo)
+{
+	struct ttm_buffer_object *bo =3D &nvbo->bo;
+	struct ttm_operation_ctx ctx =3D { .gfp_retry_mayfail =3D true };
+	struct ttm_place place =3D { .mem_type =3D TTM_PL_VRAM };
+	struct ttm_placement placement =3D { .num_placement =3D 1, .placement =3D=
 &place };
+	unsigned int i;
+	int ret;
+
+	dma_resv_assert_held(bo->base.resv);
+	if (bo->resource && bo->resource->mem_type =3D=3D TTM_PL_VRAM)
+		return 0;
+	if (bo->pin_count)
+		return -EBUSY;
+
+	/* Preserve the old VRAM range and flags, but do not evict other
+	 * buffers if space is unavailable. The GART fallback is still valid.
+	 */
+	for (i =3D 0; i < nvbo->suspend.num_placement; i++) {
+		if (nvbo->suspend.placements[i].mem_type =3D=3D TTM_PL_VRAM) {
+			place =3D nvbo->suspend.placements[i];
+			break;
+		}
+	}
+	place.flags &=3D ~(TTM_PL_FLAG_FALLBACK | TTM_PL_FLAG_TEMPORARY);
+	place.flags |=3D TTM_PL_FLAG_DESIRED;
+	ret =3D ttm_bo_validate(bo, &placement, &ctx);
+	if (ret)
+		return ret;
+	ret =3D ttm_bo_wait_ctx(bo, &ctx);
+	if (ret)
+		return ret;
+	nouveau_bo_sync_for_device(nvbo);
+	return bo->resource && bo->resource->mem_type =3D=3D TTM_PL_VRAM ? 0 : -E=
IO;
+}
+
+void
+nouveau_bo_suspend_vram_restore(struct nouveau_drm *drm)
+{
+	struct nouveau_bo *nvbo, *next;
+	unsigned int recorded =3D 0, moved =3D 0, already =3D 0, failed =3D 0, fi=
nal =3D 0;
+	u64 total_bytes =3D 0, final_bytes =3D 0;
+	bool stop =3D false;
+
+	if (drm->nvkm->chipset !=3D 0xe7)
+		return;
+
+	list_for_each_entry(nvbo, &drm->suspend_vram, suspend.head) {
+		struct ttm_buffer_object *bo =3D &nvbo->bo;
+		int ret;
+
+		recorded++;
+		total_bytes +=3D bo->base.size;
+		if (stop) {
+			failed++;
+			continue;
+		}
+		ret =3D ttm_bo_reserve(bo, false, false, NULL);
+		if (ret) {
+			NV_WARN(drm, "GK107 VRAM restore: reserve %p failed: %d\n", bo, ret);
+			failed++;
+			continue;
+		}
+		if (bo->resource && bo->resource->mem_type =3D=3D TTM_PL_VRAM) {
+			already++;
+		} else {
+			ret =3D nouveau_bo_suspend_restore_one(nvbo);
+			if (ret) {
+				NV_WARN(drm, "GK107 VRAM restore: bo=3D%p size=3D%zu error=3D%d\n",
+					bo, bo->base.size, ret);
+				failed++;
+				/* Avoid repeated long fence timeouts on a failed GPU. */
+				if (ret =3D=3D -ETIMEDOUT || ret =3D=3D -EBUSY)
+					stop =3D true;
+			} else {
+				moved++;
+			}
+		}
+		if (!ret && !bo->pin_count && nvbo->suspend.num_placement) {
+			memcpy(nvbo->placements, nvbo->suspend.placements,
sizeof(nvbo->placements));
+			nvbo->placement.num_placement =3D nvbo->suspend.num_placement;
+			nvbo->placement.placement =3D nvbo->placements;
+		}
+		ttm_bo_unreserve(bo);
+	}
+
+	/* Verify residency after all moves, then release the retained GEMs. */
+	list_for_each_entry_safe(nvbo, next, &drm->suspend_vram, suspend.head) {
+		struct ttm_buffer_object *bo =3D &nvbo->bo;
+
+		if (!ttm_bo_reserve(bo, false, false, NULL)) {
+			if (bo->resource && bo->resource->mem_type =3D=3D TTM_PL_VRAM) {
+				final++;
+				final_bytes +=3D bo->base.size;
+			}
+			ttm_bo_unreserve(bo);
+		}
+		nouveau_bo_suspend_drop(nvbo);
+	}
+	NV_INFO(drm, "GK107 VRAM restore: recorded=3D%u moved=3D%u already=3D%u
failed=3D%u final=3D%u bytes=3D%llu/%llu\n",
+		recorded, moved, already, failed, final, final_bytes, total_bytes);
+}
+
 void
 nouveau_bo_wr16(struct nouveau_bo *nvbo, unsigned index, u16 val)
 {
diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.h
b/drivers/gpu/drm/nouveau/nouveau_bo.h
index 6c26bee..d921bf9 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.h
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.h
@@ -21,6 +21,13 @@ struct nouveau_bo {
 	struct list_head head;
 	struct list_head io_reserve_lru;

+	/* Placement policy retained while the device is suspended. */
+	struct {
+		struct list_head head;
+		unsigned int num_placement;
+		struct ttm_place placements[3];
+	} suspend;
+
 	/* protected by ttm_bo_reserve() */
 	struct drm_file *reserved_by;
 	struct list_head entry;
@@ -63,6 +70,9 @@ nouveau_bo_fini(struct nouveau_bo *bo)
 extern struct ttm_device_funcs nouveau_bo_driver;

 void nouveau_bo_move_init(struct nouveau_drm *);
+void nouveau_bo_suspend_vram_save(struct nouveau_drm *);
+void nouveau_bo_suspend_vram_restore(struct nouveau_drm *);
+void nouveau_bo_suspend_vram_discard(struct nouveau_drm *);
 struct nouveau_bo *nouveau_bo_alloc(struct nouveau_cli *, u64 *size,
int *align,
 				    u32 domain, u32 tile_mode, u32 tile_flags, bool internal);
 int  nouveau_bo_init(struct nouveau_bo *, u64 size, int align, u32 domain,
diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c
b/drivers/gpu/drm/nouveau/nouveau_drm.c
index 090c07d..0796648 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -595,6 +595,7 @@ nouveau_drm_device_fini(struct nouveau_drm *drm)
 	nouveau_hwmon_fini(dev);
 	nouveau_debugfs_fini(drm);
 	nouveau_snapshot_fini(drm);
+	nouveau_bo_suspend_vram_discard(drm);

 	if (dev->mode_config.num_crtc)
 		nouveau_display_fini(dev, false, false);
@@ -749,6 +750,7 @@ nouveau_drm_device_new(const struct drm_driver
*drm_driver, struct device *paren
 		return ERR_PTR(-ENOMEM);

 	drm->nvkm =3D device;
+	INIT_LIST_HEAD(&drm->suspend_vram);

 	drm->dev =3D drm_dev_alloc(drm_driver, parent);
 	if (IS_ERR(drm->dev)) {
@@ -1064,7 +1066,10 @@ nouveau_pmops_suspend(struct device *dev)
 		return 0;

 	nouveau_snapshot_begin(drm, false);
+	nouveau_bo_suspend_vram_save(drm);
 	ret =3D nouveau_do_suspend(drm, false);
+	if (ret)
+		nouveau_bo_suspend_vram_discard(drm);
 	nouveau_snapshot_end(drm, false, ret);
 	if (ret)
 		return ret;
@@ -1092,12 +1097,17 @@ nouveau_pmops_resume(struct device *dev)
 	pci_restore_state(pdev);
 	ret =3D pci_enable_device(pdev);
 	if (ret) {
+		nouveau_bo_suspend_vram_discard(drm);
 		nouveau_snapshot_end(drm, true, ret);
 		return ret;
 	}
 	pci_set_master(pdev);

 	ret =3D nouveau_do_resume(drm, false);
+	if (!ret)
+		nouveau_bo_suspend_vram_restore(drm);
+	else
+		nouveau_bo_suspend_vram_discard(drm);

 	/* Monitors may have been connected / disconnected during suspend */
 	nouveau_display_hpd_resume(drm);
diff --git a/drivers/gpu/drm/nouveau/nouveau_drv.h
b/drivers/gpu/drm/nouveau/nouveau_drv.h
index a6c11a5..c38c752 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drv.h
+++ b/drivers/gpu/drm/nouveau/nouveau_drv.h
@@ -218,6 +218,8 @@ struct nouveau_drm {
 	struct drm_device *dev;

 	struct list_head clients;
+	/* Live VRAM GEM objects retained across system suspend. */
+	struct list_head suspend_vram;

 	/**
 	 * @clients_lock: Protects access to the @clients list of &struct nouveau=
_cli.
--=20
2.55.0
