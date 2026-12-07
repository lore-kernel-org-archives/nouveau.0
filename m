Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA4B606A31D
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 18:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLa4zdVk
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3574E10F5EE;
	Mon,  7 Dec 2026 18:55:09 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 1F62140543;
	Mon, 07 Dec 2026 18:55:04 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796669703;
 b=IZgf3drL4MlvxEVK+byItskd0O6QEqnj0BGvLFnp1DqN3JVNZ/EOlcrHkFi3SS1BZrBSZ
 ijvMgZ4juk+0P9IQ1Nsh9M/fKJIQ3mnzWtC5FVbrglnv08pAm9CXL5cApjaTbk+bO63s7TL
 Mz3H9FPXW2hP0HMfWEW4RsIvKy1tEXG02U2oIA2b0wucSWSK4iRd1ErnYFsdnrocpujy7Rg
 bdJqty1AMtZwJd8vdTdehWcuB/9N7w5TLZy/mp44v0RVqvxZrkywuk4Ew1NvZHUX0SbZtWP
 RmT+dh2e/KX+xMkk2qKKSA9O4If81jAZsQFrDAqa6lprIJY+sHsB9slejFBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796669703; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=JXwFQSvo+F6Tl4zujjQUO3KwcnfE3R1/zr6h5Aort/U=;
 b=DMjnYsSvYfy5rp3qd2fqmM780oE1bZKgUZJY2jC0QMM23KqsrIsXrfdF/ys6eSQBzbgAg
 UDPD6d2qJSq0SdN2HNar9XKQN52lVX/92yWZMxtjIKKtA3X0bD16uL7Ar8mTiL1HqW5XKH0
 aqWbk4kU+JmPk3Ud3TJ61VrLhDklrk/1hfzhC09dMPdxPu7XuX3+95OEfO7C4yQGz6y5BMo
 qQohd8KT7QRzDFJoK+rQwwJ6WjEeHz1zyILphfZMtnooi05Qx1ogP9/H3PVk5XC5kjQmKt1
 1kfAaY5CcOCURqlG7iiVCM6SO80Lk/C0756VxY5Ney202Spm45tOq3Hp1ppw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id C6761400AB
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 18:55:00 +0000 (UTC)
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com
 [74.125.82.52])
	by gabe.freedesktop.org (Postfix) with ESMTPS id BBD2810E608
	for <nouveau@lists.freedesktop.org>; Mon,  7 Dec 2026 18:54:55 +0000 (UTC)
Received: by mail-dl1-f52.google.com with SMTP id
 a92af1059eb24-1b5d5f12565so2600071c88.1
        for <nouveau@lists.freedesktop.org>;
 Mon, 07 Dec 2026 10:54:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796669695; x=1797274495;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JXwFQSvo+F6Tl4zujjQUO3KwcnfE3R1/zr6h5Aort/U=;
        b=JLa4zdVkYqU+xdI/iEuinL4PeI9CDeAQ+ogInbhtV26kqqiS8vzwFoGvXsvcXVHCNh
         ovLFXbHFT15a+wYkdg+8PFpa9+IyuQLs0taJx+jXwHKzYP6xEb3GdgxffgG4hljFlFU3
         X/aqQVH3kFGhlQstQelMjCgMJP/MJmWMSovhZphkFdoZAT1mTGzc1dQW3w5QXyFKyUiy
         swATn3nlReSZeUgmm20gnbXiBfIj4zW6qYd8Q4Wu3NeoMbvLmT0RX+eG7AMFi0VcNNOe
         F4bxYj8gZd7uotBjsP7VTBeufeQDAdF9LR23NDuUVupaKsWaVSfE1Xej30whNDJsGjxW
         Y6Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669695; x=1797274495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JXwFQSvo+F6Tl4zujjQUO3KwcnfE3R1/zr6h5Aort/U=;
        b=aXMSFJF5ZRfcXahiL/rBk8k+j/plca1ekit9zexeoO6UmRoDwn2XUATvAHMd400Uzy
         fS7gUMj9CH/JN+15DW+qD/teKfwU6S52bPG9chr4J01DRDLet61bTnEyQKbAdPqVRImx
         V+IrA9VzB2HWCjMxKLe4Tspr5BXGHSPgwl+yD0x0hKqFGWA9QcZCeHRq9n/4FIUZ1Nh5
         zjummWqPTftLcZhx8r//Z8kLDV2M039JVAwoKra8wvLRDtPfsrI6+ANQwJRDM9WQwgyt
         BHn8Cn3RlUNehJhqSMt/WM2Vx4wRXXlgOZCouCVosQpiiHw4HP0pZAb0FmBnCCu+Pmp2
         Rf6w==
X-Gm-Message-State: APuU4Z8tlY47Df6iEdgOtkawtialqaF+YVxZepHZ5o8QOfPDWhPAqSD0
	V+Jjh2bvT+MYf6rdmvK6f8MJg+sUo5Y8gvmchjYDf5OZyfcxgXtTraJ4mT0Lelfo
X-Gm-Gg: AZFdTZfPSSaaKpQYzie9O5KyDE/bwQw5JDOPHwG8/KKkSfSpO3R9C54mqRo7XeLK3Xr
	DtAsvj46fiOelHSSWxaP87G/g39xGTZ10jgjNUy+OUyWfArExccjYIu+6oOOllFBRRa74STgori
	I4ACd/8BigJNU/IJwAnUrg9TvRuPxIGD8xOkyMLLodiG+3vTmRvWy8lagjYEPpzSlq3D1LKY11Y
	xF7BlVuBXEke/CGovjdeda/dYnSfPuwCP5Ki6PAnCEsxBAsRYKRhnhX2wiwD2ddM9mQW5Nvl4Im
	ufplQtaEzPT3mJrewuZg77hvmIb9yNOkcnKy/D6Hs81dOCmR2a5913/EKTMBU1eWY8sRfxBLI54
	QAKj+ESoOYVtXZPzBO41DsuQOfbXafhjV1wMdj40IsWabPwPXZaWS3RU849PtuftgL6fT64AKwG
	mFXT5QOqMI2gG6dctkb3Wg/XgJwyO7eAIxxCPJ48J34aUBFun4zl3rT3uyQOEjluMCz2p5gygHU
	omTqcdco+WQsFVMuRxrZnA9ClQmF+Rxehh9S5Ljo1zN5B0gh+YryVTpiuw6+VipyrJ6FISDB7Gn
	WWQu1FuFEYHvhahhTV0VkeIXgZDFnE2Cf1c6+g==
X-Received: by 2002:a05:701b:4346:b0:1b3:beea:eee5 with SMTP id
 a92af1059eb24-1b5d705ed11mr9504368c88.1.1796669694720;
        Mon, 07 Dec 2026 10:54:54 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d63d04e7sm37818840c88.1.2026.12.07.10.54.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:54:54 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v13 0/2] drm/nouveau: read back hardware mode timings on probe
Date: Mon,  7 Dec 2026 15:54:46 -0300
Message-ID: <20261207185448.18860-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207170313.11255-1-muniquefeitoz4@gmail.com>
References: <20261207170313.11255-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: QHBT7GDJYVOBRWBISSXFB2GU4ILQL3WJ
X-Message-ID-Hash: QHBT7GDJYVOBRWBISSXFB2GU4ILQL3WJ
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/QHBT7GDJYVOBRWBISSXFB2GU4ILQL3WJ/>
Archived-At: 
 <https://lore.freedesktop.org/20261207185448.18860-1-muniquefeitoz4@gmail.com/>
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

Changes in v13:
- Gate `ior->tmds.high_speed` updates in `nv50_disp_super_2_2()` on
  `ior->asy.link != 3 && ior->func->hdmi && ior->func->hdmi->scdc` so
  Dual-Link DVI and pre-GM200 TMDS modes above 340 MHz are not
  misprogrammed.
- Add `depth_valid` to `nvkm_ior_state` / `nvif_outp_inherit_v0` /
  `nvif_outp_inherit_info` via a shared `nvkm_ior_state_depth()` helper
  so pre-GF119 `BPP_24_422` (`depth = 0, depth_valid = true`) is
  distinguished from `PIXEL_DEPTH_DEFAULT` (`depth_valid = false`) and
  rejected with `-EINVAL` by `nv50_head_read_hw_mode()`.
- Check `!!outp->disp->rm.client.gsp` in `nvkm_uoutp_mthd_inherit()`
  instead of comparing `.inherit` function pointers.
- Document the Supervisor 2.2 changes and new `nvif_outp_inherit` fields
  in patch 1/2's commit message.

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

