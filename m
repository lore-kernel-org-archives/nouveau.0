Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95907606A31F
	for <nouveau@archiver.kernel.org>; Sat,  5 Dec 2026 17:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNTXW43E
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 7E85310ED5D;
	Sat,  5 Dec 2026 17:25:53 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 66B2E404BB;
	Sat, 05 Dec 2026 17:25:48 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796491548;
 b=yR5twdEbMgJCvs+UPJAqmPSD6Ez1Nt1K51zZ0jKpF6sG6owQDyxwbV6d1sbNu3vRnRJB/
 4uvjIdO9WeBLxFttvJ3v6pJbPaSq1i3Q0lCffxC0jy/m/7em4oRsb8ZLvTComHmuIidOrCV
 BpuhIRq59WPWZKX4eriZA+rm78px2922m52r4WGQqesR5O2vMjYMvI6jtChs11qqndpnCJY
 +NlfwCt/xNnhhcSqlaqgWiVWUT9q4h+jwNlp8PWOvhfAZGu0fTrSnxj1rk2NNv2QPo1wpPh
 ecpyhCcngmHfoduQt7sBVscjY0hW6fjiuq+pyRa6qtBvLFr77hsZeKu3Lz8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796491548; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=tG/rNVqNUIDbJXpj7K5Kj3HT4RZq7GGQ4IYw9D+6f3k=;
 b=qm7Btx/CXyDEBGqENWctEPimRjVZLLbxoqD8gq8GkzB2dF2/HKHby+eMLmjI7vc+tsG3c
 AW7W6WELneo/NnWbs44piahG5doOmvHBeek5JcT9mB83dPeNAYyUfUgDF+bRHYtscT6d7X9
 CRWHlgDQqYbZ/D/9m/Qu0zMC0TvRiyFxIFAmoqHJXjAjijyTMVqRLzZUHKpDMfB75lnWwwo
 lN/8sFowIdjm19l/H5FSIbqkdBk7xSLKaleGpoCEB1+f+HHqXr6SobaaKpAbH/eUUitGYAj
 xNDKi/NDj7j0Qp0/1+RDdtTVOS9NuTBg0wqQ553It2lmNXtOcNbvHRRLp/Gw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id AB77240188
	for <nouveau@lists.freedesktop.org>; Sat, 05 Dec 2026 17:25:44 +0000 (UTC)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com
 [74.125.82.177])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9A44C10E1B9
	for <nouveau@lists.freedesktop.org>; Sat,  5 Dec 2026 17:25:39 +0000 (UTC)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-3874cf7625cso2477104eec.0
        for <nouveau@lists.freedesktop.org>;
 Sat, 05 Dec 2026 09:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491539; x=1797096339;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tG/rNVqNUIDbJXpj7K5Kj3HT4RZq7GGQ4IYw9D+6f3k=;
        b=sNTXW43EStkQPrZmSp0Mn7PkUZIja6Y86DbxIB8YZbdSjM9glXj3rSlNX1v9Zhv8L/
         cJAsl7nn09Dgpl9WNfT7HRruXj75JXvvNzUClHHceMDLlEGqDTL8qfkqYGrBmi4XueqZ
         nAk7JrsuIBCugtP92K5N0fytJQVNNqoY1r2KGgFL9bY4G8ecmES7wG703thsk5l2U28n
         eBlWLmC6mGqYLIHY1pcpEjZE1jlRlWBzrSQR8boNY5utCADDS2NSrwe2mkp/VogZv7nH
         9WLHbsO5Hce6JTC4nHHGiu9ehjumU2cnXHu31D+R/yigzaFEfJbVMBIShaJ/Y+OSrpcf
         mYHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491539; x=1797096339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tG/rNVqNUIDbJXpj7K5Kj3HT4RZq7GGQ4IYw9D+6f3k=;
        b=2Hk64qcmRPvH3atQ4FGxDnaNmasMcUKiYhQ0MLs016wLsK5CI7uvmCwVtzJ4IUvCyk
         XhzEaBGfnEom9yDZ0G7klHe5XnhTq5kncNc8wk+hIECUia7uarV5vmnXPs+I2FMTIaaw
         KpeReAvjy5T1Wp6IDxjN2/rzoyYz2pr+Ii55658p8tXh4t6meNXyj0yjzLi7Ugabhi1J
         Etgc7qejMU+YsVNZPAASkdrT7XGoU1rI2dvqX3VHSsjLMpl1if1uMcg6OSoxEPgaeihV
         OIwl11WOKliWMHxEbRm716FV8CRudv3s3I+Mb0boFKkqygZHW7w4ATLqRuAbzLYLQFc/
         lkAw==
X-Forwarded-Encrypted: i=1;
 AL+hErFmZnZ6kK2erlFv3ika2KkmfSRCmrmXvgOz3dNbz6WVNL99dIsf0baIembmnEB1c+KsH55OzQjC@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFD1xn+Kr2DXsLzsEbwG+MtEK32uV55DIHgNfhck7KZPw+G8wN+
	HDcFgdb4bN92FtNmbq5rEg87LTl/bY2SAuc6LhNDvNdGjXR8yi1KzpXf
X-Gm-Gg: AZFdTZe7bumuAqf3B/VIkfg0YyLs+7a6DZUHnW7lo/TbOsbl74QT+Eq5resy9BBA/pH
	uUzIczbs8w/rM24se1BODfzFlMbUdffSWXE3tuMxZC5IlmQXGnAiQDwRwJWjJmv4zklkKjiCIx9
	/wK8d+hkRWLLYPSiU2doYviflKjTlkiDGcNAuCajYU+I4/y9YlSSnWP7d9l4TUKCkQj5B48M2du
	UR/FIqpT5FMMRPqXrSZ6ZLNXSTSHG1sqbilce2mUN90gFaLWXRrFwmvGVMWXhAomqKRyH1Waqpf
	7vytGI44qaMYG91mHUz6250fQdThUt25kz3SOg8VJoKLbkNAuRti6VHdMjXrRdK0tbbNiiRGQpr
	Wi4E3PAGkzvtFssRVbqnuwIyErjKcGNm/2EtbHQ1OLpWxhGvhsmthv27ftg+8vZg3ziAb3C4OIn
	yPm42sI/mlutfkJSw5CvZ+oiV8pcl2/sfZo3KAcZDxcmxFgm3m6F9489OEEZ1fGCDPsBqa4/AgS
	KZvXuzGLd6McGTEJiDjeshCMuFGia583WmL5XGD9IWZrLmko1NnvcXvjZiy9bowzD0BltN3Heuf
	jY5DeHWfcv7i2p8N6NaBIzp1iy3xi6025/MbU98W8OtJEB2HyU81f+tO7Gw=
X-Received: by 2002:a05:7300:4628:b0:385:e4d9:e0e7 with SMTP id
 5a478bee46e88-38751fbefd9mr6230075eec.5.1796491538751;
        Sat, 05 Dec 2026 09:25:38 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521c102esm21700283eec.13.2026.12.05.09.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:25:38 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH] drm/nouveau/dispnv50: skip vblank and timestamp constants
 when dotclock is 0
Date: Sat,  5 Dec 2026 14:25:32 -0300
Message-ID: <20261205172532.6461-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: UFM6LADQQGGKFZCOWP7EFWD4DX5WF5UP
X-Message-ID-Hash: UFM6LADQQGGKFZCOWP7EFWD4DX5WF5UP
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/UFM6LADQQGGKFZCOWP7EFWD4DX5WF5UP/>
Archived-At: 
 <https://lore.freedesktop.org/20261205172532.6461-1-muniquefeitoz4@gmail.com/>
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

During probe, nv50_display_read_hw_or_state() marks firmware-inherited
active heads as active and enabled without populating mode timings,
leaving adjusted_mode.crtc_clock at 0 until the first modeset.

If a non-modeset atomic commit such as drm_mode_gamma_set_ioctl() from
plymouthd runs before the first modeset, nv50_disp_atomic_commit_tail()
calls drm_atomic_helper_calc_timestamping_constants() and vblank helpers
with crtc_clock == 0, triggering:

  [drm] *ERROR* crtc 62: Can't calculate constants, dotclock = 0!
  WARNING: drivers/gpu/drm/drm_vblank.c:756

Guard drm_calc_timestamping_constants() and the symmetric vblank
on/get/accurate_count/put calls in nv50_disp_atomic_commit_tail() on
adjusted_mode.crtc_clock != 0.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/disp.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index e91130f93db670..9d73a31ba21a44 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
@@ -2187,7 +2187,11 @@ nv50_disp_atomic_commit_tail(struct drm_atomic_commit *state)
 	drm_atomic_helper_wait_for_dependencies(state);
 	drm_dp_mst_atomic_wait_for_dependencies(state);
 	drm_atomic_helper_update_legacy_modeset_state(dev, state);
-	drm_atomic_helper_calc_timestamping_constants(state);
+	for_each_new_crtc_in_state(state, crtc, new_crtc_state, i) {
+		if (new_crtc_state->enable && new_crtc_state->adjusted_mode.crtc_clock)
+			drm_calc_timestamping_constants(crtc,
+							&new_crtc_state->adjusted_mode);
+	}
 
 	if (atom->lock_core)
 		mutex_lock(&disp->mutex);
@@ -2290,10 +2294,11 @@ nv50_disp_atomic_commit_tail(struct drm_atomic_commit *state)
 
 		if (new_crtc_state->active) {
 			if (!old_crtc_state->active) {
-				drm_crtc_vblank_on(crtc);
+				if (new_crtc_state->adjusted_mode.crtc_clock)
+					drm_crtc_vblank_on(crtc);
 				pm_runtime_get_noresume(dev->dev);
 			}
-			if (new_crtc_state->event)
+			if (new_crtc_state->event && new_crtc_state->adjusted_mode.crtc_clock)
 				drm_crtc_vblank_get(crtc);
 		}
 	}
@@ -2388,14 +2393,14 @@ nv50_disp_atomic_commit_tail(struct drm_atomic_commit *state)
 		if (new_crtc_state->event) {
 			unsigned long flags;
 			/* Get correct count/ts if racing with vblank irq */
-			if (new_crtc_state->active)
+			if (new_crtc_state->active && new_crtc_state->adjusted_mode.crtc_clock)
 				drm_crtc_accurate_vblank_count(crtc);
 			spin_lock_irqsave(&crtc->dev->event_lock, flags);
 			drm_crtc_send_vblank_event(crtc, new_crtc_state->event);
 			spin_unlock_irqrestore(&crtc->dev->event_lock, flags);
 
 			new_crtc_state->event = NULL;
-			if (new_crtc_state->active)
+			if (new_crtc_state->active && new_crtc_state->adjusted_mode.crtc_clock)
 				drm_crtc_vblank_put(crtc);
 		}
 	}
-- 
2.56.1

