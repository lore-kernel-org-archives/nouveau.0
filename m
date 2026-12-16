Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25429606A320
	for <nouveau@archiver.kernel.org>; Wed, 16 Dec 2026 10:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AL6ajVGi
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 11D1F1126C9;
	Wed, 16 Dec 2026 10:02:31 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 0A69E40658;
	Wed, 16 Dec 2026 10:02:26 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797415345;
 b=wDo0KaX0QHkJrcWSLKBEh9WZa7W8gButBAoUcHrh411L7ClIc02w6wH77eQoTfsOwQGKy
 WcvspHzAZsFwxomcFAz6F6PfUy6Qenq6S1mqf/xTfUz9oUX1E9/9bfV2nXL20QxWzULUXUx
 0sdz62YN1HWhChFZjDlD4SrYUxNY1ZLxby4vnG4gSTI9GiF/dMq+qvIEV51RtXQTfn8tGw/
 FUVaT2Jhc38r/GZmAsIfSd1ly/PISOjl97BqGTE/du/2LAzGx/q9HvGf0bKxzFVSGGeFkGX
 bhVF+7Z/IU1YiAM0l+RGL5LkeojnRMb4z+fxdI2GNS12KCAxDzdGwtYavUuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797415345; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=n/g5X++Yb8xJ43wzu2jmsVVSHxqQ6OVcEjQ02OUoioQ=;
 b=inYCsGECGCEvaUMxaSsA4RY5uvRrboaow2EeS4Ki65Q4p1Rh56kbDnXs+bvZHqp2C9x+x
 nooqzmJtoktLjNH1EPD+5eXSJwvLGmzf0wN0dRHLwEApgOBEUDcwNpKA/slBKpTRvXgWa5e
 DmfBMi7Hjupsp+AWdhPV/m/Gqns9g1SbjJJ3h48Fap4avbZjhlwJX1JVPUJjZf69guBtEjx
 AK57GAPL4fH7RcdzQCrNp4evV52g9/IplLDrPI7wbJ/Wduzu92Q1vBzgb/3ZJu4jCVN+dBv
 KegIZuQg3Iry8AeVE+5Y4wfz9VAJ2LMdRxZSzMvgb0LP0B+rRZCXx4rElHRA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 543C840384
	for <nouveau@lists.freedesktop.org>; Wed, 16 Dec 2026 10:02:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 49E8710E2BD;
	Wed, 16 Dec 2026 10:02:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 30C40412C8;
	Wed, 16 Dec 2026 10:02:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 503DA1F0156B;
	Wed, 16 Dec 2026 10:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415338;
	bh=n/g5X++Yb8xJ43wzu2jmsVVSHxqQ6OVcEjQ02OUoioQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=AL6ajVGiX5q+XLx16fyS1ORaY8hwYNE2RNJJ7eOt2rSO6jsITtWRo9tTa0Cnuk/xY
	 Nnyp2ECC10+hA2BWoIrmHszf06ChJnTTbcScWwn9zV8KdO1yMiwTPLmzsVFXwhSk7B
	 +/YxxHg59WY7cCq4YrauLWK5oLzvC7B+hJKrtEPJpcuHnG1ngB+0Wbqdc+PM4/4yi2
	 mUoyU4wqCNBPgV7RqMfUEVeC0AnkJ88yD+4Q60nQoZbCdoKbuVmD2m8wTO3kh+XIau
	 qmGe773njXfjYveA9oqNwshKoAiMITpFpsiIBxNai1TFp0phnIhLoNW4zK/qmBRwm1
	 uBEAM9QAaBVfw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 6/6] drm/nouveau/tegra: Keep the fuse clock enabled
 while the GPU is powered
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mikko Perttunen <mperttunen@nvidia.com>
In-Reply-To: <20261216-nouveau-fuse-clk-v3-6-9985d8d6ced4@nvidia.com>
References: <20261216-nouveau-fuse-clk-v3-0-9985d8d6ced4@nvidia.com>
 <20261216-nouveau-fuse-clk-v3-6-9985d8d6ced4@nvidia.com>
Date: Wed, 16 Dec 2026 11:02:14 +0100
Message-Id: <179741533463.27955.10520770394334168404.b4-reply@b4>
X-Mailer: b4 0.17-dev
Message-ID-Hash: 7SNAYYF4XMTMEJN3R27ZGRRMZLCIDWSO
X-Message-ID-Hash: 7SNAYYF4XMTMEJN3R27ZGRRMZLCIDWSO
X-MailFrom: krzk@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Thierry Reding <thierry.reding@kernel.org>,
 Danilo Krummrich <dakr@kernel.org>, Sasha Levin <sashal@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>,
 Aaron Kling <webgeek1234@gmail.com>, Diogo Ivo <diogo.ivo@bootlin.com>,
 Svyatoslav Ryhel <clamor95@gmail.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/7SNAYYF4XMTMEJN3R27ZGRRMZLCIDWSO/>
Archived-At: 
 <https://lore.freedesktop.org/179741533463.27955.10520770394334168404.b4-reply@b4/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 12:11 +0900, Mikko Perttunen wrote:
> From: Sasha Levin <sashal@kernel.org>
> 
> Since the GPU on the Jetson TX1 was enabled in commit d1b725476104
> ("arm64: tegra: p2180: Explicitly enable GPU"), nouveau often fails to
> bring up the GM20B. Either BOOT_0 reads back garbage ("unknown chipset
> (5ffefa47)"), or PRI reads of the GPC PLL time out ("MMIO read of
> 00000000 FAULT at 137000 [ TIMEOUT ]"), or the first register reads in
> nvkm_device_ctor() stall until an asynchronous SError. How often depends
> on the board; one board fails on every boot.
> 
> nouveau powers the GPU up with the fuse clock gated: since commit
> 24a15252ff04 ("soc/tegra: fuse: Add runtime PM support"), the Tegra fuse
> driver only enables that clock around its own fuse reads. NVIDIA's
> downstream nvgpu driver enables the fuse clock along with the other GPU
> clocks whenever the GPU is powered. Do the same: take an optional "fuse"
> clock and keep it enabled from before the GPU rail is turned on until
> after it is turned off. The clock is optional so that device trees that
> lack it keep working as before.
> 
> Tested on eight Jetson TX1 devkits, on mainline and on v6.18. Without
> this patch, the GPU failed to come up in 27 of 109 boots; with it, in 11
> of 291, none of them with a garbage BOOT_0. On the board that failed on
> every boot, 38 of 40 boots now succeed. The remaining failures are
> mostly a register read that stalls until an SError; wherever the console
> shows when, nouveau had already finished probing. Such stalls also occur
> without this patch and are a separate problem. The Jetson Nano, which
> shares the Tegra210 GPU node, still works (24 of 24 boots).
> 
> Fixes: d1b725476104 ("arm64: tegra: p2180: Explicitly enable GPU")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>

IMO, your SoB implies that. We do not review our own commits usually.

> Tested-by: Mikko Perttunen <mperttunen@nvidia.com> # GV11B
> Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
> ---
>  drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h  |  1 +
>  drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c | 22 ++++++++++++++++------
>  2 files changed, 17 insertions(+), 6 deletions(-)

Except that:

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
