Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB9D606A32F
	for <nouveau@archiver.kernel.org>; Sat, 19 Dec 2026 16:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAncMDMa
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 25A2210F355;
	Sat, 19 Dec 2026 16:39:30 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 21B3740664;
	Sat, 19 Dec 2026 16:39:25 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797698364;
 b=kW7WH2mBbH7g2Y/3UeLl0MvKZyzag2IR2mYqTgjf9cTBpWuftoHNEIXXC6MeQgKXMH4Ku
 vKGdnN2fteXYV8RDsjqasEL9bAym/yBmUFPSWE+D10A3rlwUkizOgZfK4Uda/irREkOX1hR
 UAaFJCs2CGvrkfBTng4GZTpj8oJ46Fvt6ZxrXsmtTY1mOOy1v6laH0LNNOokUP9/ZKmzAob
 9H9/876D+PDAHPLxJUwXBOiqMKOVNHiqT6iK7T2d2xQiMuu+TIYZT0iLNMOtOdjaKSlRkh2
 RndRlC74M2JIuDkH1ArnOJBz92Qh1mW/d+KWNiBidR4S/Ff8msA2b2EmwJFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797698364; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=tiZp2pCAnMdnVpOXzotA8tfgfqlSPYbK8HpXbe/PMdc=;
 b=L/CXGiTFjPgK7//wcP7zW2f4YpcRqKESwqw8G9hisgPh0ezhpoc55N5x5SK7NV20B1hsC
 1GilqNLWgNjyNGYMU9+jWAJQDmpuk6OAyPZEhIMJ6vSwFHodoZSBAXQJ03WAzOaj1pUpLzl
 XbDP6raQBFajJ8CxwN/AlFJLJnKRbeDoO7ZXsPHL1M+PuGopZo8BQYCge18jmntnwEeyq6v
 /2dyzLxEik3BOOAdvgvz2bMk5jQdpxJte31wckK20EjJTd4EoEdTNQja4zC/Exl62idwhRK
 LoO9TCvw4R+EdOO9p9Tmd3mD28bekROt0hadozsEcDd7hbEAJc2FiA/6yAkA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id A944440348
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 21:51:38 +0000 (UTC)
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com
 [209.85.208.54])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9DB6810E78B
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 21:51:33 +0000 (UTC)
Received: by mail-ed1-f54.google.com with SMTP id
 4fb4d7f45d1cf-6baa6f27904so3088185a12.0
        for <nouveau@lists.freedesktop.org>;
 Fri, 18 Dec 2026 13:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797630692; x=1798235492;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tiZp2pCAnMdnVpOXzotA8tfgfqlSPYbK8HpXbe/PMdc=;
        b=QAncMDMamb0iFo79rkLgHubjS6uVJ5ThTvMz3C9WQMEj1bPmf8Ggru23/lwCWa3RNH
         ZspscUXwnTJsYwU++UEJdMSeQtRNONETXtnXRcpUQ3BHnfkkJaRXmmWb/jzhZNcYG8Vk
         Z+Ffw2txfUR/7TprLqvjPI2nHLjoJ+hbS0Otp5SgTJFcCNa9aIjvUvfwg3Tl0bG9w0cJ
         Mxd2J0ifIKc+pePn1TuEXjKkqdW4S3nThoYdyf544/8GxFmQ6XuUfv+3/B8WrYdMFY0w
         jl0JQA2c/8VBm2i49FN+JPATrMYxCA3HIgjtFI9HcHGDI8JPC56skQjNusXCjZHTGBlt
         I58Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630692; x=1798235492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tiZp2pCAnMdnVpOXzotA8tfgfqlSPYbK8HpXbe/PMdc=;
        b=cIw7hvge78lYO+0BvI8sDy1c05wh7yAsJhkuqh5QB9JL+jSmAhskznTp9Scsp82cTg
         STF5ltOKXInQth7x1x+s84K/mHwFwB196Z+OmPDE+5fTWJBFd6BCbjJWmBzfOvAZdiUk
         VSP8sk8jjlg6W6/RbbW6K/19CqvFFLeQaVYKsnmQbptrSS5PwXY7N1HJe5RJZZCeIS7S
         9HLRhpoJ4dgKNzoU2iuwEM84eX5bPeCBMLJYXvVit0BVRS3hl3UiWu18mvSpSyrBg5Ls
         Ttkm5tDb7GXWVfIhWyOCAwCzYrbXV7KX8yQatngyc7izzkybYDvu515qeet3dSg8/IW+
         oJwg==
X-Forwarded-Encrypted: i=1;
 AL+hErEKjWkzlr3zrJDnJ6VmMoRBxPcp6R5nUnH/5Us3bWcoRV/cN4fTcRGpuenT+FgcJzRkBtlsnJ1K@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHzHcnjjjulynWaZPOCPyTqJhzMMEKxiY4HzSnzF+goS0PEVebs
	/I4Ek7duCWclH8oiVjNxEzR8pnLttAfOy/oa9sqUxMLcjfNnjhKlVu1f
X-Gm-Gg: AZFdTZdDI55RZlCjtGpsFd3Dt9uTf0YWWLCponXnv6TfQbt0JrGqz0t6FgHB8nOlKij
	4WmTwFVd0A/nKFxbEE2RmS0sRXVdTHh+GAIB7/KsapVuDt/b8SCqAn/nX/n3nRProgLnqYfqVZg
	m9MKbKhnyDEYfKGG01wsr13MRF7WWDRFNzE5J+ytJXrlSLk4EnqFd4t+GOS3s/uIb3O/l9d/065
	xWxv4NmdG+FcZ7mSJ4yG/FlpkiZwihrnuD9b7uafjINFKcoXyprxAoec7l6Nij4nraFiid+tNoY
	ggSrAJRnNwUvkOGAY1SNC+nmExmNHL9gYgY9illSFfPnDkdagDOOziAcbpMN04dz3AEJsLIV8o0
	Q6tqhqo56hRFrVeMdkA2gBUeOIgC5ttch7pELleEFqjQy3JiRKBX4MP5Zl5cSyr5JDRPKll61DK
	MlbU69vZGUKITuJEs3dFyjoJY4yJfIuBE544Ipa/GS21x4oUx4fqB52b3KKJT3EzLKwOK2w3Y/5
	KlKQak/MMgUk1Sa03lvHsHuxIDz2ewBCapoDsw+QeX4KtZO+yQrHh476jJOC9FeyrXC5AFoReDO
	RtNeaurrNPRXIjcMo8QU/41V4JXDfqdPRWo8DvGdW6vkldQHt4rdI4mx2vJ2HV6QWku15pJdlyY
	y9epcmkFJKiBJYwLIJGZz5XWRL6YzHMGv37Or7kzwfhuE1THJFOo09szx0p3woEl0CvlK5mybgv
	Rz0T6GyOGE6x1uDV9AZZ6VnmiQOr0fdjQzwA==
X-Received: by 2002:a05:6402:915:b0:6c8:2588:5e72 with SMTP id
 4fb4d7f45d1cf-6cb35f32801mr4363620a12.29.1797630691965;
        Fri, 18 Dec 2026 13:51:31 -0800 (PST)
Received: from MacBookPro.lan ([2a10:3781:41a3:0:1d35:2350:642b:1849])
        by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c971a5955fsm3177344a12.27.2026.12.18.13.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:51:30 -0800 (PST)
From: Jan van der Lugt <janlugt@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	nouveau@lists.freedesktop.org
Subject: [PATCH 1/4] drm/nouveau: sync channel semaphore before CPU reads on
 Tegra
Date: Fri, 18 Dec 2026 22:50:24 +0100
Message-ID: <20261218215027.21486-2-janlugt@gmail.com>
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
Message-ID-Hash: OZRNOPXFTMD6DQYNCNNCDVAKZOWU5F2V
X-Message-ID-Hash: OZRNOPXFTMD6DQYNCNNCDVAKZOWU5F2V
X-Mailman-Approved-At: Sat, 19 Dec 2026 16:39:22 +0000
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/OZRNOPXFTMD6DQYNCNNCDVAKZOWU5F2V/>
Archived-At: 
 <https://lore.freedesktop.org/20261218215027.21486-2-janlugt@gmail.com/>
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

Since commit 862450a85b85 ("drm/nouveau/gf100-: track chan progress with
non-WFI semaphore release"), nouveau tracks channel progress through a
per-channel semaphore buffer in system memory: the GPU releases a
semaphore at the end of each push buffer segment, and the CPU reads the
GPFIFO and push buffer GET pointers back from that buffer.

On Tegra the GPU is not coherent with the CPU caches, so the CPU can keep
reading a stale copy of the semaphore. Once the ring fills up, nouveau
never sees space being freed: waiting for space fails with
"nv50cal_space: -110", the job times out and the channel is killed.

Sync the semaphore buffer for the CPU before reading the GET pointers.
This is only done on SoC devices; discrete GPUs don't need it. Mapping
the buffer uncached also fixes the hang, but added around 100 ms to
every submit in testing.

Tested on a Jetson TX2 (Tegra186, GP10B) with NVK, by queueing 20000
small compute submits back to back. Without this patch the channel
hangs as described above; with it, the run completes in about 4 seconds.

The cause was found and this patch and commit message were written with
the help of an AI coding assistant; the testing above was done on real
hardware.

Fixes: 862450a85b85 ("drm/nouveau/gf100-: track chan progress with non-WFI semaphore release")
Cc: stable@vger.kernel.org # v6.16+
Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
---
 drivers/gpu/drm/nouveau/include/nvif/chan.h |  5 +++++
 drivers/gpu/drm/nouveau/nouveau_chan.c      | 11 +++++++++++
 drivers/gpu/drm/nouveau/nvif/chan906f.c     |  4 ++++
 3 files changed, 20 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/include/nvif/chan.h b/drivers/gpu/drm/nouveau/include/nvif/chan.h
index c329a29068d5..71c694f29db3 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/chan.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/chan.h
@@ -42,6 +42,11 @@ struct nvif_chan {
 		u64 addr;
 	} sema;
 
+	/* Optional: make GPU writes to the semaphore visible to the CPU
+	 * (non-coherent SoC GPUs such as Tegra).
+	 */
+	void (*sema_sync)(struct nvif_chan *chan);
+
 	struct nvif_push push;
 
 	struct nvif_user *usermode;
diff --git a/drivers/gpu/drm/nouveau/nouveau_chan.c b/drivers/gpu/drm/nouveau/nouveau_chan.c
index f142f6310596..bfb9497e466e 100644
--- a/drivers/gpu/drm/nouveau/nouveau_chan.c
+++ b/drivers/gpu/drm/nouveau/nouveau_chan.c
@@ -357,6 +357,14 @@ nouveau_channel_ctor(struct nouveau_cli *cli, bool priv, u64 runm,
 	return 0;
 }
 
+static void
+nouveau_channel_sema_sync(struct nvif_chan *nchan)
+{
+	struct nouveau_channel *chan = container_of(nchan, typeof(*chan), chan);
+
+	nouveau_bo_sync_for_cpu(chan->sema.bo);
+}
+
 static int
 nouveau_channel_init(struct nouveau_channel *chan, u32 vram, u32 gart)
 {
@@ -466,6 +474,9 @@ nouveau_channel_init(struct nouveau_channel *chan, u32 vram, u32 gart)
 			return ret;
 	}
 
+	if (chan->sema.bo && drm->client.device.info.platform == NV_DEVICE_INFO_V0_SOC)
+		chan->chan.sema_sync = nouveau_channel_sema_sync;
+
 	chan->dma.put = 0;
 	chan->dma.cur = chan->dma.put;
 	chan->dma.free = chan->dma.max - chan->dma.cur;
diff --git a/drivers/gpu/drm/nouveau/nvif/chan906f.c b/drivers/gpu/drm/nouveau/nvif/chan906f.c
index c9cfb85179b0..634b040c8fc1 100644
--- a/drivers/gpu/drm/nouveau/nvif/chan906f.c
+++ b/drivers/gpu/drm/nouveau/nvif/chan906f.c
@@ -53,12 +53,16 @@ nvif_chan906f_gpfifo_post(struct nvif_chan *chan, u32 gpptr, u32 pbptr)
 u32
 nvif_chan906f_gpfifo_read_get(struct nvif_chan *chan)
 {
+	if (chan->sema_sync)
+		chan->sema_sync(chan);
 	return nvif_rd32(&chan->sema, 0) >> NVIF_CHAN906F_GPPTR_SHIFT;
 }
 
 u32
 nvif_chan906f_read_get(struct nvif_chan *chan)
 {
+	if (chan->sema_sync)
+		chan->sema_sync(chan);
 	return nvif_rd32(&chan->sema, 0) & NVIF_CHAN906F_PBPTR_MASK;
 }
 
-- 
2.50.1 (Apple Git-155)

