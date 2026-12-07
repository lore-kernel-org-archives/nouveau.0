Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D51606A31F
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 17:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCYTKMnf
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3A8DB10F4E1;
	Mon,  7 Dec 2026 17:03:37 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 163C540534;
	Mon, 07 Dec 2026 17:03:32 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796663011;
 b=PRVFoGAhcDMHm7D67LchRRZVrs6uH9LSUTNpm2W8Fq0SST7M5P6YLUbSTJvUU8XKLU/Ej
 uQMVRcNliJCo8qHyFUWO8l1kSI5/xhOOY8rw0vhHq1zEBlfagM3IYeEL7oy63H+myKYkLOY
 3IHXzXFKhV1DxMsTGgvfW1pRFGpSy1NJJyitsM3vmcUqdrNr2MQ78lts3+GlhHGCrZfJvjV
 odG3KX7V19J74+GBxpGEAAew3ayYKQSdGDqg1igXXAqbvY5reYj7b02UABpf/SIcfFfUjuO
 TLGZmrrRvfGCeZGubWSd6SGJec4cf8YcdIqi/ygJi9Bw+OUao/zQF/as0xdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796663011; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=sr7DjDYrZA8iwdinqS1jCJNLtbPHXx6oHfcno7dBe8A=;
 b=EwfkNhYDgT/56KrCVlQxZNA6DvLtpoawau+g5Fx6B+hH6bqpcRwyWcZuZJUODD7h+4ier
 VTJ1HLmQ8DyFzEfq10cQJT0x0VWemWFurZQID/qjbbTiQRndeNzJqikuLbFW1h1GtoZKLQl
 P8Jpqqxxfb8coPA19QUD1qX9ZUjAD7HjIy6WWROdun3nSTTAYrceujmfPo83pYYXJW1eGrc
 bZwGzGP85EPfcdJTZ4Pv+yumANTapgB/Vz6FGrUMw5HomtZTD1FtOj8hmxWQtmQiW7PPoD/
 U8IGk69Oxt/tOPEXk/VIfv1Aw842EHMT0RkISvnDRN8wPMBBnJfBdpHWklMA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 0C58C400AB
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 17:03:30 +0000 (UTC)
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com
 [74.125.82.45])
	by gabe.freedesktop.org (Postfix) with ESMTPS id F062910E5E9
	for <nouveau@lists.freedesktop.org>; Mon,  7 Dec 2026 17:03:24 +0000 (UTC)
Received: by mail-dl1-f45.google.com with SMTP id
 a92af1059eb24-1a2af4c8d00so4711629c88.0
        for <nouveau@lists.freedesktop.org>;
 Mon, 07 Dec 2026 09:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663004; x=1797267804;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sr7DjDYrZA8iwdinqS1jCJNLtbPHXx6oHfcno7dBe8A=;
        b=PCYTKMnfcOj2+4lnUP2QZ5xxDHFV4gMrSc1KOkm6cmjPf6mtkYYE+weqMU48Kl3/Yp
         D3uYglHZg/Vm4QLlVJ66+OcphBCEMicE0DN/7/IMoRrbocMwQwxJ+eOL1PJU3SNegPVp
         X/+ehCDwqHqUaX6s2tPDCM5D35ebR/QGAPJRgUGW4KmSL8Z7/ZnIc29lhTQYHY8IdA7u
         jyunzs7Wuv0aHeCxrLK42y85JvTNWoFVjAMCQkDxe1+Di9eVotBnZOpDW4ENnxb8SyKR
         KTYMsb1OMwB7ZyPTzhfz7C+bTFcuFjCgPf1h1Sh+PZbDbECb4rm2+ISa+DJErCzRlVm5
         N9KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663004; x=1797267804;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sr7DjDYrZA8iwdinqS1jCJNLtbPHXx6oHfcno7dBe8A=;
        b=NC4QxLrnzvl0ikH2xN/c1ANDHodPwXy9d9PRs6ySx5KE4pZai8zVodzbvA+sMZpgo/
         gBT64HqMmZO/jutN7g55X+4G+zaGVr05EugkgRiG1SfztfCUHbAmpKCKHG4AaKCVTOSN
         1pfdqqQAGQcTGvPPSKFQ4khWBZwMJ8XM95U52GLPpyspU/FDtzLTJNVzmVQ7aTxdnaDW
         ryTxdZb7rm4z3jSlNeDTaHIybyWNcjwq2iOu88p1mlwy/wkpZgUDQkaw+Z/VHxOvVcaD
         QwFUKFn/s+M9qT0AgCuD7UWcESG7LlG349yEcjVxYIzcJc+E3+9hg92nY/DgW+hmelrI
         80pw==
X-Gm-Message-State: APuU4Z90886sOds0/QEashzdLTYXnkCtzizVaQKtjmRNiC6rAvKgYPjS
	Bl7OHKMaSKQOMLweahTrHa8x4FcBsjzsj3M7qnsiEr213JtY2fOfA26qBMzk1eFO
X-Gm-Gg: AZFdTZdnKMFXgA3ohidVYQagl32eCf7DyCPdHw5pxP4azWXPYBb56RZqQ4diQyIWJBH
	MrahFNQgf2go0qt376vHtR64MX95nvDUver+U/Qu7Zjwu+gXpndTTdyyomRbiuIKyKmqLzDeW1U
	mhG8otQaruhxQ1D7gpwqcsdBBWnai2E+p8z2UEepis+f3+Lgs0nWJWX0wgquVeCrxS+72TxBQ6E
	qX6RetBQxZKsY/nG/8u8EmTaBwYZ6+U1KJ/7io18d10am5+q1//RhQoxCUZzkwOjIKawk9titGg
	gNR6j6TLcwcyWJi/bJC8pWA7KVWsR5HnbanJKv9TO7kW1z7P5yWlWzv44iME3RmJB6afkE8GM05
	0x12AhPFGKlv/uqpEDRcKf2D4WBgW1yMjmPu13Vwg0Im5XrmQ+i+s4YcAVcFBn2FS2h/VUHNz/H
	mBGQTglbOGS2uzGzOavWXRw0D0DvU3c3I9gQ2GvpvHpvZw8YUY8m0z/e+JXM8pgg71L0R3aRUe0
	aJgJ6PsLMqR8mrUEZHi0bt1xLsp/1uogI01Ljnh0hwJ2jNvt+NEPACfI2gScllLoIt078HYVjaW
	LNkxd7Scgr8ymzpdOAAwqwCrjqzBHnDQ2uFvng==
X-Received: by 2002:a05:7023:e4f:20b0:1ab:fe29:5081 with SMTP id
 a92af1059eb24-1b5d7107c22mr10536707c88.20.1796663003481;
        Mon, 07 Dec 2026 09:03:23 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d643dbd2sm37688235c88.6.2026.12.07.09.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:03:23 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v12 0/2] drm/nouveau: read back hardware mode timings on probe
Date: Mon,  7 Dec 2026 14:03:11 -0300
Message-ID: <20261207170313.11255-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207010725.4103-1-muniquefeitoz4@gmail.com>
References: <20261207010725.4103-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 6SSBN5SZ6IEJ2URRKE5X3EJVSGW4VNZ3
X-Message-ID-Hash: 6SSBN5SZ6IEJ2URRKE5X3EJVSGW4VNZ3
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/6SSBN5SZ6IEJ2URRKE5X3EJVSGW4VNZ3/>
Archived-At: 
 <https://lore.freedesktop.org/20261207170313.11255-1-muniquefeitoz4@gmail.com/>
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

Changes in v12:
- Keep core channel assembly seeding in `nv50_display_read_hw_or_state()`,
  update `ior->tmds.high_speed = khz > 340000` in `nv50_disp_super_2_2()`
  for SOR TMDS outputs (HDMI 2.0), and skip probe mode readback on
  bare-metal NVKM (`!info.gsp`) DP and LVDS outputs where Supervisor
  1/2/3 cannot preserve untrained DP links or LVDS dual/bpc8 flags.
- Expose `depth_valid` in `nvif_head_state` and report `depth = 0` with
  `depth_valid = true` for `BPP_24_422` and `BPP_18_444NP`, so
  `nv50_head_read_hw_mode()` rejects them with `-EINVAL` instead of
  remapping them to 4:4:4.
- Drop the dead `outp->lvds.valid` field.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 266 ++++++++++++++++--
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  19 ++
 drivers/gpu/drm/nouveau/include/nvif/if0012.h |   6 +
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  23 ++
 drivers/gpu/drm/nouveau/include/nvif/outp.h   |  21 +-
 drivers/gpu/drm/nouveau/nvif/head.c           |  30 ++
 drivers/gpu/drm/nouveau/nvif/outp.c           |  38 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/g94.c    |   4 +
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  44 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  41 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  40 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  53 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |   4 +
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  64 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.c   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.h   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/tu102.c  |   1 +
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  36 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uoutp.c  |  17 +-
 .../nouveau/nvkm/subdev/gsp/rm/r535/disp.c    |   5 +-
 24 files changed, 655 insertions(+), 102 deletions(-)

-- 
2.56.1

