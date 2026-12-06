Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A70606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 20:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fMAG6lk+
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C07CA10EF0A;
	Sun,  6 Dec 2026 20:34:54 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id B718E404E3;
	Sun, 06 Dec 2026 20:34:49 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796589289;
 b=dTj0RYLL/PzBx3JYjRy7OQiYH5ZvMKDGoakP3cxNDdSISBPtIA4ZTcvsEnJmcL4FPKqI+
 i7NVQjfDMrZdbPMYkRztsq4T6bpDHH8HVLFaC5ydxtsrsikSn7vLVR7ntP0ZeGq8rjJmjeB
 Ql1bBjIxW5mwGMVJpeoeBJw3NdUNiQjjaL9QOyrVBJZx8f6XZRFu00i5RN7k4GNkNfSFAYz
 4w6WnNEYJebq0yBegYxJXKJJW74We/CER0rI+fkJOxXDGdRCbja31hM+TOQbns8PA25TenV
 Z8aI1pzidWWt+2v9p/VTq7k/EOhw38j5xed5Qm2eMga+D3ItWqU4REp4+Oaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796589289; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=90hDCSWEbdK/LRFDkM/0ya0MycujUn0nRPVTabgKr2g=;
 b=i9KiDDu0lo9jj/DHblwF0NerYU046yhTL8MwszcAfJyq7yg7KjwiexmqCgpHlJGfa8UCd
 4XwjPzIRZE9tyccD07zWMkwDGTJjinl2eol7MlI1R0YisfBvfGEOfXUp8AVlpRFiFRL1HSd
 t3PxxuxoKePv55SYQqZRNSSf6BHXHcfvWv244QkGNNQU2SyAk2cq/TRwYCbxUD0enbsMi3B
 3gz7o2XoFuiHbkJWwhkQOt62XTKSSSjaZVm3BZbigeOQdfGMTlBc0jVOVg6fnYnEHvVM2zp
 2ytXlfy8sN8uxy2qnFc+Vpz3JY3JDDBZjIVMJv60v6BeHpKbkziJKdLsCglA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 8A95D402ED
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 20:34:47 +0000 (UTC)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 79FEF10EA2C
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 20:34:42 +0000 (UTC)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-38692f62b22so5667493eec.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 12:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796589282; x=1797194082;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=90hDCSWEbdK/LRFDkM/0ya0MycujUn0nRPVTabgKr2g=;
        b=fMAG6lk+p956dJp5A72xOnr+Tx5ud2P1Zh/sbNE01SAyL5zx/oL688vuSVxAzbJesj
         5qF04trDTkIu1Jdg1LsqJZo7FaTrzW0i8DlbxdI/3XdeC67eMTE59AUrNEzqjorb7XYn
         ufFdqiO0WowxB17IP25XBq2m+o0h5qiQB62bWr/mrz7iYnUjWxrPh0DoFLbg2dROegzW
         Ieo5Wnx+LRvOYzO0q9tLK2CURKL2GofsG0tXnpRtdoqpApCmz9ZA8wKLf/1j5iAePnIG
         NwQ6T8my//11XZnxdKcrgOkywLb8UjyLmlWQD4vL+h81Jrie+Jxk/OsUAQxt6V9fdNLh
         r0dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796589282; x=1797194082;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=90hDCSWEbdK/LRFDkM/0ya0MycujUn0nRPVTabgKr2g=;
        b=KnJPe6mVtOr+gPUbFoeV4QwgagEJi7KAORCqXWPH+0gUSQwdnPLxB22na8/+A9T+2e
         UAcL+JmfEnHrywvbHUs4UUgrB0is2RyJZNha0lX66cWpZxBT0RGVGo8lSNqBog6ks+Pv
         os0TAmEwtrOy/zVCfTZ9SyjuG3AQQNPd44lYHxWWODC26q3m14TsDa09DCb4Q7P+t59E
         9aVf4inzbfL3NGnm0ZpCeVlcXcwEWcy2LQ+4/aEFEKT0UMvPQVvjmJ1jr1h6NYMnCijY
         26QQeCi646nLNaj6pagxZmMXBkx4hbuC8NwvjMIl2+eobrbK4sWSfcifNscUvKSCShvL
         Mlzw==
X-Forwarded-Encrypted: i=1;
 AL+hErFhnXXSMHdOO12H5okrxb1sanPmMFCdu1Ern9QB/uerYxVddCbuQSSSYNR1O64Fjf3dupRTA+lG@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE1rSkl+VVlcEiarMyR3tWTd2KOnrIAPRhBR8GA02Tm03GpA7KW
	YrTGkyY0Cy4euOkS0IpvL4xPjfIxXf3Ia6vHUuku5tpxQ/0ngf7pSL2B
X-Gm-Gg: AZFdTZf+mDtGDqgDIHTGN8548qP7g0hvoFYEwcXHvHdvLmZTNKgS/CwVMmTh0nRYM2Y
	Hf0BVfBJiBm9PWtBtJB2RhXsCA/FOU7Lx9lpMnfT07YVmmifJs2BTLevIWxaAWxTj3YvQZ6LTD4
	KeyUiOQZwhm/JAD3R60VxUuTRUvkfnfcZciLYbNiIAUmmt8lIYSNlFQrqyoldE4hnKQlFyZlf3r
	YyLIvINXEVep5ABfrxhTf1PyOXQv8vH0K9j8MMqRNTi7RARLfXyWD6dGzUQeyTU9R7OkYLDgbTt
	zX/ryhtIdFaF8gzgUFZq+10KVrfB/MLJA2qU56jJM9EsuJPXzLgBfmjKcXTeAXenMXIQHoFxKnI
	aZoCwDhW363oHa/OMc4q0lRiM+69A1BkvitUr8qopdpdvklwqopM4s7X4f05ZSeidwlNkpAmwHL
	MkcydTkZYFx1lpjwF4eTG6UeZRQQT209eZFT8X6CBA0fNqWd93548sqWbuqbpgl+6T/TfxeeRM8
	oMG7sYc6qeg+dHo7dpoGnZxruRo70gALfXdKFxUQ8k7ZKDHvJYHBUl8khrey2w5WLIVO6NWeJjX
	eaEveDdL/UtQZLKaYEv9tQ9Dlm0z5lLqVc1Fxg==
X-Received: by 2002:a05:7300:cc98:b0:358:3426:d601 with SMTP id
 5a478bee46e88-3875200e910mr9065382eec.2.1796589281609;
        Sun, 06 Dec 2026 12:34:41 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38752211137sm35698185eec.23.2026.12.06.12.34.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:34:41 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH] drm/nouveau/dispnv50: support premultiplied alpha cursor
 blending
Date: Sun,  6 Dec 2026 17:34:30 -0300
Message-ID: <20261206203430.3754-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 377XWMIA3VMW7ETQOHHJ6S255V2Q62WY
X-Message-ID-Hash: 377XWMIA3VMW7ETQOHHJ6S255V2Q62WY
X-MailFrom: muniquefeitoz4@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Munique Feitoza <muniquefeitoz4@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/377XWMIA3VMW7ETQOHHJ6S255V2Q62WY/>
Archived-At: 
 <https://lore.freedesktop.org/20261206203430.3754-1-muniquefeitoz4@gmail.com/>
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

Hook up DRM_MODE_BLEND_PREMULTI alongside DRM_MODE_BLEND_COVERAGE on
dispnv50 cursor planes across NV50, G82, GF119, GK104, GV100+ and
GB202+ heads.

Also fix GV100+ (headc37d_curs_set) and GB202+ (headca7d_curs_set),
which previously hard-coded K1 (premultiplied) cursor color factor
selection even though only DRM_MODE_BLEND_COVERAGE was advertised.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/atom.h     |  1 +
 drivers/gpu/drm/nouveau/dispnv50/curs507a.c | 15 +++++++++++++--
 drivers/gpu/drm/nouveau/dispnv50/head507d.c |  5 ++++-
 drivers/gpu/drm/nouveau/dispnv50/head827d.c |  5 ++++-
 drivers/gpu/drm/nouveau/dispnv50/head907d.c |  5 ++++-
 drivers/gpu/drm/nouveau/dispnv50/head917d.c |  5 ++++-
 drivers/gpu/drm/nouveau/dispnv50/headc37d.c |  7 +++++--
 drivers/gpu/drm/nouveau/dispnv50/headca7d.c |  7 +++++--
 8 files changed, 40 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/atom.h b/drivers/gpu/drm/nouveau/dispnv50/atom.h
index c34a42ea9ac470..130f74be5ac24a 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/atom.h
+++ b/drivers/gpu/drm/nouveau/dispnv50/atom.h
@@ -86,6 +86,7 @@ struct nv50_head_atom {
 		u64 offset:40;
 		u8  layout:2;
 		u8  format:8;
+		bool premulti:1;
 	} curs;
 
 	struct {
diff --git a/drivers/gpu/drm/nouveau/dispnv50/curs507a.c b/drivers/gpu/drm/nouveau/dispnv50/curs507a.c
index 5f2ff40388e7f6..bc388b93b45e35 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/curs507a.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/curs507a.c
@@ -151,6 +151,17 @@ curs507a_acquire(struct nv50_wndw *wndw, struct nv50_wndw_atom *asyw,
 		return ret;
 	}
 
+	switch (asyw->state.pixel_blend_mode) {
+	case DRM_MODE_BLEND_PREMULTI:
+		asyh->curs.premulti = true;
+		break;
+	case DRM_MODE_BLEND_COVERAGE:
+		asyh->curs.premulti = false;
+		break;
+	default:
+		return -EINVAL;
+	}
+
 	return 0;
 }
 
@@ -165,8 +176,8 @@ curs507a_wndw = {
 	.acquire = curs507a_acquire,
 	.release = curs507a_release,
 	.prepare = curs507a_prepare,
-	// TODO: Cursors also support premulti, but we haven't hooked it up anywhere yet.
-	.blend_modes = BIT(DRM_MODE_BLEND_COVERAGE),
+	.blend_modes = BIT(DRM_MODE_BLEND_PREMULTI) |
+		       BIT(DRM_MODE_BLEND_COVERAGE),
 };
 
 int
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head507d.c b/drivers/gpu/drm/nouveau/dispnv50/head507d.c
index 7fa1e0279d7df3..2e005eb8571d4e 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head507d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head507d.c
@@ -152,7 +152,10 @@ head507d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 		  NVVAL(NV507D, HEAD_SET_CONTROL_CURSOR, SIZE, asyh->curs.layout) |
 		  NVVAL(NV507D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_X, 0) |
 		  NVVAL(NV507D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_Y, 0) |
-		  NVDEF(NV507D, HEAD_SET_CONTROL_CURSOR, COMPOSITION, ALPHA_BLEND) |
+		  NVVAL(NV507D, HEAD_SET_CONTROL_CURSOR, COMPOSITION,
+			asyh->curs.premulti ?
+			NV507D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_PREMULT_ALPHA_BLEND :
+			NV507D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_ALPHA_BLEND) |
 		  NVDEF(NV507D, HEAD_SET_CONTROL_CURSOR, SUB_OWNER, NONE),
 
 				HEAD_SET_OFFSET_CURSOR(i), asyh->curs.offset >> 8);
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head827d.c b/drivers/gpu/drm/nouveau/dispnv50/head827d.c
index 1545d576fe9c69..482f46b2cd7d45 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head827d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head827d.c
@@ -61,7 +61,10 @@ head827d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 		  NVVAL(NV827D, HEAD_SET_CONTROL_CURSOR, SIZE, asyh->curs.layout) |
 		  NVVAL(NV827D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_X, 0) |
 		  NVVAL(NV827D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_Y, 0) |
-		  NVDEF(NV827D, HEAD_SET_CONTROL_CURSOR, COMPOSITION, ALPHA_BLEND) |
+		  NVVAL(NV827D, HEAD_SET_CONTROL_CURSOR, COMPOSITION,
+			asyh->curs.premulti ?
+			NV827D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_PREMULT_ALPHA_BLEND :
+			NV827D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_ALPHA_BLEND) |
 		  NVDEF(NV827D, HEAD_SET_CONTROL_CURSOR, SUB_OWNER, NONE),
 
 				HEAD_SET_OFFSET_CURSOR(i), asyh->curs.offset >> 8);
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head907d.c b/drivers/gpu/drm/nouveau/dispnv50/head907d.c
index 6c9e0438e55c35..52be00ed6fc67b 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head907d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head907d.c
@@ -184,7 +184,10 @@ head907d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 		  NVVAL(NV907D, HEAD_SET_CONTROL_CURSOR, SIZE, asyh->curs.layout) |
 		  NVVAL(NV907D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_X, 0) |
 		  NVVAL(NV907D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_Y, 0) |
-		  NVDEF(NV907D, HEAD_SET_CONTROL_CURSOR, COMPOSITION, ALPHA_BLEND),
+		  NVVAL(NV907D, HEAD_SET_CONTROL_CURSOR, COMPOSITION,
+			asyh->curs.premulti ?
+			NV907D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_PREMULT_ALPHA_BLEND :
+			NV907D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_ALPHA_BLEND),
 
 				HEAD_SET_OFFSET_CURSOR(i), asyh->curs.offset >> 8);
 
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head917d.c b/drivers/gpu/drm/nouveau/dispnv50/head917d.c
index 2d9aee0505100d..3fc917dab5241e 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head917d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head917d.c
@@ -91,7 +91,10 @@ head917d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 		  NVVAL(NV917D, HEAD_SET_CONTROL_CURSOR, SIZE, asyh->curs.layout) |
 		  NVVAL(NV917D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_X, 0) |
 		  NVVAL(NV917D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_Y, 0) |
-		  NVDEF(NV917D, HEAD_SET_CONTROL_CURSOR, COMPOSITION, ALPHA_BLEND),
+		  NVVAL(NV917D, HEAD_SET_CONTROL_CURSOR, COMPOSITION,
+			asyh->curs.premulti ?
+			NV917D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_PREMULT_ALPHA_BLEND :
+			NV917D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_ALPHA_BLEND),
 
 				HEAD_SET_OFFSET_CURSOR(i), asyh->curs.offset >> 8);
 
diff --git a/drivers/gpu/drm/nouveau/dispnv50/headc37d.c b/drivers/gpu/drm/nouveau/dispnv50/headc37d.c
index 2bcb3790fc10b0..0020c2df4e665c 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/headc37d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/headc37d.c
@@ -123,6 +123,9 @@ int
 headc37d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 {
 	struct nvif_push *push = &nv50_disp(head->base.base.dev)->core->chan.push;
+	const u32 factor = asyh->curs.premulti ?
+		NVC37D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_CURSOR_COLOR_FACTOR_SELECT_K1 :
+		NVC37D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_CURSOR_COLOR_FACTOR_SELECT_K1_TIMES_SRC;
 	const int i = head->base.index;
 	int ret;
 
@@ -139,8 +142,8 @@ headc37d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 
 				HEAD_SET_CONTROL_CURSOR_COMPOSITION(i),
 		  NVVAL(NVC37D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, K1, 0xff) |
-		  NVDEF(NVC37D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, CURSOR_COLOR_FACTOR_SELECT,
-								     K1) |
+		  NVVAL(NVC37D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, CURSOR_COLOR_FACTOR_SELECT,
+			factor) |
 		  NVDEF(NVC37D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, VIEWPORT_COLOR_FACTOR_SELECT,
 								     NEG_K1_TIMES_SRC) |
 		  NVDEF(NVC37D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, MODE, BLEND));
diff --git a/drivers/gpu/drm/nouveau/dispnv50/headca7d.c b/drivers/gpu/drm/nouveau/dispnv50/headca7d.c
index 678cbc78ca9f07..c99ec5609699f6 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/headca7d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/headca7d.c
@@ -134,6 +134,9 @@ headca7d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 	struct nvif_push *push = &head->disp->core->chan.push;
 	const u32 curs_hi = upper_32_bits(asyh->curs.offset);
 	const u32 curs_lo = lower_32_bits(asyh->curs.offset);
+	const u32 factor = asyh->curs.premulti ?
+		NVCA7D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_CURSOR_COLOR_FACTOR_SELECT_K1 :
+		NVCA7D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_CURSOR_COLOR_FACTOR_SELECT_K1_TIMES_SRC;
 	const int i = head->base.index;
 	int ret;
 
@@ -157,8 +160,8 @@ headca7d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 
 				HEAD_SET_CONTROL_CURSOR_COMPOSITION(i),
 		  NVVAL(NVCA7D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, K1, 0xff) |
-		  NVDEF(NVCA7D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, CURSOR_COLOR_FACTOR_SELECT,
-								     K1) |
+		  NVVAL(NVCA7D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, CURSOR_COLOR_FACTOR_SELECT,
+			factor) |
 		  NVDEF(NVCA7D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, VIEWPORT_COLOR_FACTOR_SELECT,
 								     NEG_K1_TIMES_SRC) |
 		  NVDEF(NVCA7D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, MODE, BLEND));
-- 
2.56.1

