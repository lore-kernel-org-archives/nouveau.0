Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE2B606A31D
	for <nouveau@archiver.kernel.org>; Wed, 16 Dec 2026 17:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfkVseJu
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D8693112B50;
	Wed, 16 Dec 2026 17:42:23 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id C5C814064A;
	Wed, 16 Dec 2026 17:42:18 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797442938;
 b=yKjw4slBH0G6bDFoPvVgNYUvTtZeIGI0Z9X1trV5UpooVYAJdPSmI+KbAJqrmh2OgpaUE
 RKi+TgD0kzpjogVN+DHU1ks6FMpTmmW53B1Q1dBVumf3d23EiytJDUBhQ8kIjHjlz8W607R
 Q6ZrrzFoHwWhjaaaMmrZFwb7qd0abmuUVqEFvjpY8NaZ6UPaMcyehcmTivfLJjmTu0XAGQ+
 Kw6oID6Kud60uy0hRrZ8bOnLxuEvqpFMKItG7QWWJjiKwwbUfRFZxeW/8/JuPRA9De3BRkZ
 BPz7/zCOep/wAkfjSOZYcbWMYfItp9siiN7lymKa0nTQWXiGQ+rdgqGB9sSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797442938; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=nzAaUhbLHLz1cFSUgZxoLusIVQrCtofBhz/GB1SvR+E=;
 b=UXJewU/ssHM13XiFDo1rtWp0JZ+j8gZa+jtVYGyaa1Y5FrTD37C0rmz7x99rMyNrfdjSV
 m6V6zLR52Pehh2c3+BvHuD3dxwGvyP1BVG5eMwWDpUv0sZdjAGgFcz+l2lV/OBGl5GQm5Qx
 f6NWqpH1p+iBuW61K8RlEUrwV3ttiQ0Rm0mAbwp22WvqjOYUwubCT23YX4nLahivbIGMjrG
 tmt8cKRoLbqXVLlR1Aj77Nn/UhOynu5LRMM1beZCpIiHJJveh6A6Kd7xccsTJ8Eo7ZruVWU
 6+2MwtGXMMEy7waumzMfGF/u9BxgdlWFTaNvJ9dRK0Bph2f5cJsOv2q50DbA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id A443040384
	for <nouveau@lists.freedesktop.org>; Wed, 16 Dec 2026 17:42:15 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 8FE0010EDA1
	for <nouveau@lists.freedesktop.org>; Wed, 16 Dec 2026 17:42:10 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so13974045e9.1
        for <nouveau@lists.freedesktop.org>;
 Wed, 16 Dec 2026 09:42:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442929; x=1798047729;
 darn=lists.freedesktop.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nzAaUhbLHLz1cFSUgZxoLusIVQrCtofBhz/GB1SvR+E=;
        b=MfkVseJus0aYhld1BDdLEXVYNMqJUIg0TG2b4xmFmBP/j+xuBIz7OTVEWO76qnDnTD
         xFBiUQ0j95eCgp7AtdFVy6iifTFMRnjdu4WZZFJU0U9eum60igpX9jHmGU1SXjgMg7tx
         ZRVHo3LHr6tXqpA8L+4wD444qUJUzt8GgvRH2NScSE878ShF8mSEi7+E578uEZ0AnSeT
         aBkxpIV0r3lGQjb0VcMz6On48+mUZi00k3iwf40UoZADVHs9XsbETtqbyTBYXfh1RPsn
         QnYORCHt3zVQh0M0zCvtoBg8tOMVyn8XUCXavCZcyndMQMyMN7leR1E9WOT08x4iTJNU
         f7hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442929; x=1798047729;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nzAaUhbLHLz1cFSUgZxoLusIVQrCtofBhz/GB1SvR+E=;
        b=b0X/3umqe8Q+OL99QrdrcLtFNCB/I0oyy8l6gXyag7vjzTE63/3pI2E9nxvkWdyVBG
         ycCzJthMzlBVFYMRzJ0wLgBinbekfsxZnf7Ec/O73awNun3gHtab6zaEh8Tx6O3ojjND
         eWJq9/IgQXTRmlh9P7/ZT8pyDQzku31w1/30DgORNwayLK8Gl8BxBv3MXge20JgXmFrO
         Yw1AiwrRqWglpibw8+nebdAAVKSb90nDCouwbxu/7iRfdpkaW//Fzm7BaTwwcDKZ8DQH
         Mij9+uMiPfxoMDXwdXC9DZVyrLa/HYEntOgZPKtcxvMeIu+qSBxRgflOebKH9eYvhUz8
         DxCA==
X-Forwarded-Encrypted: i=1;
 AL+hErFcnNAoVwPnxv0rGWl3fhQJofqdNl+wooVsZL1S3KbhMzgGH09NH5YlzrfL3iCusX2qwjDRlWL1@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFf4nVl+KlcVCTqXGjdCQ84WoKjINhhuYQGXo5jlva3n438WuDu
	GoJjUy6jF9CFcNGRErO2jFS/xR+NaeGpbtaWQt7Nj6LXKJh0IMeL6M1Y
X-Gm-Gg: AZFdTZcCEKNvBep9eO07/tnlYOH9HO8Gn0JUIWKvgXkwk+ZSVabuyNkPsgrW5GGe6DC
	vNHWTbJGj1s8NXBoL19q8UgnNaVZs/l+R7RlnSxzn1QG6NPi+Y3T/o/jMBN1Z0sfnnjMExO63Uy
	Ziy4EYZ/1prxvUlPOefmOBFkNu3DZe630YpYxv6jD8+Rim5v4j6z7o8rXJWzjPYsx36n4e15hZq
	3I+vOpCMvE/GjfQsrf16yEHgCdg/n8iPPN7Dd6ybn6RZi8PLNtqOleuUGiH+nK/OvIbcMWY48Lw
	8a0J9KBl+IeLYvCP3TnEc74gYXRdqL9LceQUsBMU9/gjTjFlklRtMtCFOt99le48YZu+gFKxXo5
	8CHmD9v1vLNYCyI8oIsW5uBNRTPMf25IjeN8FhrjyBWyxsqwR9OrFhxef8HpAKfro+RRy6bCelm
	cQXUXFogSyQqT95FBOP+YabuBLx/A+mGWpEqSHryr/JWsByQeP33//gZuTJZD3FvpkNuFoI1z3h
	JUGVLt+AA73fAeGZLbm2TCQOht3PnC0S8HiWYxTq7PyNlv4tDwuH5c+RY8c1GUF+9AjT/KBK3Jh
	fLIBRTZ0lEjFwqotpFg/XY4bfbEeZdNwm34Mw3DxdDnQoORPf28Ey39P8R+o8A4ZNvbIyV8Vo6t
	VSFjHF6f6c9wIDp55rcOji13vVY2HTWmYwBIGdNxzxPa4Per/BFFXgQ8=
X-Received: by 2002:a05:600c:4f4e:b0:4bd:9a08:f536 with SMTP id
 5b1f17b1804b1-4bd9a08f682mr794625e9.19.1797442928633;
        Wed, 16 Dec 2026 09:42:08 -0800 (PST)
Received: from smtpclient.apple ([87.201.31.233])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c8e6c73sm7252293f8f.53.2026.12.16.09.42.07
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 09:42:08 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 2/2] drm/nouveau: don't wait for buffer idle on every
 move
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
In-Reply-To: <20261214-nouveau-bo-wait-v3-2-39e8b98f0272@redhat.com>
Date: Wed, 16 Dec 2026 21:41:55 +0400
Content-Transfer-Encoding: quoted-printable
Message-Id: <E56285C0-D2FE-4873-AD14-6E27ADDB6500@gmail.com>
References: <20261214-nouveau-bo-wait-v3-0-39e8b98f0272@redhat.com>
 <20261214-nouveau-bo-wait-v3-2-39e8b98f0272@redhat.com>
To: airlied@redhat.com
X-Mailer: Apple Mail (2.3901.200.71.1.16)
Message-ID-Hash: NI2TCNZZ7XPSA26UH3YMAIYVCSRPXIYO
X-Message-ID-Hash: NI2TCNZZ7XPSA26UH3YMAIYVCSRPXIYO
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/NI2TCNZZ7XPSA26UH3YMAIYVCSRPXIYO/>
Archived-At: 
 <https://lore.freedesktop.org/E56285C0-D2FE-4873-AD14-6E27ADDB6500@gmail.com/>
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

Reviewed-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com =
<mailto:mohamedahmedegypt2001@gmail.com>>

> On 14 Dec 2026, at 7:34=E2=80=AFAM, Dave Airlie via B4 Relay =
<devnull+airlied.redhat.com@kernel.org> wrote:
>=20
> From: Dave Airlie <airlied@redhat.com>
>=20
> When bo waits were moved into drivers, nouveau took the big hammer
> approach and waited on every move.
>=20
> Null moves and moves from system placement need no wait: they don't
> access the buffer contents, and can't race an async VM_BIND map job,
> which validates the buffer out of system placement first.
>=20
> This keeps waits in the software copy paths, and also other moves
> still need them for bookkeeping reservations due to async VM_BIND.
>=20
> Signed-off-by: Dave Airlie <airlied@redhat.com>
> ---
> drivers/gpu/drm/nouveau/nouveau_bo.c | 21 +++++++++++++++++----
> 1 file changed, 17 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c =
b/drivers/gpu/drm/nouveau/nouveau_bo.c
> index e34c7ad1d629..11f197c655ed 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_bo.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
> @@ -1161,6 +1161,17 @@ nouveau_bo_move(struct ttm_buffer_object *bo, =
bool evict,
> struct nouveau_drm_tile *new_tile =3D NULL;
> int ret =3D 0;
>=20
> + /* Null moves and moves from system placement need no idle wait:
> + * they don't access the buffer contents (the software copy fallback
> + * waits for that) and can't race a VM_BIND map job, which always
> + * validates the buffer out of system placement first.
> + */
> + if (old_reg && old_reg->mem_type !=3D TTM_PL_SYSTEM) {
> + ret =3D ttm_bo_wait_ctx(bo, ctx);
> + if (ret)
> + return ret;
> + }
> +
> if (new_reg->mem_type =3D=3D TTM_PL_TT) {
> ret =3D nouveau_ttm_tt_bind(bo->bdev, bo->ttm, new_reg);
> if (ret)
> @@ -1169,9 +1180,6 @@ nouveau_bo_move(struct ttm_buffer_object *bo, =
bool evict,
>=20
> drm_gpuvm_bo_gem_evict(obj, evict);
> nouveau_bo_move_ntfy(bo, new_reg);
> - ret =3D ttm_bo_wait_ctx(bo, ctx);
> - if (ret)
> - goto out_ntfy;
>=20
> if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
> ret =3D nouveau_bo_vm_bind(bo, new_reg, &new_tile);
> @@ -1218,7 +1226,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo, =
bool evict,
> ret =3D -ENODEV;
>=20
> if (ret) {
> - /* Fallback to software copy. */
> + /* Fallback to software copy, which requires the bo idle;
> + * the wait above is skipped for moves from system memory.
> + */
> + ret =3D ttm_bo_wait_ctx(bo, ctx);
> + if (ret)
> + goto out;
> ret =3D ttm_bo_move_memcpy(bo, ctx, new_reg);
> }
>=20
>=20
> --=20
> 2.56.1
>=20
>=20
>=20

