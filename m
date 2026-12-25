Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C12D606A31A
	for <nouveau@archiver.kernel.org>; Fri, 25 Dec 2026 16:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gdEt5Cg6
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5669710E7DF;
	Fri, 25 Dec 2026 16:33:01 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 53B394067D;
	Fri, 25 Dec 2026 16:32:56 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798216376;
 b=UkH/QUc1aG4o2NeAsjD8mKbH8F+nvpqm8lRvhekR5oWhVc/2yWfpvYbfykSdSgrHrnBxJ
 ViEgULabvFuQ4SJNLzZqqfTdXZVwg4YTevUwDox47beXGeImjNl05c6JlJIyd+IxQOYi+5r
 XrnsRgE+GrbEfXQruUI4H3o5HhRT28+TvZR4rZf9PznpH+qLOYRiTU4H6/8rrGaTDMIgg7i
 DQ9wSAPgmjrDAJhBtTYP9c8pwXE6skCgDgFJxAgiuDm3XYcuVtStxQmJvGW7Bo7GDiha3el
 0xwlnDSj0ZMRP1cD86Y+6Wfl1ZpBfZhaed89CXWyOSECrwi2tKp82bymmnrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798216376; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=MHW0wV8MsqK5aT3dglvyz54IWCn/FqigwsJOE3zWih4=;
 b=DNq9RWhElMqehg517hHT7d6H+MXMPHdLDiicziNqm6tuL09eHM1Uk8EF9+YXJ5dEoz+lJ
 3yLz04exu1ChlbMMsHi7fQoN85C9nuOiK4nZIe++NltnCxgWYGgvblVwqY3aFRMT5/G/4MZ
 pGtyNIklwvLuLBFm+m0fJM3po6U/qZ6EcV9FJ62Sa3YvlrnHYmVsI6Rs70sW+d6sdz9h55A
 yuDOrMSmNUItQ4tQbxSB9W0XA8ESB5aVxtdbFy/pUvbyEiCdQnRLvGiBzfH6MmjLla2/Sq4
 acF2P86yi0h82SS4d8/aQs9K4c317aQQNG+5/gOy6oOwFfW+Nosl1loR+E/Q==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id A70774005D
	for <nouveau@lists.freedesktop.org>; Fri, 25 Dec 2026 05:45:58 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 94C9F10E250
	for <nouveau@lists.freedesktop.org>; Fri, 25 Dec 2026 05:45:53 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-38aa699ce1cso5627311eec.1
        for <nouveau@lists.freedesktop.org>;
 Thu, 24 Dec 2026 21:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798177553; x=1798782353;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MHW0wV8MsqK5aT3dglvyz54IWCn/FqigwsJOE3zWih4=;
        b=gdEt5Cg6TahSFJmtsOYIgjXKV/3noZQ8qqN9SIwydDbnrd/vTaxqjrim0ErCPBSvpx
         oH0qU6F4lsbmXkTooPrHsRaLmqfPthGhfhOdMsut/+EDRZC3e1Qh50mULsexit6/zVi8
         37TZTzy+kDB5EdRKEg5sta6G2e7TqGhHd3mrQuhJdDYAlMOMIIZ90mYZ6eaA13KunaMv
         U03sI+UCOUT/BWRaVMK7UK4W9X0HVQMOqJh8XsfKz5H9Yb4f4j4K7pLRW9eXMPhomvtn
         Fa14aYkG4aOe+g4k/5ortDSVB15q1VDd875PS8y0cW754D4KGQVzZD3zIotxaF+MGsaq
         xQvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798177553; x=1798782353;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHW0wV8MsqK5aT3dglvyz54IWCn/FqigwsJOE3zWih4=;
        b=IeTP5qsE8/EVd3+p7qwmmIYW4mLQ0BJBzR04r5Hmx7F+8jblhLNl6vrQUTL7JcccWn
         M0zC2mXnp40X0TpJYx1NFG/EqFEXd09bTPQaYtnu2REi+XyxneQRJodvVpg/0cQMW4nA
         SHs7c36exgwXOg+bS5zV9ptmt8odLT17koCQ6lz2ariciyK1M96Xl+LYAAqaIhyCfOEr
         PjLyeJagoxgg3K0GuNSII6IaA5E1z97WgD95t5coe8ulD87COPqM0GJD6Nqdb0BwzRpY
         p1WiOkyVw2PrqAH63lnY98HsOC+grJoDM1/5rDyaUYPquUqDdnwNjBLvmHBxqgFloyxp
         z70w==
X-Gm-Message-State: AB4q+uHb69auyfbGBJzpYaj7VZTJeaSrzov0SmRgs5CzGRby7K1OPt6f
	9pBmKklSdWEcR6sYqcObOpiON7YtLU8Yx1HFfWCtwZKLG+MH6YKCesUW
X-Gm-Gg: AZFdTZcyGfAF8Tpxi+zLSM861UFJ9T/QHyBVjb1vc/qk0bfb/03KE23biSn7o0O4Xr0
	lAtvZLZb/a9s8PVkAFPQuySppQs2C1d92VYadThXGq8a7VOJ2dhaVMGGEDrtWq2b+ERrc20CSiS
	doAtoRoOnVyN7UPuUYbUb/FcwH8B8ztTSnNtwajX82fpaBLKg/08gUOWzHUsShM/5qjGaN60g4i
	l42r2TrKvkNeOzf5d8mMxt8DdnwTK3qE98/RFTYS5eHw5cjcrESIizGOiTr2bXQur2FAKgQygOa
	i2VCmW2y0EBIdG72lZaN16ojCm0xFzC5+4tXXSQHX82JaDhkB1XAwclTuitihaomCiLW3J1aUsS
	3yiySmeT7roKZgOVkzZ2lnLIH/TFefHvG0wATjQDDp+d6vs1Enh0Iskarz40veLDFF/GacaOFTv
	CiTiRu/tUrY2dJ6lwrVOzQV19tEIWaN7JusFQ7FiS2kbvCeriwPHUUvkFM+zanjt6BxwobmnbBw
	GJSupRcv5AOkENhjgxDBmzmM7n7ie7FIXmaRm4xTgHw7lE4mppNqY5nV6xSv6XvuF7x/L1bix0q
	gRFSQr2cCM7vpeYxBkNEPnlEttHGhctS7c/JtmgYamDR
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id
 5a478bee46e88-38b27839c19mr14594923eec.11.1798177552600;
        Thu, 24 Dec 2026 21:45:52 -0800 (PST)
Received: from fedora ([2402:6b00:ff18:fc00:472e:5e51:4ce:61a5])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d11f40658sm20541382eec.28.2026.12.24.21.45.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:45:52 -0800 (PST)
From: Hiraku Sato <hirap1939@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH] drm/nouveau/disp: program HDMI audio AVAL on MCP89
Date: Fri, 25 Dec 2026 14:45:33 +0900
Message-ID: <20261225054533.203088-1-hirap1939@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailFrom: hirap1939@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: WJM5PE34LD3Z4WDMWCBKK7Z3DZIEHMMP
X-Message-ID-Hash: WJM5PE34LD3Z4WDMWCBKK7Z3DZIEHMMP
X-Mailman-Approved-At: Fri, 25 Dec 2026 16:32:53 +0000
CC: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/WJM5PE34LD3Z4WDMWCBKK7Z3DZIEHMMP/>
Archived-At: 
 <https://lore.freedesktop.org/20261225054533.203088-1-hirap1939@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Mac mini 2010 (MCP89, GeForce 320M), HDMI audio playback runs
without errors, but the sink stays silent.  The ELD is read correctly
and the HDA stream is running.

The cause is that the AVAL registers (0x61c470 + soff, one per sample
rate, eight in total), which the SOR uses to generate the CTS of the
HDMI ACR packets, are left at their reset values.  nouveau never
programs them, and the reset values assume a 54MHz clock (54000 for
48kHz), while the HDA audio clock is 24MHz.  The resulting ACR packets
are wrong and the sink mutes the audio.  54000 is also the value that
NVIDIA's published GA102 dev_hdacodec manual lists as the reset value
of AVAL_0480.

Give MCP89 its own HDMI ctrl that writes 24000000 * N / (128 * fs) to
the AVAL register of each rate before enabling HDMI, the same formula
the Tegra HDMI driver uses for its AVAL registers, and otherwise reuses
gt215_sor_hdmi_ctrl.

Only MCP89 is changed, as it is the only chipset this was tested on.
Other GT21x chipsets share gt215_sor_hdmi and may need the same fix,
but were not tested.

AI was also used to investigate the cause.  I reviewed the result and
tested it on real hardware.

Signed-off-by: Hiraku Sato <hirap1939@gmail.com>
---
Tested on:
- Mac mini 2010 (Macmini4,1), Sony TV, direct HDMI connection
- 1920x1080: all seven sample rates from 32 to 192kHz play
- 1280x720 and 1024x768: 48kHz and 44.1kHz play
- Without this patch, no sample rate plays

The 44.1kHz family (44.1k, 88.2k, 176.4k) does not divide evenly at
24MHz (26666.67), so I rounded it to 26667.  Audio plays with the
rounded value, but I am not sure whether this is the right choice, so
feedback would be appreciated.

 .../gpu/drm/nouveau/nvkm/engine/disp/gt215.c  |  6 ++--
 .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |  3 ++
 .../gpu/drm/nouveau/nvkm/engine/disp/mcp89.c  | 36 ++++++++++++++++++-
 3 files changed, 41 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c
index 6318721b6..d5bba776c 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c
@@ -92,7 +92,7 @@ gt215_sor_dp = {
 	.watermark = g94_sor_dp_watermark,
 };
 
-static void
+void
 gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *ior, int head, void *data, u32 size)
 {
 	struct nvkm_device *device = ior->disp->engine.subdev.device;
@@ -115,7 +115,7 @@ gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *ior, int head, void *data, u32 siz
 	nvkm_mask(device, 0x61c53c + soff, 0x00010001, 0x00010001);
 }
 
-static void
+void
 gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *ior, int head, void *data, u32 size)
 {
 	struct nvkm_device *device = ior->disp->engine.subdev.device;
@@ -137,7 +137,7 @@ gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *ior, int head, void *data, u32 siz
 	nvkm_mask(device, 0x61c520 + soff, 0x00000001, 0x00000001);
 }
 
-static void
+void
 gt215_sor_hdmi_ctrl(struct nvkm_ior *ior, int head, bool enable, u8 max_ac_packet, u8 rekey)
 {
 	struct nvkm_device *device = ior->disp->engine.subdev.device;
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h b/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
index 5d682a774..95f249b25 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
@@ -150,6 +150,9 @@ void g94_sor_dp_watermark(struct nvkm_ior *, int, u8);
 
 extern const struct nvkm_ior_func_bl gt215_sor_bl;
 extern const struct nvkm_ior_func_hdmi gt215_sor_hdmi;
+void gt215_sor_hdmi_ctrl(struct nvkm_ior *, int, bool, u8, u8);
+void gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *, int, void *, u32);
+void gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *, int, void *, u32);
 void gt215_sor_dp_audio(struct nvkm_ior *, int, bool);
 extern const struct nvkm_ior_func_hda gt215_sor_hda;
 
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
index e0c5fb6df..73a539bb9 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
@@ -26,6 +26,40 @@
 
 #include <nvif/class.h>
 
+/*
+ * Audio clock reference values (AVAL), one per sample rate, in the order
+ * 32k, 44.1k, 88.2k, 176.4k, 48k, 96k, 192k and default.  Their reset
+ * values assume a 54MHz clock, but the HDA audio clock is 24MHz, so each
+ * value here is 24000000 * N / (128 * fs).  With the reset values the
+ * ACR packets are wrong and the sink mutes the audio.
+ */
+static const u32
+mcp89_sor_hdmi_aval[] = {
+	24000, 26667, 26667, 26667, 24000, 24000, 24000, 24000,
+};
+
+static void
+mcp89_sor_hdmi_ctrl(struct nvkm_ior *ior, int head, bool enable, u8 max_ac_packet, u8 rekey)
+{
+	struct nvkm_device *device = ior->disp->engine.subdev.device;
+	const u32 soff = nv50_ior_base(ior);
+	int i;
+
+	if (enable) {
+		for (i = 0; i < ARRAY_SIZE(mcp89_sor_hdmi_aval); i++)
+			nvkm_wr32(device, 0x61c470 + soff + i * 4, mcp89_sor_hdmi_aval[i]);
+	}
+
+	gt215_sor_hdmi_ctrl(ior, head, enable, max_ac_packet, rekey);
+}
+
+static const struct nvkm_ior_func_hdmi
+mcp89_sor_hdmi = {
+	.ctrl = mcp89_sor_hdmi_ctrl,
+	.infoframe_avi = gt215_sor_hdmi_infoframe_avi,
+	.infoframe_vsi = gt215_sor_hdmi_infoframe_vsi,
+};
+
 static const struct nvkm_ior_func_dp
 mcp89_sor_dp = {
 	.lanes = { 3, 2, 1, 0 },
@@ -45,7 +79,7 @@ mcp89_sor = {
 	.power = nv50_sor_power,
 	.clock = nv50_sor_clock,
 	.bl = &gt215_sor_bl,
-	.hdmi = &gt215_sor_hdmi,
+	.hdmi = &mcp89_sor_hdmi,
 	.dp = &mcp89_sor_dp,
 	.hda = &gt215_sor_hda,
 };
-- 
2.56.1

