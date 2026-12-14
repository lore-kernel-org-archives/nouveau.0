Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22326606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 15:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gWVFNdWz
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0A3741131C7;
	Thu, 17 Dec 2026 15:32:59 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 034B140664;
	Thu, 17 Dec 2026 15:32:54 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797521573;
 b=n4yylktgCctE32i5tqzLrjEhbwVfs57ZmMlTaaTwaDQCRfqxF1On2WkM3b9NHqyLTJXen
 wY/OHFLsIglt4L7n+jk7wEMf5oha7nxDSjlpusfjayJPIpl0a+++Q2Ici2LfRMKLPAorW3c
 dBduGXM8/Up4sBP2fsEmkj98SS+OtFPMDz2prhBuq42rxHUBC8jG264qgpmIKXInm60nt8f
 tN2XF8Ud9RgcjFGszpmP0ClvLXQpIZUaqM0rCCgmmraF8XwVXcSgs+gbwh1Ns5SwaEAztGl
 ywUqkRK6rfUrFJXXnP6tYzhyiYHjI7gbFk6hmDONpz7kUWg77mx5y+1Ry31Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797521573; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=rl5t2AZZHRTBjgV4kpVrjFGjzvrkU9CxYecu4KFQU7w=;
 b=Rj4EpjudCiTm8379U26trI84PhQ5yWvO6VZWypm0Rnl5rQyV/DqlzZA64Z2dq095SUHZ1
 CcEX+A/U92pEcxTVfMgtlPK1RNt9y7YD+cPX0QqpdwQhvVS2gH1lKut/mh9RV2XtG0xZHXr
 wLUZxNA00PDZ3s2m8bDqDNHcGeptBArehRusF0xsaLjHiTGf2lsHD/zbRmGiYkWmNCFU9Gp
 vQ4xmE/dXKbJaxLuyZdy6/KuNmFotLcGrc6l/a7fhtK828jwbDGSG3Zt4wsuk6pYfnljHaV
 a2QxX9M640glhSlJR6o3NHORxuXPLTiP0L0+kx5qQpV5g6r8XQO6XPHmGVMw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 83B45401C9
	for <nouveau@lists.freedesktop.org>; Mon, 14 Dec 2026 15:14:01 +0000 (UTC)
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com
 [209.85.221.182])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 71D7010F718
	for <nouveau@lists.freedesktop.org>; Mon, 14 Dec 2026 15:13:56 +0000 (UTC)
Received: by mail-vk1-f182.google.com with SMTP id
 71dfb90a1353d-5f039516555so1043076e0c.2
        for <nouveau@lists.freedesktop.org>;
 Mon, 14 Dec 2026 07:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261235; x=1797866035;
 darn=lists.freedesktop.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:cc
         :to:subject:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rl5t2AZZHRTBjgV4kpVrjFGjzvrkU9CxYecu4KFQU7w=;
        b=gWVFNdWzgnBAILc97RTXuMexbnomqKbKEkiMBC9MwqHFLmuPpmYwPBB1Ogg1YdsX72
         VTSJDEH8vcCXt3g4WQdMQlSxUWySKfN5m63nhHt4IaPNJFKEoWOXuf2QZ3zLISYP8pQx
         FD3MOishDP1AkUu5uzZMTopwoDISxUfu2qpeoBaFPsazQWCCCh5hAZDsTHbsY1n/i3Ak
         bNkzlBZ863p/Odc6EkN2Mt2Ail5oQt/6lnFU9GGwqpWs1EnP9lUQkV7NkpSaeK6np/S8
         6pHyOklBRyfT0/xO4zOB6KkMkddkadw+qFexXiNUH6oWu17IWsxEfSmW5Ynmo+4cL4dJ
         bb4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261235; x=1797866035;
        h=mime-version:content-transfer-encoding:content-type:message-id:cc
         :to:subject:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rl5t2AZZHRTBjgV4kpVrjFGjzvrkU9CxYecu4KFQU7w=;
        b=cPRyZzGBmSU+CHBrmmcuawo80CTzQfu1gVCioYnWIL2e9zDxeFagtTxQb3q5hN/fT/
         g12R5Okqn74NCEvOvSone8P+ispCAAcC218UlDWVZeG+98Fqd7tDqEapyas/8tAURcu+
         YEf//yaDZ6ebSm8prmwwttaQvtekQCGPjZquIZwNsJ0/WAZXwCifyEOJoXpiqArtPzDQ
         gQSCDATOaK15ftbJr87e8ie6zzq9CbAnc7NFXDH2uVDzpPHsVRSZFcsbMW3QmqUIVOqW
         Jt/OoEVbYXxVbv9LQazEUe8VEiNkyhl8mi4XFQr5mF42ktFhlDoxGQtFLlNkd3I7wg+a
         DvyQ==
X-Gm-Message-State: AB4q+uGYKcAv0wxXy1T25MbjnnP5yc8/+/kFKv5AZBfIXWwzmaMjUoww
	Kz4eS8N3fwBhT5kVyvDFPUXIGIpXHuUTAMGxTtfCwT7Lqy3Kh32Q4YAv
X-Gm-Gg: AZFdTZeS+mQ5UVKZRYDBYS4BVgzVnr6DidWzWPu2U3mNM5CiUGBOClMHFa9O8eQ0Apv
	NsJo4Mh1ELDOt9FhbvLGP6xA0fhiTPyOTJ2figV6i8AtSz0AbAkUlUF0/1fj2XGefCeKelm6Ne+
	R5GbnW+avU5wPdYmvgji/tye9WUijZe7S0hjAPckc+HmMn5CeARUFd1CVY19Vi207whHrw2+N57
	8IQtETo2Jw5uNvIKJaMgmkiU5Z+ryfGG41yZAvokcG2Uxpx7Z+6S7p6l8sT41AZTddsPmsZn8r0
	QOk0pu5Yhxbeqn12of6yV7hWwOfk8Cqbc8S0FRiPJQPcdvh3vpVXTCG1zzVUH85hS+9+ETlklHT
	1XwZ85XvENJK0LsMX4pEP65uz4nQHXA3KQS2cPKYe+Bhm/vOfrROXdKU2bPxZiOvfNeilngJX96
	2l/Rc+3Be/KidbAhrW5e6cwztYM/gLoU6U639BHp2QbyieqMTNbmirUV+Xx/We4igk8+KKeJErn
	i0dlLG0NGglPt2Ov2RAG0aHrsE5u9fLN47Wl6ZciYlWotZa6dW4ebKwyMLeWN3KrWZe88Igvk+H
	klVRh7z3SaVz3ycDcmpU8hVUOYRmqEG/zb2M
X-Received: by 2002:ac5:c005:0:10b0:5f0:1235:9250 with SMTP id
 71dfb90a1353d-5f180241be7mr2220716e0c.21.1797261235169;
        Mon, 14 Dec 2026 07:13:55 -0800 (PST)
Received: from [192.168.68.71] ([2607:fb90:7605:cbc2:8297:551:6287:3547])
        by smtp.gmail.com with ESMTPSA id
 a1e0cc1a2514c-9a1479d7b00sm1980949241.9.2026.12.14.07.13.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:13:54 -0800 (PST)
From: jedace07 <jedacev07@gmail.com>
Date: Mon, 14 Dec 2026 11:11:56 -0400
Subject: [RFC PATCH 0/2] drm/nouveau/gr: Try R580 firmware on GV100
To: Lyude Paul <lyude.paul@maintainer.cc>,
    Danilo Krummrich <dakr@kernel.org>
Message-ID: <179726111635.85809.18138761194638772466@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MailFrom: jedacev07@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: UIJBGTWOKFUX77PPOYYOWYQGA6GUPVKE
X-Message-ID-Hash: UIJBGTWOKFUX77PPOYYOWYQGA6GUPVKE
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:32:52 +0000
CC: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/UIJBGTWOKFUX77PPOYYOWYQGA6GUPVKE/>
Archived-At: 
 <https://lore.freedesktop.org/179726111635.85809.18138761194638772466@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lyude and Danilo,

Would you be open to shipping the GV100 graphics firmware from NVIDIA
580.196.11 alongside the current files? Is there a preferred naming
scheme for a second set, and can NVIDIA publish it in linux-firmware?

The FECS and GPCCS signature records in 580.196.11 specify firmware
version 3. The current records specify version 2. The bootloaders
match, but both instruction and data images and two initialization
tables differ. Keeping separate filenames lets older kernels keep
using the current set.

Patch 1 unwinds a partial load. Without it, a missing GPCCS file
leaves FECS registered and the next attempt fails with -EEXIST.
Patch 2 tries all twelve files with a provisional -580.bin suffix
on GV100. If loading fails, Nouveau retries the unversioned set.
That retry ends before the GPU authenticates the images.

The versioned files are local to this experiment. They aren't in
linux-firmware, and this series contains no firmware.

Both patches built with W=1 on v7.4-rc7 and apply to drm-misc-next
at a9083f011185. A host test with stubbed ACR registration passed
35 cases under ASan and UBSan, including removal of each file in
turn. I don't have a GV100 to test authentication, execution or
suspend and resume.

I asked OpenAI Codex to check the R580 firmware for Volta and
prepare a Nouveau patch. It traced the firmware selection, wrote
the series, tests and cover letter, and ran the build and tests.

Thanks,
jedace07

jedace07 (2):
  drm/nouveau/gr: Unwind partial firmware loads before retrying
  drm/nouveau/gr: Prefer R580 graphics firmware on GV100

 .../gpu/drm/nouveau/include/nvkm/subdev/acr.h |  2 +
 .../gpu/drm/nouveau/nvkm/engine/gr/gk20a.c    | 39 ++++++++++++++++---
 .../gpu/drm/nouveau/nvkm/engine/gr/gm200.c    | 20 +++++++---
 .../gpu/drm/nouveau/nvkm/engine/gr/gv100.c    | 14 +++++++
 .../gpu/drm/nouveau/nvkm/subdev/acr/lsfw.c    |  9 +++++
 5 files changed, 72 insertions(+), 12 deletions(-)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

