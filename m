Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB910606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 18:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2IJFYDv
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9AA1010EEA4;
	Sun,  6 Dec 2026 18:00:42 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 8445E404D6;
	Sun, 06 Dec 2026 18:00:37 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796580037;
 b=adMz6vqC5woE7bdKMIkvd0/6ROOmTbyTiHNmsrNHuzMUbutGYaDeODCaC3ubzgQPsx4nd
 K14bd6k8Zh+Uag5LwXWr/JfefkRMHqdZ87VLmX9v8OtSfTVhGqk/ooEiGi/3RB+XQs6Mcvn
 /eIRilFNzRjH30qG2hGMLpdH2Q18f3Kf/V3nmJ3WthUs7ZFjPs7ZrwqlJhXZ18vslZNhHhH
 VDgQRUUfsNOTm57B7El2sr5ocIghGYxSfIRDonEZL/JEwfQ1WbspnFblW17sQ7pByyPpCTW
 MldQOzW873+uw9sMhtvBET5Bcjao6lyY7iehGZUEpA6uyd4XHIFRmswn08dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796580037; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=6Nbz8eUVWdFuetFbzn/7+4grKWr10bUnWMlWgToB+1c=;
 b=aBHoPsobNevSlnZxyrRrzwZ7ccz4Rd4W3oUgy32zXwk4fdWbMzMhEwZ1ZphBDvU7LW/Za
 ngtCVOAs77XjI4100Z1XP0VlxviT4gFp3/KKtRzgxtKPXk9vbWE7bEAzUf/KDxVbzdoqeVv
 n0+/FNcP3pDZwDvwCviCZKMcPhktrcN0911Pse45jSk9NZ+6NV6kIK446gvcw19zGH+Gfgj
 NjPHjeY/RW1LtNScl1A6gN9oLukIa/OQOqpg9JkgIru0NIPMv3j2a+VRbStku67Dm4uxp21
 G7BkzM7yiqT+NEPfBxZKUFor7toyhX6BCcCnC2NIzE3mpLgXiv2RFq7AmBvQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 421FE402ED
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 18:00:34 +0000 (UTC)
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com
 [74.125.82.41])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2FC0E10EA5B
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 18:00:29 +0000 (UTC)
Received: by mail-dl1-f41.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so3397417c88.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 10:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796580028; x=1797184828;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Nbz8eUVWdFuetFbzn/7+4grKWr10bUnWMlWgToB+1c=;
        b=A2IJFYDvFfBQeNG066/MEKkmmHh+xIetN0WbA4IBCV9xx4KOIraWaNzVcDZ7oLyyg4
         Q2ByCoslqBVfmveRKriZDztxt0XLfjbVsG7HCjDt5cPJbpDVLO1A4Q/IWeEYiURT5lMc
         WzY7wIA4vf5BwufT1l6KdrIggG+GlVw4QorcsggvJ9jfxpgba5tpNb24MnQs4GWHaWuT
         zgEyPxpp642IYRYCDaqWA/mpVvdoMnMLEuXgBlAmyEr9Z51e8Z1ZHmTuX1flJFR9cMe4
         WvuSDkM1b7L7KU6XMG10A/7QpRqNxH1cMzNaSO3lre/2UouA1LGKayRxgxys4IpShWqu
         F/6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796580028; x=1797184828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Nbz8eUVWdFuetFbzn/7+4grKWr10bUnWMlWgToB+1c=;
        b=iyMe/5ZuY/L5klvyzH/K6p68rnYvinZxTpQgAesG2yVXqevmbKVamoAJWShx+IfYZY
         Kh+cgZ3+Mbp+n5e2MMWksh3QJmr4nQ9yLyiNdcNcItsY05iMBwxCV4E7bYY33cTJNxIJ
         yrkTpG4PhBKlYYNuzN4IEJU8wmh/pD+r5qXPa5A0iQFoO2YReVPTwYMimEraLbfXDMxK
         0qZR+86RZ2uSWXuoOKG04pvpR88xKqnOcA2RUnUYQOMN98evqvMlDw53heXEOhM7eEF8
         yNZuoRXb0nwnf9G0Kb0s4Sz0BvTjBjqemAkBsFRdN0AIFCgR3zOAohRofwkC7r22O3XA
         H+yA==
X-Forwarded-Encrypted: i=1;
 AL+hErHK91y5BQ46TIJ2ly3iaO6uJLkaXdJoWRpjIPnTjoc3nTbAghmC1apaa0weFCZMQvgf7Z8GVNax@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/EV5la/iBbJekgAyTj6R8K+2uwGW0QuSef4KRqahG+k6L0KGrW
	0SOWw7xTfaXaCcbHzYMZfQ32RnKCg9GHlkf5K8ImkiY2vDmMWMnCKMf4
X-Gm-Gg: AZFdTZdFVf/75jkhHCR/fQ+CCUfX64IVElHiKS9ldmYZ8vZjSYQI7YBezOBqCTlNsu1
	/bxoBzFxX8VxGxtZTEzGM5Is7PHyDVhBp5DL1zHNWQMUvMp681SvaGazMoadnKZ/rSZXbouDLHP
	OPuSIyE4IUtZODyQ4h2goiJPMdqLfhWAy1cK1vgUG0FzafxtMRzScQT7FAAz4aYdUDzoLa2kqUQ
	TU4mxaiKWY0OcbRis6h3pTCX92FfNuhO+aNIQL5bmU3SarYZJyNViHdQrv0yooexG8HeJCVav5r
	e6MQIQV4KA4cGD7vCd6gsqErrL/u4WFsBoZkvWHgHbb7r//S60gVG+9vVUta1JU4/6cQKv4kAMb
	/GGUumECSWR0j90VBtUR1KDqEXe5jyApYdC168ABwJYQkC1t+6TXTNAovOOSm9KZM0fIobV9p0Y
	gxRz7xacWOpIjueNfKsmRSpL4TEi5edd9/19OauVUphxTMSP0ZUPFPg5bBAACDqry60nu05yALu
	+9T7GAya7P3TlJBYsu7MHJo3zlm9j7iqiusCeZVJqMU+PFBZq070Oq/hYl6CIjlwYeFsf8zyGxq
	H3dls7yrNw6eaMirKc9ixPpeaxqk0pVL/HuXgQ==
X-Received: by 2002:a05:7022:ea81:20b0:144:eaa7:2763 with SMTP id
 a92af1059eb24-1b5d70d63abmr7227083c88.16.1796580028153;
        Sun, 06 Dec 2026 10:00:28 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6451976sm25680653c88.10.2026.12.06.10.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:00:27 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v5 0/2] drm/nouveau/dispnv50: read back inherited firmware
 head mode timings
Date: Sun,  6 Dec 2026 15:00:06 -0300
Message-ID: <20261206180008.3847-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206164116.172555-1-muniquefeitoz4@gmail.com>
References: <20261206164116.172555-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: FNPALSYJU3TWKCC4Z3MZXO5B7OSDVMQ6
X-Message-ID-Hash: FNPALSYJU3TWKCC4Z3MZXO5B7OSDVMQ6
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/FNPALSYJU3TWKCC4Z3MZXO5B7OSDVMQ6/>
Archived-At: 
 <https://lore.freedesktop.org/20261206180008.3847-1-muniquefeitoz4@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes in v5:
- Handle CLK_25/CLK_28 presets via nvkm_head_clk_hz() on nv50 and gf119, returning 0 Hz for inactive heads (htotal/vtotal == 0).
- Expose sync polarities and pixel depth via nvif_head_state and derive armh->or.{bpc,depth,nhsync,nvsync} from head state instead of connector/DPCD during probe.
- Preserve hw.vtotal for interlaced modes, reject vtotal < vdisplay + 2, and release inherited OR on readback failure.
- Program HEAD_SET_HEAD_USAGE_BOUNDS in corec37d_init() and corec57d_init().
- Tested on NVIDIA GF108 (Fermi, dispnv50).

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  15 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 142 +++++++++++++++++-
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  17 +++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  21 +++
 drivers/gpu/drm/nouveau/nvif/head.c           |  28 ++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  18 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  15 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  13 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  31 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  18 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  29 ++++
 14 files changed, 342 insertions(+), 25 deletions(-)

-- 
2.56.1

