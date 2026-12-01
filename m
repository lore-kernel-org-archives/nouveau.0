Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D97A6606A690
	for <nouveau@archiver.kernel.org>; Tue,  1 Dec 2026 19:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NZW+pRv8
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C6CA110FC5C;
	Tue,  1 Dec 2026 19:42:44 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id B014840490;
	Tue, 01 Dec 2026 19:42:39 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796154159;
 b=bBEbY37qjognaeUq4TUw7T1ALCE/hJAReo5IHnRa62Z8maTXQjqy9udv2vtnuYTb6ugV5
 pi+UzIW1Gzocolusq+PoQ0v3WmZpHXmrv0pjjAeDqFGznpKuVQoRlUwdNE95yYe9JpXvybm
 /GdkhR5ZM+HRW5Hd9zOn/KJWo0M0ur1HuCqlr4nV/yvIS3CvxnEfJlpGsrNEoTbpzT724VX
 GLZ0XQdWqibXaD57keOGU3czlRO+t0JuI81eRo5xD2bJYdi9Xr3uDsDWCOxjChHLyb9saQ9
 pdBk4D1zUpqeq50p1VwMLioHJHO4OxlImEz0G3q9aFuNP81xGx2R8PX/cmtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796154159; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=Qf6i0cZqfwrP13Rm/xTkMwnOAiCqhXtxKnE9Ph3h52M=;
 b=DsOAChaa9RF+IXTnDJRA2vqzHUO0MxM3j3jmQfmNlpJvH6KHzANe6BtIuYH6l3NJ5KxXd
 gH1QGah10ug9Nhwn29DuAVe3j5HGcH0VHNoTIRVln2WJ3Z+E2Fb3iMqaDjHwf9IhGT6m6Zd
 vo8M7ryxOAb6GieyaIsS9hgihBj8MRdEBBNAsIMWvdMsl7GdQaw2RIkDpSXWQm9TwIq4E38
 S+GsOXqRdQEhiHm1+LqewFYEmozPsM75xBlGS/V6qhb8PikAyDqGRCZnc8aH8eA3/g7I/cB
 5qt7V5z8+zO1TmIrzj+Ybe5PKSGHpAijx253S152Eg2hoe9u/i7KDOSLUzMg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 89A4E40397
	for <nouveau@lists.freedesktop.org>; Tue, 01 Dec 2026 19:42:36 +0000 (UTC)
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com
 [209.85.217.52])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 7667210EA17
	for <nouveau@lists.freedesktop.org>; Tue,  1 Dec 2026 19:42:31 +0000 (UTC)
Received: by mail-vs1-f52.google.com with SMTP id
 ada2fe7eead31-7777fa8f1ccso4763462137.3
        for <nouveau@lists.freedesktop.org>;
 Tue, 01 Dec 2026 11:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154150; x=1796758950;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qf6i0cZqfwrP13Rm/xTkMwnOAiCqhXtxKnE9Ph3h52M=;
        b=NZW+pRv82aA2ZBnYltqbMf0qb5UIjRjVHbajGUzd7bFzbQhYXeux1krGdwk5orwmcs
         Td9qgeHYaKg5mIKvtbWWKAE559T1KxrPHeaZ1cG0notZnl5gP5hXvUpGkRsjHuH9Q2Q9
         JJdl56mjkzYyM9USAMJOpaDbBYv0HaNwSEL4FyjIrCYqPCOjvzWVmlX66jrU5VZiXZwQ
         p7lJ3jklqwzZPVyCvwEF8Sna0epaN6V3JFOhBcs063pKvI3Tta2Wr5RKWmUaI0Qv2Bbb
         Y+bW1CRIlu8wf31p+4wg6kC0GoIeR4wysWFmhwF5vJBNzj878iv/t5NMcbzIFlEAuElo
         xakg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154150; x=1796758950;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qf6i0cZqfwrP13Rm/xTkMwnOAiCqhXtxKnE9Ph3h52M=;
        b=HxH/cUNOrsFUg9X8cWxHX2+7aH//ISxNw2MIYYERLtcxsgQQyHpLkMXXwUmLQgCERI
         rOY72HdRQ3fHDRh40j+7oJiGwveHvpk3vrlCriO39+bVp/AobyvFEr9600nEgZMmlCBb
         y/R170SMA2/X30DmfaInLEnWDVzFZPEqdtGBO0nMFOuc50v1kpYbixsKJV0YOsB8n1z2
         x4C/Dxt6+pijd0Vkjwa3yqJE14VD/RTl2Xvur/qKQgOMiWxR9rwExSlDH6dXqq3mCERj
         LYivJtv6R9XlsJkOC4ysUSaYs1FXShj155eqnA1YtHTe7TAbWilq7RojCJAxzNiN8+R8
         S7tw==
X-Gm-Message-State: APuU4Z/VqJaqUgFTh7eZ68cnOIMrAXO7EgNLlmWcSFPmTEV+LEPgRX6X
	AgrNqgXXcSQzVxBzSnyvgDbwsj8F4B5yMAuciKRd5KexrGpOfOLQ7lKO
X-Gm-Gg: AZFdTZe0wL+PaW+6JUPAKshCcwLEssM3yB3YrqOD+2A2X4LPT6jUd9hhTgsyQJLsBFA
	GTftHArfmLioaQclHD57qSAQlB+0aE677xN2B/Kk+ar0p7brwmR5V5JYddoHbJ9L7YSTUei0mBB
	RrXhv4n1FaWHEj7lN97M1nsIAckMF4pDsgghA1k/Le6t1jaPU0Uxr8fxcgPo4xS7f3di9ICreYI
	6doFlTnXrraZb7nibD8ocSBZjuLnEtVZQvJYbjCNlufbsDqltStwofhzGfS2+Jfrby83aLerCK6
	VtfR+pGhu4R+H2GCUIXA+GpgEP6DDnf+qCOSViccBVLOpDtwfIX9Y8q4VqGzme9b7soxi9M4SKa
	kW7hvJlZEU/fGlI/q5+KiFDdk5S5wUxBWHPeYpvFvxl7qOxImART+dskZjKtv/5AbjmTSnzX2qQ
	NUl3mj5dtRhtt1Ook7zrDT4Uv6gqmDxxA6+QXQZAvojYpxQ3Wny1k6Imiv+FwAaINHkqnMoqH+v
	6ew9f2f8z0FedaY6ZEHDcTskpMv6oC/AGyxq75Xz/aFhMiVJytK3qy3FbUoFdYjSQz1PIIk/4mr
	NN4trIUf/SXc8xGW8TUOYBPdsGCkzPXzAgidLm3XhGxv2d70gmCHdPo/Rvk=
X-Received: by 2002:a05:6102:4b06:b0:7d2:8dd0:301 with SMTP id
 ada2fe7eead31-7d7395cf0e3mr25746857137.29.1796154149975;
        Tue, 01 Dec 2026 11:42:29 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 ada2fe7eead31-7d6e81cee49sm40432237137.8.2026.12.01.11.42.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:42:29 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH] drm/nouveau/dispnv50: use exponential backoff when polling
 display notifiers
Date: Tue,  1 Dec 2026 16:42:23 -0300
Message-ID: <20261201194223.3802-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: OYZBPSPEY4FJBDPCVQCW67MRJ7SRM2N7
X-Message-ID-Hash: OYZBPSPEY4FJBDPCVQCW67MRJ7SRM2N7
X-MailFrom: muniquefeitoz4@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Munique Feitoza <muniquefeitoz4@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/OYZBPSPEY4FJBDPCVQCW67MRJ7SRM2N7/>
Archived-At: 
 <https://lore.freedesktop.org/20261201194223.3802-1-muniquefeitoz4@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The dispnv50 notifier wait helpers (base507c_ntfy_wait_begun(),
core507d_ntfy_wait_done(), corec37d_ntfy_wait_done(),
ovly827e_ntfy_wait_begun(), and the core507d/core907d caps_init waits)
poll in a nvif_msec(..., 2000ULL, ...) loop using a fixed
usleep_range(1, 2).

Because display flip/update notifiers can take milliseconds (up to a full
vblank interval), waking every 1-2 us causes excessive hrtimer churn,
context switches, and repeated nvif_device_time() -> nvkm_udevice_mthd()
-> nv04_timer_read() PCIe MMIO reads on pre-Volta GPUs.

Introduce nv50_disp_ntfy_wait() in disp.h using exponential backoff
starting at 10 us and doubling up to 500 us. The fast path (notifier
already signaled on the first check) remains unchanged with zero sleeps.

Measured on an AMD Ryzen 5 5500 + NVIDIA GeForce GT 730 (GF108) running
v7.4.0-rc1 with clocksource=tsc during 10s of 'vblank_mode=0 glmark2'
(perf record -F 999 -a -g; perf stat -e cycles,context-switches,timer:hrtimer_start):

  Metric                         Before          After
  nv50_disp_atomic_commit_tail   35.02%          1.50%
  base507c_ntfy_wait_begun       31.62%          0.66%
  nvkm_udevice_mthd               2.46%          0.04%
  Total CPU cycles (10s)         27,233,642,404  13,252,205,119 (-51.3%)
  context-switches (10s)         895,686         138,650        (-84.5%)
  timer:hrtimer_start (10s)      504,206         129,581        (-74.3%)

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/base507c.c |  7 ++-----
 drivers/gpu/drm/nouveau/dispnv50/core507d.c | 16 +++++-----------
 drivers/gpu/drm/nouveau/dispnv50/core907d.c |  9 +++------
 drivers/gpu/drm/nouveau/dispnv50/corec37d.c |  7 ++-----
 drivers/gpu/drm/nouveau/dispnv50/disp.h     | 19 +++++++++++++++++++
 drivers/gpu/drm/nouveau/dispnv50/ovly827e.c |  7 ++-----
 6 files changed, 33 insertions(+), 32 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/base507c.c b/drivers/gpu/drm/nouveau/dispnv50/base507c.c
index 41b648ab3c5e57..2f7ac655db898d 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/base507c.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/base507c.c
@@ -147,11 +147,8 @@ int
 base507c_ntfy_wait_begun(struct nouveau_bo *bo, u32 offset,
 			 struct nvif_device *device)
 {
-	s64 time = nvif_msec(device, 2000ULL,
-		if (NVBO_TD32(bo, offset, NV_DISP_BASE_NOTIFIER_1, _0, STATUS, ==, BEGUN))
-			break;
-		usleep_range(1, 2);
-	);
+	s64 time = nv50_disp_ntfy_wait(device,
+		NVBO_TD32(bo, offset, NV_DISP_BASE_NOTIFIER_1, _0, STATUS, ==, BEGUN));
 	return time < 0 ? time : 0;
 }
 
diff --git a/drivers/gpu/drm/nouveau/dispnv50/core507d.c b/drivers/gpu/drm/nouveau/dispnv50/core507d.c
index 46c94548052259..afd6fb87eeb5cb 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/core507d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/core507d.c
@@ -62,11 +62,8 @@ int
 core507d_ntfy_wait_done(struct nouveau_bo *bo, u32 offset,
 			struct nvif_device *device)
 {
-	s64 time = nvif_msec(device, 2000ULL,
-		if (NVBO_TD32(bo, offset, NV_DISP_CORE_NOTIFIER_1, COMPLETION_0, DONE, ==, TRUE))
-			break;
-		usleep_range(1, 2);
-	);
+	s64 time = nv50_disp_ntfy_wait(device,
+		NVBO_TD32(bo, offset, NV_DISP_CORE_NOTIFIER_1, COMPLETION_0, DONE, ==, TRUE));
 	return time < 0 ? time : 0;
 }
 
@@ -115,12 +112,9 @@ core507d_caps_init(struct nouveau_drm *drm, struct nv50_disp *disp)
 	if (ret < 0)
 		return ret;
 
-	time = nvif_msec(core->chan.base.device, 2000ULL,
-			 if (NVBO_TD32(bo, NV50_DISP_CORE_NTFY,
-				       NV_DISP_CORE_NOTIFIER_1, CAPABILITIES_1, DONE, ==, TRUE))
-				 break;
-			 usleep_range(1, 2);
-			 );
+	time = nv50_disp_ntfy_wait(core->chan.base.device,
+		NVBO_TD32(bo, NV50_DISP_CORE_NTFY,
+			  NV_DISP_CORE_NOTIFIER_1, CAPABILITIES_1, DONE, ==, TRUE));
 	if (time < 0)
 		NV_ERROR(drm, "core caps notifier timeout\n");
 
diff --git a/drivers/gpu/drm/nouveau/dispnv50/core907d.c b/drivers/gpu/drm/nouveau/dispnv50/core907d.c
index 8564d4dffaff0a..ca5f9692ef9df6 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/core907d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/core907d.c
@@ -44,12 +44,9 @@ core907d_caps_init(struct nouveau_drm *drm, struct nv50_disp *disp)
 	if (ret < 0)
 		return ret;
 
-	time = nvif_msec(core->chan.base.device, 2000ULL,
-			 if (NVBO_TD32(bo, NV50_DISP_CORE_NTFY,
-				       NV907D_CORE_NOTIFIER_3, CAPABILITIES_4, DONE, ==, TRUE))
-				 break;
-			 usleep_range(1, 2);
-			 );
+	time = nv50_disp_ntfy_wait(core->chan.base.device,
+		NVBO_TD32(bo, NV50_DISP_CORE_NTFY,
+			  NV907D_CORE_NOTIFIER_3, CAPABILITIES_4, DONE, ==, TRUE));
 	if (time < 0)
 		NV_ERROR(drm, "core caps notifier timeout\n");
 
diff --git a/drivers/gpu/drm/nouveau/dispnv50/corec37d.c b/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
index 83eec2f091f02e..ccf3e441ee8dca 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
@@ -82,11 +82,8 @@ int
 corec37d_ntfy_wait_done(struct nouveau_bo *bo, u32 offset,
 			struct nvif_device *device)
 {
-	s64 time = nvif_msec(device, 2000ULL,
-		if (NVBO_TD32(bo, offset, NV_DISP_NOTIFIER, _0, STATUS, ==, FINISHED))
-			break;
-		usleep_range(1, 2);
-	);
+	s64 time = nv50_disp_ntfy_wait(device,
+		NVBO_TD32(bo, offset, NV_DISP_NOTIFIER, _0, STATUS, ==, FINISHED));
 	return time < 0 ? time : 0;
 }
 
diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.h b/drivers/gpu/drm/nouveau/dispnv50/disp.h
index 5d998f0319dcc2..b98e183d4e12a8 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/disp.h
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.h
@@ -1,8 +1,11 @@
 #ifndef __NV50_KMS_H__
 #define __NV50_KMS_H__
+#include <linux/delay.h>
+#include <linux/minmax.h>
 #include <linux/workqueue.h>
 #include <nvif/mem.h>
 #include <nvif/push.h>
+#include <nvif/timer.h>
 
 #include "nouveau_display.h"
 
@@ -105,4 +108,20 @@ extern const u64 disp50xx_modifiers[];
 extern const u64 disp90xx_modifiers[];
 extern const u64 wndwc57e_modifiers[];
 extern const u64 wndwca7e_modifiers[];
+
+/*
+ * Display notifiers (flip/update completion) can take up to a full frame
+ * (~16 ms) to signal. Back off the sleep interval exponentially instead of
+ * polling every 1-2 us, avoiding excessive hrtimer churn and PTIMER MMIO
+ * reads on pre-Volta GPUs.
+ */
+#define nv50_disp_ntfy_wait(device, cond) ({					\
+	unsigned long _delay_us = 10;						\
+	nvif_msec((device), 2000ULL,						\
+		if (cond)							\
+			break;							\
+		usleep_range(_delay_us, _delay_us * 2);				\
+		_delay_us = min(_delay_us * 2, 500UL);				\
+	);									\
+})
 #endif
diff --git a/drivers/gpu/drm/nouveau/dispnv50/ovly827e.c b/drivers/gpu/drm/nouveau/dispnv50/ovly827e.c
index a5ae22ed663d7d..06d6a74b0e3cbb 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/ovly827e.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/ovly827e.c
@@ -69,11 +69,8 @@ int
 ovly827e_ntfy_wait_begun(struct nouveau_bo *bo, u32 offset,
 			 struct nvif_device *device)
 {
-	s64 time = nvif_msec(device, 2000ULL,
-		if (NVBO_TD32(bo, offset, NV_DISP_NOTIFICATION_1, _3, STATUS, ==, BEGUN))
-			break;
-		usleep_range(1, 2);
-	);
+	s64 time = nv50_disp_ntfy_wait(device,
+		NVBO_TD32(bo, offset, NV_DISP_NOTIFICATION_1, _3, STATUS, ==, BEGUN));
 	return time < 0 ? time : 0;
 }
 
-- 
2.56.1

