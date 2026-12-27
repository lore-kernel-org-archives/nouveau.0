Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F78606A31A
	for <nouveau@archiver.kernel.org>; Sun, 27 Dec 2026 02:59:02 +0000 (UTC)
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C0AD710E9AB;
	Sun, 27 Dec 2026 02:59:00 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id AC1FF40206;
	Sun, 27 Dec 2026 02:59:00 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798340340;
 b=UPbKekRiywYZAfBRW4wkQwCQOVceLZBfrSh8hTvvLVTKHurgQa1dY0kjo3n+h7SJVcEC/
 mlbiwWu4Rhhte6JZ5CMnav/a9IWFvz5TpxehdQi3Qyo7E9pKw+f0gLbHP8mm/Z0U0f6D9sk
 Wn4WKED7fp23BAs5AEVjyHyBx8PrtJEv9ap+nRXQEe5AP+nwskrNNfGnTsjO+7tikUA2xkB
 MocHNNPnY1FkBeNhcFAPgDkk3Vf+191gTIyt7qUv+dWo73GBWKYMnfdS/LrM16ve8hoToLb
 3r1doFyoNGilc83eV2cdJnqcxw7TsCRUxItq0FdO8HjhBBMlv5qkCUfdyyeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798340340; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=P94qnQACU0s5GISjYL36p02eBgawGE3w4xhbG4Jg/bA=;
 b=UgEBC1xwPBy1dMLNJsMz/snrZFKsAmF5nX9+SJaVHJwXfOdpggjMvPLJgMJgyC6lIi0sE
 N4KL1uM09Ppp8lawWsyPsrbT+Fc5DaOJdN6aNU/OgJpViER1lExaGvyn+mNdygATeHb/FSP
 U/rCVk4etz7QeJBfMh/gT/2e3UtmaCVYxPGFski/7Mihh+RbrF45eQmYwQV1tGnzzg5/cjZ
 2+jw9kcdEipKUi8zHvqQzHGOQTWikcjdlvJWFrly0PT4LlC+8MQMf+hei8D2TSCN7r8motX
 la256uI9Yb2LNvu+1+g56rx3J5cVqkvGagC3Q18B1HwSufz+QHyFiOX+QHNw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail;
 arc=none;
 dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=fail;
 arc=none (Message is not ARC signed); dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id B43BB401C5
	for <nouveau@lists.freedesktop.org>; Sun, 27 Dec 2026 02:58:57 +0000 (UTC)
X-Greylist: delayed 2117 seconds by postgrey-1.36 at gabe;
 Sun, 27 Dec 2026 02:58:57 UTC
Received: from curry.farside.org.uk (unknown [217.169.28.144])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A1CC410E280;
	Sun, 27 Dec 2026 02:58:57 +0000 (UTC)
Received: from malcolm by curry.farside.org.uk with local (Exim 4.98.2)
	(envelope-from <malcolm@farside.org.uk>)
	id 1xhdv8-00000000WK1-1j2c;
	Sun, 27 Dec 2026 02:23:38 +0000
Date: Sun, 27 Dec 2026 02:23:38 +0000
From: Malcolm Rowe <malcolm@farside.org.uk>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH] drm/nouveau: wait for BO idle before remapping VMAs
Message-ID: <azB2qiujbpJPMac3@curry.farside.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Message-ID-Hash: BCJ2Q6BE4U5PREOUX6TYZEUD646AVWRX
X-Message-ID-Hash: BCJ2Q6BE4U5PREOUX6TYZEUD646AVWRX
X-MailFrom: malcolm@farside.org.uk
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/BCJ2Q6BE4U5PREOUX6TYZEUD646AVWRX/>
Archived-At: 
 <https://lore.freedesktop.org/azB2qiujbpJPMac3@curry.farside.org.uk/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In nouveau_bo_move(), nouveau_bo_move_ntfy() is currently called before
ttm_bo_wait_ctx(). When migrating buffer objects between VRAM and GART,
nouveau_bo_move_ntfy() can remap the GPU VMA immediately (if the page sizes
match) without waiting for in-flight GPU work to complete.

If a GPU write to the buffer object is still queued when migration starts,
ttm_bo_wait_ctx() blocks while the GPU executes that write through the
remapped VMA into the new location (new_reg), and nouveau_bo_move_m2mf()
then overwrites that with the stale contents of old_reg.

This is visible when using the sway compositor. Due to an interaction
between sway's hardware mouse cursor buffers and a separate bug in Mesa
that causes those buffers to bounce between VRAM and GART, under GPU load,
this can cause the mouse cursor to stick on a stale shape or disappear.

Fix this by waiting for the buffer object to go idle before taking any
action to change the existing VMA. This means that pending GPU writes
complete against old_reg first, before the page tables are updated or
old_reg is copied to new_reg.

Diagnosis, reproduction, and initial patch drafting were assisted by Google
Antigravity (Gemini Neon), with an independent review pass using Claude
Opus 5.5.

Fixes: a6f76dcd02f3 ("drm/ttm: drop wait for idle in ttm_bo_move_buffer")
Fixes: 17d33bc9d6ef ("drm/ttm: drop waiting for idle in ttm_bo_evict.")
Cc: stable@vger.kernel.org
Signed-off-by: Malcolm Rowe <malcolm@farside.org.uk>
---
Testing notes: reproduced and tested (using a standalone reproduction tool,
sent privately to the maintainers) on an NVIDIA GeForce GTX 970 (GM204 /
NV124) with stock upstream v6.12.122 (and Debian 6.12.122-1, which carries
no nouveau or TTM patches). Not built or booted on current mainline, where
nouveau_bo_move() is unchanged at commit 204d9a62039b.

 drivers/gpu/drm/nouveau/nouveau_bo.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
index 6dcb92575eb4..783a755cb568 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.c
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
@@ -1154,6 +1154,10 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 	struct nouveau_drm_tile *new_tile = NULL;
 	int ret = 0;
 
+	ret = ttm_bo_wait_ctx(bo, ctx);
+	if (ret)
+		return ret;
+
 	if (new_reg->mem_type == TTM_PL_TT) {
 		ret = nouveau_ttm_tt_bind(bo->bdev, bo->ttm, new_reg);
 		if (ret)
@@ -1162,9 +1166,6 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 
 	drm_gpuvm_bo_gem_evict(obj, evict);
 	nouveau_bo_move_ntfy(bo, new_reg);
-	ret = ttm_bo_wait_ctx(bo, ctx);
-	if (ret)
-		goto out_ntfy;
 
 	if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
 		ret = nouveau_bo_vm_bind(bo, new_reg, &new_tile);
