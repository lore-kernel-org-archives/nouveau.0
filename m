Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C130606A32C
	for <nouveau@archiver.kernel.org>; Fri,  4 Dec 2026 06:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxiBVnU/
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4471D112B53;
	Fri,  4 Dec 2026 06:38:48 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 2941D404B0;
	Fri, 04 Dec 2026 06:38:43 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796366322;
 b=MevYWmhZGHDeSE4WPJ1T6W/Pk7Un0dftOqJ4pMgDxv3317GzJ+V+F5RK8oYybhlR1fKgp
 lk6njNo4tUp/0mzJu3aHDWwk7ZQK+kojaxlG05mdtOT1GRfA9Ehuw+gYivmpZ5GZK+Ge/CV
 v4A75NicdYMcNY/2LFsWc7MnDEU864YKJAYgXLNwFTPPnYapHejos3S1YcA1uUSwbrLxewL
 X7KxWc+ue/XkN5CGx/E7A634jOk/NVr1J+MumKssUzPG5j63jQjd3+3gLFUe7eK2Dap+jZp
 qXCinw/eISpuR9KMJj7g584rRJ1mqc+CM1NVPcRJwku/CYteuVzZwlBGdFBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796366322; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=HFyiS/rz0OPLFjeawl68HeDWFiOa2NOC5c0NKMe6KU0=;
 b=jRFyKAiTVr+mLrnTHZzOgyuwn2IITl+/ehpG/u8xux1uXNhOc8Nw6owUtPy3kbksTV4tn
 gcAzMEQtcB6wgnFeooKGj106pe4vO0MlAXmJAm9i2lkAdUCrfjdt7Jgl3fjiWzlQOmJLiMM
 exE3ivniUTZTuY+AWVbSzQRHoKiNlOJataaWIFESS5sVwfRWV6NG+oRQ+aAbdxRb5ObNnO1
 X7109bm3eUClUan2vHr10BrzYOEjYjEpjwxml7JppKCUE56WqmILC3aIW5i3YIGjxMdDHLV
 gNbXGKj9r2Xe1pjPAxRWQFsA8OlfHCtlVlY7ALBwEZhM0aa06lkfyx/9FMJw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id ED5B940463
	for <nouveau@lists.freedesktop.org>; Fri, 04 Dec 2026 06:38:39 +0000 (UTC)
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com
 [74.125.231.201])
	by gabe.freedesktop.org (Postfix) with ESMTPS id DB5031129CE
	for <nouveau@lists.freedesktop.org>; Fri,  4 Dec 2026 06:38:34 +0000 (UTC)
Received: by mail-oi2-f9.google.com with SMTP id
 5614622812f47-57f0b8669c7so330096b6e.0
        for <nouveau@lists.freedesktop.org>;
 Thu, 03 Dec 2026 22:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366314; x=1796971114;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HFyiS/rz0OPLFjeawl68HeDWFiOa2NOC5c0NKMe6KU0=;
        b=ZxiBVnU/u/vvl9nH7sc7JrgpEnJScS74qpyutAMeVL0XVgvz6mVM7UCydzyLoeoy5B
         kXy0zsjmNHfprzz8Gu57JLgfYFqXmK1A0ZA/EHuq8lqprGbE3GD2D3luLBJAJT1zZBL8
         ohI8TWt77Fz1fkusG7WvQTIWvPZ7lCPcXc6Hu0Ax1laUBQmiEpm5WROcF6Mc4y0MHO6I
         pn++X/m21h6FRu+hwBgXCf1b47KibZgqcL6+apCAba49kH8fllpYDz7BNAkf3cVkV5/N
         YFEP70/4X17gY2QHVZP8c6r42wo7K5bcGpgDA4ilAFZiGAzgmCB1YYEkVXwM4a22JhPH
         Pa1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366314; x=1796971114;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HFyiS/rz0OPLFjeawl68HeDWFiOa2NOC5c0NKMe6KU0=;
        b=whd6uN6PkayvcF/z9i7h6jCUtAlF2Mht367P/C3L0Bmhvsz+OY9CPznfOWAD2+h4Es
         job0gHaMWtLELHHc9n2t6RovU97djcY6AOWz8CtmEoE5FnY2IBM8Pju/br+L8YC/DYQ1
         JS7u3bjFVjw4AgmGo+NjilWIMq/DzOW3qsuBJ67StkxKezayeeOXsHWrD8U/54NQssdR
         pmihCKPfthlyp6Oan2gBg0Ha+j3d7pWkDLZoZQk9O9u+6pelbUjFWXTY4qudUm35y4N6
         DsjsSOQI64vnh9TvFBM+6NzpnGJWcY3ucJ0qv4JqsiA/AvvNgw82fMD0Nbdq/d54qN5x
         yJfg==
X-Forwarded-Encrypted: i=1;
 AL+hErFzV25J5qCn3wvsHlKJWreP6JVgAqKFTNy6AbdJOmvw7Jq2sbjseaN6kTbwiKtOOUueBpcrxm9Q@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/+KV1Vye34XgeGEp1sY4E5rR+hbfbmhtNsWW0DPev4cDLUCvRr
	XMdyihRQacdgooHyKAFlLb7tQqZe+bDWr7icrHeMLXrczOT2rBYXetnU
X-Gm-Gg: AZFdTZewq0SDSJHvTiuCYE1efWOTTH7AMP9Qbs/mbp7o6yF8029a1APSU8DfTwSmBoH
	Uj1v7rZ3SQjnX4lmnrY5XmseZ7UleLc/xC6rue1e9J5pdwKX3+dIHZDR+58uTFyXwAh0TzCa/hn
	Ab1EBdFVx32ug+zouQqNXoUl8jgq2BdS9184rC1N3fBZq5hs4tgIevdnSuxllRdI0grkioHudRo
	6dsQk4zv33HJEY15m9KJEduyUghVUaU6wMo7P6AZS3p4mAmzR83hCKE0sjlNntopfHJSE75USAJ
	+YuzSvgQuXGHHe26qjwTXaIoeoIKjeYsyi8hAmR1NhHoImJCXJoSX6nvOO8qSi8dEPzn/YUpSIm
	9U80hrf1WkeHPigqy6iYtwSuIvuxFGLCI4UJIwaBhkqbJlSZoNJT65TVM8kgpmpbYS1ZCFwo75E
	FIEtpqb4UkTCJrVIc6mAyxBi4p2nZ/zXnbgOP45y4Kmvw/C/vpmpP3mFuH8sVTBtmlzqPN8CsbI
	FQRdLS5atD5Re3Tu0X6HnTfWKrvR7ez8pGjFFzhL3sEsF6RI+61wm+abHV6MT0yloVFF4gXvXjd
	QorWd+/ZatzLL8OeKUY4tupmIVcie0dX
X-Received: by 2002:a05:6808:4f65:b0:503:8f9d:f11b with SMTP id
 5614622812f47-57f20831665mr1159128b6e.43.1796366313866;
        Thu, 03 Dec 2026 22:38:33 -0800 (PST)
Received: from [198.18.0.1] ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id
 5614622812f47-57f1f6ae158sm966683b6e.10.2026.12.03.22.38.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 22:38:33 -0800 (PST)
Message-ID: <e9786434-4f92-47ae-9bc1-9575c41cc7d2@gmail.com>
Date: Fri, 4 Dec 2026 14:38:27 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/nouveau/intr: do not unmask hardware interrupts while
 unarmed
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich
 <dakr@kernel.org>, David Airlie <airlied@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>
References: <20261129053008.70733-1-cyan2254650260@gmail.com>
 <b59b4034927ee1a67529b4f952e0e9fb3b66a9e6.camel@maintainer.cc>
Content-Language: en-US
From: Pufan Jin <cyan2254650260@gmail.com>
In-Reply-To: <b59b4034927ee1a67529b4f952e0e9fb3b66a9e6.camel@maintainer.cc>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 4TZEIC3MFIS7V7VVO5HP2BFWPSPMYRQI
X-Message-ID-Hash: 4TZEIC3MFIS7V7VVO5HP2BFWPSPMYRQI
X-MailFrom: cyan2254650260@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/4TZEIC3MFIS7V7VVO5HP2BFWPSPMYRQI/>
Archived-At: 
 <https://lore.freedesktop.org/e9786434-4f92-47ae-9bc1-9575c41cc7d2@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lyude,

Thanks for taking a look! If you haven't pushed this yet, could you hold
off on v1 for a moment?

After sending it, it turned out that the two extra changes in nvkm_intr()
actually have some issues (flagged by the Sashiko bot): calling
nvkm_intr_unarm_locked() when !device->intr.armed can hit BAR0 MMIO on
a shared IRQ while the GPU is suspended in D3, and can also race with
nvkm_intr_dtor(). And returning IRQ_HANDLED in the storm path would
defeat spurious IRQ detection on older cards that don't have a .block
callback.

Neither of those two hunks is actually needed to fix the TX2 IRQ storm
anyway. Only guarding the allow/block register writes on
device->intr.armed is enough, and I should add a Fixes tag too.

I'll test the trimmed-down v2 on my TX2 and send it out soon. If v1
already went in, no problem at all, I can just send a follow-up patch
to revert those two bits.

Thanks,
Pufan


On 12/4/26 10:05 AM, Lyude Paul wrote:
> Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>
>
> Will push to drm-misc-fixes in a bit
>
> On Sun, 2026-11-29 at 13:30 +0800, Pufan Jin wrote:
>> During device initialization in nvkm_device_init(), nvkm_intr_rearm()
>> iterates through all legacy subdevices and calls
>> nvkm_intr_subdev_add(),
>> which in turn calls nvkm_inth_allow() -> nvkm_intr_allow_locked().
>>
>> nvkm_intr_allow_locked() directly writes to the hardware interrupt
>> enable registers (e.g. PMC register 0x160 on GP100/GP10B) to unmask
>> the
>> subdevice's interrupt, and nvkm_inth_allow() then restores local CPU
>> interrupts via spin_unlock_irqrestore().
>>
>> However, at this point, device->intr.armed is still false because
>> arming
>> is performed only at the end of nvkm_intr_rearm(). On platforms where
>> the GPU interrupt is level-triggered and directly wired to an
>> interrupt
>> controller (such as Tegra GP10B using GIC SPI 70), any pending
>> interrupt
>> assertion immediately triggers the top-level interrupt handler
>> nvkm_intr().
>>
>> In nvkm_intr(), because device->intr.armed is false, the handler
>> bails
>> out early and returns IRQ_NONE without reading, acknowledging, or
>> masking the interrupt source:
>>
>>    spin_lock(&device->intr.lock);
>>    if (!device->intr.armed)
>>        goto done_unlock;
>>
>> Because the interrupt line remains continuously asserted, this causes
>> an
>> immediate, tight interrupt storm (100,000 unhandled interrupts),
>> leading
>> the kernel to disable the IRQ line with "nobody cared":
>>
>>    irq 142: nobody cared (try booting with the "irqpoll" option)
>>    CPU: 0 UID: 0 PID: 361 Comm: (udev-worker)
>>    Hardware name: NVIDIA Jetson TX2 Developer Kit (DT)
>>    Call trace:
>>     ...
>>     handle_fasteoi_irq+0xe0/0x180
>>     gic_handle_irq+0x3c/0xc0
>>     _raw_spin_unlock_irqrestore+0x18/0x40 (P)
>>     nvkm_intr_subdev_add_dev+0x6c/0x88 [nouveau]
>>     nvkm_intr_rearm+0x138/0x1f8 [nouveau]
>>     nvkm_device_init+0x118/0x290 [nouveau]
>>    handlers:
>>    [<...>] nvkm_intr [nouveau]
>>    Disabling IRQ #142
>>
>> Fix this issue by:
>> 1. Only writing to the hardware allow/block registers in
>>     nvkm_intr_allow_locked() and nvkm_intr_block_locked() when
>>     device->intr.armed is true. While unarmed, only the software
>> interest
>>     mask (intr->mask) is updated, and nvkm_intr_rearm() will program
>> the
>>     accumulated mask under spin_lock_irq() when arming the device.
>>     
>> 2. If an unexpected interrupt arrives while unarmed, explicitly
>> calling
>>     nvkm_intr_unarm_locked() in nvkm_intr() to silence top-level
>>     interrupt generation immediately.
>> 3. Marking ret = IRQ_HANDLED when unhandled interrupts are blocked by
>> the
>>     IRQ storm mitigation logic in nvkm_intr().
>>
>> Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
>> ---
>>   drivers/gpu/drm/nouveau/nvkm/core/intr.c | 9 ++++++---
>>   1 file changed, 6 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/nouveau/nvkm/core/intr.c
>> b/drivers/gpu/drm/nouveau/nvkm/core/intr.c
>> index f31aca949..0397a630a 100644
>> --- a/drivers/gpu/drm/nouveau/nvkm/core/intr.c
>> +++ b/drivers/gpu/drm/nouveau/nvkm/core/intr.c
>> @@ -91,7 +91,7 @@ static void
>>   nvkm_intr_allow_locked(struct nvkm_intr *intr, int leaf, u32 mask)
>>   {
>>   	intr->mask[leaf] |= mask;
>> -	if (intr->func->allow) {
>> +	if (intr->subdev->device->intr.armed && intr->func->allow) {
>>   		if (intr->func->reset)
>>   			intr->func->reset(intr, leaf, mask);
>>   		intr->func->allow(intr, leaf, mask);
>> @@ -120,7 +120,7 @@ static void
>>   nvkm_intr_block_locked(struct nvkm_intr *intr, int leaf, u32 mask)
>>   {
>>   	intr->mask[leaf] &= ~mask;
>> -	if (intr->func->block)
>> +	if (intr->subdev->device->intr.armed && intr->func->block)
>>   		intr->func->block(intr, leaf, mask);
>>   }
>>   
>> @@ -172,8 +172,10 @@ nvkm_intr(int irq, void *arg)
>>   
>>   	/* Disable all top-level interrupt sources, and re-arm MSI
>> interrupts. */
>>   	spin_lock(&device->intr.lock);
>> -	if (!device->intr.armed)
>> +	if (!device->intr.armed) {
>> +		nvkm_intr_unarm_locked(device);
>>   		goto done_unlock;
>> +	}
>>   
>>   	nvkm_intr_unarm_locked(device);
>>   	nvkm_pci_msi_rearm(device);
>> @@ -215,6 +217,7 @@ nvkm_intr(int irq, void *arg)
>>   					nvkm_debug(intr->subdev,
>> "intr%d: %08x\n",
>>   						   leaf, intr-
>>> stat[leaf]);
>>   					nvkm_intr_block_locked(intr,
>> leaf, intr->stat[leaf]);
>> +					ret = IRQ_HANDLED;
>>   				}
>>   			}
>>   		}
