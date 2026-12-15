Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC651606A31D
	for <nouveau@archiver.kernel.org>; Tue, 15 Dec 2026 19:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4HlY3Ko
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B4B1311225F;
	Tue, 15 Dec 2026 19:33:00 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 9E0C840658;
	Tue, 15 Dec 2026 19:32:55 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797363175;
 b=VZZ3OXFD0wTcZbTBa/0P0OC3xS0XMZ25Wf1FrPqUHKlzwFpiVV6mp4gPeQlZ8sQDJLD1G
 V5uTbBmzHXhiC7zKEKkg7jfO9wYyOkRfp4jO7Pg4B0OZx/znXLlpLplUqEznvhPIZhw8eac
 X+Zl9fF7bLOHXckD5bjANbDMNSSLB9A0BUEcETKPDLcqWZ31jjJpVNTiSIziEOkBa8qvw6T
 aGLbpNxfYwbf4MwD6Bt1oNtBzJN5Zh1gef7oatz8UxqyJTJPYpHYeHmqboNAM79TJ9C/VBc
 NBo+udWqbytTJOY87DMEAitkUjD0HcSi39mo13IePQyq5JwNN9bzLFl/RBNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797363175; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=55iC76Nfp6chw6BXog5Wuy+/h/Mtc0ezkjPIHtwm/vc=;
 b=G7VdZciCAcYXLy8t3/TZbc+IHQmfdFIzcz982LIc5Obm77U6NnUb9nJp2MP4E+bUfjLXH
 V1uFcTsDICJXtQ7DvEDgFFg3RBE6/HkObxKmOyhz3jawIx9gjZuTG4gbxfV1fnO0jejqXEi
 SvmlcM55ov3nqbvLIfVGfr/h+VIODjfFNPvo4N13rnBEd1ghkq+tsypTx2vqZZJqwi97UDT
 2a6eaxCZy5UcjE63uHC9wzKdcGgDSikPmQaURizJjuRBveD0USEI88Fig/wHsqKdBXc3sJk
 2iJnn0Y+RHPu0Rf8nb+eLi5oBT8jZDP2XMwZjKqTF8SADCtlGe/GgsDO/RHQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 4A23240192
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 19:32:53 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 377EE10ED66
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 19:32:48 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso735628f8f.2
        for <nouveau@lists.freedesktop.org>;
 Tue, 15 Dec 2026 11:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797363166; x=1797967966;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=55iC76Nfp6chw6BXog5Wuy+/h/Mtc0ezkjPIHtwm/vc=;
        b=N4HlY3KosUd8xpAZtaQls8/wQt7lPfP7BwB6mWtsGfpFi1/VHZqCd0f1G7vwUCuxS/
         v+N1tassFJmvfYn5woSfz/G6P6OH1HgIKtXr9PEDENTd6xM1cQZfqxWdMYQ6PZNuuk09
         CUDcvIBA0RmwY/4SbqH3eLNhpvpydw4kys53wANRbcCWB3LGU5/48241sKoQR2SONpBR
         n5LC7CqG4UyST3Fdzkf3uoBjL1UpIIDxMDByLTsb1+SbhZeIDP5QLjngOnqLo9PRgLpn
         3LDDJtILQTFUMn64ZFWDt7c+Pwh2y//JxmSMBLDcmLjwzna38QinIeNhcEP09EwhebeK
         +eEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363166; x=1797967966;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=55iC76Nfp6chw6BXog5Wuy+/h/Mtc0ezkjPIHtwm/vc=;
        b=Nnam8ErRHbfXTFYAT9tBvmKABEyobv4l9UJRbmis6w2KUxhd63N0rdT26PLfEgUZzD
         BRlHuBUJro26vg04Gvi0V/B+k/EZrSMmP+8e3rrJD24RU3kwXoxi3VrFZSBTGIfBjSLp
         rQhi719pQDS51VIAqOeljXUXSrURwkLAOZruK13zfhWuUK9zv4rux4N58+Aeb0s7PXQW
         B4DUfN5BBymhN/EiF/OIMNAruJ0nl8QC6ua871LW6jf+Hdyg3NJaFII/CUMR21DBGedy
         Z2PnWMsRmWueCCHh3ZFIzigcwlwXzv+lnLFCW2rIem7HfrJ8adnko9fsO+QJ/8py3954
         VQsw==
X-Forwarded-Encrypted: i=1;
 AL+hErGpwWh4VHhC2db9j3U8X3M17WOKEzP5fC6yMtqQHCXEaHLaJ1X8q9kIxnT7i+jqppMgXO0eKeZI@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFS2etkpCeVnDJWSi9VY9XUdO6Uo+8eY77d4eLeThJf9nI80qgE
	RU7YR5gRiPTII2PU1XuDZ/Z0yVnnLP4/e0cV2PwZcK0xeF6cClxeT5MD
X-Gm-Gg: AZFdTZdlkEuEyArFn+r3jHUrc2/4IZpxHIrEhr8BljgPfnXH1afnYtmPsY4BGJjdJ0w
	a2BQgoOeXA+koFfNcQHUxX5xgP5PaEJKwR2WwW9IR+YjrTzx7ZndZ769QiOQvf7JAjH6ku7DueH
	4iYN8V2nERKosgsPfvSJHjq8TKDI1CleWmNDqGUoFk3ZkcIyKhkEfgbGDoBjFqj/YeN8triEjqe
	9Fdb+AbopSlSwCT+R7hmozOYhUwjUdKbaHF+Xn974BsVyXFZFWC8MlBEI7ylBaMvxxedXSXF6LN
	9e/5Fu5/gZyvMQPkhANDdO3W7gDbyw1q1W3QnIQMGIZpkr1xz0ruRIvznDLrL6ssMCwsPFbfCPj
	paEcuvUDc3I8whoni/VZOzQwaiZyhRfc71HsHHue/mH7vHpBNNM572Dvm+gp2TmnZzxY23ROrOH
	s8Z5WXfbHZy+7AKpVIMTnblIBA4l2FVQEVVxsXkX7yAs5EyEstl+lgJzP+ngZV7ufXaoVaPnfoO
	MijnAa2zcDpHUio4LRpvsNPTCGwhU2YlmWOb5GrzRQ2NKL16ntJ3VKaLNIAF4sovlsfMg+S0sms
	kMMvMdSz9QBeXiZG1cjcVeeZQ7TBPi9ng99KR+WVAWX7jiv8Nz4RETVlDVvBXOprig==
X-Received: by 2002:a05:6000:27c5:20b0:4e5:5137:a642 with SMTP id
 ffacd0b85a97d-4ea5bb7e173mr444594f8f.12.1797363166344;
        Tue, 15 Dec 2026 11:32:46 -0800 (PST)
Received: from alienfox ([87.201.31.233])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5d4cdsm424652f8f.31.2026.12.15.11.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:32:46 -0800 (PST)
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
To: linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] drm/nouveau: BAR2 sparse VMM and Hopper+ UFLUSH fixes
Date: Tue, 15 Dec 2026 23:32:24 +0400
Message-ID: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: MLS4WTTTQQAU7SZT32HLAZ36XC3NMITD
X-Message-ID-Hash: MLS4WTTTQQAU7SZT32HLAZ36XC3NMITD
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/MLS4WTTTQQAU7SZT32HLAZ36XC3NMITD/>
Archived-At: 
 <https://lore.freedesktop.org/20261215193227.60877-1-mohamedahmedegypt2001@gmail.com/>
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

This series addresses some BAR2 issues exposed on GSP-RM GPUs,
including follow-up fallout from making the BAR2 io_mapping
write-combining:

1. Sparsify BAR2 VMM PTEs on GM200+ MMUs and keep unmapped BAR2 PTEs
   sparse rather than invalid. Now that BAR2 is WC instead of UC-, CPU
   prefetching during FBSR suspend can cross page boundaries into
   unmapped BAR2 pages and trigger GPU-wide MMU faults.

2. Implement XAL_EP UFLUSH for Hopper+ as legacy NV_PFLUSH does not exist
   anymore. This is important as r535_bar_flush() falls back to the
   hardware flush path while BAR2 is disabled during resume.

3. Issue mb() before the WC bar->flushBAR2 read in r535_bar_flush().
   Callers only issue wmb(), which does not prevent a subsequent WC load
   to a different address from issuing ahead of prior WC BAR2 writes.

Changes in v2:
- Patch 1: Use 12-char commit SHA for 4ffab70118f8 and set
  vmm->bootstrapped before nvkm_vmm_boot_ptes() so a 32-bit atomic iomap
  rollback cannot write invalid PTEs.
- Patch 2: Split out check_completed_token() using <nvhw/drf.h> and drop
  bar->lock in gh100_bar_flush() since each thread gets its own hardware
  token.
- Patch 3: New patch ordering WC BAR2 writes ahead of the flush read in
  r535_bar_flush().

v1: https://lore.kernel.org/all/20261214222318.17420-1-mohamedahmedegypt2001@gmail.com/

Mohamed Ahmed (3):
  drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
  drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper and Blackwell
  drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read

 .../include/nvhw/ref/gh100/pri_nv_xal_ep.h    |  9 +++
 .../gpu/drm/nouveau/include/nvkm/subdev/bar.h |  2 +
 .../gpu/drm/nouveau/nvkm/engine/device/base.c | 16 ++---
 .../gpu/drm/nouveau/nvkm/subdev/bar/Kbuild    |  1 +
 .../gpu/drm/nouveau/nvkm/subdev/bar/gh100.c   | 64 +++++++++++++++++++
 .../gpu/drm/nouveau/nvkm/subdev/bar/priv.h    |  1 +
 .../drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c | 12 +++-
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c | 16 ++++-
 8 files changed, 108 insertions(+), 13 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c

-- 
2.56.1

