Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0220B606A31A
	for <nouveau@archiver.kernel.org>; Sat, 26 Dec 2026 15:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFkkBf55
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id DDFBE10E5C2;
	Sat, 26 Dec 2026 15:26:39 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 7796240720;
	Sat, 26 Dec 2026 15:26:37 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798298797;
 b=ktf4VTSo8HkzAOFh398kj/4zRBWNBS9iL2/dxcaW+ZlwWus1rWIZxKuxbkwnmRycdG/8o
 OULZq731MJF4hWZsDNgDsfYhcx35zAoeU/Vadyd8jTBk+VVKFcs/zH/bBw1oAJZqrxjQcQ/
 cStKvokf8lIeFQeiNdcln1NSysJERf/JT+tApT05EDQ3CnnX/K+cj9iKQAClNDuNaAOavq1
 3PvInsfdNlYJnlKMuC69hIoBMmDc3cfBq+bXlmfyEMeIrOtCc3HbNqyzQzWoL+YWNWGJokc
 WGMrSKq57PtTRb6F+TDvJBBbctbZVWUe4ryJzkhyPGyk/BmMozycDOWyuIcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798298797; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=SPMEDNQV1/kid3y11Ph6f4Nu49dghB7x/MfK6D530s8=;
 b=hh62bL+FNuQuiEZYmUYvhOmR+q/Om7rQ2ohfuANem8AJ5cNF+yS/PCR8JOtsYaoL9Y/rO
 bWDpy07WjjE6eYFg5nSkwhFe6fYNedAS+e2LQKdoB296zPSCZF0dAFhFLT0A9YE3PztjAMH
 FRQxf6l5unXJaf7OfzAQj9k/ua66WJLlHNT6dvSapJCW/sM9WtgzyeHiBRBRbDdIIRjoLr5
 qkTydGpGLbZbrIhf0sACZQWEa3bcge/3HUAq4J8CaTC/q9uKGWwpaEsI1CWisugNott8DsE
 j0xVtInb0VP8XAXw946La7GyvF/NcpS/+BXpsKSc9yd8yxZJQTizM0ZeLjnw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 8DE164005D
	for <nouveau@lists.freedesktop.org>; Fri, 25 Dec 2026 16:41:18 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 888E810E6E1
	for <nouveau@lists.freedesktop.org>; Fri, 25 Dec 2026 16:41:13 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso31344695e9.0
        for <nouveau@lists.freedesktop.org>;
 Fri, 25 Dec 2026 08:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798216872; x=1798821672;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SPMEDNQV1/kid3y11Ph6f4Nu49dghB7x/MfK6D530s8=;
        b=LFkkBf55rQ1ssZJEcw65o+MaJCLrSEbBP6siM3G8rvaHyS+j8WdGlpBbBEcbV779KW
         Ef0iJ/Ys6XFRovlTGicZBp10ZC799blwO3rfyHyXSywpNW3Z/whbjGS04gwG8KK3LMDP
         TXdm/ILejmz2mNuRfsBLN0gBee8661302i5LFpcgTNTbzxmkz2lgVAwZEod8BnNRpxPb
         MpFhWLfkV/ME3WaE8dWkU+zJKMgKiV3xpWFO1rFFYrXXkQkoPu8sv8DQNVAKQUf3nDtA
         KYPQWA34zrtPJjy9VcuJKznxR6z6DfAapVmGyz6rzlJ6a1xiwXVIyMroX1a3NjAX7wtk
         +mTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216872; x=1798821672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SPMEDNQV1/kid3y11Ph6f4Nu49dghB7x/MfK6D530s8=;
        b=ALaEVU7mrEjQi/M4LXNgdkHGVsHFVt3xHWXXVNFeoxEyiFVlA9Twst1G8Dlf7Oa9HX
         9bHvGAXq2QYlU/VhKhu9pwWjwYhRwq7geQiM0FIhoZCC2Jg3tgMWDkoi7tQ6vhIdm5hN
         nAAqktthvac4NVLsCV8X+P8shK3iPepvph5cHphkuaOIISms6KHjECoDtLSrL4fezQ0H
         Aca3qzCH7TxRhXYZ15ew3BzebxyvzH3DMaxQjXQgly7ySxipf0/xKChGkycyc88kUsMg
         HYXgVSpIfzxP6hQqVAEbZE1lphuXJFhXuwfJbw6BGcevWt4nCF1HFRKj5anwZRZTMARB
         AIsg==
X-Gm-Message-State: AB4q+uG7vuwE6qxX929QULDRSaNihGyBCZjWX4MTaOEAmnhcDqr2FfxM
	ukuD4fLBYzyMz/74DyA+SCZlfRBo5e3V59QR4a7/PanXNZIB9+kcuURt
X-Gm-Gg: AZFdTZeYBUMKrhigjN5QHyRSAdA4Ei45JTyMx2M0YYm+0sfWrZKMi7Lr6bkcfE8zuKE
	HkJi0CBa6Z11eu1Xz5z4tydTntf6jsDc9lWEXHCmPGWNkTTYboiE3il8qWstiTdiJaYDZnj1D0w
	ELTQL9MJLtC3Fkvw48zkJD3oi45kzKw4KhfDTSH2Z1PveRZsiJ4JElbnN3hsssXKEOS37DZSHKj
	39SpkfAU1VCLoLSiOU362353+lU2k1LPazZHVzkYgnKIG3kiXkv0BvexIKQ/MBNYeTQFQvY6Pvs
	w8CJDOKD+Rq+zzCMqPOcyI5Iz2HvIfuHCvfzNPpntOpp45kOxZ5lrMJ77b8/qsw4Yy35ouZ2QD/
	G4WUg+TyZoqjoyqh5j3scHeSpplvbz2qltXcroHK5dUzrMhPojA6frmBuF177vSs8ztmskJY5V8
	Mz6VCK03qEml1+Tt3AYyOCA+BIPC3YfNnWPCM86tC/q2zGhPaImxZIAwiOsO3eRzdjKU8wIyZMZ
	rvraqSxaQ2KGo3Ei3Tsb54BhUtiOWCl9d5Ap3b9pIJmY/Vamobi2ZysLpb66I0jBgmcb0u1Vryw
	wlqEvidlRoQE3SPqTZ3si/y/QQ4dD5649Q4ESg==
X-Received: by 2002:a05:600c:348c:b0:4bc:1be9:99bc with SMTP id
 5b1f17b1804b1-4bdcf8aaeb5mr217153075e9.12.1798216871882;
        Fri, 25 Dec 2026 08:41:11 -0800 (PST)
Received: from fedora ([2a02:587:201e:ce00:efa8:cae3:b27d:ee5])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm256423005e9.0.2026.12.25.08.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:41:11 -0800 (PST)
From: George Karagounis <taterraster@gmail.com>
X-Google-Original-From: George Karagounis <mail@taterr.org>
To: dri-devel@lists.freedesktop.org,
	inki.dae@samsung.com,
	lyude.paul@maintainer.cc
Subject: [PATCH 2/2] drm/nouveau: Replace create_singlethread_workqueue with
 alloc_ordered_workqueue
Date: Fri, 25 Dec 2026 18:40:03 +0200
Message-ID: <20261225164003.53845-3-mail@taterr.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225164003.53845-1-mail@taterr.org>
References: <20261225164003.53845-1-mail@taterr.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailFrom: taterraster@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: G5OO6DI35WTZBTW7XPWHIK5KCJ2FZS76
X-Message-ID-Hash: G5OO6DI35WTZBTW7XPWHIK5KCJ2FZS76
X-Mailman-Approved-At: Sat, 26 Dec 2026 15:26:35 +0000
CC: nouveau@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org,
 simona@ffwll.ch, mail@taterr.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/G5OO6DI35WTZBTW7XPWHIK5KCJ2FZS76/>
Archived-At: 
 <https://lore.freedesktop.org/20261225164003.53845-3-mail@taterr.org/>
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

create_singlethread_workqueue() is deprecated. Replace it with

alloc_ordered_workqueue().

The nvkm-disp workqueue processes display hotplug and event work

triggered from IRQ context. It is not part of the memory reclaim

path, so it does not require a rescuer thread. Use flags=0.

Signed-off-by: George Karagounis <mail@taterr.org>
---
 drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c
index d44c4316a578..eb812e4ceafb 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c
@@ -249,7 +249,7 @@ nvkm_disp_new_(const struct nvkm_disp_func *func, struct nvkm_device *device,
 	}
 
 	if (func->super) {
-		disp->super.wq = create_singlethread_workqueue("nvkm-disp");
+		disp->super.wq = alloc_ordered_workqueue("nvkm-disp", 0);
 		if (!disp->super.wq)
 			return -ENOMEM;
 
-- 
2.56.1

