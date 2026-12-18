Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8D7606A32F
	for <nouveau@archiver.kernel.org>; Sat, 19 Dec 2026 16:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9WaMXDm
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A677510F34D;
	Sat, 19 Dec 2026 16:39:44 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 7471B40804;
	Sat, 19 Dec 2026 16:39:36 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797698376;
 b=cqzEIuPTLKsYmHF4rQg7m5sqQH0onLSMWb0YWxZaYUJt6bpez9oqoIX0kAGUmwpZkp3d1
 jIUFCFRc2q1W9CK2RUQLyXB/ed8ydQvJuh00uHFrLAo6BIaVMlaO6nUfJ5GSqDOAPJHKTSY
 RBMeCQ/+5N/LzLhP20sBLZafxRsVtdVLTlvRwv6yjAHoQ/f1tldkBniKJdCB5fm8e52lRYv
 0i++WwOT+c+Q342vuj/46t7bKK6vZx7tyHS7A8C1fSB2IC+k9iUW196jvvt+U2j6JcX2Kll
 /xNLUAU6aMoNO0oCfXHAWW4q0QfFjNzioNIAT8cUP2sr7L6ucLKaPkgaNSPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797698376; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=6XbikBANM1rkdNR8BVNHxneLKrQmYoXzLhDBAfkFXU8=;
 b=qjXAd5vwYussSWtwhlxwUe4UxmhJLvM5wgLPDTDI371+DR9JQ3nBhqr5tgML0PxPwgj3h
 1PXEF26ntaBML3e2cOzDZh5lRwCQCQ35JeHEcu7emBSnHd2dYZU04MJaLMUbyKrGfQn7Ntm
 XdNAGd6Ymg9CrjdQrAHo9ig3oTIkEwKpvBJbfo+GmIey6JZhsTZf512aor4wqidwyBuyhhG
 Guq2ILaqR4N/MFfm1tFQ3wVCfgZ0G2WoP1mOCgtfgz46Fu3G7u/1zqE1GujBhybMshE4awI
 exM01AEKyfNVE069aZ3bfZujpZF1EgJaC31Htb4LegfdjhDcRnTHaeNxiH/g==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 3B48440348
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 21:51:49 +0000 (UTC)
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com
 [209.85.208.45])
	by gabe.freedesktop.org (Postfix) with ESMTPS id CF99F10EB1A
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 21:51:42 +0000 (UTC)
Received: by mail-ed1-f45.google.com with SMTP id
 4fb4d7f45d1cf-6b4bd3d98bfso2773093a12.1
        for <nouveau@lists.freedesktop.org>;
 Fri, 18 Dec 2026 13:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797630701; x=1798235501;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6XbikBANM1rkdNR8BVNHxneLKrQmYoXzLhDBAfkFXU8=;
        b=X9WaMXDmv3zmFMq2bgOScE40+7OD3KgoiDxBjprS10PfELLcOgmq+xpGgQiE7WvMyX
         5hi3DEWY1OfFU9ZtGQwa5qS6BerfETAYA5QEIATF37YIcCXdMM5q1IUHYLcNNIqe3K15
         +6Awu3lHbW8oQIWmXN4Q8PHXqTi5G86ZL8+rQqDnHQm6sbr0nW1MnkIUDYp9XaIVjd7R
         HoKhoBCgl+EcIgygs4CMkO7ww7hmdPto/2KdvXlP3IP8DCfTvu4yy3+fV6Q5lbVEJmkh
         rcQkCSiwfoWgOkHcfXK3w8SdMC/jSPkBWaIM51FPVGzfcGrcDONe2fjjudT3mBOCRtO2
         6fSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630701; x=1798235501;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6XbikBANM1rkdNR8BVNHxneLKrQmYoXzLhDBAfkFXU8=;
        b=rj+tWfan+NLXFVdL5ioMw9QBZPQDBdfdm2yA/mP8kbMxJPLGoSaev0QlYmkufhMCGM
         9ppKea3BzW7LSg85dYYRqUIosjyu8nfL74JzpTJ5uKQeHHL7h8lvmK5BXw6RUrduirNp
         lsrkuH/2x+vm+Z06bSEfdy6oarEgykbOTBSgbDtDpsQzQ1DX7kQ7JGwok6S7TeNAfA85
         spOEaOj4BYFY6Ja6byAT8Lbnrs+SwRXqevxhjL3TZ5dcUOfM4PEjk4c7lcPsWoHivBfU
         zHVuqgcH1uA80h+0UHb4y78zelviYafVNzTAgu/5buhvkjmwafQqH5V0G0yUBrxTWCF1
         WazQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFJlU8tu2ZB5mp4zzefQFo50lCQYZCGnMRszlMWB8PPoocSMDBUW3X9ajzgZgp9OTxiOVCvlgN4@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGqBk5+QDWXdWO0bDENt0Mnmt3jdSDOGNd86ynvVg2cWmEYz5dc
	IUwqhNYI84PwnnFIZrKCoDt2D1Mq+c8UnCUcsU0JnHoKGGULVyXOYwJS
X-Gm-Gg: AZFdTZdvW+W5KpR6uyAzmULJCgjnqWY1Y6yEN1aGC8edF19tjwRB18uD/sP0jesQSUQ
	D17WNTHNCMT8EE8Y/UBnx8zYFWH0rQgcNdoiG3iQ+GDjaNDe4BnmSwGC/+DV+TceHKIdJ39OroM
	REiVEll3MF7GDwsNdh2ITrrIO6w4foTxybvLshrnpb4QUprDSpLh52cjcGkKSxmUegTJGzcVVOw
	whGw8jnDonmeCJ0BzJExoNI1ZA2YRb9z0P7r2n4ypCRDl+LGohO/iqyIdws/KZLkreb6LBFGhO9
	72nDCcInE9o5y0vboEd9U+p5PqNot87Fs2MpIi8ZHBQDlosUYUEVvMjiR6dUOKlxVPP1LQslAYq
	fgOhuYwsVF1H+q0PhBCRgpHoASdddKL0H3u3aveU4W1GwyDHzoTSFeLgdoD1cmWMjKdvgQK3kvi
	9jGHIbI2lXq9kgHw1OfA48te5yxK7X2EXxtAA3mpktrFpBLyuz/+EhWwsB6YEUoLxkYUv8vbPMf
	WUk/hojOFS6z3XSPXM+9no7zsVWiYl0hYDpHdcA/RVr1QRjkZ1TYnm1TmE1nsKRFBUBui2cn+XN
	9sfrOQotXYQcO+x82h+3yeJ81hsp+JFQYldBmvafrZ2wd1lpbqqjVrkP3vp1Jx6oVXjeSUZQNLS
	WucVGGVORd0bv+nyjnobBD2VYM95HmHDmSTizXOqY/4T36blggyXjhPXpaUKsMi0NVk1ttexjqJ
	+1wUXoxUw/l8Em36tYPOPv/WVqiH3WKL9fgg==
X-Received: by 2002:a05:6402:c70c:20b0:6b6:4dcd:967e with SMTP id
 4fb4d7f45d1cf-6cb345d7894mr3106021a12.20.1797630700942;
        Fri, 18 Dec 2026 13:51:40 -0800 (PST)
Received: from MacBookPro.lan ([2a10:3781:41a3:0:1d35:2350:642b:1849])
        by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c971a5955fsm3177344a12.27.2026.12.18.13.51.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:51:39 -0800 (PST)
From: Jan van der Lugt <janlugt@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	nouveau@lists.freedesktop.org
Subject: [PATCH 4/4] drm/nouveau: add job_timeout_ms module parameter
Date: Fri, 18 Dec 2026 22:50:27 +0100
Message-ID: <20261218215027.21486-5-janlugt@gmail.com>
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
Message-ID-Hash: XX4C3AG2SYZGW5B4WYNR7BM4JHC3HM2F
X-Message-ID-Hash: XX4C3AG2SYZGW5B4WYNR7BM4JHC3HM2F
X-Mailman-Approved-At: Sat, 19 Dec 2026 16:39:32 +0000
CC: Ben Skeggs <bskeggs@nvidia.com>, Dave Airlie <airlied@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thierry Reding <thierry.reding@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-tegra@vger.kernel.org, Jan van der Lugt <janlugt@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/XX4C3AG2SYZGW5B4WYNR7BM4JHC3HM2F/>
Archived-At: 
 <https://lore.freedesktop.org/20261218215027.21486-5-janlugt@gmail.com/>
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

The DRM scheduler timeout for nouveau jobs is fixed at 10 seconds.
Compute jobs can legitimately take longer than that, especially on
small GPUs such as Tegra's; when they do, the job is treated as hung
and the channel is killed.

Add a job_timeout_ms module parameter so the timeout can be raised. The
default stays at 10 seconds.

Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: llama.cpp prompt
processing hit the 10 second timeout ("job timeout, channel killed",
followed by a device lost error); with job_timeout_ms=120000 it
completes.

The cause was found and this patch and commit message were written with
the help of an AI coding assistant; the testing above was done on real
hardware.

Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_sched.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_sched.c b/drivers/gpu/drm/nouveau/nouveau_sched.c
index 680ddffefca1..7bc9267dc5ad 100644
--- a/drivers/gpu/drm/nouveau/nouveau_sched.c
+++ b/drivers/gpu/drm/nouveau/nouveau_sched.c
@@ -14,6 +14,10 @@
 
 #define NOUVEAU_SCHED_JOB_TIMEOUT_MS		10000
 
+static unsigned int nouveau_job_timeout_ms = NOUVEAU_SCHED_JOB_TIMEOUT_MS;
+MODULE_PARM_DESC(job_timeout_ms, "GPU job timeout in ms (default 10000)");
+module_param_named(job_timeout_ms, nouveau_job_timeout_ms, uint, 0444);
+
 /* Starts at 0, since the DRM scheduler interprets those parameters as (initial)
  * index to the run-queue array.
  */
@@ -411,7 +415,7 @@ nouveau_sched_init(struct nouveau_sched *sched, struct nouveau_drm *drm,
 		.ops = &nouveau_sched_ops,
 		.num_rqs = DRM_SCHED_PRIORITY_COUNT,
 		.credit_limit = credit_limit,
-		.timeout = msecs_to_jiffies(NOUVEAU_SCHED_JOB_TIMEOUT_MS),
+		.timeout = msecs_to_jiffies(nouveau_job_timeout_ms),
 		.name = "nouveau_sched",
 		.dev = drm->dev->dev
 	};
-- 
2.50.1 (Apple Git-155)

