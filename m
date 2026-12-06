Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B92606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 14:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+TD8BO/
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E094410EDB5;
	Sun,  6 Dec 2026 14:38:24 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 249724054E;
	Sun, 06 Dec 2026 14:38:15 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796567894;
 b=uuF3KzIc6C6chLCPRoXEPS2QpXMjie8Ty7Db3YwJZszPluw0eKstiZTwE8o9cR81etsVW
 AMQblgjq9DO9Wdi57Q4JiX++zRsr9GWVZHgvHEyxEK9YNYEDRA3dDtcIV7SBocklEpkg8wf
 6zq9jwnnFHJTgnydGwuJYytnhmiTsuuoFvehn1lQPWRECB+4L42S75EdcUSFuA1wq26jl9y
 0oeM+heEJJ1IfI1Kdu4RywXQjxTUaXE/sOppkkYwIKwplwNS8XQ5M8rim4QDiiG7Qohb4QH
 AMUn9QzG9kxFSoRB7zVCSWIQEFZLzUPGwLlXwQBd+WIJ9CdvOfFoDWRXx2nQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796567894; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=oZ9mdN0ySO7rZRIDypZnwn2iwVJ7MJ31B27rdyfHe3U=;
 b=SXcUKvLPuw9HslqfJ+qDqpYhhuNQO0h6W3UvU+J0tq6Cyd579x6kyhm3dqZfknRYWCLji
 qdDSpLifoIHkKuequBdM9EEJMYUAXBYQ8lYjwDlmxW0EBsHoXYPOyBih/bUAY6qtpw+JUuj
 nH+60i1/jBgqh5uqwia+aWCpObmRfnUNBOnaKFuBrMSjZ7jTts/Tu2ii03s3czRMxCjYoTT
 peu2O6WxmyRj5hzVsRkPU89VJo2awZapZN2QUHM0kB0B0FPYR1jfS2lamTsUvt8ipIQQgJp
 5ZiZxY2GpLIT6TWWXNUxBTP8bN0FOALQjqiBzfs7+ZWvXmkiiB5oQicDdZxQ==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id F087B4048C
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 14:38:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id DE5FA10E1FC;
	Sun,  6 Dec 2026 14:38:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8D78A44757;
	Sun,  6 Dec 2026 14:38:05 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796567885;
	b=NqRj9r5NNhjME1ERdK7eZyZTE00mwwqxpti66Cibo585wVgZn5m7YxOGOBHysWRkgrG8
	 7+MixrzHI+NU8TtbljglV6r8ATbqRERluZdFom+mETQMtnhXAGv1gtrhNZa2ibwtB2THy
	 JJzpZdL8Lr6cuOb6XKa1CXdesdM95DUTCQys4lrPplxdzgtUf07DRNslaQ6lIrzyfS1qn
	 TP4c++/Uad0zWN9JSW6kivD53nd1YnrU5SRQ+Xtw9Sk3HdSjaKNVFyPPzMOqA+KaWCjWX
	 IpkKLM8LNNjDQ5ZSrSpGaZYqgGYc3cYi2Z/0Dtbewi+B12fsZ+G3IsDoNyxXmULawmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796567885;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oZ9mdN0ySO7rZRIDypZnwn2iwVJ7MJ31B27rdyfHe3U=;
	b=vZczwEzXU0t2bjnePfkWnXz5h60/feDIrXhaAq5iK4uo/g8bRjQ/fnj5KU98GrXMJwqy
	 KfTa4fDGWNSruQpGC88oHiTYJsBaconU2XU3Z29EyPCHzHXX/+FQ+/DFHqyFy82Hwj8wl
	 vA07rifL8QO0MMyJrIlxj1H2np1SrP9rTOPizZQH07E2BtdZ6icSMKfUpOfeHMl/MZtdB
	 xnKOQkTx0/Wa9XCqNg4UqWkwjk/9uGgQHvufo4HHLMoht2G2RfosTspDmaIDgfRD1EHZz
	 +96tWAMOp43K9C5mW+tg54mK6o4RmwpL0oYrnGKhVOuaQJyX81p7pc1yB5VeklYgcrg==
ARC-Authentication-Results: i=1; smtp.kernel.org;
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest
 SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B50EC1F00A17;
	Sun,  6 Dec 2026 14:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796567885;
	bh=oZ9mdN0ySO7rZRIDypZnwn2iwVJ7MJ31B27rdyfHe3U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F+TD8BO/kQVFCABOp/H2LUkF7NpH0CeljI33CRdPd6VH66c7bri4Sbpwl3LWiSm60
	 a6yfuuou2qa/snwmId9seZN82KZxXKgpsDM9HdkwJwKmBPqHpn4AV5kJmcsvoV3oTP
	 AOVbIAAaYSvHtsgs7qYrKNl1beDGQJg1gK679KRmT0SOPc4goIJsQnVbQaQpAFbLft
	 M299B/ctVK5UPDp2JORTou2Mfwo1glBGPVRUtiLz2Iky6i0F69mtMpyLrwLA1AkwuR
	 xK/yncp+GFOyVh7tjLOGW0uO41t4WfAwqD+265HXlkIiJ7gW8AEJf9rT9O2JgVkCA2
	 itMMU7XgsP61A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 43C75507BA;
	Sun,  6 Dec 2026 14:38:03 +0000 (UTC)
From: Jakub Ludera via B4 Relay <devnull+jakub_ludera.tuta.io@kernel.org>
Date: Sun, 06 Dec 2026 04:30:03 +0100
Subject: [PATCH v2 2/3] drm/nouveau/therm/gp100: wire up fan PWM callbacks
 on Pascal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-fix-gp100-hwmon-pwm-v2-2-701cd99b3585@tuta.io>
References: <20261206-fix-gp100-hwmon-pwm-v2-0-701cd99b3585@tuta.io>
In-Reply-To: <20261206-fix-gp100-hwmon-pwm-v2-0-701cd99b3585@tuta.io>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796527802; l=3390;
 i=jakub_ludera@tuta.io; s=20261205; h=from:subject:message-id;
 bh=0Dflt2mK9dw2qhUkIuvxQBoJLebirEp3fr92cMKSwkY=;
 b=Ev6u92KVKdkEl9ytcgD4qQbR+da7hRtF4tJu47ssQBDg3jZApe+0SRxKhYJ8kWZ89YbQERgXn
 cxQ0R5GV4qFBrjZtbr8t3mwiXdDLBctZzknUfJzHY43NCS4Q7PyXbGo
X-Developer-Key: i=jakub_ludera@tuta.io; a=ed25519;
 pk=PUqucmFLe292OYjR65M4jI5TnRJKljObf0+4MHb+N7c=
X-Endpoint-Received: by B4 Relay for jakub_ludera@tuta.io/20261205 with
 auth_id=1760
X-Original-From: Jakub Ludera <jakub_ludera@tuta.io>
Content-Transfer-Encoding: 7bit
Message-ID-Hash: Z7CIJ52JYLKCX6W3ZP7FZV6HVPMAJ545
X-Message-ID-Hash: Z7CIJ52JYLKCX6W3ZP7FZV6HVPMAJ545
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/Z7CIJ52JYLKCX6W3ZP7FZV6HVPMAJ545/>
Archived-At: 
 <https://lore.freedesktop.org/20261206-fix-gp100-hwmon-pwm-v2-2-701cd99b3585@tuta.io/>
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
fall back to nvkm_fantog_create() (which initializes fan->percent to
100).

Pascal uses the same 0x10eb10/0x10eb14/0x10eb20/0x10eb24 PWM register
interface as GM107. Export the gm107 PWM callbacks in priv.h and wire
them up in gp100_therm so hwmon can read the actual hardware fan PWM
duty cycle.

Signed-off-by: Jakub Ludera <jakub_ludera@tuta.io>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/gm107.c | 8 ++++----
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c | 4 ++++
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/priv.h  | 5 +++++
 3 files changed, 13 insertions(+), 4 deletions(-)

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
index 25de5889119e..0857be567d6d 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c
@@ -46,6 +46,10 @@ gp100_temp_get(struct nvkm_therm *therm)
 
 static const struct nvkm_therm_func
 gp100_therm = {
+	.pwm_ctrl = gm107_fan_pwm_ctrl,
+	.pwm_get = gm107_fan_pwm_get,
+	.pwm_set = gm107_fan_pwm_set,
+	.pwm_clock = gm107_fan_pwm_clock,
 	.temp_get = gp100_temp_get,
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


