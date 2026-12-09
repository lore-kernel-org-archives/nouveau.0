Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA964606A32D
	for <nouveau@archiver.kernel.org>; Wed,  9 Dec 2026 15:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYbstVUG
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D5554112419;
	Wed,  9 Dec 2026 15:59:44 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id D143340670;
	Wed, 09 Dec 2026 15:59:39 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796831979;
 b=QXSJkct5lq/ud7fFXyothi1yYTTSNc5ew1XgjoIJlz8x1nZALhdehsUFoEREuCEoASc0/
 I/DW49KcRfKAUAD7H4o0E0bdSL/o79cFXdBp6Roh5famSvt98RtmVfkWF2fCaPysk1SfDgD
 yCVGafLLBe8cfxWtaq0t8DcPrwGwqdpXhYHwL0JQjmCEXjwlpQqLaU9sL+ZSGIQHwflGHWD
 MzT4lfFvz6CVxwbwzTsXMl9A/2rprefIf5Ll9wVTUQ/jAXInoQmrYRD8ty0jq1sn9/gCuDG
 U0H8abXrfSvJFhMykJR23qC/PNOB9EOXbThJIcJcjl38dC00qZ4EkbX46nOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796831979; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=ba9Xs7QzM92kmV1uJ36gSfZBoy0mFQvzwOQkKr/GDvY=;
 b=fHXoLaNd/qLpChO6w2Vr+Eak5oiuZ4CtSn+WM5CV1EbejFVnYz4EQOfYgem1TBuy1MJ4Y
 Rb6KmjroBdikoztuAjwdvq9AGcKrHKinKMBsRKD6pZF+tdvcTjc9vpOQSLdhRi+yYPkNhXI
 VV64mP+9+W5b1BksIrL6fu3cBMByp2yLCl4mARPpI7ZFjutW/vIDFjY4S+I2OAnq4f7cpEM
 uYerU616vxHHYPZy5LfnHh1Mwy8avzY6QcEjZlqDppKtjaNvZ/OhA0DebWD/gKsVNNPWF0R
 RxpsCEM9q+wwJjyOFl/fY6w8eZ2+iC6NQe1QBBDdos1jCXy3MLWKyqRPZ8Cg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 391F54007D
	for <nouveau@lists.freedesktop.org>; Wed, 09 Dec 2026 02:49:39 +0000 (UTC)
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com
 [209.85.208.53])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 280CC10E165
	for <nouveau@lists.freedesktop.org>; Wed,  9 Dec 2026 02:49:34 +0000 (UTC)
Received: by mail-ed1-f53.google.com with SMTP id
 4fb4d7f45d1cf-6ae305e3bd9so722501a12.0
        for <nouveau@lists.freedesktop.org>;
 Tue, 08 Dec 2026 18:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784572; x=1797389372;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ba9Xs7QzM92kmV1uJ36gSfZBoy0mFQvzwOQkKr/GDvY=;
        b=RYbstVUG4oOmzjRSwSKd+fpRyjmpNYWPxInxvVqxUHIPVaI9OUJZaDTjm1uIvg4kSQ
         yiyXJPR3pGgi23tvCDXdLE71y4ZIWOsvHYoERVHKzEouXxCpujQKN9duCGrz79EnnK79
         inijepgKLTql1SLz+skuokapECapicq5Yh3fyiJMfG7W/uAc+tUD/TlNUCmFgzsh4d+8
         NQI33nPWQ8OXicI0I6MukhYEfUO7dm7tWXcnpevAGUn3oWAG5y1rkfj51LjkzgjaK8zG
         nmjJumASxqau8Ce4IiNFwPdA+MDqkUfs1/YsWr+eEj2ucRYxo7BkHIdNShAafmgbUZf/
         RbbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784572; x=1797389372;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ba9Xs7QzM92kmV1uJ36gSfZBoy0mFQvzwOQkKr/GDvY=;
        b=U7tk/5eWeTthOQRIPWkXH+dS00Q4TfKpOuODIpbHiUTurCIB1apPpbseCz8LnUr5Ei
         OK2W+zfDAlMWBA5KJR7rDL/APffWHYOPPZfs778YrCDA06JsBiSjRiOhaYpZ/FB0a5Ed
         +lDygehrp+iUA9LS18d5PripJN/vvM4jSavc+KiE1eWp8+u9SNfh3JJSGKrnLGkjSZsx
         XqY+JYVAma2swD5Xfd0A4SAWnT2L/yz6OzkGC9JPm8OCzF/53UpZgiukBWiI1o8Ucj8M
         11dlReV6fZztetk8chm8Dv0VMKxdlCxv++R8/RsQ6EhYvMGI4GNU/qIZAE2F3jji9ksI
         F9qA==
X-Forwarded-Encrypted: i=1;
 AL+hErFxjdD/KGsVh0tyBMRv3AbGWvXkZwVAxby5lNTtXW0GTLveNLvX15Ujtpc5BuG7mYnxDBWTun1V@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFOnzrZXKEA8FfDPC5kKoOFFR7w/tXn8fFfWPbGg2xlji2eQxKK
	RAF2Ke+kpuDooFaaGW9t22DnF9EP9lJqbuoWspbXdd0rUmRLv8TxDVCySCUjdUQ=
X-Gm-Gg: AZFdTZdrcpv/K0JzSN3r2le3HcrRc6Qkfk7iObRBNGCT6n5x+ZS4Krz7ycdt0I6PKha
	jcOerwYIDiN97llMwsZhaykfZZZR/kqom6F+tDKiIPqmyiO4THQ/t4a2JqXprCV8/4q3YhqSlfF
	VGtsEHS0cY0ZwWpTM/6dOLU6AOZhAF1ScdrWSzypiD/QLXduuIVID1jbx9uijdBrXdkizdmyEYz
	i/xire05OCh+SsobAe/9Uu382Xng1193nQ01LBBMboyBpUDIXD2jmZXALxmR1i1U8KiLSUJQjEq
	YaeeTNlTKI+m7PB5US3ueWJOWqwYIgHkawETcMwrD1fUfOFcwwRf97V++BOxoHbx7cztSfSaAlu
	e45vxyM57TllkdzK3GUTTVF9t/QXLUeh1Ky7hIoMT8giCdL7l3wok+0SnIpmm0b3KG+uANnKUxl
	sqofm0G6CiLFHKTCIPorDxyOsUfnBDTgE8H9FkrydLhqbIqTkv5FCOa+g4HLZlwNwGYGG75Mb7f
	yooIcAfY1uJV7TDpioGVEKyXCyropBw+e0GNL8koXMm+ZxMFMRQi5Ur+BExcWA5OdA2bAi5Yr3Z
	y4fqjjCYlnuqJRVXPKdpXGt2MwCNcEILWjhGzIk0iyURwvA1o6KDJcjnilCIQbaX
X-Received: by 2002:a05:6402:4515:b0:6b5:4baf:ad96 with SMTP id
 4fb4d7f45d1cf-6be65dee904mr628787a12.17.1796784572411;
        Tue, 08 Dec 2026 18:49:32 -0800 (PST)
Received: from megatron.lan (85-218-217-160.norlyscustomer.net.
 [85.218.217.160])
        by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be66675a7dsm313454a12.34.2026.12.08.18.49.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:49:31 -0800 (PST)
From: "Thomas H.P. Andersen" <phomes@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Dave Airlie <airlied@redhat.com>,
	"Thomas H.P. Andersen" <phomes@gmail.com>
Subject: [PATCH] drm/nouveau/kms/nv50-: don't truncate the cursor offset to 32
 bits
Date: Wed,  9 Dec 2026 03:44:31 +0100
Message-ID: <20261209024615.80090-1-phomes@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailFrom: phomes@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: QMKWTMP5S3IZOCHN6MUEIF47V3EKMCAM
X-Message-ID-Hash: QMKWTMP5S3IZOCHN6MUEIF47V3EKMCAM
X-Mailman-Approved-At: Wed, 09 Dec 2026 15:59:37 +0000
CC: Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/QMKWTMP5S3IZOCHN6MUEIF47V3EKMCAM/>
Archived-At: 
 <https://lore.freedesktop.org/20261209024615.80090-1-phomes@gmail.com/>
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

curs507a_prepare() stores the cursor surface offset in a u32. When the
cursor buffer is placed above 4 GiB in VRAM the cursor is scanned out
from the wrong address, and shows a 256x256 square of whatever other
buffer is there.

This happens in games that fill up VRAM.

Use a u64, like the rest of the offset handling.

Signed-off-by: Thomas H.P. Andersen <phomes@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/curs507a.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/curs507a.c b/drivers/gpu/drm/nouveau/dispnv50/curs507a.c
index 5f2ff40388e7..4a53f6b113a2 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/curs507a.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/curs507a.c
@@ -80,7 +80,7 @@ curs507a_prepare(struct nv50_wndw *wndw, struct nv50_head_atom *asyh,
 		 struct nv50_wndw_atom *asyw)
 {
 	u32 handle = nv50_disp(wndw->plane.dev)->core->chan.vram.handle;
-	u32 offset = asyw->image.offset[0];
+	u64 offset = asyw->image.offset[0];
 	if (asyh->curs.handle != handle || asyh->curs.offset != offset) {
 		asyh->curs.handle = handle;
 		asyh->curs.offset = offset;
-- 
2.55.0

