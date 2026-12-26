Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F0D606A685
	for <nouveau@archiver.kernel.org>; Fri,  1 Jan 2027 15:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=hosting.lv header.i=@hosting.lv header.a=rsa-sha256 header.s=mail header.b=U4XJNGtq
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 31C0110E8A4;
	Fri,  1 Jan 2027 15:47:34 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 0C34840751;
	Fri, 01 Jan 2027 15:47:29 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798818448;
 b=BWaWDRvZd8jc7Ogku80CFU+zB2qqRYaH5oxcsIAuI9SLLP6vdwnIXOkJACeVcMjhu66SL
 FfrehH4cYipPIzzw2peWfh9vF44PWAChr6MIcQ+W0eEE+pdFJMo58HubIsMt6UK3r2qpJBv
 xvawotyDY5Qhw9vpls0ffsdmY5xoLpGgbMZlFPZqWIkyLadVLXL+bolvXchS2jxnyqSMMx/
 xxS+BfsJGiYzAmHOM61q0kCFxxhARud8dQcQk9PiYlMe7qFNhP7isUV83X7KOcS85P4s/PV
 NH+SefqkJa13a1jMFqceJIXiK4fFj9N5uMUgp9+5o5Uff30oa8f/EdgOxq3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798818448; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=OJdDtaWR3yJ5ZXuqQ/AzrPsrVJ4WaNnusPz3GhCu+Ns=;
 b=r5j4HZTSNGIDhSH/VRbU0QLfu/+Glzy7ozbTE6h6oEcs0QzZgRJqml99Kg6qRUBRi9XSO
 Hpjp1jL5vfXw6CX6p0Uysv2F4erfuSEkEwshdXFsDzkJ16W1vPxgSWOoD2qeZEbifzCDCSX
 iuEyaw0G7Kug66TPdLG2Q/dmYEDqzEGiVaUw9vFJnIFYPZ4Txsf1TqikoF82Loqtv2z/FeJ
 B/pZv+WJS4fYPKsbo2QI6jQGfgh01CMC6q3MwcPFKfMyRLtz7EFzc25P9QeaWRmhuwPKiWK
 HxGuv7x6kCdIMiVwzySyelBXHVEsx9uFjnGpOomSliAObdF4S4BdIjIdrwog==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=hosting.lv;
 arc=none;
 dmarc=pass header.from=hosting.lv policy.dmarc=reject
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=hosting.lv;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=hosting.lv
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 1158B4005D
	for <nouveau@lists.freedesktop.org>; Sat, 26 Dec 2026 19:29:06 +0000 (UTC)
Received: from smtp.hosting.lv (smtp.hosting.lv [213.21.217.86])
	by gabe.freedesktop.org (Postfix) with ESMTPS id F236310E2FC;
	Sat, 26 Dec 2026 19:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hosting.lv;
	 s=mail; h=Sender:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
	Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=OJdDtaWR3yJ5ZXuqQ/AzrPsrVJ4WaNnusPz3GhCu+Ns=; b=U4XJNGtqaPQ/Da4P1hFcWEmnmC
	4Zk0bbHI2hW4UxZfxscNGbJgPQsosGxE7poUso87dhukiQgewmlV56oRLx0SoRYXT5edEAkIv6yWz
	stY5R/IwfuJp8xLC9s47JO3OoguOOPFyeL9JASjBjWRipnt4egUkrAzgetj12oYaj4hg=;
Received: from arkadi by mail.hosting.lv with local id 1xhXRR-000L1W-RJ;
 Sat, 26 Dec 2026 21:28:33 +0200
From: Arkadi Shishlov <arkadi@hosting.lv>
To: dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/nouveau/fence: let the scheduler run during the busy wait
Date: Sat, 26 Dec 2026 21:28:30 +0200
Message-ID: <20261226192830.1219753-1-arkadi@hosting.lv>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Sender: User Arkadi <arkadi@mail.hosting.lv>
X-MailFrom: arkadi@mail.hosting.lv
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: ZIBZ4WYJFG7Y345RZWESVZ3VFK7CQC32
X-Message-ID-Hash: ZIBZ4WYJFG7Y345RZWESVZ3VFK7CQC32
X-Mailman-Approved-At: Fri, 01 Jan 2027 15:47:25 +0000
CC: nouveau@lists.freedesktop.org, Lyude Paul <lyude.paul@maintainer.cc>,
 Danilo Krummrich <dakr@kernel.org>, linux-kernel@vger.kernel.org,
 Arkadi Shishlov <arkadi.shishlov@gmail.com>, stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/ZIBZ4WYJFG7Y345RZWESVZ3VFK7CQC32/>
Archived-At: 
 <https://lore.freedesktop.org/20261226192830.1219753-1-arkadi@hosting.lv/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arkadi Shishlov <arkadi.shishlov@gmail.com>

nouveau_fence_wait_busy() polls the fence until it signals or times out,
normally 15 seconds, without ever giving up the CPU.  With voluntary or no
preemption, a channel that stops making progress therefore stalls
everything else on that CPU for the whole timeout.

On a single-core Athlon XP with a GeForce 7300 GT (G73) the channel of an
exiting glxgears (Mesa 21.3.9) sometimes wedges, and the machine freezes
for 15 seconds in nouveau_channel_idle() before "failed to idle channel"
is logged.  Booting the same kernel into full preemption removes the freeze
but not the wait.

Call cond_resched() in the polling loop.  It only yields when another task
is due to run.  Why the channel wedges is a separate problem.

The issue was diagnosed and fixed with Claude.

Cc: stable@vger.kernel.org
Signed-off-by: Arkadi Shishlov <arkadi.shishlov@gmail.com>
---
Tested on 6.18.71 with voluntary preemption on a GeForce 7300 GT: the
channel wedged in 7 of 8 glxgears exits and a process waking every 0.2 s
was never delayed (longest gap 0.21 s).  Without the patch a wedge stalls
it for about 15 s.  No other card was tested with the patch.

--- a/drivers/gpu/drm/nouveau/nouveau_fence.c
+++ b/drivers/gpu/drm/nouveau/nouveau_fence.c
@@ -314,6 +314,9 @@ nouveau_fence_wait_busy(struct nouveau_fence *fence, bool intr)
 			ret = -ERESTARTSYS;
 			break;
 		}
+
+		/* A wedged channel keeps us here until the timeout. */
+		cond_resched();
 	}
 
 	__set_current_state(TASK_RUNNING);
