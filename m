Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2F6606A31D
	for <nouveau@archiver.kernel.org>; Thu, 10 Dec 2026 19:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsHAdx8y
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A3441112E3E;
	Thu, 10 Dec 2026 19:44:07 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 9C8E44059B;
	Thu, 10 Dec 2026 19:44:02 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796931842;
 b=LxvoW/jqhFrWzs3i6pe4m0JqDbPNa2eC2Hs5LsZsNwcMh5s2kCOr7Fn25UH5XnLQhYF1W
 x7uSmvQkciDa16rNi63XtBEb2EyiOhovAYasraK8uUf92/3PiTHtR56vyesKAOgBRU6LZ9x
 GM2i4HBSDghuHbWsIohDSJFoDOD+PKjPsUsM3Olm1WE56v0lswbUQAIVk2JDp0K5M6Fr+CI
 /lKUp+HdsPt3xkKgLGsh7T7dROSeXF2KXTTM6ubd/r4ZChCGMtdayg76Y8Q7Bn0Xc0zx1/E
 qdfOgO6atZ9UzEgybpTZdXG5Ec57NnavBUJ24OV33RmR1veB4YskZ7Dc2LPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796931842; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=vr60j/ypfIugk8AlhS4LP6ahqj33KKrMa2TUK8MB07k=;
 b=xsEux5XFhkxjPGGCugfeJHRLlk3lNdAZ4O09a6LhbEUUd/TmhM8M0ko9F9d+ajGE8CEP7
 b1X8C1QAPhPSYTsjFFgw9QuLUv16vCXj/0QMMkLpfPecp4/V/D1eZLn72kJSMnl0eeMzIjz
 B96hpLejsh+X6yfbJFRo1EUetkVxTcO7959+5GAIB1fRl+vZCpfhalg5BvxRUIypsaf+mzW
 bK4DYHF5dWw7gPCYDduYBaZWUzykNdtc8yo/xr8umcM8OZzwLFElPdBYcRHkyV+hgW9JsHN
 xKdOhNnoL5hzQPX410DLCPHo9Iy64zrPP38Cpb92vRnhDkrASiEc9e/FSy4Q==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id F2EB040141
	for <nouveau@lists.freedesktop.org>; Thu, 10 Dec 2026 19:43:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id DA4CE10EDC2;
	Thu, 10 Dec 2026 19:43:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5DF6361CF3;
	Thu, 10 Dec 2026 19:43:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA5B21F0092B;
	Thu, 10 Dec 2026 19:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931834;
	bh=vr60j/ypfIugk8AlhS4LP6ahqj33KKrMa2TUK8MB07k=;
	h=Date:To:From:Subject:Cc:References:In-Reply-To;
	b=LsHAdx8y2Y9scKz5kaoHQkId5qhpuscMLMFmjM6wzYVZdi2X/CmBpoaUi4vtJrb/B
	 qBxoDY1/4bHmdfKIGbZ+UXjvgPhH1YtbWnT0Y1HdY+MDIiZGt633Ym8ZssZIv0+xNz
	 dt1c794ftGZTQYALF0pzb2DPCvgx/Q28JTeW+gUIE3ShH7lcW7vxzYgNy99ig3RmKW
	 twX1Iw7wGvJw8N0d0UPFfW/29eaAbnuC5t1xTsSHZiC2iFZFuYzeEOu/nsZw6b2cXx
	 O4aWwM0DfK3X3XZlK1Pfakl+fvgStBXyb3enk5xQT29GqbjAPeUdHB4DJF7hb/qXyr
	 ibbqVbnjfLtXQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 20:43:48 +0100
Message-Id: <DNHB65UW38P4.R36LQBGNZ2VB@kernel.org>
To: "Mario Limonciello" <mario.limonciello@amd.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v3 6/7] drm/nouveau: report the device type
References: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
 <20261210-amd-staging-drm-next-v3-6-455f9141ea0b@amd.com>
In-Reply-To: <20261210-amd-staging-drm-next-v3-6-455f9141ea0b@amd.com>
Message-ID-Hash: FP4MS2FOAEARPZXMREMMDKK45I2KPDQM
X-Message-ID-Hash: FP4MS2FOAEARPZXMREMMDKK45I2KPDQM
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/FP4MS2FOAEARPZXMREMMDKK45I2KPDQM/>
Archived-At: 
 <https://lore.freedesktop.org/DNHB65UW38P4.R36LQBGNZ2VB@kernel.org/>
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
> Report whether the device is discrete through the generic dev_type sysfs
> attribute, using drm_dev_set_dev_type().  Chipset-integrated (IGP) and
> Tegra (SOC) devices, as reported in the NVIF platform, are integrated.
>
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> Acked-by: Christian K=C3=B6nig <christian.koenig@amd.com>

Acked-by: Danilo Krummrich <dakr@kernel.org>
