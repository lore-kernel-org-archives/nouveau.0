Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DC0606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 21:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjX2Rl00
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 623C110EF60;
	Sun,  6 Dec 2026 21:57:04 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 3F9E2404D9;
	Sun, 06 Dec 2026 21:56:59 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796594219;
 b=QCjfXxxiHfa5YhM/+d7jKQyDyfYO/nLPLok/yJ31nhH0U6QhGZelXG77sv39fzHAruHs5
 HmulagkMMwxORM1ZGYdvhQ//1gX+qgmsdYPghj05uWIczMiyeDx3iRjyz935J54Dreo5CWW
 3nGSYMbrNu4/9VEyd/PPo7WW85Dq01pW6RhtyJws//Fzg/Ro3z5hxi/RsmhcBMNYzm5NNdA
 lCbbGslq4nOhQ8ais5AX9fadBuhLbToXldaLdh1lS0CULhL+qyqE+1zHwhcfnWFwAcqknRW
 Mt/xZ4r8kIO5aEJuXYcKJEQaEzAWI1c2Pgo5Fv74AMSiv96EpMs9QzrAmIQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796594219; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=VcffigGUFP6/fenyWneqMMzd8JSdquggP/h2mbKRAGI=;
 b=fjD/xYRhxPRaKC+8xiRdWtiMCAAJrO8qr8Fpo9+dUUhknHLYKX7L21b+FxQXph4rzipo+
 QnKFPnzzzdDh6tOa0e/f39u5wyJjuGh4ovM1Opo7zkmL4bfK2wif/s1YM8nz2eY4E9xlgwn
 OUqun2JoUkHMctXKgBXpaDG4FY62epx3SbE3DWkSHxBNbo91jbQBoIAq/qKcp7kP4EFSi+r
 kdtP5WmJ4Fnkk72zqu/A3zjvpFo/E9cKhNSTZCv+qUkunja8FMdGOaQEn7moAcxiWoN4jJ4
 5KmtL+tlyPTysOy1vLonuCYDrP3wQHCVMQlpk3vbfvBZ931L2DLX3ABq2R4A==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 27C2E402ED
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 21:56:57 +0000 (UTC)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com
 [74.125.82.174])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 13EED10E096
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 21:56:52 +0000 (UTC)
Received: by mail-dy1-f174.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso6025766eec.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 13:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796594211; x=1797199011;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VcffigGUFP6/fenyWneqMMzd8JSdquggP/h2mbKRAGI=;
        b=BjX2Rl00HRR3sjPcmSWqLKZhS1XjVRfvVuvTb6UW/bPHKfMiEvUd9SCu3cXtXLqKaP
         mZlmh/Dzo41lNDazXFfRkJ44YVvZ/KYWfWSSYLQb6UqPHBEUmBrI5bIGvZD4gGfXLB/R
         W23B5GUJd8MUur8xsIogW1k2GaHYw6Cj/Xp5SwFbJepbVR1cIdPjXsFoPFYQOY4GEuCU
         H4w89obYKq5hvUbnNpX/yGghwXtA6IpOXLDK13HSnL1KHqHWjGN55YZ0G0XGjXL7qLBC
         XM/N8IGJneqmcQxj1H1uN+VquoG1YPHXoliAUiKTQt/Ma845U+2HNhoBf2cK4PViUpTX
         +X6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796594211; x=1797199011;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VcffigGUFP6/fenyWneqMMzd8JSdquggP/h2mbKRAGI=;
        b=TyQJkBKPmwClnIo0j6OYGswfDItI84EAS1OwMOT2QwE6cLbMzqyrTB+lOTkNaHTTuK
         x6GChkmZoW/ikuI47w3R8mu8DWHQWFleaaBF15DeefaW05YkhcU+Ij1N970T77SijSzS
         W+2EzHS+7AVudOLSZQlZOpWJtZx0SUIk8izA9Xfu0lJHpPI1jT+/21XJ2klqvj4yWgq9
         /abZ/h3X2e8DcV2D6XUo6LI/XdAtZ4OqYvR4UsjB1uy7TIclm9MYuGbURFfMCtdakoIX
         lJoHq5r2Pg2IZv+P+jWw2eFlBwsqPfF3C/+h8gtONfOnvCqF5cyPgzEVRkIltzcudEyE
         biDw==
X-Forwarded-Encrypted: i=1;
 AL+hErFDONYCNnPW+mQFQRXqxVB9J/hWY8AkzqOozGwr9drZ2apOsF7t9xNYkpfehpZCYUgj6uWAnzEu@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEXpVpW1cWdVVYqg1hrc1A8NYGiDdiXOiz+JS+JFhqX3C9ZneWa
	YVKvWgjKapA9YzsJyADFDroetNcGsr0P1bgyvQR13GI9JMOrZ9NxNZo2
X-Gm-Gg: AZFdTZeWi/easT6/YQnKXXKVY31aKW9l4Rb8T9E4qWOplj6xAArYewXTh4aOL9aUnSH
	pEiyNSWEDcX4G8Utex6j8OC/mHnDmpajv+tgySE3LGA1txf7Z/6ACOhfp/r6rG12It0MqBbU/cB
	NuQUXZ8xVmw9g5C/qFZwJb/TAxu9257TmA/NaMwo4t1ey0mE7AbziPv8QbQmeyV52lGnl5Nr04H
	u2eW5KGHxLJdIJN28NDqRpYrHl8S7XHk6cVFRkhCZAPxolgagpDxTcc7r5RmP+9+Tnw1+YumvB/
	Lez8t8h5XS3B2guSpZWfy0CaQ7ux/xevvo3AzGuaOkA7/6dzSpkW3hkye4FSwbfCiX+TmAmGlZa
	JpiBXEcj+RUJewOta2/m//E0pEEyCWVhnvemVhah2S+ISq4m7ZcBsJKfYUyGgOjvJgZgL9k3ryq
	3KHGjI56lK8GkNXlAuXFqsyXo253xELsGZ7Hb7oS+7fzfqkY+BxOFGB1WZMbglTZO+Q2bqdEAXR
	V5jtQfKPPZWtNrjLhdZaCbQJPST5vsQeiRm2fq+WgI2lop5zy+Ebg7XjaYwweF8kFUrfJyyY4Sf
	40T8of/YeJh+b4edhgpjMCFhaMYwje3UYlsoEg==
X-Received: by 2002:a05:7301:4307:b0:386:da66:671f with SMTP id
 5a478bee46e88-38752153c05mr8582579eec.28.1796594211195;
        Sun, 06 Dec 2026 13:56:51 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521c102esm35642045eec.13.2026.12.06.13.56.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:56:50 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v8 0/2] drm/nouveau/dispnv50: read back inherited firmware
 head mode timings
Date: Sun,  6 Dec 2026 18:56:43 -0300
Message-ID: <20261206215645.7569-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206205322.6106-1-muniquefeitoz4@gmail.com>
References: <20261206205322.6106-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: EWY2QSBKBZDQHCAK23RMSUUY5DFQEN25
X-Message-ID-Hash: EWY2QSBKBZDQHCAK23RMSUUY5DFQEN25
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/EWY2QSBKBZDQHCAK23RMSUUY5DFQEN25/>
Archived-At: 
 <https://lore.freedesktop.org/20261206215645.7569-1-muniquefeitoz4@gmail.com/>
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

Changes in v8:
- Split lightweight nvkm_head_func.timing() callbacks so vblank scanoutpos avoids extra BAR0 reads and 64-bit divisions in hardirq.
- Read pre-GF119 sync polarities from DAC/SOR/PIOR state and expose them via nvif_outp_inherit().
- Peek output inheritance before acquiring the IOR and roll back mode_blob on acquire failure.
- Preserve cloned head encoder/connector masks using |=.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 240 ++++++++++++++++--
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  18 ++
 drivers/gpu/drm/nouveau/include/nvif/if0012.h |   4 +
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  22 ++
 drivers/gpu/drm/nouveau/include/nvif/outp.h   |  19 +-
 drivers/gpu/drm/nouveau/nvif/head.c           |  29 +++
 drivers/gpu/drm/nouveau/nvif/outp.c           |  36 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/g94.c    |   3 +
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  78 +++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  71 +++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  69 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  35 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |   3 +
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  43 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/tu102.c  |   1 +
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  35 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uoutp.c  |  13 +-
 21 files changed, 662 insertions(+), 94 deletions(-)

-- 
2.56.1

