Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD132606A31F
	for <nouveau@archiver.kernel.org>; Tue, 15 Dec 2026 14:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XzGXtegW
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A7BEC10FF6D;
	Tue, 15 Dec 2026 14:03:55 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 8ACF840658;
	Tue, 15 Dec 2026 14:03:50 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797343430;
 b=rkWxinG/sb2Hy3sRFWfeDiriYatxhXBtNa5MhMUp3vtQouvcHsN8N3xsS6gZfJI5Vs+L5
 w4I/95qluKtsilkJLCE/IM7oO8sGO7fsS4hQ3671jG/mTgIeqNTcEDrpBy/bhxzzgcj46Tm
 WEBR3/BusDKmhpQedzOM6u0IkvZIjjeHdhUG6PSr5vJbHmjgxZv1P4hAy9A4FsvozuUBo5P
 mQQTEUqBqGB3F6tkRhGaRJ4V0HjvJy2PepmEEHMn9ZZAGpCh1aR69dzl2zlMdux/qaJGbpA
 T8RsdBoqFP0mnqAk/2O9OUfnvSJqKhvcOn9fYi7Ml42inakHWkJNM6RassEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797343430; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=2VTARZdnojF6K2oABZys7dkZxX3wUOAGBB8ZGHRO8Yo=;
 b=aDvqxZ14tjxn6Zkr89WeTNJQwVZlGrG59aVnhHJI3dEemdPvuPNsa3cTJ23hc2qE2ub5A
 KwZRHyrS8EgK4l7ZudmO7IKmJmYcSDCZmQyI71TtpqK/uxp/glexFHWnT17k7FizxLQvZBY
 ToTS8ZT6s7kBpy0PURlHLlkxsr1Wj3n6Vb62xo+kX+Htd+flLVja5QrDVRDlb/iXcZphrkA
 04UAt3dEHwf9JixbQFz0bJWMJKrPVENyCfGO7nsPidGEhibijFZOnp+geg5sfnUUM/h4cab
 tRBlYTDBSWUav5hjN1JaWQnyde+42IqDch4pC7fYc1VuCmdu7rpj/kHqfo6g==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id D580840192
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 14:03:47 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C304C10EBBE
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 14:03:42 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bd829e7984so7996635e9.0
        for <nouveau@lists.freedesktop.org>;
 Tue, 15 Dec 2026 06:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343421; x=1797948221;
 darn=lists.freedesktop.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2VTARZdnojF6K2oABZys7dkZxX3wUOAGBB8ZGHRO8Yo=;
        b=XzGXtegWpQ+bx4HXQ1RY7qWvPa5hxzD31goXV8Uepp7+PWvjbI4jVka+A/MnxDV7je
         iOM5Vje87me21g9AX+v0BqqCjOuBAi/TFuSlDMO+7Gyp9xF66MIVjHhZzktuC5oD8l1R
         WBWi7RAoK6u3Vmvx/piMy+kOaB6GaTWa+i3kaXUKnzEYhFuggm3Ujqa/Jo83c+5T/RP4
         CN1NK4ga0/rMU4CxyCEa6H42eiNyZEy0bxLMdMvCsbVUO4n6hGk+jrBtrMq/pkit4bb7
         yEeUH0gTS9ECgGmtnXhGBbHuty4vtxcjMdjv27deb1H4Uw/7xKtIfFlixm2RQP+wg4R3
         W/qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343421; x=1797948221;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2VTARZdnojF6K2oABZys7dkZxX3wUOAGBB8ZGHRO8Yo=;
        b=SM0g1QreuJbbCM3Vw1TzuNHLTP4/+9ChBnM6Hma6SF0R/SBGtdQUvUfMD3CxwlvCCM
         Yl7h338KMBNpZQW44553bT7YAXvk6HPGmkwhsknyvN4i9155vDugCfA/UmEz0gaWL1aD
         rESp7Y8b6DJLTLszXm9nh7oLc097N0dHTC0lO+iXh6Bif98CWaSW3kZkxHoVuMh64ke/
         noBFn1ntE5+5hAh+afKBn/GiUanDEvz+/oZHRNM8e47kH0TEAmbNVOfMIqEa1F5lLmJc
         XSvXvzRTeaPeshbrz3JwRC3BuxoEQpcGE/6NEW3TV5V+kBzm6dnFsW/KD0PUW/FsmJO8
         PNKQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGzrx5aPkXnHRRJcdVzKaKFvDVve8nJKFSVfFOhPf3W+WGzVsQEeygW/an3ESILrAbMcmdDFMxR@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEe/brf/Qr0ecJpnSc/enYc9ACYH4NGRXHSSJ16W/Nw8rO5dvgD
	nIbBtCt6PUgBduJM9EsCKsH9iPF17b/0NUAd6zKGNsv4PDdep/hIzp3E
X-Gm-Gg: AZFdTZefRE5clXj+S6wNCsb8I8XVgbBwAg/2Dzr+lYfBq+ktgLfqvxaXMpPJEiximqL
	fDIt41SyhBNwccltW3xD1UlTZdWKXTYr+lxaIBuqccmodc79fya7syebRBSs/ToifUKYlcdcC5k
	UKUHmy06XLDm8Hj7HbuAdQqFUUF+I7XlO+czUSvQOUkvcNxv01KEQhdb7Sz8kojHBNUrW+J9lC5
	DTqOaS0gbRPfGazd/JfmHhLloYVi1PjrmmmMW0vC/QoVOCyMT/c8YE5mdZDjc6K/RaGZ/M41yFF
	KF/AzIGQ2Gg8KuC+DuDaUA3BM0ox7advJXG8rHwY4P0rDvsO/X5XcpWIIctIf1fDNq24Me26KLW
	xx16Ba/agJPAo2w5NBkxVsy5oCW73W9coCXAUwZ7/nrL0piiCgTYEWO4aznPWYBqpSxNBteIA+A
	DYbyY7lNv2Asn2Zhyq+v03tH+2mmEYj2OzvJeR3Ki16vQ/qw2op67Z+TBP6gAWMhjDdBbG5DT7n
	xxK//BdgXXSzcf4tU8M6jK0ZHZZa8UMep4DFWY7AXbZ0sZUrAKUHwIgKwiqQx914V4/tIFJtNmb
	YRrYqGYxXRHXprN9Je47vr5nNPET657wiyJn913QPXf5nzNMDXjlSqeimI6Ag6RZxXsWqYg24nw
	i/QUT2FbpXekm
X-Received: by 2002:a05:600c:540e:b0:4bb:e7b4:31f0 with SMTP id
 5b1f17b1804b1-4bd8c0566e7mr37670765e9.0.1797343420989;
        Tue, 15 Dec 2026 06:03:40 -0800 (PST)
Received: from smtpclient.apple ([87.201.31.233])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8977c55dsm77187245e9.3.2026.12.15.06.03.39
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:03:40 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 2/4] drm/nouveau/abi16: return engine classes from the
 device sclass query
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
In-Reply-To: <20261215-nouveau-no-wake-v1-2-f498cc90a688@redhat.com>
Date: Tue, 15 Dec 2026 18:03:27 +0400
Content-Transfer-Encoding: quoted-printable
Message-Id: <0E523E7C-4494-4F4A-881D-DA66CD926C3E@gmail.com>
References: <20261215-nouveau-no-wake-v1-0-f498cc90a688@redhat.com>
 <20261215-nouveau-no-wake-v1-2-f498cc90a688@redhat.com>
To: Dave Airlie <airlied@redhat.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
Message-ID-Hash: D4CQ2IKTPRGBGMJAYHCIOYPEIXNF54KE
X-Message-ID-Hash: D4CQ2IKTPRGBGMJAYHCIOYPEIXNF54KE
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/D4CQ2IKTPRGBGMJAYHCIOYPEIXNF54KE/>
Archived-At: 
 <https://lore.freedesktop.org/0E523E7C-4494-4F4A-881D-DA66CD926C3E@gmail.com/>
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

I am sorry for top-posting but this is really more of a higher level =
reply
as I have a couple of thoughts on the ABI choice here, more specifically
I feel this isn=E2=80=99t the right approach:

1. Because nvkm_fifo_engine_sclass_get() doesn't dedup and this =
concatenates
drm->client.device.object's classes too, a multi-instance GPU (say GB202 =
with
many CEs/NVDECs/NVJPGs + per-runlist SW) returns ~50-70 entries in one
flat list. Deduping engine classes would keep the list compact. This =
probably
doesn=E2=80=99t matter too much in practice, but it=E2=80=99s just not =
very clean.

2. More importantly, if the long-term goal is to eventually kill NVIF, =
do we really
want to grow the legacy DRM_NOUVEAU_NVIF uAPI with a new magic token
that NVK will then depend on forever?

Besides keeping DRM_NOUVEAU_NVIF frozen as a compat shim, a small
dedicated DRM_IOCTL_NOUVEAU_GET_CLASSES in
include/uapi/drm/nouveau_drm.h (taking a single NOUVEAU_FIFO_ENGINE_*,
__u32 count, zero-checked flags/pad, returning deduplicated classes
straight from nvkm_fifo) gives userspace proper per-engine scoping
instead of mixing device classes (MMU, DISP, DMAOBJ, SW) with all
runlist engines in one bag, and is just as safe to call while
runtime-suspended. I had prior work in this direction that I was looking
into cleaning up these days. I could do that and you could take over =
from there:
=
https://gitlab.freedesktop.org/mohamexiety/nouveau/-/commits/nvk-faster-io=
ctl

> On 15 Dec 2026, at 10:13=E2=80=AFAM, Dave Airlie <airlied@redhat.com> =
wrote:
>=20
> This adds a new interface to the sclass handling NVIF ioctl,
> where passing in NVIF_IOCTL_V0_SCLASS_TOKEN_DEVICE (-1) will
> not use an active channel and will probe all classes available
> on the device.
>=20
> This will enumerate all classes available (including video),
> and return them to userspace without waking up the GPU.
>=20
> Signed-off-by: Dave Airlie <airlied@redhat.com>
> ---
> drivers/gpu/drm/nouveau/include/nvif/ioctl.h |  3 ++
> drivers/gpu/drm/nouveau/nouveau_abi16.c      | 55 =
+++++++++++++++++++++-------
> 2 files changed, 44 insertions(+), 14 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/include/nvif/ioctl.h =
b/drivers/gpu/drm/nouveau/include/nvif/ioctl.h
> index 00015412cb3e..cb8191661d6c 100644
> --- a/drivers/gpu/drm/nouveau/include/nvif/ioctl.h
> +++ b/drivers/gpu/drm/nouveau/include/nvif/ioctl.h
> @@ -40,6 +40,9 @@ struct nvif_ioctl_sclass_v0 {
> } oclass[];
> };
>=20
> +/* nvif_ioctl_v0::token value for NVIF_IOCTL_V0_SCLASS */
> +#define NVIF_IOCTL_V0_SCLASS_TOKEN_DEVICE         (~0ULL)         /* =
device-wide object classes, plus all runlist engine classes */
> +
> struct nvif_ioctl_new_v0 {
> /* nvif_ioctl ... */
> __u8  version;
> diff --git a/drivers/gpu/drm/nouveau/nouveau_abi16.c =
b/drivers/gpu/drm/nouveau/nouveau_abi16.c
> index edf867c1fdcb..e56ffcf9878a 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_abi16.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_abi16.c
> @@ -29,6 +29,8 @@
> #include <nvif/cl0002.h>
> #include <nvif/unpack.h>
>=20
> +#include <engine/fifo.h>
> +
> #include "nouveau_drv.h"
> #include "nouveau_dma.h"
> #include "nouveau_exec.h"
> @@ -843,9 +845,10 @@ static int
> nouveau_abi16_ioctl_sclass(struct nouveau_abi16 *abi16, struct =
nvif_ioctl_v0 *ioctl, u32 argc)
> {
> struct nvif_ioctl_sclass_v0 *args;
> - struct nouveau_abi16_chan *chan;
> - struct nvif_sclass *sclass;
> - int ret;
> + struct nouveau_abi16_chan *chan =3D NULL;
> + struct nouveau_drm *drm =3D abi16->cli->drm;
> + struct nvif_sclass *sclass, *esclass =3D NULL;
> + int ret, eret =3D 0;
>=20
> if (!ioctl->route || argc < sizeof(*args))
> return -EINVAL;
> @@ -855,22 +858,46 @@ nouveau_abi16_ioctl_sclass(struct nouveau_abi16 =
*abi16, struct nvif_ioctl_v0 *io
> if (argc !=3D args->count * sizeof(args->oclass[0]))
> return -EINVAL;
>=20
> - chan =3D nouveau_abi16_chan(abi16, ioctl->token);
> - if (!chan)
> - return -EINVAL;
> + if (ioctl->token !=3D NVIF_IOCTL_V0_SCLASS_TOKEN_DEVICE) {
> + chan =3D nouveau_abi16_chan(abi16, ioctl->token);
> + if (!chan)
> + return -EINVAL;
>=20
> - ret =3D nvif_object_sclass_get(&chan->chan->user, &sclass);
> - if (ret < 0)
> - return ret;
> + ret =3D nvif_object_sclass_get(&chan->chan->user, &sclass);
> + if (ret < 0)
> + return ret;
> + } else {
> + ret =3D nvif_object_sclass_get(&drm->client.device.object, &sclass);
> + if (ret < 0)
> + return ret;
> +
> + /* The engine classes are served from static kernel data
> + * (also on RM), so this is safe while suspended and with
> + * an uninitialised client.
> + */
> + eret =3D nvkm_fifo_engine_sclass_get(nvxx_device(drm), &esclass);
> + if (eret < 0) {
> + nvif_object_sclass_put(&sclass);
> + return eret;
> + }
> + }
> +
> + for (int i =3D 0; i < min_t(int, args->count, ret + eret); i++) {
> + const struct nvif_sclass *sc;
> +
> + if (i < ret)
> + sc =3D &sclass[i];
> + else
> + sc =3D &esclass[i - ret];
>=20
> - for (int i =3D 0; i < min_t(u8, args->count, ret); i++) {
> - args->oclass[i].oclass =3D sclass[i].oclass;
> - args->oclass[i].minver =3D sclass[i].minver;
> - args->oclass[i].maxver =3D sclass[i].maxver;
> + args->oclass[i].oclass =3D sc->oclass;
> + args->oclass[i].minver =3D sc->minver;
> + args->oclass[i].maxver =3D sc->maxver;
> }
> - args->count =3D ret;
> + args->count =3D ret + eret;
>=20
> nvif_object_sclass_put(&sclass);
> + kfree(esclass);
> return 0;
> }
>=20
>=20
> --=20
> 2.56.1
>=20
>=20

