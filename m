Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE16F606A31C
	for <nouveau@archiver.kernel.org>; Sat, 28 Nov 2026 16:18:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfKnyK9c
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C0DB910E7C9;
	Sat, 28 Nov 2026 16:18:22 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id A62D4403F0;
	Sat, 28 Nov 2026 16:18:17 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1795882697;
 b=Oql6mW92UPDwxlAuT4TVsrW2XAr/R4dN2XUyZO3zsWRmPUs7KX8JpSlOTjiANUeQbRi5j
 4srexHae5DFB/uf6EPJ6STtJlYm2XE2d87JP7eBDOae+b6v9cjfFRLojr3FyoLzDo8om3eg
 UfLQp2ONuCP6RcPvdgPmGbBkcE8VqhkheVKNEDDaObtGK7ApMuI9AoANAyA/DP1EbYX2Z8j
 sAnq+zzqj1rzhW4O23A8L5HC9IU+g2ovUXnKJBoJfO4iemIq4YbY0rF+DOcyKiOD1YTypDo
 lGtWDyk1kVn0oQ1FjTFLvb56MCI61GJzAL4Hflz3ToeeCggpj7N6VbN/sRlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1795882697; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=NQVMeYk3238ZN7qJr+WJxeI68VVfmiTTOo9wXCm9I/o=;
 b=WmJZgtrpFgo0MvIPPPGJYbe+Mwe4zlL84FWrqAfODdyLtFRFnvcdKX0QSCu5ZCMG93cV6
 SNIaxVEUoWigshaBDv0OIaxk3pjrWXjUmbw0NoPeD6M5hONMToh4SGP7VpH2nRinjzS0Lqo
 5t3egscStuMd8vtiQlTsqHSyIYhlazQooWBXFPj8y8gZ3EeoFCZpH9DPImpmQJTq14iD7xe
 GEj/zbNKKNFoT4x1xW5uUBMJbYvMlgZw8gC9Yf6SJPYklyu/XftryRO5DuK5g52yVzjAAp9
 rKs4iOXh2Zm/mFFwKuZPXiMc3PNZ8wiViYcXXguAeytyEf1TgosLfGLJDhXw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 79B9540264
	for <nouveau@lists.freedesktop.org>; Fri, 27 Nov 2026 23:42:02 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 67CAC10EB21
	for <nouveau@lists.freedesktop.org>; Fri, 27 Nov 2026 23:41:57 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so87663925e9.2
        for <nouveau@lists.freedesktop.org>;
 Fri, 27 Nov 2026 15:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795822916; x=1796427716;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NQVMeYk3238ZN7qJr+WJxeI68VVfmiTTOo9wXCm9I/o=;
        b=KfKnyK9c16fAn8YS/6akkdadDjaYKLS4QQMPyV5ROdytwPk2aomE0CCwgGdTmqDGIw
         lLuWI0qnwBuA+ea28U/mDr8X9xGhe7MrxeJsjTQcnGTS5qxiO/RPs75bL2IBWyZh7juX
         eyFdP9dUq94XARQIOI3dI4vJ8fhBE4VjBCQ6YqnGcQtD63YSfyj7bzg+aO//ZL84s+N7
         LM5RGPRLISCVQgN/CmWdPbYOq718fecKc0RjouwSafc5LDM0F5Lb8L8w+Eq/iUXR6w1f
         z+2XZ+7BKwhTt2wIXn2lVmHyps5fMRqs8WkCHIQBp5xID1wtCbsUR2nk1r7Gxo6YvoCB
         788A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795822916; x=1796427716;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NQVMeYk3238ZN7qJr+WJxeI68VVfmiTTOo9wXCm9I/o=;
        b=fzTUsoJHdk7fp+++2VtxbKD+9prN4v0nXBeUYq1TSPwwhzSMsm0V4GRrt9MlNiGCtL
         2xG8hQ0lfnE8if+TWVg/XbsbDN0AGzy4c8OtOF/0pSoUDrOkQC8Wc/RUSxPehOM50QOY
         1VECAW1J97tF8hChvv5HDXJO7xXMZuuKZne2JqBkPjeOaC1Li42hB75GElJXLoQVGAzv
         6rkBSIiO4wRwO66rxXX6Nxu0YpEa/0FZVLgBoQeNnM+S6KGVz3I+xbjjrHfgAy3VnRcJ
         iTdEuz3O2D80BMBQ/DjfD1hgsxudFI2ie1Otbe3MKJ2r/M0BnBYspmK3UUmbqae8BACJ
         mVfw==
X-Forwarded-Encrypted: i=1;
 AL+hErFGs/c+VHK7Ts5yof8YZ7FZEkRCGQxd1RCRwAQ7/BWczRU3M7wyp4jX9nGUkR20riTk8UP4pDDr@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9Sy9xBEw1MuUqyW4K12Vj14rslK+5wALb30i0jhvR3j7MOeHIi
	c1j7qfog9+tTiD79vpQ8EyIifn+KECVs4Krg6WlXAWFVu/p9FGvFH6gF
X-Gm-Gg: AZFdTZfhSwy7dYE/xp3W8NBeLYvGxXX9gaKcyAYpM5K9PkhkREm1SZjbUW2KC3jnFf4
	Pg1oyb0oQ4KwSu/qJD5syS3qRoDgnu3fbabsxdR+h9PTuTlMRIxtzxIcFlt7aW+c7asMAaONO6d
	ZvMKnMViVjQTNNX4FuhAwcdAEK6SLpas5X5Dc7wzGdsyNoMYCAGxgxwr39bcj7jurIg8ui5A/ya
	dhd0dHW0qIyRyIG4NRso22peTI6DmLlkSbjX9Mg9sDY1yrNpzwixWg1I3phKxcRAEC3K1dUBBhi
	fPgtgYd3wI5lUbz81101LeEY9F8tlyt5UL6V6LnJjOZZdC590wQh1/C/N0cZcfkJZ+WUOuog/kI
	T2vGlw9yEcEMdiNXn665qIuAXZDJ0RxivrZiKYrFrxmWZEie8WKDDWfmnZq+vQpkxx8pks4tcp5
	ndofOgYkZ8gM+DkZDh9ZmhD/ny3biafblWzWNBPrVqEhlr+Y9yVNUfprxqlnRgRu0sRbtO9F+CX
	o326q0e+GmDhrjXoj6avUvF9wv7uJUptiTfKABGy3zYX1FGw+RUwur/o9whuxmDyXoM5jUnOvjG
	+TntH7yN55UtrK4rujw31bk4tF4Six7dmW/ppJV7byCs5OTcF3adufJq22vyX6U63XBqdWQUYFR
	/gxHL
X-Received: by 2002:a05:600c:5308:b0:4bb:76d6:1f5d with SMTP id
 5b1f17b1804b1-4bb887ca192mr532417645e9.2.1795822915457;
        Fri, 27 Nov 2026 15:41:55 -0800 (PST)
Received: from utux ([86.49.161.202])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853b216esm789171825e9.12.2026.11.27.15.41.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 27 Nov 2026 15:41:53 -0800 (PST)
From: =?UTF-8?q?Lud=C4=9Bk=20Habarta?= <habarta.ludek@gmail.com>
To: lyude@redhat.com,
	dakr@kernel.org
Subject: [PATCH] drm/nouveau: fix 64-bit divisor truncation in DP SST
 calculation
Date: Sat, 28 Nov 2026 00:41:26 +0100
Message-ID: <20261127234126.4539-1-habarta.ludek@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-MailFrom: habarta.ludek@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: XS5H3DSY3OOSX7QXYF344QPNFMYZOBVG
X-Message-ID-Hash: XS5H3DSY3OOSX7QXYF344QPNFMYZOBVG
X-Mailman-Approved-At: Sat, 28 Nov 2026 16:18:15 +0000
CC: airlied@redhat.com, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org,
 =?UTF-8?q?Lud=C4=9Bk=20Habarta?= <habarta.ludek@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/XS5H3DSY3OOSX7QXYF344QPNFMYZOBVG/>
Archived-At: 
 <https://lore.freedesktop.org/20261127234126.4539-1-habarta.ludek@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DP SST watermark calculation uses div_u64() to divide ratioF
by the total link bandwidth. However, div_u64() takes a 32-bit
divisor, while the calculated bandwidth can exceed U32_MAX.

For a four-lane HBR3 link, the divisor is 25920000000, which
is truncated to 150196224. This results in ratioF exceeding
PrecisionFactor and causes nv50_sor_dp_watermark_sst() to
return prematurely without configuring the DP SST stream.

This was observed on an NVIDIA GA102 (GeForce RTX 3080) with
GSP firmware 570.144 and a Dell AW5520QF connected via
DisplayPort. Video output worked, but audio remained silent
despite valid ELD data and successful ALSA playback.

Use div64_u64() to preserve the full 64-bit divisor, restoring
the original arithmetic semantics before the conversion to
kernel division helpers.

Tested on GA102 with Linux 7.3.6. DisplayPort audio works
after the fix at 3840x2160 and 120 Hz.

Fixes: 7e6bd6409b66 ("nouveau/disp: fix post-gsp build on 32-bit arm.")
Cc: stable@vger.kernel.org
Signed-off-by: Luděk Habarta <habarta.ludek@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/disp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index e91130f93db6..7634147c01ac 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
@@ -1661,7 +1661,7 @@ nv50_sor_dp_watermark_sst(struct nouveau_encoder *outp,
 	//
 	ratioF = div_u64((u64)pixelClockHz * depth * PrecisionFactor, DSC_FACTOR);
 
-	ratioF = div_u64(ratioF, 8 * (u64) minRate * outp->dp.link_nr);
+	ratioF = div64_u64(ratioF, 8 * minRate * outp->dp.link_nr);
 
 	if (PrecisionFactor < ratioF) // Assert if we will end up with a negative number in below
 		return false;
-- 
2.56.1

