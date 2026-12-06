Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4C4606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 14:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnVMqenD
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E5FD610EE10;
	Sun,  6 Dec 2026 14:38:29 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 8BC4740576;
	Sun, 06 Dec 2026 14:38:15 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796567895;
 b=JlQuUj/36JdiPQFYno02tK3EoyswM5lQWbQ5ifo/+I9sTxK3MT78yNIYp1cTxkVhezEZF
 FFL+xVw59mbGHKTcGa6TYjyvYmIZoxwyX+ZeXPQ6yNRwukDNdi6gd3ri8A+qf0gj2srTHPr
 KaHUH/V1XpjN8K09EE2lX82T0T/ybNe3uORn28Pte1CifEwmp5N7lS4nvpG281EbsJ/cwR7
 sH3VyNTWlDl8TkeK10evsZTDn79xUZkV4xtAktxHybX6uh315V3wOqSd2DaUYivFyZj47XD
 0n5jmVLpiA9tfIQFNzY6ABvdtPxGQIGVZ2y9JawbIA73g5hkRh67hp5DNbkQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796567895; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=1ahvoh/yBIIAnxdxYWoPH0nsu+gUsmB8U/vfBA9iH4U=;
 b=OYArMnAcSUo3vPwH7kOOGQ2OyP/J0CPt8jVi/Z6DoVItvLhLL0PhYQANNSii9oqLy1Pej
 Z5oqq+ZzwE/IFuHgoD59RORlK/doBWZqSf6PCDR0Vg7EvBjIj9J9QtcT+wa39QewT70E7gx
 YW5FMSjuOz9x/lsSbdkPQtFSCjU74TRKwFpcr21XWzjlxxtGaErWpy37K9qgjdQ67YrNhVG
 LntM2fdu+pv9mgxpfUFBIiFb3WT5vDS9jtD1uRwl3HoEmJ1IoxfSTqOkyLVEhvyJNAsOJaR
 e2GiJgFKSoJwvpwCccDy0QboydkZ+a7hlmgeTTiyf47MLl9clU9hP+QUKFow==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id F2C29404A4
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 14:38:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id DE97210E3FD;
	Sun,  6 Dec 2026 14:38:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BC14044D41;
	Sun,  6 Dec 2026 14:38:05 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796567885;
	b=oyQZyIlWMCKmq5tDaZqu7MLDRZsIgAGhzJpo4nWDBZSXYTDbBkV/zROWTmhnPs3pOLvX
	 mXcyaX4dbS/rCIIwrh5kSopIMqah/V9zG5B5UaSl0Nl7xqUbz5ct3DitcPEyzPnf5mjAv
	 srXdrp0QqB3FJI4LEUyldAqZD7eNL3k6lm8l3gPbejHbHKRXAumvj6TF9gYpmT6t0uM4j
	 wLEq+ydmFh9jYvHSXrj1SFxz7QiKs9wVUcWusf17XuB1OJAyKmExLy0Ayyf9DgjW+atX6
	 jC5PeThGvg2lJvEIDqUD0ncN+I7aEXKYYq3n9IrO0FVa2Zl9+SVwgmYmB3J7ebQjKig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796567885;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1ahvoh/yBIIAnxdxYWoPH0nsu+gUsmB8U/vfBA9iH4U=;
	b=dvCjyiI9Ny/7WM5dtmRUfSWI+qg5cPhzW+VVgd+USFUFrAOcjAqME3PMDyyyiEb9Wom7
	 Iwo79JarpkHtIcjJFhK6xZC2Dj5Y9t03tNG5r/uYi6+RqeBOTgZP0LXlID33oPR2Vky5e
	 5CN+CRmiyFxcTtrEEQTc7J4w57ggoU6zFFyzmLWFI7b0clcW1lQcW52h2zJ1UxGBYrC7s
	 ynaUieucv/lJXcZDksnadu7JCEvdpzJnM64oijslmyeUhE0kee5H6PZ5llHagu3ha3e8F
	 C5cw8ThwQozu/DmoIo81x7whvSC2Al7GM8+unHFfLcTB166Zu+wS6l1GbJ47FQ/FsSA==
ARC-Authentication-Results: i=1; smtp.kernel.org;
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest
 SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DCF4D1F00A18;
	Sun,  6 Dec 2026 14:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796567885;
	bh=1ahvoh/yBIIAnxdxYWoPH0nsu+gUsmB8U/vfBA9iH4U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PnVMqenDp24BAwHOtajj+OCvZkAHI90IGcKMl5vrbA0jiVz7rk8bs5hhnsRvBYIiD
	 DQiuyHm3SE1EVK9jjeECZyw50+ldU/2I5tW1KXQkLGpfRbTism4PxlQ5kT4ys+j5R7
	 ZzRI39u+t7Y7SbuLB2baaiI6smFX7WPa+BkubidG84Kv7gSWusrTqNtjnfUUtqgKVw
	 pqK7Q0i2KP15LvtiGgPwhb+lLGonxRDtwBYz3p/oY/M9QDydpHOMGgSEZoEBrjYFNh
	 znzavXnCUW31jAdcCox10RyR1X2Fe7BkuaLvC0LiIjOtqb0cARz1gb/y6p9zmQK87i
	 B9R7CDK4zbNCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6CFB5507BE;
	Sun,  6 Dec 2026 14:38:03 +0000 (UTC)
From: Jakub Ludera via B4 Relay <devnull+jakub_ludera.tuta.io@kernel.org>
Date: Sun, 06 Dec 2026 04:30:04 +0100
Subject: [PATCH v2 3/3] drm/nouveau/hwmon: hide pwm1_enable and make pwm1
 read-only when PMU controls fan
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-fix-gp100-hwmon-pwm-v2-3-701cd99b3585@tuta.io>
References: <20261206-fix-gp100-hwmon-pwm-v2-0-701cd99b3585@tuta.io>
In-Reply-To: <20261206-fix-gp100-hwmon-pwm-v2-0-701cd99b3585@tuta.io>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796527802; l=2590;
 i=jakub_ludera@tuta.io; s=20261205; h=from:subject:message-id;
 bh=stK9i2961opbZ+T0u8LFR7oMhGaCpmBFzzqjIrd1+gc=;
 b=Q2D1IydpGMp8dIEz7PiT7ZZ8WsI/sJDlrTXksXA1t9TE3Pe6wW1/vYNCopD7AecNH5iTa78BN
 Ny6c0fsCPMgDbiDMHXLNL9UUlsA1ygjyqKPXoBG+7Qo72GBMGi5XJ9A
X-Developer-Key: i=jakub_ludera@tuta.io; a=ed25519;
 pk=PUqucmFLe292OYjR65M4jI5TnRJKljObf0+4MHb+N7c=
X-Endpoint-Received: by B4 Relay for jakub_ludera@tuta.io/20261205 with
 auth_id=1760
X-Original-From: Jakub Ludera <jakub_ludera@tuta.io>
Content-Transfer-Encoding: 7bit
Message-ID-Hash: LDVFGMCNRLRRK7FEQQII5HXLVTK4QTAL
X-Message-ID-Hash: LDVFGMCNRLRRK7FEQQII5HXLVTK4QTAL
X-MailFrom: devnull+jakub_ludera.tuta.io@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Jakub Ludera <jakub_ludera@tuta.io>
X-Mailman-Version: 3.3.10
Precedence: list
Reply-To: jakub_ludera@tuta.io
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/LDVFGMCNRLRRK7FEQQII5HXLVTK4QTAL/>
Archived-At: 
 <https://lore.freedesktop.org/20261206-fix-gp100-hwmon-pwm-v2-3-701cd99b3585@tuta.io/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jakub Ludera <jakub_ludera@tuta.io>

When fan management is controlled by the GPU's VBIOS/PREOS PMU
firmware, nvkm_pmu_fan_controlled() returns true and
nvkm_therm_fan_mode() rejects software transitions to manual or
automatic fan control with -EINVAL.

Fall back to NVKM_THERM_CTRL_NONE (0) in nvkm_therm_oneinit() when
NVKM_THERM_CTRL_AUTO fails so therm->mode does not remain at its
uninitialized -1 value, and check nvkm_pmu_fan_controlled() in
nouveau_pwm_is_visible() to hide pwm1_enable and expose pwm1 as
read-only (0444) on PMU-controlled GPUs while preserving manual fan
control on legacy GPUs without an internal thermal sensor.

Signed-off-by: Jakub Ludera <jakub_ludera@tuta.io>
---
 drivers/gpu/drm/nouveau/nouveau_hwmon.c          | 7 ++++++-
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/base.c | 3 ++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_hwmon.c b/drivers/gpu/drm/nouveau/nouveau_hwmon.c
index 726397ab035d..549b3c3d80b0 100644
--- a/drivers/gpu/drm/nouveau/nouveau_hwmon.c
+++ b/drivers/gpu/drm/nouveau/nouveau_hwmon.c
@@ -33,6 +33,7 @@
 #include "nouveau_hwmon.h"
 
 #include <nvkm/subdev/iccsense.h>
+#include <nvkm/subdev/pmu.h>
 #include <nvkm/subdev/volt.h>
 
 #if defined(CONFIG_HWMON) || (defined(MODULE) && defined(CONFIG_HWMON_MODULE))
@@ -297,15 +298,19 @@ nouveau_pwm_is_visible(const void *data, u32 attr, int channel)
 {
 	struct nouveau_drm *drm = nouveau_drm((struct drm_device *)data);
 	struct nvkm_therm *therm = nvxx_therm(drm);
+	bool pmu_fan;
 
 	if (!therm || !therm->attr_get || !therm->fan_get ||
 	    therm->fan_get(therm) < 0)
 		return 0;
 
+	pmu_fan = nvkm_pmu_fan_controlled(therm->subdev.device);
+
 	switch (attr) {
 	case hwmon_pwm_enable:
+		return pmu_fan ? 0 : 0644;
 	case hwmon_pwm_input:
-		return 0644;
+		return pmu_fan ? 0444 : 0644;
 	default:
 		return 0;
 	}
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/base.c b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/base.c
index 224222914f1c..6b3fd1644665 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/base.c
@@ -366,7 +366,8 @@ nvkm_therm_oneinit(struct nvkm_subdev *subdev)
 	nvkm_therm_sensor_ctor(therm);
 	nvkm_therm_ic_ctor(therm);
 	nvkm_therm_fan_ctor(therm);
-	nvkm_therm_fan_mode(therm, NVKM_THERM_CTRL_AUTO);
+	if (nvkm_therm_fan_mode(therm, NVKM_THERM_CTRL_AUTO))
+		nvkm_therm_fan_mode(therm, NVKM_THERM_CTRL_NONE);
 	nvkm_therm_sensor_preinit(therm);
 	nvkm_therm_clkgate_oneinit(therm);
 	return 0;

-- 
2.56.1


