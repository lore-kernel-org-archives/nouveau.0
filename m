Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449FE606A31D
	for <nouveau@archiver.kernel.org>; Tue, 15 Dec 2026 13:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E95vlfno
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2119010FF32;
	Tue, 15 Dec 2026 13:37:32 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 00A3340658;
	Tue, 15 Dec 2026 13:37:27 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797341846;
 b=FearYn8q3xQ4MSrK+H3Svvfo2gsfIihXnfbyK2EnLbEgBN430zmXY+f0IIFQvGEPMEZSa
 y9q+OfB0d2lNHOjpVnBsfm5lWhLuZxStT2Ha2BOLkDtyTBBsvArP3CRCsK5nJnO3/cIJ/vp
 ZF3TNjQmU9n/iiuSL2cjIjPqR9ZA5yUbLGZMHte+3qcSjm7PwfMeGb6ZJzEAQ+u/5dRf70w
 AtVd9r9+IE/GndtWk1MD8I4GMBNnDTB0aMYwJAHWsQfjkga77N8O86Y8/ce6VpsfAeC/QW1
 J+uia3kLjW2PTn8RWLMbzWMny05Gkjfy+MBQ1eiM056+y21CC7wcwqAPm9IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797341846; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=a2zs7RtWM6AiNdtdAa0hCz4AebaUxfunToBc7EkYkbU=;
 b=GLHlT3+KleXkEMtP4AKhyG3sAr9+BAMRlAJ1CcgHDOaj729l3Sjey01ddTTTewWPqS+c/
 FWr8udGs0FJTsI9MR3GCZyrux6+q+c2a4rfFGnRm/ltPEwb+drOsjaKEDNilhFo2QzxCO1a
 PD2CvWtFEcmm+pL7BU9bpidghSePXseYQZU7lwHVBezWaUtR9VztEgR8+XpGea5ByJ/TfJ/
 3w+wbgLa2wSyc/u6kIaP37NmrsCXUteOLbROSD9EspMj5QrB9aT0CkiOgo/NGEo+8kQd8kW
 5cIY0YMqgei52IQ58JWjmdwdR0nXqxdGOWjMus+bm3m2v/+9aPVWrBV3f+PA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 2642940192
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 13:37:24 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 15B6B10E0EF
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 13:37:19 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so5920245e9.2
        for <nouveau@lists.freedesktop.org>;
 Tue, 15 Dec 2026 05:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797341837; x=1797946637;
 darn=lists.freedesktop.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a2zs7RtWM6AiNdtdAa0hCz4AebaUxfunToBc7EkYkbU=;
        b=E95vlfnokmjHIMpZJIb0G2REoylDPqlxXkVPNSQRfvryJOatVOuaZFBmQhAFC/LbfR
         FuVE+yb07ebzBu+lHD2EF2N8JmJLuBg8Zo13r9LmL8E7f4oq4pjs27t+vIzDL8CYU6h4
         CLaFxSnk9eo585LiCSk9f0lBMvayjsyjU6IpAp5F+PBF+JPODSWE9ZYuk+h+ksrhHv09
         DDUn1oc++m4YKfpjIMO8tBQUisaE1JbeU6h8uuSGe5xc5mfevhIS0S7f7EDqx+lw6m7D
         z6QJel/clTfdVQpqAFJzU5b/E/5Jc5oBqz/hxvXq7u+hG26sFWAF3Wy1QAsnrivr4Tvm
         +xuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341837; x=1797946637;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a2zs7RtWM6AiNdtdAa0hCz4AebaUxfunToBc7EkYkbU=;
        b=cZPdBTw0BJvJLnDIvyFjkax4HvNxMN1LL11iEum/AQleIZ1G6Fn97YGuInVs4Fu0xY
         Vc+RCg1rPel7nzPOaidzA5aF5yXRMmDYG1Dv3ImciQKV1Ntoe5kjACIo8hVmBOOZ9nLp
         QUjb/JRiHHVZ+dCLRAufR4BX0mg9BLD2QM7MMKd8vjZttS31cW3S2z8SjEv2JwXzSjtt
         Wc3C5MPODDfZk5Dkzs3TxEDktCloYRVIYc0pG7EifNcxQ66ZPASbG8DlKTpqtVHKCOu2
         YGPxUaM5IIkFQxyOJfE3qmQ/Y5fQP5BdXl34C7auJ+g0JtTCcuHZqdf+npcsv/PlsIRT
         u3rQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE2Ai5/cKbZi59NzKUOVFs5XtsrAiKWQKhmTy04ClMpRmm8bSirH2rt39FIGhI6vH8nT3h06pYy@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFE0Qil3Q0h4IAvcBTTZdls+LKR59l8b4+IZ3XrsKfXkzLteGPM
	YUWH9gBRawJTtvgzRHB2mUcdjaZD9usfqlIgkRL9ZPNg0O5T9JK652rs
X-Gm-Gg: AZFdTZfqoSDVfWIN7GvgdXeKJlymfDYYHn3elWiDjHV6fyVlL83Fgqz7TR1fwDAvcCx
	2i+hV87w9NllllwhV7QQ0C/+vQGlA0NZLqh85YLJa8HEk/EDWmDyLl6RrESbjfCrS8A6CAMfO86
	/P6X+BlbsQ8JQIyWdgBk+C0NjXE2nEY4byInbh8bDPvsU9mrh7jv00jGshpE5MqSlxFRFq324G5
	lXo0eaNQ3HiBI5EdVZTZJJGQ5nMEvlk37IGm873wRjwr/yX1uVhDHlC23BK7fR1Yl/gAYIUvMy5
	GILvHms26R++eRXpUqPBErtxoKRLBD9TMtx9TZC+yoXei3Gjne3UPtHgB4rJTxV30tzxJmZ62A8
	d3lQvVCpztENNJYm++ranH+V3l/JDZQJM+T3Yfa34EIRWBLO9t4iZJOmIs4RYZEL2In86rBRcMh
	y1aKnS5hXCVFVgkxe6GZaYZ+XmoeoVhMp3R871wea7WjKcq4P52PQBMIueimkNkD3LPna6Vv+Ys
	JNVfWAth//93CZI1YunwylrpuEMnobgZHa6+CGeho01ehbdeLhB0EL4ebhWE1WT2U5BObDBqbtD
	LAOJGBvivjD+RI9olOEAcikxDjZ3dVbd1eXmo73w23VyZM+K0Y9pGBLsN11xrgN+1/rUL01R5NJ
	VQKHrrSmr8j2D
X-Received: by 2002:a05:600c:5252:b0:4bd:906b:7e12 with SMTP id
 5b1f17b1804b1-4bd906b7e8bmr18531845e9.21.1797341837212;
        Tue, 15 Dec 2026 05:37:17 -0800 (PST)
Received: from smtpclient.apple ([87.201.31.233])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28aef2adsm213676495e9.4.2026.12.15.05.37.15
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:37:17 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/4] drm/nouveau/fifo: add nvkm_fifo_engine_sclass_get()
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
In-Reply-To: <20261215-nouveau-no-wake-v1-1-f498cc90a688@redhat.com>
Date: Tue, 15 Dec 2026 17:37:03 +0400
Content-Transfer-Encoding: quoted-printable
Message-Id: <7AC11715-5DA7-4D51-8CC5-758BD9FFF917@gmail.com>
References: <20261215-nouveau-no-wake-v1-0-f498cc90a688@redhat.com>
 <20261215-nouveau-no-wake-v1-1-f498cc90a688@redhat.com>
To: airlied@redhat.com
X-Mailer: Apple Mail (2.3901.200.71.1.16)
Message-ID-Hash: 3USK6LRHWXNM3466X4UUXGL5W5GX6ZPG
X-Message-ID-Hash: 3USK6LRHWXNM3466X4UUXGL5W5GX6ZPG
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/3USK6LRHWXNM3466X4UUXGL5W5GX6ZPG/>
Archived-At: 
 <https://lore.freedesktop.org/7AC11715-5DA7-4D51-8CC5-758BD9FFF917@gmail.com/>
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



> On 15 Dec 2026, at 10:13=E2=80=AFAM, Dave Airlie via B4 Relay =
<devnull+airlied.redhat.com@kernel.org> wrote:
>=20
> From: Dave Airlie <airlied@redhat.com>
>=20
> This adds a helper to wake over every runlist of the device,
> and return a combined list of engine classes. This is all
> static data from engine construction so doesn't require
> waking up the GPU or having an active channel.
>=20
> This lets us build a total list of classes to give to userspace
> at probe time to avoid powering up a channel.
>=20
> Signed-off-by: Dave Airlie <airlied@redhat.com>
> ---
> drivers/gpu/drm/nouveau/include/nvkm/engine/fifo.h |  4 +
> drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c    | 86 =
++++++++++++++++++++++
> 2 files changed, 90 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/nouveau/include/nvkm/engine/fifo.h =
b/drivers/gpu/drm/nouveau/include/nvkm/engine/fifo.h
> index 96c16cfccf16..5107803367db 100644
> --- a/drivers/gpu/drm/nouveau/include/nvkm/engine/fifo.h
> +++ b/drivers/gpu/drm/nouveau/include/nvkm/engine/fifo.h
> @@ -93,6 +93,10 @@ void nvkm_fifo_pause(struct nvkm_fifo *, unsigned =
long *);
> void nvkm_fifo_start(struct nvkm_fifo *, unsigned long *);
> bool nvkm_fifo_ctxsw_in_progress(struct nvkm_engine *);
>=20
> +struct nvif_sclass;
> +
> +int nvkm_fifo_engine_sclass_get(struct nvkm_device *, struct =
nvif_sclass **);
> +
> int nv04_fifo_new(struct nvkm_device *, enum nvkm_subdev_type, int =
inst, struct nvkm_fifo **);
> int nv10_fifo_new(struct nvkm_device *, enum nvkm_subdev_type, int =
inst, struct nvkm_fifo **);
> int nv17_fifo_new(struct nvkm_device *, enum nvkm_subdev_type, int =
inst, struct nvkm_fifo **);
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c =
b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c
> index 9dd924694306..63e2913117ae 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c
> @@ -27,12 +27,15 @@
> #include "runl.h"
> #include "runq.h"
>=20
> +#include <core/device.h>
> #include <core/gpuobj.h>
> +#include <core/oclass.h>
> #include <subdev/bar.h>
> #include <subdev/mc.h>
> #include <subdev/mmu.h>
>=20
> #include <nvif/cl0080.h>
> +#include <nvif/object.h>
> #include <nvif/unpack.h>
>=20
> bool
> @@ -393,3 +396,86 @@ nvkm_fifo_new_(const struct nvkm_fifo_func *func, =
struct nvkm_device *device,
>=20
> return nvkm_engine_ctor(&nvkm_fifo, device, type, inst, true, =
&fifo->engine);
> }
> +
> +static int
> +nvkm_fifo_engine_sclass_add(struct nvif_sclass **psclass, int =
*pcount,
> +    const struct nvkm_sclass *sclass)
> +{
> + struct nvif_sclass *ret;
> +
> + ret =3D krealloc(*psclass, sizeof(**psclass) * (*pcount + 1), =
GFP_KERNEL);

Minor nit: growing the array one element at a time with krealloc() =
inside the
inner loop does tons of reallocations per query. We should probably =
count in
a first pass (or dedup into a bounded buffer) to avoid that. Minor but =
still.

> + if (!ret)
> + return -ENOMEM;
> +
> + ret[*pcount].oclass =3D sclass->oclass;
> + ret[*pcount].minver =3D sclass->minver;
> + ret[*pcount].maxver =3D sclass->maxver;
> +
> + *psclass =3D ret;
> + (*pcount)++;
> + return 0;
> +}
> +
> +/* Enumerate the object classes that can be instantiated on a =
channel,
> + * across every runlist, without requiring a channel to exist.
> + *
> + * Everything walked here is static data (engine class tables are =
built
> + * during engine construction, including on RM from static info), so =
it
> + * is safe to call with the device runtime-suspended.
> + *
> + * The returned kmalloc()ed array (owned by the caller) may contain
> + * duplicates, eg. one entry per CE instance for the copy class.
> + */
> +int
> +nvkm_fifo_engine_sclass_get(struct nvkm_device *device, struct =
nvif_sclass **psclass)
> +{
> + struct nvkm_engine *engine =3D nvkm_device_engine(device, =
NVKM_ENGINE_FIFO, 0);
> + struct nvif_sclass *sclass =3D NULL;
> + struct nvkm_fifo *fifo;
> + struct nvkm_runl *runl;
> + struct nvkm_engn *engn;
> + int ret =3D 0, count =3D 0;
> +
> + *psclass =3D NULL;
> + if (!engine)
> + return 0;
> + fifo =3D nvkm_fifo(engine);
> +
> + list_for_each_entry(runl, &fifo->runls, head) {

This should check fifo->engine.subdev.oneinit (i.e., return -ENODEV if
false). fifo->runls and the GSP engine class tables are populated in
nvkm_fifo_oneinit() not nvkm_fifo_new_(), so calling this with
nouveau.noaccel=3D1 or before fifo oneinit would silently return 0 =
classes.

> + nvkm_runl_foreach_engn(engn, runl) {
> + const struct nvkm_engine_func *func =3D engn->engine->func;
> +
> + if (func->fifo.sclass) {
> + struct nvkm_oclass oclass;
> +
> + for (int index =3D 0; ; index++) {
> + memset(&oclass, 0x00, sizeof(oclass));
> + oclass.engine =3D engn->engine;
> +
> + func->fifo.sclass(&oclass, index);
> + if (!oclass.base.oclass)
> + break;
> +
> + ret =3D nvkm_fifo_engine_sclass_add(&sclass, &count, &oclass.base);
> + if (ret)
> + break;
> + }
> + } else {
> + for (int index =3D 0; func->sclass[index].oclass; index++) {
> + ret =3D nvkm_fifo_engine_sclass_add(&sclass, &count,
> +  &func->sclass[index]);

This does a OOB read past nvkm_sec2 and r535_sec2. Neither defines
.fifo.sclass nor a sentinel .sclass =3D { {} }, so sclass[] has zero =
elements. On
non-GSP, gk104_fifo_runl_ctor() attaches NVKM_ENGINE_SEC2 to
fifo->runls, causing this loop to walk past nvkm_sec2 in .rodata. Adding
.sclass =3D { {} } to both matches nvkm_nvdec and nvkm_nvenc.

> + if (ret)
> + break;
> + }
> + }
> +
> + if (ret) {
> + kfree(sclass);
> + return ret;
> + }
> + }
> + }
> +
> + *psclass =3D sclass;
> + return count;
> +}
>=20
> --=20
> 2.56.1
>=20
>=20
>=20

