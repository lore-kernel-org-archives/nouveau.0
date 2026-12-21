Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF48606A31A
	for <nouveau@archiver.kernel.org>; Tue, 22 Dec 2026 15:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNf10EIF
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A13FB10FB76;
	Tue, 22 Dec 2026 15:55:50 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 3890D40EEE;
	Tue, 22 Dec 2026 15:55:25 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797954924;
 b=q2CvMIc/MpuijwhEhVXTQy4wk+ZWhaqkoIDODaCNQVPtTIY/55a4w8Te9S/z45oz9qkIw
 03+n1qUjCzP4VA2qf0/dTvTXenDtVKLBQunKhANcYPbW/5ItbBay8860lEQmQzlP+tuCZqd
 j+A/3mWLTV1SzfcDImSOOmle7o/WHNpM5+9quqNyuXNXNYmWQUcd4MyuD/66EkQSB7v+Wek
 IJuNVQ7/B+OGJvNaiYjEj7LLA0b2J6HZfiTiXjL59kk/mHCzaG6LSsjV0+u1DKMIjww/ea9
 cXMnGCmQyLrcg21qrNseECabBFIUrWTk5As2PCu7RMA4P+G6rRATscbQj3Jw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797954924; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=+V4x0aRlqsLInxFWOdiFyjBg+wL/AOh0Crq8g/a03Eg=;
 b=LBLzslLP8L844c82GHEgRfnYYq+flCVZm8L27mlL+mXr4tq8eJhrdJq9EucgfFl7K520U
 eZUha966YhytutfVqgiLTrZE084+fpcs0OXYurOFtOsDi1jCvMpaG8C/O9GSgsyDQqIZ84+
 v2R/57f7/eZdLpJ6mCOrdMSql8KrGwceNGyh7ARaWdVEiV72Im5TNJ+DlooO8hw5GmuaZ2J
 OqAPTiYFs2tgRnBxvCuWkrJESsx/qBUb6GSUTeFPlhp2fm73h0GPEHvu/c3D2ZRx5EVYtMA
 ekgXn4GamqMNrhnfjcewEc/Tz2JKp4SaKepuwzT0wMw1QGXld3yZbWt+Hpaw==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 2DF4240348
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:27 +0000 (UTC)
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com
 [209.85.208.41])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2707B10EE52
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:22 +0000 (UTC)
Received: by mail-ed1-f41.google.com with SMTP id
 4fb4d7f45d1cf-6c30ea07359so285815a12.2
        for <nouveau@lists.freedesktop.org>;
 Mon, 21 Dec 2026 15:52:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897140; cv=none;
        d=google.com; s=arc-20260327;
        b=ViH4lKnKMnDVFnAdehkIjBGGil3IUMUFRxYSe98vbno5dWqHbZOCcPCEckTwWggoCR
         aNdeznnr+D7uU8CyTVfeE8MOBrfnsvvx43qoKjTWkrjwf/KYdnVHxoAUVbkWrwhgBcBL
         roaiNPHmEeEsboiv7b2OMUn9ZPE3AfCFNXkge/5akOaMcC4IxylfxBnfLwrbnoPNTzDo
         L+USHS++jbasln5gQPv0pvQ1GuGB/zTdHpmhgaEGS+ReTufNYmSgMvy1BBD9nhW/qswf
         oy6eUfcUXCnJVOU0+G4jrnYGyyp3vk6nuYtNOtBGJ/NxjeqCeH02AC087nVaahyi5ZAM
         2YHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=+V4x0aRlqsLInxFWOdiFyjBg+wL/AOh0Crq8g/a03Eg=;
        fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
        b=WiP3cmDGyEPu0J8TiNoFqCI3wWXFfOrH07MUuSuowY+fqzf9vpRLPmpVtK7fAKAqsU
         DwGenMy4HPPXahQGhNU0mvD1MbzWP8LwG5ZH6w4J3RxLH22yG0aTy5jCpZCktlCBpvnn
         Sev/fHaF8JdDPiUuV6nXu18GGEXrm+vseDBHoqpmu2CT5DdHaxlssGAUkhBNJKCpW+BI
         SgsfGdIg1c/+CZVYliu4On3knddUygNYXdhWSanNr7Es+P/7wxhOsOxYWLGJZ+ppB/cb
         jHzd2SoZfZUEYy62orOLi+MmJFQ/pkxbiRanWSQ26zJ2kz2vvv2d95ob4/kbgMcnvPOo
         lR5Q==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897140; x=1798501940;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+V4x0aRlqsLInxFWOdiFyjBg+wL/AOh0Crq8g/a03Eg=;
        b=WNf10EIFFR05VJobO7Ug2GGOiSWgZuuXJF0dOJ4zZgNG5St6Oz9d3jraH4KIlG5H8W
         ktIdV02fS5HT7fB0TFEISL5Oh4qlFj149n3J8wODOnoJ28rFH7n5eB3rPt5bR3WyNuCA
         W/dLHN1qC/oke5NWM+M+vAxKfG5qrJuqabNI/4oY4z2Wu8ugROzQr8wHL3KgE5ZQzAGV
         UMfc7UnHOL9Wikc8oo0t6pyDeMcJRIB8X9tWS+djtnfj98R7jivxoCoGrPNqTjz/bX0q
         dKZuin3mv0+CRtuANGb/DpW4DP3npJNZM+ibmzRWvp5ooEZ9G+DfOQ6TFXLU4XuYfyh3
         yTTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897140; x=1798501940;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+V4x0aRlqsLInxFWOdiFyjBg+wL/AOh0Crq8g/a03Eg=;
        b=SLC6l3qYRtjhPExENA1f5MXdaja93Spp4u8Y5Mmkx14EPJVDDtESZmVQDZlQvbRVFX
         b9YqRJVF9x7+sDqFmmB/7PWgrPQhZjn2xp2lpwJKLAs5IoA6igZDnxoFFptVS1izeFiv
         DIaEyuKuiUmXBUdnxk5TjDoc89be3X4bmUSjLt9/QxgdB8daNDbI4MPq2noJZHS1qWZD
         aSFAFE+XAcm5kvox8VLdKUmhHcKG4eu4QGUjvGXs6iMrCA5+ANUwfF6/dzRqnhDs5XVZ
         6UQm0dDTkNIpu9vq7Qwz2xd9N0Li4CxFFteLpax3xMlRmle01Tdp9sCATFwU7vYfwr65
         2haQ==
X-Gm-Message-State: AB4q+uH/Wawo6u+ogFdDrPBkm+DYB1lXDACrINYRiHJO3kaNwW1kbP9r
	TrMFS1viTmXO3qGf9rnxtsEcBimWe4oNdVUcO8AXLaqbeQTwT2cWVcp30oaSh9zii4C4jTEpXUG
	JFVdzWdDHCFfzEMdGohG4cWLzkaYVo7761Q==
X-Gm-Gg: AZFdTZdg6ER356Jt+yefICofPyz5m60r0B7o5bIheXOmOfuQkGzj+OJ/84xnu+Q05Pb
	Ov8WJpkSB+r5pxFUfVMxvnSnWGYiarO5UI8hxaAQ6+/UoGTFVT3JIQIwQ1fmkWCGyT7h2bpr4+w
	rtA4eMMxvi1RQl8d264nZbh7HNJcOSoaFB+SkSnafR5MPvPpr9sAJnO6102kw7RNEeOUmlagIWm
	iRC/1DkX3GPrCPF4cwoxvRnx8vAPHW47H1LITaOE7mPCLf81X7BgMbcToO34jA9xmCmD+HOhyaR
	uIFl4pfiZgKsM038YkCb/N2OurW6AoIcMoOyU9HKF4Ef01u1XxLYzjItDzKjbGI0f6/NQ2ya52m
	9Qq5Hph0cLzaDYAStFEg2kNbX6Ss/TDnEEmu/qanV/aYFV0arEN5CYqjPbRWaA9TUESG92ZANTH
	531Hp7
X-Received: by 2002:a05:6402:2343:b0:6d2:99f8:987b with SMTP id
 4fb4d7f45d1cf-6d2ff8cab53mr103505a12.26.1797897140484; Mon, 21 Dec 2026
 15:52:20 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 15:52:19 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:52:19 -0800
X-Gm-Features: Aa3M54ovkLSa48-hQxPR6W9O2otgoFWqFAi1fmrmrDLO3OjgpITm1EnWV_-TZZo
Message-ID: 
 <CAG_2M597DH45weNOpD+YRsBfMaRwo=H7g4k_hwpAdupmEMYhTQ@mail.gmail.com>
Subject: [RFC PATCH 07/13] drm/nouveau: omit GK107 diagnostic register reads
 that fault
To: nouveau@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-MailFrom: john3909@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: NHEWXET33ZSQSGU3MAAZOQ6A3DYCWD3F
X-Message-ID-Hash: NHEWXET33ZSQSGU3MAAZOQ6A3DYCWD3F
X-Mailman-Approved-At: Tue, 22 Dec 2026 15:55:18 +0000
CC: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/NHEWXET33ZSQSGU3MAAZOQ6A3DYCWD3F/>
Archived-At: 
 <https://lore.freedesktop.org/CAG_2M597DH45weNOpD+YRsBfMaRwo=H7g4k_hwpAdupmEMYhTQ@mail.gmail.com/>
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

Remove register reads that caused MMIO privilege faults during
testing. Keep the remaining selected snapshot reads.

Signed-off-by: John Syne <john3909@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
b/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
index fc2dc31..d755dc7 100644
--- a/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
+++ b/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
@@ -56,7 +56,7 @@ static const u32 gk107_registers[] = {
 	/* PGRAPH configuration/status and context controller */
 	0x400100, 0x400108, 0x400110, 0x400118, 0x40060c,
 	0x400700, 0x400704, 0x400708, 0x404000, 0x404600,
-	0x405840, 0x40601c, 0x407020, 0x408030, 0x408850,
+	0x405840, 0x407020, 0x408030, 0x408850,
 	0x408958, 0x409604, 0x409614, 0x409800, 0x409804, 0x409808,
 	0x40980c, 0x409810, 0x409814, 0x40981c, 0x409b00, 0x409c18,
 	0x400500, 0x418880, 0x418888, 0x41888c, 0x418890, 0x418894,
@@ -152,7 +152,7 @@ snapshot_graphics(struct nvkm_device *device,
struct seq_buf *buf)
 		0x0910, 0x0914, 0x0918, 0x1028, 0x2608, 0x2c90,
 	};
 	static const u32 tpc_regs[] = {
-		0x005c, 0x0084, 0x0224, 0x0430, 0x048c, 0x0508, 0x0648, 0x0650,
+		0x0084, 0x0224, 0x048c, 0x0508, 0x0648, 0x0650,
 	};

 	if (!device->gr || !device->gr->engine.subdev.use.enabled)
-- 
2.55.0
