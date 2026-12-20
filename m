Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873FF606A33A
	for <nouveau@archiver.kernel.org>; Sun, 20 Dec 2026 17:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LguLgrW3
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 73EC910ED08;
	Sun, 20 Dec 2026 17:20:31 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 6FA6140695;
	Sun, 20 Dec 2026 17:20:30 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797787230;
 b=X1bi/Gk9b0+xDwqp5NaSATcf/LmFQ+bUmhnMl9jKLM3g9P5Kfc4Be/Ji4QokoIEdfOha6
 e6CMSHCBtoGHu/fZhswe5XIjqVS0ONEEvx/I9fnRPJMwJlrivFRihPGSQWLGMmuRlDEk/ZN
 I50Iv6/o/gxuZa5o0QTPyVJqhpDhjA0vfrvHTdiZA8mLYM83HyE46F/nBAWpHTFifi60fKd
 vU7KqxCuSJVKnINVVHzSmxVrasSK5qSLjOxdweoPmOEm3xb2jfYo6TxkMyMzeVAlPLG/JOg
 6oad2A+uAHjRF0xHDazrV0kpF1zGeRGh/Vtr4oN7MnNRs8iSQZX2P5CUntmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797787230; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=tF5nJwPDztU/P+SBSP36EiigPJqA+4tHc+n9mNxGXgM=;
 b=PWY+rDNT8j6HCXfmZ7xgIMeIpSPBiHabGcFkQtJAiZXKGrNJkiQNVSa1thqzRi3+le2R0
 /2812c+R1/q4JQYh7lnv/+SpB7f1G7vCx1MHh41E4bzC6lCLOO/xazaViX8aRhJ9dUWQ2J1
 Bmx/aa4GgM1hFHr186rYeRiTSApCITUKkWst4PpkDgLI+xN6Yf90W/gyBwQqEo83Qt/8t3d
 c/PWAKUR6tFJlL6/y5RGg0i4OO9xWEqBhLdGSJ0dXM1uT1hLeYc00y2zjN204DLj3cDDkxe
 kRaGwS0erBeX7xiYBwFxHRQPZ53tmWlD0jwxdEWhjCmz7L23nD4gY0VxW8Mg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id D24DE40348
	for <nouveau@lists.freedesktop.org>; Sun, 20 Dec 2026 17:20:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 097A010ED5E;
	Sun, 20 Dec 2026 17:20:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 67D7B61948;
	Sun, 20 Dec 2026 17:20:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9B6B1F000E4;
	Sun, 20 Dec 2026 17:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787221;
	bh=tF5nJwPDztU/P+SBSP36EiigPJqA+4tHc+n9mNxGXgM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LguLgrW3vnm8LvABNCsxDm4ip3UR4U9L+tcae8GaymEoHhoycDzZtJHAq360Q7Msx
	 cUuuFhnQnhLipKGs3Zk5WlFszi3ezxU3TBwAMVcefE6PndRBlUzhdx2q9fbipTwTrR
	 xoUa7ztn0C19xuGw9BXoC0luNyyIVf7u29TujCtKoC3YPrFVzCSvFcAV4E3HvqeOkt
	 rfCXmfNpdr5cydh0RGfufn5X33V706GXHC9M/eLl/PtKbzhEQV5suAcoVUwLGS3sxW
	 FaGJJkn0hp8DQpidDikG0e+SzfoB74snzr+yGXqgDlYebSh258d3/Cqpgk6cpQjq3A
	 9BSo5ecB2oCsA==
From: Mario Limonciello <superm1@kernel.org>
Date: Sun, 20 Dec 2026 11:19:28 -0600
Subject: [PATCH v4 12/14] rust: drm: add DeviceType and pass it to
 UnregisteredDevice::new()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-amd-staging-drm-next-v4-12-969a3be6e3e1@kernel.org>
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
Message-ID-Hash: 3F5GMY42IWN7ZAJRQ2F7KAJJMIJMGPRV
X-Message-ID-Hash: 3F5GMY42IWN7ZAJRQ2F7KAJJMIJMGPRV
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/3F5GMY42IWN7ZAJRQ2F7KAJJMIJMGPRV/>
Archived-At: 
 <https://lore.freedesktop.org/20261220-amd-staging-drm-next-v4-12-969a3be6e3e1@kernel.org/>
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

Expose the known variants of enum drm_dev_type as drm::DeviceType and
accept an Option<DeviceType> parameter in UnregisteredDevice::new()
wrapping drm_dev_set_type(), so Rust DRM drivers can report their device
type before registration.

Update existing callers to pass None to preserve their current behavior.

Suggested-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/nova/driver.rs |  2 +-
 drivers/gpu/drm/tyr/driver.rs  |  2 +-
 rust/helpers/drm.c             |  7 +++++++
 rust/kernel/drm/device.rs      | 26 ++++++++++++++++++++++++++
 rust/kernel/drm/gem/shmem.rs   |  2 +-
 rust/kernel/drm/mod.rs         |  1 +
 6 files changed, 37 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nova/driver.rs b/drivers/gpu/drm/nova/driver.rs
index 44a52e60b3c76..6101449d8b0da 100644
--- a/drivers/gpu/drm/nova/driver.rs
+++ b/drivers/gpu/drm/nova/driver.rs
@@ -71,7 +71,7 @@ fn probe<'bound>(
     ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
         try_pin_init!(Self::Data {
             reg <- {
-                let drm = drm::UnregisteredDevice::<Self>::new(adev, Ok(()))?;
+                let drm = drm::UnregisteredDevice::<Self>::new(adev, None, Ok(()))?;
 
                 let reg_data = DrmRegData {
                     api: NovaCoreApi::of(adev)?,
diff --git a/drivers/gpu/drm/tyr/driver.rs b/drivers/gpu/drm/tyr/driver.rs
index c2b99d67369f5..ca5ad3d85ba1b 100644
--- a/drivers/gpu/drm/tyr/driver.rs
+++ b/drivers/gpu/drm/tyr/driver.rs
@@ -148,7 +148,7 @@ fn probe<'bound>(
             // other threads of execution.
             unsafe { pdev.dma_set_mask_and_coherent(DmaMask::try_new(pa_bits)?)? };
 
-            let unreg_dev = drm::UnregisteredDevice::<TyrDrmDriver>::new(pdev, Ok(()))?;
+            let unreg_dev = drm::UnregisteredDevice::<TyrDrmDriver>::new(pdev, None, Ok(()))?;
 
             let mmu = Mmu::new(pdev.as_ref(), iomem.as_arc_borrow(), &gpu_info)?;
 
diff --git a/rust/helpers/drm.c b/rust/helpers/drm.c
index 65f3f22b0e1d2..1767dd7c49954 100644
--- a/rust/helpers/drm.c
+++ b/rust/helpers/drm.c
@@ -1,11 +1,18 @@
 // SPDX-License-Identifier: GPL-2.0
 
+#include <drm/drm_device.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_gem_shmem_helper.h>
 #include <drm/drm_vma_manager.h>
 
 #ifdef CONFIG_DRM
 
+__rust_helper void rust_helper_drm_dev_set_type(struct drm_device *dev,
+						enum drm_dev_type type)
+{
+	drm_dev_set_type(dev, type);
+}
+
 __rust_helper void rust_helper_drm_gem_object_get(struct drm_gem_object *obj)
 {
 	drm_gem_object_get(obj);
diff --git a/rust/kernel/drm/device.rs b/rust/kernel/drm/device.rs
index 6b88ade28e242..f70a49619b761 100644
--- a/rust/kernel/drm/device.rs
+++ b/rust/kernel/drm/device.rs
@@ -73,6 +73,22 @@ macro_rules! drm_legacy_fields {
     }
 }
 
+/// Kind of device a [`Device`] drives.
+///
+/// Corresponds to the known variants of the C `enum drm_dev_type`. Exposed to userspace through
+/// the `"dev_type"` sysfs attribute when passed to [`UnregisteredDevice::new()`].
+#[repr(u32)]
+#[derive(Copy, Clone, Debug, Eq, PartialEq)]
+pub enum DeviceType {
+    /// An integrated device on the host SoC, for example an APU or SoC
+    /// GPU/accelerator.
+    Integrated = bindings::drm_dev_type_DRM_DEV_TYPE_INTEGRATED,
+    /// A discrete device separate from the host SoC.
+    Discrete = bindings::drm_dev_type_DRM_DEV_TYPE_DISCRETE,
+    /// A virtual or software-emulated device.
+    Virtual = bindings::drm_dev_type_DRM_DEV_TYPE_VIRTUAL,
+}
+
 /// A trait implemented by all possible contexts a [`Device`] can be used in.
 ///
 /// A [`Device`] can be in one of the following contexts:
@@ -200,9 +216,13 @@ const fn compute_features() -> u32 {
 
     /// Create a new `UnregisteredDevice` for a `drm::Driver`.
     ///
+    /// `dev_type` specifies the optional [`DeviceType`] reported through the `"dev_type"` sysfs
+    /// attribute. Pass `None` if the driver does not report the device type.
+    ///
     /// This can be used to create a [`Registration`](kernel::drm::Registration).
     pub fn new(
         dev: &T::ParentDevice<device::Bound>,
+        dev_type: Option<DeviceType>,
         data: impl PinInit<T::Data, Error>,
     ) -> Result<Self> {
         // `__drm_dev_alloc` uses `kmalloc()` to allocate memory, hence ensure a `kmalloc()`
@@ -249,6 +269,12 @@ pub fn new(
         // SAFETY: `drm_dev` is still private to this function.
         unsafe { (*drm_dev).driver = const { &Self::VTABLE } };
 
+        if let Some(dev_type) = dev_type {
+            // SAFETY: `drm_dev` is a valid pointer to an unregistered `struct drm_device`,
+            // still private to this function.
+            unsafe { bindings::drm_dev_set_type(drm_dev, dev_type as bindings::drm_dev_type) };
+        }
+
         // SAFETY: `raw_drm` is valid; no concurrent access before registration.
         unsafe { (*raw_drm.as_ptr()).registration_data = UnsafeCell::new(NonNull::dangling()) };
 
diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 24cb5343e0db9..d6bad4f5d0330 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -639,7 +639,7 @@ fn create_drm_dev() -> Result<(faux::Registration, UnregisteredDevice<KunitDrive
         let data = try_pin_init!(KunitData {});
         let reg = faux::Registration::new(c"Kunit", None)?;
         let fdev = reg.as_ref();
-        let drm = UnregisteredDevice::new(fdev, data)?;
+        let drm = UnregisteredDevice::new(fdev, None, data)?;
 
         Ok((reg, drm))
     }
diff --git a/rust/kernel/drm/mod.rs b/rust/kernel/drm/mod.rs
index fd6ed35bc35a9..fa701eb473d94 100644
--- a/rust/kernel/drm/mod.rs
+++ b/rust/kernel/drm/mod.rs
@@ -11,6 +11,7 @@
 
 pub use self::device::Device;
 pub use self::device::DeviceContext;
+pub use self::device::DeviceType;
 pub use self::device::Ioctl;
 pub use self::device::Normal;
 pub use self::device::Registered;

-- 
2.53.0

