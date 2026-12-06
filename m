Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB4F3606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 20:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Drf2FUJ0
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0731110EEF0;
	Sun,  6 Dec 2026 20:15:18 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id E51B9404D6;
	Sun, 06 Dec 2026 20:15:12 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796588112;
 b=MCtJl0LTPp48F9JiViiWHvDG13QrSubUiVR6wgAuFYjv+cdobRyH9cF8R8D9c4f23MdnR
 Z8UHmM4QCPeycjnltCCEKePSAskxbRwPtwg+uD6iArRm2VAf4gljIsrivjyWWDsfoWWeFAS
 oQco0F5SbxWaI2UsJTW3BAmCJQehbdIWVsD62xI35Yd6A2uvOoyWBeg4TgJAzVpT8R8NzFc
 HpCZOdQKQL+yKFvpDhCsgxbRgzXDMe+NxqcUpedGU4i1vMufD1SJfix8OddDZ62yTSCZTJ9
 cbm8tPm9OlslFbiW2Qv8uAZBL9WhocpSio5STK2Jcw+BfJm2193kS54RkH+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796588112; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=M6IS1OkHggk5ErkYI8jXSClsU9S/OU95n7HpucUgVCo=;
 b=YqusR0QmO2Xxkr2iZrhWGl3kTiBool9SJExUkXNUWPYTDjCd4IB5YdMhK+SLGTIp3pnoR
 PPrOrfxBIv/WoGYtttVH6GeyKJH+xxd4TbXb4J1qM0l0CxMaxx7AQdYORz9B/p7gXRc5ecg
 zejrwAKyLuCFy5MKrbVw3L3FZ1kOldeSBwGNKNRtOzLAF+u4rL+gmJoP2XxPq6IRaB1J1zr
 hRMFhaoPiRQ7Vau5eCdInWwpBqXfYO8SFAXXFZK1137lUGLdeYqsDR0jxSfKzrI6FQi9PPu
 wvqc71gBsRi/+vHBnJu61c7ssU1k7v+D+DJ+CXuv6odStetKAyE2NBsNe31A==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 371F2402ED
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 20:15:10 +0000 (UTC)
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com
 [74.125.82.45])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 25F0510E9F8
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 20:15:05 +0000 (UTC)
Received: by mail-dl1-f45.google.com with SMTP id
 a92af1059eb24-1a2af4c8d00so2825655c88.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 12:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796588104; x=1797192904;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M6IS1OkHggk5ErkYI8jXSClsU9S/OU95n7HpucUgVCo=;
        b=Drf2FUJ0gu0/XdiAd5zq3FSyxlnDJpLIvsQF4IY78kkpc9q7F2+C8vaUAHS6ISrw8K
         VLRkUWytBFokXp3TZWfpjip5aqL+YY1Ydj0Jv/NnOkZBbxUA/3tmXmsRn4VB1Pn+p5c9
         NU5WYQE37A9T9gFaqR4sD9Tl9fufAYcuFgmfoQ3tZ22sdOBeLnQvzdCgWOBau3lgV3R3
         K2FnDd8jY4wouuHC9azEsOrznH88pKjsndmEE8VdemGd/bCg/mIkqb/VDEj/TCY9/Tv4
         hRQiqz5Q+bPIAVcHckc8smv0GKlTxL6NZJVJmZzi6U10nAA3h9UCQfGrY1ikK7tDMYUr
         8VwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588104; x=1797192904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M6IS1OkHggk5ErkYI8jXSClsU9S/OU95n7HpucUgVCo=;
        b=Kc8oKL/mcH5bXoCzYfGZrsw/8STGxN3polu5F8l9KOmRyT2FDN6c+zaLNJZ/l2/DWK
         MN4khioOvwqf1/F/D0NIu8+SO18jC5JBuP60Ri2Xa0R0zA5v0JO/IV73fHpkONrI1koB
         shiXMmJL2v+4IkxELn7uxlnWcaCvhBUbhvlTaO92t7Jcg/7QX545ai/GuK3j6or7hg5j
         YsSPlqgMbf58V2tIZuppwGQ9nDvkg99H8qJz4M2XtM1b/LnPasTCwZ4/s0frmIX0TNI/
         x+sBqVKW46xT9znFBLIz2jIExzGI2dsX3gsCxOO/KjrvAKBY9JQo6Uy0r6JsGFHDOMJ5
         epnA==
X-Forwarded-Encrypted: i=1;
 AL+hErGHTslescTiI+bza5tVkobpEC6yAJvh90ivcgGpy5qn+UTiJg1fTBzutv7ngiIQXcFmMUlO6+iz@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF8DUCKfKLjc00BcbSpMTd0R4MCfGrWo2lsumDleMVdym+VR7iy
	9SOK4DnyFqVsS1dsCNKVnu0Ri2oXqlNVMpNcivZqZDIDDAYYVmoagMmN
X-Gm-Gg: AZFdTZdQamRcDUxDP1emjp+6eU9DyrALlYhbl1L0P1BPYnBG6gYpQSTl7tHtxUiGH9u
	y4pR4SmAtvJojpBhDC05yKQ0yCNkTq0HAW0JC7wVKSlv9dciCCW7zIjH4lmPHZpc+Cf+872bMt/
	zfQ/vBppfBbr/H1//EGq4XX5YzcRqhrey5XcknQEbhPvcC2N7qiEFWc/4tng1hOVZEly0MtmPlb
	7MvWzeXcDkTCudDPajepo8LdTjL/Y6wOfTY+rZ7Tt98yGsXnsG3EvQI9qD7I29II2oYURIXFM/X
	eOTj3jfxJdzHSz+nPu7mWQLQI5fERH5lfxAUXrmw+LVUWi2qkLibAC/34LOrxH2ipltm1n/Z+it
	XK0Y9aKTkMwNi1UPKCWLU4JQcDG4xkIdwYeC328q1z2yp+bLXx2uByXOXYsGHUSoIinV446qhJe
	KVSfl26KqMTl4UXnBVvu37rmgGMn3ZZ2y82eDNF5gw7GeYyy7DyoIV6Ys4zExStyNRN91pP01jZ
	x1SIWzWE0oM5j4W1HXRLoi3JW3L1Z7UtueJHWfMSKB2X2vmPAP/uJMLmqFH0twGAaxxeVDxeyq1
	TY1jJ0bhV5k8tB3ETIOESTf5lK9rQsS5lpxa5ka7oKwgA0xTulzrsFOFNBU=
X-Received: by 2002:a05:7300:188b:b0:387:2030:3894 with SMTP id
 5a478bee46e88-38752198ff5mr12962933eec.35.1796588104163;
        Sun, 06 Dec 2026 12:15:04 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521e5e7dsm37576780eec.19.2026.12.06.12.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:15:03 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v6 0/2] drm/nouveau/dispnv50: read back inherited firmware
 head mode timings
Date: Sun,  6 Dec 2026 17:14:55 -0300
Message-ID: <20261206201457.19052-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206180008.3847-1-muniquefeitoz4@gmail.com>
References: <20261206180008.3847-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: A6PEB2MHETGCY2IQQM7ROM7WUF3JJW5N
X-Message-ID-Hash: A6PEB2MHETGCY2IQQM7ROM7WUF3JJW5N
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/A6PEB2MHETGCY2IQQM7ROM7WUF3JJW5N/>
Archived-At: 
 <https://lore.freedesktop.org/20261206201457.19052-1-muniquefeitoz4@gmail.com/>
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

Changes in v6:
- Apply ADJ1000DIV1001 only to custom pixel clocks before nvkm_head_clk_hz().
- Decode all valid PIXEL_DEPTH encodings and track depth_valid/sync_valid in nvif_head_state so PIXEL_DEPTH_DEFAULT and pre-GF119 sync polarity are not misclassified.
- Iterate core->disp->disp->head_mask in corec37d_init()/corec57d_init() instead of hardcoding 4 heads.
- Drop nvif_outp_release() on readback error to avoid disrupting other live ORs or GSP-RM DP state.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 ++-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 142 +++++++++++++++++-
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  18 +++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  22 +++
 drivers/gpu/drm/nouveau/nvif/head.c           |  29 ++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  40 +++--
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  48 +++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  35 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  33 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  17 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  30 ++++
 14 files changed, 416 insertions(+), 35 deletions(-)

-- 
2.56.1

