Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A21D606A337
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 05:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qu2591He
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 44D9A112A5B;
	Thu, 17 Dec 2026 05:53:48 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id EDB074077C;
	Thu, 17 Dec 2026 05:53:45 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797486825;
 b=KSdaIrHxmbWYWPgFkYC2i6wyBpnUYxfEXLY07GEPGUvH7vxgLEqIPHj/4M+qNEovMJvhv
 /02XR4cApFe70FixAtzqm3vO1rDkTqHNmF/vnbHNIBZH7p3w7rFxjKHUBhZCkOR+r1VOMXF
 tsxN4YxhPR9ajsumJiqk/iJQ7C1g4OIwU7J7ZY4xd3/MOuDcBBeZGF8D3IkQtZS4iN7/N2+
 aaOBjBbDYH1eedllu9VSjtkTSjENwS4tmmXq5I+CguJkLbFIBYRyVtwfGZhSaiug75JYSvs
 1BedkgLtF2ryXRQcdG7XvBsJWhIPKZhnnF31vgnQraS1BC4iig+UIg2EwTdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797486825; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=FkM3nfJh19H7l/ejcm8zp7eEd+Oj/l5Ubj4tOv5FpW4=;
 b=E1Gz1mmnZr2Qtp9gKF4M3ch1+fncEG4AlrWzWXTuKSXIwwIWV1HiqBd1lVaJ4/FosY/xm
 iNSmfgRTWYhPEvDF+kCltDrhf3TjtHWxnT7nTOXQctdr8oO5Kb44nCViQqwvXUzy3USSieE
 wsNZnED1r7RK7aalSgLhfLfnb437ZI4gOxEtk/2TLFUbkeXVkRxyixuoaPriyXyCE0J0/m+
 tYIAZM/MknNgouRHvquEPvb9XW+LT8qcy+LUqMKp+/oj3Dai/qSOjhwuHUX6iKnXIdyDqYm
 hsycZ7YAQPWYuo40D9x/p3lJfPGX92Fw5sH07CmZINRsRTZ+5urHKa3gk+MQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id C0C7640682
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 05:53:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B099B112827;
	Thu, 17 Dec 2026 05:53:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9425E449BE;
	Thu, 17 Dec 2026 05:53:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36B361F01569;
	Thu, 17 Dec 2026 05:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486818;
	bh=FkM3nfJh19H7l/ejcm8zp7eEd+Oj/l5Ubj4tOv5FpW4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Qu2591HeUjMWke8PMS3zdQin64KZH4hXiPAv8opqs69Ztwm1hA9V7ubA/JLD0gHvo
	 TxOMxBWBSnQfQXJAbjOBelqUfGYT+vifseisZeSZTg2I/lpaphQRla4QnmmvbK4QHZ
	 Glrs2lDhqYtqctuBqEyKbkB1zd6gA4oc1iZKDVH5ivhrHCd/9GSkqeUgJ3cNBy8+cX
	 J5ZCWKbOu+u17SWqIdz7GnzMrsg2v4AijjE85jEDaP3aLluA35QawsgV+LrG0rDYrd
	 p6hY90wdI8gY/r9piTR8q3RGkknnq7U3pwKmCWxvYT3k2X8+WDKtfNbJA7MkOpvD24
	 lo8/dWHoy2K3A==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:50 -0600
Subject: [PATCH v3 07/14] drm/vmwgfx: report the device type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-amd-staging-drm-next-v3-7-d86f404866f2@kernel.org>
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
Message-ID-Hash: OJNEXXVZ57G33C5VRMEBL6YU7XN4GLYG
X-Message-ID-Hash: OJNEXXVZ57G33C5VRMEBL6YU7XN4GLYG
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/OJNEXXVZ57G33C5VRMEBL6YU7XN4GLYG/>
Archived-At: 
 <https://lore.freedesktop.org/20261216-amd-staging-drm-next-v3-7-d86f404866f2@kernel.org/>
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

Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
index 0f101aedb49a0..6f356899c3796 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
@@ -1643,6 +1643,8 @@ static int vmw_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	if (ret)
 		goto out_error;
 
+	drm_dev_set_type(&vmw->drm, DRM_DEV_TYPE_VIRTUAL);
+
 	ret = drm_dev_register(&vmw->drm, 0);
 	if (ret)
 		goto out_unload;

-- 
2.53.0

