Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA90B606A322
	for <nouveau@archiver.kernel.org>; Wed, 16 Dec 2026 19:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNpbUPqy
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A403C112BD2;
	Wed, 16 Dec 2026 19:36:04 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 893EF4064A;
	Wed, 16 Dec 2026 19:35:59 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797449759;
 b=0toFlg/qdGm2ZG4wUSeKCCIhaJbZsvh37iewttmiq2M0DvONwH7RI3/bg1gHcIimtKncJ
 0RDc0DxwoK03NZYDOnXaiiBLDuthV2GieClORxPSmFRAwfCF2zYfci9RbhjU45e6b8Euxzm
 OO61Kqdc/cAhhoLmyPkgYuwl5W4U2yVUJHqnp9HFRoXHTglUM+zPIu+0xDUP2WXycMgg3h4
 IDv68GFo1ZxAXz7nkS5jrbwz3UyjGvoO2rFTxIkjDr8c2e6FiXNHW8Wkb+SLPsztUTveBpT
 huw/nkge/m0gx3yTr8N080LsFcsYqWFs07Vc+/ZEIBu0Oq/V9x6BE3q8cphA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797449759; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=f3QoViY2GMuRHaObTd9nXM6WaH52P1Do6ycQv7blifk=;
 b=KXSkmOR1bLZFREE6KQ5W3MQtscZL5yfhLa2NLa92vYaBwdPAdFMMeWCQ4u+PrtikM4HSI
 ZJ8uDaDsb6QrAh0Vo46HQNlo5gA2X1TliMDcFp2FNYUFwt5pVaUALqG3wNlx/5LbO+7Hkm3
 mY99E00maT2hP4hYBXuIFuZ+/hfwA1SOVp3pG4VeuzpyJbMNst9kHg3tC8KHioYo57snI1i
 hUEEBMgrvka2Uc1wnzb6nuf54SIH6N2TsnlRjNE/ISsTdclHoo+Jv2DOOJa7F0Tlb3bjhUV
 KXHbOONmvzC1D/bO/R3ZWa32Wp2eAKOME+XDhpTH6D5xpeYMaK+8OoLrF1AA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 5A1B040384
	for <nouveau@lists.freedesktop.org>; Wed, 16 Dec 2026 19:35:56 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4707910EA5B
	for <nouveau@lists.freedesktop.org>; Wed, 16 Dec 2026 19:35:51 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so41725e9.3
        for <nouveau@lists.freedesktop.org>;
 Wed, 16 Dec 2026 11:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797449750; x=1798054550;
 darn=lists.freedesktop.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f3QoViY2GMuRHaObTd9nXM6WaH52P1Do6ycQv7blifk=;
        b=VNpbUPqyQqkWxC5q0LL77kNLtlHns/nJ+UJsCSIriP3nm9RKDj75Dd1r8Jk4Quwgi8
         3AQjgEWrwf2sfcUNQZN88rgK8ceFRXkuqv9YbtmiRzIA+WAeVNq1RPe1zsZZhJDoLfIn
         GcMBS8eBnTkPHy4rpmt6yxamFKEgL1r4a2JG0s0WNTbN8qUGrN3XLNk+d2Mc/T0wx3o7
         6FzLtIZ6X+txbXHgExNtY1huraI0DzpTNlakgOw0rIwxxAqbZvHAtCXnGNi/Yw1fgcbQ
         vkFZPMHxcNu1zN/OLfr/yzrQ2T7rIBXKP6t/B7mj0Jh3fCq0M28gl/Kdl96oEFvR9Zh7
         Dv0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797449750; x=1798054550;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f3QoViY2GMuRHaObTd9nXM6WaH52P1Do6ycQv7blifk=;
        b=FqvFeUY/w9eeA9yZsHPj65R6k+mepjiFlN/nU0nPFljvCArWZekxQ3m6CY6MOHzeE2
         YBqsOEjVR2SXYYIhg7dma87FyNnswt5r4/PQxB47aSGIJNR5fP2ik5YP0lKeg/CUWo0N
         mKeAnkFMipeITU4hzo0xfoPHmVqn19+0Oc8H+D8DbgMOi+VGG8X+XYsUXiOSSbVRJnnb
         xhc+Od5nvoh2y4u/f9D/foKTMvw/EXmMUtqmcOjEvM100OMLDfnTJywcuo+5sTbl1kb2
         QEF4TW467fbTnMMDZs0at/Z0CfJBK6QOPWgWnimoUXLi1pundh8wkn5JYehGQ123b8H7
         /z1g==
X-Forwarded-Encrypted: i=1;
 AL+hErFgM+bPxDSrDHj7Jc056rupYJOluuo4PFN+H1zoAeMrigcpcZIlxJ5GMhJBlSE6C8mTG4TUyofW@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFw6RQWv0bjJN901MadUAVwXShHRL4oJu8IZRLODU5Et28Ja1/L
	44Pn+Hr8WSgVgZDsHsvGHLvetMymQtZdOrFBkabz6wk9PgiRfmyzFTFVkqUTouEw7Qs=
X-Gm-Gg: AZFdTZdlZGvbN8f0IUSyW5R+S93HOJy1b+6Ohdg/vby54sE4UZNDBueGC98PJR0aZBh
	aWvpRWiRyfqDGoCVv/PVBYxZ8vLYxmGviEBP/FyqlEvkINioSx8TnFe9WnpiywHesLpUbi3rMeB
	RfzyUOgD2+CUoJgHczhEB7pci4A2oPZy7nOQxr+wL4D6XdW9UmMSgaaO8ODrmdrIJvrhHN4sEe7
	R2/uMvlY0mH6vkP393YGgDS36b2/BdSOKaRryDxfbZVSaDZWCTUR33Eefs6BIEf+o8AoanQaDfF
	Kg2tlzH3+RO4YROXOY+vFfAH+vTcjwXYbP9BFDfZdZOimbOAgZG1tDl0jlH8dzGnTlJVYnIrrlC
	3LRWy765Bzpf+81/SSjwZi/SMeqICf7buE1c1tBHnHUoLXd9oDIvYblzdguCi8avZla+LqjkBqh
	EzQ+C8Q1/eIRMVo47EY2SM4jb96IEzYifOIYo1PlXlP7gkIg5JDkktqK2AIi78utn5BzQn8EfOt
	dvNj49hL/97P+JLabJHBeHaftMNE1+SypqRmAhJm4Fcp1iBB2k8w8wRGgtRow+MMvpkIOrHjhgN
	5cvWCuBGuaIAaJhO/X6BM/fqOK3uTaELVMcAc8mvk+4g5cOXgVExMjdEzH55nwUHx+29WOJ0j5I
	/JqxUsTyt2+SunGzD6xp+MWxBmJGbjThsdTGmbVWfA95AyHk1D2klyrU=
X-Received: by 2002:a05:600c:8b22:b0:4bb:e561:dda3 with SMTP id
 5b1f17b1804b1-4bd936c5d0dmr72556585e9.23.1797449749445;
        Wed, 16 Dec 2026 11:35:49 -0800 (PST)
Received: from smtpclient.apple ([87.201.31.233])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfcacd4sm128131115e9.9.2026.12.16.11.35.47
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 11:35:49 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 1/2] drm/nouveau: fix fence handling in the pre-Tesla
 tiling code
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
In-Reply-To: <20261214-nouveau-bo-wait-v3-1-39e8b98f0272@redhat.com>
Date: Wed, 16 Dec 2026 23:35:35 +0400
Content-Transfer-Encoding: quoted-printable
Message-Id: <45DD8B51-9FA8-43B6-9483-D9A8429BC869@gmail.com>
References: <20261214-nouveau-bo-wait-v3-0-39e8b98f0272@redhat.com>
 <20261214-nouveau-bo-wait-v3-1-39e8b98f0272@redhat.com>
To: airlied@redhat.com
X-Mailer: Apple Mail (2.3901.200.71.1.16)
Message-ID-Hash: 4BGKGAEVEVUFHS34JJIE66ZY7DLQNT2E
X-Message-ID-Hash: 4BGKGAEVEVUFHS34JJIE66ZY7DLQNT2E
X-MailFrom: mohamedahmedegypt2001@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/4BGKGAEVEVUFHS34JJIE66ZY7DLQNT2E/>
Archived-At: 
 <https://lore.freedesktop.org/45DD8B51-9FA8-43B6-9483-D9A8429BC869@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A few minor things/nits. Beyond that,

Reviewed-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com =
<mailto:mohamedahmedegypt2001@gmail.com>>

> On 14 Dec 2026, at 7:34=E2=80=AFAM, Dave Airlie via B4 Relay =
<devnull+airlied.redhat.com@kernel.org> wrote:
>=20
> From: Dave Airlie <airlied@redhat.com>
>=20
> The nv10-40 code that tracks fences uses struct nouveau_fence,
> but
> a) nothing stops non-nouveau fences from getting into the code
> b) there is a reference leak in the fence code
>=20
> Fix both by converting the legacy fence tracking code to use
> dma_fences.
>=20
> Fixes: 756cc94d15fa ("drm/nouveau: stop using dma_resv_excl_fence")
> Signed-off-by: Dave Airlie <airlied@redhat.com>
> ---
> drivers/gpu/drm/nouveau/nouveau_bo.c  | 25 ++++++++++++++++---------
> drivers/gpu/drm/nouveau/nouveau_drv.h |  2 +-
> 2 files changed, 17 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c =
b/drivers/gpu/drm/nouveau/nouveau_bo.c
> index 6dcb92575eb4..e34c7ad1d629 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_bo.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
> @@ -61,7 +61,8 @@ nv10_bo_update_tile_region(struct drm_device *dev, =
struct nouveau_drm_tile *reg,
> struct nvkm_fb *fb =3D nvxx_fb(drm);
> struct nvkm_fb_tile *tile =3D &fb->tile.region[i];
>=20
> - nouveau_fence_unref(&reg->fence);
> + dma_fence_put(reg->fence);
> + reg->fence =3D NULL;
>=20
> if (tile->pitch)
> nvkm_fb_tile_fini(fb, i, tile);
> @@ -81,7 +82,7 @@ nv10_bo_get_tile_region(struct drm_device *dev, int =
i)
> spin_lock(&drm->tile.lock);
>=20
> if (!tile->used &&
> -    (!tile->fence || nouveau_fence_done(tile->fence)))
> +    (!tile->fence || dma_fence_is_signaled(tile->fence)))
> tile->used =3D true;
> else
> tile =3D NULL;
> @@ -95,13 +96,18 @@ nv10_bo_put_tile_region(struct drm_device *dev, =
struct nouveau_drm_tile *tile,
> struct dma_fence *fence)
> {
> struct nouveau_drm *drm =3D nouveau_drm(dev);
> + struct dma_fence *old;
>=20
> - if (tile) {
> - spin_lock(&drm->tile.lock);
> - tile->fence =3D (struct nouveau_fence *)dma_fence_get(fence);
> - tile->used =3D false;
> - spin_unlock(&drm->tile.lock);
> - }
> + if (!tile)
> + return;
> +
> + spin_lock(&drm->tile.lock);
> + old =3D tile->fence;
> + tile->fence =3D dma_fence_get(fence);
> + tile->used =3D false;
> + spin_unlock(&drm->tile.lock);
> +
> + dma_fence_put(old);
> }


This is probably minor in practice but still worth adding,
nv10_bo_get_tile_region() only polls dma_fence_is_signaled(), so
shouldn=E2=80=99t it call dma_fence_enable_signaling(fence) (outside
drm->tile.lock)? For non-nouveau fences from drivers that don=E2=80=99t
implement .signaled, dma_fence_is_signaled() isn't guaranteed
to ever turn true without signaling enabled. With patch 2 skipping
the wait on TTM_PL_SYSTEM, a cancelled SYSTEM -> VRAM
move after nouveau_bo_vm_bind() could then park an unsignaled
fence on new_tile and hang there.

Also nothing in nouveau_ttm_fini() / nouveau_drm_device_fini()
drops drm->tile.reg[i].fence, so if the last op on a tile region before
driver unload was an eviction out of VRAM, that fence ref still leaks.

>=20
> static struct nouveau_drm_tile *
> @@ -1128,7 +1134,7 @@ nouveau_bo_vm_cleanup(struct ttm_buffer_object =
*bo,
> {
> struct nouveau_drm *drm =3D nouveau_bdev(bo->bdev);
> struct drm_device *dev =3D drm->dev;
> - struct dma_fence *fence;
> + struct dma_fence *fence =3D NULL;
> int ret;
>=20
> ret =3D dma_resv_get_singleton(bo->base.resv, DMA_RESV_USAGE_WRITE,
> @@ -1139,6 +1145,7 @@ nouveau_bo_vm_cleanup(struct ttm_buffer_object =
*bo,
>=20
> nv10_bo_put_tile_region(dev, *old_tile, fence);
> *old_tile =3D new_tile;
> + dma_fence_put(fence);
> }

Nit: nouveau_bo_move() calls this unconditionally on < TESLA even when
*old_tile is NULL (untiled BOs, initial placement, etc). Returning early =
when
!*old_tile (after *old_tile =3D new_tile) would avoid doing a throwaway
dma_resv_get_singleton() allocation/wait just for
nv10_bo_put_tile_region() to no-op.

>=20
> static int
> diff --git a/drivers/gpu/drm/nouveau/nouveau_drv.h =
b/drivers/gpu/drm/nouveau/nouveau_drv.h
> index 5fc75dc750ed..b9b2a583231a 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_drv.h
> +++ b/drivers/gpu/drm/nouveau/nouveau_drv.h
> @@ -74,7 +74,7 @@ struct platform_device;
> #include "nouveau_uvmm.h"
>=20
> struct nouveau_drm_tile {
> - struct nouveau_fence *fence;
> + struct dma_fence *fence;
> bool used;
> };
>=20
>=20
> --=20
> 2.56.1
>=20
>=20
>=20

