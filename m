Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F7F606A322
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 08:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOUsiPjo
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E7E0010F089;
	Mon,  7 Dec 2026 08:43:26 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id CC2C140601;
	Mon, 07 Dec 2026 08:43:21 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796633001;
 b=cKkISbeLGgzZc6TzfvNKfhvwsi8pHaireM8+X8f5dUgfi/aoaBoPG9lZxC7eEyi1T5ygG
 IpFapDoYfH4l51mJSRYrD4kQRaUfTK9vB8a88tJ1WY9XOc3+UdbZa6GbiXp+lvu0kl+iv7w
 hQEeMBz2QBz8upcbID9vu/cGi5AWNJbyulC6tJ73Xxvv8pOj5wHwBhDSm2bL11ZP041Jog8
 pulAI4VPt1Asr6kfSnYuub0Dfvtl1roIjyvkSw7zxN0l8OSeJRPBM9eMegN+wvDUemZNTIx
 KsTgJ3HOtj/nQsRN9s9kRD3+qz7LLT133oUNo+UVnvbEHrsPG4/jfi47/hjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796633001; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=YdeZINLDJ1ULpWDuiHRUmRO0KemTwtcIfHInVNC7Am8=;
 b=IeCPcDI5jIYAwqPGiM4wkg+sM9hZ8QRO4vVsenP919KUf6oQIeMYKuTmEmw6WXR1dnLWd
 ZCA+K4kELQjKaZqnzsiF/AHL1+er8VhIxx2tTYNMQizofqhMfRIivmrGmkTSXzALa7zie3C
 wwsxMqAjfw2Gpl62EHa2odYux67JV/tUWrluIqv80bozdNgfl9RekptUiVlsYMcy6yFxCJz
 kx3LxBDwnjVFdjLXs7D8B2WJxwzS0fNfU+mcBXzSm2amnyD38J4iCug+QwGTwHN3EKuc5oF
 tqWAl+SIFvZoFl2irk2m2FHKcRB8xkIg6lUQOimV8x0d5eqxtWDcV8HA/GBw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 4D94A400AB
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 08:43:19 +0000 (UTC)
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com
 [74.125.231.74])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3964210F075
	for <nouveau@lists.freedesktop.org>; Mon,  7 Dec 2026 08:43:14 +0000 (UTC)
Received: by mail-oa2-f10.google.com with SMTP id
 586e51a60fabf-4b5cae8da04so1128111fac.1
        for <nouveau@lists.freedesktop.org>;
 Mon, 07 Dec 2026 00:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796632993; x=1797237793;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YdeZINLDJ1ULpWDuiHRUmRO0KemTwtcIfHInVNC7Am8=;
        b=dOUsiPjoZiYu5dw6GNisPPFFWR5oW/UvB2F12F0F971w5Iah3M6IttWTRunIK5pALz
         nnc9GFM8ZGwyPdKvx6Cwqn8M83Kcnvp1e1g5LZby6tN9g477EKcxcEDbpq7IxJeyjV+l
         78KdrTWl2ZNY6FI3Kbp1FtVHdgYPSGYeAwU4yukrhSx9DO171OiW9mPFi7vGxzQeLWe0
         Eo75sPyXAHCT+MwuZFXqdF+lGgNLy76WW0pRsOhEWwIB2q9a4hzGAvXbvdkPTUM1k1Jb
         BJU2PjQ2qfQhL7GrLfioSbDH27HnYneQWm8nh71WVRaQ0fL4budsVCWv6qMyKJtsRLMY
         tQCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632993; x=1797237793;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YdeZINLDJ1ULpWDuiHRUmRO0KemTwtcIfHInVNC7Am8=;
        b=vcNqWlHAcYZa3gYOLafJkz3EYxA9O2JpPfHP/F+FnSW06UQ5+xzqhAbThbgt1pPyW8
         wBGii3jBKQL4bYwJmCV8cBhA9qijFoXxMAZzsFtCv+6edvny/E++Oek+34wdjMwdNfKP
         g2cuDsPDnXO7Wx7g3QWrFxAeCPWO3/CFt1afe+NTWtW/6KaQUPFxNoqhfPlhfMEOG3KK
         ZhzohkLQLTZt9KYa/awKRbxPROscCQP0IR2q3BvCX8Ki1o4p0cYfpFabSWyHtRZXOmO9
         UfgmTIhUj2HcPiUefUWcttq/TtuGhcaT3EadmooPvyx+zgeWQhZNmp/PQn3sCmEY1XCE
         7z6w==
X-Forwarded-Encrypted: i=1;
 AL+hErGLAXrrHvvYnrOkPE2+ad33AykjMRoZCSIi6gggnJuusv/b0AXziadnkuKjgc8ONFeYr2h+OoQd@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFJOJyOHzs2uL0S3NPGPcFzAoPr1xF5EeBe3dznNIpn3InE4yS9
	NnW2iJqSxTfU2kgnDhlopqyUDMNsLZqQHMm98lT3lz6MBq4974TDIrwo
X-Gm-Gg: AZFdTZeXxAbySYCr7tpZKn+bDPcXc1gnthWMpQ/mUM/nwhzXq0Edio0S65LQi8eH1d5
	pgXcc6u0GWt9IXTMkc2R/slgDb5GlDGk28H7TBhgba6TyT+IlSM0QaPx/BaIhrrTt/R3/TI4kBH
	y4fz3YaBTfZfkrrkTYKv1vtab9vEm8LZET2MnKEw3F4Ei7ntraqukDj8+RGyJBOTA8NSOAZXaFd
	e4pYOuPTMGFz+bDO0G4hWtDLB2n+CYVn6vnU/ZEldM4ibGL0B3skSQaPby1sna5B5wUDV7CGapR
	Q+fonosL+kOxmvJ0Dn3TGG13Z1mGuiN4sCzODrkyGRz7WHeKvBWd2m3wN4EQBLwL+XPNwIlktE5
	rkdJDbIcesB2iRKj4Vah6nRMmcClO36pC9QMef6I2F0z8fQKopFQkPJep/F2BIpNcPZrEw56JPu
	t1oaW/dajQzmDkstNwmajC/OWmZEtG/cl526vg8C5BXcOV/tIWAa84/AoDFYbfSJgaDsGkWHM6b
	NnrhLMvkugAYLB5lEpRVcZnk8jSap0ED15xY43B9nEZb9RCHz+xIA45IivqBuibG+gWvrCYHWZo
	iGtvDh7diVYqXdb9DsR/Qjgt3sDgfz75G0OLpdOvQ0xAng==
X-Received: by 2002:a05:6870:2247:b0:48f:e0e5:a1ea with SMTP id
 586e51a60fabf-4e3d7bc3696mr7935605fac.47.1796632993189;
        Mon, 07 Dec 2026 00:43:13 -0800 (PST)
Received: from AERO17 ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3c0c702dcsm7434387fac.13.2026.12.07.00.43.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:43:12 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Lyude Paul <lyude@redhat.com>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH] drm/nouveau/clk/gp10b: synchronize initial pstate on clock
 init
Date: Mon,  7 Dec 2026 16:43:02 +0800
Message-ID: <20261207084302.72706-1-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 5LBW7TZVDSLAJBROEKTDYZRWA5T5OKOD
X-Message-ID-Hash: 5LBW7TZVDSLAJBROEKTDYZRWA5T5OKOD
X-MailFrom: cyan2254650260@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Aaron Kling <webgeek1234@gmail.com>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/5LBW7TZVDSLAJBROEKTDYZRWA5T5OKOD/>
Archived-At: 
 <https://lore.freedesktop.org/20261207084302.72706-1-cyan2254650260@gmail.com/>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In gp10b_clk_init(), the GPU clock is initially programmed to the
highest performance state base->func->nr_pstates - 1, matching the
BPMP firmware default.

Because gp10b_clk provides a custom .init callback, nvkm_clk_init()
returns early before setting clk->pstate = -1. Since gp10b_clk_new()
zero-initializes struct gp10b_clk via kzalloc_obj(), base->pstate is
left at 0 instead of matching the programmed state.

When gk20a_devfreq_init() initializes devfreq shortly after, an idle
GPU requests the lowest performance state, pstate index 0, through
gk20a_devfreq_target() and nvkm_clk_ustate(). In nvkm_pstate_work(),
pstate != clk->pstate evaluates to 0 != 0, so nvkm_pstate_prog() is
not called and the GPU clock remains at 1300.5 MHz instead of dropping
to 114.75 MHz on Tegra186.

Set base->pstate to base->func->nr_pstates - 1 upon successful initial
clock programming so software state matches the hardware clock and the
first downclocking transition takes effect.

Fixes: d5603737e7ec ("drm/nouveau: Support reclocking on gp10b")
Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c
index 7fa8beb951..1e26b1f962 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c
@@ -23,6 +23,7 @@ gp10b_clk_init(struct nvkm_clk *base)
 		nvkm_error(subdev, "cannot initialize clock\n");
 		return ret;
 	}
+	base->pstate = base->func->nr_pstates - 1;
 
 	ret = gk20a_devfreq_init(base, &clk->devfreq);
 	if (ret)
-- 
2.56.1

