Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770EE606A32C
	for <nouveau@archiver.kernel.org>; Mon, 14 Dec 2026 22:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vUVKQIu8
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 6375410FAF3;
	Mon, 14 Dec 2026 22:24:28 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 3942140664;
	Mon, 14 Dec 2026 22:24:23 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797287063;
 b=w41ZNezSqjAA1ANiEC8jQIKFHS7Yl2FEb0bNkJp9EkLQv3rNsWumT3J1e49TrwjufztbD
 /VOzjWtjCpekzrQWnkv9hrmoxYBxs/vy7AErZ1Zaawkczf99+T5FoZHRVgcyDbep9f9DMS0
 HEMNfE7RCCSsqvNVyxoAwlgbplz+laNP3mKmABXfYw1Y72BO5tBqzt3D6aNwywuFuk7Rvf3
 hbq1uMqZWn10Ae8RwzplB848G6i+OqfevzUpG+8BQUhv/HBZ3W27eEU/+V7Y79aONSDgx1C
 Fuqy8QQ40XBnlIciShiAMLew8ED95StUm36s1y+TuY4G+kXCme1cUiu6sDUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797287063; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=Y7eN572wZTpQ40frZBlOmjkwwhx/pEfMqdlS23zyI2A=;
 b=qpcUZtrf/ICN22Hy3K+vUeMz4CDP9bQacJqAC2ND4wjI9hUg+sj4ML/0n+Q3jDfray+pK
 WYYd0zYw8+xXt1jgTcj6d18XE0YnlRCFOth9KTYi3QQoqVmoKQSjOu3CR8PAZDtyYYI7xTv
 3xZTUA0PHOBINd/v5sH5L65PDxA8cyvAUcsadwkrSMVM64ia27dD6tyDuNsTMOUCh3C+hDZ
 77chDkRtd1iWt376P4bawn5BcL/DyhnXhIs2OfDVm1QOCxDWHyurWkoG5qv7LEQW1kDI1he
 iToWp736cyjl7vHBcXSEVAnvjd/n3i/FQS79225USBHEWfbZnm2LALWmtctw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 22C4C401C9
	for <nouveau@lists.freedesktop.org>; Mon, 14 Dec 2026 22:24:20 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 115BD10ECA3
	for <nouveau@lists.freedesktop.org>; Mon, 14 Dec 2026 22:24:15 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso1293455e9.0
        for <nouveau@lists.freedesktop.org>;
 Mon, 14 Dec 2026 14:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797287053; x=1797891853;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y7eN572wZTpQ40frZBlOmjkwwhx/pEfMqdlS23zyI2A=;
        b=vUVKQIu8MOsEneNk8EDoJXdRo2Tz3DbqKzbaYZoAIz2naEthD3LxwxgXXOVlgg3YTQ
         QuVR0VXKSXceF8YwMDdaIAAgD4t/eTht3zVn1+vID6l3jUtT0aomdp1iGXpsSyMAEVva
         PvQrgdEDp1XsJdes6osexZm/+8VbvgUNPPdA96+nCBo1gU4mdPQ/1TiNDN41SAvOm+cR
         +stkclU8tPt/CP+qaH3b8xz+R2TkU2vqg0OnOACPAb305whonTr/ddBfTEMEz++2kUDt
         8TUL8UealrZohIqINtLw09mnev4EaBZYKGIcx98bPxrYERFQOgNUPpIY0Q7B0Ff8Tf8r
         Beew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287053; x=1797891853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y7eN572wZTpQ40frZBlOmjkwwhx/pEfMqdlS23zyI2A=;
        b=qjXSPGSvvDbjlLusyzIuWUK1tTXkhqM+ihyd3x+h5y+9y3aELEcKQyfDb05ChlkCEK
         BHRAMB4iL7wCoN3ffjnMTEprHpD9S0rqHrZ6oSnzIZB2Yma6ZYCsRbFW2eYteIAihYvF
         Uo6gpS+CvmdP9j5WSNZYsfhnGfMklP066LZYWiD9lPL1TPY5La65M4DVl2j7hGeSjWLr
         Ixoo3DnBFHIOUSK8E4gxTbaV/CWHmKdAoePiIgD+eZVqyL4cADk1pxURygHZaQfN6d/g
         V0ZahaKs4hRwhtwsXtj18nG6/3q8LXvJp6NWNDI687PwYMpY66ylBjIepVHPK03FuF03
         DbFA==
X-Forwarded-Encrypted: i=1;
 AL+hErHx1fMqO3wl+3YrivJFt+rmX5XdSyEDMX0qTk4VZNFM1aeH3VWKIV9MukTeo6DkDtJxudWsTiNW@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+b10zsXHKYuZrhW/ydfX2h+V/nQDEchcCL+1LNCuOMbd0NJXo4
	W2t6+F1+qUZsI1q4XUrU5NkcoRFGvWUCARRXURoTHIgOahZCh26Ynby6jSfntGKDzxU=
X-Gm-Gg: AZFdTZfr7JYtMexhFb+N8azKWMVFRqK51oEydXP508NANpS73oJusb5lkDkfcRok2La
	P7XPq9tXQ4+qndrsOOvzFMCDWWMaBAHJE0yUeELSwN48YrGyZ9vHjDhIVsNsinjoqn4QGizpN5m
	V5D6P0wVZ4z+Hmj485vw/S3LVva1PE979yxnzdaEpE90wwf5WKqMNOyJSH8dxLUyk0k1joVT6sn
	Y9bkT9XeSzFepekbwzICBNyXhHgYL/GPyseNK+DyCqWmjmYz8GN6Smh5cOhGzJjCpBwO3vbH4ff
	QRV0fyL53CyZkrolQAMoyrNCgdNAU6lFC3AO4mk46Rc0cFD1NBWhBwGee3aKa04+D0IL/YE81xY
	gHOzrzHAJNmr9xMS7m8P+f1N6AuNk8WlsM3XuQFa0AIfvwRWfbYtT79QKfe+8MqcRxBUwgqRMrT
	gGwtMfvNNATqVbDlU0rr4urN23UX+rSw5z/xVK2MahK5U2VGdG8gK2FlStwiCe28ZGE8CwLupp6
	eo4kpwQNpbHFGgsSpxTys1OUBxl3kaLQ2be33f3C2xWp9QVfW+vX+KsUUOmemk0pqBmr1RaxNBo
	4mi88NLFPPSo6lUUl3EOeJT1r3BeFsUBZHyDBLl47KovwCTr9z/Rt2O7s8op
X-Received: by 2002:a05:600c:4e93:b0:4bd:868a:337a with SMTP id
 5b1f17b1804b1-4bd8b91a00cmr7891125e9.10.1797287053259;
        Mon, 14 Dec 2026 14:24:13 -0800 (PST)
Received: from alienfox ([2a00:f29:260:a91:a2ac:c1db:ffac:4])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897ce769sm38855475e9.15.2026.12.14.14.24.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:24:13 -0800 (PST)
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] drm/nouveau: BAR2 sparse VMM and Hopper+ UFLUSH fixes
Date: Tue, 15 Dec 2026 02:23:16 +0400
Message-ID: <20261214222318.17420-1-mohamedahmedegypt2001@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: CKAK6GR4Q5JNKPOJQZWK5ZLG2LPIO2WG
X-Message-ID-Hash: CKAK6GR4Q5JNKPOJQZWK5ZLG2LPIO2WG
X-MailFrom: mohamedahmedegypt2001@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Mary Guillemard <mary@mary.zone>, nouveau@lists.freedesktop.org,
 Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/CKAK6GR4Q5JNKPOJQZWK5ZLG2LPIO2WG/>
Archived-At: 
 <https://lore.freedesktop.org/20261214222318.17420-1-mohamedahmedegypt2001@gmail.com/>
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

This series addresses two BAR2 issues exposed on GSP-RM GPUs, including
follow up fallout from making the BAR2 io_mapping write-combining on
x86_64:

1. Sparsify BAR2 VMM PTEs on GM200+ MMUs and keep unmapped BAR2 PTEs
   sparse rather than invalid. Now that BAR2 is WC instead of UC-, CPU
   prefetching during FBSR suspend can cross page boundaries into
   unmapped BAR2 pages and trigger GPU wide MMU faults.

2. Implement XAL_EP UFLUSH for Hopper+ as legacy NV_PFLUSH does not exist
   anymore. This is important as r535_bar_flush() falls back to the
   hardware flush path while BAR2 is disabled during resume.

Mohamed Ahmed (2):
  drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
  drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper and Blackwell

 .../include/nvhw/ref/gh100/pri_nv_xal_ep.h    |  9 ++++
 .../gpu/drm/nouveau/include/nvkm/subdev/bar.h |  2 +
 .../gpu/drm/nouveau/nvkm/engine/device/base.c | 16 +++----
 .../gpu/drm/nouveau/nvkm/subdev/bar/Kbuild    |  1 +
 .../gpu/drm/nouveau/nvkm/subdev/bar/gh100.c   | 45 +++++++++++++++++++
 .../gpu/drm/nouveau/nvkm/subdev/bar/priv.h    |  1 +
 .../drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c |  8 ++--
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c | 14 +++++-
 8 files changed, 84 insertions(+), 12 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c

-- 
2.56.1

