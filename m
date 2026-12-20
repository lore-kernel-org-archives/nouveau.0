Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F33606A32F
	for <nouveau@archiver.kernel.org>; Sun, 20 Dec 2026 17:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZNQuket
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id DE7ED10EC19;
	Sun, 20 Dec 2026 17:20:35 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id CAA4E40720;
	Sun, 20 Dec 2026 17:20:33 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797787233;
 b=iNBsbCzEfWl5QHm3djpikMAQYnlNPxuurm9g7deMJPIVhOL1Gh4wm3Z9SsQMr2aG5KPd1
 c7V8y+maLVKWleun8dR3lmO/fbxKUVo/Gt2pLEekrZGF/mEjYeMXnqypVR3E4yBEn8kKduk
 ACboE6ar8emTKOO+dYpynmSHvD+ktt8xFohU3F0GwqVV8pGRbd4u/CBCeB3HONr0M68fLSl
 cxQOo3LxVdS76b7QgDVBJuo2tHnUOw6DO7twFWt3Zsi8mgzVWANj/ds3+7tAbj1FHcxe9Au
 5078Eh7mmCMmdp+eb/RNVmRxLEDq5Zj+N/WkqtZwTp0jC/6ecs67lM6avVzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797787233; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=6fyrGD9WrVUA0r8bcmo73wGcCED39+SD19WoWd3g5Ec=;
 b=h/JPMK2FVhWLW+kFkUARx0zhYvwXtVXGDvNWTl8hoAAAssZWL7vYuXbtE4WxYg+zwKE/+
 xYUEnGk8XNrEkfeY8107lyBPJVvC28lkF0h0T4EHPhGmiFrt9I9N/+j9d5TMQYcYg19kTlr
 7evyHGkr4Rv7gHrYBzAfuQ+mT/fOm5778ydrtldVKeyDKKEGrDT63gXBe5aeHOlxZGUJsVb
 Etx+SI8GRgPZ9GHwxEAX8cek3b+AvJzMwkWqzCsj5HD5t1YU9NMw6UbhMm3wdMg0K4mHxy3
 CMBjKkNPSsqASNZVz0zv2g5BPBzrIMbZElx6dzlQQOB16vuLfYUloM+2FEMQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 67BDE4065F
	for <nouveau@lists.freedesktop.org>; Sun, 20 Dec 2026 17:20:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E1C2810ED08;
	Sun, 20 Dec 2026 17:20:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C07B7407C1;
	Sun, 20 Dec 2026 17:20:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EBFA1F000D9;
	Sun, 20 Dec 2026 17:20:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787225;
	bh=6fyrGD9WrVUA0r8bcmo73wGcCED39+SD19WoWd3g5Ec=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JZNQuketosWR/onGVU8bvna70dQaLl7JioL2coHy++wwwPoaGnoZfR8E0lahXdByG
	 8oM7ZEAry+5nMuvygvKit4KDqErmwkZa3RA9xMkQv12vmgQtrWs0ebdznWZHa0qzfa
	 Kwt6gx5gNLUnTf0VoR7q7XewVtV35vXFpg5DSsI8SuXjG63BuUWXcuCdrBg3mvX6J+
	 KJMUObvduBBMy7M9PgfvF6bwe5KhlnY7+Byv2d3ViIO57Snf8GQm4Bj2tS+INc3wTk
	 cVJMK0xvqr4CLwbqLIEmuZ+Ypjb8c6jifQcuSis1OJ/XOrrTSp9F5JwpqQnD0OKy/9
	 NA3npA1v1LhCA==
From: Mario Limonciello <superm1@kernel.org>
Date: Sun, 20 Dec 2026 11:19:29 -0600
Subject: [PATCH v4 13/14] drm/nova: report the device type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-amd-staging-drm-next-v4-13-969a3be6e3e1@kernel.org>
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
Message-ID-Hash: 24FUP4NAPJ6ZAXYUXL5X4FLQG477UVPL
X-Message-ID-Hash: 24FUP4NAPJ6ZAXYUXL5X4FLQG477UVPL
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/24FUP4NAPJ6ZAXYUXL5X4FLQG477UVPL/>
Archived-At: 
 <https://lore.freedesktop.org/20261220-amd-staging-drm-next-v4-13-969a3be6e3e1@kernel.org/>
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

Pass Some(drm::DeviceType::Discrete) to UnregisteredDevice::new() so
that the generic dev_type sysfs attribute reports Nova GPUs as discrete.

Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/nova/driver.rs | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nova/driver.rs b/drivers/gpu/drm/nova/driver.rs
index 6101449d8b0da..0754ea0a0d57c 100644
--- a/drivers/gpu/drm/nova/driver.rs
+++ b/drivers/gpu/drm/nova/driver.rs
@@ -71,7 +71,11 @@ fn probe<'bound>(
     ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
         try_pin_init!(Self::Data {
             reg <- {
-                let drm = drm::UnregisteredDevice::<Self>::new(adev, None, Ok(()))?;
+                let drm = drm::UnregisteredDevice::<Self>::new(
+                    adev,
+                    Some(drm::DeviceType::Discrete),
+                    Ok(()),
+                )?;
 
                 let reg_data = DrmRegData {
                     api: NovaCoreApi::of(adev)?,

-- 
2.53.0

