Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D207F606A31F
	for <nouveau@archiver.kernel.org>; Wed, 16 Dec 2026 10:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaCS9MVM
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B830B1126C2;
	Wed, 16 Dec 2026 10:01:38 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 9EF5440658;
	Wed, 16 Dec 2026 10:01:33 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797415293;
 b=wc5jxHMTcXy1/PvdkRJmiQixbXob7R5CNcfrMy3a1tLT75Dj3h/+oV1Rj4gcZmmZterrN
 VLk0rmnUrBKZwxYMLvKN2dpKuY0oKg0T9FtG35prftyIPbtWu+mfl5qubr/VIEOn7TqwxcB
 zezIMP7HvKA27rdd1w7ZSATM3C/mBgF++Kj70omLdC/RJXM2lmIwOGORAf8sfttTDcD7ZFV
 xWIJ7yNqFw+wsQdz/+D8Be9Cz4120tUk53CktsP38pyeoV2bK8v5W34R7AcUiKGY2h1cx80
 yJuS0RtquhQWmNMu5dUn0r8nQL06/pf0DiXGlDaUe9qtXInto9uIAsWYomsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797415293; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=uUtRWh7k6s0GYDh8U/qwNZcTelYhVazHG0wfN/RvBns=;
 b=wh9b0EVpVIWeqXDD+gRIwZz6HcrZNju0oJo8n2aZbHxaJ4iFpRv+3szQd3VM5AMlb16Ta
 f2BDzLZBuWarz058PyJCJzOGUpzLv7ZTvRHpgObGLwVwS69Z+DmQe0mswjxUsgnZlcd6331
 RxSPgUiTQ/3RCVeFEULugWci1teCQs9HfNyZOFwebaZ9bwCO/KLehhrjrbzDM3g4S7NNROb
 YnTw/MK0MDRdMNNZcshkk+CgCqu987VBJlT4OD8af5vVqAHuuSWoQcyctUEHwulGw0QQJOn
 20DeyfPac1d1Qzb+2pDcGHkGbRs5ayC0yhZKHrBKLY3Qzc3w61Zn5WZ+pVfQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 0613440384
	for <nouveau@lists.freedesktop.org>; Wed, 16 Dec 2026 10:01:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E4B4C1126A8;
	Wed, 16 Dec 2026 10:01:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8AA1042CEC;
	Wed, 16 Dec 2026 10:01:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F2F11F00936;
	Wed, 16 Dec 2026 10:01:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415285;
	bh=uUtRWh7k6s0GYDh8U/qwNZcTelYhVazHG0wfN/RvBns=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=SaCS9MVMdD12Eo6YRhRnQnHJ8APQKedYb7uTvsYkls2p1PvculyEMw/6Q2byDmNkl
	 sVPydHhShK/nH5taKJUFI3fCBxOlsCEGG3d4cyX/dlapxJlbTzo1aVuotLJHRdexBC
	 vz/bFWhpJh5jYfG+Y1hVXG4rQWoLOSKmEY9XPEF/a7/LUU3e/tdnXDeJ+/Wy60LQo0
	 x1EgHFyqq/++n4vGNZofOL7w0ZkwMRH/DxcJFEQvseYcKOwWViLp/hLt33mfGT4Q66
	 076TL5VtLGlHBEKXbzrfJMtQBYtXRropwLs94FxrjWRWGs5gYH/QWY/HxrBKKAyfUa
	 p0UP0Ha+qo4TQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/6] dt-bindings: gpu: nvidia,gk20a: Require the
 fuse clock
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mikko Perttunen <mperttunen@nvidia.com>
In-Reply-To: <20261216-nouveau-fuse-clk-v3-1-9985d8d6ced4@nvidia.com>
References: <20261216-nouveau-fuse-clk-v3-0-9985d8d6ced4@nvidia.com>
 <20261216-nouveau-fuse-clk-v3-1-9985d8d6ced4@nvidia.com>
Date: Wed, 16 Dec 2026 11:01:22 +0100
Message-Id: <179741528213.27955.6364819737692268504.b4-reply@b4>
X-Mailer: b4 0.17-dev
Message-ID-Hash: VIV46QPWSHZLWNDEKE3WWJ6IGAWVAYLV
X-Message-ID-Hash: VIV46QPWSHZLWNDEKE3WWJ6IGAWVAYLV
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/VIV46QPWSHZLWNDEKE3WWJ6IGAWVAYLV/>
Archived-At: 
 <https://lore.freedesktop.org/179741528213.27955.6364819737692268504.b4-reply@b4/>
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
> The GM20B on Tegra210 often fails to initialize unless the fuse clock
> is running while the GPU is powered, and the GPUs on the other Tegra
> generations are expected to have the same requirement. Tegra194 already
> describes the fuse clock for its GV11B.
> 
> Make the fuse clock required for all of them, and list the exact clocks
> for each GPU instead of allowing either the reference or the fuse clock
> as the third one: GM20B takes the fuse clock after its reference clock,
> the others take it after the GPU and power clocks.
> 
> The nouveau driver keeps treating the fuse clock as optional, so device
> trees that lack it continue to work as before.
> 
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> Co-developed-by: Mikko Perttunen <mperttunen@nvidia.com>
> Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
> ---
>  .../devicetree/bindings/gpu/nvidia,gk20a.yaml      | 54 +++++++++++++++++-----
>  1 file changed, 42 insertions(+), 12 deletions(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
