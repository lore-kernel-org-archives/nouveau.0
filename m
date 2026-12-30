Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC28606A31F
	for <nouveau@archiver.kernel.org>; Fri,  1 Jan 2027 15:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4mt+qQB
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B32C210E881;
	Fri,  1 Jan 2027 15:58:29 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 9D4F840740;
	Fri, 01 Jan 2027 15:58:24 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798819104;
 b=ZqNQTfNagn3FJEDixYSmUgbtdnOddaOPJEUQYADOUE6qONCnmUiMKtJFh16VbK3GZ35Up
 /Wr2dxVW4lvWWK1GdCJHrn61SqR3Tx8FFrl8ApDVBxzHpw+txhhRho8scxmwxZGONiO0Dmn
 dP99hWvIoEryTT8ASLcoMZ5EkDMw5LL5TKA3lmepG9TMJyFdXpClEaF/ziZmm4n+wPME2Ze
 RcraENHfLzcfqSXSD2tdyYXfoTU96coZt1lPuqUfJSn3LchUPUIrmJHVeeR6vrfBgmp0cb4
 7aSjMoQF8luv3dZNB70OddSgh2wvBU2DiyF0fwqmYL0SQKCNrTbmHgTUPyTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798819104; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=90HQJU3AqStGWvRXNvgJ4UIXTDjtXXEE1G2N25PvBFA=;
 b=o4OLKjNBUxUVglQvQht69cuMQ86mljVsZbKsSTwAQBi1pWaeoIxdzIwBI/OevdEqQLdcW
 VSogGt3LVL5DFQt/bT4UJu0yTW26pz7kiLH4GmP+6JgTVW5+uy8KWyKMuUWkpsW9WY40OQf
 WcpupVB2p9awX+AkmiN3m1j6xxOcfizXt/axeoOtnP+7s9jSjiFxhVHkneEahYwHSVSAgTo
 CvJT4vsPhGl14wGlNRiEmShJPfX1RR4rTJEzTFhTbVJEolxt89OKs0BbmbrcnTMLCF5c5kB
 ug3OXaAH85k8cB3uwFK/0aEQiRvR/upNv4wz8c5sdnJmC6BXTuxAA4F0STmg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 31FB34001C
	for <nouveau@lists.freedesktop.org>; Wed, 30 Dec 2026 16:06:31 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 1E3D410E617
	for <nouveau@lists.freedesktop.org>; Wed, 30 Dec 2026 16:06:26 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso13244788eec.0
        for <nouveau@lists.freedesktop.org>;
 Wed, 30 Dec 2026 08:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646785; x=1799251585;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=90HQJU3AqStGWvRXNvgJ4UIXTDjtXXEE1G2N25PvBFA=;
        b=Z4mt+qQBAQIgFzelgTqfbvSMOxGVXB3Mc5+1HP03K+Orp+SgjT1CVYuG7QjFZyCMgm
         gHxbR78rlRY66v0K+yuwQ7fMmOh0dNpNFOuA0HMWeYV04EbekJBDrcXL2NpTd/qIcz6w
         O6Hb04wzbsEuUD18LgysSljGr/c9XwAUAooEjTuZZ+CcJpugMKh295jBzo25ak02eSZk
         B0DADGjAR3lMi9DuxLjodQxamOBMo1AzT9/ZTKLcvaFB0UNBLUIb1vYoF9MFwv0R0vW3
         KNTqV5XGloIS3iq1j3qOhZ34a8KhwYGqqoJHZ2O5wlkMahesk7GTCyH8vM+BOegCNjjt
         o4fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646785; x=1799251585;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=90HQJU3AqStGWvRXNvgJ4UIXTDjtXXEE1G2N25PvBFA=;
        b=EAtyOwGnCCVxPgWE5qoJV6oHYZSeMOLGvOI/Hg9eLqgC+zqxP/yhP892SoC4IegkXT
         dN9cFknftJYAS9UjM9+hrMTRdctFh0aTjKCl3Ef0M4uZISQUw5k3dXrcMTSuQRNtLjAb
         Ma0LWJH4oxUToSItweWMHUiIH57YlO3W4eGynkZ0dts5LrzQ0fe5+R99YTlDWCt9IDye
         QkZwQTIqC564nMNfO5fPJd0M+LaAUxLxJqJvtkE/3yw40ZQddCxbbnLCvWQO2CPppATw
         JAVLlGFzEvBAKzqdAMqpilouvBQ0kFxySf/Z8gzuNPZVUUstJzIy0/d08Vk2zc+HEPYE
         YLvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGTwOAJvX71PKdB0IWhkMLvmrMTPi6eXDcyE8nVM7FZvudLOVypF4pRwu4bj9WN7RsAHB2thZDj@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF18G5QgRqDmUUkY6f20Ff3JGNpsbj55BQ4bG0YfBsvjvCaruIF
	6w9laGxNNpKhzsQi5PYfVCu+D5Xu672dZ8S1zVyEo8AQIs51upQj/Q1DLHhILuI5
X-Gm-Gg: AZFdTZd2Rzfj7Hirqk1gmjpQAV6gxa5ZF4/UbKWhYZ9lgmFB2+EkxdNPGnT4ob6QBu3
	aLiI4CMzSaDW4FXIkQFXflmtKvW4NTCIr4U5ZJVHM/n5Sy40hpIs/iPX+w1mtL7PjSuh6EgtPaZ
	DgCgBYbRk3nHMFYO29uGeHxF3N8hL7t2Z44OdMRE7ll1pmKfYK2YTX3EM+G9pgKg/TfJ6w6MUoS
	pcCLI3z/tGQJEFeyZRLCnRVhlT/2Wqvl1yPdsbSl2IOXzbj/UiCmu5EPPL1cZqbUbqzbbnfq5Sv
	Zd6va4dJnc+bualh9SCk0xWgp2hBuhCju1mAduOQaPWKVql9roK3OSfvd1FOZ7VbNIIYHVArwMd
	q73OJIjCKB1bEWxURAMkMyNSBQMpKCmym2+tlhaGAXEmTzpbEadSVHb6ZGGnxkfHjnCK3d1FuMZ
	y6XgFHmyeaYl1IC9BRvDcpj5ReLSDPHOXw+aYlPyAX7Z6iOH1qUmfkjGNSS213K6kjANpI0Ebvo
	+XVOBPCFaBJEQv4egK+91SCbZyTOMr5dX66IFH0JMePb11igU1kMxRycIjJk8CKI1WbmYYaSaS4
	z3XS2mL0yihSgubxxF3n/UVFmQzmMgyhTFlYMH7UBqbsbfr7vHDogtKiSQdG8+0eBgfM5gTaUn6
	dvyA+dwGSVQEkexR5L+YCPld0coi4EOphAcCYqofG
X-Received: by 2002:a05:693c:41dc:10b0:38c:6400:f717 with SMTP id
 5a478bee46e88-38c6400f907mr25783689eec.6.1798646785306;
        Wed, 30 Dec 2026 08:06:25 -0800 (PST)
Received: from JoaoMessiasEdge.venturus.local ([2804:6b00:319:df00::4a6])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24cecsm45078748eec.10.2026.12.30.08.06.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:06:24 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Messias=20Lima=20Pereira?=
 <jmessiaslp856@gmail.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH] drm/nouveau/disp: honour the display fuse on GB20x
Date: Wed, 30 Dec 2026 13:06:06 -0300
Message-ID: <20261230160606.27636-1-jmessiaslp856@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-MailFrom: jmessiaslp856@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: 6T42U23CI4MQ6EZWZKMZQ4WRM546Z3PT
X-Message-ID-Hash: 6T42U23CI4MQ6EZWZKMZQ4WRM546Z3PT
X-Mailman-Approved-At: Fri, 01 Jan 2027 15:58:22 +0000
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, jmessiaslp856@gmail.com
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/6T42U23CI4MQ6EZWZKMZQ4WRM546Z3PT/>
Archived-At: 
 <https://lore.freedesktop.org/20261230160606.27636-1-jmessiaslp856@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Before GH100, the devinit subdev reads NV_FUSE_STATUS_OPT_DISPLAY and
disables the display engine when display is fused off. GB20x has no
devinit subdev, so nothing checks the fuse and the display engine is
always created.

On a GB207 laptop GPU without display outputs (10de:2db8, PCI class
0302), GSP-RM halts during r535_disp_oneinit(). Every later RPC times
out and probe fails:

  nouveau 0000:01:00.0: NVIDIA GB207 (1b7000a1)
  nouveau 0000:01:00.0: gsp: RM version: 570.144
  nouveau 0000:01:00.0: gsp: intr 00000010
  nouveau 0000:01:00.0: disp: one-time init failed, -110
  nouveau 0000:01:00.0: probe with driver nouveau failed with error -110

The same GPU probes with nouveau.modeset=2, which never initialises the
display engine.

OpenRM reads this fuse on GB202, GB203, GB205, GB206 and GB207
(gpuFuseSupportsDisplay_GB100()), and does not initialise display when
bit 0 is set. Do the same in gb202_disp_new() and return -ENODEV, which
nvkm_device_ctor() treats as an absent engine. nouveau_display_create()
already handles a GPU without one. If the register cannot be read, keep
display enabled as before.

On the affected GPU the fuse reads 0x00000001. With this check, plus a
line to print the fuse value, nouveau probes with the default modeset
setting, and the GSP halt and RPC timeouts are gone. Suspend/resume and
GB20x GPUs with display enabled have not been tested.

An AI assistant, Claude (Anthropic), was used to analyse the failure,
compare nouveau with OpenRM, and write this patch and changelog.

Fixes: 284ad706ad2f ("drm/nouveau: add support for GB20x")
Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/538
Signed-off-by: João Messias Lima Pereira <jmessiaslp856@gmail.com>
---
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
index d036061..3b104f8 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
@@ -183,9 +183,30 @@ gb202_gsp_disp = {
 	.gsp.hdmi_infoframe_vsi = gb202_sor_hdmi_infoframe_vsi,
 };
 
+/* NV_FUSE_STATUS_OPT_DISPLAY: bit 0 is set when display is fused off. */
+#define GB202_FUSE_STATUS_OPT_DISPLAY 0x820c04
+
+static bool
+gb202_disp_fused_off(struct nvkm_device *device)
+{
+	u32 fuse = nvkm_rd32(device, GB202_FUSE_STATUS_OPT_DISPLAY);
+
+	/* A failed read says nothing about the fuse, so keep display. */
+	if (fuse == 0xffffffff || (fuse & 0xfff00000) == 0xbad00000)
+		return false;
+
+	return fuse & 0x00000001;
+}
+
 int
 gb202_disp_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,
 	       struct nvkm_disp **pdisp)
 {
+	/* GB20x has no devinit subdev to disable a fused-off display engine. */
+	if (gb202_disp_fused_off(device)) {
+		nvdev_debug(device, "display is fused off\n");
+		return -ENODEV;
+	}
+
 	return r535_disp_new(&gb202_gsp_disp, device, type, inst, pdisp);
 }
-- 
2.98.0

