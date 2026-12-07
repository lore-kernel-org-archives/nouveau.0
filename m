Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D07606A31F
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 03:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pn0xd4fJ
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 43D6A10E94E;
	Mon,  7 Dec 2026 03:01:07 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 27C8C404E3;
	Mon, 07 Dec 2026 03:01:02 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796612461;
 b=IiHa9kjK0kgTQgc753w7kecB/PzWUnO+xb4vLvzdZAsORD9H4pReUlGhMXA4YxSGPh1lx
 FHoPDsEdUaayuom8tcG3OLVmTgOhj2GRj+Pq3QKT5R6C/GZap7PIGp8xs4RykpEwd0nqiMd
 tOf1D7E/ZWkE/1y4Ntt29IMYYUQ9zqDOOpBTP8I3hqd6DhYpz8Y9xG7rzFwSqDKM5qKOcnn
 9WkHti6E/mn2yWqqBGK2pLNbeTc6RnMP7S1k7Jf3I6z/9ie8UZDNoKr5vD4BT3wndgLukfZ
 K1OPB5YFIk9g6cZUMbGljoq9Vb6VjtEESp7MBc4Z8F9Vd9+8w/7BTjrU3lAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796612461; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=X7Duga7hERvR6+CDtHePhNAaDJhX3BZx8FNdRdBfL5Y=;
 b=buASpRxS1e4zBej6v/GjfFYy3xE01d+q03/TCPbnFwq90lEZ8Le1ie0WvnQCs0eH2WIz8
 3e6pAdaYV8/BqAp8AkP5IvdKAnUfuYEHSSGESU571VZlQQ0tpIiPjsKVPlI/8NRE5oqTJL5
 DLT0uQtqemc6zY6t37MRz3WxpmfWpKIjmdX2A7FdENmRz5bYdHQ51KAKKcwajGCE1lC4BN0
 IK3M7pQTUNbw3NPaGbTeWSPQB5a2NsJrvskqhTL3DVYRNLZuM0A2NdEEyov6i1BqhhrBcNE
 d8l0dW9ixLQYxErhPMJxFmbDu3r4/gJHxuZOifocG7VbWK6RH+i7Jo9JVmuQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id BF7C84035E
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 03:00:58 +0000 (UTC)
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com
 [209.85.128.182])
	by gabe.freedesktop.org (Postfix) with ESMTPS id AF33110E471
	for <nouveau@lists.freedesktop.org>; Mon,  7 Dec 2026 03:00:53 +0000 (UTC)
Received: by mail-yw1-f182.google.com with SMTP id
 00721157ae682-8b5f67966adso24129367b3.3
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 19:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612452; x=1797217252;
 darn=lists.freedesktop.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X7Duga7hERvR6+CDtHePhNAaDJhX3BZx8FNdRdBfL5Y=;
        b=Pn0xd4fJak1dfewWYMkfzm8+BCFbYHQBqWx0HNwkYXOf7EXtPdmHgzxi+uwNE++vDy
         l2Ll57MkkMdgr08gviG/5wEEk7iQuNDMELNXpnvsKzpgfVBmFsKUp4Mh0v0JQy5JnFXj
         j+RoWwPaBmjl669f/zJm7QKRkUqs3wJ2EVyedUh8Ai6I8qByUH0qOadaDzdb53Kr8h3u
         1W2EkKDzjNfRmPt/3LlgldzePerivSucqJun7idAfqUOcxS7R4YEXcP8FKDXoKa5Yjl7
         lb4njQxCB7Uj/EkODCiK3M7I9q4uzBfafu5cQYTcrNBpAW8VTQWS3dL24vgQ+RRx9tCn
         CXFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612452; x=1797217252;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X7Duga7hERvR6+CDtHePhNAaDJhX3BZx8FNdRdBfL5Y=;
        b=BOZpMO/R3iqkv/axa34F0HDMuK1Br2FB470XZ50s76dGD2npJNCMLJGnrKxvxFyrtM
         7ZBxGYVMDl3HSERKFrncD5zVBxqSGGuLv3+1LrkWcCUZXbSxINJEbzF+qgy7tbi3lT7Y
         9rbOojk6zb53CyLxjvlv6k+f3wIIbdSWets3a4bsCtgqgWLspToOPD6TXTbdIC+C6vvM
         p2scI8asJuvUjWIBKG7fZPvLjl+eFusz4mZBD+p5PVXWkRGBToVJGRSsabdCPOkj2Rfh
         6sK+Lm/gdW9d6sKZqogAgtfGebzHmkd3KSKkJgsswp9Dzvp4jtFO6qN1jvnnEiVAfmZ1
         Ft7A==
X-Forwarded-Encrypted: i=1;
 AL+hErFIMt9a7ftjGCW3txlKkAq+K2WEnWCNrZKIp+xCUp+WO9PvyEOHeM9KGpVmWR6o+MMK5bH4izLS@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE5krFAPw80lEFxrLuJwetjD45MUjB85u/MblNuB0H1bDx9+lcK
	PjNX14Jcq4mO6hWJOurmcem7Q0GpZfPDwutTtGItsCwd0A5SSDBNVL+o
X-Gm-Gg: AZFdTZc6l4M1al1B6FcN6hHqCYtO2rLt8vdMFDDY6/cKx+lxaaIoI80RAH7M2+VhQtL
	R2O25Oku/qYixiFS0eX9IpgxjabI94XmiedWf/kTSqFcqX2d6Kmnj0VJoUpxwlBw6zobcOXXL1M
	/zCX8WWpzB4CCem5Hg1ZkwCX5/Lqi7kahDSTwlv1ecbd/P/SM4Sj4bdXq3cniLTIT5GcPra4t19
	N8zJY4KS2WHjrQ140OAHBFAkwdsoYY+KTZ3VPBMk5qjylXiAEzXSI5Mgh2HJP8msYrjG72woZiE
	vm4vnYmyjonBmubsSDPsbTB0wmo3wRjB3TjoWGMnd3iXk5OuZtERPfFjRhffRo12PFVjxzBcNWO
	Y7wLokE8c9gvOFJ1NjiONPCdyyDno3rJ1xkFQpMou8ZqnAOUnmNX/rnWUm7q0qCXmkawlgbhNqZ
	moGqvu0E/Rcd5LIE/Zb6aZjY0JVoC8te5+Dy6vt4sHqPT7P9FirSaLW2JaDnKPBU96j05r5hytX
	lfQhfWNUzhPxnHhvgsa9PU5p2XPC2GUP0cyE09wYl+tQ0THYUX6zfHLrqav/SB8YZ3xK3TrTO7Q
	s270IL8oW+t2NjqanuetL4TDHUkRU0HQU6APaIzecoa6+9w1mwC4EmClKdYJmBTGPeg9RnOul+X
	dRMSOATy7vdaA026ywsL2KCsCNu86h+ziIyWlyEC+Fg==
X-Received: by 2002:a05:690c:c96:b0:8b3:1fab:fbdc with SMTP id
 00721157ae682-8b660de5d2dmr41404287b3.64.1796612452157;
        Sun, 06 Dec 2026 19:00:52 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b660e12321sm39271827b3.44.2026.12.06.19.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:00:51 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH 0/2] drm/nouveau/tmr: fix the PTIMER rate on pre-NV41
 PowerPC Macs
Date: Sun, 06 Dec 2026 22:00:50 -0500
Message-Id: <20261206-nouveau-nv04-ptimer-v1-0-15ec82782c51@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB1IhqaiVyldxDi2UzBKYoIg3
 r1Rl2/x/w6Rg3CErtohcJYosy/QdQXua/2HUYZiIEVPralBP6fMNqHP6oHLKhMH1IpM0w+uNWS
 glEvgUbbr+nrfjqn/sVvPFRzHH3R4Z6h3AAAA
X-Change-ID: 20261127-nouveau-nv04-ptimer-10257bdc9525
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1186; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=8+gu2kYItUZqwcrOoow9HLGSUElBr5qS2nckHgtGGl8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLFFJNEHEzYDrjlyzap7rcOsDb7Y5yvta5nsuPJbLNnh
 gk/9/h2fGRhEONimCmmyBK3XpFlVtuOpT6npX/BzGFlAhkiLdLAAAQsDHy5iXmlRjpGeqbahnqG
 QIaOUTxETo9BI7O4uDS1SDetoMghL78ksSQzP69YL78gNa8gvUAvLTOtJCMjv6g4FWiEXl5qiam
 ro5uRoYGJpaOFmZOFo6mJs7OToZObo6Ozq5ORpbmJgbOlo4mrpTkDF6cAzDVpuxn+u1xR/MchcF
 xE7LGq88MbIQybxI5H7ivIeKk/w5p9956FpYwMM58rH5rW9MjgstzrA5P9nsp77Pzud0+hp/G3D
 EvZkmP8bAA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Message-ID-Hash: 2ED6OPGAOBQGR3PZR6KEF6E3GA6DGE7S
X-Message-ID-Hash: 2ED6OPGAOBQGR3PZR6KEF6E3GA6DGE7S
X-MailFrom: mattst88@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 Matt Turner <mattst88@gmail.com>, stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/2ED6OPGAOBQGR3PZR6KEF6E3GA6DGE7S/>
Archived-At: 
 <https://lore.freedesktop.org/20261206-nouveau-nv04-ptimer-v1-0-15ec82782c51@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apple's Open Firmware leaves the PTIMER NUMERATOR/DENOMINATOR at 1/1,
and nv04_timer_init() keeps whatever firmware programmed because it
does not know NVCLK. On PowerPC Macs with NV04-NV36 GPUs, GPU
timestamps therefore run several times too fast (8.35x on an NV34 iMac
G4), breaking GL timer queries. This has been broken since v3.7, when
the port to nvkm disabled the NVCLK calibration.

Patch 1 decodes NVCLK from NVPLL and programs the divider from it.
Patch 2 corrects the units in the PTIMER debug messages, which say Hz
but print kHz.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (2):
      drm/nouveau/tmr: derive the NV04-NV36 PTIMER rate from NVCLK
      drm/nouveau/tmr: fix the units in the PTIMER debug messages

 drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c | 50 ++++++++++++++++++++++--
 drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv40.c |  4 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv41.c |  4 +-
 3 files changed, 51 insertions(+), 7 deletions(-)
---
base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
change-id: 20261127-nouveau-nv04-ptimer-10257bdc9525

Best regards,
--  
Matt Turner <mattst88@gmail.com>

