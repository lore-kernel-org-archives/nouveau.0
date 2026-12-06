Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126F4606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 11:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8X0Pp50
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id F091F10EC20;
	Sun,  6 Dec 2026 11:25:07 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id D8A20404E8;
	Sun, 06 Dec 2026 11:25:02 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796556302;
 b=QaGEhguTlQsIzZ5+/HwD2rQAUl4whPUc4MDuNCmd52hWTZ/V4ta7J8fsL8QTFSfI7msEk
 wwCemhRF2ZEbQgPbzYPHfZHUme+tP1OYjkIX4gmqGmzhzlFqhb8QA02CWldnBwuZgbf00Ul
 NYOaefeemYk6rseqtgRg/d24ITrI4/I3/E6Y8oRM/j03c/BguhzwxFpS5npugNS3o5WUibG
 b3/XSQfPkr+Zkyql7vvJCxyQyeBeCkusIzcyZZT/AobQiq0Ayn1jUmgZx6Np8IqtJ9A9r6v
 o+iq5BymVZOYb86HMEHBDsC7g8Wztsbb7yoAPhqamZMLhrEnJl3NuqrfY2tg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796556302; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=qUbhRECLm5AZ6sv5AjUwrsmmI9bcKuWs4NFnD39Yacw=;
 b=Jup5jt21ventgvx/CeuJWhR36hh//qsm1QlbHEv9tWAXFcetWhP3Jcp6FrdIImv+Ybf/o
 wu07285wEWpdA+9TbmgcrZANUsyQh+tL2QMdo9M3SsBEa3GA8ueXG37Y8DSRpQNVt4/5eI9
 XAT8UvbwY/oCwpetHOwqiPHfKbEoXoW24EWN2laPLKlobTsyltneWOry7UOv8rROItWG6DS
 sij9TWboULsYmCQvA5lTnQy3H2X4impJGp8QatYZf+tp/qPHSCSycaP6Y1Q6xYFheQlosTz
 +9fpxX9cXEfN31rqBqlGXPqd1JmkyFtU5BiCz1E+aWLJH30674ySxRlJ7Auw==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 1CB284044C
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 11:24:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 079B510E95A;
	Sun,  6 Dec 2026 11:24:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B4E7940B08;
	Sun,  6 Dec 2026 11:24:53 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796556293;
	b=Yyps7MiLpz12EyeVcqk/BEAX9r0jq34s2unFZlNA5eWku36GB4c2qVC5kVqN1CvQmkR4
	 GW5SuWnke+1bJT5havqdSgawP5tsIF9tR+2GOYMrUxM1HKMXfo9i0Xh4ZJX0Lyzizfs+X
	 aXUg1LqGqEWEWJsoNrUJjT93x/fY3Va6xnaplJAYGQXz7JDYGqoj+fTZv4skpCqkp+K2U
	 5YHKfCOADfD84PWUkdCZvhUJP39ebRAappenvscrbRUbyerwMXemp7c0XqtMhAKdzJY8O
	 DrUGT8kwjD4CFk5z93NVeqbYeUKWN+FQWlB8hrdwU7lVImD2av+kzxMlWBYD9hv95Iw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796556293;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qUbhRECLm5AZ6sv5AjUwrsmmI9bcKuWs4NFnD39Yacw=;
	b=RRkoPEFRdVKfYX3iNpea9IsR/CvpCWYJYUD4DTQ1wnXYcnpDPmexBipCF9F3qxToEKEv
	 ZsFkOCj9AeXj1dRD96eElIuvxW/eyF1y6twVfyoVtZQaL0MZyDsDF8maKI/D46wqGbW0z
	 yUX2sBYrwZfGBP7RNVaYqEH5/t9KGp/GGcWmsXP9AcquoLxdTkC0DTfaCxGEqPMVT8y/S
	 a1L7dWbFqkrtRJ9ZJNNKuuFO5kZzDoMysdClnU2TxONUuNpXZ6sA15SiQ/V4D4PDFEDfD
	 Gz1nZRZQvWabKG/8FlQBYK7JwSM4C02rGWBfkQGlhqxf2rAe+N74+mqvtVk5CsY9tGQ==
ARC-Authentication-Results: i=1; smtp.kernel.org;
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest
 SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E210E1F00A07;
	Sun,  6 Dec 2026 11:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796556293;
	bh=qUbhRECLm5AZ6sv5AjUwrsmmI9bcKuWs4NFnD39Yacw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L8X0Pp50dpo19meLFxRtp/Fni++exD/x4C9gq+iBH0HDphkf6KPxwpgFsT0QcZMhc
	 91qaoaJgz53qLAsowWZ6skU+iRDuKBSz6Odjjt4i47i1vZxLPoRwPlJ1Fup1QplIwT
	 Tc/9pKeUWdJTKlgKw84M2Tv8GdjJ4LGu7kufAVz/M3315IeeJ6oDpFZ4DcbCe/g6d9
	 /vEmkmLo038ZTh/hJyKmV6MsxbxTHVWKf32/WpaASMzl2oSKxes+D0y1+ZhTJ13snv
	 nEmmMEbT8L4bhvxiHndK3idoVEObeawcM1S3MGTBknefnLSYgEtLk336X62Bt5ei2D
	 kbARw/iDWk5bw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6EDC55074C;
	Sun,  6 Dec 2026 11:24:52 +0000 (UTC)
From: Jakub Ludera via B4 Relay <devnull+jakub_ludera.tuta.io@kernel.org>
Date: Sun, 06 Dec 2026 01:16:44 +0100
Subject: [PATCH 1/2] drm/nouveau/therm/gp100: wire up fan PWM and
 tachometer callbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-fix-gp100-hwmon-pwm-v1-1-62f07d557329@tuta.io>
References: <20261206-fix-gp100-hwmon-pwm-v1-0-62f07d557329@tuta.io>
In-Reply-To: <20261206-fix-gp100-hwmon-pwm-v1-0-62f07d557329@tuta.io>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796516212; l=3513;
 i=jakub_ludera@tuta.io; s=20261205; h=from:subject:message-id;
 bh=0PRPeWwdD2tmmE46Kde0sgdxdAptcMkTmlD8dLzlIYc=;
 b=cR3Rh+Lcrb9hE9Q17PDtwiYl/Zva4sw1190ZCZhn6twx5duxTXWtlCf+8knbjg2Sacr7SvTEh
 rq0QDkVhLIzDpdnPXv0hLVTJkP8m+hp5eIaRY9DjFIKBL2x0oc8mmyI
X-Developer-Key: i=jakub_ludera@tuta.io; a=ed25519;
 pk=PUqucmFLe292OYjR65M4jI5TnRJKljObf0+4MHb+N7c=
X-Endpoint-Received: by B4 Relay for jakub_ludera@tuta.io/20261205 with
 auth_id=1760
X-Original-From: Jakub Ludera <jakub_ludera@tuta.io>
Content-Transfer-Encoding: 7bit
Message-ID-Hash: X6DR3T2MA3QPOK25OJ57ATOZLKE42K5P
X-Message-ID-Hash: X6DR3T2MA3QPOK25OJ57ATOZLKE42K5P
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/X6DR3T2MA3QPOK25OJ57ATOZLKE42K5P/>
Archived-At: 
 <https://lore.freedesktop.org/20261206-fix-gp100-hwmon-pwm-v1-1-62f07d557329@tuta.io/>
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

gp100_therm currently omits the PWM and fan tachometer callbacks,
causing nvkm_therm_fan_ctor() to fail creating a PWM fan instance and
fall back to the dummy fannil implementation (reporting a hardcoded
100% duty cycle).

Pascal uses the same 0x10eb10/0x10eb14/0x10eb20/0x10eb24 PWM register
interface and GPIO tachometer sensing as GM107. Export the gm107 PWM
callbacks in priv.h and wire them up alongside gt215_therm_fan_sense
in gp100_therm so hwmon can read the actual hardware fan PWM duty
cycle and RPM.

Signed-off-by: Jakub Ludera <jakub_ludera@tuta.io>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/gm107.c | 8 ++++----
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c | 5 +++++
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/priv.h  | 5 +++++
 3 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gm107.c b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gm107.c
index c845fd392f58..080f88fe569d 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gm107.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gm107.c
@@ -23,14 +23,14 @@
  */
 #include "priv.h"
 
-static int
+int
 gm107_fan_pwm_ctrl(struct nvkm_therm *therm, int line, bool enable)
 {
 	/* nothing to do, it seems hardwired */
 	return 0;
 }
 
-static int
+int
 gm107_fan_pwm_get(struct nvkm_therm *therm, int line, u32 *divs, u32 *duty)
 {
 	struct nvkm_device *device = therm->subdev.device;
@@ -39,7 +39,7 @@ gm107_fan_pwm_get(struct nvkm_therm *therm, int line, u32 *divs, u32 *duty)
 	return 0;
 }
 
-static int
+int
 gm107_fan_pwm_set(struct nvkm_therm *therm, int line, u32 divs, u32 duty)
 {
 	struct nvkm_device *device = therm->subdev.device;
@@ -48,7 +48,7 @@ gm107_fan_pwm_set(struct nvkm_therm *therm, int line, u32 divs, u32 duty)
 	return 0;
 }
 
-static int
+int
 gm107_fan_pwm_clock(struct nvkm_therm *therm, int line)
 {
 	return therm->subdev.device->crystal * 1000;
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c
index 5392833d3614..f0d37fd4ff1c 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c
@@ -46,7 +46,12 @@ gp100_temp_get(struct nvkm_therm *therm)
 
 static const struct nvkm_therm_func
 gp100_therm = {
+	.pwm_ctrl = gm107_fan_pwm_ctrl,
+	.pwm_get = gm107_fan_pwm_get,
+	.pwm_set = gm107_fan_pwm_set,
+	.pwm_clock = gm107_fan_pwm_clock,
 	.temp_get = gp100_temp_get,
+	.fan_sense = gt215_therm_fan_sense,
 	.program_alarms = nvkm_therm_program_alarms_polling,
 };
 
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/priv.h b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/priv.h
index 54e960589411..d573aa74f71b 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/priv.h
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/priv.h
@@ -131,6 +131,11 @@ void gk104_therm_init(struct nvkm_therm *);
 void gk104_clkgate_enable(struct nvkm_therm *);
 void gk104_clkgate_fini(struct nvkm_therm *, bool);
 
+int gm107_fan_pwm_ctrl(struct nvkm_therm *, int, bool);
+int gm107_fan_pwm_get(struct nvkm_therm *, int, u32 *, u32 *);
+int gm107_fan_pwm_set(struct nvkm_therm *, int, u32, u32);
+int gm107_fan_pwm_clock(struct nvkm_therm *, int);
+
 int nvkm_fanpwm_create(struct nvkm_therm *, struct dcb_gpio_func *);
 int nvkm_fantog_create(struct nvkm_therm *, struct dcb_gpio_func *);
 int nvkm_fannil_create(struct nvkm_therm *);

-- 
2.56.1


