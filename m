Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29EA606A322
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 08:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1EnPVnJ
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D531C10E947;
	Sun,  6 Dec 2026 08:32:02 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id B6762404D5;
	Sun, 06 Dec 2026 08:32:02 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796545922;
 b=IKWDt/U3iqRgcKngZVIoUnFjw6KUNyKq820APlZSPwoCMdSWNziHJ8zvErUdZ/zJ3dyK/
 y2GG5bMG/XbQG94cwtP33oa7nBCqHiRmS1GxnuR2COOGJKf99TPwvQBuFDT7RyJ+qqIXpjd
 Ah5Z2tFUdQ6tqkCA7OCWrkGZsstX9p3715Vv8LHuDN4vIis9wy+zuSC4rawUltbhMHHeftX
 PT7n+5XcQuJkNXZKgu5YO8q/Z+dunW4hUjWC26Qp5L9ZOBDrAXAfRNhr1ii/ONDK1y/UTu/
 RD5vpOzfcywbISoGDs1Yit3o6XQuzxP11fue8hvJ0s2dCk5GZl1RdqTDjWKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796545922; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=+dsKu0y5RIfByeAorD2WY1Ny9xpIwG5gAM7SFV7RlbE=;
 b=vV0qZNKz1SBsXtA72LNtjyne4cUKNAqsfOd0QVA7tVVWwXwnHlBmTl+nqly3uxindNdjT
 BzclW6Rdm5R09KOzKCCqQXKnv7i1LhhHInZR120MzuTl6/0ZWufyRRIHsPrGXjrr2WlbRL+
 qaOp4Jw5oZtU0v1CNveBZYwiUL+Vfeas5/TT4Gj9ejKU4zq0CkdiIeBXIEeYad0fqhFfFgL
 tu3XTQkbcTCjM5UxVFX/667tOYwZLNYQXutB+ccagxnJrJkUMzoRj0MwwLxLgBIO5/STnmr
 z7yr9291YCuVJDgcC1PBF3B9ANRAgNg06XZwURIIErLFZE0tpBX3+ylYzWGA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 1AEAE4008E
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 08:32:00 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0A98610E8F1
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 08:31:55 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-386c71feeeaso3011646eec.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 00:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545914; x=1797150714;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+dsKu0y5RIfByeAorD2WY1Ny9xpIwG5gAM7SFV7RlbE=;
        b=X1EnPVnJhKFsqpj3b/hVnXVFAYGL5jObt838WXu9JRVHTu/7CrhWfIVoS7symCaQ9X
         RoCskBEzSS5+edxcb4ndHwJqwbbDaL7j7N2th78sRATVFM/AREuDjjSCaQ4A94LJM4GO
         Jk6Dt5I6Zkuw2ImwSuwAjQI54h29pKKpe2wCyeQfrK9MUNe3qTlmrCKQqP17mUv/yNmy
         nnY8QOn4eR9MT34d7bFsPc7v4dE8yk+bYQVdRziaLeHik1W36Bbe22QNw1QUgkv9vTEP
         orEotIS7jW15EzoBrTwhufWFxeA9NgD5OdYUJiZYT3+i8P7iBSPJ+4IzzekkYn1Tl17k
         xkvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545914; x=1797150714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+dsKu0y5RIfByeAorD2WY1Ny9xpIwG5gAM7SFV7RlbE=;
        b=CZZKN02IKecII+6snr4mDeNHelB0Zuxy16yI+gTdpWsnjMvNeqPhuuDAWJ20Wq1XPX
         Q0yRWf5CQPS+KXeEmvU84FYMVIM0hRS9r46x3tjS8HNSOtv0+vmKbUPtbyEwPTurk3fL
         eFRW71RVGZVm6uO+scuoRPkY5/On7hhaR49+ritLV85l6iHeYOuxRuO7mlp+Z+PQiPka
         /MHnVLK1HMvLuN1rMpi/udApcYBge5wsGBfGKL7uvCW/pFcY73gE8MApw3ubLtshYqVK
         xxHjHBL5Bd58o7eDlKpw3z6B/0O0ni3qmmTLd6VEdB7ZnU8+/UDQ5OA8XFNEiPCwnVvH
         5zfg==
X-Forwarded-Encrypted: i=1;
 AL+hErEtK5PMftjR5Q2eUve2gfP8wOyZggvVTSCpU1qzUgQc8l+1WzVQolOvLTQhwAT/oiKgTOPUjGgp@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHm3fKrX0G297bL34wh8MUBUsDYgY34x5BD70i1bakitYFdylrV
	E+QzJjxDVdkzSXgWXRJIlfTAP9mGkU5GhM9HNyJQb2zTubEq4bkp2UCZ
X-Gm-Gg: AZFdTZdGgr5gt2PmmMFf9vgB+xwlUA6yKfKaPFjKyWANV8vhldhtWxx88D+e6fTAHYp
	MGZKeDaRdIKB1JI2xMKqmJg4dnURJQwAJjHrGVWJ7IKXz46+U2PCznFff+BiIzYb/ttjwMamL5y
	a02VUp/lRty3dZcM7I8rZo4xmLWj9vnlsGUa3b72Kad5znexgsNhJm3QbnhJfAMEe46vC+sKiOU
	WfuPYDlXhwcLegkE/o1OkS1S5Vzhu9FTZu0dcKKzK/kvTn/E9VzoCzBTBNkE/Ioc9bDPlDsx3fb
	AFOFC1G73GLFD9ajQ30I5H2tSYQy6it5u3h2Jw4W48eGx62z4MKdBm1GisDyY9gKdMEgOh90U5s
	0icJjqKDc/P6GGhRU0hVnACdbGmw58+XQ3qU/1V4BouWFOESTOyV+b9MpkowUdUOgcwxNnGmJ2D
	8UXvC6HrP7jYMm0mse38K4TIupsUFh/Be7WshW1QBn4GZeFLRCKo/B+3Obv6dinEIgSCl67joXi
	NZhUr10jvT681YE7z3cuuKEr0bGLz9ikgcDOv+pbVtKhJHD+syITLxNH35+0pK5801mTwAUnZOm
	MN9JPXjmdB5/XEeD22gC1YIHKrEM5SYN7zDuURBNhisdd0Sls7t2eoED/Ws=
X-Received: by 2002:a05:7300:1c1b:b0:381:1926:dba3 with SMTP id
 5a478bee46e88-38751e4fc8fmr6831023eec.0.1796545914206;
        Sun, 06 Dec 2026 00:31:54 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875226fa94sm26304932eec.29.2026.12.06.00.31.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:31:53 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v2 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for
 head timing readback
Date: Sun,  6 Dec 2026 05:31:33 -0300
Message-ID: <20261206083134.6503-2-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
References: <20261205172532.6461-1-muniquefeitoz4@gmail.com>
 <20261206083134.6503-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: MYY6DHJQDRBIUAZHY2FRGNQHJZ6N4QDQ
X-Message-ID-Hash: MYY6DHJQDRBIUAZHY2FRGNQHJZ6N4QDQ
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/MYY6DHJQDRBIUAZHY2FRGNQHJZ6N4QDQ/>
Archived-At: 
 <https://lore.freedesktop.org/20261206083134.6503-2-muniquefeitoz4@gmail.com/>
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

Add NVIF_HEAD_V0_STATE and nvif_head_state() to expose the hardware head
timings and pixel clock already read by nvkm_head_func.state() to the
DRM client layer.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/include/nvif/head.h   | 13 ++++++++++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h | 17 +++++++++++++
 drivers/gpu/drm/nouveau/nvif/head.c           | 24 ++++++++++++++++++
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  | 25 +++++++++++++++++++
 4 files changed, 79 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/include/nvif/head.h b/drivers/gpu/drm/nouveau/include/nvif/head.h
index 3ec36999e9560d..699ac6f6c316b4 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/head.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/head.h
@@ -18,6 +18,19 @@ nvif_head_id(struct nvif_head *head)
 	return head->object.handle;
 }
 
+struct nvif_head_state {
+	u32 hz;
+	u16 htotal;
+	u16 hsynce;
+	u16 hblanke;
+	u16 hblanks;
+	u16 vtotal;
+	u16 vsynce;
+	u16 vblanke;
+	u16 vblanks;
+};
+
+int nvif_head_state(struct nvif_head *head, struct nvif_head_state *state);
 int nvif_head_vblank_event_ctor(struct nvif_head *, const char *name, nvif_event_func, bool wait,
 				struct nvif_event *);
 #endif
diff --git a/drivers/gpu/drm/nouveau/include/nvif/if0013.h b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
index 6756c7467ae4ef..892d2347cacddd 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/if0013.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
@@ -16,6 +16,7 @@ union nvif_head_event_args {
 };
 
 #define NVIF_HEAD_V0_SCANOUTPOS 0x00
+#define NVIF_HEAD_V0_STATE      0x01
 
 union nvif_head_scanoutpos_args {
 	struct nvif_head_scanoutpos_v0 {
@@ -32,4 +33,20 @@ union nvif_head_scanoutpos_args {
 		__u16 hline;
 	} v0;
 };
+
+union nvif_head_state_args {
+	struct nvif_head_state_v0 {
+		__u8  version;
+		__u8  pad01[3];
+		__u32 hz;
+		__u16 htotal;
+		__u16 hsynce;
+		__u16 hblanke;
+		__u16 hblanks;
+		__u16 vtotal;
+		__u16 vsynce;
+		__u16 vblanke;
+		__u16 vblanks;
+	} v0;
+};
 #endif
diff --git a/drivers/gpu/drm/nouveau/nvif/head.c b/drivers/gpu/drm/nouveau/nvif/head.c
index f00e01d232db43..e751f73e56f2df 100644
--- a/drivers/gpu/drm/nouveau/nvif/head.c
+++ b/drivers/gpu/drm/nouveau/nvif/head.c
@@ -26,6 +26,30 @@
 #include <nvif/class.h>
 #include <nvif/if0013.h>
 
+int
+nvif_head_state(struct nvif_head *head, struct nvif_head_state *state)
+{
+	struct nvif_head_state_v0 args;
+	int ret;
+
+	args.version = 0;
+
+	ret = nvif_object_mthd(&head->object, NVIF_HEAD_V0_STATE, &args, sizeof(args));
+	if (ret)
+		return ret;
+
+	state->hz      = args.hz;
+	state->htotal  = args.htotal;
+	state->hsynce  = args.hsynce;
+	state->hblanke = args.hblanke;
+	state->hblanks = args.hblanks;
+	state->vtotal  = args.vtotal;
+	state->vsynce  = args.vsynce;
+	state->vblanke = args.vblanke;
+	state->vblanks = args.vblanks;
+	return 0;
+}
+
 int
 nvif_head_vblank_event_ctor(struct nvif_head *head, const char *name, nvif_event_func func,
 			    bool wait, struct nvif_event *event)
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
index f072cec1604028..4181713fabb6f7 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
@@ -71,6 +71,30 @@ nvkm_uhead_mthd_scanoutpos(struct nvkm_head *head, void *argv, u32 argc)
 	return 0;
 }
 
+static int
+nvkm_uhead_mthd_state(struct nvkm_head *head, void *argv, u32 argc)
+{
+	union nvif_head_state_args *args = argv;
+
+	if (argc != sizeof(args->v0) || args->v0.version != 0)
+		return -ENOSYS;
+
+	if (!head->func->state)
+		return -EOPNOTSUPP;
+
+	head->func->state(head, &head->arm);
+	args->v0.hz      = head->arm.hz;
+	args->v0.htotal  = head->arm.htotal;
+	args->v0.hsynce  = head->arm.hsynce;
+	args->v0.hblanke = head->arm.hblanke;
+	args->v0.hblanks = head->arm.hblanks;
+	args->v0.vtotal  = head->arm.vtotal;
+	args->v0.vsynce  = head->arm.vsynce;
+	args->v0.vblanke = head->arm.vblanke;
+	args->v0.vblanks = head->arm.vblanks;
+	return 0;
+}
+
 static int
 nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv, u32 argc)
 {
@@ -78,6 +102,7 @@ nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv, u32 argc)
 
 	switch (mthd) {
 	case NVIF_HEAD_V0_SCANOUTPOS: return nvkm_uhead_mthd_scanoutpos(head, argv, argc);
+	case NVIF_HEAD_V0_STATE:      return nvkm_uhead_mthd_state(head, argv, argc);
 	default:
 		return -EINVAL;
 	}
-- 
2.56.1

