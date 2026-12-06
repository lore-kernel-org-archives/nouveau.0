Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F8F606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 11:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOphvD0s
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 12DDB10ED55;
	Sun,  6 Dec 2026 11:25:18 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 0FEC240571;
	Sun, 06 Dec 2026 11:25:05 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796556304;
 b=UPtiI8t+jwoAFVxICKyANWh7PympcDiT/3RYmMOqOYlUMHLCQ+nxKh/MWJwueUQcD4san
 ow6yLorXvqxGiDn62MkehhsB7A+sosYWZtySQZKQ66bfGr8XvPw7J3zE9JAhKcVHXCz6Ffk
 x3ezk6YJzDPpM1KP/3xOUqJCky1/bWmIK/n/DobHUvFX+MaCtA3cpuqyME+2XelYJr1Uf18
 JJf++6pa3s/xGi8We+4hQWSwi/HH1dENO4iBuiJtdm0WAEH9ZNBfXG5qi8uIuLPeezJLQWN
 k+kCzfhZ7+wJWA4tZ1D7JVtHuDZuJd102vLcbPK8esYuwGeMkweq716fGaGQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796556304; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=qks+Z/em9nbTj5JViBzHc4+FMC0Sj6CJl1iv2sSYsYg=;
 b=0UvsRvJua6TpjNhWKZG7DbsrdEICmyqVZHbW2FLDjnX99hcBjdmR4326VuE18uvF1nj23
 V0RD16CWZhMl5Zhy9TlZqcIohyNiKvZV4xMH1EWbHuykyq8Z5MIJXmEyr7uD5GvCakjcTll
 QdsRnYEcxlUPaviElFY4KaBosSxDAS4OimKno7LVOgKap+dSbDJCjCeiO99Kem3iZ7muom4
 SJscovBI8u27s1QEKqqQOPLoU646RWvYRodmcXr55rbaG84rhGsIBVfxc7AsipDFNNoU+7f
 FYy9qu4p7SzmWi4SsQ5fMr2hkB2zkbzVkIwe0VR8pCyXOZdv3Avx0smbATIA==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id ECB23404A0
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 11:24:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C77F310E967;
	Sun,  6 Dec 2026 11:24:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 273B460EE7;
	Sun,  6 Dec 2026 11:24:54 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796556293;
	b=u6C7AXf6f+/i8yXRgH5ZqfxVV0d1sluMEM7isQLk/ZizP7h1uCYcsD/LfDpmXmTnSuTG
	 Lp0inWsJ/JN6ZozOXMnhO6O24T4AJbrBxp98Fif+SOnXnR0aornPSwjI5x0w9A7feG8Qj
	 fzhNP8jtP+1mcQc7Q1ND+WA1SpsczjNjDk13rp2SCgF+FwJyv0gRD96/YCN3hFd2/3Yg5
	 88kEZUtUTafJ/p1Thi+EMDN9I7JeRyycaSlIFQaVOXeZBl/ofj36gj8Yhy5SeePXceLYG
	 MgtJDury8CEbkSrk4c3CS7hJ4Q87M9HKMjIpTb6ETl4dS3O3YraXj19V2Fx8iJBdkCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796556293;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qks+Z/em9nbTj5JViBzHc4+FMC0Sj6CJl1iv2sSYsYg=;
	b=o7NxEl4O5AiN2feXLygV9nHxTcSp7GCQLxYWEhAuKdq5mwSV0Fw+qQZFmiqumHLUuXbi
	 nkTj8sa2f5CBqMU4S/T/ygLNX0g/ywxtJLNGYh+Rbrgb/p0ar0p7jsGww9wCehWWfScQF
	 FUeGF64RhLhIfIHbOwfDC4drjC7VRQgrJcJiybtDDvwp8EdeHc8uzTSO6cWQ2a3BmluQC
	 hReLqvMClVXEWIMOMSp91h4zJrwM0GiTD5Ci28JFeALTAq7DbxPFienfY9OYEbArYBqWu
	 OKxui6xHT+V9VufOv2ZFJAalsX/kj+SEe710tBtkanWPJRLFQrUi4oeuuUwVPsQqF5w==
ARC-Authentication-Results: i=1; smtp.kernel.org;
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest
 SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 194681F00A10;
	Sun,  6 Dec 2026 11:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796556293;
	bh=qks+Z/em9nbTj5JViBzHc4+FMC0Sj6CJl1iv2sSYsYg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UOphvD0ser+VnpEd3bF3sY0eJLFo0WB6y8QBs+DIK0IrqubiWaGEAeJpaWth7FJlk
	 hvHgtxG6TT6RyKkpGzK0adfFi4HbTuwYYBqNjqQ0W8KYeEZB6aHw9/N5EvVhN/xRCv
	 NCsCV6DgWAOaM+CZAl3WpXRnvXYRkY2Hdy4JxWf+N4FqmnrSNjgR3u5LueD2U05LZI
	 3o5xGGjgM3CYJ55rWt7c74oXwqkprUCZHG7aGfX2psYdO4YdD/HUPw+vcnkwA8fSKV
	 tmao9xxZLWAHq98MTiGlyPzLtBg9wwjWWQ0sj/OwT4vGtdCrLJlo8sVd9sFRCHIBzu
	 HPNaYZXlQnKmw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9A8FF5074E;
	Sun,  6 Dec 2026 11:24:52 +0000 (UTC)
From: Jakub Ludera via B4 Relay <devnull+jakub_ludera.tuta.io@kernel.org>
Date: Sun, 06 Dec 2026 01:16:45 +0100
Subject: [PATCH 2/2] drm/nouveau/hwmon: hide pwm1_enable and make pwm1
 read-only when fan mode is unavailable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-fix-gp100-hwmon-pwm-v1-2-62f07d557329@tuta.io>
References: <20261206-fix-gp100-hwmon-pwm-v1-0-62f07d557329@tuta.io>
In-Reply-To: <20261206-fix-gp100-hwmon-pwm-v1-0-62f07d557329@tuta.io>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796516212; l=1498;
 i=jakub_ludera@tuta.io; s=20261205; h=from:subject:message-id;
 bh=W1LWfppzmr0wNHpwJTZNNxjbrVbi6rlez9IHxsz68TE=;
 b=k3vocuSMZOfYHVvwl+6P2iQSPFLG9VEh60N1AXnQlSNvOgb/juwlbadYbGsQXvLW+rKAq/k+K
 SL0Ui1q/iPmAp60omJwENFscRAJRU3i+LWIZkQ8qjcAjLrf5RXQeQf2
X-Developer-Key: i=jakub_ludera@tuta.io; a=ed25519;
 pk=PUqucmFLe292OYjR65M4jI5TnRJKljObf0+4MHb+N7c=
X-Endpoint-Received: by B4 Relay for jakub_ludera@tuta.io/20261205 with
 auth_id=1760
X-Original-From: Jakub Ludera <jakub_ludera@tuta.io>
Content-Transfer-Encoding: 7bit
Message-ID-Hash: INKJHA4L5OD2JGOFPW3UDOCONX7AQGCA
X-Message-ID-Hash: INKJHA4L5OD2JGOFPW3UDOCONX7AQGCA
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/INKJHA4L5OD2JGOFPW3UDOCONX7AQGCA/>
Archived-At: 
 <https://lore.freedesktop.org/20261206-fix-gp100-hwmon-pwm-v1-2-62f07d557329@tuta.io/>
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
firmware, nvkm_therm_fan_mode() rejects software mode changes and
leaves NVKM_THERM_ATTR_FAN_MODE at -1 (NVKM_THERM_CTRL_NONE).

Exposing -1 through pwm1_enable violates the hwmon sysfs ABI, and
exposing pwm1 as writable when mode is -1 causes all writes to fail
with -EINVAL. Check NVKM_THERM_ATTR_FAN_MODE in
nouveau_pwm_is_visible() to hide pwm1_enable and expose pwm1 as
read-only (0444) when software fan mode control is unavailable.

Signed-off-by: Jakub Ludera <jakub_ludera@tuta.io>
---
 drivers/gpu/drm/nouveau/nouveau_hwmon.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_hwmon.c b/drivers/gpu/drm/nouveau/nouveau_hwmon.c
index 726397ab035d..264b1f028d47 100644
--- a/drivers/gpu/drm/nouveau/nouveau_hwmon.c
+++ b/drivers/gpu/drm/nouveau/nouveau_hwmon.c
@@ -297,15 +297,19 @@ nouveau_pwm_is_visible(const void *data, u32 attr, int channel)
 {
 	struct nouveau_drm *drm = nouveau_drm((struct drm_device *)data);
 	struct nvkm_therm *therm = nvxx_therm(drm);
+	int mode;
 
 	if (!therm || !therm->attr_get || !therm->fan_get ||
 	    therm->fan_get(therm) < 0)
 		return 0;
 
+	mode = therm->attr_get(therm, NVKM_THERM_ATTR_FAN_MODE);
+
 	switch (attr) {
 	case hwmon_pwm_enable:
+		return mode < 0 ? 0 : 0644;
 	case hwmon_pwm_input:
-		return 0644;
+		return mode < 0 ? 0444 : 0644;
 	default:
 		return 0;
 	}

-- 
2.56.1


