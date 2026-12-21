Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0DF606A31A
	for <nouveau@archiver.kernel.org>; Tue, 22 Dec 2026 15:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhnU74fV
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 64FAA10E9DD;
	Tue, 22 Dec 2026 15:55:45 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 08B9240AD0;
	Tue, 22 Dec 2026 15:55:23 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797954922;
 b=U3zPHvktxCkXGfLsH4LohAdJt5hAJIHKh46egP6rvahHqkYMYXFdwMN+S/57a3hcgnay6
 PoeWhx78o8KgWigoa/EIt3Xj2Rw5UytDGmXDuNcQA8PJABbyeRxCKwt/WKsR9FSPS6dD8bb
 Zl+eyfsX9uw9X7Oe+hPsWydFOGYAUlG/7jXsTF27HEIuBpQX5FdDa1zYgH+Ebgr+DcMFZpL
 Tet+Zc55WXjHxtkbF7dwdenSoqjWY3oPcbOlh9m2V5LxkInFNnqsFzJikXSC/BIOAc8FQsK
 VPxg0j2h9fxjiQEv0CjmKt3S71QtnsKJt9DC/fWoR4mxq0E8gdIlJihF98hA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797954922; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=vZ0jkshqQQriZvTq4mOdl8IULLBoCXvlUuvUUkGyFhc=;
 b=obyNpVAO7VmqdPtp+AAYu8dOO9xxZ6xP1R3Fmxotj8PflO3f62N8icMYBinhG6epNpjpm
 s5yaD2uPwG7Z050XZvMYXUg252Ljmqeq/6OQiN3Kv2rNrzpBde/jGcvIBSlMIim9ph+SANi
 YNZdk5iedq81JWL3w5tmxfYJ7nhhIKggNd2g7o97V+Gcx7j5Baqs+RgPotyl9RtoWtbIpdi
 dDZAWDg/bIpX6rqP+To4V4nR7w+jfcIlJVH8JmqreAEPiTItqMYdvD0zRDp7xTNxu7bKZWr
 zQEJBS5aLoFhNkWjYR11kdry4/2PwF+sBE1MQyUOElZibbDoycvnHR1yb7AA==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id DCC3040348
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:24 +0000 (UTC)
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com
 [209.85.218.47])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D6EE110EC72
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:19 +0000 (UTC)
Received: by mail-ej1-f47.google.com with SMTP id
 a640c23a62f3a-c566cf8359cso50872166b.0
        for <nouveau@lists.freedesktop.org>;
 Mon, 21 Dec 2026 15:52:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897138; cv=none;
        d=google.com; s=arc-20260327;
        b=hiz1jZTWt+IDjCQZqdhjnSyy1gtR1m+wDNPcIi5MGhw3/z+Ozp4M2/gguJhsD7BdFp
         6CYENqSYSAOSc5Ks3WozPT6Oe2D6RWYayx2IGJHrL67Uy3bJjZ/P7oisMPxoLnn76weD
         QFP+kZ1nAMk1mZxTg0RTlWOyaTO/BpiYwedQyux2Krms+kL2FhGrEG0VrgHsUkDsZ3gO
         x3rJ7OEL4r5+YajBti+KmlTegIJ3lMIcO364J7s1DhtgqSDnitFxj+P6Khg3vQ/fBk52
         o8ITSD1jREKeOnTsn2GTFuSXht0mNYTgdhtAlCgNwslY+38H7vnpCmYF4ANtawsKGEP7
         4Mew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=vZ0jkshqQQriZvTq4mOdl8IULLBoCXvlUuvUUkGyFhc=;
        fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
        b=DiPuahMfDONjqvPF6qZBrusP8zc92/HZcXeJeB0n3xvGZp/y2fTnTt0AHsU1pmRzjn
         rX1VjxZnD51gLW8n7ezAMSFoR3oGb2BPZlNvFxNUBAvCOSrnny0VN8j6dXKdPdYjjMBT
         DtY13lwt5eozy6LeDkB4G62FC9ObNUe1TIZuXZQiOlHruyAQclCYqCC7tZBwHLTMfBUi
         nL5HM2iYADqGkPVZcoHZ4N0KeBDnB+3IgO1ltiXF3eIOEXQhYrx2CCR6bnCYJ2I7efk0
         qP416RpXNDmGZQY/3YZag/LDfJebX5q+kUT/F8cTNL6lh93BJ9JVCQYk2G2sDO73jR4C
         CpYg==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897138; x=1798501938;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vZ0jkshqQQriZvTq4mOdl8IULLBoCXvlUuvUUkGyFhc=;
        b=GhnU74fV8NcNYYawG1iCt6hs+cFXF7ssPA5L+WhINO5pZ7g3CwAy0pTq6sp2VVk9DX
         WxSYvG4hEH4QwW14UCT7TBqZODxbKK2DgjnHOZEzORXGY0vtg3s/9MolVaqVC/Z8+rhY
         Q8noqq8Urt/nL9lcCq3KvG3ZkGjs2W4dSVVdWMNh/pC4/rsNL0QJUQJS40r9y3Zs1q5/
         Unrac0AccYDf4N9NKn5bDE99FWK3chZU9EtMErjPSRgAIAHSzBHyEhCkSQ7La0g64UNm
         AyNne9tOnFql2dWiKEwNxrZZlFgq8kkczD/eJKFB6brlOKxgfQ135zmQg95tg8TxAb5E
         3FzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897138; x=1798501938;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vZ0jkshqQQriZvTq4mOdl8IULLBoCXvlUuvUUkGyFhc=;
        b=Y7MEwG+uDJAQwJVsmxjqAClIBpZAo+qdJMelQbfiOB2Gv026wAMHutlvqS8fPLCzRR
         r4LiQO5zu9b0zbK/zV7DrwwNDv5Plx3MpubfEexiSaLLzp/Q0NLkKgsNU8thv2upSt7F
         XuzWRZNkhW7zRb4YTRiv4eaqmEU9CKcQZL/QKvv+1pZdehiWtYw2vuW3T9UrJWdETn2t
         3zQ1b4tMEki2+jC0InyDrnqngZZ4xuSsKqiWYFsFxg5yFeXCpvsne4w8X49jA8awvoJ9
         ketVVtg/NpWI8cpWOIJ3uPx3s6I+C6jtcjIMggcA4PjbwSm+7PxKlwYFDTAZkbWsGDRX
         Y2+g==
X-Gm-Message-State: AB4q+uHmLhG4TQ0u2FjX4aohcy3R+44znUZgP9nDqj8BKqQFZVie/phV
	Lyka3ogh8eJuZ8X7CqcfR4soBxAChVgmPtnloCfKBHXYSelkUT3YDgcOLlS0dRBdC2ZjHMEXa9x
	jUIMGRG2FT2EAepPB5SuShQ+tVPmLvgLX1g==
X-Gm-Gg: AZFdTZc9w8n/D4EhLptP6ymvrB/KcaROiP0P4nZOu3V38e1kmUEL7fqJarcwTHIQRsd
	zDPIkWzXsy8Ox9sv3N7qidxVq2pTqGiPlEjnILCg8goGgEyccAIIAEO+Mu0ZifSBa61XjO+X1HM
	oIKYQGJyEIaJNzt1Vq6XVH9vxxEO9wnxbY6Buk0wqDkFX/It7uQYWX+Br83/S2wEDyebP5IdakJ
	Xz86vFb1FFkh8bfsQk2dI3E1sRA6vT6GRlHyEiCyjsDDG7r8BoFwpaUGAeNAHHYS7TFB+pYQ8iM
	1H3A8Hycg7MXIY9Wn0b4/kTKYGcqJDsr3ey85Ws9T1NRlc4DGOZqO6AqYDa56HOn8tAWfG/A+9p
	nlkZ3mcfYJO6GpU5a8f5Y7iLPvom3MDPKS/8bjvxUt19kXdKehCcJ48TKNm8=
X-Received: by 2002:a17:907:728b:b0:c55:dc4a:c2c8 with SMTP id
 a640c23a62f3a-c59ea8258b6mr5860466b.38.1797897138195; Mon, 21 Dec 2026
 15:52:18 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 15:52:16 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:52:16 -0800
X-Gm-Features: Aa3M54qeRw8l_EvdWkwVPQsLjyLNvg4h2Pm8XQDX8YjWGMlxNtOkpcnjqEXw124
Message-ID: 
 <CAG_2M598Psmyvdi85_rvv+DqfzuVPWCqeY-KefUJT7CBBapETA@mail.gmail.com>
Subject: [RFC PATCH 05/13] drm/nouveau: extend GK107 engine state diagnostics
To: nouveau@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-MailFrom: john3909@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: 7DZSFDS227F5ENOLYVQSSMQUJ7E5LH4Q
X-Message-ID-Hash: 7DZSFDS227F5ENOLYVQSSMQUJ7E5LH4Q
X-Mailman-Approved-At: Tue, 22 Dec 2026 15:55:18 +0000
CC: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/7DZSFDS227F5ENOLYVQSSMQUJ7E5LH4Q/>
Archived-At: 
 <https://lore.freedesktop.org/CAG_2M598Psmyvdi85_rvv+DqfzuVPWCqeY-KefUJT7CBBapETA@mail.gmail.com/>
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

Extend paired snapshots with GPU engine and mapping state for
correlation with rendering corruption after wake.

Signed-off-by: John Syne <john3909@gmail.com>
---
 .../drm/nouveau/nouveau_suspend_snapshot.c    | 156 +++++++++++++++++-
 1 file changed, 148 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
b/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
index 42c5e47..fc2dc31 100644
--- a/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
+++ b/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
@@ -8,6 +8,14 @@
 #include <core/subdev.h>
 #include <subdev/instmem.h>
 #include <subdev/ltc.h>
+#include <subdev/fb.h>
+#include <engine/disp.h>
+#include <engine/fifo.h>
+#include "nvkm/engine/gr/gf100.h"
+#include "nvkm/engine/fifo/runl.h"
+#include "nvkm/engine/fifo/runq.h"
+#include "nvkm/engine/fifo/cgrp.h"
+#include "nvkm/engine/disp/head.h"

 #include "nouveau_drv.h"
 #include "nouveau_uvmm.h"
@@ -49,8 +57,10 @@ static const u32 gk107_registers[] = {
 	0x400100, 0x400108, 0x400110, 0x400118, 0x40060c,
 	0x400700, 0x400704, 0x400708, 0x404000, 0x404600,
 	0x405840, 0x40601c, 0x407020, 0x408030, 0x408850,
-	0x408958, 0x409604, 0x409800, 0x409804, 0x409808,
+	0x408958, 0x409604, 0x409614, 0x409800, 0x409804, 0x409808,
 	0x40980c, 0x409810, 0x409814, 0x40981c, 0x409b00, 0x409c18,
+	0x400500, 0x418880, 0x418888, 0x41888c, 0x418890, 0x418894,
+	0x4188a4, 0x4188b4, 0x4188b8, 0x419cc0, 0x419eb4, 0x100800,
 	/* Display configuration for head zero; other live heads below. */
 	0x616548, 0x616588, 0x61658c, 0x616610, 0x616618,
 	0x616620, 0x616624, 0x616798, 0x6167a4,
@@ -124,6 +134,122 @@ snapshot_gpuva(struct nouveau_drm *drm, struct
seq_buf *buf)
 	mutex_unlock(&drm->clients_lock);
 }

+static void
+snapshot_memory(struct seq_buf *buf, const char *name, struct nvkm_memory *mem)
+{
+	if (mem)
+		seq_buf_printf(buf, "kernel-memory %s addr=%llx size=%llu\n",
+			       name, nvkm_memory_addr(mem), nvkm_memory_size(mem));
+}
+
+static void
+snapshot_graphics(struct nvkm_device *device, struct seq_buf *buf)
+{
+	struct gf100_gr *gr;
+	unsigned int gpc, tpc, rop, i;
+	static const u32 gpc_regs[] = {
+		0x0420, 0x0434, 0x0438, 0x043c, 0x0824, 0x0900,
+		0x0910, 0x0914, 0x0918, 0x1028, 0x2608, 0x2c90,
+	};
+	static const u32 tpc_regs[] = {
+		0x005c, 0x0084, 0x0224, 0x0430, 0x048c, 0x0508, 0x0648, 0x0650,
+	};
+
+	if (!device->gr || !device->gr->engine.subdev.use.enabled)
+		return;
+	gr = gf100_gr(device->gr);
+	seq_buf_printf(buf, "graphics gpcs=%u tpcs=%u rops=%u
context-size=%u zcull-size=%u\n",
+		       gr->gpc_nr, gr->tpc_total, gr->rop_nr, gr->size, gr->size_zcull);
+	snapshot_memory(buf, "gr-pagepool", gr->pagepool);
+	snapshot_memory(buf, "gr-bundle", gr->bundle_cb);
+	snapshot_memory(buf, "gr-attribute", gr->attrib_cb);
+	snapshot_memory(buf, "gr-unknown", gr->unknown);
+	for (gpc = 0; gpc < gr->gpc_nr; gpc++) {
+		seq_buf_printf(buf, "gpc %u tpcs=%u ppcs=%u mask=%x\n",
+			       gpc, gr->tpc_nr[gpc], gr->ppc_nr[gpc], gr->ppc_mask[gpc]);
+		for (i = 0; i < ARRAY_SIZE(gpc_regs); i++)
+			snapshot_register(device, buf, GPC_UNIT(gpc, gpc_regs[i]));
+		for (tpc = 0; tpc < gr->tpc_nr[gpc]; tpc++)
+			for (i = 0; i < ARRAY_SIZE(tpc_regs); i++)
+				snapshot_register(device, buf, TPC_UNIT(gpc, tpc, tpc_regs[i]));
+	}
+	for (rop = 0; rop < gr->rop_nr; rop++) {
+		snapshot_register(device, buf, ROP_UNIT(rop, 0x070));
+		snapshot_register(device, buf, ROP_UNIT(rop, 0x144));
+	}
+}
+
+static void
+snapshot_fifo(struct nouveau_drm *drm, struct seq_buf *buf)
+{
+	struct nvkm_device *device = drm->nvkm;
+	struct nvkm_fifo *fifo = device->fifo;
+	struct nvkm_runl *runl;
+	struct nvkm_runq *runq;
+	unsigned int i;
+
+	if (!fifo || !fifo->engine.subdev.use.enabled)
+		return;
+	for (i = 0; i < min_t(unsigned int, drm->chan_total, 4096); i++)
+		snapshot_register(device, buf, 0x800004 + i * 8);
+
+	nvkm_runq_foreach(runq, fifo) {
+		snapshot_register(device, buf, 0x003080 + runq->id * 4);
+		snapshot_register(device, buf, 0x002390 + runq->id * 4);
+		snapshot_register(device, buf, 0x040120 + runq->id * 0x2000);
+		snapshot_register(device, buf, 0x040148 + runq->id * 0x2000);
+		snapshot_register(device, buf, 0x04014c + runq->id * 0x2000);
+	}
+	nvkm_runl_foreach(runl, fifo) {
+		struct nvkm_engn *engn;
+		struct nvkm_cgrp *cgrp;
+
+		mutex_lock(&runl->mutex);
+		seq_buf_printf(buf, "runlist %d channels=%d groups=%d blocked=%d
offset=%u changed=%d\n",
+			       runl->id, runl->chan_nr, runl->cgrp_nr,
+			       runl->blocked, runl->offset, atomic_read(&runl->changed));
+		snapshot_register(device, buf, 0x002284 + runl->id * 8);
+		nvkm_runl_foreach_engn(engn, runl) {
+			if (engn->engine->subdev.type != NVKM_ENGINE_SW)
+				snapshot_register(device, buf, 0x002640 + engn->id * 8);
+		}
+		nvkm_runl_foreach_cgrp(cgrp, runl) {
+			struct nvkm_chan *chan;
+
+			seq_buf_printf(buf, "group %d:%d channels=%d recovery=%d name=%s\n",
+				       runl->id, cgrp->id, cgrp->chan_nr, atomic_read(&cgrp->rc),
cgrp->name);
+			nvkm_cgrp_foreach_chan(chan, cgrp)
+				seq_buf_printf(buf, "channel %d:%d runq=%d inst=%llx userd=%llx
blocked=%d errored=%d name=%s\n",
+					       runl->id, chan->id, chan->runq,
+					       chan->inst ? chan->inst->addr : 0,
+					       chan->userd.mem ? nvkm_memory_addr(chan->userd.mem) +
chan->userd.base : 0,
+					       atomic_read(&chan->blocked), atomic_read(&chan->errored),
chan->name);
+		}
+		mutex_unlock(&runl->mutex);
+	}
+}
+
+static void
+snapshot_display(struct nvkm_device *device, struct seq_buf *buf)
+{
+	struct nvkm_head *head;
+	static const u32 head_regs[] = {
+		0x616548, 0x616588, 0x61658c, 0x616610, 0x616618,
+		0x616620, 0x616624, 0x616798, 0x6167a4,
+	};
+	unsigned int i;
+
+	if (!device->disp || !device->disp->engine.subdev.use.enabled)
+		return;
+	list_for_each_entry(head, &device->disp->heads, head) {
+		seq_buf_printf(buf, "head %d htotal=%u vtotal=%u hz=%u depth=%u\n",
+			       head->id, head->arm.htotal, head->arm.vtotal,
+			       head->arm.hz, head->arm.or.depth);
+		for (i = 0; i < ARRAY_SIZE(head_regs); i++)
+			snapshot_register(device, buf, head_regs[i] + head->id * 0x800);
+	}
+}
+
 static void
 snapshot_live(struct nouveau_drm *drm, struct seq_buf *buf)
 {
@@ -132,6 +258,8 @@ snapshot_live(struct nouveau_drm *drm, struct seq_buf *buf)
 	struct nvkm_subdev *subdev;
 	struct nvkm_ltc *ltc = device->ltc;
 	u32 i, val;
+	bool gr_enabled = device->gr && device->gr->engine.subdev.use.enabled;
+	bool fifo_enabled = device->fifo && device->fifo->engine.subdev.use.enabled;

 	seq_buf_printf(buf, "device chipset=%x revision=%x pci_power=%d
bus_master=%u\n",
 		       device->chipset, device->chiprev, pdev->current_state,
pdev->is_busmaster);
@@ -141,14 +269,26 @@ snapshot_live(struct nouveau_drm *drm, struct
seq_buf *buf)

 		seq_buf_printf(buf, "pci %03x %08x status=%d\n", i, val, ret);
 	}
-	for (i = 0; i < ARRAY_SIZE(gk107_registers); i++)
-		snapshot_register(device, buf, gk107_registers[i]);
+	for (i = 0; i < ARRAY_SIZE(gk107_registers); i++) {
+		u32 addr = gk107_registers[i];

-	/* Kepler has a 4096-entry PFIFO channel control table. The
-	 * second word is explicitly read/modified/written by the driver.
-	 */
-	for (i = 0; i < min_t(unsigned int, drm->chan_total, 4096); i++)
-		snapshot_register(device, buf, 0x800004 + i * 8);
+		if (addr >= 0x400000 && addr < 0x600000 && !gr_enabled)
+			continue;
+		if (addr >= 0x002000 && addr < 0x003000 && !fifo_enabled)
+			continue;
+		if (addr >= 0x600000)
+			continue; /* Display heads are captured individually below. */
+		snapshot_register(device, buf, addr);
+	}
+	snapshot_graphics(device, buf);
+	snapshot_fifo(drm, buf);
+	snapshot_display(device, buf);
+	if (device->fb) {
+		snapshot_memory(buf, "fb-mmu-read", device->fb->mmu_rd);
+		snapshot_memory(buf, "fb-mmu-write", device->fb->mmu_wr);
+		seq_buf_printf(buf, "fb page=%u flush-page=%llx\n", device->fb->page,
+			       (u64)device->fb->sysmem.flush_page_addr);
+	}

 	list_for_each_entry(subdev, &device->subdev, head)
 		seq_buf_printf(buf, "subdev %s enabled=%u initialized=%u references=%u\n",
-- 
2.55.0
