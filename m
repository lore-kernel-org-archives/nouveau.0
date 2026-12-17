Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CFE606A321
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 05:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ebht5r1x
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 6FCDA1121FC;
	Thu, 17 Dec 2026 05:53:32 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 287F9407A8;
	Thu, 17 Dec 2026 05:53:29 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797486808;
 b=LH5Wu74Iqb07QauuVi9ogCG2Lg51X4vWgighbgLQvXEkIMWaAc6i+L4QsgjfwnUvBNw6a
 NvVWdYGFHrTRDtovJOeMbDi4Ttbuu2hFU+FCnZmg4+PgcAGDuM5xBEdHhKdYN/kvvYgKmhB
 HHXKBuZrigGHL+ZGEsqfydaLf1zGa9cnmXLxSIba21HfIcd8L6psWUs6rNsMybR9oDsmrMJ
 ATul/FxiLYdZhWIpgmNlL15XT2ivaSvcdk9et1OvhS49pPBw7BASMXXaFttc6tejEDickw6
 oLYDQj5QcQjU+lNySZF/q8Qh4K0H/KkS2MVJ5TWPqs7Zni1uBWGS9wb/xXGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797486808; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=XPBJyXCt0QnQjBHSbjbCN/BlIyklxZrcmZ92FipA+aE=;
 b=SMO+KMy/2L0NnwSmRfMuivc4LVrs5U4jvUybVpBscjzjnczzGL7UozcGK74T5g2882Qo2
 hJp8ETiaq/PQe25g31Jkl2ekmdJPTdbA5X/Fl47MZMX38ckzMKznyLd300W44FskSfFChyl
 6T0IxeuvhCc6I7OM9IXiTbsCNovQicZ3hXKgBts0PB8RZyxHMfTK5btzMGA41MCpAOozZbt
 fZBCKTJ/MWp/r88rSyuMOMR/yUfwPHW6B1AAxRcIDU277o1Ja7jxMzV4Fm6hMNzN4mp2O5t
 R8GlHJrEcpogGrksuj+hMzG5Ft+1F1+klaIkE2YzqdRQcHIk3CiUZNjucVmw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 6772A40792
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 05:53:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 399911121D6;
	Thu, 17 Dec 2026 05:53:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AF83D61FA6;
	Thu, 17 Dec 2026 05:53:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 237301F0156C;
	Thu, 17 Dec 2026 05:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486800;
	bh=XPBJyXCt0QnQjBHSbjbCN/BlIyklxZrcmZ92FipA+aE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Ebht5r1x/2rSYERiJqRTV3xtFMFWNoTzpned11ynUHDKAs03bmRk1zhldCrctI4Fs
	 zqBJu/9GiCVHEoPHAtlRAGPy9GJzQg4C4p6wk3R1Vm5GihXhGmEd64Ixpzsx4dOHNs
	 GR/HOaMUgSNrvdTsw8BM22eYvyggwWVcXMbyjG/IERdXpAaNUELOCjzKYxTS49RytP
	 591m6BczAtRxszRaSjIiKWzGQ0I0xoRq6L0QKQrtdZxUkS8ZsBuJxxIyOTEPevl6Fg
	 UZ+JzA2aW8N+quiqHWkM9WfMIu2ZilA0S35NVDP9IerkHLbRTi7JkQ+N+Vl1AxnyNP
	 6N2e5jHlFhQIg==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:46 -0600
Subject: [PATCH v3 03/14] drm/i915: report the device type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-amd-staging-drm-next-v3-3-d86f404866f2@kernel.org>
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
Message-ID-Hash: EQ2VP5FJVJUYXSM62MKIR3NGDS7JYHFN
X-Message-ID-Hash: EQ2VP5FJVJUYXSM62MKIR3NGDS7JYHFN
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/EQ2VP5FJVJUYXSM62MKIR3NGDS7JYHFN/>
Archived-At: 
 <https://lore.freedesktop.org/20261216-amd-staging-drm-next-v3-3-d86f404866f2@kernel.org/>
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

Acked-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/i915/i915_driver.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i915_driver.c
index aeb7b24c81c8b..1fffa04b3d3f0 100644
--- a/drivers/gpu/drm/i915/i915_driver.c
+++ b/drivers/gpu/drm/i915/i915_driver.c
@@ -613,6 +613,9 @@ static int i915_driver_register(struct drm_i915_private *dev_priv)
 
 	intel_vgpu_register(dev_priv);
 
+	drm_dev_set_type(&dev_priv->drm, IS_DGFX(dev_priv) ?
+			 DRM_DEV_TYPE_DISCRETE : DRM_DEV_TYPE_INTEGRATED);
+
 	/* Reveal our presence to userspace */
 	ret = drm_dev_register(&dev_priv->drm, 0);
 	if (ret) {

-- 
2.53.0

