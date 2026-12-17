Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80537606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 05:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=II7Z7290
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 6B093112D22;
	Thu, 17 Dec 2026 05:54:19 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 969FE4065F;
	Thu, 17 Dec 2026 05:54:18 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797486858;
 b=P0qGABqza4mGdyODzY7NjqGTMU5omaR9eLh5HtyQMYEtJLaYeRQcjzBj+pKokMV6oInZt
 QiKIiRk35K5dvqgqKN2oq8dHuQz79COXXw/v91RBPqJfxBUqy9xnMHcYsdIZzXy/GM7FbP/
 4NzOUQApaF/Ff58PnC2Zhf9EoD1cosvTegcMsgGVsncsOixUsZQkV+CuEJLcSsvjidg5+lM
 IYAxRXaXNlRpg+/MbgiarYW9IR0izNzJS4EAxjvhHv6JrXeEraEx4kd0tntyY3r2BjB5DC+
 QexB9WrJ0jykw2ahMYLP0yeaweaGO3YSLechHAG5fmmrsAh+X1vOAIAuyL7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797486858; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=KBhDQ/tmpDvPBhzryEz66OyzdGhEP5slsxrJoH9Xm18=;
 b=iUkJ3l5Lbj/O2EBAStQu4T/IViDkLCJE/bu+4qR3lpTFfj0sTxYoZEkUMXz76qP1Jj4rC
 E0RYqa8GzkIAq4g2X77lSzL5YuBhAMQyDeTOWfUgJD8Da43ewczg9LdcpKRTpUwTrE8OdsJ
 RE6R1CdweM5uNO8pcViRhcmPc84gBg78NFayVJem9/pVgD6f4LQWfICJLw38aujnAbfsgQ+
 G376XX44GnH0Wns+bilZlVPLV53jiQlRdrRJnrak7tsRndB2acmSt9Z/t06p9HuTytUPiXT
 rRUdWY3Oglio1MN53GLI7ywEZEbweD3unUrUKx4KQ2q7v2SBkqP+/K4CXo2g==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 4EC764056F
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 05:54:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 23DE1112D16;
	Thu, 17 Dec 2026 05:54:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 98CBD62035;
	Thu, 17 Dec 2026 05:54:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D3B61F01567;
	Thu, 17 Dec 2026 05:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486850;
	bh=KBhDQ/tmpDvPBhzryEz66OyzdGhEP5slsxrJoH9Xm18=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=II7Z7290RstXWtN+zLvTgv3VTG4VuyLVbkDkFj3G5IIeMTE+8u575OGt4+H3rwYZ8
	 G+noPqdD+metSxAOPZA5FcZ/9uOFunOqwo0YOZ+y7PxA1mcfXKJaBEk7uK/2ZBUgZK
	 FLdGmNDtRasTnQHDPkYSw/mf6ydVBqyPNMdBezlAb3zc3uL1rq3xRi6iipLRQNwPxZ
	 NCBmzXjI/OFAB4LmH2vqPk86yp86P46BFTkTHaSGxgO4wnfX6aSRUJfjNKYVvPxys2
	 1E+QsJfFqs3ZtHyKUPBbPRnm7X6R2TpqwcLYGsGPCcS0Bdbwnv6hax+7MbkOLGyWWi
	 j7aNF7XnBDc5w==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:57 -0600
Subject: [PATCH v3 14/14] drm/tyr: report the device type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-amd-staging-drm-next-v3-14-d86f404866f2@kernel.org>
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
Message-ID-Hash: QLDV4OYJNAW7PHYXNKT5F7CMGOMCAAMQ
X-Message-ID-Hash: QLDV4OYJNAW7PHYXNKT5F7CMGOMCAAMQ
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/QLDV4OYJNAW7PHYXNKT5F7CMGOMCAAMQ/>
Archived-At: 
 <https://lore.freedesktop.org/20261216-amd-staging-drm-next-v3-14-d86f404866f2@kernel.org/>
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
generic dev_type sysfs attribute reports Tyr ARM Mali SoC GPUs as
integrated.

Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/tyr/driver.rs | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tyr/driver.rs b/drivers/gpu/drm/tyr/driver.rs
index c2b99d67369f5..73428935f7804 100644
--- a/drivers/gpu/drm/tyr/driver.rs
+++ b/drivers/gpu/drm/tyr/driver.rs
@@ -148,7 +148,8 @@ fn probe<'bound>(
             // other threads of execution.
             unsafe { pdev.dma_set_mask_and_coherent(DmaMask::try_new(pa_bits)?)? };
 
-            let unreg_dev = drm::UnregisteredDevice::<TyrDrmDriver>::new(pdev, Ok(()))?;
+            let mut unreg_dev = drm::UnregisteredDevice::<TyrDrmDriver>::new(pdev, Ok(()))?;
+            unreg_dev.set_type(drm::DeviceType::Integrated);
 
             let mmu = Mmu::new(pdev.as_ref(), iomem.as_arc_borrow(), &gpu_info)?;
 

-- 
2.53.0

