Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05CE9606A31D
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 18:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b=XFAxDf4Q
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E53CF10F5B6;
	Mon,  7 Dec 2026 18:21:29 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id CAD5140543;
	Mon, 07 Dec 2026 18:21:24 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796667684;
 b=GGrSP9vNNEZ/B0Q+imRYkRpJt3+rpZXwZKmYT/c8fA+g0JTQ6IWmOVBMTb8FrbFOUuEHl
 m7so7gmx5XkxvoIAHp6suIqlUofyp7sSQqA9ozZq8oIyA1PCS5J0bnFshd6mvc9Gsc06LH9
 ijOQ8wUPw2uCabNu/ZlMN7Z+Sg1A4xGpwm9TnSe/bl5sFwi6qteicojSk885fKBq66pXYHx
 IPlZGi27WYHo3LarhyUKGyf6APovGblbjfzHArl38QvCzIJwsT6ItFnWLcVCmgXEyD6ecrZ
 KwbnzpAy42/NKNVTj3n3eQM3vU9IVV1UmF7kcfnYH/37nb2yWsicSwc7A2qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796667684; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=L0Cxt9fW5b7XO4JV8OlrkxeSwyjMH3XfLh7siTPKQ5g=;
 b=fOJzBx70QoKpZWabUKQqYCAQgXZF/B9I6SnE25TwU2yqgNtqddVQFtOJK3Rf9wBsY23Od
 d8gOB/H8a8u6xvjGHlNrdY2Ztz217qtflLuIpDD7GFCtOdgHOLqZ5xZBnDgqSryz2DcP3d5
 Er3Y9acaD58rkSfKrony4VzTnJiVnoG/OLqQ3o0E4HH54bvNYshY8w03ohOtPwMJyD1bzNs
 2Fb7dck7PWaYpJ/efPFPC8V31k6HdtJEm9TUNH19Iq4wVXHRaoJDILl2B3V4roMPk4i/YQa
 q+gVkItzVAPB4FN9ZuD38e55jckqIajMIa2Pq0ThF04SC7xRah+V6CYyX7Gw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=yandex.com;
 arc=none;
 dmarc=pass header.from=yandex.com policy.dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=yandex.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=yandex.com policy.dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 7CA12400AB
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 18:21:21 +0000 (UTC)
X-Greylist: delayed 376 seconds by postgrey-1.36 at gabe;
 Mon, 07 Dec 2026 18:21:16 UTC
Received: from forward206e.mail.yandex.net (forward206e.mail.yandex.net
 [93.77.172.76])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3F10610E099;
	Mon,  7 Dec 2026 18:21:16 +0000 (UTC)
Received: from forward105e.mail.yandex.net (forward105e.mail.yandex.net
 [IPv6:2a02:6b8:c32:0:1:45:d181:d105])
	by forward206e.mail.yandex.net (postfix) with ESMTPS id 95862C0B43;
	Mon, 07 Dec 2026 21:15:00 +0300 (MSK)
Received: from mail-nwsmtp-smtp-production-main-27
 (mail-nwsmtp-smtp-production-main-27.yp-c.yandex.net)
	by forward105e.mail.yandex.net (postfix) with ESMTPS id F0ACBC00E3;
	Mon, 07 Dec 2026 21:14:57 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-27 with ESMTPSA id
 fEVX6A1Xba60-ggmV964i;
	Mon, 07 Dec 2026 21:14:57 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.com; s=mail;
	t=1796667297; bh=L0Cxt9fW5b7XO4JV8OlrkxeSwyjMH3XfLh7siTPKQ5g=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=XFAxDf4QyQ/9dQ+NRiFVXF26ZjNREU7kvXBeCfGLNDDqOu6IlgKRPnHKaDHVUleu2
	 OOTqK2IW8g1LjLXkAwqCRDzyPvNGcRtG3oVg5wv8I18VFAZLaTfGz3FZME9MXdOrOl
	 x7Jzpq6PP8UB74WsBxcXBFqkNoc5WIpORTgBN4fo=
From: Alex <xnderv@yandex.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v3 2/2] drm/nouveau/therm/gf119: mask update bit in fan PWM
 duty readback
Date: Mon,  7 Dec 2026 21:14:38 +0300
Message-ID: <20261207181439.45501-2-xnderv@yandex.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207181439.45501-1-xnderv@yandex.com>
References: <20261207181439.45501-1-xnderv@yandex.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: EYT4EKVEWVGNW3YSJNUF5U2RNC56VHJB
X-Message-ID-Hash: EYT4EKVEWVGNW3YSJNUF5U2RNC56VHJB
X-MailFrom: xnderv@yandex.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Martin Roukala <martin.roukala@mupuf.org>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Alex <xnderv@yandex.com>,
 stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/EYT4EKVEWVGNW3YSJNUF5U2RNC56VHJB/>
Archived-At: 
 <https://lore.freedesktop.org/20261207181439.45501-2-xnderv@yandex.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gf119_fan_pwm_set() writes the fan duty cycle to 0xe118 with bit 31
set, the same way nv50_fan_pwm_set() does, and gf119_fan_pwm_get()
returns the register unmasked.  If the bit still reads as set shortly
after a write, the duty cycle comes back as 0x8000xxxx,
nvkm_fanpwm_get() computes a fan speed of 0% from it (duty * 100 wraps
around in u32), and nvkm_fan_update() steps the fan up from 3%.

Mask bit 31 when reading the duty cycle back, as the PTHERM path of the
same function and gm107_fan_pwm_get() already do for their registers.

Fixes: bc79202f4c8f ("nvd0/therm: implement more appropriate pwm fan control functions")
Cc: stable@vger.kernel.org
Acked-by: Martin Roukala <martin.roukala@mupuf.org>
Signed-off-by: Alex <xnderv@yandex.com>
---
v3: split into one patch per file, as Danilo asked; the sentence on the
AI assistance moved from the commit message to these notes; code
unchanged.  Martin's Acked-by was given on the combined patch and is
kept on both halves.
v2: https://lore.kernel.org/nouveau/20261029130012.21738-1-xnderv@yandex.com/
v1: https://lore.kernel.org/all/20261025101640.49779-1-xnderv@yandex.com/

Found with the help of an AI assistant (Claude); reviewed and tested by me.

Testing: not tested on GF119 or later hardware.  The effect was observed
and the same change tested on a GeForce GTX 560 Ti (GF114), which uses
nv50_fan_pwm_get() (patch 1/2); this hunk changes the same register in
the same way.  Builds without warnings.

 drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c
index 684aff7..f56e763 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c
@@ -74,7 +74,11 @@ gf119_fan_pwm_get(struct nvkm_therm *therm, int line, u32 *divs, u32 *duty)
 	else if (indx < 2) {
 		if (nvkm_rd32(device, 0x00d610 + (line * 0x04)) & 0x00000040) {
 			*divs = nvkm_rd32(device, 0x00e114 + (indx * 8));
-			*duty = nvkm_rd32(device, 0x00e118 + (indx * 8));
+			/*
+			 * Bit 31 is the update trigger set by pwm_set();
+			 * it can still read back as set after a write.
+			 */
+			*duty = nvkm_rd32(device, 0x00e118 + (indx * 8)) & 0x7fffffff;
 			return 0;
 		}
 	} else if (indx == 2) {
-- 
2.53.0

