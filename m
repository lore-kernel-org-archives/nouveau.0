Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4D6606A332
	for <nouveau@archiver.kernel.org>; Sun, 20 Dec 2026 17:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Alg/mdrk
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 6311D10F1BD;
	Sun, 20 Dec 2026 17:20:40 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 30FDD4066A;
	Sun, 20 Dec 2026 17:20:39 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797787238;
 b=j/ePcLsMurZU75jY1L4yvH5nsivYGwdHH7/EA+BV7meSxrEhPwnbhbn9vE8Ak6tHTNx1R
 eoqSILJ/z+vRjF650zwfiut+2Cs7JayR7UQAYSGxRVTVWUUie4Nw14pJmEBCN20EEg3dGvH
 BEi6xyY2qHrpXHrQP+N8xXs9SXljE/rNva4H3KTA7eGIxMbPLibPEOdvhs1m8dkPuaIlfdT
 eIi6e7Lgjg0n++XUM58I/Ad6u1m7wk9QZDCx6vQ/b+0JSWNOQoO71Y1GH03vZBCPJZ3qDT8
 KhrzmoxS+OGNYXA5QBWczqMLMJ+xm8hE+an/zx63Ft8m5l9mxrhQAMKCzn9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797787238; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=ngB4RqBxND1XWsH6tShgXqcYvMWDHZ/1nUucMIfTP8c=;
 b=QuLMHBboRQCoYDgL2kIyc+Z++ZUOmv/2BuQ4zCPg6hxb+bhRtGFJkf3MyxhaL6qzGMBUx
 icqdIqgvgcB7mJaJx7xhq4EpUO8Tt8dfQxZwHrBm4hHRGATPQHp8ZxDERaLl2yiByoneaKB
 X8dRfWCyN1xwHZhr1QthVtPEdjjXAWX7aOIbW1Rv/uv20go88PRopWPwWxs8AiLx3WsYJlw
 CWgJL0e/8fp8dBu13B4vAMP/+CqDSKw1XxxiYM0X7rZSV7Mom3NBOFnCQ/8eBT5LdPhYedq
 Lv4fah4CtEArL89ekyYIGp06rrVRsO+0L4F1pP20PuA3jtj8Y3dIfUpMwVyQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 7CFA140348
	for <nouveau@lists.freedesktop.org>; Sun, 20 Dec 2026 17:20:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id F2D9010F006;
	Sun, 20 Dec 2026 17:20:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 74E0B61B14;
	Sun, 20 Dec 2026 17:20:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E01731F000DA;
	Sun, 20 Dec 2026 17:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787230;
	bh=ngB4RqBxND1XWsH6tShgXqcYvMWDHZ/1nUucMIfTP8c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Alg/mdrkqK4s15pOdDplaDX9snTis/7/oGqnYcXq32u5iQjzHRe1CLr11mr0Pvmky
	 fYxGJLn9Mxq8lj7qaE8Kbk4pvqml5MyexvlNsXPxwEJrgmx89c0Wm20NqHzrPBxG3u
	 Na+LPf5ewOuDH9oVPWLgcO8zbxVuY7DInQBv7ctoy4Sn+WQzE2dAEp4Ic+3D3gVezA
	 oKPe3+lXbZ95MAqhTd/Y6RZLY3lzZrhEIAfryGBElhWhwOGGx6oFXTFEvPe7Rfuat8
	 9qbgmxG5ss/LPyKxRVxAS2/twXmaTr6iQhNpY9sS7Pc3khNzpTCaf7oWQENPemZGBj
	 50wLH1u5TjSqw==
From: Mario Limonciello <superm1@kernel.org>
Date: Sun, 20 Dec 2026 11:19:30 -0600
Subject: [PATCH v4 14/14] drm/tyr: report the device type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-amd-staging-drm-next-v4-14-969a3be6e3e1@kernel.org>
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
Message-ID-Hash: RQ6FWDWGU76HQGKENZXQLAXL5J4VEN4C
X-Message-ID-Hash: RQ6FWDWGU76HQGKENZXQLAXL5J4VEN4C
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/RQ6FWDWGU76HQGKENZXQLAXL5J4VEN4C/>
Archived-At: 
 <https://lore.freedesktop.org/20261220-amd-staging-drm-next-v4-14-969a3be6e3e1@kernel.org/>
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

Pass Some(drm::DeviceType::Integrated) to UnregisteredDevice::new() so
that the generic dev_type sysfs attribute reports Tyr ARM Mali SoC GPUs
as integrated.

Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/tyr/driver.rs | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tyr/driver.rs b/drivers/gpu/drm/tyr/driver.rs
index ca5ad3d85ba1b..da39adb206a74 100644
--- a/drivers/gpu/drm/tyr/driver.rs
+++ b/drivers/gpu/drm/tyr/driver.rs
@@ -148,7 +148,11 @@ fn probe<'bound>(
             // other threads of execution.
             unsafe { pdev.dma_set_mask_and_coherent(DmaMask::try_new(pa_bits)?)? };
 
-            let unreg_dev = drm::UnregisteredDevice::<TyrDrmDriver>::new(pdev, None, Ok(()))?;
+            let unreg_dev = drm::UnregisteredDevice::<TyrDrmDriver>::new(
+                pdev,
+                Some(drm::DeviceType::Integrated),
+                Ok(()),
+            )?;
 
             let mmu = Mmu::new(pdev.as_ref(), iomem.as_arc_borrow(), &gpu_info)?;
 

-- 
2.53.0

