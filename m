Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47110606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 15:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9XCznPU
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2C7A81131E5;
	Thu, 17 Dec 2026 15:33:09 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id A8FD64070A;
	Thu, 17 Dec 2026 15:33:05 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797521585;
 b=IFZSl99J7Gbslh0+Ts8dl/VioQjwCVyaZZ8I/bmlZ/dHM2TT0AjfYIuoMobrFulhWpSM9
 1WfIS203GEExwp6tW+pFlPRJi2A4/0cN2kIzpsxWVGqc1hYf4+8CTq8rCRjM8JEFbJWhXwq
 1QZXtUx4AVCQJszuXRw8cyymlwMnXLtE/MhB66PRSkJuUxW9botTFzYMe64FMy8m/bu98XZ
 FND+phGAlNLYO1ZsvU20h/wQvV/tLTyz5o8npDc9V+WbuCmT09L8/JosY3QAzdnav9CDe7W
 EBbszzJ8kFIss3ktaxGv+DGRCXcd+63o5XbiDbsij/2USyCM2z1UoV4svE0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797521585; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=LM3rCX20J72pDfAEIbli8GNQW5OLC1ur0kZVInWSyEI=;
 b=a3BtMVrdaHBOF0yR7ZXO/KUnWcyg5f8NwaLwN0l+TOW9Jdp7wJ1oRIdM23DWfCFeCB1eY
 kl2ek4GgjFGXWmBBD/wUm5yPkYk9noTE8pmlofSS0ER+dDAT3vtXIzsJ+VnvwEiYoFGy/Vd
 tfWbLnCxseL84ImNB4/TmmnS58SQZYaeLYCYIjjPijUBhevmaQFRQw+Nvoo0790sqJHcDLP
 Gs7FE+Gh5eSz+Nbt4+y/cKIACVnC3E2JTArPToTecm59vp5CHNYs0MHal4kuYGyCFnPBuBP
 xaKPcSH3TZ6wabIr5zzjciLY4luLHqnLnb7PYbsCuJ/Zwh2eZTsFt7vSbmxw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id F197A401C9
	for <nouveau@lists.freedesktop.org>; Mon, 14 Dec 2026 15:14:02 +0000 (UTC)
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com
 [209.85.221.178])
	by gabe.freedesktop.org (Postfix) with ESMTPS id EC82310F724
	for <nouveau@lists.freedesktop.org>; Mon, 14 Dec 2026 15:13:57 +0000 (UTC)
Received: by mail-vk1-f178.google.com with SMTP id
 71dfb90a1353d-5f17ac6b797so1845694e0c.3
        for <nouveau@lists.freedesktop.org>;
 Mon, 14 Dec 2026 07:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261237; x=1797866037;
 darn=lists.freedesktop.org;
        h=mime-version:content-transfer-encoding:content-type:in-reply-to
         :references:message-id:cc:to:subject:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LM3rCX20J72pDfAEIbli8GNQW5OLC1ur0kZVInWSyEI=;
        b=U9XCznPUMmWmj4N2Gqf4j4aZYFNONGRkt7YydV2u1fAkD4hW0JwoYAvZIaH2yrhto9
         6mcGGQPH3l6L7Ut+nPVKBAhyG+fJYM75DK3vKK8dD7zdpipeGYxYYgorZGnPsjvOM+Hx
         nU4mBINVrKGsHeSSKVxp4IdsD4b4XDz4pPXerKaFIsA/EH/mrOCp3qGBWJ+sgZqef7tA
         xmjq4NbrTMav+2VkeZ7QNssZbTCk4XUZhsgjy5n9ny3uUb45FcwRBMkMBXc7hUAPN8Nc
         9gvWJNqXAnOb1PQie9iEG3omUYhGbDS5tSAQm0EzrJ9npFhbTqyVGF9i5xivMcuKkyFg
         7t7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261237; x=1797866037;
        h=mime-version:content-transfer-encoding:content-type:in-reply-to
         :references:message-id:cc:to:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LM3rCX20J72pDfAEIbli8GNQW5OLC1ur0kZVInWSyEI=;
        b=cCNjZsLCTcPTbhNfZe42q4hQi9FHvDWxY2G9lTiALzMkBhlA1v3DPe022JYlJqKnIG
         zLtayXSiJCnM9rTVX3yuXptWQx+7gMXJffub8349gAev0zm34skSPd9YW/v6RNxW1GXn
         bLGWmmmLrCYBRvL4+5/ubzmEm1zd3trmRCDTBOOovfthACHPUxIKwNNFeoA/bde2MDWH
         SWdlOa8lJKaDmRkMiWJ/fJ6qMQFdYAjDtiiUFsb4H2E5WthKTsXejX2FuwHLKiLqqEhD
         6ju454yU7C4jNxqJvIsl1GXIlFuCqHvVXoyZWgRRiHMFpCiS1EbV1I3LX1k7smeu/19t
         nDjg==
X-Gm-Message-State: AB4q+uEPd2LrVxb7T5glKpvJh+IAV+bkTrSwV9l+j6WouB+OXHg6bMsb
	pqtsan9jrmHR1jaSg8OKL7j34k4kF7Z/ixz4m0Wgdls3KJvFMu/dvJMHfIVonLG3XrByUA==
X-Gm-Gg: AZFdTZc+dte0LOGB6bP/JQ20GOKxlnItwCPfAY7OltWx7us/+4W5lbPbDIxAQm/NJWx
	m9IRU70a1GTrGjnjKQ4FNirnA4Nqcnuj7ZWXjAeI0nYEniR6NSUXbuu1haE+LpuljBeUu+66Rsx
	fIUYYmHTlqKnz/WEFH7J4hNrpFAUKpnfSmJJDyC9Kt44sseiVwb4E+tJjX45tnyq06TGy4lNY7+
	IEVzAyWnHIg2zORH/uoInb1u2uSrnqcGG5YTQo5ecftXri1kQuUSv7hc/jPp9G+ykcLS47gPJeQ
	0MIv05VlmLHx6UWLhEt1ODmyXiuZME1UMSgZj16cJFT2mMi644JW5owyEPArDsk+D7wL+nbgs/P
	k9HsOClWr/O7hvl3WhgXnXYgnwnNlvfdIo/grAzp3B+sDCEdkT0dyJA+JME+99cG7/sS3ddWMGV
	pC/dzJvSC815jY9BgK3HMZopfNO6pmdU9cMGk67Fj7qhuu/Ub23Ib6IDuutd4i7+tWCsatansW+
	498RrVNbo88f1dEHb3VVFmtR1FQ6sf3yb7SXhupG5Ut7I8bZywvElb6m5YYFUe+F2d9ArbBlDme
	MnU3Ip84xwyfQN2ZyzH+6SfySiPlpGYFoVnfbURf+GCHoDKJfO+XFiJ04A==
X-Received: by 2002:a05:6123:2c5:b0:5ec:c186:d22b with SMTP id
 71dfb90a1353d-5f18023709dmr3495669e0c.22.1797261236858;
        Mon, 14 Dec 2026 07:13:56 -0800 (PST)
Received: from [192.168.68.71] ([2607:fb90:7605:cbc2:8297:551:6287:3547])
        by smtp.gmail.com with ESMTPSA id
 a1e0cc1a2514c-9a1479d7b00sm1980949241.9.2026.12.14.07.13.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:13:56 -0800 (PST)
From: jedace07 <jedacev07@gmail.com>
Date: Mon, 14 Dec 2026 11:11:56 -0400
Subject: [RFC PATCH 2/2] drm/nouveau/gr: Prefer R580 graphics firmware on
 GV100
To: Lyude Paul <lyude.paul@maintainer.cc>,
    Danilo Krummrich <dakr@kernel.org>
Message-ID: <179726111636.85809.17524752164287983521@gmail.com>
References: <179726111635.85809.18138761194638772466@gmail.com>
In-Reply-To: <179726111635.85809.18138761194638772466@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MailFrom: jedacev07@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: 6UV4XJQREJAZRCYMQZATJQYQAQ3M5FXW
X-Message-ID-Hash: 6UV4XJQREJAZRCYMQZATJQYQAQ3M5FXW
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:33:04 +0000
CC: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/6UV4XJQREJAZRCYMQZATJQYQAQ3M5FXW/>
Archived-At: 
 <https://lore.freedesktop.org/179726111636.85809.17524752164287983521@gmail.com/>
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

Allow the GV100 graphics engine to use the FECS and GPCCS images
from NVIDIA 580.196.11 without replacing the files older kernels
request. The images carry version 3 signatures and use the same
bootloaders as the unversioned set.

Declare the twelve -580.bin files and try them together before the
unversioned set. Keep the existing GP108 boot descriptors and leave
ACR and SEC2 firmware selection unchanged. NvGrFw=0 selects the
original set explicitly.

The -580.bin names are provisional. The files exist locally for
testing and are absent from linux-firmware. A host test exercised
both choices and fallback with partial installations. The retry
only covers loading. GPU authentication and execution happen later
and remain untested on GV100.

OpenAI Codex traced the firmware selection, generated this change and
commit message, and ran the build and host tests.

Signed-off-by: jedace07 <jedacev07@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/engine/gr/gv100.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gv100.c b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gv100.c
index 883adc7f0..0d084fa52 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gv100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gv100.c
@@ -315,6 +315,19 @@ gv100_gr = {
 	}
 };
 
+MODULE_FIRMWARE("nvidia/gv100/gr/fecs_bl-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/fecs_inst-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/fecs_data-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/fecs_sig-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/gpccs_bl-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/gpccs_inst-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/gpccs_data-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/gpccs_sig-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/sw_ctx-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/sw_nonctx-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/sw_bundle_init-580.bin");
+MODULE_FIRMWARE("nvidia/gv100/gr/sw_method_init-580.bin");
+
 MODULE_FIRMWARE("nvidia/gv100/gr/fecs_bl.bin");
 MODULE_FIRMWARE("nvidia/gv100/gr/fecs_inst.bin");
 MODULE_FIRMWARE("nvidia/gv100/gr/fecs_data.bin");
@@ -330,6 +343,7 @@ MODULE_FIRMWARE("nvidia/gv100/gr/sw_method_init.bin");
 
 static const struct gf100_gr_fwif
 gv100_gr_fwif[] = {
+	{ 580, gm200_gr_load, &gv100_gr, &gp108_gr_fecs_acr, &gp108_gr_gpccs_acr },
 	{  0, gm200_gr_load, &gv100_gr, &gp108_gr_fecs_acr, &gp108_gr_gpccs_acr },
 	{ -1, gm200_gr_nofw },
 	{}
-- 
2.56.1

