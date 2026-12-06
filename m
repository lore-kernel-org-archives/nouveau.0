Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B8F606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 14:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQMYFwdb
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B928210ECD2;
	Sun,  6 Dec 2026 14:38:19 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 7830D404EE;
	Sun, 06 Dec 2026 14:38:14 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796567894;
 b=vP7NYyNDfRqjT6WNfKXcjN5GKpiz1HEWc84rLx4UGWJvczJ6l+MtYtJyg9YiHMqq5NbLv
 POF8BH1CFOM9DjRvIgmEvQ0QR10Cl4BypYrsB85wcbQDLeQ2EznmGqgZvuwNmrg+6vvvEvr
 Au1luC6RNKJXhdofSY6SoPYQYIluBFMoL6lzKL6o+1BTCjPE+GZS6VGLpbXg+PV4+jOOMgS
 ZejTafhQU3RuDJi6D4LTKwTt+ta357SF+vOIB6m1Ys8dGU2qpX5gtXveUp9GAK+QyDjYftI
 /iySTYlS6KxJpkluaewtjf1X55+koMQEAXle1ImMuYWyYGLKiOGVAZ5tMH9g==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796567894; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=F1v5dmG9ayR/UqPGju8xeBw0Yk5kblnObrltVXg2uNk=;
 b=JBSCFolH4rE3esMJgZ4H8fW3aHJaYgrrLANxlC6qqdTId0bt3ThS2Nw+LfHlp/b5wNYzP
 gEB3SPA+B5tTCXPEYTzTzpFYSJvlhI3mYQsQ/TsOPKjqzTYSwfClHq87ES++Ja6lbMxVhbD
 BwyQpKxVVrXt/seeh1dDw4RrXKMs+xX+vUGNIfKIdcYOFc6/hHV3Oe1CExsTSWblMVehCQb
 FSXr7TBOVIEPJlw0wYzHJhF1TAmqVcEhtubFqoq/7wUBpysJavr1ULiLSxq+596fPkhSox1
 F3Tr/tXsOQBsJsbnQQBHYgorWKBD5q6g+QkYxRJa1VKUzmDnN07mQFuLG8CA==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id EE5B64044C
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 14:38:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id DE8D610E2C9;
	Sun,  6 Dec 2026 14:38:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8084B431E3;
	Sun,  6 Dec 2026 14:38:05 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796567885;
	b=gJ6i8RGKD89wM5K+mrwXUpIxMKKHiLpt7K954vJru68moJ6tzVV15x7/4NvRyWJVmna3
	 tRrBdVI50NyTvf1Ma0bvybEsMW91z6TaYOZ4YfRlu5ydgQ6aw8pZri6dkRgwMTP6Gw5qK
	 U2KK3g6WbODLeyq6ye+JWubaeKOdGWfnFwmBEFOIWGMY53XTGrZDx9hymO9pJyRAf2pDJ
	 Xi+yEcHFVUC4/FZaVENKELWo+HEkZQcwSGEC2YSas6/ypFYsUIvfQy2rTHOSWhHdJUhhM
	 AiVfq0sSKv0rnjTjA5QyVN9+5wjQXmGgxf8jNPBW+FdwbPtXi2FT1NVqZPDu6TBOjXg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796567885;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=F1v5dmG9ayR/UqPGju8xeBw0Yk5kblnObrltVXg2uNk=;
	b=j16w0Dq7Xw65zG05Hv8IT2HfnSP3MAt3X4+P6G6N+EOShA934LNJXqE8o6OtjNGLJscb
	 6Ez2Xg58rBljyP/VspqCzPBqWIyQV2hKic22tgfeiZH5tbsaLzduIDBF3byy51/la+tuc
	 J/KnVwO2C58iz9KUy7HR885tdGWJzU3cXZIQ3bP5rfPIXQHtR5Q0kNHX4V2SJaf/0IRoe
	 6sFHgvGCT9Uz1qM1IIi6ghHzwefrPs/7ocmeG78z2KZc3QI5PD4xnEtt0nt5QqW4TyFnf
	 zXq+7jkKkhloRf7dluuDjPxdo6FGGYxOLhqrFZHg6PSb+ybXb8CSPKwfLO3wi76RP4g==
ARC-Authentication-Results: i=1; smtp.kernel.org;
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest
 SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8922B1F00A13;
	Sun,  6 Dec 2026 14:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796567885;
	bh=F1v5dmG9ayR/UqPGju8xeBw0Yk5kblnObrltVXg2uNk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=IQMYFwdb91LWiQMbllYy+eplv/dGILNQpNhcPEb0+vKWsqEM/h6T5i6UReuYADYp+
	 1zw0SJE4vVvTyouIfPkjnM8yU+qLJJa395LTbyR//s3qCGtdOAGANsPS2LADaHUWpq
	 Mh87PlKrL2Fexl5E9ITYecOJ4qDoajiNxDE4tVbusxHkuLHakZYLcNfs7hdyjJnxGc
	 omGCjlNdg0QZe1grvMLeZHaTBFTYZGx5doM/RFmqvFpBFYgy2mQJyeJgQokljNTSga
	 HlIVET0jx9oLQWX4gQG4SsmprdPvsKmxdITwiL2aA9peuw29vF5IIRHSNRPXgJcvNr
	 Od0RxaezQyT4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E1524507A9;
	Sun,  6 Dec 2026 14:38:02 +0000 (UTC)
From: Jakub Ludera via B4 Relay <devnull+jakub_ludera.tuta.io@kernel.org>
Subject: [PATCH v2 0/3] drm/nouveau: expose accurate read-only PWM
 telemetry on Pascal
Date: Sun, 06 Dec 2026 04:30:01 +0100
Message-Id: <20261206-fix-gp100-hwmon-pwm-v2-0-701cd99b3585@tuta.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0Jm7Zh2DEVdeQ/DopQCYwIlbQEN4
 e4W3Lt8yfvvrxCsZxvgnq3g7cyB3ZCAThmYTg+tRa4TAwlSkoTCht/YjlII7JbeDTguPZK21dU
 YTVIrSMvR26Qd1Wf54zBVL2vintqNjkN0/nPcznL3/j/MEgUqakRR53lxodsjTlGf2UG5bdsXn
 iWCQcYAAAA=
X-Change-ID: 20261206-fix-gp100-hwmon-pwm-2aeb8cca21a6
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796527802; l=3412;
 i=jakub_ludera@tuta.io; s=20261205; h=from:subject:message-id;
 bh=Kf4QtaE5Fp3zr2Wnp73FBUz3Zz2ToHSP9la6W8T6S94=;
 b=IyhFeNIU1TMtLE6i32ej7M0h7rIGlvo9k6o4H4wjpkvJQr5kE/z7hn/1uw4VauhkLNmg2rkZt
 Wr8e1H2WiBHAJI+48kC2o5QaLNRMAwffLM4mdQRMaeZf0Qb53ugkPn1
X-Developer-Key: i=jakub_ludera@tuta.io; a=ed25519;
 pk=PUqucmFLe292OYjR65M4jI5TnRJKljObf0+4MHb+N7c=
X-Endpoint-Received: by B4 Relay for jakub_ludera@tuta.io/20261205 with
 auth_id=1760
X-Original-From: Jakub Ludera <jakub_ludera@tuta.io>
Message-ID-Hash: 5Y57MLQWHPPCTI5ULFDQZI5IHY3S7KLS
X-Message-ID-Hash: 5Y57MLQWHPPCTI5ULFDQZI5IHY3S7KLS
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/5Y57MLQWHPPCTI5ULFDQZI5IHY3S7KLS/>
Archived-At: 
 <https://lore.freedesktop.org/20261206-fix-gp100-hwmon-pwm-v2-0-701cd99b3585@tuta.io/>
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

On Pascal GPUs (such as GP106), gp100_therm currently lacks PWM callbacks,
causing nouveau's hwmon interface to fall back to a dummy fan
implementation that reports a hardcoded 100% duty cycle (pwm1 = 255)
while still exposing writable pwm1 and pwm1_enable attributes that fail
with -EINVAL when written because fan management is owned by the PMU.

This series guards thermal fanboost and separates Volta/Turing therm
ops from Pascal, wires up the GM107-compatible PWM callbacks in
gp100_therm so hwmon reports actual hardware fan PWM telemetry on
Pascal, and updates nouveau_hwmon to hide pwm1_enable and expose pwm1
as read-only (0444) when the PMU controls the fan.

Tested on an NVIDIA GeForce GTX 1060 6GB (GP106):
- /sys/class/hwmon/hwmonX/pwm1 now reflects live fan PWM duty cycle
  and has permissions 0444 (-r--r--r--).
- /sys/class/hwmon/hwmonX/pwm1_enable is hidden on PMU-controlled GPUs.

Signed-off-by: Jakub Ludera <jakub_ludera@tuta.io>
---
Changes in v2:
- Add a prerequisite patch guarding NVKM_THERM_THRS_FANBOOST when
  nvkm_pmu_fan_controlled() is true, and defining gv100_therm_new()
  inside gp100.c (as GV100 has no separate implementation file) for
  Volta (GV100) and Turing (TU102-TU117) so Pascal PWM register offsets
  (0x10eb10-0x10eb24) are not applied to Volta+ hardware.
- Drop gt215_therm_fan_sense from gp100_therm since GP10x uses the PMGR
  tachometer interface rather than NV_PDISP_SOR_PWM/0x10eb20, and fix
  the commit message description of nvkm_fantog_create().
- Fall back to NVKM_THERM_CTRL_NONE (0) in nvkm_therm_oneinit() when
  NVKM_THERM_CTRL_AUTO fails, and check nvkm_pmu_fan_controlled() in
  nouveau_pwm_is_visible() instead of mode < 0 so manual fan control
  remains available on legacy GPUs without an internal thermal sensor.
- Thanks to Sashiko AI review for catching these issues in v1.

- Link to v1: https://patch.msgid.link/20261206-fix-gp100-hwmon-pwm-v1-0-62f07d557329@tuta.io

To: Lyude Paul <lyude@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org
Cc: nouveau@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org

---
Jakub Ludera (3):
      drm/nouveau/therm: guard fanboost against PMU control and split gv100_therm
      drm/nouveau/therm/gp100: wire up fan PWM callbacks on Pascal
      drm/nouveau/hwmon: hide pwm1_enable and make pwm1 read-only when PMU controls fan

 drivers/gpu/drm/nouveau/include/nvkm/subdev/therm.h |  1 +
 drivers/gpu/drm/nouveau/nouveau_hwmon.c             |  7 ++++++-
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c   | 12 ++++++------
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/base.c    |  3 ++-
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/gm107.c   |  8 ++++----
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c   | 20 ++++++++++++++++++++
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/priv.h    |  5 +++++
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/temp.c    |  4 +++-
 8 files changed, 47 insertions(+), 13 deletions(-)
---
base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339
change-id: 20261206-fix-gp100-hwmon-pwm-2aeb8cca21a6

Best regards,
--  
Jakub Ludera <jakub_ludera@tuta.io>


