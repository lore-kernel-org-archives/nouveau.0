Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA25E606A31D
	for <nouveau@archiver.kernel.org>; Tue, 15 Dec 2026 14:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bX9hmFDd
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C603A10FF73;
	Tue, 15 Dec 2026 14:07:40 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id BAAB140658;
	Tue, 15 Dec 2026 14:07:35 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797343655;
 b=w0d9qSgYc4/MwnEMzuC0OV0/01mUC1xPyRSgpFW4IoMwhfc2HkcdjxIYp2kVEQzu+gZ37
 DdhE5LhvhktZfg51XlR/ZRXIQzBpEKhypj/7lKvHpEvuxMufG7zjjmvLP5I3kqL7EWVkeoT
 NbqfkbDBj52H8syoVvXPlWb9dTE8aAWQ7RI1iM2XsPTejZ8h/hwNms2ln5i3zI1VqlKZaNs
 orB8APs48WpKtg15nAKmNvoCAGLolLTMRQYh1H+RxrztRdChpPt2FObaTnLu1d5MHLgYSnO
 ZistB0mHX33CmNeRck+yZuYvYYJcGi8mvsFPn+hqiwwZ7pE2u47d82e4p+Pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797343655; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=VGTF8LMH0cgFff9FQMAZ3EfFViA+Xra6fhP49ep26KM=;
 b=Xzp059YjbU6Yw7s14cAgL7Hb0tkC8WXLvlL/Fw2oMvYX3+FvuFNq+gYzBEgam/u/jY737
 Rbp1nNiHGF2meHSOSZGs8y9B79Xy1Jhf9ztA4IFHhUHLkX7IO/Kf7KPrhc8bnZci8sxaFXQ
 rRdv1l7qO4DFXAJEYGr71vboD5F+I0vPkQu2c3/JlEKm7HDwQ3LugPlSNNm6PMIsj2QsBKD
 WDeMRs1e/rWBQBxsr6Nq7f/IVSQBNEoD4HIpTqRTpidNXUKpp5aoSosDbWFyzzsTXFOXWss
 8e5/pKmPaRBPFkK+Q8NeLnQWGFVYX4kZq8fNva2FHgzcIxPFGJQteHPIk4NA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 0962740192
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 14:07:33 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 012BB10E3F2
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 14:07:27 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-48e47347279so602164f8f.1
        for <nouveau@lists.freedesktop.org>;
 Tue, 15 Dec 2026 06:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343646; x=1797948446;
 darn=lists.freedesktop.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VGTF8LMH0cgFff9FQMAZ3EfFViA+Xra6fhP49ep26KM=;
        b=bX9hmFDdl4CKmPTmonVdRFWnjlyLnMaTHmX9k1nU6cxq9RO441VGifrDeaMZCCawgF
         /98k3dOYZY1sO1WzDYCLoakCsp+D0zJOwFWbS96JhwSaJi+EupEcc8rW7Y5nk1WMH9Ho
         2XSp0Kr/oEsf2Gu8uYnfNv5pomtwVcVyz0BPeN8NiiygCJvQ/CAJWi/bbE+aIyHzBROQ
         frvR51JtKy5UqjPZoOYfZ6rBJzwWRNdr/rwuoYdZNau832yOWQn2zAVKI5cG23IxbNTL
         oHye2kQshgaxAD+AfqZ1qA/paadaRFYtYz+uHbPMX4gJ7AxOl6x9qHOALzUqzUG6N+Ln
         00Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343646; x=1797948446;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VGTF8LMH0cgFff9FQMAZ3EfFViA+Xra6fhP49ep26KM=;
        b=xYDZ+GF0jeRxM1odg91pYeoNnZEw58qqWNV6ERkkhBhyHqYj1KnyQrSqYif2mB57iv
         8BsGFIHvQmaC1arAFQK+DXW6RZ4i3YxJFAAlmhl8o+78GepgTjZ/vVZY4abrkYhkC1pu
         +Vs0nNk/+9+baS4xmZrkD4m1bSpaQqiVJRJBk1yWUUTpBeyoI1OhciWcvnrEhP/MMVWv
         0uGpIIVG1K96atq0V5pz/pEASh2lJcfMtVMcwv7nClVaUv3w3wH/vRXH5FxgP20G4OWS
         N3wCa7fBYVzQwf86j080/LfHm0tZoQ4Ke7FaWiEXXutmum90+2K98Uk7QCNfcChoaE6Q
         DQzw==
X-Forwarded-Encrypted: i=1;
 AL+hErHAz9usRbLLqJnZ2JWUqzFKVhiq7zIpwE8rZAfDZ62cITdDe4elacvLjHF9FeXtDLXEPKqFN91l@lists.freedesktop.org
X-Gm-Message-State: AB4q+uELcvWhzptqJfx0I/4Eq6P3fWmLlg+I3dMHhhA3SgqkjRsDJajm
	dp59u0puq4pxI32gYFMgxfY/BMoLRkQ23ebmGEqFz7ZbRIXNdppcaZzN
X-Gm-Gg: AZFdTZdgGTKnubvyyJerGGj7jqS7Z6y7m+VTe5gURGwwbIfLITXS7XjxVbk6YiGgFE0
	Qut7lG/zuMpGd+TrNzIJI4N0t6CDGzCjs5UcW37HWzPJ+HDpZtiVAj32gL9eH5CQXFGtox0e7ED
	QeaMFn5NAaBeVS0eWGBYKCoU+E2TUj0lWyQMo74u2OmPUinbjix3YD3iuQgZniaHXDQwiDYrVdb
	5bR7qrdUfnE3CoLe5Di+7WYWy8GsrqY1LVWizP4ahmkSKSurA0UUNJlWJNtSrDQVMgtCVQXuNjA
	yd5MoA/R5lZ3I0rsij1b6o8lztBJuDodlag2rOfaKntkIwRMLoeF+M8/CyYfbRL3L0TeypZZxfq
	hbhG2UyACssJYhAyf5A/u6wuwN99JcFWHlbkip24YjQfS++Qi5vjZxhwegy6u30+Li4agPUbloR
	vnRmbfr2qNg8qngXYhDwpn3+ypZ5NhiUI3eciVUrfkxpcQptpeP0ku86RmKfg0Px2jRxiiAKzFc
	K6of/n9xFj7HzxEyPbZ9NTFmDYrZlKNJbYyCOK980rwS2XEP6wCxCoEX74Bx8V8dybB7k4aOx+t
	/pbkMqgKUiF/Nqrvigm530AwX84JTRYGzdIbY+OmnJ86JUls0Sr5bkSIifOpq/4PoQV45fZKFnp
	qUBRYoDCfReYszHc=
X-Received: by 2002:a05:6000:61e:b0:48a:f0cd:8712 with SMTP id
 ffacd0b85a97d-4e55bcf1e66mr17239186f8f.50.1797343646373;
        Tue, 15 Dec 2026 06:07:26 -0800 (PST)
Received: from smtpclient.apple ([87.201.31.233])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e8f5815sm3768887f8f.24.2026.12.15.06.07.24
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:07:26 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 3/4] drm/nouveau: add a separate lock class for internal
 drm client.
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
In-Reply-To: <20261215-nouveau-no-wake-v1-3-f498cc90a688@redhat.com>
Date: Tue, 15 Dec 2026 18:07:13 +0400
Content-Transfer-Encoding: quoted-printable
Message-Id: <18308291-D3E0-473E-8329-4273EC230D76@gmail.com>
References: <20261215-nouveau-no-wake-v1-0-f498cc90a688@redhat.com>
 <20261215-nouveau-no-wake-v1-3-f498cc90a688@redhat.com>
To: Dave Airlie <airlied@redhat.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
Message-ID-Hash: 3YZEJWKNOLOMV5HAEBXOHVPFL4KEHE7E
X-Message-ID-Hash: 3YZEJWKNOLOMV5HAEBXOHVPFL4KEHE7E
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/3YZEJWKNOLOMV5HAEBXOHVPFL4KEHE7E/>
Archived-At: 
 <https://lore.freedesktop.org/18308291-D3E0-473E-8329-4273EC230D76@gmail.com/>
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

This makes sense to me.

Reviewed-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>

> On 15 Dec 2026, at 10:13=E2=80=AFAM, Dave Airlie <airlied@redhat.com> =
wrote:
>=20
> The internal drm client needs to take locks in an order that
> normal userspace clients will never do, this is due to drm client
> being responsible for handling the copy engine channel used for
> eviction.
>=20
> Signed-off-by: Dave Airlie <airlied@redhat.com>
> ---
> drivers/gpu/drm/nouveau/nouveau_drm.c | 11 +++++++++++
> 1 file changed, 11 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c =
b/drivers/gpu/drm/nouveau/nouveau_drm.c
> index 30311688618c..8580964c95cf 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_drm.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
> @@ -632,6 +632,8 @@ nouveau_drm_device_fini(struct nouveau_drm *drm)
> mutex_destroy(&drm->clients_lock);
> }
>=20
> +static struct lock_class_key drm_client_mutex_class;
> +
> static int
> nouveau_drm_device_init(struct nouveau_drm *drm)
> {
> @@ -646,6 +648,15 @@ nouveau_drm_device_init(struct nouveau_drm *drm)
> ret =3D nouveau_cli_init(drm, "DRM", &drm->client);
> if (ret)
> goto fail_wq;
> + /*
> + * The mutex of the built-in "DRM" client serialises pushes on the
> + * shared accel channel and is acquired from arbitrary contexts,
> + * e.g. from TTM moves while holding a GEM object's reservation.
> + * Give it a lockdep class of its own so it isn't conflated with
> + * the per-file client mutexes initialised by the same call site,
> + * which are only ever held as the outermost lock of an ioctl.
> + */
> + lockdep_set_class(&drm->client.mutex, &drm_client_mutex_class);
>=20
> INIT_LIST_HEAD(&drm->clients);
> mutex_init(&drm->clients_lock);
>=20
> --=20
> 2.56.1
>=20
>=20

