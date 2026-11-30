Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9525F606A336
	for <nouveau@archiver.kernel.org>; Mon, 30 Nov 2026 12:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=mary.zone header.i=@mary.zone header.a=rsa-sha256 header.s=key1 header.b=SU81JfQd
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 8061C10EFA1;
	Mon, 30 Nov 2026 12:32:32 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 69E4440483;
	Mon, 30 Nov 2026 12:32:27 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796041947;
 b=FZQXLjXI5UY7X6DL8tmbkMWGFhSVqKauoy5HbY7FyF2xq72SC87dO8HzRZWj944WhCydH
 PEiygdZoIudB47g05DkInkDfzfQHJp+1xdASMAoNniLuO90KAnqRK9ugdFrTudzvzMDbV7k
 PGvapfKIcGo+4k5KyeCk+kuB5aYE3vTS8MkRPpI6SJfMLo7m3i7KXSIUYRLIDwYErnrdJjF
 s4Psa/c5Lm9m87TESLp9yC1drzjdYjiwvidE4tTmsDWFHe9IznamboeYEAu9T6RZu7MLxQZ
 3M+HEBnBtcoBkTG2+D/nYh5K5PF3F6H/tTD0mFaKeBGrIGJmfJeE76nJooEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796041947; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=MaM97I7EuiTQPb6tT5RDVMCs1uZXPNRlc3ZmryemwTw=;
 b=IS/kAjnMsKtVre/JcKXI0fGRP9qHiFVJyOe3YoVFj1mwxVNfsRYdbU9gmG7U5n1vvtMu0
 GQDQUP2pSbKOVbc2Av/9zEU4kaQKVF7fb04l9l2289WQixn2tq8lgf39wi1yDKrIfXS60vl
 60uZ6kR0vrq4r5n8+j3KiPxExVZzeEJGkyj8gzntUxd7FI8d/LGFksyL/Eij4onokEiaQHQ
 dBu1In4hNyg8CVP9qjCxx7yRlDIWo4PFKZIrWciDXbfmu88bDw5+HMOrrtUDPIvmTlNpu3S
 D+lQhrUjXNtyzx5ObSp4u6j+/lzyxkMMfiaIhs0RN40GLdJ2/rY/q9Gz6XDA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail header.d=mary.zone;
 arc=none;
 dmarc=fail header.from=mary.zone policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=fail header.d=mary.zone;
 arc=none (Message is not ARC signed);
 dmarc=fail (Used From Domain Record) header.from=mary.zone
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id F397440382
	for <nouveau@lists.freedesktop.org>; Mon, 30 Nov 2026 12:32:23 +0000 (UTC)
X-Greylist: delayed 364 seconds by postgrey-1.36 at gabe;
 Mon, 30 Nov 2026 12:32:18 UTC
Received: from mta0.migadu.com (out-253.mta0.migadu.com [91.218.175.253])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9CD2210EF2F
	for <nouveau@lists.freedesktop.org>; Mon, 30 Nov 2026 12:32:18 +0000 (UTC)
X-Envelope-To: nouveau@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=nR3CeuP/uMTIaBRcD4QZYafWmNncrfrc4aYSmQzb4BA=;
 c=simple/simple; d=mary.zone;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796041936; v=1; x=1796646736;
 b=SU81JfQd23JFcoyebJ8igonku358EErR3gKsdleNPqm1uOq7suRFz5Gnnc5rVBsMxUP6Pnlq
 i4LkidIgP5EWl6yUfV5HOIS0NKV9qVP43WxNp7mxzP1BGNOJYWNQ1ZSbwt1ONLBdk8MDJ+Ac3Lr
 IdLqWtGQPwyGZ8izvH6XopaWpoJF4WyR1iZi6kC04oK4tPFiLmCmsid0hKfTYLATCyYyIQiA6kC
 x4b4e/mqb/duOuuwl5hI5zLjC7vBamvSBaY6CHjf4oyjSfcLzQU/i9RWfzj195gS692KnzOktBA
 SsytSEyZUnus6XcvH/K8hOY1yTRWo2z2uK9wfhMv3MwMg==
X-Envelope-To: nouveau@lists.freedesktop.org
Received: by mta12.migadu.com with ESMTPS id 2fea6a96338e27cd;
	Mon, 30 Nov 2026 12:26:12 +0000
X-Mizu-Trace-ID: 2fea6a96338e27cd
X-Migadu-Flow: FLOW_OUT
From: Mary Guillemard <mary@mary.zone>
Date: Mon, 30 Nov 2026 13:26:11 +0100
Subject: [PATCH 2/3] drm/nouveau: Unify GPFIFO ring buffer max count query
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nouveau-gpfifo-increase-v1-2-80aa3e2db253@mary.zone>
References: <20261130-nouveau-gpfifo-increase-v1-0-80aa3e2db253@mary.zone>
In-Reply-To: <20261130-nouveau-gpfifo-increase-v1-0-80aa3e2db253@mary.zone>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
X-Mailer: b4 0.14.3
Message-ID-Hash: S77UK4GSMPV3IO7D63MZXOZST6UOZ7DN
X-Message-ID-Hash: S77UK4GSMPV3IO7D63MZXOZST6UOZ7DN
X-MailFrom: mary@mary.zone
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Mary Guillemard <mary@mary.zone>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/S77UK4GSMPV3IO7D63MZXOZST6UOZ7DN/>
Archived-At: 
 <https://lore.freedesktop.org/20261130-nouveau-gpfifo-increase-v1-2-80aa3e2db253@mary.zone/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Previously, the max count for the GPFIFO ring buffer was hardcoded in two
different places.

This patch adds a new function nouveau_channel_get_gpfifo_entries_count
to share the logic between the two side of the codebase allowing us to
later on increase the limit.

Signed-off-by: Mary Guillemard <mary@mary.zone>
---
 drivers/gpu/drm/nouveau/nouveau_abi16.c | 15 +++++++++++++--
 drivers/gpu/drm/nouveau/nouveau_chan.c  |  3 ++-
 drivers/gpu/drm/nouveau/nouveau_chan.h  | 12 ++++++++++++
 drivers/gpu/drm/nouveau/nouveau_dma.h   |  3 ---
 4 files changed, 27 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_abi16.c b/drivers/gpu/drm/nouveau/nouveau_abi16.c
index edf867c1fdcb..546fd50be7c8 100644
--- a/drivers/gpu/drm/nouveau/nouveau_abi16.c
+++ b/drivers/gpu/drm/nouveau/nouveau_abi16.c
@@ -232,15 +232,26 @@ nouveau_abi16_fini(struct nouveau_abi16 *abi16)
 static inline int
 getparam_dma_ib_max(struct nvif_device *device)
 {
-	const struct nvif_mclass dmas[] = {
+	const struct nvif_mclass hosts[] = {
 		{ NV03_CHANNEL_DMA, 0 },
 		{ NV10_CHANNEL_DMA, 0 },
 		{ NV17_CHANNEL_DMA, 0 },
 		{ NV40_CHANNEL_DMA, 0 },
 		{}
 	};
+	int cid;
+	u32 res;
 
-	return nvif_mclass(&device->object, dmas) < 0 ? NV50_DMA_IB_MAX : 0;
+	cid = nvif_mclass(&device->object, hosts);
+	if (cid < 0)
+		res = NV50_CHANNEL_GPFIFO_ENTRIES_MAX_COUNT;
+	else
+		res = nouveau_channel_get_gpfifo_entries_count(hosts[cid].oclass);
+
+	if (res == 0)
+		return 0;
+
+	return res - 1;
 }
 
 int
diff --git a/drivers/gpu/drm/nouveau/nouveau_chan.c b/drivers/gpu/drm/nouveau/nouveau_chan.c
index 162d08abf496..4d40c8afe91e 100644
--- a/drivers/gpu/drm/nouveau/nouveau_chan.c
+++ b/drivers/gpu/drm/nouveau/nouveau_chan.c
@@ -281,7 +281,7 @@ nouveau_channel_ctor(struct nouveau_cli *cli, bool priv, u64 runm,
 	struct nouveau_channel *chan;
 	const u64 plength = 0x10000;
 	const u64 ioffset = plength;
-	const u64 ilength = 0x02000;
+	u64 ilength;
 	int cid, ret;
 	u64 size;
 
@@ -289,6 +289,7 @@ nouveau_channel_ctor(struct nouveau_cli *cli, bool priv, u64 runm,
 	if (cid < 0)
 		return cid;
 
+	ilength = nouveau_channel_get_gpfifo_entries_count(hosts[cid].oclass) * 8;
 	if (hosts[cid].oclass < NV50_CHANNEL_GPFIFO)
 		size = plength;
 	else
diff --git a/drivers/gpu/drm/nouveau/nouveau_chan.h b/drivers/gpu/drm/nouveau/nouveau_chan.h
index 9839de8da985..294d061497c0 100644
--- a/drivers/gpu/drm/nouveau/nouveau_chan.h
+++ b/drivers/gpu/drm/nouveau/nouveau_chan.h
@@ -4,6 +4,7 @@
 #include <nvif/object.h>
 #include <nvif/event.h>
 #include <nvif/chan.h>
+#include <nvif/class.h>
 struct nvif_device;
 
 struct nouveau_channel {
@@ -65,6 +66,17 @@ void nouveau_channel_del(struct nouveau_channel **);
 int  nouveau_channel_idle(struct nouveau_channel *);
 void nouveau_channel_kill(struct nouveau_channel *);
 
+/* Maximum GPFIFO entries per channel. */
+#define NV50_CHANNEL_GPFIFO_ENTRIES_MAX_COUNT (0x02000 / 8)
+
+static inline u32 nouveau_channel_get_gpfifo_entries_count(u32 oclass)
+{
+	if (oclass < NV50_CHANNEL_GPFIFO)
+		return 0;
+
+	return NV50_CHANNEL_GPFIFO_ENTRIES_MAX_COUNT;
+}
+
 extern int nouveau_vram_pushbuf;
 
 #endif
diff --git a/drivers/gpu/drm/nouveau/nouveau_dma.h b/drivers/gpu/drm/nouveau/nouveau_dma.h
index c25ef9a54b9f..7f8445014e4d 100644
--- a/drivers/gpu/drm/nouveau/nouveau_dma.h
+++ b/drivers/gpu/drm/nouveau/nouveau_dma.h
@@ -47,9 +47,6 @@ int nouveau_dma_wait(struct nouveau_channel *, int size);
 /* Maximum push buffer size. */
 #define NV50_DMA_PUSH_MAX_LENGTH 0x7fffff
 
-/* Maximum IBs per ring. */
-#define NV50_DMA_IB_MAX ((0x02000 / 8) - 1)
-
 /* Object handles - for stuff that's doesn't use handle == oclass. */
 enum {
 	NvDmaFB		= 0x80000002,

-- 
2.56.1

