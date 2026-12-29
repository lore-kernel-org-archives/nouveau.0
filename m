Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D976606A682
	for <nouveau@archiver.kernel.org>; Tue, 29 Dec 2026 20:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIa4GNkj
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A8AAA10F8EB;
	Tue, 29 Dec 2026 20:36:43 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 9CFD4406A7;
	Tue, 29 Dec 2026 20:36:38 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798576598;
 b=ru3qV7PWRQtm2e7SP1P/8kAkA8+PNNBrEgoKT3dnkZ0dAql/pT8L+n3nTrU+uVWLb3S/X
 ewAV48vaqTDhOaLPB/GRITr4YixGvZf9SwALqgh3TopGNqYyqpjLc9i8DDe4YGrVFJiamrC
 GJNNV4dgLFgrxXxJlTWjF+2o8xhBAmXDRywwBBucnBU+ahXbVjYOcm4fr1INz9E4F53ynAs
 pTp5yEVri6Jpj8dYUC98O/xbX5/c0XkKSumZJQriA6u4Bs5m62RNMOlyDzRws0sWIzdumGC
 smDI/O9i1/3zjG4IV8UxN6y8ZWoemHaxanHw39uPoXqZjxTOtDsiLbpdhTzQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798576598; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=6mWSrDcGAhNEY3+bx0EvVFFZpYLFgNQVixcB37k1vaE=;
 b=obnh+YtEwJsvcUur7ijziImGMEFIsm2Piu1oGTbI6p+uVbB+XSjHtzj5Y51PIpE7L8li9
 B0/69WVfO+d1hdlI9QhSMZ6dtcV5eDMZNnXlBgXS7H5tiuQqBPCnURyJ1OUI2nylcpxsEmd
 vdUlrWna4LcsYWKsoUxMWAhy+Su/K8OAoM/qwdXUi9GBPConfb/4kJDwdyoJia65R15Uq3S
 wXeNLoqtbDJnfVPHNOT9bApX0KLjaU5weALWw89x4E6XG4OJlq0zGfiMHOqHEEmoxki4Sji
 K9dS41UO9o5xPt3G5sc7a9fWuclcY6UBCZjz6DbatXopRtZchuoFGsTJ/v5g==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id AA4E04045E
	for <nouveau@lists.freedesktop.org>; Tue, 29 Dec 2026 20:36:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9598910F8CC;
	Tue, 29 Dec 2026 20:36:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5E2E34041D;
	Tue, 29 Dec 2026 20:36:30 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798576590;
	b=jnLAb4txDsZmjpyZXnBJSbkHUBUvxbg60Jc1Vcdgv5IHnWx3QMMTgMRkSXr86gWzBYJ7
	 rHh2urMpu3pOb+58PkMlxNSWq9pt2LwH2NBl//ObzudlziJV0H3XhMXUf9SiGidzaSMPu
	 KvegCFDLbRco4VgJ5kyh2I1lJH4baS4zAiEWWWrye2TrcCJ13y4jMzFRWxa1TsMtGAyI6
	 0ZS2bzoK5e5JyTNjgVV4icFtH7O7afY6/Pz4/AY/2pQTmVFbXqh5+KDHyUzaSDPfb4Btx
	 ZTLcxEpc/yYkTfIhxgS9SbbH6+AMZsXv05SyT2H21WazRE/truO6phRanyWqvyThm/w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798576590;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6mWSrDcGAhNEY3+bx0EvVFFZpYLFgNQVixcB37k1vaE=;
	b=Fza7rHl4WTsEwJrvmh+rGyD1XDI9yd1KKN80aDwEk1LCLrlVwdenPgt8RzlW8uGjZEA1
	 gyVElVOIxtB3R5vlryliXSWVdRcGUnkCQWeWrA+wjX+gbIFmY0Bbv87Zeu+334a3AhHev
	 t5r/Xzmn+kIrHZy/rqYGwEtMVAF0M4/ukjIyUizWgW/Ao34Z8I2j3zWi1bqMnxg1aQ6Pd
	 Flhqh9luM4p8fcyKo626KxwMuRWOTZhw2DDJ42IvMjq3ySoV02sw3x7vZ+vU6Y5GNF85P
	 W1cwqQoDA6+mVyVvbMuaIuE31SVzMmLOg23sJilMV9pce00TmzpAO0F4AUg0h9mM4tw==
ARC-Authentication-Results: i=1; smtp.kernel.org;
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest
 SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD6C21F000DB;
	Tue, 29 Dec 2026 20:36:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798576590;
	bh=6mWSrDcGAhNEY3+bx0EvVFFZpYLFgNQVixcB37k1vaE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OIa4GNkjrMkxXOIzSQDCXE/CAcfPg3vgKYXOJT5R8ZaidLHQr0EcC080YiWDLaw1J
	 scb9Db8vCB4fofToBV3hng2cWX+zqqM78eoahbGeB9OaedG60/wMWeXz1K6JYyYGmg
	 cb+wZhB8bAnUVZBOj/DkrMqZIy3AsfU/Loj0g12vAonPAHns5GISZLQXJLK4mMgg1Q
	 FSlDMlsUZLVkl5RdYN2slTPviyk+T4Eeb6bw6KZAFGW9o/S7O/zj+P36SB8fdvek/8
	 JGE6dTC0fZ+uZvMqkvhJ+wYvzF3rGACiJCa3Hvc5SbCoaJey1fOUP+eVRIAmP47RzG
	 2kk/pxV3ZsCLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 39445588AD;
	Tue, 29 Dec 2026 20:36:29 +0000 (UTC)
From: "David R. Hedges via B4 Relay"
 <devnull+linuxdev844.thelittleman.net@kernel.org>
Date: Tue, 29 Dec 2026 14:36:26 -0600
Subject: [PATCH v2 1/6] drm/nouveau: cancel the DP IRQ work when the
 display is shut down
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-nouveau-dp-relink-v2-1-7dd29fe01bb8@thelittleman.net>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
In-Reply-To: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jani Nikula <jani.nikula@intel.com>, Ben Skeggs <bskeggs@nvidia.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798576588; l=1965;
 i=linuxdev844@thelittleman.net; s=20261103; h=from:subject:message-id;
 bh=mqQptOMjJx3yyoaixnTLYCj3bRE2Krtt2OFB3oG4nkA=;
 b=gOxAhkeZ90mOibYwXh/FY3hmSQoDCA3inNmHltUIiGnFeieXHeDveHJUmDNPRWIk9Wqlqphds
 v3F8OgJpbBRCcNpFja8B46bfv8siyqu18u1fI+Q7HZz46LM5BNf0ssS
X-Developer-Key: i=linuxdev844@thelittleman.net; a=ed25519;
 pk=Cynzuei/w0GLdh3LuNJdvH7aaszLrHSxY5UyujS7l+g=
X-Endpoint-Received: by B4 Relay for linuxdev844@thelittleman.net/20261103
 with auth_id=1397
X-Original-From: "David R. Hedges" <linuxdev844@thelittleman.net>
Content-Transfer-Encoding: 7bit
Message-ID-Hash: EMIOGPFXD2LDB3ZP6LBLMDQ6TZJLANOY
X-Message-ID-Hash: EMIOGPFXD2LDB3ZP6LBLMDQ6TZJLANOY
X-MailFrom: devnull+linuxdev844.thelittleman.net@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>,
 stable@vger.kernel.org, sashiko-bot <sashiko-bot@kernel.org>,
 "David R. Hedges" <linuxdev844@thelittleman.net>
X-Mailman-Version: 3.3.10
Precedence: list
Reply-To: linuxdev844@thelittleman.net
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/EMIOGPFXD2LDB3ZP6LBLMDQ6TZJLANOY/>
Archived-At: 
 <https://lore.freedesktop.org/20261229-nouveau-dp-relink-v2-1-7dd29fe01bb8@thelittleman.net/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David R. Hedges" <linuxdev844@thelittleman.net>

nouveau_display_fini() blocks each connector's IRQ event and, unless
it's runtime suspending, cancels the HPD worker, but leaves alone the
IRQ work that an earlier event may have queued.  nouveau_dp_irq() can
then still run once nouveau_display_fini() has returned.  On system
suspend it goes on talking to the sink over AUX and schedules the HPD
worker again after it has been cancelled.  On driver unload it can run
after drm_mode_config_cleanup() has freed the encoders, which it looks
the DP encoder up among: nouveau_connector_destroy() has cancelled the
work since commit f60849975a88 ("drm/nouveau: cancel the DP IRQ work
before freeing the connector"), but connectors are destroyed after
encoders.

Cancel the IRQ work once its event has been blocked, before the HPD
worker it can schedule is cancelled.  nouveau_dp_irq() doesn't wait for
runtime PM, so this is safe on runtime suspend as well.

Fixes: 773eb04d14a1 ("drm/nouveau/disp: expose conn event class")
Cc: stable@vger.kernel.org
Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-195994@kernel.org
Signed-off-by: David R. Hedges <linuxdev844@thelittleman.net>
---
 drivers/gpu/drm/nouveau/nouveau_display.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_display.c b/drivers/gpu/drm/nouveau/nouveau_display.c
index 38693432a0aa..c1e36a004a8c 100644
--- a/drivers/gpu/drm/nouveau/nouveau_display.c
+++ b/drivers/gpu/drm/nouveau/nouveau_display.c
@@ -598,6 +598,11 @@ nouveau_display_fini(struct drm_device *dev, bool suspend, bool runtime)
 		struct nouveau_connector *conn = nouveau_connector(connector);
 		nvif_event_block(&conn->irq);
 		nvif_event_block(&conn->hpd);
+
+		/* nouveau_dp_irq() can schedule hpd_work, and doesn't wait for
+		 * runtime PM.
+		 */
+		cancel_work_sync(&conn->irq_work);
 	}
 	drm_connector_list_iter_end(&conn_iter);
 

-- 
2.55.0


