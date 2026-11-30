Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5AC5606A320
	for <nouveau@archiver.kernel.org>; Mon, 30 Nov 2026 12:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=mary.zone header.i=@mary.zone header.a=rsa-sha256 header.s=key1 header.b=zbjqmnfo
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id BBFB210EFAB;
	Mon, 30 Nov 2026 12:32:47 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 74BB140564;
	Mon, 30 Nov 2026 12:32:29 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796041949;
 b=X3w8BXvwB3yuy6Cuj3OpWCgraY9dQqgz9Y3j34dmhv049oqJ6q9xz5KUTPSxKXJNjEs04
 3RSwkiztOBhJSnjMh38doClPnRSjcZD5TK8D1mdJos1LKOQr0DJ+8piGptEHKwFQnB5MKhx
 Xe7zNy7As85Tf6id8WBoy40/biaA32slBL5ovxTGUwHUr7KjZfxTVQqTEROalsbQ1Im9YTh
 PXbbUNFQHhCK4STMXlx4TUUjvm8j73z/LQFx0VzEE4hs6FeKMEI57Wp5FtILypPDJr/I5F5
 rb3UMOYNLp3jzO2yDtjuaSpzlo+EGn9p5hiqdeRDZnb53fDlxv58/2DBeC5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796041949; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=WbU+FrTOdPHOM5k6sV/VfLvuoMCrVBRWNnL8DmPGzkA=;
 b=B8Wz8rWip+hq0SoDcY2hdef74p6Z1B7Mq3RbrCm9FhVNXRa2421CIeQrE87aSGPE3Pw2F
 jdnnLFf586z87s+Z20CFiFsTPWhR8/0DxaNayLFLlEBbtB1zSgkNuon5nB+qOcmdMhuJV/m
 1uYTI5dbuLi5UK2oniBe8SHF/RtLQnirTKfxLrrDXmr7iWMjDybDKk+B7F1EFBZp+gAtjzX
 gidg97OF4gIaeSI1tnEWTVMxMCa1lPbfix1Wg9hgyE+9OFKFzjSr7QMHiVesmtKVZUIZC38
 nB1qTqcYauxeEbzRuc3T0bMvpkADbwTkalszLua3ZYOjwAogm8thtReKTuKA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail header.d=mary.zone;
 arc=none;
 dmarc=fail header.from=mary.zone policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=fail header.d=mary.zone;
 arc=none (Message is not ARC signed);
 dmarc=fail (Used From Domain Record) header.from=mary.zone
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 9D782403C3
	for <nouveau@lists.freedesktop.org>; Mon, 30 Nov 2026 12:32:25 +0000 (UTC)
Received: from mta1.migadu.com (out-144.mta1.migadu.com [95.215.58.144])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5144110EF84
	for <nouveau@lists.freedesktop.org>; Mon, 30 Nov 2026 12:32:20 +0000 (UTC)
X-Envelope-To: nouveau@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=r5FaZq5WmbZZR01L40KqOfuZLUosWm+U/sQO94g3o84=;
 c=simple/simple; d=mary.zone;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796041937; v=1; x=1796646737;
 b=zbjqmnfok9P5NjbC1JULpfr58JfENryFv3Zm9Gx7W6Obvk0DrCAzCC8H7aJ6MVwK/+C5AaEQ
 18l87JwmoRS6vtFX/bqpu48scYFYyD0V3Un9Ly0INW5GqcZd8L9h81H6kqIBFZUkvuLYXtvz6pZ
 IbUsJ7LkBIRj3ZgI8+zyASbsfcSdN7/sPhASeTZDtWlhXt/Sjg/7pRQo5pAlktTzVjKANmagzjw
 HQZtBssvMbli+j6t9DX2lGJSKV1LNszUb4oi4vJW2cl1/hRvLSDOdZU7WPNQhmeUJbyQYNB6l7H
 Y6aeRM6e4GXNxFRPuNYnbFO9x6jEwENswXuk8cvhzOx2g==
X-Envelope-To: nouveau@lists.freedesktop.org
Received: by mta12.migadu.com with ESMTPS id 59403d226d7811f0;
	Mon, 30 Nov 2026 12:26:12 +0000
X-Mizu-Trace-ID: 59403d226d7811f0
X-Migadu-Flow: FLOW_OUT
From: Mary Guillemard <mary@mary.zone>
Date: Mon, 30 Nov 2026 13:26:12 +0100
Subject: [PATCH 3/3] drm/nouveau: Increase GPFIFO ring buffer size on
 Maxwell+
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nouveau-gpfifo-increase-v1-3-80aa3e2db253@mary.zone>
References: <20261130-nouveau-gpfifo-increase-v1-0-80aa3e2db253@mary.zone>
In-Reply-To: <20261130-nouveau-gpfifo-increase-v1-0-80aa3e2db253@mary.zone>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
X-Mailer: b4 0.14.3
Message-ID-Hash: L2ENFBDU4A6S6EXPIBURWPJVNPLFWTSY
X-Message-ID-Hash: L2ENFBDU4A6S6EXPIBURWPJVNPLFWTSY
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/L2ENFBDU4A6S6EXPIBURWPJVNPLFWTSY/>
Archived-At: 
 <https://lore.freedesktop.org/20261130-nouveau-gpfifo-increase-v1-3-80aa3e2db253@mary.zone/>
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

Since Tesla days, the limit has been increased considerably.

>From the various testing I did, since at least Maxwell, it is safe
to use up to at least 32768 entries and this should be matching
NVIDIA proprietary driver behavior.

This patch increase the ring buffer to 32768 entries on Maxwell and
later allowing up to 16382 entries to be used by the userspace.

Signed-off-by: Mary Guillemard <mary@mary.zone>
---
 drivers/gpu/drm/nouveau/nouveau_abi16.c | 22 ++++++++++++++++++----
 drivers/gpu/drm/nouveau/nouveau_chan.h  |  6 +++++-
 2 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_abi16.c b/drivers/gpu/drm/nouveau/nouveau_abi16.c
index 546fd50be7c8..47d19cf06696 100644
--- a/drivers/gpu/drm/nouveau/nouveau_abi16.c
+++ b/drivers/gpu/drm/nouveau/nouveau_abi16.c
@@ -233,10 +233,24 @@ static inline int
 getparam_dma_ib_max(struct nvif_device *device)
 {
 	const struct nvif_mclass hosts[] = {
-		{ NV03_CHANNEL_DMA, 0 },
-		{ NV10_CHANNEL_DMA, 0 },
-		{ NV17_CHANNEL_DMA, 0 },
-		{ NV40_CHANNEL_DMA, 0 },
+		{ BLACKWELL_CHANNEL_GPFIFO_B, 0 },
+		{ BLACKWELL_CHANNEL_GPFIFO_A, 0 },
+		{    HOPPER_CHANNEL_GPFIFO_A, 0 },
+		{    AMPERE_CHANNEL_GPFIFO_B, 0 },
+		{    AMPERE_CHANNEL_GPFIFO_A, 0 },
+		{    TURING_CHANNEL_GPFIFO_A, 0 },
+		{     VOLTA_CHANNEL_GPFIFO_A, 0 },
+		{    PASCAL_CHANNEL_GPFIFO_A, 0 },
+		{   MAXWELL_CHANNEL_GPFIFO_A, 0 },
+		{    KEPLER_CHANNEL_GPFIFO_B, 0 },
+		{    KEPLER_CHANNEL_GPFIFO_A, 0 },
+		{     FERMI_CHANNEL_GPFIFO  , 0 },
+		{       G82_CHANNEL_GPFIFO  , 0 },
+		{      NV50_CHANNEL_GPFIFO  , 0 },
+		{      NV40_CHANNEL_DMA     , 0 },
+		{      NV17_CHANNEL_DMA     , 0 },
+		{      NV10_CHANNEL_DMA     , 0 },
+		{      NV03_CHANNEL_DMA     , 0 },
 		{}
 	};
 	int cid;
diff --git a/drivers/gpu/drm/nouveau/nouveau_chan.h b/drivers/gpu/drm/nouveau/nouveau_chan.h
index 294d061497c0..708ded06a859 100644
--- a/drivers/gpu/drm/nouveau/nouveau_chan.h
+++ b/drivers/gpu/drm/nouveau/nouveau_chan.h
@@ -67,13 +67,17 @@ int  nouveau_channel_idle(struct nouveau_channel *);
 void nouveau_channel_kill(struct nouveau_channel *);
 
 /* Maximum GPFIFO entries per channel. */
-#define NV50_CHANNEL_GPFIFO_ENTRIES_MAX_COUNT (0x02000 / 8)
+#define NV50_CHANNEL_GPFIFO_ENTRIES_MAX_COUNT		(0x02000 / 8)
+#define MAXWELL_CHANNEL_GPFIFO_ENTRIES_MAX_COUNT	(0x40000 / 8)
 
 static inline u32 nouveau_channel_get_gpfifo_entries_count(u32 oclass)
 {
 	if (oclass < NV50_CHANNEL_GPFIFO)
 		return 0;
 
+	if (oclass >= MAXWELL_CHANNEL_GPFIFO_A)
+		return MAXWELL_CHANNEL_GPFIFO_ENTRIES_MAX_COUNT;
+
 	return NV50_CHANNEL_GPFIFO_ENTRIES_MAX_COUNT;
 }
 

-- 
2.56.1

