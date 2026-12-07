Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33DA606A31D
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 03:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+D9l+6r
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9542910E9A6;
	Mon,  7 Dec 2026 03:29:11 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 93B8C405AA;
	Mon, 07 Dec 2026 03:28:52 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796614132;
 b=mqLTjeM//DJnIQXd5Q4PTODIQMq3CaHxbACZq9F1IwArR5awm/04lrXrjB05MeV0ikrhu
 d8/+k654BlbfPpK6maGit/1w5YjiCS0b8CufZvdnc46YThHWOLDud0sYD4qhK34z3ObZEu4
 GpeZNQrA1kbCXV5He172f1UyQFAIi3IdNxryfpFbjNI4knbCkn4ehDY6ZMc0ABT/n45/BKS
 ZgN7Hnh3mDTKF/10CmZ+nDv0sqGtmsL5miKtckBSavGYDauMwj7PjkBYIo72e+jZNgzxkXN
 MzorNZMeM6ZjUkrd96wz3AGWQXAQY1mmrUpIxjCQNWzBNAtz4u60SDhfK8hw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796614132; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=7byzUSrrSNTkhJavwuhGuLj1tW++IFj7uqNezWP5yMM=;
 b=K/dpPuoy/ACAs7bnmr7xgbdU6ZuUhNHnGYzD/dFaYYtoME45X9+AnoEAEBmU2D4tJO47F
 OdRgOZ2zDFJlaUReXpvgEWWg4jMHl824dMYxonZ6S5m36OfEzN0Mpsl74CxqXYSYsl/JNJM
 2s/zEwB58WBMd/8yDnl5m5lz48dXmWB5P7oMatupZJfqOYYjm+6r1nmHrif3YVq2vMO/RVp
 Q2z+2WvQSCzQI6EdxnBxUPE4O5QIGZxwNLULPZy0dBL2FbvRg2menXX5aodSlf2x9pDoUoB
 CjszYaRlicecnRtcHfUXp1g5YXIshRzAkaqc1AkXSME04P8trxMo6AlGtPqg==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id A02AA4047E
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 03:28:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 7CAA810E251;
	Mon,  7 Dec 2026 03:28:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F121761B18;
	Mon,  7 Dec 2026 03:28:44 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796614124;
	b=GUuIejGcIR331r1dm+/CyS10kHEC475CGp3YwwllH65ejz6RnzBBoxKoH/wm9X/WW2o+
	 GG80UabIOpPgmsZbd4Zbmewh/qmbYwRW1eyxO/YgzZBsJF8NHE4a7VGzu66bjZUREPP9m
	 J03AsLQe+67mywodJKtP4JBKOBAx3ePgSGuZ6VLB7oJiHvoR5j+D5oTy0CPOcwDYFa9TX
	 T2k+oXnP/F/v2oolkRdbUhf+URDGZgyTkrSql+KzPg+nHYzwfLpe87ZJw37h6uvXLqZhB
	 gs8rNmPHUZ1olxB433gAWNDiyYfdIvd+Su9ATxEKmWcfhtykel12PfOlRxuIdH3+bqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796614124;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7byzUSrrSNTkhJavwuhGuLj1tW++IFj7uqNezWP5yMM=;
	b=JkWhdG9lDEXXU/2AqnpCCZRZGa4vRn3kiN/55TUl6pC5TxjhysHO735lGs38MY2yDBFK
	 3NHI1QKcwtHxnbgE4m342xB7JhNBGSqtnCQgzRKatj6NPDHzM55WlXZVjFwNWGEH73gHF
	 bDV38XCy3oajXNzsUE+udv2GuzdRih2JxDvnUO03mNntUwvDFgDOFUm+V4Va6EMKQNj8d
	 zcIl5FRN7xnMs11dzAwjrCmKz2LdnS4bNwb3feF1T+nyWudiMjKJ+3ITPZUyEU9B12ldp
	 f3YbCb49mVVhsXUyC6JpmqEQ1LtBgP/khA3kbTKF8du5HKu6JGwXgocmJwi7k2mLe3A==
ARC-Authentication-Results: i=1; smtp.kernel.org;
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest
 SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DE7DC1F00A17;
	Mon,  7 Dec 2026 03:28:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614124;
	bh=7byzUSrrSNTkhJavwuhGuLj1tW++IFj7uqNezWP5yMM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N+D9l+6rUbJCzrtTzHBu1jODguZAoV6I/Q9NimGFotebFyX8iXCNxdL4MO+birdiy
	 JSM0tIKAdjZhTfo/u/TwR7fwgxvYdSM+sL+DwORld27ZsioZJfp88r1dQ61E6NOxiz
	 A2Buq/mD9YKvgDdLAV1AIdSodPTE+tpI6go+4EG+d5sDEPMOtVOYbsQFEEi1nW1N+y
	 wEBVRyPwnSuhFJs6xA0ORzSNE+U9SS5EgTZ946EYkWRTxYAOZh3Bakyrf79cO/c37H
	 lE3bq9zTPKKHWfn852KBwRqh1LCxYQiIdUsxq3/fK7aF+h+gEahvAgA3iOOluSHM9+
	 xGm7A/SfQf/1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E9B6650ABC;
	Mon,  7 Dec 2026 03:28:41 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Mon, 07 Dec 2026 13:28:34 +1000
Subject: [PATCH 4/8] nouveau/gsp: add non-vram support to the vmm/gr
 handling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-nouveau-cleanups-v1-4-8f214108993f@redhat.com>
References: <20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com>
In-Reply-To: <20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3229; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=4EQihLmsaJCr72/wTGNvignVd2ABwPi90drIgP7efAA=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrFifmalv9MlpayOoWCSOXWm3yFy1l9OHUWzZBb
 Y4ejeGZ3LCJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCaxYn5gAKCRAMdPNZecSG
 voUAD/9Ey95TmMClh0NmTsrCQTun/CDX7EZvc7aGoKYUOY2pEiE0SXh0FGazZA5FBBYtJ9YzKhV
 fEgGpxuiWGDCj8OWjSkO112e5pBC33Cf4LKAnvZNwTl8K/eKrbJFOd7ahtsxiYvgmJGKorHbEVJ
 sAQSc53g86D8nIb4Y9yknPPzxoxBbGSo2x9Ef/JCPgHsY3gpoY1z8kQp/nLjwXcPgR/H3tID1zd
 FnB5hkQMkZChJD+lSEHQI0MWR36+WwMPTntHiT+lh6kQQBACYyWCbqfvjy/PInp3oPaS97+gM2l
 4YswDtQQqXZJ5W56uLxmj6ddR1/IXaEFNUv3OFnvy823B2UlNUiRb1vduiDtEtDlA60I1aFy0Pg
 isg3IsYiUKjuUKXPdq5ui9Dh2igkpgs/shkPsTAnB+MSyBv9IcWfDJQbbaNmtqVZNrKEtUYiAPT
 wQBtbUq/7QZ5RZCC3QjxUhWPDQFkGoe0pICXspVwHnZyLGRDp6h5mgWVYuUyiId44BdsvWAENhD
 nzad886E1mW4+9y22xR62RB7by8rYsGTK/hEkC5z9pRaBN6uKePdzppHeXoGRGPtGSVzrTb3L++
 UBkuv2GTKLQiFfMv3oCB0G9n957QrSAFop33XrSf6Y86KQNdfH5kMXlYGkUowRtvykSGzxs7vkB
 mFNBqEssjKbHmkg==
X-Developer-Key: i=airlied@redhat.com; a=openpgp;
 fpr=10A6D91DA1B05BD29F6DEBAC0C74F35979C486BE
X-Endpoint-Received: by B4 Relay for airlied@redhat.com/default with
 auth_id=1321
X-Original-From: Dave Airlie <airlied@redhat.com>
Content-Transfer-Encoding: 7bit
Message-ID-Hash: 2AXN4JDNY47MMP24TBIEWXASN7ACTU65
X-Message-ID-Hash: 2AXN4JDNY47MMP24TBIEWXASN7ACTU65
X-MailFrom: devnull+airlied.redhat.com@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 Dave Airlie <airlied@redhat.com>
X-Mailman-Version: 3.3.10
Precedence: list
Reply-To: airlied@redhat.com
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/2AXN4JDNY47MMP24TBIEWXASN7ACTU65/>
Archived-At: 
 <https://lore.freedesktop.org/20261207-nouveau-cleanups-v1-4-8f214108993f@redhat.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dave Airlie <airlied@redhat.com>

This shouldn't change any current behaviour, it just enhances
the code to allow other behaviour later.

Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gr.c  |  6 +++++-
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/vmm.c | 19 +++++++++++++++++--
 2 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gr.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gr.c
index 4bec793a2caf..a36de4e5633b 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gr.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gr.c
@@ -125,7 +125,11 @@ r535_gr_promote_ctx(struct r535_gr *gr, bool golden, struct nvkm_vmm *vmm,
 		if (entry->bInitialize) {
 			entry->gpuPhysAddr = nvkm_memory_addr(pmem[i]);
 			entry->size = gr->ctxbuf[i].size;
-			entry->physAttr = 4;
+			entry->physAttr = 4; // GPU CACHEABLE NO
+			if (nvkm_memory_target(pmem[i]) == NVKM_MEM_TARGET_HOST)
+				entry->physAttr |= 1;
+			else if (nvkm_memory_target(pmem[i]) == NVKM_MEM_TARGET_NCOH)
+				entry->physAttr |= 2;
 		}
 
 		nvkm_debug(subdev,
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/vmm.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/vmm.c
index 1ff42f1a8486..d2c788d23dad 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/vmm.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/vmm.c
@@ -49,6 +49,10 @@ r535_mmu_vaspace_del(struct nvkm_vmm *vmm)
 	nvkm_vmm_put(vmm, &vmm->rm.rsvd);
 }
 
+#define GMMU_APERTURE_VIDEO 1
+#define GMMU_APERTURE_SYS_NONCOH 3
+#define GMMU_APERTURE_SYS_COH 4
+
 int
 r535_mmu_vaspace_new(struct nvkm_vmm *vmm, u32 handle, bool external)
 {
@@ -122,7 +126,13 @@ r535_mmu_vaspace_new(struct nvkm_vmm *vmm, u32 handle, bool external)
 
 			ctrl->levels[i].physAddress = pd->pt[0]->addr;
 			ctrl->levels[i].size = BIT_ULL(desc->bits) * desc->size;
-			ctrl->levels[i].aperture = 1;
+			if (nvkm_memory_target(pd->pt[0]->memory) == NVKM_MEM_TARGET_VRAM)
+				ctrl->levels[i].aperture = GMMU_APERTURE_VIDEO;
+			else if (nvkm_memory_target(pd->pt[0]->memory) == NVKM_MEM_TARGET_HOST)
+				ctrl->levels[i].aperture = GMMU_APERTURE_SYS_COH;
+			else
+				ctrl->levels[i].aperture = GMMU_APERTURE_SYS_NONCOH;
+
 			ctrl->levels[i].pageShift = page_shift;
 
 			pd = pd->pde[0];
@@ -140,7 +150,12 @@ r535_mmu_vaspace_new(struct nvkm_vmm *vmm, u32 handle, bool external)
 
 		ctrl->physAddress = vmm->pd->pt[0]->addr;
 		ctrl->numEntries = 1 << vmm->func->page[0].desc->bits;
-		ctrl->flags = NVDEF(NV0080_CTRL_DMA_SET_PAGE_DIRECTORY, FLAGS, APERTURE, VIDMEM);
+		if (nvkm_memory_target(vmm->pd->pt[0]->memory) == NVKM_MEM_TARGET_VRAM)
+			ctrl->flags = NVDEF(NV0080_CTRL_DMA_SET_PAGE_DIRECTORY, FLAGS, APERTURE, VIDMEM);
+		else if (nvkm_memory_target(vmm->pd->pt[0]->memory) == NVKM_MEM_TARGET_HOST)
+			ctrl->flags = NVDEF(NV0080_CTRL_DMA_SET_PAGE_DIRECTORY, FLAGS, APERTURE, SYSMEM_COH);
+		else
+			ctrl->flags = NVDEF(NV0080_CTRL_DMA_SET_PAGE_DIRECTORY, FLAGS, APERTURE, SYSMEM_NONCOH);
 		ctrl->hVASpace = vmm->rm.object.handle;
 
 		ret = nvkm_gsp_rm_ctrl_wr(&vmm->rm.device.object, ctrl);

-- 
2.56.1


