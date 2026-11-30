Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA71606A31C
	for <nouveau@archiver.kernel.org>; Mon, 30 Nov 2026 12:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=mary.zone header.i=@mary.zone header.a=rsa-sha256 header.s=key1 header.b=HYvl541S
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A20AD10EFAD;
	Mon, 30 Nov 2026 12:32:37 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id C3471404BF;
	Mon, 30 Nov 2026 12:32:27 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796041947;
 b=Vy/WVC7wVCL/NzU4FbmjryVmr9gVrQxrRcxRUXDhJR9Oh9TTSmRRmKMYP7XXmOpegAXgh
 AyttxlG25HJEAW7506mA4cQb/OJVzpLBNLx+YyrZsYUe+s/b4LJZjJ3JSpDCH7bSdox4PfV
 7W40xPVbSNhe6tmp18glIMaZM9W9mWe6pJELPSyh9eLB4GdoUJdq9mY/MOkHr2KnzqtX654
 wYWDIh7VRdWXC5xjGNIU6KAet1rwW4g3BYw0MoKPXE/QmMvkF0NWVTKhh0voQl6Vifgp97h
 JZiO22isulXTqyuvUU3xTvVArN9BcWkwqkylxJpA/7QQ6X11Yhy0i+Nu0BUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796041947; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=Zv0fjTy9Udw0ImPidmbRdAEGzmZxgFiGNo3FbWCqMeY=;
 b=0Ah/THXkoefs57IGfv2Dlm2OWt5KIQZQpz4AkPNTDvv1rBpjoKLs+ZiZDjiy/T0ERNRuL
 6v3azV6WdDJZGUVA03kRhO+ZznAhCkVfyhel5ojGlWELl0WadXt/XTEBQvWPnHlz9DDEuqC
 peSGzfx2b94+bFV1HrTjuHhaPI0kfHZHDG+tdkiaIXWc1sfFJWDIwzjhuus9jAC14QcpvdZ
 Yuf7Zri/0tB3VgTYQruywHbAEB2hdamSo+7Ke4fNuZfu4Ygwr5E7345BNtqC9sTM44JQa07
 8eaCf7ibh4Pvjto+OymX3JAmnRDkfO2hDTTAD8MmrsekE5Pj7kwt08/SiIbA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail header.d=mary.zone;
 arc=none;
 dmarc=fail header.from=mary.zone policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=fail header.d=mary.zone;
 arc=none (Message is not ARC signed);
 dmarc=fail (Used From Domain Record) header.from=mary.zone
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 0BF8140382
	for <nouveau@lists.freedesktop.org>; Mon, 30 Nov 2026 12:32:25 +0000 (UTC)
X-Greylist: delayed 365 seconds by postgrey-1.36 at gabe;
 Mon, 30 Nov 2026 12:32:19 UTC
Received: from mta1.migadu.com (out-143.mta1.migadu.com [95.215.58.143])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B4EFC10EF7A
	for <nouveau@lists.freedesktop.org>; Mon, 30 Nov 2026 12:32:19 +0000 (UTC)
X-Envelope-To: nouveau@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=MFWA25Vrp7/wGzJPjOVCMmWrlOTmyNGcLq9g/sxI02A=;
 c=simple/simple; d=mary.zone;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796041937; v=1; x=1796646737;
 b=HYvl541SQ9hDKzhwXYKsyxmH/9hXzN9lw645N2emB2LYZGL9O9ijLM0CvynK+NRXDEreErV+
 UTSsSENAkQpgFT+qFBYz/hrwUAgQ9Td5ljUG9dO+KzN6itLrzrPXsnQ1+EPOi3jc/k2Um2QjY2d
 0PgBEict2RFJ+fYZAxkIETzIDQciStmPRR95S70veUg+7GIIH0Ll+iOwGrkCU7ghtIFDMEzov9U
 lSqb6owOKPY5FlO7goCjT4uAURJdXuBrLFzSTtd2Oli3YPxlZcYfhmvVzjpdJKMfgKAbfuP2lGC
 PdX6SG4Kyn+29c1/1vvuMOGtCITqPP3ms/k05rX4H2/Mg==
X-Envelope-To: nouveau@lists.freedesktop.org
Received: by mta12.migadu.com with ESMTPS id 53cbf9ba240c3531;
	Mon, 30 Nov 2026 12:26:11 +0000
X-Mizu-Trace-ID: 53cbf9ba240c3531
X-Migadu-Flow: FLOW_OUT
From: Mary Guillemard <mary@mary.zone>
Date: Mon, 30 Nov 2026 13:26:10 +0100
Subject: [PATCH 1/3] drm/nouveau/chan: Store channel allocation details in
 nouveau_channel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nouveau-gpfifo-increase-v1-1-80aa3e2db253@mary.zone>
References: <20261130-nouveau-gpfifo-increase-v1-0-80aa3e2db253@mary.zone>
In-Reply-To: <20261130-nouveau-gpfifo-increase-v1-0-80aa3e2db253@mary.zone>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
X-Mailer: b4 0.14.3
Message-ID-Hash: VJVWTZAQHTVZJWNGNNGVZDCAL5DI74HJ
X-Message-ID-Hash: VJVWTZAQHTVZJWNGNNGVZDCAL5DI74HJ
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/VJVWTZAQHTVZJWNGNNGVZDCAL5DI74HJ/>
Archived-At: 
 <https://lore.freedesktop.org/20261130-nouveau-gpfifo-increase-v1-1-80aa3e2db253@mary.zone/>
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

Previously, nouveau_channel_init was hardcoding offsets and length
for the internal pushbuf and GPFIFO entries details.

As we are going to extend the size of the GPFIFO ring, we now store
those information in nouveau_channel_ctor and use those when creating
related NVIF objects for channels.

Signed-off-by: Mary Guillemard <mary@mary.zone>
---
 drivers/gpu/drm/nouveau/nouveau_chan.c | 20 ++++++++++++--------
 drivers/gpu/drm/nouveau/nouveau_chan.h |  3 +++
 2 files changed, 15 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_chan.c b/drivers/gpu/drm/nouveau/nouveau_chan.c
index f142f6310596..162d08abf496 100644
--- a/drivers/gpu/drm/nouveau/nouveau_chan.c
+++ b/drivers/gpu/drm/nouveau/nouveau_chan.c
@@ -300,6 +300,10 @@ nouveau_channel_ctor(struct nouveau_cli *cli, bool priv, u64 runm,
 	if (ret)
 		return ret;
 
+	chan->push.plength = plength;
+	chan->push.ioffset = ioffset;
+	chan->push.ilength = ilength;
+
 	/* create channel object */
 	args->version = 0;
 	args->namelen = __member_size(args->name);
@@ -318,8 +322,8 @@ nouveau_channel_ctor(struct nouveau_cli *cli, bool priv, u64 runm,
 			args->ctxdma = nvif_handle(&chan->push.ctxdma);
 		else
 			args->ctxdma = 0;
-		args->offset = ioffset + chan->push.addr;
-		args->length = ilength;
+		args->offset = chan->push.addr + chan->push.ioffset;
+		args->length = chan->push.ilength;
 	}
 	args->huserd = 0;
 	args->ouserd = 0;
@@ -444,22 +448,22 @@ nouveau_channel_init(struct nouveau_channel *chan, u32 vram, u32 gart)
 	} else
 	if (chan->user.oclass < FERMI_CHANNEL_GPFIFO) {
 		ret = nvif_chan506f_ctor(&chan->chan, chan->userd->map.ptr,
-					 (u8*)chan->push.buffer->kmap.virtual + 0x10000, 0x2000,
-					 chan->push.buffer->kmap.virtual, chan->push.addr, 0x10000);
+					 (u8 *)chan->push.buffer->kmap.virtual + chan->push.ioffset, chan->push.ilength,
+					 chan->push.buffer->kmap.virtual, chan->push.addr, chan->push.plength);
 		if (ret)
 			return ret;
 	} else
 	if (chan->user.oclass < VOLTA_CHANNEL_GPFIFO_A) {
 		ret = nvif_chan906f_ctor(&chan->chan, chan->userd->map.ptr,
-					 (u8*)chan->push.buffer->kmap.virtual + 0x10000, 0x2000,
-					 chan->push.buffer->kmap.virtual, chan->push.addr, 0x10000,
+					 (u8 *)chan->push.buffer->kmap.virtual + chan->push.ioffset, chan->push.ilength,
+					 chan->push.buffer->kmap.virtual, chan->push.addr, chan->push.plength,
 					 chan->sema.bo->kmap.virtual, chan->sema.vma->addr);
 		if (ret)
 			return ret;
 	} else {
 		ret = nvif_chanc36f_ctor(&chan->chan, chan->userd->map.ptr,
-					 (u8*)chan->push.buffer->kmap.virtual + 0x10000, 0x2000,
-					 chan->push.buffer->kmap.virtual, chan->push.addr, 0x10000,
+					 (u8 *)chan->push.buffer->kmap.virtual + chan->push.ioffset, chan->push.ilength,
+					 chan->push.buffer->kmap.virtual, chan->push.addr, chan->push.plength,
 					 chan->sema.bo->kmap.virtual, chan->sema.vma->addr,
 					 &drm->client.device.user, chan->token);
 		if (ret)
diff --git a/drivers/gpu/drm/nouveau/nouveau_chan.h b/drivers/gpu/drm/nouveau/nouveau_chan.h
index bb34b0a6082d..9839de8da985 100644
--- a/drivers/gpu/drm/nouveau/nouveau_chan.h
+++ b/drivers/gpu/drm/nouveau/nouveau_chan.h
@@ -29,6 +29,9 @@ struct nouveau_channel {
 		struct nouveau_vma *vma;
 		struct nvif_object ctxdma;
 		u64 addr;
+		u64 plength;
+		u64 ioffset;
+		u64 ilength;
 	} push;
 
 	void *fence;

-- 
2.56.1

