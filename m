Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD37606A32C
	for <nouveau@archiver.kernel.org>; Thu,  3 Dec 2026 17:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hyZpJfZs
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id EA28C112A9D;
	Thu,  3 Dec 2026 17:28:04 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id E5B0D404B0;
	Thu, 03 Dec 2026 17:27:59 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796318879;
 b=KpHAbGbpOHdVGjW2S6Hm/HyROSNEOgu4+TZOWLlS2T1h/KVo8ER9CJH6veur8aWSCIbVu
 qTPqovtBFl4oaCf/RCFq0xzGSCgSXC5F5MJp+q4U4pAaI2AJXKNW8+uY/6OKe3YRmK9RG5i
 4Xg+xBQ891w5BAgE5m6x0GeufzK/ndQXHdfleEVqMaLDstd+SOuOrxyHWP0yaY7Kph0hQOQ
 DgKK2XRIFVcyVPLigMG+q/q2NVT12GE6s3WSEE//1G4TczLQeRQRWUW+HzRsOPv3UH2P48D
 XLqLrmH7uja52aHUh86YdKoUIb8u9hIg2LKqdMzIo3QoaK8PA71Z0gL23+cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796318879; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=+89Bk60zP0XeIDSmSEQYvlx6Yvo/s6Y/vMpJdRZ6n3s=;
 b=VbeX68Q6q4I8KqlxnvvaYoLPN8dqQSABa4HMlA13f05wrf9lBzb46RVTgnC9JlLdpOsdH
 9evp+S5IRAgEHVAeCY3CBg9uou2TpP5LdTWgMZMkH3QrMz0XfN1xS1hNtLsCLEO3R2e3G8h
 EdbcziyaDySqyKywxYL/bVCUU2Q6n0q2JDMRSCKfLWU/3HErkVTOLe2d/tYVizhn8xQEtsx
 x0RhJzPN+7pTMmLiP3gJmfdOd9vIeXAYZlwIyefjGPKpLqV7pM+w6jRrE2tk/4vVuPdp3Hu
 CcvyptOZ+gLj7jsFBFMujnINziSktmTDMtNt97Yx3xRyti2RVhFgEKzzZ//g==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=google.com;
 arc=none;
 dmarc=pass header.from=google.com policy.dmarc=reject
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=google.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=google.com
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 48B054039C
	for <nouveau@lists.freedesktop.org>; Thu, 03 Dec 2026 17:27:56 +0000 (UTC)
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com
 [74.125.82.70])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3648010E807
	for <nouveau@lists.freedesktop.org>; Thu,  3 Dec 2026 17:27:51 +0000 (UTC)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b5d5f48795so38421c88.0
        for <nouveau@lists.freedesktop.org>;
 Thu, 03 Dec 2026 09:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318870; x=1796923670;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+89Bk60zP0XeIDSmSEQYvlx6Yvo/s6Y/vMpJdRZ6n3s=;
        b=hyZpJfZscg9es794grZxMtpnKWmOGIiqCaUk96h9ty7Nw/RPFqdDlnWDd46wsknvV5
         iA1jOhCNjOxxskZ36N2r73GYKE08m2oc2YFt8Xl4NvSFOeXjeV+BygNun36F9kZ4M/wc
         AXRamqw4hpuhy8xULFP0CQ7NxDw23hJtvIH9oqyFRJ+De3IUlzj05pMiN/TBPQ3RmoC6
         UJe3FMrqWVHVerXeJ/+Eg3h/VNdJwSDZfwz1JVTyiQN0kJqlrDDD5G9fkFG0Z46B8jRh
         FM4oINyaDUt7I8vrjr7AvLDjcZYu6X2yrr0YDmrNZ1KBWbQoWUQdCMsXs4w4iRH1nqKr
         XepQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318870; x=1796923670;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+89Bk60zP0XeIDSmSEQYvlx6Yvo/s6Y/vMpJdRZ6n3s=;
        b=YAsjpijv4OnncozWbYprY72U57FXLFP0I8C+fJhuVOAz5FT6ATJ+JpBGhP6RtsGtPO
         uapqiGPXtU40PqDRBzMVhpXxNuOcjzcz8PhSM7mOWhKXHRWOfgQS73mXSoXmVw1z0y3p
         ElDWN5kVxbDa99kF5YYV+p4Cx+iuVKuZ0pJ8WMqX8PKDbcDEoNWtALx7d2zLLtQyu8QY
         15kaDDUd3DsHkf8JWIrYwdWfmzMBua9mYwBpmO01IGCFdmRpIRm1ovHjsz6TI2H8W2u0
         rUcOQqDQ0eubx8y4kmmNSzEXjFpWKEK7hybTo2ahEpzbawye1eW0WpmIvfg1qxwupdQw
         0Trg==
X-Forwarded-Encrypted: i=1;
 AL+hErGQspERhz46u3UDuvtMQp5AaVLJGj89EU4p3s/SI9YXORLQiazAzEej1qaXSJGjwyhWDZIxcBvC@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9Ydmqc4t6Ya/5cY+1hBylVVMN9N9WnIr498pXmHUHyVZdzlNiv
	ZNyxWrjxl1myJRoLAClJ5qnHjIr8IoBEnXmrlBEXfIFOe90za1V20Dq0bPpyWSySCsP55E9y3nD
	BsLpv3L1JyA==
X-Received: from dlfz4-n1.prod.google.com
 ([2002:a05:701a:8444:10b0:1b5:d4a9:9c68])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:2207:b0:166:b307:5855
 with SMTP id a92af1059eb24-1b556688160mr63001218c88.0.1796318870034; Thu, 03
 Dec 2026 09:27:50 -0800 (PST)
Date: Thu,  3 Dec 2026 09:27:39 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203172742.470932-1-irogers@google.com>
Subject: [PATCH v2 0/3] drm/nouveau: Three fixes from Clang warning audit
From: Ian Rogers <irogers@google.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Content-Type: text/plain; charset="UTF-8"
Message-ID-Hash: V25BXCB4LEU2WXVRDD6PMQ5ZKYAN77J7
X-Message-ID-Hash: V25BXCB4LEU2WXVRDD6PMQ5ZKYAN77J7
X-MailFrom: 
 3lqYRawcKB4kv41tr45t11tyr.p1z0178rn7yv565.s4rrqr5x612.14t@flex--irogers.bounces.google.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Lyude Paul <lyude.paul@maintainer.cc>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>,
 Ian Rogers <irogers@google.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/V25BXCB4LEU2WXVRDD6PMQ5ZKYAN77J7/>
Archived-At: 
 <https://lore.freedesktop.org/20261203172742.470932-1-irogers@google.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Three fixes in drm/nouveau found while auditing Clang warnings
(-Wswitch-enum and -Wconditional-uninitialized) on an x86_64
allyesconfig build:

1. Map NVIF_CONN_TV to DCB_CONNECTOR_TV_0 in nouveau_connector_create().
2. Clean up nv_connector and return ERR_PTR(-EINVAL) instead of NULL on
   the default branch in nouveau_connector_create().
3. Initialize primary_crc in crcca7d_set_src() for GB20x RG CRC capture.

Changes in v2:
- Split v1 patch 1/2 into two patches (NVIF_CONN_TV mapping and default
  error-path cleanup) and aligned the NVIF_CONN_TV case with the
  surrounding switch formatting (Lyude Paul).
- Carried Reviewed-by from Lyude Paul on patch 3/3 (unchanged from v1
  patch 2/2).

v1: https://lore.kernel.org/r/cover.1795106937.git.irogers@google.com

Ian Rogers (3):
  drm/nouveau: Handle NVIF_CONN_TV in nouveau_connector_create()
  drm/nouveau: Fix error cleanup in nouveau_connector_create() default
    case
  drm/nouveau/kms: Initialize primary_crc for RG CRC capture on GB20x

 drivers/gpu/drm/nouveau/dispnv50/crcca7d.c  | 1 +
 drivers/gpu/drm/nouveau/nouveau_connector.c | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)

-- 
2.56.1.911.g883d8bcb20-goog

