Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E19606A333
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 18:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b=WsQ4rSY/
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 40EA210F5AB;
	Mon,  7 Dec 2026 18:15:09 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 105C2405B0;
	Mon, 07 Dec 2026 18:15:04 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796667303;
 b=XwDVn9w4kzQh17xzhIp8Oi4/i894cXnhQYFS2dE0sHwitERspyLHpuLd3o8XWN+wFhuqQ
 1y9IkN0rOwbgVK+z9NfXfNT4z6k5rYSuxC8yeWGAHSCUKYFguVwg7fAMO+cUPS0ht+JvuMz
 drmJ+nUdcmGAiC1aW9qeyegjZ45dJO2qcVpOVMrjdkRUSPcX3eAJbtDS70zfs1kt5z1ncdm
 osUbjjkthrA7DnyaFyTly4Rn+sW0ZGfpIwQib5Gr96us1mexRKqoHARcOOHahBUSJ/TKZDC
 aQUUTKQMaLyy2xNwGwAuu7MZMatfhsSbBqtAkDWHP2cPevuPSWZrRLxm3ODA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796667303; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=ZvSjwaz5xfmDCS2JWn5gar2FPE5mTZ+W9+Bkzrw/W4M=;
 b=o0zW5HILSPhzjM94n53jym2GI3tmfn5zxv+3d4c/2BbFgKItNNViv+oNQR+jO6L5asc+z
 iDjeerXnCW6a8Ou1VyDtumFuETgzr/KgDY1dQIGvEQYLWSsJIahNmluounePhkwO8GAvg6T
 uWiQQ9Eq3od408qrcaPCAozAdPm8cgrpgWBKF8z/lPkql/vpfRwPFvAKB+xUmofKvAfvN1D
 yI8bWfvGQwAqWml3qrKdk74h2ZpD0G5cdGZjvFLc9N9lZkysueLQgTuBsQYOIYqwApEGcyo
 1+m5oLiFv39WqftiliIHANFGhtO4rR01VuCESstiWqqipykZu5tc1QcSgPvQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=yandex.com;
 arc=none;
 dmarc=pass header.from=yandex.com policy.dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=yandex.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=yandex.com policy.dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id ACB5A400AB
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 18:15:00 +0000 (UTC)
Received: from forward104d.mail.yandex.net (forward104d.mail.yandex.net
 [51.250.60.164])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 466D510F58E;
	Mon,  7 Dec 2026 18:14:55 +0000 (UTC)
Received: from mail-nwsmtp-smtp-production-main-27
 (mail-nwsmtp-smtp-production-main-27.yp-c.yandex.net)
	by forward104d.mail.yandex.net (postfix) with ESMTPS id C47D2C0020;
	Mon, 07 Dec 2026 21:14:52 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-27 with ESMTPSA id
 fEVX6A1Xba60-Qphokl5T;
	Mon, 07 Dec 2026 21:14:52 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.com; s=mail;
	t=1796667292; bh=ZvSjwaz5xfmDCS2JWn5gar2FPE5mTZ+W9+Bkzrw/W4M=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=WsQ4rSY/ipIJUxQdrIcVYtg+POMK8Kgqo5tMs7GDoGMnCIUfqCvhEoAOeSbdUIFxg
	 LjWeNrZjr4MdZbY+cQ1TWP87UjKLbtbDQk/VQP6vPwz6RfZQpD5s7AKnFpArXZ5jK5
	 cGZrKavZny/gkzex/sZWT9LykWwu94acwkTiwtjQ=
From: Alex <xnderv@yandex.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v3 1/2] drm/nouveau/therm/nv50: mask update bit in fan PWM
 duty readback
Date: Mon,  7 Dec 2026 21:14:37 +0300
Message-ID: <20261207181439.45501-1-xnderv@yandex.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: XDZRHTMJF2AL5WI3IQWOHUECDNDGE3ZV
X-Message-ID-Hash: XDZRHTMJF2AL5WI3IQWOHUECDNDGE3ZV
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/XDZRHTMJF2AL5WI3IQWOHUECDNDGE3ZV/>
Archived-At: 
 <https://lore.freedesktop.org/20261207181439.45501-1-xnderv@yandex.com/>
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

nv50_fan_pwm_set() writes the fan duty cycle to 0xe118 with bit 31 set.
Normally the bit reads back clear, but when the register is read back
shortly after such a write it can still be set, and nv50_fan_pwm_get()
returns it as part of the duty cycle.  nvkm_fanpwm_get() then takes
divs = max(divs, duty), so divs becomes 0x8000xxxx too, and duty * 100
wraps around in u32 (0x80000000 * 100 == 0 mod 2^32): the fan speed
reads as 0%.  nvkm_fan_update() uses that as the current speed and
steps up from it, so it writes 3% to the fan and then ramps it back by
3% per bump period.

Mask bit 31 when reading the duty cycle back.

Fixes: cb9fa62671ac ("drm/nv50/pm: add support for pwm fan control")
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

How it was found: the reads that hit this come from the two therm timers.
nvkm_therm_alarm() (the 1 s poll) and nvkm_fan_alarm() (the bump alarm)
both call nvkm_fan_update(), which reads the duty cycle before it writes
a new one. When the two alarms fire within microseconds of each other,
the second one reads 0xe118 right after the first one wrote it. On a
GeForce GTX 560 Ti (GF114, nv50 PWM path) a bpftrace probe on
nv50_fan_pwm_get() saw 7 of 239 reads in two minutes come 7-25 us after
the other timer's write with bit 31 still set (e.g. 0x800001e1 with divs
0x21c), each followed by a drop to 3%.

Testing: same workload and probe with the fix, no such reads in 155 and
no fan drops.

 drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c
index 9cf16a7..9272256 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c
@@ -72,7 +72,11 @@ nv50_fan_pwm_get(struct nvkm_therm *therm, int line, u32 *divs, u32 *duty)
 
 	if (nvkm_rd32(device, ctrl) & (1 << line)) {
 		*divs = nvkm_rd32(device, 0x00e114 + (id * 8));
-		*duty = nvkm_rd32(device, 0x00e118 + (id * 8));
+		/*
+		 * Bit 31 is the update trigger set by pwm_set();
+		 * it can still read back as set after a write.
+		 */
+		*duty = nvkm_rd32(device, 0x00e118 + (id * 8)) & 0x7fffffff;
 		return 0;
 	}
 
-- 
2.53.0

