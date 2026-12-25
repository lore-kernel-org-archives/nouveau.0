Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9AD606A31A
	for <nouveau@archiver.kernel.org>; Sat, 26 Dec 2026 15:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SDGenSCi
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id DD14F10E55B;
	Sat, 26 Dec 2026 15:26:34 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 1AAA0406F5;
	Sat, 26 Dec 2026 15:26:32 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798298791;
 b=E2H4ppb/i9CGasznZpZwcHsGSjHNYpolC8qaWFbr/N7eUecu37ptKNgU7/zbx1TDmLahE
 1yxLpFp+1ecjoc/bB705bq4xSzvp100TPHbuSV+L9291KvMLKhTmeAV6PaKik1nopi+bvjx
 kfBxtl9hk5EYgDhUO4d8yJXP1N4uEB5ynXddlTRd9xMJ++fTXffUCZlWtR7zhnHTtLM2n8f
 LvmXFdVmPrH9xX8DRk4pnXRdJXOzBim75fOLMCiaNjErI4Gv16u+tE/PFNuduwFZlKZ7tog
 U2rWzsEQC48ehX3lvT/Zi2mew2Chx3w/Al6yZvai0JL7lpgUcRhU9yFhgXNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798298791; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=UD+OXEyrexOAkpKb9h20PQfSoR5lHFEBfYpCo4VTWLg=;
 b=sE6+inW4WHRr6+bucE8Gde1fjuaweYRJYQK4DxQjHiJsTkQw2oGGZIqwtRjO9FnVAKFCm
 065yLLWIdIZXV0gGK1r11Rm8GZWh8VE+y+RiFKEhaUSEa/XHKBUPfaTU5Daep9c2E2RUl3c
 mToh0WTI1um9ygNvcVP4GfLxt/4wwX5oX6WufbtiYs6Ex6If6SmAaJ4zeH+oYg7CCa8LsvA
 tBpvBv1WbQFxLtuaY5pUE3M1L+qC/W4B7cksNKRIkxcXGMiKzKDxU8vBDQnxCNertYs+aUv
 YUGIQBuWNYt9KC0Ccvtv8XDRP4v60GfFcgHyp8CQDPF0qwaBEB+S+MDWW74w==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 6EBB04005D
	for <nouveau@lists.freedesktop.org>; Fri, 25 Dec 2026 16:41:17 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 68F1610E42F
	for <nouveau@lists.freedesktop.org>; Fri, 25 Dec 2026 16:41:12 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so31052375e9.2
        for <nouveau@lists.freedesktop.org>;
 Fri, 25 Dec 2026 08:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798216871; x=1798821671;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UD+OXEyrexOAkpKb9h20PQfSoR5lHFEBfYpCo4VTWLg=;
        b=SDGenSCiT/A+AleoPbno7oqtK292CHGN35LTnusiPMtTfDPb6Jlb5YosR8Ps+1jfCC
         GeJUr8DFBAkHk4WTb/mnQMr/RPZOqxnPTaUa4KXHhLy4Li8XFrA1dhFlk0PFHONkZnoB
         atrsMdXI+prPEIXN4I2lMjpP3WRi3xKnC34rK2174MJr423GQeFbzh4G10z16tTQUzTp
         2fxnRgc8/0dOB7qjAwKGt/BDN4noosGBYi3DjFqv0NvprLAj9Jxa3xOwrLQp1UPCmT51
         D0NZwvad4fBwyY+f1gHzYW5plwoKfrNhQ61BtK/KRiEQ7FQiObjLpa21Udrhgv0JlKsW
         /Qqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216871; x=1798821671;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UD+OXEyrexOAkpKb9h20PQfSoR5lHFEBfYpCo4VTWLg=;
        b=rDZ91ac8YTxRI/EIAiih9nWTXX5sf7MRoh9tVwbLUt8dmOgnpQuvoHP1rSw4KkHn85
         5M6fcoj+3H0Awvu8MD9bMRiMODZZYo3c3rksEN/Z3cGcqVlXnThNcU+EB2cUWnXLepkF
         eFSthG934dZBOVlqx3cD31rPdqn9SEvP2KskbsXvGd22cRdY9p00RV1C6LVMHaRV6syc
         +mJubCWm7y9Tv00aUug+S0urUeSDU3eo+Hi926S6OH0nk2zsuJ9p9TnlxZnUnz3/mDit
         ZXrfLb9VDayVCtR7B8RDaI+3az/ZTf4VV+FKZG1hPMTo4B69Taq2FnJj6zMF8eWu3Ld8
         UnQA==
X-Gm-Message-State: AB4q+uHHutVZD6O9xjqcQYHmK6WEqdsx4InouL+3Q/ATbJHdsrIncBj0
	X9UpeoOJr1TLUboueaXVjMacBwDYLRs1IushdaiHPh0eaRQYJMCUJ3wX
X-Gm-Gg: AZFdTZdUMKHybD/eC11txz3anEcPdQz7gZso1OoOqvZbo/iPg6hE8sFnxZqH6cEH3ma
	hDFI1RqvSaFk0buP1fUFSF45jyz9Zv7cNArJGjj7OoTInkNvsEkiFaqukpPHW/4URkNuDX6NKRn
	aDPvS0XhhMt8GVxGmCrrY72NKvj7gILpQEPm0uTiH3wf8uxnAsZfM0ZTOUURuTb+BxQNMXOFYVG
	dJCEr30AG+732b/+lH6mBJdgNFy/EOerEC79SP1lofkDFpfoEJ+CJkOb5P7ygAOkvhJQjaHyhTl
	zJtR/NaL2coe9/ZFF3P0yztPnwU7AMYHnwXt6/XxiqZoVTc6cYBuXHp+BTLWIfLvkCcFPMO2wft
	LgsYIzbdjAcoXJdbnwqCIx/08JNu4GhFcZcTdoXa1kyjfrQd113EhXKLZDKvuwcof5HBbnQwWgr
	nnhoOhB+w3LuSRJ61aQgDfl7wBOFs0J9neIwchvRhSwueTT2NRWVRW6m5SEYwh7VzVCp5TSJRSr
	clChlmO+ABgTsIDvqQJ+mtx5/cdopcsa7UyN4Hp25Ahdyp6BRPp4O3XaOW0DNnr0ngvDUw00FZA
	9JqkUz74LBZyitkCeZz9l24rLPKzr9ByJzcxf8QKvcwt7hTTHTSZQ7OgW0c=
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id
 5b1f17b1804b1-4bdcf891592mr217036415e9.8.1798216870764;
        Fri, 25 Dec 2026 08:41:10 -0800 (PST)
Received: from fedora ([2a02:587:201e:ce00:efa8:cae3:b27d:ee5])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm256423005e9.0.2026.12.25.08.41.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:41:09 -0800 (PST)
From: George Karagounis <taterraster@gmail.com>
X-Google-Original-From: George Karagounis <mail@taterr.org>
To: dri-devel@lists.freedesktop.org,
	inki.dae@samsung.com,
	lyude.paul@maintainer.cc
Subject: [PATCH 1/2] drm/exynos: Replace create_singlethread_workqueue with
 alloc_ordered_workqueue
Date: Fri, 25 Dec 2026 18:40:02 +0200
Message-ID: <20261225164003.53845-2-mail@taterr.org>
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
Message-ID-Hash: EFC76YSYSWNPNVCSVSMTOL2ZQ7TWU564
X-Message-ID-Hash: EFC76YSYSWNPNVCSVSMTOL2ZQ7TWU564
X-Mailman-Approved-At: Sat, 26 Dec 2026 15:26:29 +0000
CC: nouveau@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org,
 simona@ffwll.ch, mail@taterr.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/EFC76YSYSWNPNVCSVSMTOL2ZQ7TWU564/>
Archived-At: 
 <https://lore.freedesktop.org/20261225164003.53845-2-mail@taterr.org/>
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

The g2d workqueue processes 2D command buffers submitted via

userspace ioctls. It is not part of the memory reclaim path,

so it does not require a rescuer thread. Use flags=0.

Signed-off-by: George Karagounis <mail@taterr.org>
---
 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a41342a..6bbd4b4743a1 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1464,7 +1464,7 @@ static int g2d_probe(struct platform_device *pdev)
 
 	g2d->dev = dev;
 
-	g2d->g2d_workq = create_singlethread_workqueue("g2d");
+	g2d->g2d_workq = alloc_ordered_workqueue("g2d", 0);
 	if (!g2d->g2d_workq) {
 		dev_err(dev, "failed to create workqueue\n");
 		ret = -EINVAL;
-- 
2.56.1

