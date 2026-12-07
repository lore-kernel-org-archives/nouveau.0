Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16816606A334
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 20:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y0I/tdNz
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2D79010F66A;
	Mon,  7 Dec 2026 20:00:03 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id DAABD405B0;
	Mon, 07 Dec 2026 19:59:57 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796673597;
 b=gogxjFoPT2h+gpIMS9xrHyEoyfI0lyh17blODfZhz9rXelnO30JryILb5pxyebvfZlVKa
 U+4iv6JYMLi1faKuIEka6yk8rPaVUzKtxNkzuHpg16jvzRDMr16yZFlPgj/OgIE4ZZzDKyH
 efY+tENbxislUcWM8r8z6berFL0dGGXrQxvaiU2WWirm2zCNaEUwStveeXM92J4ztQkyVoY
 P8JdW8p33K6AUNWqd6kGTrDqp5Ddp4OmeEFka/9qv2aIv/24Jz+cAS0CYN+xMhUPKQwFPAd
 k7qMky4uw+IoIAAiarL7OmULfvJclJdOqogg1g81ecpbo1IuZKhxSMUZmhMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796673597; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=UHUFI33AIInV2vqX7HUr2St4HNNAxYjroaVYvepHNbs=;
 b=I0J/4pJyr0jpr3L8FidFuKy3K0vwMIHjuSzOoQr3pybuVS1dNlJ6RXl14FXkaYGaWfN8a
 1U+MvPF7wUBUDQBjhck6iMdC99hXxntztpsb9O6LcqGFTMK0JumVmw177JehvxhaDWkd1uC
 tDrJzQiaS0T3VkYYbj3wtM7RdhRLPhuY24YsqpGNp9DkpQrFHfvhi0YYrkGRazBox6y4fLv
 Ha41tuq+wmNK41K9mF7P1ohY35zdxdczLociI023okoz5kbqBiA3hOdOCvJ5H80FWPOyOmO
 PnYqN3ErCgbj0WVXttH0uMbZ/eDs+bcWDKWBFWnqK8esUcFqvncbbHfUUkPg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 49CAD400AB
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 19:59:55 +0000 (UTC)
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com
 [74.125.82.41])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 32A6410E0E5
	for <nouveau@lists.freedesktop.org>; Mon,  7 Dec 2026 19:59:50 +0000 (UTC)
Received: by mail-dl1-f41.google.com with SMTP id
 a92af1059eb24-1b589050416so3906725c88.0
        for <nouveau@lists.freedesktop.org>;
 Mon, 07 Dec 2026 11:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673589; x=1797278389;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UHUFI33AIInV2vqX7HUr2St4HNNAxYjroaVYvepHNbs=;
        b=Y0I/tdNzQXo4mZcer12f6/AKf+NV5fYUIfRLrFQc4gvNppqrpAkdHzmC4WILVgHSs3
         hBGDTy3j/FQt58vZg17Z4hOApG6c7z7brurlo1ZUz6bkoREMXXiFngL3cS3U10LZ9/6P
         mrQktt/Mm9HDHhJiHuT1t3IStA/fx29P/LucE0gSIH/8zxrOiXMKyH1NgR3QWjpPqEQu
         iGqBb3PQCAxlfNvZ30ioZmZMIShITbnTp2JJsT6ulW2RJMa271eQZ1dCo1z/dalXAyoq
         O23GwstWuwUEjxOxybjIXle/79AwSQGe77dHdM1mQnJ49dRxCt6BtCvWZ2XZI7xsu/ph
         ct+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673589; x=1797278389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UHUFI33AIInV2vqX7HUr2St4HNNAxYjroaVYvepHNbs=;
        b=UUxXg/f51gWTFzZt6rw+9bZbSNCHlwIc3Qg2OaxSwm47SlIFGK+2Tu5TpCEBv/eeIg
         k1UVZsL9wJSiJsvuvI0CaFitVgVagbUR2KNs5tIkO7ya6WHKF7KgOt7nRERHD3una6/+
         nvz3UsFzWCM8/gYBlENrDznZrjbeZwqERfgBLvz+SW+if+0/hSjLwvKj1n4gzNRCIbxT
         /AvfMVv8YRpIlOTcDi/KH/FJEx2oPelzWeFKUEre9rvJ/F0TNJEG3dvuAFHlxCyDXRty
         2GHC3g5bPBCSTzhAwpW/uenexy0ICOtPBD4anE9tYTChWdNSA4v2h/6NbdOrXfIWQp0B
         ns5A==
X-Gm-Message-State: APuU4Z8CvTZGL+cAu9NgEKA2pL7pIfmie/Ndcdk84LE5Qwa0xhCXMkb/
	UVky7bzA5CPtTcKK4LO+mXY0Iqw4Dn6sI7VYlzPNEJ9Jf6BxJuvleWJumSy0gGjD
X-Gm-Gg: AZFdTZeiP3gArmBlqyDDEohRw+9ayerhDKAr2Ppj01SU80hd4wZGu+2imoqym80kaL3
	m1XzfQwJ0bI+B/dfrj/S7TiPGfyp3pwgfp+nJykLdJdo38bEIiX0XOGHMxq2c7yvLPDEKPi79u4
	nyKy25F9GRJJIC0mDZkrAUap4ObsYWE/Ndd7+wsM4nYa2GKm0PdZqZZBT5XHYCQoKvLM2fwhkXk
	kl5AEmmndU0jlfFed51DybOhL91obmH0irZezbFmcP/GZSIZDZ19lgvHYZEJfPWOFtihYWyejSi
	tU6zOFdvhWyttcbWDSy63fcp3hzpQ9/IB/lOeKVzhrhymxEFz5fw0FGWYAnEMe3Xzxf52pHmTB2
	5TToJX7ff0sRMCT2ojFLaohbHREaN+R6i42iEeKyK2fX7SiqRFq2xpIcKl9+hV97jnJqpPUvfj7
	X4qfsqpP+LZobah6B/EuL6OgVdCwYZ7dPbgJm5AE2uS10Tbc7ZrNUqYlZmrMr1x0RwOxrfNE9id
	6KB5PqZcxlAdl/uUmxpDdzQrWTYhZC8EBtLEPTABaLe/dufBTAbIkHAdxMvJVDaFagAu3GyprjE
	8wEE17/BeiQRVlXb6Gjjtz593rcWHlP0K4zChtHzl1TLkT3EyEV7D/mEoEU=
X-Received: by 2002:a05:7022:f315:b0:1b5:9bdd:5036 with SMTP id
 a92af1059eb24-1b5d70cf968mr11025640c88.13.1796673589050;
        Mon, 07 Dec 2026 11:59:49 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521c17a3sm48496256eec.11.2026.12.07.11.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:59:48 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v14 0/2] drm/nouveau: read back hardware mode timings on probe
Date: Mon,  7 Dec 2026 16:59:41 -0300
Message-ID: <20261207195943.6803-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207185448.18860-1-muniquefeitoz4@gmail.com>
References: <20261207185448.18860-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: JAEXLKND46AZQROBELNYCLA34ZRPFPDU
X-Message-ID-Hash: JAEXLKND46AZQROBELNYCLA34ZRPFPDU
X-MailFrom: muniquefeitoz4@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Danilo Krummrich <dakr@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Munique Feitoza <muniquefeitoz4@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/JAEXLKND46AZQROBELNYCLA34ZRPFPDU/>
Archived-At: 
 <https://lore.freedesktop.org/20261207195943.6803-1-muniquefeitoz4@gmail.com/>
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

This series adds NVIF_HEAD_V0_STATE and uses it in dispnv50 to reconstruct
the active CRTC mode, mode_blob, vblank state and private head atom
during probe when inheriting firmware-initialized display outputs.

Changes in v14:
- Set `state->or.depth_valid = true` (with `depth = 0`) for unrecognized
  `PIXEL_DEPTH` encodings in `gf119_head_state()`, `gv100_head_state()`,
  and `gb202_head_state()`, leaving `depth_valid = false` only for
  `PIXEL_DEPTH_DEFAULT` (`enc == 0`) on `gf119`, matching
  `nvkm_ior_state_depth()`.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 272 ++++++++++++++++--
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  19 ++
 drivers/gpu/drm/nouveau/include/nvif/if0012.h |   7 +
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  23 ++
 drivers/gpu/drm/nouveau/include/nvif/outp.h   |  22 +-
 drivers/gpu/drm/nouveau/nvif/head.c           |  30 ++
 drivers/gpu/drm/nouveau/nvif/outp.c           |  39 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/g94.c    |  11 +
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  44 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  41 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  40 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  63 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |   5 +
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  79 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.c   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.h   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/tu102.c  |   1 +
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  36 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uoutp.c  |  18 +-
 .../nouveau/nvkm/subdev/gsp/rm/r535/disp.c    |   5 +-
 24 files changed, 698 insertions(+), 102 deletions(-)

-- 
2.56.1

