Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428B5606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 15:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2bagN/r
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 265CC1131C5;
	Thu, 17 Dec 2026 15:31:42 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 2A8434065F;
	Thu, 17 Dec 2026 15:31:37 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797521496;
 b=ig2I15pQFF5hw/I/jo0vro60MPiVdttnhDRAzPLvzgABOYvqyGHMvLlVx47Pdd+NoYsNd
 p4JSXvwc4mib/aL0AANO2dq1bQnWf2c0pPwHOdHSl6zbbt2zHXl8ThOkMhAKUVXhNCnUu7A
 rT3RDXPFIS3Gwxx0AtW1dej0Ab0Vm6T0l1r5wMtJ264Br544ce7RCJjzoB0IPegl524re/s
 2eWauype3K9276sSzb7SAQzv7oaH5eK7lFnnC0jLdyXRPcNugXP7SfLM68KuBhbzVgdTa4O
 wRrJRKpcbIOfwA6v62izU0kv9EPvEYImCKqCpaNXpiNAvtnX+GdE2spyyQAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797521496; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=/UKM9VwzFTjXoBLq2a8vSWUOGrVzo0mpSrz3Za8a65M=;
 b=yj/gFun9dOwQzkw/gkFkVhZ/epkuEySoEYAyvKqatufqhZmPQOfp201h9uszUtxvonesb
 9OsCiqwigBtYZDczEAilodmVT9Y+Lp5bmhRPsJM5SOK4Khs+EMNIWr0/6nPFqnaVEHjoSlZ
 O++K4bl2r/oUmNeNP63KtwYs7VTdf1HZM0dfAEbvMl/7bVW2MSVoajE/NdS6X49rnmEQWco
 2S+emKZUM0Wn8k3swoxbbINJYkIlVxPQsBjSMHVrwEii/fsq5srwI2+sjYpaJI5eX8rakHL
 hbkzlA6LRYINcL5juKbINMyXmv5A/22cvN0IFubkyHl5nvsoeMrkIXdm9NMg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id ECE37403C3
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 12:26:39 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
	by gabe.freedesktop.org (Postfix) with ESMTPS id DB617112FAA
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 12:26:34 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd86ee2b3cso5477175e9.1
        for <nouveau@lists.freedesktop.org>;
 Thu, 17 Dec 2026 04:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510393; x=1798115193;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/UKM9VwzFTjXoBLq2a8vSWUOGrVzo0mpSrz3Za8a65M=;
        b=k2bagN/r2U0XuZJcRVCkVVEXz1tLOH/D9kzMbSpdrmVAttrbjKzvdNeJ/rCqQcy6Ox
         cFZdUmzTvNy34KhVMgJqZf3tADpGfb3AS1VN1gBJOaLcQeTPoKnMQIfVHI4hyP76Rpda
         WvlajJrw02hCg3RGdrDwy3+ba97kLIibxbTrhKeGS4iAXT0tx14mBwlI+vfVGfXh9Mrm
         uKwgVAk2+yYUjv+Gox+abBiFQDxmIuv/7D3C1Gla1XVarRM/RHYhgba0jpLVYjJj6ErK
         p02bHA4dnY5kfWgbMmP+efRE5n3f4hQWm/hPLSCj3IJdcAPOtJIXQ+tCzTwGWf1itp88
         JkxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510393; x=1798115193;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/UKM9VwzFTjXoBLq2a8vSWUOGrVzo0mpSrz3Za8a65M=;
        b=2BI2nmkek7O/1OXZxs3QJolzRSfh/4DF4tC3w4pqKt7ohCxDCrFiaRl+eY+JUdgVi5
         NjH6eKPL9HPAKwCRDAgWCKsD+mwk7wTm8smVhzI60zYQcYBfp48LD+bM5J9drRnpYmZZ
         xFcDrxF/g1UJ/6273hP0Wj1jHyLTmEW/xOxnoYqZSp+T5MBf7FY6fhSNg5dXOx1dY1a0
         zxEGU25j3xMgRZV1hLC1fodntMMUxmQOtxBofEl3CQiLJDcsy6yGenkwT40qzqBLPcM+
         G4JszDs4tP5snhPniAHALAMt57w9RDERBLFcQ6x7+YWVl7lRR537PkS6Vx+hCn2DWKrg
         4jCA==
X-Forwarded-Encrypted: i=1;
 AL+hErHO5lxGBUhzqk1sba2O5S7FnIXqDyBLxiZGrg59lfhTJ1WuScRv9ji3dvrrpe7l4V9sEz6B4E3m@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHIvxLv5SWBbCzsZEVqqiH2i2zswzGR07cNRkZEMG8ycFxete6w
	wYO0U1zprzL9oSfyf1e1aX9J18tuLMaEm2LmQO2Ep8LfgLexT04gFTyu
X-Gm-Gg: AZFdTZfb0/tSpk6b0a0aN8lqbVntIto44SvdTtu9CU3kPOuLIA2mgsEwuUE/qlIO62l
	jCJHkl4lOEDEotUd0thdnyT49m2BeDgQxTaP58hCB+z5mMTaRlukxG5fJHGWbUmneSwIbKLw0Bx
	6lkoVetqRulUqGbBZJSqfLTsQR9vZsjxY6nBtxDMHcRQzthzCN9s76IrIBNEIFMP0fw+7PrKBP+
	fek9p2Lu08ZzdzTe+5WZMgXJjEzNlfobpjMwq1SXwApG9bjV9C2IqAvf5s46nIKhcHW9t+Mxrkr
	0RDBxfNYXm8AY4hBlDiXfYmUzuDkw56/SdZ2H6zgzZfVpIXUv5IXvu9DE6WQNJA6TK3Ltu3y0ZC
	I0K2CkdlTmrUdGbdnPik0R4IqfQAWfblTATEonG5NS2TuDnDqQqpPHjbaWt1JIZzHkx6VCuzLgK
	woJ7Fu630qm/9QxNtbiT2wQj/u6rlK60TQxW+8wgjbIEwS+zkWa8YcTuNxpuRghGc3hohhfwzgu
	02RCFwtJ+6fTAZ8SoWMI6EPAd61ExQl5wYrZS8wdDRJn9hgnWNHsgfTnTz2MyZReoUxZLB67Qkh
	yU31xgjozb4udCS+QrUymZnzfrOPKPmXN4RRz8KzuwsttMDGcwJdvQ==
X-Received: by 2002:a05:600c:384f:b0:4bb:6814:7391 with SMTP id
 5b1f17b1804b1-4bd9e116e16mr32399125e9.25.1797510392944;
        Thu, 17 Dec 2026 04:26:32 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5bf52882sm12613559f8f.32.2026.12.17.04.26.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:26:32 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Mario Limonciello <superm1@kernel.org>
Subject: Re: [PATCH v3 10/14] drm/vkms: report the device type
Date: Thu, 17 Dec 2026 13:26:14 +0100
Message-ID: <ayPU3gowgWOdwRrv@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216-amd-staging-drm-next-v3-10-d86f404866f2@kernel.org>
References: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
 <20261216-amd-staging-drm-next-v3-10-d86f404866f2@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-MailFrom: oaroraetimis@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: VZJ6KEPTSBTPMZIOAHQMKORLGYUZNJ6S
X-Message-ID-Hash: VZJ6KEPTSBTPMZIOAHQMKORLGYUZNJ6S
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:31:34 +0000
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Danilo Krummrich <dakr@kernel.org>, Zack Rusin <zack.rusin@broadcom.com>,
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
 David Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Gurchetan Singh <gurchetansingh@chromium.org>, Chia-I Wu <olvaffe@gmail.com>,
 Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>,
 Melissa Wen <melissa.srw@gmail.com>, Min Ma <mamin506@gmail.com>,
 Lizhi Hou <lizhi.hou@amd.com>, Oded Gabbay <ogabbay@kernel.org>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
 Lijo Lazar <lijo.lazar@amd.com>, Ian Forbes <ian.forbes@broadcom.com>,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 virtualization@lists.linux.dev, spice-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/VZJ6KEPTSBTPMZIOAHQMKORLGYUZNJ6S/>
Archived-At: <https://lore.freedesktop.org/ayPU3gowgWOdwRrv@Oarora/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 11:52:53PM -0600, Mario Limonciello wrote:
> Set the DRM device type via drm_dev_set_type() so that the generic
> dev_type sysfs attribute reports the device as virtual.
> 
> Signed-off-by: Mario Limonciello <superm1@kernel.org>
> ---
>  drivers/gpu/drm/vkms/vkms_drv.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
> index f851cef4ffa68..56984725a4e5f 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -201,6 +201,8 @@ int vkms_create(struct vkms_config *config)
>  
>  	vkms_config_register_debugfs(vkms_device);
>  
> +	drm_dev_set_type(&vkms_device->drm, DRM_DEV_TYPE_VIRTUAL);
> +
>  	ret = drm_dev_register(&vkms_device->drm, 0);
>  	if (ret)
>  		goto out_devres;
> 
> -- 
> 2.53.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
