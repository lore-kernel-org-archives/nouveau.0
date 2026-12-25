Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80677606A31A
	for <nouveau@archiver.kernel.org>; Sat, 26 Dec 2026 15:26:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ug5/r0MZ
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id CC18310E4D4;
	Sat, 26 Dec 2026 15:26:29 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id B2F804067D;
	Sat, 26 Dec 2026 15:26:24 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798298784;
 b=a7kikOUBzlJVtwyA9Q/ldu44KynD44xDOKQrB6MmMcgy1aAaif65+RjZB9DhSNiAFdbuc
 CSUounJYsqmfjdu4WAjugncn9ekfNJqhXYDXoBcmWTQNgWAtjJXTD8vlss9HVWIOSMS5sfc
 9IOlZHOW9NftOsqoJ7YIx5FnPF/23yPg2Kup6jxjRDQx1dVjpXjF5LdwqNqz5UXtPisWj/c
 XqpSK1tgpI64aeGoFAQXq2XPVo5UVRXGJYZk0iMh0DdSmTaQ+RUccoZsnDPZn1+LKFW+BCq
 qDhSNlX6s79YuuLYJjw/sznjzPMxcPxXelckLfxwOfCq4clldW6bmf2I2OdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798298784; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=Trud8nOS9+71uXnP5LLp68AuyKhsfqqqdEQygtRqQ2w=;
 b=Fp1xhunLSMcOm3yAwmAaFykIhTDjZ2vtvS7MWRT5KcFnyXfDwyQMlqV2QXwbebWba9cJ+
 zE4VXIBEq7+Vvo0TD1J1YnpaGLrVxR3A+TmJ9ow2NXsZjlA8hTnR7iQAy4zi+mEQ8VPRrSa
 ti3xS6A7pGbIvZdNiUYrap2pvaRh8DEyyQxQoHTi1OY0Pf70k/95I3sOiGqN+hlAcbrc9Gp
 CaZ7ngT+4FehzFmAtxR0SocS4U3IQJJC04AjrZJHlRcoAqxdebkMhsUWpxynSsjzKK4GeBz
 qS6rCbVGeJpHJA/45KIV+CAyWhOHkH4VbqZPstdryDK3GIjXrlEMc0pRgegg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id B56144005D
	for <nouveau@lists.freedesktop.org>; Fri, 25 Dec 2026 16:41:15 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9F66F10E0B4
	for <nouveau@lists.freedesktop.org>; Fri, 25 Dec 2026 16:41:10 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4efc3dab70bso1949867f8f.3
        for <nouveau@lists.freedesktop.org>;
 Fri, 25 Dec 2026 08:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798216869; x=1798821669;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Trud8nOS9+71uXnP5LLp68AuyKhsfqqqdEQygtRqQ2w=;
        b=Ug5/r0MZDJOYYQIq1abJuu51axvSg7x+Sq0GRkJCeHLQSQNcdY7ULge0SDpNEMs/2l
         7bBBovHWyJLySVGFL6d92JxbhOuNjhFbTXAjZmV50LtK++s7hr4aQcK432dpC+t/J4j1
         BO23TzqaXHszvC1GNkr4r5kibqHyDM4YP0a15W1ZwXjOLdeql6xhH4sCbLcX3BbE5Qin
         Dn32vXiK8nFTJ59kA1f8vDuN638bZG2MbgCIVX8Qs0GRPa9G+kspeI23tGXA2koji75R
         WBTkzuraVmNaQOY0msj4ZlLX7bCBAp4SYuImZRyXx0TLC3u7i/WDIjRFDGgTafVl/qaj
         5Vug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216869; x=1798821669;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Trud8nOS9+71uXnP5LLp68AuyKhsfqqqdEQygtRqQ2w=;
        b=WVdJcPUzrbb/fNL+kFPCEtfzCIr4sX3/XFh/uHgxBUEzzCEj1OGTnJR8gNM4o/ye/o
         VliwR2EDAVf0Nm7THPD66Zsr1gkSuuiv5NdR4yznfoPvOy0C5e6m58OwVAnBaWZy6HUJ
         UraOk/sgwjULhMdxljVdukStxFgMBe+iMMT4A47hQyx+ZzUiBtY3tKOoiziEtKgKlKKE
         inDi6n4badbyx/DB9Nv99UzSlPdsmQnw4P9XiUatw2QQ+lUsEmLwY0zUb/ztVCvzRClo
         zhlAqEi7fpjgh9Mc+5XddjWrNTEDe61Dle8j9FoAshFP80Wk/aRWP6plUUDaIoGO5HQL
         OdzA==
X-Gm-Message-State: AB4q+uHPbeIppjhJ3Hrduhh5FeU0r2MzDNaDSi/Cn4yEBYX7tqoRbEaz
	R6lAp5WqURMgFooGVTIXncaKLaPCoWL3qpg50cZDNPs3Zf1w2vMnJgbV
X-Gm-Gg: AZFdTZeDUEbg237Eq+ZJPF1MatAjhr2dccOLb5urWjLs92rEy6EpNPzcPLfwAr6k3Q6
	EKI+kh9LTIwesGq17Kvvywuq1HxLuhWSdmi+myzKYimuaZfAy7ykRD2YwUJZD8Mt06gHSPbTIsc
	nY3h1gW4/pAKJApn0xe/AnI8DQMRHzxa05PHNssCg91MfpVRLk6ubLxKE6mMJkQlGghX31SXhry
	d4Ui1cTHeOuZrtPGVsjWt5odWG6syhy/wVCowuEXbFD4QFZuFZsCdt5vKuGoseSh4phqNlm9XoA
	wx+v8NG7mW3nME7oEYO0h+SJ5pmcW4gvxqDdljqh6tPs1UU+6q3SFbLsTN6qP52Ip+O5TnARzxM
	kfxFzzgGDf8SCpC8nxwxHOaVm/9sACa7sblxp+jbWDxBLCUdnOVfnmHl2sIAgEClt6lxewpp0C8
	8UOoLEicqwa0o90uTqpbSZpHopWoNjaVSpvRwxhkXzkaMGbSj+JCtuQOGXgITw25xi3+5zTcrWW
	NKXL/346KQm6eh5txsaVK/bFQU33o/1GIPcbP2+OO0boiOd0CcuX0qLcQJAVLJnMaSbFek0oPbi
	lwHKKCH5IuEFxAEKFpGNsW8//eCvGRTt/Z+WHeE=
X-Received: by 2002:a05:600c:8b17:b0:4bc:67b9:d1ed with SMTP id
 5b1f17b1804b1-4bdcf8e8992mr210509415e9.35.1798216868837;
        Fri, 25 Dec 2026 08:41:08 -0800 (PST)
Received: from fedora ([2a02:587:201e:ce00:efa8:cae3:b27d:ee5])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm256423005e9.0.2026.12.25.08.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:41:08 -0800 (PST)
From: George Karagounis <taterraster@gmail.com>
X-Google-Original-From: George Karagounis <mail@taterr.org>
To: dri-devel@lists.freedesktop.org,
	inki.dae@samsung.com,
	lyude.paul@maintainer.cc
Subject: [PATCH 0/2] drm: Replace deprecated create_singlethread_workqueue
Date: Fri, 25 Dec 2026 18:40:01 +0200
Message-ID: <20261225164003.53845-1-mail@taterr.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailFrom: taterraster@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: BVVG5CHSBNG5JXRFNYELQMLPCPVFIYRA
X-Message-ID-Hash: BVVG5CHSBNG5JXRFNYELQMLPCPVFIYRA
X-Mailman-Approved-At: Sat, 26 Dec 2026 15:26:22 +0000
CC: nouveau@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org,
 simona@ffwll.ch, mail@taterr.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/BVVG5CHSBNG5JXRFNYELQMLPCPVFIYRA/>
Archived-At: 
 <https://lore.freedesktop.org/20261225164003.53845-1-mail@taterr.org/>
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

Hi maintainers,

This series replaces the deprecated create_singlethread_workqueue()
with alloc_ordered_workqueue() in the exynos and nouveau DRM drivers.

Both workqueues handle event driven work (userspace ioctls and display
hotplug IRQs) and are not part of the memory reclaim path, so flags=0
is used.

Best regards,
George

George Karagounis (2):
  drm/exynos: Replace create_singlethread_workqueue with
    alloc_ordered_workqueue
  drm/nouveau: Replace create_singlethread_workqueue with
    alloc_ordered_workqueue

 drivers/gpu/drm/exynos/exynos_drm_g2d.c         | 2 +-
 drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

-- 
2.56.1

