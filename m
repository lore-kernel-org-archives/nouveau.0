Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80FFF606A31A
	for <nouveau@archiver.kernel.org>; Fri, 25 Dec 2026 16:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=hosting.lv header.i=@hosting.lv header.a=rsa-sha256 header.s=mail header.b=waFG/gfG
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2B7A310E7C6;
	Fri, 25 Dec 2026 16:32:40 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 036F44067F;
	Fri, 25 Dec 2026 16:32:35 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798216354;
 b=O8+3H6BBr1bOonj6YCsF4mSNPxdmStpU99uGVtrScP9vP1DXMYHfMAm/OZ2EnzLn4L2e+
 u7HKKvc2clUhBa1TGXsWo7fuw0WtrK5FQo3CtLLMCi9xm9gV8zJudmPUt9dloD1jhvZYHF5
 i5OkG65A9A+P/czFcP6LXDkOHXta4edsOnn6Xm6kcAUNyKC7sP4x4vqWAgCBLUmINS9jf/y
 4dYmAYRDzkcW835BMtv3kcIEPCfI+89QeBQ4a0AqhnmVEJ2XVOYWz27rDlNxj82WRQYEAeE
 4CsDdJkh5sLzXaD7XRcRq8FN2pmaubRtMgoJ+OPpqLUEDREICeg1YdjiXAhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798216354; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=0TgMw9ZV89UBGztFoYcG3fGr8hLsIw1xNBNFh/V/10Y=;
 b=Vhk+CGYj5XJZ6IRrQfwJv1i3ZNSX/8zQ2moHZ0l6VXR3KNzOsygzqY7nPgFz/4Rp/mjP5
 RdjGcxxd8TC9sBYdlVDmjy0FcUE1OyLiI2o1SLQiUkoArpdd18kroTLzWFHnlIzZlbr2Y2L
 N9IJmD+xaBP8G4F4R3irYYm8uSvjta9/R8d8GwN1g02rn7/o0sJNggeUP3IUBvQTmRw1JBq
 U0LcipHZWjQm3VChi/bkkyoymXo7MAThuISiyMMznf0DnWyLUSsvdwqH9Cry2CcEHdJC8u0
 qi+jUJw0lq2NwEfDmIFG8ICTVKHKFi4PoIsXgSLX0EDyxcs1x42fCJbQAbQg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=hosting.lv;
 arc=none;
 dmarc=pass header.from=hosting.lv policy.dmarc=reject
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=hosting.lv;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=hosting.lv
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id C04AE4005D
	for <nouveau@lists.freedesktop.org>; Fri, 25 Dec 2026 12:48:39 +0000 (UTC)
X-Greylist: delayed 658 seconds by postgrey-1.36 at gabe;
 Fri, 25 Dec 2026 12:48:34 UTC
Received: from smtp.hosting.lv (smtp.hosting.lv [213.21.217.86])
	by gabe.freedesktop.org (Postfix) with ESMTPS id AC96A10E110;
	Fri, 25 Dec 2026 12:48:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hosting.lv;
	 s=mail; h=Sender:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
	Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=0TgMw9ZV89UBGztFoYcG3fGr8hLsIw1xNBNFh/V/10Y=; b=waFG/gfGmmDdDrc2yn3Q8JoL8n
	VJwtGeki9PqBCuC44ru/oOIi1EyniXVm5IgiVlxuL1gDqZJtRadzSfrhm9Vx9Bb6ddaNIpzdYVDT0
	8OC7bjoWJXI1mZA+MdiYTnkkleTiAZDAhlIcBnk3USJBSq98RIKIlYiTTJ91Pm/xdykg=;
Received: from arkadi by mail.hosting.lv with local id 1xh4Y1-000N6M-Tl;
 Fri, 25 Dec 2026 14:37:25 +0200
From: Arkadi Shishlov <arkadi@hosting.lv>
To: lyude.paul@maintainer.cc,
	dakr@kernel.org
Subject: [PATCH] drm/nouveau/fence: repeat the semaphore acquire on NV34
Date: Fri, 25 Dec 2026 14:37:26 +0200
Message-ID: <20261225123726.1005476-1-arkadi@hosting.lv>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Sender: User Arkadi <arkadi@mail.hosting.lv>
X-MailFrom: arkadi@mail.hosting.lv
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: AHCCKSMEDDCUPPCMAAYO34PKLX3JXGR4
X-Message-ID-Hash: AHCCKSMEDDCUPPCMAAYO34PKLX3JXGR4
X-Mailman-Approved-At: Fri, 25 Dec 2026 16:32:31 +0000
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, filip@gawin.net,
 Arkadi Shishlov <arkadi.shishlov@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/AHCCKSMEDDCUPPCMAAYO34PKLX3JXGR4/>
Archived-At: 
 <https://lore.freedesktop.org/20261225123726.1005476-1-arkadi@hosting.lv/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arkadi Shishlov <arkadi.shishlov@gmail.com>

On an AGP GeForce FX 5200 (NV34, 10de:0322) the GPU hangs within the first
few page flips when a Mesa client is the first user of the card after boot.
Both the client channel and the kernel channel end up waiting on the fence
semaphore, and "failed to idle channel" is logged.

Reading the semaphore while this happens shows that the kernel channel gets
past its SEMAPHORE_ACQUIRE and performs its RELEASE of 2 while the
semaphore is still 0.  The client's RELEASE of 1 lands afterwards, so the
value moves backwards and neither later ACQUIRE can ever be satisfied.

Emitting the ACQUIRE twice on NV34 avoids the hang.  Writing the RELEASE
twice does not, nor does adding an unrelated method in front of the
ACQUIRE, a non-zero acquire timeout, or a satisfied ACQUIRE at channel
creation.  Why the hardware behaves this way is not known.

Tested on 6.18.71 and on drm-misc-fixes (7.4-rc1, 1c6eef694f83): 3000
page-flipped frames at 1024x512 and at 1024x768 after a fresh boot, where
an unpatched kernel stops at frame 2.
The hang and the fix are the same with AGP disabled and the push buffers
in VRAM.

The issue was diagnosed and fixed with Claude.

Cc: stable@vger.kernel.org
Signed-off-by: Arkadi Shishlov <arkadi.shishlov@gmail.com>
---
The hang was seen on two GeForce FX 5200 (NV34) cards, which behaved
identically; the fix was tested on one of them. No other chip was tested,
hence the check for NV34.
The plan is to test a GeForce FX 5900XT next, if the card turns out to
work, and to crowd-source testing on other chips.

The patch also changes the code path for other chips, as RELEASE now has
its own method header. This is harmless: the methods and values sent are
the same.

Possibly related, not verified to be the same problem (NV34 AGP,
"failed to idle channel", reported on 3.10/3.11):
  https://gitlab.freedesktop.org/mesa/mesa/-/work_items/1056

--- a/drivers/gpu/drm/nouveau/nv17_fence.c	2026-12-25 05:38:33.392966143 +0000
+++ b/drivers/gpu/drm/nouveau/nv17_fence.c	2026-12-25 05:38:33.420965959 +0000
@@ -32,6 +32,34 @@
 
 #include <nvhw/class/cl176e.h>
 
+/*
+ * NV34 can let a channel past a semaphore ACQUIRE before the awaited value
+ * has been written.  The late write then moves the semaphore backwards and
+ * both channels deadlock.  Repeating the ACQUIRE avoids this; the underlying
+ * hardware behaviour is not understood.
+ */
+static int
+nv17_fence_acquire_release(struct nouveau_channel *chan, u32 handle, u32 value)
+{
+	struct nvif_push *push = &chan->chan.push;
+	int ret;
+
+	ret = PUSH_WAIT(push, 8);
+	if (ret)
+		return ret;
+
+	PUSH_MTHD(push, NV176E, SET_CONTEXT_DMA_SEMAPHORE, handle,
+				SEMAPHORE_OFFSET, 0,
+				SEMAPHORE_ACQUIRE, value);
+
+	if (chan->cli->drm->client.device.info.chipset == 0x34)
+		PUSH_MTHD(push, NV176E, SEMAPHORE_ACQUIRE, value);
+
+	PUSH_MTHD(push, NV176E, SEMAPHORE_RELEASE, value + 1);
+	PUSH_KICK(push);
+	return 0;
+}
+
 int
 nv17_fence_sync(struct nouveau_fence *fence,
 		struct nouveau_channel *prev, struct nouveau_channel *chan)
@@ -39,8 +67,6 @@
 	struct nouveau_cli *cli = prev->cli;
 	struct nv10_fence_priv *priv = cli->drm->fence;
 	struct nv10_fence_chan *fctx = chan->fence;
-	struct nvif_push *ppush = &prev->chan.push;
-	struct nvif_push *npush = &chan->chan.push;
 	u32 value;
 	int ret;
 
@@ -52,22 +78,10 @@
 	priv->sequence += 2;
 	spin_unlock(&priv->lock);
 
-	ret = PUSH_WAIT(ppush, 5);
-	if (!ret) {
-		PUSH_MTHD(ppush, NV176E, SET_CONTEXT_DMA_SEMAPHORE, fctx->sema.handle,
-					 SEMAPHORE_OFFSET, 0,
-					 SEMAPHORE_ACQUIRE, value + 0,
-					 SEMAPHORE_RELEASE, value + 1);
-		PUSH_KICK(ppush);
-	}
-
-	if (!ret && !(ret = PUSH_WAIT(npush, 5))) {
-		PUSH_MTHD(npush, NV176E, SET_CONTEXT_DMA_SEMAPHORE, fctx->sema.handle,
-					 SEMAPHORE_OFFSET, 0,
-					 SEMAPHORE_ACQUIRE, value + 1,
-					 SEMAPHORE_RELEASE, value + 2);
-		PUSH_KICK(npush);
-	}
+	ret = nv17_fence_acquire_release(prev, fctx->sema.handle, value);
+	if (!ret)
+		ret = nv17_fence_acquire_release(chan, fctx->sema.handle,
+						 value + 1);
 
 	mutex_unlock(&cli->mutex);
 	return 0;
