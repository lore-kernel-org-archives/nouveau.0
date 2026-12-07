Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0489606A31F
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 00:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qysbWiuM
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id F29BC10EB1F;
	Mon,  7 Dec 2026 00:16:36 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id D35FA404D5;
	Mon, 07 Dec 2026 00:16:31 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796602591;
 b=eN3lWbHcxKsDL7Z8KOe5q6m0BohBN2kAIRlPWM/OPA77SKpOUffEFk8p2wkQg013P5Tx2
 TQ0M4Q6F5IOIC/1AjdRigqACAJqENtWmidXxA8EF7uXu69jz5V8GWYgrG911oSBqOHOq37e
 YCY+KKVvYlxjiVYYY5FV3vfZPtGkUoMv0VRzLUnAvBNWT02FWfAxCBCB5Ql8WTS5nk2T2Wg
 j4AnqjO+eBZG0R9Yf+BAbcwvdaEUC/Jp3cxy7ZEJ7Y8g+qTidtk+1uapPMpQ17yzfHjeFY1
 3NXfUltC/bsSSeSm82MKnFz1IviRA+nmPvTfdSOp2rLMKEUnrs0sn4IC9cWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796602591; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=j9Ao3ItiC8oiQZec46fKaCfzf8OD13W4d3jwh/RVQKQ=;
 b=jPMHG9r5YfIoA5uMXBYPy/4xpYegk7wk6qKrn66CdfXoID3wuLygKuS6PMbY0nt/KR8le
 9jjOBE2FREU+WMviw7ZfiLK/GvVM3He2XzEvEzsX/A+N9hzV4Zophb/XNpETWwFKR6eJgGO
 UmO0ZBpp7Iy7c4B/V929Hikf/RuOql0aeqaHkVhas1xvM3zHxVWRl54S/ZrdXBR+xCZCGnW
 VPWTjbyarRLARBtxOE4QYRnjjssGQst6H2zBm/lXk/tCn9VUaof6tffUYK0tc9Wmw8UVFL7
 6Xz/1U9QLzt728kZBfCjVqoyJ/YpXEvf2eouFoMaLSaACUmPEa8FyCRUO4oQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id D2FFE402ED
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 00:16:29 +0000 (UTC)
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com
 [74.125.82.48])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C1CC710E20C
	for <nouveau@lists.freedesktop.org>; Mon,  7 Dec 2026 00:16:24 +0000 (UTC)
Received: by mail-dl1-f48.google.com with SMTP id
 a92af1059eb24-1b5d60183f9so3280171c88.1
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 16:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796602584; x=1797207384;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j9Ao3ItiC8oiQZec46fKaCfzf8OD13W4d3jwh/RVQKQ=;
        b=qysbWiuMi3xoWy2BhYdFS7QuiJ3l+9jWlUwQNq+qGrDPPrJ1zsfb09UK2bAUF6Y8cs
         obOf1liLb/1bH+tkVsxmSuF6IRzPMVmk+pM1LPSrEXAlNwpxuYalRjx3EeerqxKO9C85
         TuPLchZPz8Tal9ywqwM61ZznSZ0tHNAc55Xsccw2jy1pnYqTicQSVPp9xQJdoQM8/CT+
         IYU5VsXVm5oEnsbq5yBtFX0DucTPmcjzUn3ElGwLT9ziF148EX8Xb69SklXgVC28N5Ju
         OgaTFvXn87Om4TgVveJw+tIpue37Xzl8h3TkUAM6KkdqHWcYoxNjVZLvkUCoDibHA9sY
         BCFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796602584; x=1797207384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j9Ao3ItiC8oiQZec46fKaCfzf8OD13W4d3jwh/RVQKQ=;
        b=RgNVwsh1dpxtXv/nb4ZlAuPpufyXn+m7J+Z9XgMy6H5FW2bEzs1+XoikDX06GQMEBB
         /JCBu+7eyAh02dp/yyqROIhHGgxDQ/DPrUw2uK42c5qiLs2tZt/9yZB7R9DLCiIvlcQq
         Q3ujKIp0cnF6RwvhCFjClT7ZH9BFFancEe6GWDbGCUrcue9MqqjNhI/fS2huJwq65N5h
         3k5kAcLzyFwihndq5/Jvj3keF9yFiT0nzMkxJ+RTLRBLq7Ei+zFNMvvZBWLOxLJ7doJq
         dg66vR7sDoedo7VC6fDfODcl0q/RfpUrCPStV+nZ/zCBB/99C7KErRDjzwBgxyvZsqxY
         RU3g==
X-Gm-Message-State: APuU4Z8XMb/1Ha25MX2XPRn9bPJoTk14LY0/7BSF77s50EmFuniQD4Q4
	cQ4suSJBCva2vSabv0wVrrqOCu5BgPZbUpE5/YVXjrhSMy2WLxwVIqoDlH+ZnbeL
X-Gm-Gg: AZFdTZcV0pQIXhjwFKRCcg5mCWH7XGnnfg0OJFgvEsOnl7aK9j2brfYNWJKUqFmILCP
	ANWnwVXoPSrT0K4VDU8VNk5YrFKHZ/Y6CpTiETpFHnSPxRwvEGcBidOAfMJUE054FBQ3/XHOEUU
	R+VvcifvERk7tekGPh8JH8GR9kCxpPrH/JISFaAS91AanOU3Ao5305WNNYkiKMNsSd8+oQsFA4W
	xZ+cMuwOnzDe41dBG11x8vwL+zZ1dZzPCvRDwyGsYhuvN3qAcLbI9C9wQIt5eVVDCiPJIZzcvLB
	L8OXdlApVqYg7OVID8ZhUZNMST30G9R89VsC+Ob+yuNl/WYmqQr2T42stiW5KajO/bfucV8m76n
	5o30GTb/VX8xIuUiEcCo1SZIA6nWT6j0BcUjRIaTc8s1hN5ueKY/V8BJJs0YIHsEKloQ/AW1lT+
	4rOJrEBvMcySmU4pq3vONUo2qMLRTNDKr9z/7+sQ9blcZi4ZZDt4rVeulZh5jsf+fHqNOUtOMpN
	Fo1McPPtR1A4zloK2Mnd1gwYO+nxOiDvMQY1d4gltvezR61RRDoPkV2coQWbWjC4NKsgIu4c5+A
	t6TWolqMWVvN2FTdIUDv4k/NTNGzbf/hdZV7ZA==
X-Received: by 2002:a05:701b:2906:b0:15c:1679:1cc7 with SMTP id
 a92af1059eb24-1b5d7270fcamr7797522c88.37.1796602583717;
        Sun, 06 Dec 2026 16:16:23 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d644109esm33274004c88.8.2026.12.06.16.16.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:16:23 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v10 0/2] drm/nouveau: read back hardware mode timings on probe
Date: Sun,  6 Dec 2026 21:16:15 -0300
Message-ID: <20261207001617.7384-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206223828.18686-1-muniquefeitoz4@gmail.com>
References: <20261206223828.18686-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: B6M42FKDTX6MPQKW365HJC5VQD6JVOJM
X-Message-ID-Hash: B6M42FKDTX6MPQKW365HJC5VQD6JVOJM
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/B6M42FKDTX6MPQKW365HJC5VQD6JVOJM/>
Archived-At: 
 <https://lore.freedesktop.org/20261207001617.7384-1-muniquefeitoz4@gmail.com/>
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

Changes in v10:
- Add a shared `nv50_ior_depth()` helper in `nv50.c` decoding all valid
  pre-GF119 `PIXEL_DEPTH` encodings (16/18/20/24/30/32/36/48 bpp) without
  a spurious `WARN_ON(1)` in `nv50_pior_depth()`, and call it from
  `nv50_pior_state()`, `nv50_sor_state()` (GT200), and `g94_sor_state()`.
- Guard `clock > INT_MAX / 1000` in `nv50_head_read_hw_mode()` so
  `m->clock * 1000` cannot overflow the 31-bit `HERTZ` field on GF119+.
- Halve `mode.clock` for `NVIF_OUTP_PIOR` outputs while preserving the 2x
  RG head clock in `adjusted_mode.clock`.
- Reject unsupported non-zero pixel depths with `-EINVAL` instead of
  silently downgrading them to 24 bpp.
- Preserve each cloned pre-GF119 OR's own `nhsync`, `nvsync`, and `depth`
  when calling `ctrl()` on an already-active head.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 285 ++++++++++++++++--
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  18 ++
 drivers/gpu/drm/nouveau/include/nvif/if0012.h |   5 +
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  22 ++
 drivers/gpu/drm/nouveau/include/nvif/outp.h   |  20 +-
 drivers/gpu/drm/nouveau/nvif/head.c           |  29 ++
 drivers/gpu/drm/nouveau/nvif/outp.c           |  37 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/g94.c    |   4 +
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  78 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  71 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  69 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  35 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |   5 +
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  77 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.c   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.h   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/tu102.c  |   1 +
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  35 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uoutp.c  |  16 +-
 .../nouveau/nvkm/subdev/gsp/rm/r535/disp.c    |   5 +-
 24 files changed, 750 insertions(+), 107 deletions(-)

-- 
2.56.1

