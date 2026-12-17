Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6826E606A320
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 05:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1rS06Sj
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4E7CD112A4C;
	Thu, 17 Dec 2026 05:53:37 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 2F914406BC;
	Thu, 17 Dec 2026 05:53:33 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797486812;
 b=gEjbDn6oc1vZRfN82aO5oCoCV+4Ffqu4aDAJKVCv7R3geLC4t0jUouBuWNM5dV64o1Heh
 NHBJOShKihKvt9mZcCdvX9STFSGJpU6g6Yp4oXdKtDbFG33rbAshKXbHb+Zev5ibYH2cFNC
 /N7V9jJe0qA8D/WxN+yKxRcLKFNToNbEIRMtsl7blwlCtIeD+0p54uSdDgjDEcU0uiRDuWx
 llHsK1SmzzEff2NoTa516Kyq68T/RLEshBxkoJC/Q6dzrJnfu9Bf8OQY9NtDAYC9n+be3u9
 QppIr8kegaJ0T0SYMY0Nek2hRbYWDBEGRnRecohM7ZuJlTwtaA58PNmGrmLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797486812; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=9ljzcknyugV0VHvs7PUdfa2UaoaBsx0gc2kdvjO3Cm8=;
 b=yxDP/9mic5li79Y+h2VvwTVhQoLJlnPiAROSomNpL3yharLwWnJ0LYg7ddxSjKSj8Fkwz
 EpZGkv+3G1AGYFiWEtGxMhxoVUHBFJ4emGHrgSoiw2xwlpdv+7wFYHe84SEDIO6MGrWKz2v
 VWR0iXbwiBIGVR2dqShS2kFeNluxZoUadGqAk7MMAemIt38UMvxt9Tuzpw3PYhXHg+ZH5Pl
 QgA753sI4yiWk6y2jMZf74CXZSZAD1NKuPlZPyH2G+QFsK9xl+dIf3TpkHmCJy5XnN7vbwJ
 PcYUlQil+oBEmKU7xDOfyy4XR/97PnUp0lOlQldu7BdhKpKeC77XiA3i0wkg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 2E50140803
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 05:53:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 1D2C1112092;
	Thu, 17 Dec 2026 05:53:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 02CD4417F0;
	Thu, 17 Dec 2026 05:53:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2C191F01564;
	Thu, 17 Dec 2026 05:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486804;
	bh=9ljzcknyugV0VHvs7PUdfa2UaoaBsx0gc2kdvjO3Cm8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=R1rS06SjYb/XsJNv/i5jEOn7+Oj6gQn6i28MhfM2wcFdd3UcNVJCPG2xkJROlkBkA
	 IbqhMMqD6mzAzRgCWu/Qb1tZvfUAeYYNzf2motxQL+MpVj89ccfBPZoWvimcikQVqq
	 e758pZRIhXGtgVbX08ahX0ZOJkJjM+Wy3+exnXfx+ODqdObOQ1Ko9CZe+EzczdBNnr
	 ngTNiPZfxZ9T0JNj2dZVPvgLiuV7Ev8kCKTHOXK2PMlsFmC/bw2bGPkS6x+AveYi/8
	 lLgkHH4u3a1qG4mozsdYmpQjfwm8G1gpTHZuYNIoXMynnkerZJJzUrF5WNS4uhZLcv
	 xVZ1hX4xUa0bQ==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:47 -0600
Subject: [PATCH v3 04/14] drm/xe: report the device type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-amd-staging-drm-next-v3-4-d86f404866f2@kernel.org>
References: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
In-Reply-To: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Matthew Brost <matthew.brost@intel.com>,
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Zack Rusin <zack.rusin@broadcom.com>,
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
 David Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Gurchetan Singh <gurchetansingh@chromium.org>,
 Chia-I Wu <olvaffe@gmail.com>, Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>,
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>,
 Min Ma <mamin506@gmail.com>, Lizhi Hou <lizhi.hou@amd.com>,
 Oded Gabbay <ogabbay@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
X-Mailer: b4 0.16.0
Message-ID-Hash: LGAXAYMMCJMW4UQZ37PU7URVHMU67SG6
X-Message-ID-Hash: LGAXAYMMCJMW4UQZ37PU7URVHMU67SG6
X-MailFrom: superm1@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Mario Limonciello <superm1@kernel.org>, Lijo Lazar <lijo.lazar@amd.com>,
 Ian Forbes <ian.forbes@broadcom.com>, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, virtualization@lists.linux.dev,
 spice-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 nova-gpu@lists.linux.dev
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/LGAXAYMMCJMW4UQZ37PU7URVHMU67SG6/>
Archived-At: 
 <https://lore.freedesktop.org/20261216-amd-staging-drm-next-v3-4-d86f404866f2@kernel.org/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Set the DRM device type via drm_dev_set_type() so that the generic
dev_type sysfs attribute reports whether the device is discrete or
integrated.  The type comes from IS_DGFX().

Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Acked-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/xe/xe_device.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index 7e6027f49a4ca..a4361d6e84bc4 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -1049,6 +1049,9 @@ int xe_device_probe(struct xe_device *xe)
 	if (err)
 		return err;
 
+	drm_dev_set_type(&xe->drm, IS_DGFX(xe) ?
+			 DRM_DEV_TYPE_DISCRETE : DRM_DEV_TYPE_INTEGRATED);
+
 	err = drm_dev_register(&xe->drm, 0);
 	if (err)
 		return err;

-- 
2.53.0

