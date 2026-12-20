Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCA0606A332
	for <nouveau@archiver.kernel.org>; Sun, 20 Dec 2026 17:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1dR3lJ6
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 288D210EC38;
	Sun, 20 Dec 2026 17:19:52 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 4EF0440804;
	Sun, 20 Dec 2026 17:19:49 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797787188;
 b=G/iRik34n5tk5KfyXKBRRHGDr/VuSaBgKpWLRAlFMgNc5annWimMZwh7uAoK8pAWyrTPi
 gn6TsQPjAXPO0uXpzzeKQ9znLBNGnX+B/j5LeV1ZkeWixfMiQpthwq7K/j+X6Djj+U+ffOd
 h4mtTd5Ya2JF8Kk1oRwhINruuEXgO8O1tqnU6RUk7MeDOVGaWvvOZYGFeh2z1hP+3PdgSJq
 mudmuYCzg4trVppgEu5/p4tU7KrS5You0ukBwLYIN6MPrMDT2z2fFAQen1eJRoYVwHFfzNZ
 MR2yQ/JoEo+z0/bR6OgEzj17VXqEC9o6CRomNpAGR+FWwjOkE3BdPSkDy7aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797787188; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=t+pOVzAotMdbHYWL21enAWDVUnUxDC+b7GcP7BZHWd0=;
 b=Hka0hPf7Ei1aNEbGX5QvzMGVI6rAVBDXylyZW+v5bkykhGFkFO633UacblRJWj8BZjhoF
 kk5x+9m3N64HB/aZntEYsVsxyCvHcjzgUZqDZWXHEynGPpd9YfXCNwtkNBCmn6ytD/8fW6T
 2QCxtvmcC9qmnW84PSGD5vi4MZU9wsbCdib1rrjU9Chku+Bts9LeAclqcuQjlymtnB7PBhu
 L73Loz6bwKC1KjpIM0eJqFTKlkogwSRlgQoqO9rF3kpoanGqgmMxrjvRNTcMW8JEmBgwW95
 tiV2DUtVstq88ePkGctboAFhmCJOnY9zqZFSa1OqehWyX50v29ViEU6T20XA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 9D969407C5
	for <nouveau@lists.freedesktop.org>; Sun, 20 Dec 2026 17:19:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 79B8510EC26;
	Sun, 20 Dec 2026 17:19:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 19A0D40630;
	Sun, 20 Dec 2026 17:19:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8D791F000D9;
	Sun, 20 Dec 2026 17:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787180;
	bh=t+pOVzAotMdbHYWL21enAWDVUnUxDC+b7GcP7BZHWd0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Y1dR3lJ6DCuzT8ysjXDkXAlqdqVhJKUlTbDCEhNQHhVQd0wpJ+9W264h4rRqlbqsl
	 Q7hDJtHu0tw20rFGqkQg4Y9eA4NqoH7cpXqiZabDLITrIH5Xla7JxTfslTacd0nW1B
	 GsNY3jEGMYhdX77yDbR2ULOMh1mNZmRdApHWx3HKMRYEaKEKgpvrrxm9rI8ECqWqU3
	 COlqY94ozic0pdQ/wH/1szVMBij8KUsH4EbTHjifpFomui8q5Bj52FxXHaauzikcZB
	 WWvQgEhe/LDORz+eZFsTYRuaNE4gI+C1rZUsk6yeyfiBMymrIZW/xqPZhGRUCS+LSB
	 Hyk+icWp9GCyA==
From: Mario Limonciello <superm1@kernel.org>
Date: Sun, 20 Dec 2026 11:19:19 -0600
Subject: [PATCH v4 03/14] drm/i915: report the device type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261220-amd-staging-drm-next-v4-3-969a3be6e3e1@kernel.org>
References: <20261220-amd-staging-drm-next-v4-0-969a3be6e3e1@kernel.org>
In-Reply-To: <20261220-amd-staging-drm-next-v4-0-969a3be6e3e1@kernel.org>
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
Message-ID-Hash: 323Q25GEIYRLYQZ6XTO4TRVVFZA6CHJB
X-Message-ID-Hash: 323Q25GEIYRLYQZ6XTO4TRVVFZA6CHJB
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/323Q25GEIYRLYQZ6XTO4TRVVFZA6CHJB/>
Archived-At: 
 <https://lore.freedesktop.org/20261220-amd-staging-drm-next-v4-3-969a3be6e3e1@kernel.org/>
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
dev_type sysfs attribute reports whether the device is virtual, discrete,
or integrated.  The type comes from intel_vgpu_active() for GVT-g guest
vGPUs and IS_DGFX() otherwise.

Acked-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/i915/i915_driver.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i915_driver.c
index aeb7b24c81c8b..4a898e0d58d6d 100644
--- a/drivers/gpu/drm/i915/i915_driver.c
+++ b/drivers/gpu/drm/i915/i915_driver.c
@@ -613,6 +613,13 @@ static int i915_driver_register(struct drm_i915_private *dev_priv)
 
 	intel_vgpu_register(dev_priv);
 
+	if (intel_vgpu_active(dev_priv))
+		drm_dev_set_type(&dev_priv->drm, DRM_DEV_TYPE_VIRTUAL);
+	else if (IS_DGFX(dev_priv))
+		drm_dev_set_type(&dev_priv->drm, DRM_DEV_TYPE_DISCRETE);
+	else
+		drm_dev_set_type(&dev_priv->drm, DRM_DEV_TYPE_INTEGRATED);
+
 	/* Reveal our presence to userspace */
 	ret = drm_dev_register(&dev_priv->drm, 0);
 	if (ret) {

-- 
2.53.0

