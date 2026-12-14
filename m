Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABC7606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 15:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqSHDSwb
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 1DDC31131D6;
	Thu, 17 Dec 2026 15:33:04 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 4B1C5406EE;
	Thu, 17 Dec 2026 15:33:01 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797521581;
 b=uYdGNuTRdhFgvqUSmOo1piN+WuSAOVZ7ugVjGxJKKuxP7iQEvI5A7ypKA3S2YOfsJT8ax
 e8JFp2AA827Av4NMnET36WCqFYgDd3oTGdo7LiA/6U/CnXiL19qMtyFsU/+VkGt7T2+4z3e
 mGY3iBGsaXv3G6+4cxt/KCXiwCPPD3ZmPjmItoE03l+gAkMcWedHBKlu6NjZkzEl80E7Nb6
 s1k5T9h92wDihL2KU5R99dxjAtPgMZVWr6SHXOXJmeMhquxGFgajSet0Kkby3Xa3hkq38l0
 NZrWjNIxjowKpq+fQGllMMViMLiAy2wMJ588GOwme2TOwFXeE5uYxQt5V1Gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797521581; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=a6+YJtZWDUvLEXWjZSn5x0eQN3rKqU2iAocUY403w7E=;
 b=lb7INUfk10PMUcMMfUle5I1r8EcUaXtcddn3+CHzaa4j6+QFYf7ufia0+ePEG29hkyPZQ
 IAgpuX70lAaEUaTZNnv+4GSCL0ukiVylp9X8VHbRK9E0tcGeHTtNeT9XIsXqEU0JKcTkzyA
 lZw74eQF66iarwfL9mBE7uZAJ0qtDlkg2GFTDkcI/9SWAB+sCpsPN9kxpy++CfV3oENHNnL
 TEj5AvFaRhAdup7k9uf3rvc8/H5iM4k1T5+fq+Le+DyTT4TVCpgDhHE3eOE0W/nN6g09BsB
 tBzd9+VQZu4KapN+/xGRDZjMEZJMjtX0FBxbOlGISa7P+jbUdCd7DpesEMfQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 7CBBD401C9
	for <nouveau@lists.freedesktop.org>; Mon, 14 Dec 2026 15:14:02 +0000 (UTC)
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com
 [209.85.222.47])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 771B210F71F
	for <nouveau@lists.freedesktop.org>; Mon, 14 Dec 2026 15:13:57 +0000 (UTC)
Received: by mail-ua1-f47.google.com with SMTP id
 a1e0cc1a2514c-99e740a7131so1405248241.2
        for <nouveau@lists.freedesktop.org>;
 Mon, 14 Dec 2026 07:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261236; x=1797866036;
 darn=lists.freedesktop.org;
        h=mime-version:content-transfer-encoding:content-type:in-reply-to
         :references:message-id:cc:to:subject:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a6+YJtZWDUvLEXWjZSn5x0eQN3rKqU2iAocUY403w7E=;
        b=eqSHDSwbul0jRkF7BGfal5WXa4Gh9L/VtS7TG1D5vKg16Bq/u5OFLRuWyE1VbnjYMA
         cZkBx61kogJbVPAkXnaV8ILtEJuQ4OT5Prjbm5NXXkIxIwOZ0F/wgipWXz44jmjgwmJx
         7C6b57SsExRoMkdvQ2pAvjJsHMBcZWmMewpL3eNyO8U1ZxXcZ+xrEduySOXWZlX55C3B
         idSrFXYkmU/PsjRXJJuyiNcKkwE/xhSaGEa2J+JoK82AAKKfUaQKY5uaA0q//A1E45KO
         kWXhRcH3H2TUu8OjpLXZueQVDBAcV5iRdjOj0Ktl1w2vqJP4lZwS1xwCGAhqB7PVDdJU
         ZWuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261236; x=1797866036;
        h=mime-version:content-transfer-encoding:content-type:in-reply-to
         :references:message-id:cc:to:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a6+YJtZWDUvLEXWjZSn5x0eQN3rKqU2iAocUY403w7E=;
        b=redMdNN/3QGfv7wEIJdcd6zaNZJ0MHnjXhN4SGo6x6k+B6G0Cj7Cn9ZYOHpay4hwYv
         O0/BJXwyloYgD9/Lg+V7ig0ySkzQPuZKq70UJG/kIs6Op80GGsgYIZLmOBmXorZrdQV/
         WWxAQbtSS6KO0CGJzexb44NRmdhmxh2Ngwi3N99lUaSHQmYPccQDORLbk8CKpqFw0aEd
         0ZSNGxfjMG9psxizmnJtcjJUrPMPhf3WFQ6Oll1m2FLmdykz95QoVADXYg+5G3QA68h4
         atU8Mubrb44Gx2bnx8ey/LvO8OnJW85Wr8Ts+sH0kzW03JsGSPUWoUEpQSIVjjL1RgPM
         t8kg==
X-Gm-Message-State: AB4q+uH9hM8ErQSdYk1C+yVofL+yvdicsWg+WmSVoNoL+UQ5VntAYSzZ
	QYPuAcABH0lPOXTXfykLdKqpo+RzDIr8ioXVwhExo7l9Ne5o3VmEWnp5
X-Gm-Gg: AZFdTZfZ+7lPGrkUe4RINkX510wM53g6FAaH6LbAIDRJu3FvABNw+CAIWpjqaCgd7Va
	a9xc7r3uvYhtYrUNNE4hy308Ha9vSBYhtpp5DNQ5yqfpi6VMmPK39ARJma9GjyJw6+8i24LVnSR
	NNtdmQM/ImdfHpZDQus7EEKuOwHYpPqhsrgpS8A8siwMN0vu2RjdaFBHtAXuD/RCCmJJlC2GaoE
	OAHlo6GlBMWew88Lv+xXLr7mrGu7MGhxXVpSgUTXW9phUsYJvZ1wI2/A31CLaBZLjvJjnjRcVyl
	bgUcFRPfsywxEn6JbDfESrL5GvwIvhfRdFRjJYMYUQwIfh26QdPbuxBT8dwma9duldwRCgWqiqp
	C+n4SGSDF8Ved0jB/May2g6qMrQBSzboergpDN3hABKgwc4rUDlNbSEr5bmvlt3WfbMVtgSbHt4
	sRqNxNSINCh79HMbsONZss4pxOKD77wLM63Ozv+fViQozBreQE5vqvn1/Uj5U7UeS6W/E/wPsP7
	dy2L3iqbR2m47wUfDwXVMgUpn/4/gmZIoNr7u0+l9QuxRpxsIBtp2BSQjHik0WsiipiCbe++OBv
	CxIqtcok8AjvAho9TBKr4L7w7iNE+IPjtDjw
X-Received: by 2002:a67:e7cc:0:b0:7d9:19e4:3878 with SMTP id
 ada2fe7eead31-7db8e1c0950mr3507455137.20.1797261235908;
        Mon, 14 Dec 2026 07:13:55 -0800 (PST)
Received: from [192.168.68.71] ([2607:fb90:7605:cbc2:8297:551:6287:3547])
        by smtp.gmail.com with ESMTPSA id
 a1e0cc1a2514c-9a1479d7b00sm1980949241.9.2026.12.14.07.13.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:13:55 -0800 (PST)
From: jedace07 <jedacev07@gmail.com>
Date: Mon, 14 Dec 2026 11:11:56 -0400
Subject: [RFC PATCH 1/2] drm/nouveau/gr: Unwind partial firmware loads before
 retrying
To: Lyude Paul <lyude.paul@maintainer.cc>,
    Danilo Krummrich <dakr@kernel.org>
Message-ID: <179726111635.85809.13003716510702649061@gmail.com>
References: <179726111635.85809.18138761194638772466@gmail.com>
In-Reply-To: <179726111635.85809.18138761194638772466@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MailFrom: jedacev07@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: MXLUNP4ZSOIHK75DR3JCHKYQV7WIU5EH
X-Message-ID-Hash: MXLUNP4ZSOIHK75DR3JCHKYQV7WIU5EH
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:32:58 +0000
CC: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/MXLUNP4ZSOIHK75DR3JCHKYQV7WIU5EH/>
Archived-At: 
 <https://lore.freedesktop.org/179726111635.85809.13003716510702649061@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Before gm200_gr_load() can try a second firmware set, it needs to
undo any work from the first attempt. If GPCCS is missing after
FECS loads, ACR rejects the second FECS registration with -EEXIST.
A missing initialization table can leave both Falcons registered
and earlier tables allocated.

Remove each successful registration on the way out and release the
tables loaded by the failed attempt. Propagate conversion errors so
a rejected method table also triggers cleanup. Set gr->firmware only
after the whole set loads.

A host test with two firmware sets and a stubbed ACR registry
reproduced the duplicate when the first set lacked a GPCCS
bootloader. With this change, removing any one of the twelve files
from the first set lets the second set load.

OpenAI Codex identified the retry issue while adding GV100 firmware
selection and generated the patch, test harness and commit message.

Signed-off-by: jedace07 <jedacev07@gmail.com>
---
 .../gpu/drm/nouveau/include/nvkm/subdev/acr.h |  2 +
 .../gpu/drm/nouveau/nvkm/engine/gr/gk20a.c    | 39 ++++++++++++++++---
 .../gpu/drm/nouveau/nvkm/engine/gr/gm200.c    | 20 +++++++---
 .../gpu/drm/nouveau/nvkm/subdev/acr/lsfw.c    |  9 +++++
 4 files changed, 58 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h b/drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h
index 73d2a6ae9..5f06b3e59 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h
@@ -141,6 +141,8 @@ nvkm_acr_lsfw_load_sig_image_desc_v2(struct nvkm_subdev *, struct nvkm_falcon *,
 				     enum nvkm_acr_lsf_id, const char *path,
 				     int ver, const struct nvkm_acr_lsf_func *);
 
+void nvkm_acr_lsfw_remove(struct nvkm_acr *acr, enum nvkm_acr_lsf_id id);
+
 int
 nvkm_acr_lsfw_load_bl_inst_data_sig(struct nvkm_subdev *, struct nvkm_falcon *,
 				    enum nvkm_acr_lsf_id, const char *path,
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gk20a.c b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gk20a.c
index 035ea213f..ea34c92b1 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gk20a.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gk20a.c
@@ -287,19 +287,46 @@ gk20a_gr_load_net(struct gf100_gr *gr, const char *path, const char *name, int v
 
 	ret = load(&blob, ppack);
 	nvkm_blob_dtor(&blob);
-	return 0;
+	return ret;
 }
 
 int
 gk20a_gr_load_sw(struct gf100_gr *gr, const char *path, int ver)
 {
-	if (gk20a_gr_load_net(gr, path, "sw_nonctx", ver, gk20a_gr_av_to_init, &gr->sw_nonctx) ||
-	    gk20a_gr_load_net(gr, path, "sw_ctx", ver, gk20a_gr_aiv_to_init, &gr->sw_ctx) ||
-	    gk20a_gr_load_net(gr, path, "sw_bundle_init", ver, gk20a_gr_av_to_init, &gr->bundle) ||
-	    gk20a_gr_load_net(gr, path, "sw_method_init", ver, gk20a_gr_av_to_method, &gr->method))
-		return -ENOENT;
+	int ret;
+
+	ret = gk20a_gr_load_net(gr, path, "sw_nonctx", ver,
+				gk20a_gr_av_to_init, &gr->sw_nonctx);
+	if (ret)
+		return ret;
+
+	ret = gk20a_gr_load_net(gr, path, "sw_ctx", ver,
+				gk20a_gr_aiv_to_init, &gr->sw_ctx);
+	if (ret)
+		goto err_nonctx;
+
+	ret = gk20a_gr_load_net(gr, path, "sw_bundle_init", ver,
+				gk20a_gr_av_to_init, &gr->bundle);
+	if (ret)
+		goto err_ctx;
+
+	ret = gk20a_gr_load_net(gr, path, "sw_method_init", ver,
+				gk20a_gr_av_to_method, &gr->method);
+	if (ret)
+		goto err_bundle;
 
 	return 0;
+
+err_bundle:
+	vfree(gr->bundle);
+	gr->bundle = NULL;
+err_ctx:
+	vfree(gr->sw_ctx);
+	gr->sw_ctx = NULL;
+err_nonctx:
+	vfree(gr->sw_nonctx);
+	gr->sw_nonctx = NULL;
+	return ret;
 }
 
 #if IS_ENABLED(CONFIG_ARCH_TEGRA_124_SOC) || IS_ENABLED(CONFIG_ARCH_TEGRA_132_SOC)
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gm200.c b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gm200.c
index b5210b31c..cd5455bea 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gm200.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gm200.c
@@ -221,26 +221,34 @@ gm200_gr = {
 int
 gm200_gr_load(struct gf100_gr *gr, int ver, const struct gf100_gr_fwif *fwif)
 {
+	struct nvkm_subdev *subdev = &gr->base.engine.subdev;
 	int ret;
 
-	ret = nvkm_acr_lsfw_load_bl_inst_data_sig(&gr->base.engine.subdev,
-						  &gr->fecs.falcon,
+	ret = nvkm_acr_lsfw_load_bl_inst_data_sig(subdev, &gr->fecs.falcon,
 						  NVKM_ACR_LSF_FECS,
 						  "gr/fecs_", ver, fwif->fecs);
 	if (ret)
 		return ret;
 
-	ret = nvkm_acr_lsfw_load_bl_inst_data_sig(&gr->base.engine.subdev,
-						  &gr->gpccs.falcon,
+	ret = nvkm_acr_lsfw_load_bl_inst_data_sig(subdev, &gr->gpccs.falcon,
 						  NVKM_ACR_LSF_GPCCS,
 						  "gr/gpccs_", ver,
 						  fwif->gpccs);
 	if (ret)
-		return ret;
+		goto err_fecs;
+
+	ret = gk20a_gr_load_sw(gr, "gr/", ver);
+	if (ret)
+		goto err_gpccs;
 
 	gr->firmware = true;
+	return 0;
 
-	return gk20a_gr_load_sw(gr, "gr/", ver);
+err_gpccs:
+	nvkm_acr_lsfw_remove(subdev->device->acr, NVKM_ACR_LSF_GPCCS);
+err_fecs:
+	nvkm_acr_lsfw_remove(subdev->device->acr, NVKM_ACR_LSF_FECS);
+	return ret;
 }
 
 MODULE_FIRMWARE("nvidia/gm200/gr/fecs_bl.bin");
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/lsfw.c b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/lsfw.c
index acb5e1dd4..2008b3de2 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/lsfw.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/lsfw.c
@@ -55,6 +55,15 @@ nvkm_acr_lsfw_get(struct nvkm_acr *acr, enum nvkm_acr_lsf_id id)
 	return NULL;
 }
 
+void
+nvkm_acr_lsfw_remove(struct nvkm_acr *acr, enum nvkm_acr_lsf_id id)
+{
+	struct nvkm_acr_lsfw *lsfw = nvkm_acr_lsfw_get(acr, id);
+
+	if (lsfw)
+		nvkm_acr_lsfw_del(lsfw);
+}
+
 struct nvkm_acr_lsfw *
 nvkm_acr_lsfw_add(const struct nvkm_acr_lsf_func *func, struct nvkm_acr *acr,
 		 struct nvkm_falcon *falcon, enum nvkm_acr_lsf_id id)
-- 
2.56.1

