Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6938D606A31A
	for <nouveau@archiver.kernel.org>; Thu, 10 Dec 2026 19:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qm57rfXN
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 52896112E2D;
	Thu, 10 Dec 2026 19:43:43 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 3A5C440598;
	Thu, 10 Dec 2026 19:43:38 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796931817;
 b=KhW9CwbGPCjVTaXlzkf7vltqbMclzGWOFyGY+Id/Ifj/7tWIPI1fE8oWP6p0mj5xMYtyv
 yWzw/zeHg9S3wj9CFAigVuU1pfBEcID6DrGP7b/laF8ivhQemv7gccZlV+CSL7Zwzr3Q4Al
 jK+NWYmkBSJpQfCeFRd5oJvSYhlTnMYoTcVyojLsiuN9J+tk0+orc20HGMQqKmgTI2OONVc
 uB5/owso0pETFlX9EDAz/1pYmRAdgtKItut5mokx3+sAXFFFwdlWQYuMzOg5H1dtRHVL6hU
 bjUkRh/SGckzJLWzqQsRwE29ptyY9lcNfxiOFGvV83KZzeTv3ajKuXfEZXqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796931817; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=DXuWdGVeo05R+VXJqO3WSHwBPlpuXOzOcFicbft1hJ0=;
 b=N5Dw68waDI1pG7P8u29+HcN9/lGGlv/P7e7oqNJKWUDvBy9xTI+fxhnfKq7oHvi1QA0Oi
 xnuJh0hjTCf1z8V6V8aHgQoaVfjEVav6iu5r9utMYYK2TPSY9+A8KBQ6CyEkAh4huuUTeh9
 nf+swxWJc0hZm8rJkkORXszLvmSfjWzyZd3Gj8lCBMFOYp3+OjoDdpTbdq8go6w7aRBPZR5
 C0aOjSOlpXsTwOHulMzbgTtotL2XXkKL0hjhbKalmlOu9KWal5l3cfG7LKbx0//R0Fhk88a
 fNqIPJgBrwJ2s72Kw9Lu5dcaa7uJmMZN0LXWI1jzVfFyJHNdSd9L7POZD2sw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 118C540141
	for <nouveau@lists.freedesktop.org>; Thu, 10 Dec 2026 19:43:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id EBE5110E542;
	Thu, 10 Dec 2026 19:43:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BC92645F14;
	Thu, 10 Dec 2026 19:43:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6691A1F00A07;
	Thu, 10 Dec 2026 19:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931809;
	bh=DXuWdGVeo05R+VXJqO3WSHwBPlpuXOzOcFicbft1hJ0=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=Qm57rfXNcdRQWfNgKA6ppxFjoD5ctVU8oh39jn7zeSU3kgBDtMYlKU7M22425WHSS
	 xRWWyanNX1uryM5IbeEtnjSYzUezaxBbkQklzyMu8eeWZL9SYIELDqvmpF6Q0XaXI4
	 nD7UOvJziYtFi04dyk+mgV6Rs9oHyd4NkCYiSAeVCAAnqT4zh0mi7nuLebhhyR6y+T
	 7emsrmZRGe3ro3PAFoJDt/rv7USI8aetUtGqpxxl2wGEdFnkPnwEoQeMem9cJVUcHy
	 GUTWNb1JDmGVrIk5xsE37RtKCSurn5QgbMwFglD9Rc00/RXad7NL2n9vu6LGq8Bqok
	 tjSTl71GlTniA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 20:43:23 +0100
Message-Id: <DNHB5UJTJ6ET.2XU8NEY2GKLWK@kernel.org>
Subject: Re: [PATCH v3 1/7] drm/sysfs: add a dev_type attribute
To: "Mario Limonciello" <mario.limonciello@amd.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
 <20261210-amd-staging-drm-next-v3-1-455f9141ea0b@amd.com>
In-Reply-To: <20261210-amd-staging-drm-next-v3-1-455f9141ea0b@amd.com>
Message-ID-Hash: QLR427FY4K7EJJGIFM5JTXBUWIKDUE6K
X-Message-ID-Hash: QLR427FY4K7EJJGIFM5JTXBUWIKDUE6K
X-MailFrom: dakr@kernel.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>,
 Matthew Brost <matthew.brost@intel.com>,
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Min Ma <mamin506@gmail.com>, Lizhi Hou <lizhi.hou@amd.com>,
 Oded Gabbay <ogabbay@kernel.org>, amd-gfx@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/QLR427FY4K7EJJGIFM5JTXBUWIKDUE6K/>
Archived-At: 
 <https://lore.freedesktop.org/DNHB5UJTJ6ET.2XU8NEY2GKLWK@kernel.org/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 8:35 PM CET, Mario Limonciello wrote:
> Userspace has no generic way to tell whether a DRM device is a
> discrete or an integrated one.  A sysfs file can be read directly by
> scripts and udev rules, while an IOCTL needs a program to open the
> device and issue it.
>
> Add a dev_type enum to struct drm_device that drivers set with
> drm_dev_set_dev_type() before registering the device.  Expose it as a
> read-only dev_type file on the card, render and accel nodes.  It reads
> "integrated" or "discrete".
>
> The file is only present when a driver sets the type, so a driver that
> has not been converted does not report a wrong answer.
>
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> Acked-by: Christian K=C3=B6nig <christian.koenig@amd.com>

One nit below, but either way:

Reviewed-by: Danilo Krummrich <dakr@kernel.org>

> +/**
> + * drm_dev_set_dev_type - set whether the device is discrete or integrat=
ed
> + * @dev: DRM device
> + * @type: the device type
> + *
> + * Reports @type to userspace in the "dev_type" sysfs attribute. Call th=
is
> + * before drm_dev_register().

I'd probably be even more explicit about this any say "must be called befor=
e
drm_dev_register()".

> + */
> +static inline void drm_dev_set_dev_type(struct drm_device *dev,
> +					enum drm_dev_type type)
> +{
> +	dev->dev_type =3D type;
> +}
