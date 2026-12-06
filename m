Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B1B606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 16:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3ZFIj0f
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 18EE810EE47;
	Sun,  6 Dec 2026 16:41:39 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id F27A6404D5;
	Sun, 06 Dec 2026 16:41:33 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796575293;
 b=KgIMWK9C9mPQ1bV9ah8PfScz6qwy9ksABpVEkMmxuuG6/GsYk78vffoeikjJyj1TpNdEe
 rd4qBut6Fki3Kvqm5jmedKJ8mtPe3spPYk7g6NeRvy2l5Ikh+HskzyGZpBUIEYH+TSH9niU
 G11S7yXj9CP8m1YLF4W/MRhGZmdRCEf5TnU9xJsDwmzAHHFLqVH6Opx9K0U2/lZRXGve7Ib
 V8VX6lyDsDYAvk/Gg99Wc94Z08ZOaTsY0B98stJX1ETv+WbJdW9KBbexgbpxoFslpdzhHGF
 hPz1wu2Xancn7PCYTCfdg9otgGAg9a5H3schm2AJn5aaaJypyvXwlSrQj2aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796575293; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=UHUU0a/RoHbeew1V8qb6ujCyds9Pr/7u60hF2ezgH/M=;
 b=pGfS/oJDIPTrmXYepmD8MRavkQaSWxGMqZzUXpV46eB41vJM9+t9J3DfpWOBLoOb9Coxa
 RHO30LD8xFkIo3PizMZP4MgaA6E5kKNFxsQUcVh/nNoHdAbLHyfEA0kIYrcoJ+TGJjCxyVK
 rf+5caFd+HV0d7VXE5Vac8Hq0U7VMM/EAkhUrTupOj1PnUSA0n5OozPGXOK6EEHk6E6FUqn
 Bs0XDXHroNLbw0SpQ96fsw+PIJeoUnVxO1viQy6i/cJjSQIUAFgNC5l9oazQny/yG/Hhsvc
 Tb6fqiVLxNmAH1noidH/hVt4PmMoc8S6tokDxMM6eO1axG5+3XC5bqsJYQSQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id F31BE402ED
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 16:41:30 +0000 (UTC)
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com
 [74.125.82.52])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E2E1D10EE0F
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 16:41:25 +0000 (UTC)
Received: by mail-dl1-f52.google.com with SMTP id
 a92af1059eb24-1b546061d58so5852287c88.1
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 08:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575285; x=1797180085;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UHUU0a/RoHbeew1V8qb6ujCyds9Pr/7u60hF2ezgH/M=;
        b=Y3ZFIj0fdSyYNRpToJAtKgKZWfFIENhfiW/X9HTjgEZynqVlBzBCADm3i7cZYZrj2j
         i7Ha6IRDFoW14oaj7EHaQDEHIcBZdRaas4Z+tuFVZljkzHJWXN86/unjaAeHkjRPL8d8
         c57GAwa7SGZUCHPEI1lMLWbAN0g1irbEhxera5VwABwEn+B4mfq7wc036w9tZm5N1Q36
         REUXuttXrYpihOePczOvn1LOph8lisHevgcS/nAPSW2Ui77u0hbGV62eTDv+es9h6QvG
         X6Qono0xdI94vDR835lvvT+KmKEI9Ha380bDLLVxGP9Qc6H0gggCY7zuONo1s94S0vyr
         QOuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575285; x=1797180085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UHUU0a/RoHbeew1V8qb6ujCyds9Pr/7u60hF2ezgH/M=;
        b=t7JxwQWgzDcwW8YPBPvXVOv4fjbNRvklsK7FypQJ3T7HxASVM8l95XA4eAtAGdNyZB
         eFM3D+DfshOY2VsoSwG1phO1tQ8kbMJCsaq29AbeD7CHc2zWG1r0apuUl9Tj14B03sL1
         Xxk2IhQ6fBRtuJSxDWhysuQ/VB8zKOCW6HryzNx1vI1rmHUcqWaX4NJONW/0s/Gbn590
         tSOHs1EqcHenfN0TyqP25IQhfPM83LPAPrQm5IVss3OavumlCa5QvLf596t+OKMdTP4K
         v25qq35hUbo4o25ugjWVT6c5jXzeMxMWf5ydjSVH8z42LStvyuX2BIsRH8jYvf9kJ85X
         W1lg==
X-Forwarded-Encrypted: i=1;
 AL+hErHEDOv1F4nclxuljQW4QaeOs/0NrtMzTtpJCH3PlhRaBl1PuqPDAQHMmIa1ekFcdjiXJbSNaQye@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/SBdyl5+vkKO7cbMeAh+Bil199G/1K3YcYF9DMuZ1n8T78P0AD
	geoj601q1SY9J/Gqf+XAXzFqFkwSwHsV5aA1b3aukPntSmNbFwUh6Db1
X-Gm-Gg: AZFdTZdKVybo8xerYmoxF57+vTFpY3oUBEvryTPCY8svOsZ8Jmvu815AT6oSIsxbvjr
	1+TQwOT89KUuCwVQvIwADHgK2HaE1fUTu4xDrFz4Muj1sT8eAJ/HHu8TkIR8NnogtYo421iuP6B
	NbRfaSQmy3T0TvGX/UBqbg7c7cbwtQx5ssr2ZfL91w70gEzw8QGpgMHecjCPmBOvfjVQYKPsuCk
	beIF9P4DMKD1ODKEJtH3T2+5KpkAgCP51KCzw+06WN0gobdMIgWHr1gDuq8rlCpAMCSVRI4wdcX
	qpwejQzmWMDHKK1b0faky+aUYDk6htsU8Ay4Pi3A5PZkgEq10aOTc+j5NaqDvwvi3o2Qc62lAof
	T7Wg/5cXG9ungZa7+9bxAeTAYw0OHUSzIIp3B/hb1zP+oaqH6Dw7LVcfcdnJN3n8RZ1Ddbj/B8Y
	K/7zJY6XK2V0erTFQOyef2oJlt807XoUoGZTPwq85p1tDNrSVzMqS8ldfRT+zZqHIPGeg2RN+Iy
	hpq0I06KBg0rzHKE/IKt2Ii4K3Hf5IdkLYAGB2Bu3U15qaB+bvwPOt/FqmfkWrOtcpywFzjEaFx
	GlodFDbDq/+N4ZncTVfUrU27nmgeLivZWCebuQ==
X-Received: by 2002:a05:701b:4306:10b0:1b5:39a3:75e5 with SMTP id
 a92af1059eb24-1b5d7112b9fmr6905783c88.33.1796575285098;
        Sun, 06 Dec 2026 08:41:25 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6451976sm25245799c88.10.2026.12.06.08.41.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:41:24 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v4 0/2] drm/nouveau/dispnv50: read back inherited firmware
 head mode timings
Date: Sun,  6 Dec 2026 13:41:14 -0300
Message-ID: <20261206164116.172555-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
References: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: ZCNMGLPMWXDNPF7GOQK3FGZ6YORAPVYI
X-Message-ID-Hash: ZCNMGLPMWXDNPF7GOQK3FGZ6YORAPVYI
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/ZCNMGLPMWXDNPF7GOQK3FGZ6YORAPVYI/>
Archived-At: 
 <https://lore.freedesktop.org/20261206164116.172555-1-muniquefeitoz4@gmail.com/>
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

Changes in v4:
- Use div_u64() for head->asy.hz / 1000 divisions in nv50.c (32-bit builds).
- Read 35-bit pixel clock, ADJ1000DIV1001, and interlaced state in gb202/nv50/gf119/gv100_head_state() without in-place RMW races.
- Populate armh->mode, armh->view, and armh->or.bpc on readback, handle interlaced modes, validate timestamping bounds, and abort enabling CRTC if readback fails.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 100 +++++++++++++++++-
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   1 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  14 +++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  18 ++++
 drivers/gpu/drm/nouveau/nvif/head.c           |  25 +++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  16 +--
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  11 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  11 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |   3 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  27 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  26 +++++
 12 files changed, 233 insertions(+), 21 deletions(-)

-- 
2.56.1

