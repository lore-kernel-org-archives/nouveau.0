Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1C1606A31F
	for <nouveau@archiver.kernel.org>; Wed, 30 Dec 2026 23:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kssGI8Xs
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 77D0A10E7AE;
	Wed, 30 Dec 2026 23:45:15 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 5615E406F3;
	Wed, 30 Dec 2026 23:45:10 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798674310;
 b=gMPHhwWkQbCEsXAP2IeYPKyg0cODgWYymJPltqjsLDsMcE9QIv/wjPCw31QAan7qu7kqV
 e24nkwcDdIl+PgbUdCnnskgGFEXD49HVq9yjKwwwYYJV4ZNYcW92KJ0r0cN+cDPt+mpbi5M
 QDtKThJeudGOShzrhfFzY0SpeCrddOb2IscZw/0v6i/bDuu7x9Zyb6bbTFk/vmv9QiXjv74
 sQdS19ZZz2ib396Nj3hw097Xad5SPC8YyIyO9Ft1bMuIMbHWrfKK+vo/W0OW0r/M1QD+pEC
 VANSuC37e/i/JX9lk4pLapx7FmiTx6zQkv/IudJqPvS3AYv041lo9UNSOVVA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798674310; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=5wPcyaQm52eMr61s9o660OxrHwrSKQXgYxWFdB5YaCw=;
 b=x/q3UPJjHk7r4zmWqWWFXp+k95sVkmWr0paiYeleU/yWRUj1S5XQY2ej3rNJw4S08Sx8T
 LMx2RSEaBEQVCsYZIss+Sib1wu39IdgzUI0DwY1fUXOPf8ZqUsnVDLIzVHpfGH3HWoXch2X
 qyGV3ZAz35VLjFPIJMAkgf3mGwSolPXhUXL3bB5kG55sPUgVS/fYwoEohn3z+apfDbGkQ89
 MJhaE7jrxPx+SxgNXttx8x2um08koKyNcVlOQlWirzvhIxpdSsVV9LtPIMsa8i1k6a2gBcR
 T6YAUXr6+2Y7omwTDGhbIylJJROWwGe4CCOgUJG3wcXWXKJ9jgRrNIPGOJ7A==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 270AC40026
	for <nouveau@lists.freedesktop.org>; Wed, 30 Dec 2026 23:45:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 142E610E021;
	Wed, 30 Dec 2026 23:45:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B36DB42E49;
	Wed, 30 Dec 2026 23:45:01 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798674301;
	b=FYCi6wiKIHILZgkmY6gnTfNQLJ0FCeRppPdWDByfupsvJIbZlclJEHP6/TpbnN4xc16l
	 w6v9sbS8BRuDtVeOdICXd+ZbKtbOH0+Gu7kDjf03PA3uNw4dKcVLbzOTtivTPVVeoUliD
	 sx2kzGJ5SJTYS2BNrCaOQcaka1FZ9k3qP/0tMr5v+lvgSuWjQ+rxL/isJqXabv10aZOzQ
	 OO0LqdR5bqT1ttj7aQjKl3kEbfMXL0yOZGUQ0jRQleb8FvRjEdq25tVIVmZXTKfA5A6yt
	 poMZQcwKD4SIQjHpoRZlM2/Otv5aaCyl3z9GE+339hvThXfaiYFaKTd1LpEmSGAsKWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798674301;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5wPcyaQm52eMr61s9o660OxrHwrSKQXgYxWFdB5YaCw=;
	b=zrFNuQxYwinNdco3DVgF/E4Fyo9FcStQGXvLTmHwXNaAwYcsjgGrxAABatTTILNs78ku
	 oIFz69zTic3M5TiHD3XJsXvdOeMzIXhVr067uQIkMbpwNInSGKgutPzorbs21auVTcoPx
	 5yENPMcynAsrw+2cNEm/5SbsmV5lt21Z18A0cdO6EpO0wEVe2zNkMOdyKUqxmkMcXIHXU
	 nq2LwTYLM9wkYobNL5doHH6lztDvvnQDUQFe5c86Qu9gjAJy9nPnaELbxqpDNQfa+FaQN
	 ufmfIH8ScbzYdo2nNyIIOSn/TH1jBkLHs+S6S9O+Gxqa+5NPwDb6jpKGjsB/VvSLCkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org;
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest
 SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2DFC21F000DA;
	Wed, 30 Dec 2026 23:45:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798674301;
	bh=5wPcyaQm52eMr61s9o660OxrHwrSKQXgYxWFdB5YaCw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kssGI8XskodxXbFPphhDCAzgZRp/DWNbCqizvFFi0W0S3BdS0pWRDshA2xbGWEZYC
	 ffmegO535Y8/+VFOUt5sfAE7/mzeAbU9Bxhk+HY2jh4/d6CzxB0ulcPXRBMvyhiJLy
	 cNAiHXVxB6v+mTd3TJbtiXEwy+sxA1CSp0GaqHqdDsEMgryZfRowRfnAJhwOkADq22
	 aUt9vkSrhATc+Lcv7UmfFDysFFnolthamWe/qDRMUZBm1ouk8H8h1fsHihugnWyGqZ
	 3hfXGKGgPwqm9Um6Qs6/S+f1q+OdJ/I5SL4OYvCsxS94LjH6kV6VChrnBub/dronWl
	 sMwMTLIQa1qyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9457F58CC7;
	Wed, 30 Dec 2026 23:45:00 +0000 (UTC)
From: Zakaria Mahsin via B4 Relay <devnull+zakariamahsin.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 18:44:36 -0500
Subject: [PATCH] drm/nouveau/kms: fix dithering_depth property comparison
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-nouveau-dithering-depth-v1-1-c44bbd060d74@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBBA0avErBswpaKuEi1KZ3I2GloRRHdPW
 v7F+w9kSkIZxuqBRJdkiaFEU1dg/RI2QnGlQSvdNdooDPG8aDnRyeELDRs62g+P7cpDy2x7xwa
 K3hOx3P95mt/3A8fdoxZpAAAA
X-Change-ID: 20261230-nouveau-dithering-depth-5bf95ffc7df3
To: Lyude Paul <lyude.paul@maintainer.cc>,
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798674300; l=1152;
 i=zakariamahsin@gmail.com; s=20261230; h=from:subject:message-id;
 bh=qcmHg8HarC19Hy5NplCdKMvDRsKzRNCMUjfaDcYkuJM=;
 b=/dTTtXwktuWcJCUmh7sLahw2m15TkKpUI9+8zMX1dW24CcfLCjT7jIfCXTIn+uaF0q//1859y
 ZqVV3v/wpQIDpZfluSFOgRqBbN3LpGgS72+35Sc4o1oT3A+XAL0pUWN
X-Developer-Key: i=zakariamahsin@gmail.com; a=ed25519;
 pk=WukH/6OoGhMOIA/gLTqU78a8g33CbROoxyCWwJGYQuc=
X-Endpoint-Received: by B4 Relay for zakariamahsin@gmail.com/20261230 with
 auth_id=2057
X-Original-From: Zakaria Mahsin <zakariamahsin@gmail.com>
Content-Transfer-Encoding: 7bit
Message-ID-Hash: JBOGEQ6TVU6WFAIZLE4QHJAYTZW3H3A3
X-Message-ID-Hash: JBOGEQ6TVU6WFAIZLE4QHJAYTZW3H3A3
X-MailFrom: devnull+zakariamahsin.gmail.com@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 Zakaria Mahsin <zakariamahsin@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
Reply-To: zakariamahsin@gmail.com
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/JBOGEQ6TVU6WFAIZLE4QHJAYTZW3H3A3/>
Archived-At: 
 <https://lore.freedesktop.org/20261230-nouveau-dithering-depth-v1-1-c44bbd060d74@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zakaria Mahsin <zakariamahsin@gmail.com>

In nouveau_conn_atomic_set_property(), handling of the dithering_depth
property erroneously compares val against asyc->dither.mode instead of
asyc->dither.depth. Fix the comparison so updating dithering_depth works
properly when val matches the current dithering_mode.

Signed-off-by: Zakaria Mahsin <zakariamahsin@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_connector.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c b/drivers/gpu/drm/nouveau/nouveau_connector.c
index ebaa29fcd..435cda0ef 100644
--- a/drivers/gpu/drm/nouveau/nouveau_connector.c
+++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
@@ -195,7 +195,7 @@ nouveau_conn_atomic_set_property(struct drm_connector *connector,
 		}
 	} else
 	if (property == disp->dithering_depth) {
-		if (asyc->dither.mode != val) {
+		if (asyc->dither.depth != val) {
 			asyc->dither.depth = val;
 			asyc->set.dither = true;
 		}

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-nouveau-dithering-depth-5bf95ffc7df3

Best regards,
-- 
Zakaria Mahsin <zakariamahsin@gmail.com>


