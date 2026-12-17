Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D77E606A320
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 05:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AG3W8ur7
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 1581E112D2E;
	Thu, 17 Dec 2026 05:54:15 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 1BF90406EE;
	Thu, 17 Dec 2026 05:54:13 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797486852;
 b=WGD2+6URjrjDt4T4X2R2g4gP1ENMR7VYXX9Po2tDN+/qNibC3Vy6XlMdvdRVkJljGUYCi
 RdPaIjK06SHoSZwOl6NfisHbRjHI+WsRIu062OjgAbWvF+5SbYgkNgMvdyH3Bw8ck9yJsuz
 rzlF9VRSpzJgwNxoDZ/jwueIx04khHr6B2CqJIxorQiqY5sN99BWSC/YUEue0kyROKEGehN
 Zue8hrNQkM8274ggKn7nQEdMODmcMfnkt7gRpGwvvX31XSgvZAF73QWU/rxWfyQhMRQE3th
 KLhOUxvuOebdcglUDCAmCpecmO2cGPrNDYcm3PzcMULYOY476JVj3tS0DxdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797486852; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=sVuyQrfQDjW96xgHM4FUlvj0tMLdVggF/b7PMB7uWUk=;
 b=SLEMqz63MdQna0dckgqaQhzUmxH+6CIjwqs9Wu9peCfKCxDTEDQVliKLV2iFNYwgryKPk
 pGLi1ChaRdXPwAr9GEaiVH8Wnig5AbajJyRaJlw71Zpo4IAF/ajNUVd1oiqqls/qnXt40sq
 7F9Ia7RawoE1vuD3utN/YmLWWaxqRWnQD6Ziyo5HyZzw5KTeI39IwEeNCbhazfvuZUx18lX
 MyiQNX/4w2rbz9v0fWtupo8orsSgzmURTWfAMaW2MWTGjtIVHbhOPc5PbGDpnSqYqLjhKud
 pNpxBWr5dpy4jbTqo1PclVtXJ4uaspitpSCf/8AtgCTAMTq9kOfrxVdTH0oA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 1B0D2403C3
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 05:54:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0B35A112A47;
	Thu, 17 Dec 2026 05:54:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E490F4327D;
	Thu, 17 Dec 2026 05:54:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E0B31F0156F;
	Thu, 17 Dec 2026 05:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486845;
	bh=sVuyQrfQDjW96xgHM4FUlvj0tMLdVggF/b7PMB7uWUk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AG3W8ur71cDHJWREtVloY86hqCUr9NswLhF288gKqKL4sSy+I8jM3biLpY4kfiEa7
	 SlLPzSbQ4YNYv6phqwWquZ2Llkmtw6/Y2il4tsspTwkL/QSZU9F76fRctzjfQvgvFF
	 V/UhDQtBL8dtgJB0fOa+qmf3AWjvXi2GJ/XEdNVUmAMCs0j5zog4ym9IDJq0iw3FnN
	 ZfYLsNk3P4t6CeHH3h882j3s/nc39PYbFp//6XKNN6hhw2936IJo1KyJmTrdLO8kWQ
	 Zi0uq9r0yErtM9/Lu1ZAt/vIzyMQd7/9+qoVQG85mdbRntc3KC6RZ0TPNmjZJi1k+V
	 TqMZDTgJfyznw==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:56 -0600
Subject: [PATCH v3 13/14] drm/nova: report the device type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-amd-staging-drm-next-v3-13-d86f404866f2@kernel.org>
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
Message-ID-Hash: FW7SXONL5OWFSUYIGYPLJJ23W25ZHUAQ
X-Message-ID-Hash: FW7SXONL5OWFSUYIGYPLJJ23W25ZHUAQ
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/FW7SXONL5OWFSUYIGYPLJJ23W25ZHUAQ/>
Archived-At: 
 <https://lore.freedesktop.org/20261216-amd-staging-drm-next-v3-13-d86f404866f2@kernel.org/>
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

Set the DRM device type via UnregisteredDevice::set_type() so that the
generic dev_type sysfs attribute reports Nova GPUs as discrete.

Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/nova/driver.rs | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nova/driver.rs b/drivers/gpu/drm/nova/driver.rs
index 44a52e60b3c76..ec65626ebd3ba 100644
--- a/drivers/gpu/drm/nova/driver.rs
+++ b/drivers/gpu/drm/nova/driver.rs
@@ -71,7 +71,8 @@ fn probe<'bound>(
     ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
         try_pin_init!(Self::Data {
             reg <- {
-                let drm = drm::UnregisteredDevice::<Self>::new(adev, Ok(()))?;
+                let mut drm = drm::UnregisteredDevice::<Self>::new(adev, Ok(()))?;
+                drm.set_type(drm::DeviceType::Discrete);
 
                 let reg_data = DrmRegData {
                     api: NovaCoreApi::of(adev)?,

-- 
2.53.0

