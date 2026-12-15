Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B944606A324
	for <nouveau@archiver.kernel.org>; Tue, 15 Dec 2026 06:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T4CKveR2
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 77A2610F5A0;
	Tue, 15 Dec 2026 06:14:36 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 8A12540AD3;
	Tue, 15 Dec 2026 06:14:17 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797315257;
 b=t7hFGXjhsRU6jHuumYeL7S2r9CGY0g928bdfyhg4iV72aVLQDCZTW4qSloOa5/pUU2SRL
 wdha9VBRkDprb/qsw5nKfry+rt751kX9R0gYd6Ztsb22ZwIiSyO1g/YQdS+EMirjhm4LLcI
 SZevREd7IqSPwU7Rv50XThTObOjLnNKIQXxz666IFW31EJ7xX/1fxbrZKYG6ICyrjOsP/FA
 3QXoyZ/QRhoXjBaphLA5eTUrA1f/vrh+I8owjtdqqqKYGjYdUaA/lOQaM8Eerw1oIC4kuMJ
 U15oODWbpYN9Odr1LG/7Wyhx4fphxlRjD5HlKs8H7j78MQcWbb7r3OIlPakg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797315257; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=WEYZrna25LP8/IbryXzyysGIoFEQT2r/wxsg2xo/VUA=;
 b=Vs1Hf2V+XiNwTuJvCqgS5vwp/7wL0ujIgGTcuKaUxYcQ6op9gAODKMAOeWrEiWN6wAihK
 n+NSEOQD4/s/Tj2Upv/WwtvQN+QuwGKa9efOXHmWEpojTFurblFOtzhwNGfQj4pG4HR9JAZ
 TARuWz2qkSviXqqTrV/DVhzccH24hM7toey3wwP2mQNg6s/e1CY4g61Wc3S/BWhKkZbih5m
 cNnwCSra5rMSap+hai1K4mB5ivz6w1Q6yCBC4wY6wIOQ0s7Y0yrJIRchnKWZN5f8Ucnreov
 jIY1BCgb1CyK0KnXLR7wwhBILY+un8ysu/wA0HFM6rLw0ifiAtM6T0qI7czg==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=fail header.d=kernel.org;
 arc=pass;
 dmarc=fail header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=fail header.d=kernel.org;
 arc=pass;
 dmarc=fail (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 250C4402DE
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 06:14:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 1C23910ED08;
	Tue, 15 Dec 2026 06:14:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F3D3B40421;
	Tue, 15 Dec 2026 06:14:07 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797315247;
	b=gyXcWD1fvK9MW2+NHPnLZWnTxbXSdwdQxnYMDz+NiqUF7x5IfQ+orqOeO1exnGAIRXbs
	 7TeMzm77Zyff9+UL63n+V7MX1FRDlQzBHE3jap5sZj+ELZK/uzpcBfeV4F9I/fl8oQK52
	 R9Bito64rnxq/+Jd5TPVkQguYWsLACiND11R1LCzfO/ev4SXf4Bz3QPZDowwjDpa9M6a2
	 HtoY9BEhwpyU7wxm6BBJ4JnwNpGRx1feqH8/9H9MZ2DBEBcEvnirNwvgmEKdhvGhme8A0
	 ydLTUBXDWBX5eLofyD6WUxV8CWCdU39S0lwjdG8lXLVomgShIuJUUwHUMF0IO3zKMBQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797315247;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WEYZrna25LP8/IbryXzyysGIoFEQT2r/wxsg2xo/VUA=;
	b=sIKkH9Lqfam7NLiV9sjBTPg5QeRSSIMYwlrJTu7TYfjG7JBFBX0qlc9Rs1NuHRaxyjjC
	 TtRfYXpENDh1skIC4UlwcUFVTzBeNbhR8kFsVZj0K+Rwh0xkzYUNR4163AZChUdLTlT7y
	 wTZPTyI1wxdU9SRfhjgwbpZazQeW2DZ1p9tU/7AnYKTEGSvfTszCZcGvqexrT3j/W1EpD
	 m9yRrxIxSNVZrS7iOormNpRCSqhi3hK6geISWDYANAak6jbRETXUwvwY/zlLKvv+F5Omx
	 2DN8+JgPIX8rJLsSNCnmlL7jo8OTualXYLA4doV91xytun2YCTHEd9mubuwCJ+u3/eA==
ARC-Authentication-Results: i=1; smtp.kernel.org;
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest
 SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 383981F0156C;
	Tue, 15 Dec 2026 06:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797315247;
	bh=WEYZrna25LP8/IbryXzyysGIoFEQT2r/wxsg2xo/VUA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=T4CKveR2IFE7/n24uiPUr28kcRqlsMJTe3NK+aetYhwZu+VK9C18TdRwjPkCsUgbB
	 j0iVvrTC0nFvfBs5qqQbIPzYdX27fm/KkA+sx8SESDB3SXsfxFxYWd/I9WgXrKMEyZ
	 m+th4p1lSBD1nmPFGtNrh7/Ur7CkCP+n0UQaVOn8mx0hyWBDKpd4hGIFSwtAUb2P5H
	 rGSaZAoPkS3kxC7QhZbm4OZxRixuZM7DfT30Pf7H0pMdKgMu2jH+loqEK56mICUKV1
	 DgqwlttLRSkxN5HBaAj62kpzTazetKavqU0p0+FxizQyfEpXBs3/Dw/l67GFvNDWe0
	 j7w5JjIpC/MWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BA4FB53FD7;
	Tue, 15 Dec 2026 06:14:06 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Tue, 15 Dec 2026 16:13:58 +1000
Subject: [PATCH 3/4] drm/nouveau: add a separate lock class for internal
 drm client.
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-nouveau-no-wake-v1-3-f498cc90a688@redhat.com>
References: <20261215-nouveau-no-wake-v1-0-f498cc90a688@redhat.com>
In-Reply-To: <20261215-nouveau-no-wake-v1-0-f498cc90a688@redhat.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1549; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=UjgdOfbFujiCvXtpqU5AH5YEJ8b3+1UvGtDvg7dLa20=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrINqsyh/AGfH+BRmreFXh0T6Rp3Ve/7Xaek9fX
 ik5IMdVVSOJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCayDarAAKCRAMdPNZecSG
 vnAvEAChNBkb6MCXWZUYCVVl3UvtfkfCU3xoSO/C28B3KdtFVqjxjAMnAV81lEEnlbo6JWtMUuv
 Yrgd1OOgTcuCyIOlOi1GOdHQh+0uM2e47TyLmWzWM0SOpM086JSnlCk+AKqp5eP4L7xqzhf+f95
 Waxbmira8rmJwKJXrkJ6i32JqCoi4rWnWULx8WxvYavkNyQpainZWLaW3tdyAJRpS2ZLbSD2Ivp
 Jb5tklKfeEjZqE1VZnw9EZS/3uIVLHPAngV0JGCAC2FQUBq/bT2xGPs2SvhBqSRu5m6pcon8rDl
 0wtrTBczhXcRtGV8yeBXqVYJMvzLIkLqXFx429CDPs3Quwh1TCLp41K6oQrJjjVrC/mS9UBD0GC
 mzmlMszZu0IsjqpZ480Ru51tVjnRwPO05EDLj+kzAGa+p1bk3v7nYW/PZSmIxii5uhTT+T+Tyno
 RZZX+xywBUPhzG6w5r/Q5lLgFPOxdXZWE9xvLcQjgvU6y7fE6dBFgkK4tC9mQ3c9dQpLlu3jvuP
 oeTbxLf3lZHgC1dk/kvAgsKxJha7qtmMBhCxbRSfteoOJqQwi4lMsvSNyEzPReyq9KgP1NhrrQh
 Q76YZ/tDMY6dTPqpq6/f5y/4Tq6P87uc28NtB9YZ9qnL24Vs6OpRYGkPbRwJiJDwG7KUF1RPsCl
 ixo54XFvd/vd4aA==
X-Developer-Key: i=airlied@redhat.com; a=openpgp;
 fpr=10A6D91DA1B05BD29F6DEBAC0C74F35979C486BE
X-Endpoint-Received: by B4 Relay for airlied@redhat.com/default with
 auth_id=1321
X-Original-From: Dave Airlie <airlied@redhat.com>
Content-Transfer-Encoding: 7bit
Message-ID-Hash: FNR43BNTQ4OCZJ7MAEU4QAQIMVYTK4MH
X-Message-ID-Hash: FNR43BNTQ4OCZJ7MAEU4QAQIMVYTK4MH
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/FNR43BNTQ4OCZJ7MAEU4QAQIMVYTK4MH/>
Archived-At: 
 <https://lore.freedesktop.org/20261215-nouveau-no-wake-v1-3-f498cc90a688@redhat.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dave Airlie <airlied@redhat.com>

The internal drm client needs to take locks in an order that
normal userspace clients will never do, this is due to drm client
being responsible for handling the copy engine channel used for
eviction.

Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_drm.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c b/drivers/gpu/drm/nouveau/nouveau_drm.c
index 30311688618c..8580964c95cf 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -632,6 +632,8 @@ nouveau_drm_device_fini(struct nouveau_drm *drm)
 	mutex_destroy(&drm->clients_lock);
 }
 
+static struct lock_class_key drm_client_mutex_class;
+
 static int
 nouveau_drm_device_init(struct nouveau_drm *drm)
 {
@@ -646,6 +648,15 @@ nouveau_drm_device_init(struct nouveau_drm *drm)
 	ret = nouveau_cli_init(drm, "DRM", &drm->client);
 	if (ret)
 		goto fail_wq;
+	/*
+	 * The mutex of the built-in "DRM" client serialises pushes on the
+	 * shared accel channel and is acquired from arbitrary contexts,
+	 * e.g. from TTM moves while holding a GEM object's reservation.
+	 * Give it a lockdep class of its own so it isn't conflated with
+	 * the per-file client mutexes initialised by the same call site,
+	 * which are only ever held as the outermost lock of an ioctl.
+	 */
+	lockdep_set_class(&drm->client.mutex, &drm_client_mutex_class);
 
 	INIT_LIST_HEAD(&drm->clients);
 	mutex_init(&drm->clients_lock);

-- 
2.56.1


