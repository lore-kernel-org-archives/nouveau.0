Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 988C6606A686
	for <nouveau@archiver.kernel.org>; Fri, 18 Dec 2026 18:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ngCTsa4w
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 79B201139BD;
	Fri, 18 Dec 2026 18:30:11 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 6C03C4065F;
	Fri, 18 Dec 2026 18:30:06 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797618606;
 b=Vc1HvCjROUfmbyUDryDQ23JJF/rlb2YlhCulDcaiBAqdEgeSD9idhkwWioJlI6+LvcByx
 BcE34vpb8RwCfdnFFXlW2JK8c71Y+qHt+mkOMDdzPD9oMPJoqUDr9uujvjLUnYVU71SPLvI
 7w24V/fLDumEFc9NnJi7PI5olWlYZDbvncfvSfudBCRwhzRCTalJ2OaLN8JGiGABQwDPZ6K
 NKCGjX6gtIW5m9P7tUq/sChC9VDr1CPTzGeDZ/W2YGX2Qg6PkZN1MEgyNVR2eVez8JtVvzn
 E1HEqiVwoiys1wTfsOxAwSy2rjPo2YZrNkad3kXza8xw+j/zT2wniTxkmzZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797618606; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=Tvv/N/8W0MViiYYEIvEipbmNx0+OWlJi4BVqC2azU+Q=;
 b=wMWLDuh5l5v+up6A3ql9F5iuxdo7LoZe2ShDjPOgsjW916rsQo/sTd/9UCNykO/+tlU4a
 qRnXw0kXA1Sgprz9/A7IXwDBzogJLZ2w4jI8D+AywPLmP2Xq6+2IKqiQ5CcU+iK99OvHR01
 sd7CuQGk0fq1Cbg83L2bUuIJDh6MHwerKuuyAHJnu4gLI1FpyP6l9ub3lFEgQhLc1ZXHD+J
 DLyfRjmPUhFTXGSoziv2CBQLsB1Fk/rYUtmrwK6nTKrPKKiz0idOE33baqpJoCY1nzUxx4T
 loUgwCPZAjy8NohvJEaU+D9V8LJZQ4SrJ73s/TxqkMeFyx3lDUNFTCw4pwOA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=bootlin.com;
 arc=none;
 dmarc=pass header.from=bootlin.com policy.dmarc=reject
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=bootlin.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=bootlin.com
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id F2EB140348
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 18:30:03 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	by gabe.freedesktop.org (Postfix) with ESMTPS id BFC1B1139A4;
	Fri, 18 Dec 2026 18:29:58 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 8A085C026E9;
	Fri, 18 Dec 2026 18:30:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6A0C96044E;
	Fri, 18 Dec 2026 18:29:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6DF8E103C1AD8;
	Fri, 18 Dec 2026 19:29:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797618593; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=Tvv/N/8W0MViiYYEIvEipbmNx0+OWlJi4BVqC2azU+Q=;
	b=ngCTsa4w1wZ2E72MY1sFm77oykeDbXUkT7xyTFx1v9O8dSh1Ap+p7X+Vjb684F2N2+1yiv
	pXqSiKGr7l8HJfXjpUSgm3DqQ23wBWNF/GYBzbPhYa+3pytCbQ3dOytTMlsLDf7DWOW7r8
	yFTzxsYXQJUl8/6+cm17xMgYsH6AH6Jvbn9KnRdWh8gFcOo2f0O260SOzvhTJInEVbACdW
	hBd4WcrNRfYaJwjnMQ5nNHzOdohQJ64ZSCXDiisjlIaTSpwv5oRTGX0EyXW3ilfnRWcvD7
	wVC+oUKBOwR2MyYSuto506GxglnUjoCf3g3gdFXitTJs51UDUoiTz3Me2lSzSA==
Message-ID: <705da83d-8b9b-473f-8583-e27397ee13b8@bootlin.com>
Date: Fri, 18 Dec 2026 19:29:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 10/14] drm/vkms: report the device type
To: Mario Limonciello <superm1@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Zack Rusin <zack.rusin@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, David Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Gurchetan Singh <gurchetansingh@chromium.org>, Chia-I Wu
 <olvaffe@gmail.com>, Haneen Mohammed <hamohammed.sa@gmail.com>,
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>,
 Min Ma <mamin506@gmail.com>, Lizhi Hou <lizhi.hou@amd.com>,
 Oded Gabbay <ogabbay@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
References: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
 <20261216-amd-staging-drm-next-v3-10-d86f404866f2@kernel.org>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261216-amd-staging-drm-next-v3-10-d86f404866f2@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
Message-ID-Hash: 3L4B7AKEPHIWPEAKNDBBPEBZT3DB7YQK
X-Message-ID-Hash: 3L4B7AKEPHIWPEAKNDBBPEBZT3DB7YQK
X-MailFrom: louis.chauvet@bootlin.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Lijo Lazar <lijo.lazar@amd.com>, Ian Forbes <ian.forbes@broadcom.com>,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 virtualization@lists.linux.dev, spice-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/3L4B7AKEPHIWPEAKNDBBPEBZT3DB7YQK/>
Archived-At: 
 <https://lore.freedesktop.org/705da83d-8b9b-473f-8583-e27397ee13b8@bootlin.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 17/12/2026 à 06:52, Mario Limonciello a écrit :
> Set the DRM device type via drm_dev_set_type() so that the generic
> dev_type sysfs attribute reports the device as virtual.
> 
> Signed-off-by: Mario Limonciello <superm1@kernel.org>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

> ---
>   drivers/gpu/drm/vkms/vkms_drv.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
> index f851cef4ffa68..56984725a4e5f 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -201,6 +201,8 @@ int vkms_create(struct vkms_config *config)
>   
>   	vkms_config_register_debugfs(vkms_device);
>   
> +	drm_dev_set_type(&vkms_device->drm, DRM_DEV_TYPE_VIRTUAL);
> +
>   	ret = drm_dev_register(&vkms_device->drm, 0);
>   	if (ret)
>   		goto out_devres;
> 

