Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E69A606A33B
	for <nouveau@archiver.kernel.org>; Sun, 20 Dec 2026 17:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOjG+lt1
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 037A310ED05;
	Sun, 20 Dec 2026 17:20:02 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 780F4409A7;
	Sun, 20 Dec 2026 17:19:56 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797787196;
 b=JYatEg4lb050AF7oYw9rHJKDjdtmaj09Lbf1PuW7FxSouVfNq9OBYto1YbhGjIusk2Gw7
 +7k2EAUIE2pvUV/ej3LdgSIshD/9ChvGuhf/rbH9INJNzdLlbLmSCFCQYDj6VkuQYUWmSqo
 baCpPXjWJKR0dWXzqRAJiw7orUwf0y2WfXTqiAruDxO7ei5OHPcMYIMp/UN1CBwLFW+LLNu
 6RJci5kqi+FccNcg5F1E0fMxjmeZ+x15WS3FeSWjKLOZ6x39zW5RB9kwU7DMyaTwRFXigsp
 /5kIfVwQ1sHzAaNKS1gi1T0s3g55Yl17ADqua1tLux/vTl+jHQZifgqRPXqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797787196; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=1wDazLVczdO55jnC8F0FDzXi8p/hs9puWr9Q0tlVj7I=;
 b=Ie/c3OLVnxZrrtkdsPwg6Rpuen5J1ygaAApj0unSrX0yTTRiAiFsK1O2N0yyeh722R536
 u5hf1DLiLpG0r6nJQeBsuTuwkzRNp+O9PUd5gHh98aGACt+dPzTSyN7DdW4+EE21kPMfThu
 kha5Un41OARPfRs6tsTfu9gZihVlTvoTV2q5s3at4XkafPlKLWbFA58N41ZS4yqo2+GjSaa
 IwAayiRCkO17FVuSoeKXmwAsgM4MfhfiOFMZeAxOJ3sIfZ7MDqgFLelEjpx9hc/mcPFJOkn
 uxZe8Qupr1V8CWINz/CkSNUbMftUev6NA1ltemkjHhPUma4SDaytgFmsVQmA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 5AF2140707
	for <nouveau@lists.freedesktop.org>; Sun, 20 Dec 2026 17:19:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4C45010EC4C;
	Sun, 20 Dec 2026 17:19:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 20C7243F17;
	Sun, 20 Dec 2026 17:19:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BABB51F00AE8;
	Sun, 20 Dec 2026 17:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787189;
	bh=1wDazLVczdO55jnC8F0FDzXi8p/hs9puWr9Q0tlVj7I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BOjG+lt1eJ2nNLbYN7CGdXkgVL1w7GYxM4N4ZdJYBcu9I/qZADpMshwiAF5BCzBwp
	 M6/GiNYVVHkBr+y6vJevmbVUquDSXRIJoihp/cVxn3Om+A/qvsj4WI5O+QCHNzLudC
	 HB99N1mhpcqfR2gxoM7hXytNkli4ucseOJ4EDnNuVtXBWu+EnteWh/D9lb6q/EPc1T
	 TE5/HEyChVxLXmiQDuANWQQRbAbuVW6rGDjAYYWeIyuvjfNMzbm24hh4hodprmIgKM
	 69f/lYcjeifOmyn99k2WnKfCUfciyGq4mzPHXz2kcNXxp6PSPg5e3+CnWK3oIGtEH9
	 TrGDBn4naJyaQ==
From: Mario Limonciello <superm1@kernel.org>
Date: Sun, 20 Dec 2026 11:19:21 -0600
Subject: [PATCH v4 05/14] drm/radeon: report the device type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261220-amd-staging-drm-next-v4-5-969a3be6e3e1@kernel.org>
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
Message-ID-Hash: DNNZDHBR3GE6SSTKAMMGIEEEMBD3JNP6
X-Message-ID-Hash: DNNZDHBR3GE6SSTKAMMGIEEEMBD3JNP6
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/DNNZDHBR3GE6SSTKAMMGIEEEMBD3JNP6/>
Archived-At: 
 <https://lore.freedesktop.org/20261220-amd-staging-drm-next-v4-5-969a3be6e3e1@kernel.org/>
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
dev_type sysfs attribute reports whether the device is discrete or an
IGP/APU.  The type comes from the RADEON_IS_IGP flag.

Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/radeon/radeon_drv.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/radeon/radeon_drv.c b/drivers/gpu/drm/radeon/radeon_drv.c
index 53d06053dec8a..5b4b95b5be38b 100644
--- a/drivers/gpu/drm/radeon/radeon_drv.c
+++ b/drivers/gpu/drm/radeon/radeon_drv.c
@@ -347,6 +347,9 @@ static int radeon_pci_probe(struct pci_dev *pdev,
 	if (ret)
 		goto err;
 
+	drm_dev_set_type(ddev, rdev->flags & RADEON_IS_IGP ?
+			 DRM_DEV_TYPE_INTEGRATED : DRM_DEV_TYPE_DISCRETE);
+
 	ret = drm_dev_register(ddev, flags);
 	if (ret)
 		goto err;

-- 
2.53.0

