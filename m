Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C55606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 05:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltQ8fkuc
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 519D41122C8;
	Thu, 17 Dec 2026 05:53:47 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 702094067F;
	Thu, 17 Dec 2026 05:53:43 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797486822;
 b=DvfVfSqaGAgSkvdWHnuMUaBr26mlvlfYoSfmn+Vf+VACa1JtcT0Hov8DCHiFhXSzN8NVJ
 rUoYHBzD/cA6NR7erbATPUHPJqdwLe/TPng9JQS/vxKb4lXB60azycmqiuCib2gB0YhcBvM
 DqaDSONoGEsgDT5wz26pIs87A1aRYtp36EBqoRuLrECTUSB6KuhdUPnujwqnXKpXLc9eX1V
 6viD8BEso32fBg+0V2HjeaK68Axk3NR7M022G4NDwCMgvn7qMn/cgyOy4l/kU0fC8Z+XRSE
 cDBt4DhujRC2eRazzvS1dgsre+R5fpz/3Yhm7MA+CjtV9SXjUKhqCLVqjYQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797486822; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=fILP2TBMulDabN6BTYlb2k7GlMW2P96qnjLWfv9xt20=;
 b=Gc9iOokvrDTVDs19EvbGMj95Sp+Jr00xDvvgUiBQCRb39pa4yb0V+UIIEyBV7sQjv2BxN
 rgq/HQW//vECkz77/94UsvVUi4UQKlgkuAnhHLU72r/jdStQgzjEHYmKQUZvlJRkIwfBUsN
 ScY5uf/D4vSl8Z1KeqKIfyclEPA3B/bLjhOD3kquGsRtY//Ua9+5CQNeb1CZYOBBDJVAu/7
 gUNkl5Hg3bZfwCzonqkSwurTgjQtniwcffDkRK9sQv1+r/onNzQCNzbgDeqGViVVyCVX9w1
 yppD3nMGKu78i6ISf+6HrhGX+avVYIHwMlIQ8lPkc0GRaWzlLSTfJKToci8g==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id E83454070A
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 05:53:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C31CA1120BF;
	Thu, 17 Dec 2026 05:53:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 44A9361FEC;
	Thu, 17 Dec 2026 05:53:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A91D21F01565;
	Thu, 17 Dec 2026 05:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486814;
	bh=fILP2TBMulDabN6BTYlb2k7GlMW2P96qnjLWfv9xt20=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ltQ8fkuc+etu8XmCPVlE8Fd2TWo07EIE8Le4bNFZ7bLiIQi6ClVhsU+0viNs5stCR
	 Gk2rf1u1iD5YZcZg+zMRoClMt8j6+u06Jea56Q086hYyAxEHtDfiFXejznuPeNI3gP
	 +5YhZdnPvdQ5u6WS/coLvqAeoaU9/tCVi0PXMO4KRVofainSq6sB8pGU/DgF0XaKuD
	 HEMqLGvHdpnc7F1MZzHHoDdDswHzJqCdMltnEn4M6ZMOPvXbqQsOy1Rv+H3GR+GUPQ
	 sk55EwRpQA+uflpRVN/l6gTyAnw5vtn/baG/w5+XppXfZBJk028y/PPofhRBhK8oJc
	 i5jCR7HpZLNfg==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:49 -0600
Subject: [PATCH v3 06/14] drm/nouveau: report the device type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-amd-staging-drm-next-v3-6-d86f404866f2@kernel.org>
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
Message-ID-Hash: YFERWOAFA5FCQ46LYF2FXBVIP3NGLFGI
X-Message-ID-Hash: YFERWOAFA5FCQ46LYF2FXBVIP3NGLFGI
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/YFERWOAFA5FCQ46LYF2FXBVIP3NGLFGI/>
Archived-At: 
 <https://lore.freedesktop.org/20261216-amd-staging-drm-next-v3-6-d86f404866f2@kernel.org/>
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
dev_type sysfs attribute reports whether the device is discrete.
Chipset-integrated (IGP) and Tegra (SOC) devices, as reported in the
NVIF platform, are integrated.

Acked-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/nouveau/nouveau_drm.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c b/drivers/gpu/drm/nouveau/nouveau_drm.c
index 30311688618cc..3b0ec9b104793 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -695,6 +695,16 @@ nouveau_drm_device_init(struct nouveau_drm *drm)
 		pm_runtime_put(dev->dev);
 	}
 
+	switch (drm->client.device.info.platform) {
+	case NV_DEVICE_INFO_V0_IGP:
+	case NV_DEVICE_INFO_V0_SOC:
+		drm_dev_set_type(drm->dev, DRM_DEV_TYPE_INTEGRATED);
+		break;
+	default:
+		drm_dev_set_type(drm->dev, DRM_DEV_TYPE_DISCRETE);
+		break;
+	}
+
 	ret = drm_dev_register(drm->dev, 0);
 	if (ret) {
 		nouveau_drm_device_fini(drm);

-- 
2.53.0

