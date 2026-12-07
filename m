Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EB3606A321
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 03:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WOtcSGNF
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 6DB7C10EE5B;
	Mon,  7 Dec 2026 03:01:17 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 1484240576;
	Mon, 07 Dec 2026 03:01:06 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796612465;
 b=rbJc3FUC60Q33vXg4KuQnxg8xNXh7al5bSLLfztvdymDDkSb5Wvt14PW9A3OUCMI+BrQQ
 H8ML37d2wt0CVfiBQ+Gf8hQH1rLktyquwe4aYUSHRiQfBvW2xC77lL9VNs1+Z1X60gRrg54
 /m+JYK/fH+Dq+SamZtmuOEU9iPL5tHOADV/WxwQUoodvn9X8hCiNaVA1Xwnk+zYEYWbWZK0
 odaGb2u8n+4liQSrfaKxTCYy3lwyBdKAB+kxLYzCjl7Fb2LM+dxowk5/GHleMRaTzM+oAgr
 oSn23rXImbZ2vYv6sT858Ywn3vhhglZ4o1QLZDHu3oQgz7qNQrQg+ojmz7ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796612465; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=iGDpeH6NyPT33rwSa+VL4vHq5+7mTNKlLtUb/wQgBNY=;
 b=xWg/B8xggI98sNoBavmSdf7gOHrZl7aqVYZfCPgG0Y2+4rBB9xtEH1GXZ3dgenAjfC++h
 bxtjqr3/t7YfvFjYmgPbE0IyDCaDZ6QHWa8/17GMu3DfyETi4/OBwCCcMFctHSqsJ89SncB
 WeCcaHbioavCqhukkq7BMw2EYv2gZi5rUV8dXrRl9koejhbpSX3O5uETrXp6u9I0ICRrXvG
 g2g4SEYK6p/qkRObVsNY7sqil/I3QLX5hOxfUMTYj2RyaFQ1Qw//24Gappuwr7LHtgx/7DG
 5n4FrbakktzLpE10j4M0cTkssYZMt1/dQK9Oya1uCuyEsVWRnfTByPAVXNvg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id A729540557
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 03:01:03 +0000 (UTC)
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com
 [74.125.224.49])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9A5E210E49F
	for <nouveau@lists.freedesktop.org>; Mon,  7 Dec 2026 03:00:58 +0000 (UTC)
Received: by mail-yx1-f49.google.com with SMTP id
 956f58d0204a3-67dae7d3f7dso2886268d50.2
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 19:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612457; x=1797217257;
 darn=lists.freedesktop.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iGDpeH6NyPT33rwSa+VL4vHq5+7mTNKlLtUb/wQgBNY=;
        b=WOtcSGNFPFOj9QMcAShIPSIhkuPgIcsN+Kiu2DILrmxFWyusvyE+kb3EmxzBXyUecf
         OpXF4QlGidtmP3no1o6D5ta6oZgZz1PIAN8pSdOs9zUNyUJzCAzAInMjE89mTUiEcoqv
         wlzbXIK/Af5TCV1ey8CW7+YEshAMlFLOSaLNarHHqmtz+rgq0tAMawFFSnUc94MSK47Q
         nGNjo1eaBE1P8xFd/IJYLYQXpl4CFmj9O2dvf4sGVy466ypa2u+1ES28N5Frw3zMdg5c
         vIFRxmJhUhwpsWBxbMKnvhggE6ke4aDYoqZs680IXf64VWb9J+xAq2qRyJbyI1drIWLv
         k8Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612457; x=1797217257;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iGDpeH6NyPT33rwSa+VL4vHq5+7mTNKlLtUb/wQgBNY=;
        b=dlHLZHpVkhfJJ4zqPCYttqw5se/KFjZFTMXQ2NaZNKPetaj0GhHFr3TDJOIxi75e9B
         QJKnPklhXtMD9m+NFmLZnMuuyAeaxIqkBS5mV8ovxi2Qj1vAFb92oBPomMK5aBIvcLpF
         LsYO3kqxUpkQOugD6MumhKs0bqYxYZLq6HIG4Wgt9lya0GfLX+ZugbhMvCGn6Dx74aVd
         bW7xMTxoe26BUupVBjWGu7tsodGmuwuppwbuuWbln6VaWbpAurbyea70Z+iAoJ5dRnwI
         DMzyCCxC1EkWSDcnB71m7AqzKzG2bvc2i0S49QSj9BHNn1HIBlu7o4RI4cWo6qnVP9X3
         J7pg==
X-Forwarded-Encrypted: i=1;
 AL+hErHbGFYVgVC9HJBsMDJ9Ywmzs8LcgCMN6PsTPVv1kaamMOML1sOlY6M6TDyR9MEJNVhvxhwCIvq4@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFSk6KtgUc1vzcZJxBOEB/vm8hKK9bgyuZm6REQBrBAfr86osId
	l+Rxw30PDlANcf3T1Qwg5ijvgB7jQYddCbjWZshy4wzU7NbRjukVm/UyxLMEOrf3
X-Gm-Gg: AZFdTZd90HUyBdy9wUPq+p1RIsz+0jtj0fJMDDDdUWSbbi8b8+r1teSUJzT2iK4PI6Z
	Dz9MqRo6Csa0FPTzUUtplHfCAb/+Yil34BZxiYl7gmQ6094Gktexwb6McFbjRPi7ymlFJFEL07U
	39yszyYhTInGoQmsIUm+XLa365aI7rD4qkiaI34uXayW+6yPx8PzgW3zuG657ByqbCsy1V6NsyG
	Cio/Uiiua7HnlRtkV0BwHhmy0b+qbMFSBGuz+Qim0q4xBYWIleb8dyKVDb5pJ9UmMnaZTF16f8t
	9QZnwV4dG0hTuJkhke4bdOyeA/whn9fJjRSJhZIU368kv+hkNGh5oTPFLSpWGgc1P9XirFMUc38
	8yY9NKnVwVvYyc8DYar9vI/e5ZUkLX0KVzKcdWxt5KqdQRpvYzZUOzSwcbshSJsRIoj8UE1Edfy
	SPelS3gPHwY9k/CjlaA9YSitDLckhale9Yh2bZZTd7lkxdMlCzWubACtqa0OQoWSEEORB1E/3b/
	XgA3BwGnRwanBo6UL7N4gAZ3IPTDsUGiJ+Kr8dG4uJkJW7uKnSRPMQQaO+La3K//ABEie1k9Rg+
	F1QQ2h/Zr/R2y1rjHkpAw271PKCebv1pnWJlMT7aqvdGG4IjxgBpxdIhBHbSu8sAchKm4oURJn+
	LFYy8CyrFn5Of3+3yEQ18lHYy89z9UWKo10rSclt71A==
X-Received: by 2002:a05:690e:4005:b0:67e:a1c6:5f23 with SMTP id
 956f58d0204a3-67f7248480dmr3254223d50.143.1796612457208;
        Sun, 06 Dec 2026 19:00:57 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67f0cd0378dsm4245999d50.9.2026.12.06.19.00.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:00:56 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Sun, 06 Dec 2026 22:00:52 -0500
Subject: [PATCH 2/2] drm/nouveau/tmr: fix the units in the PTIMER debug
 messages
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-nouveau-nv04-ptimer-v1-2-15ec82782c51@gmail.com>
References: <20261206-nouveau-nv04-ptimer-v1-0-15ec82782c51@gmail.com>
In-Reply-To: <20261206-nouveau-nv04-ptimer-v1-0-15ec82782c51@gmail.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2927; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=FVh1Z6S7/BKs99IeYiepXcSoIpquaFXDBAOJtL4mu3I=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLFFJPytpu7zsk+3iJrtcps7ZyG3ecD2NZZe17JZ2Cd7
 3OERWJzx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFxzqpCR4b1Pr7XlHt
 GH3XWmd/3VHAMy26xvHpzXqfldb4fBp9P7XjD8FV/yuuG7xpKXSd4MT7LmeG/7+H7Ja4nadnEn1
 jvSJvekeAE=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Message-ID-Hash: ZYQBNPAWOUHOWLXMXCEBQOPT7TFYAXXN
X-Message-ID-Hash: ZYQBNPAWOUHOWLXMXCEBQOPT7TFYAXXN
X-MailFrom: mattst88@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 Matt Turner <mattst88@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/ZYQBNPAWOUHOWLXMXCEBQOPT7TFYAXXN/>
Archived-At: 
 <https://lore.freedesktop.org/20261206-nouveau-nv04-ptimer-v1-2-15ec82782c51@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The input frequency comes from device->crystal or from NVPLL, both in
kHz, but the debug messages label it and the derived timer frequency
as Hz. A 27 MHz crystal is reported as "27000Hz".

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c | 4 ++--
 drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv40.c | 4 ++--
 drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv41.c | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c b/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c
index f42d7abf6ad9..ff068ff7da1c 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c
@@ -169,10 +169,10 @@ nv04_timer_init(struct nvkm_timer *tmr)
 		d >>= 1;
 	}
 
-	nvkm_debug(subdev, "input frequency : %dHz\n", f);
+	nvkm_debug(subdev, "input frequency : %dkHz\n", f);
 	nvkm_debug(subdev, "numerator       : %08x\n", n);
 	nvkm_debug(subdev, "denominator     : %08x\n", d);
-	nvkm_debug(subdev, "timer frequency : %dHz\n", f * d / n);
+	nvkm_debug(subdev, "timer frequency : %dkHz\n", f * d / n);
 
 	nvkm_wr32(device, NV04_PTIMER_NUMERATOR, n);
 	nvkm_wr32(device, NV04_PTIMER_DENOMINATOR, d);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv40.c b/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv40.c
index 7e1f8c22f2a8..b7fc1f25e4d9 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv40.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv40.c
@@ -62,10 +62,10 @@ nv40_timer_init(struct nvkm_timer *tmr)
 		d >>= 1;
 	}
 
-	nvkm_debug(subdev, "input frequency : %dHz\n", f);
+	nvkm_debug(subdev, "input frequency : %dkHz\n", f);
 	nvkm_debug(subdev, "numerator       : %08x\n", n);
 	nvkm_debug(subdev, "denominator     : %08x\n", d);
-	nvkm_debug(subdev, "timer frequency : %dHz\n", f * d / n);
+	nvkm_debug(subdev, "timer frequency : %dkHz\n", f * d / n);
 
 	nvkm_wr32(device, NV04_PTIMER_NUMERATOR, n);
 	nvkm_wr32(device, NV04_PTIMER_DENOMINATOR, d);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv41.c b/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv41.c
index c2b263721f10..a5f09b59f627 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv41.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv41.c
@@ -57,11 +57,11 @@ nv41_timer_init(struct nvkm_timer *tmr)
 		d >>= 1;
 	}
 
-	nvkm_debug(subdev, "input frequency : %dHz\n", f);
+	nvkm_debug(subdev, "input frequency : %dkHz\n", f);
 	nvkm_debug(subdev, "input multiplier: %d\n", m);
 	nvkm_debug(subdev, "numerator       : %08x\n", n);
 	nvkm_debug(subdev, "denominator     : %08x\n", d);
-	nvkm_debug(subdev, "timer frequency : %dHz\n", (f * m) * d / n);
+	nvkm_debug(subdev, "timer frequency : %dkHz\n", (f * m) * d / n);
 
 	nvkm_wr32(device, 0x009220, m - 1);
 	nvkm_wr32(device, NV04_PTIMER_NUMERATOR, n);

-- 
2.56.1

