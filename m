Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 311D3606A31A
	for <nouveau@archiver.kernel.org>; Tue, 22 Dec 2026 15:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TmU4oE22
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 1AC6010FB66;
	Tue, 22 Dec 2026 15:55:25 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 132FA4067D;
	Tue, 22 Dec 2026 15:55:20 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797954919;
 b=JfaRcVvafGQtmG3tF7eMZQ2pcHllLFMWiqNimLUW74m7mFycC2xdhIuvhH955CULE7Klo
 zifoU8bwWydzf0E73yipxWgdtUAmLActIL2hwA9TIyKHzUlL+O+B0UAqIVdkBtT1DEVHf2G
 IrpmW43SiKKJMsHUbjTrRPHNrlFLGkjPwlRMrV1v7ZDkb20xfFEduKgK44pcFWv4gfftTlF
 MzyHKqqyMtWGEJLUJk3S7ZwMcMjJm+hxmBi9+bm0NdSnf6X1OW+sHoA5RkbEsDmB//hWrXs
 F15gnq/L2o1IXlFMl/FYwp6CFBk1ajnAIDIlGCD/aXNslWaZ22BQv+YZtGSg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797954919; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=5XsORFJiKx71rT0VFC0ReQm2AbXmaLc2WG7giI/zvqQ=;
 b=PzU8eBK7NLFAbumMO4sXSUgS6cCsujJ4Psdjg/d6YW4WLYCNxqyi+qmIZm9JF4rDGwxeJ
 xOix0Od/WMM1uLDhJHLwODHefNCGaGN3vZTattMjtEJQEBYv4TuxuMyfE/B3/xQ5qyOgtM3
 N4m6Hd5b3WYBKQZw5K/usFPTL+MAKpfFuzP5/ruRopCbC4AGUDW4r4SAwazj3RPY1ZzXebG
 hYyruf5obBhzIbAOelKJROIWT0INAAC83Dircduoz/n+aDLp/NFNnqdhZkbVDTyEuncyFw1
 0n78P9+CSRo4ScPQBE+duButfp8LZhgF/wuxtl/50/8ef3ETWAEGS4wUgbLw==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 70EE640348
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:51:58 +0000 (UTC)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com
 [209.85.208.46])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 69FB610E3E9
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:51:53 +0000 (UTC)
Received: by mail-ed1-f46.google.com with SMTP id
 4fb4d7f45d1cf-6d1cbe8fcc8so254323a12.2
        for <nouveau@lists.freedesktop.org>;
 Mon, 21 Dec 2026 15:51:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897112; cv=none;
        d=google.com; s=arc-20260327;
        b=EqP+DB6xqc/yeR6W28ZbTSSTa51I5/DUv26ggjYfacq+AOUB7cKBvoD4BF1BvHS1w9
         fqg65ybjwWLXjcTXLcSUzF4Z62Lmr/XjU5ruqsWeW8frMqUsP2HEyRs1M2Ehj0rsSr54
         oeIc4fp9cnwq0X/pSLfc+ZsHbogPGfJdwr4RHZSvIpMDpZyxuTA6suXzmXjBDVAHTonf
         P+C4QMf++/kkyA+gFlGdpXauv+jpEb86Iy/0m/iIommzndBKwE//cWt3zgI63heWJwJp
         sNHgkyMm8IyW7JhbA8iFmlJEmRIIuYScOY5EVtQe+HqiMovSDZ01CzvKeWcEGfy2miTv
         O9Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=5XsORFJiKx71rT0VFC0ReQm2AbXmaLc2WG7giI/zvqQ=;
        fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
        b=KBQRqK4VIpaJfldZLD9I16uv1WPutWEgTj/mI6w9IcZXShR+YuaYrw+efyx15N6bQD
         Xwea/hj29WQktwu2UIN/ifMWsI1jz/wkn+2yeBLN9Tld+nOUYxP4bOm+7DfdAU21wRod
         uXa5jTZXNbmR7M96/HOk9qzcAV4bajX5tByGBxHJYbZr+2QF863KR+3F6hrivaCNrq8W
         H4bNbsF7FtA37APZU+yrn1pa3Z9KJICBMCbzKBEUhNuo7u5XBDZCndVBoyP2P6zeQx53
         cCswcw4esoaFVJGamBK/MwKxB0FuWrSi4e/3ZTh5qfsnTe/iKdntrzutGo4u6Vr7TwUs
         7Vtg==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897112; x=1798501912;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XsORFJiKx71rT0VFC0ReQm2AbXmaLc2WG7giI/zvqQ=;
        b=TmU4oE22GqTsB4FJOfeKMrp6Xr2XiMJDlFmEim7Xcv77wbdTjM05lsr+f2fMhqkYdD
         xMhmQrAgCkAK10fIjFd43pvSU2Wc58dLhacd35Op8ta0xfs39EngOAjrLM9uSbsZrmOE
         171FP/jcwVQzXGssOxcdNZskmt7zYsr62B1a4L+HivHtqXYWyULjHRDLO5qUxR4HRxJN
         z+CHWbMBggdyUKpBryIsRiYMPLkVht1Js7VwIH4BmG7yrETUYt/T7b4NOur0xSztYuew
         YK8a3XAU6kq2QE/oztR5FOxYsukQ/gXU+O/8/vibNLDxwEfd4+1pdZ+fglBm3cc8/RWv
         hN2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897112; x=1798501912;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5XsORFJiKx71rT0VFC0ReQm2AbXmaLc2WG7giI/zvqQ=;
        b=hqHuzBQinPkG2h3IJGi8cXBQMo89dK+w97wNwMNcPH35A5rvjjj1JfktFsQTd5IXzj
         UzSss96SoBoXoupt/+t3k2JThqgfNx8zvKlrGn7428rxQwk9Y8Mhc/ysViuWokJQNUQ/
         umlnVeNP0sFLcYla/jEDwmIewfH/pxTIEZpZYUGas0Wz0sqyOCuViRH39ZmZrQNBy0Bx
         Of/+fQroiEwtJ3wTmYAiPBLEhMS/13Q1XRJkJ+JCLUE8mM17WQfx2OId0GHqn+oS2dsx
         ILy3P92g393W+ymXUCaIS2NGj7GUKGOMEPGCzclGtQ3iLIGdlADrdpYQSXOZtjQEJXOw
         8wcQ==
X-Gm-Message-State: AB4q+uFGWyQhFqc9YMhI1KvWsqODkdsh8onSIc+g54+rpBU0E0F3cFki
	oyzf4/Z2V1U1SYoD0n3MKkj/HCxBV/IO8H3D2seJYqiAcHlsdWYXZ3Z6OZftA6uLnadbq3kDtFB
	Wahd6FJo0xJ3HYw79Jsk6J0mWVo08yBH4oQ==
X-Gm-Gg: AZFdTZf9+9ZvP512VWmMraxFxMj7PGoUzEgHI0DOTMZhQdZFe/PhgPkkEVMZHHpDYTD
	lxZHEPT3yw2UcZH3LlM/SjaZ3wYkE/8kuNIp1EyRt/b38mFuUa+w9hOzBRwF5UkWLDWx6MpTqdD
	QcBsCWeXQDxjsnEDFdBqGz35dE/TItRjMeJ+aAZt13kBZmVYsSsfqmRJQyJE3DqK84AZdlM/f5W
	/8apSYEg3KeQ/iUra/j8jiRaIfuY9oW/FI7B3PIclI8+86Ku5eYHyyr2XFf2BLCuCqEXEAXyVmo
	J/6CmYmcWFokvb1wzKdjUwa2zrTAxwNscxdLs+7O6YsPTKNONa57mrl24fjN1+6JMWQ9Trw4NEG
	plBfykex1Sg1s+LpuzxM77YGaCy+5qt1wWlhbEY/Ahc3MHPHvO6cyDz4y9jY=
X-Received: by 2002:a05:6402:4505:b0:6d1:ab32:a59 with SMTP id
 4fb4d7f45d1cf-6d2ff8cc72dmr103608a12.30.1797897111443; Mon, 21 Dec 2026
 15:51:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 15:51:51 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:51:51 -0800
X-Gm-Features: Aa3M54qaO1-A3HXexA9PJkdIjySFdQhmlmP77sIuL8BtPxB7Z_sPrAVrjpU78EA
Message-ID: 
 <CAG_2M5-R1a1eMrcOTwpKyXDq4a5ohf+EFEnAvgzJ=zN8pQdpaA@mail.gmail.com>
Subject: [RFC PATCH 01/13] drm/nouveau/gr: preserve GK107 global context
 buffers during suspend
To: nouveau@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-MailFrom: john3909@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: DNEFWECOWJTMEKRJGYE2AVVHUKKK6F52
X-Message-ID-Hash: DNEFWECOWJTMEKRJGYE2AVVHUKKK6F52
X-Mailman-Approved-At: Tue, 22 Dec 2026 15:55:17 +0000
CC: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/DNEFWECOWJTMEKRJGYE2AVVHUKKK6F52/>
Archived-At: 
 <https://lore.freedesktop.org/CAG_2M5-R1a1eMrcOTwpKyXDq4a5ohf+EFEnAvgzJ=zN8pQdpaA@mail.gmail.com/>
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

Existing graphics contexts retain mappings for the page pool, bundle
and attribute buffers across system suspend. Allocate these shared
buffers with the preserved instance-memory target on GK107 (chipset
0xe7).

Signed-off-by: John Syne <john3909@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.c
b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.c
index c2a9dd9..24ab422 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.c
@@ -1994,6 +1994,9 @@ gf100_gr_oneinit(struct nvkm_gr *base)
 	struct nvkm_device *device = subdev->device;
 	struct nvkm_intr *intr = &device->mc->intr;
 	enum nvkm_intr_type intr_type = NVKM_INTR_SUBDEV;
+	/* Preserve scratch buffers across suspension on GK107. */
+	const enum nvkm_memory_target ctx_target = device->chipset == 0xe7 ?
+		NVKM_MEM_TARGET_INST : NVKM_MEM_TARGET_INST_SR_LOST;
 	int ret, i, j;

 	if (gr->func->oneinit_intr)
@@ -2033,17 +2036,17 @@ gf100_gr_oneinit(struct nvkm_gr *base)
 	}

 	/* Allocate global context buffers. */
-	ret = nvkm_memory_new(device, NVKM_MEM_TARGET_INST_SR_LOST,
+	ret = nvkm_memory_new(device, ctx_target,
 			      gr->func->grctx->pagepool_size, 0x100, false, &gr->pagepool);
 	if (ret)
 		return ret;

-	ret = nvkm_memory_new(device, NVKM_MEM_TARGET_INST_SR_LOST,
gr->func->grctx->bundle_size,
+	ret = nvkm_memory_new(device, ctx_target, gr->func->grctx->bundle_size,
 			      0x100, false, &gr->bundle_cb);
 	if (ret)
 		return ret;

-	ret = nvkm_memory_new(device, NVKM_MEM_TARGET_INST_SR_LOST,
+	ret = nvkm_memory_new(device, ctx_target,
 			      gr->func->grctx->attrib_cb_size(gr), 0x1000, false, &gr->attrib_cb);
 	if (ret)
 		return ret;
-- 
2.55.0
