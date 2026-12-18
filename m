Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626DD606A32F
	for <nouveau@archiver.kernel.org>; Sat, 19 Dec 2026 16:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilhsl32Z
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4ABF110F374;
	Sat, 19 Dec 2026 16:39:40 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 19E2440707;
	Sat, 19 Dec 2026 16:39:36 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797698375;
 b=BB10oM3Ua2S9Ungw4nVaJqrfoU+6xAyEvoLFjrUTzh55mfhc2fId3r6XJIbNlJVOrqUS4
 Y8WkNZjp5rvy7MwgRpTKR47Yqa/2Cw9Rr1jQAakhP9Nkt8nO5FPTXMnx1JGI7GyyCByhyNC
 5TenHz85A/bOu9EX3293OWSDkPBohdYnYCIXhXQNWvN21CtNNch6Qxgmx0inxbJSC20IGGn
 RczOrKIqb8y+hQbAkQrfRvCyATmnziP8FEafg1dYYpcYNJKZ1hRWUsz2Okktp+7jiQ0N3mv
 taSfCz/vHw5Kunss2EATCeqYEswN+XrpguFCF4I6n3aN71lARpM1CPixKRVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797698375; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=KXX1vmqoV3lcIMvaU5ChK1f216Ln/E2vrCe01F774AY=;
 b=WcYROjaZ333GM4R/owYvH8lAxXthzHioKJG0JMkNf3WFYWxyzoSmhwaGEej+42/fVu/Et
 PX7SWozW0GFUsaj/9hTftjQRQeThnUsfDdytHuk4rHQbHTuO9EIxHzrt7D8/OrgtNaJU4zy
 z6VPxQKjYasFsIh+kZwYpJfUN/pbO3nhA1K9gpyiPdGOLgpdydF7BjsMUIQ6pkWRDBG3XS/
 5EfZAtbpuJfvTB6BWhpI8vkjNp7WBv0CVwLGApimccCrFVN2/Nu7HlWfe3ObaLgXoUxVe8n
 6j9wSx+Olco+ZbsRqkW1GCTrNppSVZCrGcwNwtG5lTQX74s+0UST0EI9jyhw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 370D940348
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 21:51:44 +0000 (UTC)
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com
 [209.85.208.44])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3171A10E78B
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 21:51:39 +0000 (UTC)
Received: by mail-ed1-f44.google.com with SMTP id
 4fb4d7f45d1cf-6b86fcbd647so1624789a12.1
        for <nouveau@lists.freedesktop.org>;
 Fri, 18 Dec 2026 13:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797630697; x=1798235497;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KXX1vmqoV3lcIMvaU5ChK1f216Ln/E2vrCe01F774AY=;
        b=ilhsl32ZXwqZI9nach6AEBBpC5RKPY4OC2Y3rxWyiNmIRMMLZAKeRMivmCzor7PgoL
         tg2p3EHhbv0NOdpeMA+7CEc8DiyHUjdyEmwVaw6VdVd2W4YN7QiC2lMKtAY31PjDQtGd
         MM+6IP6t9ZT22Z1RP3/k+InT9LnAx6IKA6xnzg2YU57qOYosz16l+NeKx4LyXXYLcqa8
         GljYoHhdaHAW2NozVth1C4UeS/KnrlenvNxOisKTCa85rMwsrEakXv5xRSjxDiqLNETH
         h/FpbC6yv3sO0NQ9NpHGpKiCyxFuWDKM7lQjxduAvTW+tf6jv3IwHqww7G4Y8l3PbhYt
         sd3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630697; x=1798235497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KXX1vmqoV3lcIMvaU5ChK1f216Ln/E2vrCe01F774AY=;
        b=BTrgs+ZGZvoZw7YNTfrLFtj9YwJlgPtk52lgHIDHvlYPbFLYxPF6y7xzlYwis55Y1V
         bjvQcoLxvxbWzcDrzNYa7hUQ+rp1QaPqendM/QfjRXr+C3oDoqxn6UTc3W0Wp/GjXU4C
         8jhkYdPWiPxS8QfRz7/hg3y50lKmz7F+0qIINTl3VkZFJvoZE9tZvw/K3OT0Kv2uNGQU
         Hf/5M1WR0zr0qd5LOrdbqk9+6YRoRGn8TeTjIjGOUjQZfsUGSrMgBBjC49M9h0Rs4yqh
         ozAn+SfZAtmKAgxMh89VSQlFD/hn/y884M5bkWEf11uiCQ/6diPE9IGr1s1+EDtGxwNn
         VXUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEnfE9t4NrUs8luhHGiV0Z2K3+q7esE0JpQviLEzJVKIHgJVaUjkXkHDdmOES+xpYT/omGVyOdZ@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH7sqxQMbNz0G9eDGkMdTAGgVAb+Vy7nWnKt0UDcopTNh3VHe87
	11pnhNrecdl3DxW65j1Ah0yg98a6+wYfzuEH06Z6sUcwlhWt8k+xbrAU
X-Gm-Gg: AZFdTZfHlg4BNskUc3BaWpraA9OOK5oIXarrWGOxxVTPQHAiv+z45Uesokido+/N7tw
	+oGIK3BX/za2J/gZG2h+h/eYL5qZ4UcVmAGOCM8JIaUGVAakM44xMndJn+scIGO6urZPc99hKu9
	gVqqzVXeNA/HEE2quse1opjVb0qAyIF80eYdrva0jWmWD2h7acLyRZIF0GRctVTPn2EDW2/EyLg
	qPnfc1vh8XcUSqTrKF7UwEI5jAmKK9QGtSUfkJakOSs19/6bfw1pXub3Rw/V0CuYxozj89obMFV
	gYllPGRl7APczvoj0WArGEu2upiUrpcFJWphL+1jk6mr/kPhnMnk9Tnmej32S0tLjVBnnYoGi1t
	/mUEs3BRJEdJNMX5rIHPi/DEBtqS5REgO2ruYDiZjXx3b7KnOWoT6WytqpV2W/nq9pcHnV42Yg1
	H4JQn9t38MFExEyXYEESPdIdK48515TtgMDe5f547TASx9lf31Eve24yUaf4ZceUS2HgniLrMTl
	Cj1AZtuGbLgWiCUX4PrPUt8KuyCtLnDQid/oFC1ERHslIx/zD6qdBJ2IPgxbK8r2uZSItpUB+HF
	P6GQx1pC9x5+6tzB85Z5gxJOx5jOKka1pAVtdBGt7vr0j6zuXShiJfTrZM5YAsewbiBymwXwZGY
	/YCzH19ifJqOdUUd6kMWAGXiPpdJDEDT3vR0xJqcSY+bqWG/9WA2scsBRasdHb2c0yqC4Y26MsK
	bSYvtk214ummZ0c3hzCmnMTpW+O/8avSuRUg==
X-Received: by 2002:a05:6402:548c:b0:6a9:8863:ada4 with SMTP id
 4fb4d7f45d1cf-6cdb43a8ef7mr763634a12.3.1797630697480;
        Fri, 18 Dec 2026 13:51:37 -0800 (PST)
Received: from MacBookPro.lan ([2a10:3781:41a3:0:1d35:2350:642b:1849])
        by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c971a5955fsm3177344a12.27.2026.12.18.13.51.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:51:36 -0800 (PST)
From: Jan van der Lugt <janlugt@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	nouveau@lists.freedesktop.org
Subject: [PATCH 3/4] drm/nouveau: don't wait for idle when a BO gets its first
 backing
Date: Fri, 18 Dec 2026 22:50:26 +0100
Message-ID: <20261218215027.21486-4-janlugt@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218215027.21486-1-janlugt@gmail.com>
References: <20261218215027.21486-1-janlugt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailFrom: janlugt@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: DYALTGTTFBU5IFGORXDL2NMEQ5O63AGW
X-Message-ID-Hash: DYALTGTTFBU5IFGORXDL2NMEQ5O63AGW
X-Mailman-Approved-At: Sat, 19 Dec 2026 16:39:32 +0000
CC: Ben Skeggs <bskeggs@nvidia.com>, Dave Airlie <airlied@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thierry Reding <thierry.reding@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-tegra@vger.kernel.org, Jan van der Lugt <janlugt@gmail.com>,
 stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/DYALTGTTFBU5IFGORXDL2NMEQ5O63AGW/>
Archived-At: 
 <https://lore.freedesktop.org/20261218215027.21486-4-janlugt@gmail.com/>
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

Since commit b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI"),
buffers created with NOUVEAU_GEM_DOMAIN_NO_SHARE use the VM's
reservation object, which also holds the fences of all GPU work
submitted in that VM. nouveau_bo_move() calls ttm_bo_wait_ctx()
unconditionally, so moving such a buffer waits for all outstanding GPU
work in the VM, even when nothing on the GPU can be using the buffer:
when it has no backing memory yet, or when it moves from SYSTEM to TT.

ttm_bo_wait_ctx() gives up after 15 seconds and returns -EBUSY. While a
long-running job is in flight, creating a new buffer therefore fails,
and userspace sees an out-of-memory error (VK_ERROR_OUT_OF_DEVICE_MEMORY
in NVK).

Skip the wait when the buffer has no previous placement, or when it
moves out of SYSTEM placement into TT or has no pages allocated yet. In
those cases the GPU cannot have pending accesses to the buffer's memory.

Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: a llama.cpp
benchmark whose compute jobs run for more than 15 seconds failed with
VK_ERROR_OUT_OF_DEVICE_MEMORY; with this patch it completes.

The cause was found and this patch and commit message were written with
the help of an AI coding assistant; the testing above was done on real
hardware.

Fixes: b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI")
Cc: stable@vger.kernel.org # v6.6+
Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_bo.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
index 6dcb92575eb4..a5bfeac0870b 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.c
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
@@ -1162,9 +1162,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 
 	drm_gpuvm_bo_gem_evict(obj, evict);
 	nouveau_bo_move_ntfy(bo, new_reg);
-	ret = ttm_bo_wait_ctx(bo, ctx);
-	if (ret)
-		goto out_ntfy;
+	if (old_reg && !(old_reg->mem_type == TTM_PL_SYSTEM &&
+			 (!bo->ttm || new_reg->mem_type == TTM_PL_TT))) {
+		ret = ttm_bo_wait_ctx(bo, ctx);
+		if (ret)
+			goto out_ntfy;
+	}
 
 	if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
 		ret = nouveau_bo_vm_bind(bo, new_reg, &new_tile);
-- 
2.50.1 (Apple Git-155)

