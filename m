Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9F5606A322
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 16:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0qTqiHD
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 96C2910EE1C;
	Sun,  6 Dec 2026 16:03:05 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 945C7404FD;
	Sun, 06 Dec 2026 16:03:00 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796572980;
 b=BtmMFzUbFzpa5IMydDShTuc6LLxYPJr2JKagFqIXTeK/HEf2/y7Nfr5zZbUXyHrzE+xtm
 jTuNsplC11mWX84XcDZ1NdhnwPGUjWwYj05Czh0WofPR+Bcvs/r5WMMPUNuIUdXv5Cwe2mz
 nuA6BsEN8vIUVEABXqGK1YweHYz+8PYR2iLXVzBUAoOzFAyIn7ETEmdK+MH7q9AHe7QDORv
 YRnXBHK/SyxevdOa0jpEWRb0V9oVpimsT3zad1zuiUZ5ZFkHIXxxPx64YNzJ6J6lBzB2Zqu
 UxDbN0UV0035I25yDbdLrZb8EJgbcRDneIvQ+Ebn2hDGpmb4ErHvrXtkdtXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796572980; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=vW0wclv7ONqMNyauQv5CdPrC+OqbH2TYr5VPJGm0uWI=;
 b=jftSVQrYdCASm0ws9nql15F7zKp0BAFyrIvLZBEaIO2Xwg3P79g8ySOOcSC6esMGKUAga
 vUXEVo3sVp2Vq0KPjNJ/ABXi0h3yXyWahAI1n1pbTmyO8fEBnA0Rslvb+4uo9WEvbuUXX2h
 0rHsOUiqcNK/9xT8WwuoRHOSEeG4jldBI3bfHnIebnAXojlxAsKjHYproGert9na2wFiNIH
 l5LLSNwoAHwyHEUlngJUFIiL8L/jR0IwID/zkDm/YJPN1I8L4kthkaXPipDEWFkW6IbzSJv
 kEmdaW2FHq+h3n6oATwBesQ1Ayiz97FgnYqH+E1QDW0v9l92BEUDB0lCdE4Q==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id DF4F84044C
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 16:02:57 +0000 (UTC)
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com
 [74.125.82.53])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D903210E35E
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 16:02:52 +0000 (UTC)
Received: by mail-dl1-f53.google.com with SMTP id
 a92af1059eb24-1a2af4c8d00so2502480c88.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 08:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572972; x=1797177772;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vW0wclv7ONqMNyauQv5CdPrC+OqbH2TYr5VPJGm0uWI=;
        b=g0qTqiHDq+d/jcDCMuyOXO5e7LArPk1bfHhLWfB6GwC6DXsWi1wrlF9eu6tYYCF791
         Cvse7Y+YeXVItLlInMiYbcnBc8gVRqxNSslxwVsQ95ZCq8FWAAFijSXYeRDlkjh5xi5W
         W6+8Su8/+/RBfvQrdcUPO8ES93GhDf+TGdlZWmeOPNxQqYUwUwwmUFEMObK9vacCNOS2
         B6EEWtZfBr/3aqM+b8OoWzyQD027d0j36MCmWybka58Nhoyy2Jjl2c+HZvIJE0JSO+VH
         nL91Pz+BfesMMOVqbNBK2Wgk/Bjexcl/9b6ejcvNzLge8mFKG2Q3p8mNaKP5PjNo6/19
         PBPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572972; x=1797177772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vW0wclv7ONqMNyauQv5CdPrC+OqbH2TYr5VPJGm0uWI=;
        b=W9V+AUCwC5HI+JAsY92n/uT670WjOQj1mA03wu8nEt0wbeckO2XkG1OQNDZ2PJnXRK
         iM2AroHq/heun8AAYsgQgE4cossIxc4hdNzx4Zz6iLjKUcpiaRRP8NnEV3m832nSVd5C
         rAS1MBktGCZwqRVNWpRkJHqSikVdqsbcHT3z7bnL4HnBNoN8nXp/XUKYijkSsPn23DE7
         I89e0FOZL1DMHPjLp7JbyuiWqnSAsKHpH6HB/FzNg77/2sSK1vJA6kXog5Uo9EV37C9b
         euveEv0K+UDCw0z/fHYZo7tMpujH1JvAQTPxx04uFJ+TtTJGmktBtba/vgRafFc/qEmU
         Inag==
X-Forwarded-Encrypted: i=1;
 AL+hErERtuWQgMHboBYocfm0WE4r+2lWFJg2IbHXwgn6LYxdfrwgT3CzOugn4cS7wnEo4V4iiuSGRlQc@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG6l1VrHos/xVift9Gx3AdCSNvFcW5sFj+7tK1+H7qveqD+892j
	Zdaz/2VM+8mN+Bg7dxrsrw7z9kVvjeifOCh4Qs8V1Ec05ZUQPgXsU/tf
X-Gm-Gg: AZFdTZeK044LG7h0VfkkmkNfeiJki9VCRI9OVchlKdPQ1PpvZgPcwlBm0aPjAFSn3mp
	OYUFPlEBZERV3fs75AhHbeHR3KNzL6IUDTEl83Sl0BWtlpuX+Jncutc/Q8YWcHdSgmYn9DRSROn
	OIte3D1Eqg1EkcVj5TVWnUMtCBtdlk7XWMvn5HpJWyr3gxvlmWhAHk2CdvQMeNr4I2QmPZVcxkd
	foc0JJo2LCR9ulD9KbjGhBS1KfGJVohleQSpzFZV/x1yhL+31ulMIcgjF+v3vuCJndgVW+OXu+D
	F/b3WmK/adKsYrzTtp5zo6bqiBMsg9Y6tAUHOSq1YeE8E2xfffs/3GOkoWI+UKLWT7A+hP6DbnT
	ZywGtCDPbC5iM6xBAgthZoIZrjzm17RZlHNRo81zobEgpcPszHtc3biZvcosyzVygkWqOkJ7xnb
	PdWewlHjZpTg4yF6YePHiqyt8w1oa3qm7W53uCeQwIrxnFI/94n+nIhFhU/naXGR+Y49XLTylOY
	+Oi3Kj60GcO9jyQB5ykKU2baZgngI01rjx0AGqZh6y4/kb4r0RXom9pW24j0l/ImF+xlDb0DIf/
	S0ctAq21TZvAEBW+0dUudCPGTI2+Sp6j3BwzNbM=
X-Received: by 2002:a05:693c:63d4:b0:386:e392:5031 with SMTP id
 5a478bee46e88-387520db8fcmr7824597eec.14.1796572972065;
        Sun, 06 Dec 2026 08:02:52 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875207adecsm35775940eec.3.2026.12.06.08.02.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:02:51 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v3 0/2] drm/nouveau/dispnv50: read back inherited firmware
 head mode timings
Date: Sun,  6 Dec 2026 13:02:43 -0300
Message-ID: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
References: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: OQIN6O4BUFX2TUUZAWV3I34IKRHTDRJG
X-Message-ID-Hash: OQIN6O4BUFX2TUUZAWV3I34IKRHTDRJG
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/OQIN6O4BUFX2TUUZAWV3I34IKRHTDRJG/>
Archived-At: 
 <https://lore.freedesktop.org/20261206160245.108965-1-muniquefeitoz4@gmail.com/>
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

Changes in v3:
- Widen hz to 64 bits and mask/apply ADJ1000DIV1001 in gf119/gv100.
- Drop spurious WARN_ON(1) on valid non-18/24/30-bit PIXEL_DEPTH encodings.
- Install the reconstructed mode via drm_atomic_set_mode_for_crtc() so mode_blob is created.
- Fix u16 wraparound/bounds checks and skip re-reading already-active cloned heads.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 66 ++++++++++++++++++-
 drivers/gpu/drm/nouveau/include/nvif/head.h   | 13 ++++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h | 17 +++++
 drivers/gpu/drm/nouveau/nvif/head.c           | 24 +++++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  1 -
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  6 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  6 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  2 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  | 25 +++++++
 9 files changed, 151 insertions(+), 9 deletions(-)

-- 
2.56.1

