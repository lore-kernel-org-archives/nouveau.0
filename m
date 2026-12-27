Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18007606A31F
	for <nouveau@archiver.kernel.org>; Sun, 27 Dec 2026 10:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NVDB4juy
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3911B10E866;
	Sun, 27 Dec 2026 10:25:22 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 1F09440682;
	Sun, 27 Dec 2026 10:25:17 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798367116;
 b=Q1SccXRuyl1r6/vPg7JPU5oopzGG232BGjBPXwMU/WK+tAw3RZyHDcF5RBszqgK8afom/
 FGs2sAi/CHQe5AVBvjr5JG1tbGpGVhORaN0Hy/imkO0HdjLF3emd9Aes1HvCmAmcOCmkh0k
 QoEhSex6OT8WlVy/7vyR1jOaOtk3RrfgtVrLY2SZcnRHYqj12xlvq3nHJnL6CwlYMObylcV
 0qJI6O8mZlOdYC2f3xNMZAjsO8K1NwouxSELDrM41B9CMMlW4U3HFGSNbDXMNo1QD+Ix7Pa
 dKQCxTWzda8O4Uhxw0cs30XJnSrltSD9YjhBm8F9SzqDZUUmKTLWorpNsCNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798367116; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=QcZeOym1XIcpMnKzeVzrkLq1n7+L+L00YMkAGwl/eMo=;
 b=fxopXqVdhdvkwmSFHra7uKmHZM/MaQHWXZPYZl/DPJFHVnP/6eQzSF4Ff0OP7omIC0G0f
 ZL/rx13LRGO1W2tSjVhOkqA6vd2sFOeSaICqBRN9KmOeG8x8cA2VyJxNjWaflBbKeZQTrJh
 YhhvGff2wrX3yGyEwlpY3KxnRPWYPgmpj4w/cU5c5i/+mGBbA19r/h/IRQRVWLqgP5c8J8I
 QTdFJQb79vdNXsbYKTB/k2tTKHsv9c0VVQgDBTtlP0NYEKDn7d1o6xpxSH9j/jRsf82p7ml
 Czen7RbSud0pXUw0r8qCCokotHLCmz6cHssIvvlHEl3ne8oDiPcIlnPgddOw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 7984B401C5
	for <nouveau@lists.freedesktop.org>; Sun, 27 Dec 2026 10:25:14 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 68F8A10E789
	for <nouveau@lists.freedesktop.org>; Sun, 27 Dec 2026 10:25:09 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so30571395e9.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 27 Dec 2026 02:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367108; x=1798971908;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QcZeOym1XIcpMnKzeVzrkLq1n7+L+L00YMkAGwl/eMo=;
        b=NVDB4juyNLFvKhWjKe7Tfyj2UyGt8STJjdqBbwBz12wsplHSR7RSpxNVUQh/JezEVt
         cIOXtkL6qjrITe5Qo1SuFWlh/imrSs8t2+XkG2UxQPbmVGSWqHYspHf4+xhjCpzQUMdG
         K/w659G0HJmkF/K5YDjylOn8i91Bx7L/sar/cAeV9+dT5vlhXvaUuFXzPAj4dPCVYsc1
         NjMRAlmRYetcSvtOkVKeAvMyPGviRUZ+w6z8ghvPk7iJUr7j233qCqiJDo994i8pCBgu
         mHL5iZF+vromQwB/ggSF/+sMuys9Aoe7N7LNRKKhKOrczBtMmTwAzGWc2SdxNhS8GJLZ
         NSrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367108; x=1798971908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QcZeOym1XIcpMnKzeVzrkLq1n7+L+L00YMkAGwl/eMo=;
        b=CBNsF6RKTtfUYpHKK1B39kgvcSaYBJ99YW5L3YcOyLGLQG/633RXnNP6eitY/36+LG
         lmNwttO91abO73AezdYtiZKzmFRmvW0pIEZFrDDeOxHhrLhYO8l2XIzAaTH+u+R0ZDDc
         qfxv4Y82/1XI4lUEbW/4/V2vUy9Bz1FF1eZPVSBrG7pFlcNRC0MiwHZzP2gG3CXn5NUN
         hpW+zYHrYz1x5kgUURlmh3JTRpsX+fqaLM1eli/J3h1WnAkEDSV1omWslsBV0CCXi818
         Q7HSXBmGLiUwE8T+4DDQNLI5iUvCyONa64R+nxUMlApASaGRqo1FxrreIxC8SdLmcwgJ
         wwlg==
X-Forwarded-Encrypted: i=1;
 AL+hErEYz1ZPY2gv98tbv3xYjItAs2tIqoV/IQTSoKRG6dO4J9HaReZ2VGiXtFwonaIsacFVazRqBLpL@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEtr9SAM+rg/0ttunEyzbdfGTianZDwXT+CBzhjdvf+QaSnJd4H
	chytLlL2XGyKdmaGIMkH2dG4uv/qhBe0jv2HQrii2IkFIKNMy/gVOyZD
X-Gm-Gg: AZFdTZdpYUMolynYoMXPhpaK1l/rsP5tvWgvQ8oertybSoZF1/vo7ylPVzolsW9aFr6
	s9yAmbRKe/zEexuaQvCGXhRPfKifGlF4SVnN+SxQAPHKA0A+q+RmOK3oW6FZYDCyb2cTdTIOpzm
	rpjcOxKmAPCmy0mJQxJgNDAz/TKBFqeX+/uHv6t7ZxwNeI5lbJskAiyNofpqYPNYV33k5Ownj19
	0a2I2haYMx+iYyAeQMXDV31X1PiL2c3bPZnAwPk+RijGan/WtzZ97DiUKgrhRkEaz/pSX7+OGDX
	EULtB7R1AGeWcxZ2HsZREDZNNBMa6OcYtw0rGTURL81gxodGliZ3EHG58wBAiyJJKxbQfQkdWI3
	p1Had1MhzdiOA+ETrW48BqwmauOnMc6OrnBoGzQ3HVRvPuUqxLybr76XN+g0SJ+JYOfXtCe7Bjg
	r9MRybsvqDuCQDNEehzg100kpnEzpyqMW2hHZC6C7rWH2kJj1m1ElYKml5OouoVZRI7XGBLqRz+
	gd6bLmB9ALm+8W9K+/baGNk2lAvwflvEdeqyTtAp2CklZttlZjb023i0fpCt4sLeltUpYxs2ZU5
	4Yamutdr1VR5hxXjOwaThQqNeTj91YOFZgqqNQ==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id
 5b1f17b1804b1-4bdcf8b89fdmr280627225e9.29.1798367107604;
        Sun, 27 Dec 2026 02:25:07 -0800 (PST)
Received: from fedora ([2a02:587:201e:ce00:efa8:cae3:b27d:ee5])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2e93f2sm632685115e9.5.2026.12.27.02.25.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:25:07 -0800 (PST)
From: George Karagounis <taterraster@gmail.com>
X-Google-Original-From: George Karagounis <mail@taterr.org>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org
Subject: [PATCH v2 1/2] drm/nouveau: Replace create_singlethread_workqueue
 with alloc_ordered_workqueue
Date: Sun, 27 Dec 2026 12:24:53 +0200
Message-ID: <20261227102456.7865-2-mail@taterr.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227102456.7865-1-mail@taterr.org>
References: <20261227102456.7865-1-mail@taterr.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: MHKZ2VIKSZO2BYB7H2SDQZNKMG374EVU
X-Message-ID-Hash: MHKZ2VIKSZO2BYB7H2SDQZNKMG374EVU
X-MailFrom: taterraster@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: mail@taterr.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/MHKZ2VIKSZO2BYB7H2SDQZNKMG374EVU/>
Archived-At: 
 <https://lore.freedesktop.org/20261227102456.7865-2-mail@taterr.org/>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

create_singlethread_workqueue() is deprecated. Replace it with
alloc_ordered_workqueue() in nvkm_disp_new_().

create_singlethread_workqueue() passes WQ_MEM_RECLAIM, so keep it.
disp->super.wq runs the display modeset supervisor handlers
(nv50_disp_super(), gf119_disp_super(), gv100_disp_super()).
nv50_disp_atomic_commit_core() waits for the core notifier, which
hardware completes only after disp->super.work acknowledges the
interrupt; out-fences are signalled afterwards in
nv50_disp_atomic_commit_tail(). Reclaim or TTM eviction waiting on
those fences must not starve this workqueue, so the rescuer is required.

No functional change intended.

Signed-off-by: George Karagounis <mail@taterr.org>
---
 drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c
index d44c4316a578..9c1d5efb1f1c 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c
@@ -249,7 +249,7 @@ nvkm_disp_new_(const struct nvkm_disp_func *func, struct nvkm_device *device,
 	}
 
 	if (func->super) {
-		disp->super.wq = create_singlethread_workqueue("nvkm-disp");
+		disp->super.wq = alloc_ordered_workqueue("nvkm-disp", WQ_MEM_RECLAIM);
 		if (!disp->super.wq)
 			return -ENOMEM;
 
-- 
2.98.0

