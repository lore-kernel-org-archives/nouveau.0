Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09B7606A31A
	for <nouveau@archiver.kernel.org>; Tue, 22 Dec 2026 15:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sN6WcOg9
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9B94510FB50;
	Tue, 22 Dec 2026 15:56:00 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 2C2854108B;
	Tue, 22 Dec 2026 15:55:31 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797954930;
 b=IlpAljvW1JRzUsqiXVDjFIx8Zcjg3LQE+yUaoCrRi6Fv4z3T7A+6j1XpRfKkPkBL7VtCB
 vcl/pd/yiyW13/mp62TvWYL+XnIkjorzRfMxgeY04+2O0Eb2S7dejeneA5Idkny9MywQfEq
 UmOd+3khsfEm7JBsWGKb/HPmqcps8Vf5ZPeX1dJXBIj1sKXg8LP5zcxLdZ5qlP8Wt1Ju3Ez
 2eyyBusxwjog99w2gPWr0pBoF1QK8tYkzyCrmWITfvEUMLwqahiEyUafGSWg3cGAOoS3RW7
 Z0nh0nJX4hWJpbBXNfQhClJobgwy/pqZjMEU7LEXRghpHAaJ9rO1iCmBtenw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797954930; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=dDo5Qfmno9osWcFgVF1jh44QWBYZk6S31wgJoNiSW3Y=;
 b=UmcGYQ8OgFGRVzGYPXcpIs/DyhYbmQkatGqwE99wbTlKAqt2anHbTe6hBi3BXtQhlIdQI
 OsOO8Ik6p1Zle1CUP1hkjKmBadA/OCy7vIgj3804u88ff8x9VK+Z220m11d2zpgSgeI3U0e
 /VhpAh8QQ/JcEME8MCUbCAb1v2+rEgJSKBIIiZEbDCuUqEx2wVA0871pCVQxD4/pt63U+M8
 VPNxNlxi2GmgQ1tyEpZnby8lLdzosSBMTCiWHrNs6iLwqXHtQP/NXTVZxAdMKgfK+LuTAEz
 14dXjSvqBd3DvSP5kShQ0knpbxdi4e4qq8EjiGudlpy8vojkdETgc9Hg/mww==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 14D5540348
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:30 +0000 (UTC)
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com
 [209.85.208.41])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0E84A10EA8C
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:25 +0000 (UTC)
Received: by mail-ed1-f41.google.com with SMTP id
 4fb4d7f45d1cf-6cf0c1da5adso217075a12.3
        for <nouveau@lists.freedesktop.org>;
 Mon, 21 Dec 2026 15:52:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897143; cv=none;
        d=google.com; s=arc-20260327;
        b=Jnk9/1NUCe7bbIn2obVrttFGCpt9tH8r9CIueRnuE6ufULZGrLEe2wAAihPAi5r7VE
         dQO1BzPG12bI5Ao35WaFDexa39ztRL80hYm7gkD8EKW/WqLBjcyXRSGWVlQku3uZFg+l
         OuzkHOB+L2QvEI2HJKm6w1y+6b6toeTROojNM29dxIQ7Pv15//dg47xLePhZ/i+coLkH
         LiFPkRB0/WKaUr8QYr/WTAME/EMQ5H5bDYnWZM8W4WvHwDqZYwjsBJW6jNRuuN0Ftt1o
         ZC/zlvkcWAD09szlKzqP8SIuJPFLKR42UKHLDh961Gk7Tvod0f/mgRR6wKhSX0fo/MCi
         2Dhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=dDo5Qfmno9osWcFgVF1jh44QWBYZk6S31wgJoNiSW3Y=;
        fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
        b=Z087NVjSuUYczl0pkq9P0oSip9DmMK2GDTIiu2nqYkmIB5y7EzhTowA7Zp/ECCJiBH
         z4B9a7mFkbLHCUb/CL4S6ebZ55B7OWJ9TB3cBnRKzrgiG73JPfsbwe82un/XzckugZur
         vWX9+P1cR55BxGdP0qVNL0er5K4iQA0plwYv3WxvECxLVvIqePgxdkqyoiiOrEgRYLlj
         7G44qanTwJl0NlEN4k+/X/noVblM/wN/BdOFDzyW29L/hWOcF0NcoIuCiVNA/0XQnWCc
         JWpR0ZlU27vudDZUeziybCHIyIMgEHVKUdxN3w14cmSctyDpyA8I73Beim8tl4vnQDEs
         35NQ==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897143; x=1798501943;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dDo5Qfmno9osWcFgVF1jh44QWBYZk6S31wgJoNiSW3Y=;
        b=sN6WcOg9/jeYfJnCWrGlu0ydtQFkcdXWHPcgrtPl/HAz9gDVIaV2y8CAvTIUKDpeUN
         fMo7VMJ+lh3jul6vTJssRBsKy1q6d8qF4P7q1VT7ycTItTRTQKdsR8sYtg++xqG3lE3W
         JQioT83yAUL/pq+jqJ+thvJIbU2OFiCl8PaOSu3aTnF6cKF2at0UTRi2tI4m7F2buAF7
         XgGYWhK5mhiP7h7+kcgFvsVraGYNcK9yW2CxXcU3mKU+u3fhr2UiWn7w7CyCI2qLTSIf
         qMJ61SNz1HCC+LPiwFtsp7yZj4mQAe9RIy3UK22CpCzo9zBXlY0D6O0MEPwKAHC3M6GI
         Xo3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897143; x=1798501943;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dDo5Qfmno9osWcFgVF1jh44QWBYZk6S31wgJoNiSW3Y=;
        b=s6dpYsdtgjLKLUG4QrObuFzI8qRwxMuXJyVL9psinshFELoT+5rB1Ual3vAViyCDCB
         fK8TFz6ftLoPiYzdhbOlUWV7cVkEKmiu3ZSRl69ZEbST7rjY1HGYpE0coBImuJ4oAQHY
         Kd1X6ZaiqvjhyRu/3nHZvPvk+Yww+DYCv5BQCgrYtRruxoFiZhxW9/2ezDgXjMl4O3Se
         Y8o/FlCjCvyJ8H7DiqXMWt7YuEqQxAnrWGqIH3a9S2YP6tAuAnOk6oqHrr9/lsl5pijX
         Z3AWIs0+XDsgPGjhF8aTKoDmoXQPVTInXU2s1o0llhqhQJ410Jf6BpGGtxKG/hFwEP6d
         Vdpg==
X-Gm-Message-State: AB4q+uGQ4F1HSSgiscPup8PdYlyXzOzYImZupnBxOxgGaXP2Q5tH3ylM
	CxWY5sTR5/nd3s1ane+GVcutHsD4PSti4hCMwXqVQOHsHti+qQNMo+Anw1HUDMMMQVR9Pk0oIWT
	tikEybew6R0tqdfz/C7eyzDTuElvOrexTwA==
X-Gm-Gg: AZFdTZeIZs2WeQyOnHOSBfB+w+QAcJMKmDh5mYmUpVQDoKYPg/44KG9nxk+By95a/0i
	gC3w8GCdDWD5zQ5+xVMt9bNAN8BRFjgwPQFuqo0uVQl3AWdl3XAqH8ek1+zPGOlgk2qA9eGnpoe
	7hOy7bJPuOPURetBkRD1xRGJhPpdNE4KhVNV8Wx8c8pvomE3Z9GYKwoWfCu6G/apEpId2tlwB6i
	Gle1j+VBUI64RtsVLTF2ZaTxFtYwls58x9PtRQqZWVPK+4wDQCt52D6oTfub5uj5UGI2XVitOYM
	eVmHd2dmhgMHFbidhVP7m1R/d7XRpdaLy7r5FfcbR1drHsXBB8YzgvzFrLitcVvvzBowaZJAwOR
	TIxFwNWr4xRBahocPkpPbaw5DUAYspFs6W4rL8SYcXndKh0BD+sdJOkHp94mmErE0i2dohBO0oV
	g3q+Zo
X-Received: by 2002:a05:6402:274a:b0:6c4:4db9:131f with SMTP id
 4fb4d7f45d1cf-6d2ff7d3f81mr115481a12.16.1797897143425; Mon, 21 Dec 2026
 15:52:23 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 15:52:22 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:52:22 -0800
X-Gm-Features: Aa3M54ruGGMmWnNmEMLJ9a8RSOHzW2S1nagwRqdR7UsOT7L-HfHwcVu9BBNOtKE
Message-ID: 
 <CAG_2M5_B3vEh2q7zkWFmp6hvoSTT54Ocvh+ssGRZyEdMtJOA9Q@mail.gmail.com>
Subject: [RFC PATCH 09/13] drm/nouveau/bo: handle unavailable VRAM restore
 buffers
To: nouveau@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-MailFrom: john3909@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: R7NPAZJKSBPGVT2AZ5FS373BXILQO4W6
X-Message-ID-Hash: R7NPAZJKSBPGVT2AZ5FS373BXILQO4W6
X-Mailman-Approved-At: Tue, 22 Dec 2026 15:55:29 +0000
CC: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/R7NPAZJKSBPGVT2AZ5FS373BXILQO4W6/>
Archived-At: 
 <https://lore.freedesktop.org/CAG_2M5_B3vEh2q7zkWFmp6hvoSTT54Ocvh+ssGRZyEdMtJOA9Q@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Handle unavailable buffers during the residency restoration pass.

Signed-off-by: John Syne <john3909@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_bo.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c
b/drivers/gpu/drm/nouveau/nouveau_bo.c
index 1bef7bb..96ebcef 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.c
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
@@ -911,10 +911,12 @@ nouveau_bo_suspend_restore_one(struct nouveau_bo *nvbo)
 	int ret;

 	dma_resv_assert_held(bo->base.resv);
-	if (bo->resource && bo->resource->mem_type == TTM_PL_VRAM)
+	if (!bo->resource)
+		return -ENODATA;
+	if (bo->resource->mem_type == TTM_PL_VRAM)
 		return 0;
 	if (bo->pin_count)
-		return -EBUSY;
+		return -EINVAL;

 	/* Preserve the old VRAM range and flags, but do not evict other
 	 * buffers if space is unavailable. The GART fallback is still valid.
-- 
2.55.0
