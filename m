Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E41C7606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 15:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgqQ23FY
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C9CB41131CB;
	Thu, 17 Dec 2026 15:31:23 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id C49AA4065F;
	Thu, 17 Dec 2026 15:31:18 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797521478;
 b=AtjTBwTWz48foJm8y1SF4n6YK3f370eF8B0cLB1lI8ilaRlQJW4bYfPSg7xHhMcMXUvHn
 aX+FKpFGGEv4YCVWDHfnaF5CnHSJf0N9hJyc6ReDsAi/MMRgLs36ovOlKxrjTDvo0X0UT1c
 eWose1Lnqk6kKJUpFH+zhiq1nmhJMHn5PW0xXM2thmB31H4h+Qyk23TFjezAdypnCyhHZsQ
 3yGdUh3fLO6rjBxzxMD45jE+myBFWYKC2wVSGm/uJUictT5zlIbZTZbC7t8k4jE5sne8QWT
 Kj2IYijjbn04rkLYvS/3ua1Rj5dmy9tLzIOdMF9GIdsejnTdVj7+P3QohvIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797521478; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=5nwFnqvbzlzuT3oCgjovj41sZwSK5r9ESbxLq88RYJE=;
 b=XW7igDRPZ2rjpuFMneodes2v9Ois+q7X7B0tH/3WjTn0GgrWuOMwaNR+UrTFGnvRzDvUT
 trxDrGx8+i8QD3XSodIpkBjJ4runT9mvljOudDeouU7io2GDrjCw9FlIXOmVgdtD72J2wGS
 2Y+3EqmfIdTFmVr9VlX/vkvpy04vdZ7x/BrmdzHTxFYtf32uLFShW/H6wy2PcWPb+3f2XFx
 T3StGv6LWMa+Vp3nwHgEwwaBIvtQMlnXIwL+rD55slLJPVLloXz+vGqJbk7zABssBIVDKKW
 2WS3UZArF0WABglC/SGsQLAH2oeIKnGpET/7QaG8RWmRBaJE5fmI9kiO5eDw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 45F3340384
	for <nouveau@lists.freedesktop.org>; Wed, 16 Dec 2026 19:20:24 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2CC1D10EE9C
	for <nouveau@lists.freedesktop.org>; Wed, 16 Dec 2026 19:20:19 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so1489120f8f.3
        for <nouveau@lists.freedesktop.org>;
 Wed, 16 Dec 2026 11:20:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448817; x=1798053617;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5nwFnqvbzlzuT3oCgjovj41sZwSK5r9ESbxLq88RYJE=;
        b=DgqQ23FYWB6mBVGrH3+RsZ2TltFxmf/q3en3K1WBr2/q37CLFX8Ftkq9ejHK2Rh9To
         851wY6fmrkgiMV1RMzK+J8v33YuM6MxrukxJSxd5aojuxJOkGvWLL7A0thZ9Nvh/Rl+h
         KdWgzRdYi23/Lw0H32pazDPmpV47/iEPbaLL4nU+PSXLjRB5/aytsLZNsnuxqLt4IKij
         a1s89V7aWnS5is2EPlC7+VXn6EC212YZstSdmO92fpL7F66F001Vm0W9SSHOwvxjoyNy
         mlfJmHWDZlLxDpm426A5ER+HlvCXdDHi9a6BHriZQK7kNMp6yhiYjYQT7pEcaa5txe2L
         j/ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448817; x=1798053617;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5nwFnqvbzlzuT3oCgjovj41sZwSK5r9ESbxLq88RYJE=;
        b=Q7YAoPmgVbjb1MJjseFZf6RtZGRNO5dTsOlxrOZ0cZEmJTlgL5U3XAgdjYsyqK54OF
         gxhyeWstvkjWvK0MQe4ERBm7LPpeLoAkB34WBNj+hn82DFduLZS9f8H0HKOLc05MDvDS
         n82JgRzFkEmbERqc5t+VrUu2j/qyPxynmvJky/bH3gHrTX2FmN36Oqi3OmJXE048uAm9
         pyX2coSPtjr4wpuMl/VubO0MstABCl1Zqb7o/n2HoMBLS2Ic1CKmgZPPuiDORbCI7uOK
         8bvwJucECwfeUbGuk0YoSqYQ1LebVSynT+TzZmjy/c9gigk3gUqujfdxiFxsOaeaXSFK
         i2Mw==
X-Forwarded-Encrypted: i=1;
 AL+hErECrGA/FEJ0gSuY4dPS7t6JtaupxW1rb5DecHNbtq1v5cFRLB5lnHIppmX2ePNeTPFlr+ULjZTn@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGs6Kq6ZObySY+5CSJgcA+heX0pdgc1MsOS6aCeWLXb6Rnlkr6C
	x1pH4xxZZYPqwdWjbRrsQ1+j2xELWJLZs24uzCxToBKgsBAGTfdinua1
X-Gm-Gg: AZFdTZegUQtmHrU3YRVt6AWcudr3jpxi5AIFta9+mCYDfdvaTZ4k5B9fMBuMpjC3sUa
	ZtmNOM3+4kMWVGkzxFPN5+LjV5VJRe3rRSTKwemtnO0Buybdjs6L1ZlW6QxihSMV/MCM1XJVGRH
	nB52C64zIAYEV1t2du15yLHoKPFhiexLrxDV/0O87WeE0VVE3975j4A7RX45BvtSxt6yOHEzNMY
	l3wRusB7wqo5n9R9XcUV3aXqebhUQvUw4ps+uCPfZ/nkOT8dbq6zD6vDc64RttdPA+bSzab0o1k
	5Exqn4h8Owj24T613S2wmv0mryiFAkL0eY7iZ1OXThHt3Sp27fHm+d9klEB3U9JPIp8aZGMQkRW
	Av+a1SXKBU4w1Ztz9D2M02QraBl2+BCYFPz2BQh7E8ficzRjhzZ+JspSEtcp8ioGm5py9sFFz9q
	d+yxcHvjmjdQvhJeEhzcngZToIL6GaLTxIMAlQUsEloWs1MUbGsts8ebv8Yzlu1qg//73PNkZ1N
	xX5ODehzCadIhqUEj/1jpUKcQVZaj9yrGa+vout7ZTpbIuRkmedXMYaxeVcLfBCQ3QGjZ/iEjnF
	AibBzurxn8h5ntWgO0sQQQtmWkZS5pR99qGDPERCbO57AA==
X-Received: by 2002:a05:600c:4f48:b0:4bd:92b9:7743 with SMTP id
 5b1f17b1804b1-4bd92d2a937mr73574795e9.5.1797448817446;
        Wed, 16 Dec 2026 11:20:17 -0800 (PST)
Received: from xes-pc ([94.31.78.122])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790d6esm181582895e9.8.2026.12.16.11.20.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:20:17 -0800 (PST)
From: =?UTF-8?q?Andr=C3=A9=20Wild?= <wild.andre.ae@gmail.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH] drm/nouveau: zero new dumb buffers
Date: Wed, 16 Dec 2026 20:18:51 +0100
Message-ID: <20261216191851.22355-1-wild.andre.ae@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-MailFrom: wild.andre.ae@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: 2ENP2MIDJQ4Y5H2V3OFZJCNGPPQD5Z2U
X-Message-ID-Hash: 2ENP2MIDJQ4Y5H2V3OFZJCNGPPQD5Z2U
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:31:16 +0000
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 =?UTF-8?q?Andr=C3=A9=20Wild?= <wild.andre.ae@gmail.com>,
 stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/2ENP2MIDJQ4Y5H2V3OFZJCNGPPQD5Z2U/>
Archived-At: 
 <https://lore.freedesktop.org/20261216191851.22355-1-wild.andre.ae@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nouveau does not clear the memory behind a new buffer object, so a dumb
buffer in VRAM starts out with whatever was stored there before.

The fbdev emulation's buffer is such a dumb buffer. Since the switch to
the generic fbdev helpers nothing clears it when it is created, and it
is only written when fbcon or an fbdev user draws. With
CONFIG_FRAMEBUFFER_CONSOLE_DEFERRED_TAKEOVER and a quiet boot that never
happens. Whenever the kernel restores the fbdev mode, for example
between a compositor exiting at logout and the display manager's greeter
starting, all outputs show stale VRAM contents, usually fragments of
earlier frames, until the next client sets a mode.

Dumb buffers created by userspace come from the same function and get
the same uninitialized memory.

Clear dumb buffers when they are created. Before the switch,
nouveau_fbcon_zfill() did this for the fbdev buffer.

Seen on a GP104 (GeForce GTX 1070) with three displays, GNOME on
Wayland, v7.3.9. With this change on v7.3.9 the screens stay black at
logout. On drm-misc-next it is compile-tested only.

The problem was analysed and the change written with an AI coding
assistant (Claude). The submitter reviewed it and tested it on the
hardware above.

Fixes: 4a16dd9d18a0 ("drm/nouveau/kms: switch to drm fbdev helpers")
Cc: stable@vger.kernel.org
Assisted-by: Claude <noreply@anthropic.com>
Signed-off-by: André Wild <wild.andre.ae@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_display.c | 35 +++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_display.c b/drivers/gpu/drm/nouveau/nouveau_display.c
index da07acea6..137aaa706 100644
--- a/drivers/gpu/drm/nouveau/nouveau_display.c
+++ b/drivers/gpu/drm/nouveau/nouveau_display.c
@@ -801,6 +801,35 @@ nouveau_display_resume(struct drm_device *dev, bool runtime)
 	drm_client_dev_resume(dev);
 }
 
+/*
+ * Memory behind a new buffer object is not cleared, in VRAM it holds whatever
+ * was there before. A dumb buffer may be scanned out before anything is drawn
+ * into it, as with the fbdev emulation's buffer while fbcon defers its
+ * takeover, and it must not hand another client's old contents to userspace.
+ */
+static int
+nouveau_display_dumb_clear(struct nouveau_bo *nvbo)
+{
+	struct ttm_buffer_object *bo = &nvbo->bo;
+	struct iosys_map map;
+	int ret;
+
+	/* The buffer is not pinned: keep it reserved so that it cannot move. */
+	ret = ttm_bo_reserve(bo, false, false, NULL);
+	if (ret)
+		return ret;
+
+	ret = ttm_bo_vmap(bo, &map);
+	if (!ret) {
+		iosys_map_memset(&map, 0, 0, bo->base.size);
+		ttm_bo_vunmap(bo, &map);
+	}
+
+	ttm_bo_unreserve(bo);
+
+	return ret;
+}
+
 int
 nouveau_display_dumb_create(struct drm_file *file_priv, struct drm_device *dev,
 			    struct drm_mode_create_dumb *args)
@@ -824,6 +853,12 @@ nouveau_display_dumb_create(struct drm_file *file_priv, struct drm_device *dev,
 	if (ret)
 		return ret;
 
+	ret = nouveau_display_dumb_clear(bo);
+	if (ret) {
+		drm_gem_object_put(&bo->bo.base);
+		return ret;
+	}
+
 	ret = drm_gem_handle_create(file_priv, &bo->bo.base, &args->handle);
 	drm_gem_object_put(&bo->bo.base);
 	return ret;

base-commit: 3e35b724b6b352cc8c251014306ed73a968f38f4
-- 
2.56.1

