Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12AA606A322
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 16:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3SxqNx6
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id AF0E010EE2D;
	Sun,  6 Dec 2026 16:03:10 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 036A240564;
	Sun, 06 Dec 2026 16:03:04 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796572983;
 b=W4B+/3UyGdpSr2HO1g718YH/dmi7lJH8sWq2LXfcRkvwsSRwmGk8AkFmxwKaW/pJzUxRf
 dheAm0NhcVYwyAIe4bPSSBkvCb5Mhck15BltbdgIIJlJjivU0TJXL3FBDnhxRcNm7Nbvr+K
 o6PDIITTkLxza53on0zbeIh/iXWa2DoS6W6EqUuBXIZRQmFZnAuN02G9pEOEMuL9lTUYUXj
 qa+39As6q9ei3dKxodSZdII4IcToMuZsfv5tAhOBMLJhoy8jddLFH1Drlqk0owmTOB62hU9
 JmHSiHW3a1QozdAHbOF08ibuuyh8d2AZPAmoQkQV1BKMlNTEU10pm06+6TaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796572983; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=/qVBuLMVjpxuxPwbriYPnsIvDFt8Rr2Ms+pgnahFH90=;
 b=jDn30FZPmMW9588LVP/KLvi4QIvBDTEPbzAPQP8CA++vxRDx+ElpCV5o1/b0p534kqN3P
 lLXOR42aIiZ/IfBC6zhjOQvOe4i/byA5uCJRhfXOs8PpE6ftDhlsyxFmXu08JfE2QmdhV4u
 w8ZEosj1w+6hCRsQEUXtJdrmj3bs5bhPkc/SxeYmVPV+EcMgjK3lZpxHmrdCmv/QBKWwIli
 S+woDp/IzfkwLscKlRHGbQC4jlcHAzIxjJ+mFevNqgw5ujZXxhySYL5mNrf/6R20yx48+lo
 iP8uganXmNbXyYQqUrTA2CGzZ91cqTA8fPhgOG5W9sFsZ8T8jgfN9z00JX/w==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id F0083404D5
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 16:03:00 +0000 (UTC)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E96CC10EA39
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 16:02:55 +0000 (UTC)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-387486ad5abso4196253eec.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 08:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572975; x=1797177775;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/qVBuLMVjpxuxPwbriYPnsIvDFt8Rr2Ms+pgnahFH90=;
        b=z3SxqNx6/BA5ndDtle5SIJ0jXZRCBEv5gSCiIlyo1vTtcmbRI6+JK+h4GDB8NGEZCx
         7DuGyuIEw/uAiQNbT0rDsvxTrVxhD1oehzJRIbNmytXU6lWCvzlw5nTzbdtQI0IYb3bZ
         QJrUCnrofrAZyl984bq9wk0M46La63RlGejWUtKv1oYSohjPBUmdQg7zRGXDPG5iipOv
         DjO2VGseG13OjugCYsZYISfb5ooMJJKQNQ3p2yjrwBTHrC0VX4X96XBKhKa5YycdOlJ9
         Nlph+eDHSk5C3S+OTlLmr57eCibTfT2KK0JdW10IMEVAu97AZXCcDIqzlSYHd76yvMwa
         CZcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572975; x=1797177775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/qVBuLMVjpxuxPwbriYPnsIvDFt8Rr2Ms+pgnahFH90=;
        b=oamaZwqEMaXtrCjyTOkAKswDGIoY8DPCNKX6MdJU5BeJmAgeYAErJBeV8maSylflmB
         9HcW5PI6xobB61uPhzUj0YSRJQF3Scp+dVIz5J62fmjVi+SWrSctu7StV9wH0ez8ShMd
         hi5a75w6uRlWd8rV7Zf70oXLktC63BYmMRX26pcKjAbKRk+fefs9lIP3AAUajxHXdnzq
         eLXgqdle+FfJDt4+xoMhqWibY5tcyygLu9ASA2FlC0v8MWjYcHSLC9utwbCYViu87yC1
         Xo3eVUjdia/EcH7X4W+6wQ1EAasEaSNYvlJFOZh+BrIiycYmI3w0Vq6GnfpAN3INiGVl
         d63A==
X-Forwarded-Encrypted: i=1;
 AL+hErHcGu/gGGF7xEghdBOxw21tqwdjfFxSlmOqnhVOaWizuiHFKkBhpBRK/SRaqr+hYisEakI/b7S2@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGDYpRH2LsiYD7TmBawc7cHgl3tUPfXX8zpZuiaJbaSduL16VhU
	t3lqjZ2NB2oxDlCvJ7ICnm5JWYBPPSt/nLFTPOuegCjm7igPNFFBlNf3
X-Gm-Gg: AZFdTZdLLRrMuDqY46TLX5FnNe6nhqEB7qgoBiQmD4NYhjoPm9cRLOqt88IMQ9Grc9o
	8FuFrKYJjKTrNBzrxrCbuxXdPSNm0Ecx+HlVGJDfS9zrHmmMS3Yr2ekPcr9zouYMA8O2C82ttJl
	1Ei8V0FCYT/Hi+OrOjgd5sT7sKKPz31ZpJ85RqDqABAEVcLp6uAXk7FEr3BUUpF4uP73Oca5sat
	B0yjtDsaFsaV4eL32d5D0JDxUCQEHZF2UYUV5nKmTncyfamG68oGzNkqRLwk7g7RXBEqdlGDePB
	6S66mk4uVJ/qX1QlwwaWasaK8Zm9H3HLBu0z13goiX79EqNPw7R47JvpbLcEz/HSCPFK1UsH6Gh
	ZjljjrGxJL2NBvlqW/7hgiE2fFiUmtZeyEYKYs6URi3+yBKntFQiqcGEcz1aSLSi4mjIMzt86cw
	tM0ASv0dDmo0DmVzXq7R5jL/6Gsy1yGY96bvoODkufRnQIXYGXnXkWpEe0fP45YVR1vKT208GgH
	K1iQYfit5PSjZphtzNZe589p5cuAmGCQy25+xuX5UeUGiNwb1Ff0FxDb73NYUw2G+EY8eo8s1uz
	OcTpkn/kP3EQk8+hCU2TGczAz/N3C/TA7BEDa4U9koXfRg466n/+E1iY6nw=
X-Received: by 2002:a05:7300:56a7:b0:374:ba43:ae2e with SMTP id
 5a478bee46e88-38752162d3cmr8896927eec.14.1796572974907;
        Sun, 06 Dec 2026 08:02:54 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875207adecsm35775940eec.3.2026.12.06.08.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:02:54 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v3 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for
 head timing readback
Date: Sun,  6 Dec 2026 13:02:44 -0300
Message-ID: <20261206160245.108965-2-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
References: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
 <20261206160245.108965-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: TY2SNVL5JKKZYXUI33AD5VDPDKZOIKOW
X-Message-ID-Hash: TY2SNVL5JKKZYXUI33AD5VDPDKZOIKOW
X-MailFrom: muniquefeitoz4@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Munique Feitoza <muniquefeitoz4@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/TY2SNVL5JKKZYXUI33AD5VDPDKZOIKOW/>
Archived-At: 
 <https://lore.freedesktop.org/20261206160245.108965-2-muniquefeitoz4@gmail.com/>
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

Add NVIF_HEAD_V0_STATE and nvif_head_state() to expose the hardware head
timings and pixel clock already read by nvkm_head_func.state() to the
DRM client layer.

Widen nvkm_head_state.hz to 64 bits for Blackwell+ clocks, mask and
apply the ADJ1000DIV1001 bit in gf119_head_state()/gv100_head_state(),
and drop the spurious WARN_ON(1) on valid non-18/24/30-bit PIXEL_DEPTH
encodings during firmware readout.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/include/nvif/head.h   | 13 ++++++++++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h | 17 +++++++++++++
 drivers/gpu/drm/nouveau/nvif/head.c           | 24 ++++++++++++++++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  1 -
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  6 +++--
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  6 +++--
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  2 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  | 25 +++++++++++++++++++
 8 files changed, 88 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvif/head.h b/drivers/gpu/drm/nouveau/include/nvif/head.h
index 3ec36999e9560d..387db1fe907cd2 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/head.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/head.h
@@ -18,6 +18,19 @@ nvif_head_id(struct nvif_head *head)
 	return head->object.handle;
 }
 
+struct nvif_head_state {
+	u64 hz;
+	u16 htotal;
+	u16 hsynce;
+	u16 hblanke;
+	u16 hblanks;
+	u16 vtotal;
+	u16 vsynce;
+	u16 vblanke;
+	u16 vblanks;
+};
+
+int nvif_head_state(struct nvif_head *head, struct nvif_head_state *state);
 int nvif_head_vblank_event_ctor(struct nvif_head *, const char *name, nvif_event_func, bool wait,
 				struct nvif_event *);
 #endif
diff --git a/drivers/gpu/drm/nouveau/include/nvif/if0013.h b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
index 6756c7467ae4ef..39feafd1fed479 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/if0013.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
@@ -16,6 +16,7 @@ union nvif_head_event_args {
 };
 
 #define NVIF_HEAD_V0_SCANOUTPOS 0x00
+#define NVIF_HEAD_V0_STATE      0x01
 
 union nvif_head_scanoutpos_args {
 	struct nvif_head_scanoutpos_v0 {
@@ -32,4 +33,20 @@ union nvif_head_scanoutpos_args {
 		__u16 hline;
 	} v0;
 };
+
+union nvif_head_state_args {
+	struct nvif_head_state_v0 {
+		__u8  version;
+		__u8  pad01[7];
+		__u64 hz;
+		__u16 htotal;
+		__u16 hsynce;
+		__u16 hblanke;
+		__u16 hblanks;
+		__u16 vtotal;
+		__u16 vsynce;
+		__u16 vblanke;
+		__u16 vblanks;
+	} v0;
+};
 #endif
diff --git a/drivers/gpu/drm/nouveau/nvif/head.c b/drivers/gpu/drm/nouveau/nvif/head.c
index f00e01d232db43..e751f73e56f2df 100644
--- a/drivers/gpu/drm/nouveau/nvif/head.c
+++ b/drivers/gpu/drm/nouveau/nvif/head.c
@@ -26,6 +26,30 @@
 #include <nvif/class.h>
 #include <nvif/if0013.h>
 
+int
+nvif_head_state(struct nvif_head *head, struct nvif_head_state *state)
+{
+	struct nvif_head_state_v0 args;
+	int ret;
+
+	args.version = 0;
+
+	ret = nvif_object_mthd(&head->object, NVIF_HEAD_V0_STATE, &args, sizeof(args));
+	if (ret)
+		return ret;
+
+	state->hz      = args.hz;
+	state->htotal  = args.htotal;
+	state->hsynce  = args.hsynce;
+	state->hblanke = args.hblanke;
+	state->hblanks = args.hblanks;
+	state->vtotal  = args.vtotal;
+	state->vsynce  = args.vsynce;
+	state->vblanke = args.vblanke;
+	state->vblanks = args.vblanks;
+	return 0;
+}
+
 int
 nvif_head_vblank_event_ctor(struct nvif_head *head, const char *name, nvif_event_func func,
 			    bool wait, struct nvif_event *event)
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
index d0360610f9fad3..96c62063dd154e 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
@@ -119,7 +119,6 @@ gb202_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	case 1: state->or.depth = 18; break;
 	default:
 		state->or.depth = 18;
-		WARN_ON(1);
 		break;
 	}
 }
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
index 83a1323600ae78..c8123382b53c44 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
@@ -438,7 +438,10 @@ gf119_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	data = nvkm_rd32(device, 0x640420 + hoff);
 	state->vblanks = (data & 0xffff0000) >> 16;
 	state->hblanks = (data & 0x0000ffff);
-	state->hz = nvkm_rd32(device, 0x640450 + hoff);
+	data = nvkm_rd32(device, 0x640450 + hoff);
+	state->hz = data & 0x7fffffff;
+	if (data & BIT(31))
+		state->hz = DIV_ROUND_CLOSEST_ULL(state->hz * 1000, 1001);
 
 	data = nvkm_rd32(device, 0x640404 + hoff);
 	switch ((data & 0x000003c0) >> 6) {
@@ -448,7 +451,6 @@ gf119_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	case 0: state->or.depth = 18; break; /*XXX: "default" */
 	default:
 		state->or.depth = 18;
-		WARN_ON(1);
 		break;
 	}
 }
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
index 0608266188d3ea..f6250220c9d1bb 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
@@ -282,7 +282,10 @@ gv100_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	data = nvkm_rd32(device, 0x682070 + hoff);
 	state->vblanks = (data & 0xffff0000) >> 16;
 	state->hblanks = (data & 0x0000ffff);
-	state->hz = nvkm_rd32(device, 0x68200c + hoff);
+	data = nvkm_rd32(device, 0x68200c + hoff);
+	state->hz = data & 0x7fffffff;
+	if (data & BIT(31))
+		state->hz = DIV_ROUND_CLOSEST_ULL(state->hz * 1000, 1001);
 
 	data = nvkm_rd32(device, 0x682004 + hoff);
 	switch ((data & 0x000000f0) >> 4) {
@@ -291,7 +294,6 @@ gv100_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	case 1: state->or.depth = 18; break;
 	default:
 		state->or.depth = 18;
-		WARN_ON(1);
 		break;
 	}
 }
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h b/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
index 5976498da90947..bc244b56bf9d68 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
@@ -20,7 +20,7 @@ struct nvkm_head {
 		u16 vsynce;
 		u16 vblanke;
 		u16 vblanks;
-		u32 hz;
+		u64 hz;
 
 		/* Prior to GF119, these are set by the OR. */
 		struct {
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
index f072cec1604028..4181713fabb6f7 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
@@ -71,6 +71,30 @@ nvkm_uhead_mthd_scanoutpos(struct nvkm_head *head, void *argv, u32 argc)
 	return 0;
 }
 
+static int
+nvkm_uhead_mthd_state(struct nvkm_head *head, void *argv, u32 argc)
+{
+	union nvif_head_state_args *args = argv;
+
+	if (argc != sizeof(args->v0) || args->v0.version != 0)
+		return -ENOSYS;
+
+	if (!head->func->state)
+		return -EOPNOTSUPP;
+
+	head->func->state(head, &head->arm);
+	args->v0.hz      = head->arm.hz;
+	args->v0.htotal  = head->arm.htotal;
+	args->v0.hsynce  = head->arm.hsynce;
+	args->v0.hblanke = head->arm.hblanke;
+	args->v0.hblanks = head->arm.hblanks;
+	args->v0.vtotal  = head->arm.vtotal;
+	args->v0.vsynce  = head->arm.vsynce;
+	args->v0.vblanke = head->arm.vblanke;
+	args->v0.vblanks = head->arm.vblanks;
+	return 0;
+}
+
 static int
 nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv, u32 argc)
 {
@@ -78,6 +102,7 @@ nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv, u32 argc)
 
 	switch (mthd) {
 	case NVIF_HEAD_V0_SCANOUTPOS: return nvkm_uhead_mthd_scanoutpos(head, argv, argc);
+	case NVIF_HEAD_V0_STATE:      return nvkm_uhead_mthd_state(head, argv, argc);
 	default:
 		return -EINVAL;
 	}
-- 
2.56.1

