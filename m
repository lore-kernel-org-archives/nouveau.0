Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2762606A681
	for <nouveau@archiver.kernel.org>; Sun, 20 Dec 2026 17:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyeqLM2y
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 8C0F810ED57;
	Sun, 20 Dec 2026 17:20:21 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 7A50440695;
	Sun, 20 Dec 2026 17:20:21 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797787221;
 b=BOGrpP9K8Wzhf94oNdKoU+MBjuouhnMkqM5BTXqKWYjffZxBQ+cefbJga+BaqWmO4Tayr
 HimFAd41DIlK20+cQ7WsJsC/EsEmAEp7vb731GQlyXgiYqegez3OSkndo3KWe71j20LpJML
 X/F4VT+pQWTjzFthN8uy/bOWqOzsSIPoTT203uMyt/OKOgoDuMqKbplOwmgyg3AhmMst/+1
 4ZIyVCgKJv3kFhJOi+9MmbeTUtkFRZbdfzIdBSHt6iHpzYXvsbLM6AQMQ63XBp4QliLgkvF
 9qYhnUNlSFwKk/Ap1geW1GKqktYUIyLCZId2EWZtUhjzPnn+P042AeOfHiUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797787221; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=PdVFSnvuBdZJMkYnLtZkCtHJmvGaw5okMiKn05hSgdg=;
 b=Let46rDSXpnV7dJq6V/x+e4kxJjhXOJbCcOqyRNGO1jpI+tTv3oWrkIQQN7rtF5xzFthB
 hsh7nUFXKwhz67VkF0JKaL/nEitPSWRwwoyQFzV+rkkognZYbqP2owCrG2dqqImFSZnQfQC
 jLH9EfIlO33Qo8KH8WN8LK1xScjAk6UVs7o5VmicZ/20lNWqpNUd27cqyybEhBcN3CispRQ
 3V9YWMMOj5T2UJ/8Yl03YSYPbrS3VzQmYOs5bGnYpYvWBdwX0O5Erh3kNSY6bwNENlPTuSs
 DSCDbKBWX4XbGzIizZDKO8h8zmylzkUE6ICdREso69GoqegiagEXwAE+e33A==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id A646A4067F
	for <nouveau@lists.freedesktop.org>; Sun, 20 Dec 2026 17:20:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 739E710ED0C;
	Sun, 20 Dec 2026 17:20:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E4CD261938;
	Sun, 20 Dec 2026 17:20:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 724A91F000E4;
	Sun, 20 Dec 2026 17:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787211;
	bh=PdVFSnvuBdZJMkYnLtZkCtHJmvGaw5okMiKn05hSgdg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UyeqLM2yJ59IrMJZKLbgTIbANBxiJomOxK9e6yisbHi7ap8gMX6QN4cAcC4+HdYDN
	 FE5h6jbcEzZTqbs64c4rcz/112KckEeUuVlL7RLAxNGuYnnDNp3vKSTtvSNtig8UY0
	 Z3vZfYgIvll+Wn9KhRgrZCB+rQgeSPf2ok6+P5BYI0xW1JSM/3ULEoF+wPp7P4E+FX
	 ckNZxeDgb2gaSqwPU+9GRyWiI1/w/QjeDy16ZE4A4lMUciAmumGzbqHG7lyMk4AZJt
	 vkjyVFEG1h7dM4R480r2PMWpSzVB/FBTMtDywbuySyuNGCih8pDIeunMlXYa6hyx1/
	 FE01j2PW48IUQ==
From: Mario Limonciello <superm1@kernel.org>
Date: Sun, 20 Dec 2026 11:19:26 -0600
Subject: [PATCH v4 10/14] drm/vkms: report the device type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-amd-staging-drm-next-v4-10-969a3be6e3e1@kernel.org>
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
Message-ID-Hash: ZECIYBGKLRHHJXEAGJXRQZEVVYCZ2HJY
X-Message-ID-Hash: ZECIYBGKLRHHJXEAGJXRQZEVVYCZ2HJY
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/ZECIYBGKLRHHJXEAGJXRQZEVVYCZ2HJY/>
Archived-At: 
 <https://lore.freedesktop.org/20261220-amd-staging-drm-next-v4-10-969a3be6e3e1@kernel.org/>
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
dev_type sysfs attribute reports the device as virtual.

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/vkms/vkms_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index f851cef4ffa68..56984725a4e5f 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -201,6 +201,8 @@ int vkms_create(struct vkms_config *config)
 
 	vkms_config_register_debugfs(vkms_device);
 
+	drm_dev_set_type(&vkms_device->drm, DRM_DEV_TYPE_VIRTUAL);
+
 	ret = drm_dev_register(&vkms_device->drm, 0);
 	if (ret)
 		goto out_devres;

-- 
2.53.0

