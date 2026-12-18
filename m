Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF769606A32F
	for <nouveau@archiver.kernel.org>; Sat, 19 Dec 2026 16:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=an6JQUj7
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id AA63810F356;
	Sat, 19 Dec 2026 16:39:18 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id C264240664;
	Sat, 19 Dec 2026 16:39:13 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797698353;
 b=aofShf+6M1a5R/iLej9vaRexcGdZgbCNGJtKxNg7xUxQnM33yJQ0B3S9+arjFr/Jv06UH
 Fl1jraPIgw8H1ISWOWDdGhyFPWbbvVza4q1iA1frJnTe6GIVqfVGDABGavl/TsfJmGdVONS
 0m5AOWLFRdx4hJr7obGrT2wmut/XeRweLALIrPJi2hxwa+Qm9umpR9bNbMtzrqTU6kxHh+w
 3OoHShWj/jAAEV9iJEbtr9kvcGPx9ZN48DUsR9ShWrU6LYMZt1XLPBMbXHMHt1IkIbkrENv
 jFLkC1mc8EClA6FljAxqX4R1by1m9fkC+Mw2YWytfcQoVGTLfs+2SkFTrwUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797698353; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=0IT/EmhDSz1JoFkFhYcfMHPaNOGg4H0CvUfH/Qvos3A=;
 b=gEYAdWF3doPANRUN2qqgmM2BhWd1TP6t2qU6lyfQIW1KKZhd1YHb9vbLxtbiD+EwHFhSt
 6FxIXwkFtAbcZeQBI7K9ZmgHa7KF54xmvG66cs6Sywfvldf2iYw497f7Ovg7z6U7xmxoKjf
 uULmEeEOzjHWGnqMjqvxNvwQ1ZOhnA5DqYXO3gsB4HDp0vnUHOL+Q+dMwQNomV5c1gxwggn
 +zkBsLVvTTPvcTp+bI8WcQfJLC7Z7Gy3cpbjqH4Qrt3cz5Wk5W/oC5LMj5aauRswPYS2Z51
 iFsR0ethRPd5TrdDijcjgi1rMb4mvzb+mh0xdgNuUyj3d2c9ID2XufW+8I3g==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 64C0C40348
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 21:51:28 +0000 (UTC)
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com
 [209.85.208.51])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4D3DB10E176
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 21:51:23 +0000 (UTC)
Received: by mail-ed1-f51.google.com with SMTP id
 4fb4d7f45d1cf-6b86fcbd647so1624411a12.1
        for <nouveau@lists.freedesktop.org>;
 Fri, 18 Dec 2026 13:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797630682; x=1798235482;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0IT/EmhDSz1JoFkFhYcfMHPaNOGg4H0CvUfH/Qvos3A=;
        b=an6JQUj7/fUkDYg6JbDnpOR6s7kp3asCc56kCoa/Y1l9Bd4e7fKpHjmoLg1gkmvkef
         3ppbj9BnJtH98IMo6JE0IwTBtp8wLxN2gua70Vs3lBhVfJr/6d9GzKwHpxefciPquQyr
         s9FdRMP0YrfbRGrcaEzz46ElAv8W7/xugOrYoGpdMgY2vBU+Kgnp0KARF6f2pW25Q+ug
         uosEV3T9cUV1pIW0eKd92HAe/Jr/w9k+x9dSH0wsKUdxDYZDXEyODHEJFfUJWEXsF4bo
         KRNzX70qXKjJoTyzpJbTrSZk2LPZut655e8Dd/wdqNZv841UeBPotz3dGGt/2SX7ZN6g
         UqjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630682; x=1798235482;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0IT/EmhDSz1JoFkFhYcfMHPaNOGg4H0CvUfH/Qvos3A=;
        b=aMGm1j26zXUXLOiM6j43nupvfoQYMjvvu3gP4YCH76McgodwWlHiVmjJv6P0DNRrWy
         dz+g3rHOUIhDHeftSHCU59HflXpL6xSHYVUGJGyUAVa72VsVGRkIOiaIbCrwTrQYO0xQ
         5bknw1ovE3CaPpAHpZBrjYx07FuOavRYzlnwmlsd6mLAFME/8kromUo20GZ4zXJyd9Kn
         LV/ic9O7r8pZ/2oPcyqbuMKXcZt3by9d820MMDkEbyjo1ENiCZf74sE4tXqx20fuCDIT
         529Gr22XQeVfgE5VK4O0w2ZMiEwlZVptQNdGq6pfpVjJMnAob/NwIhYC1pueP346OrIG
         HeUw==
X-Forwarded-Encrypted: i=1;
 AL+hErEWR9H6NxXB49Emg+2HD65ZdHlzQvaGh2VXzTyCCSG/CTxJ15mxFKP/mqD8MPyziVXiqXpLvkLi@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEAuV2JLi/X2hKu1hkKqO9x+685Elj3cahZKb1aJQ1P2wSUTvH2
	k3vZTsCJWtZEFCq08b2y2Ck3leMhNoQCyh+FfdlLWISpigIJC4ifK5rw
X-Gm-Gg: AZFdTZeqa2Ie95mnBUNeiy425L7MpGl0xOINm0K8IvfD5XpufwhVzJO41tZvdR3Vfzn
	xGOWNK9z2T5qWNNb/JuKN3zxHWYKq7L1rKcaQo0LEuxOfzASXWbTlWfpm5yCxdSap6qtN4OuOt0
	ifDZjaQ15xos6hs9xqiZF1QMKJFzC1XYfsuNJOJJpBW/HChxx0xsVUZQDdspEnxgwSql466JUYU
	L9oFkqPsziaE20f+jcW+IqjtFIPS4aazlDnN/4nO/FFWm876Di9ZvbRTnHzbfKHadifaUiIE5d9
	xR6c4kM5o8Sv9+omI7n0IKwvXanKoUammDAicyhEbZv7ZAp/D7S7aXavtKeQZWOZjy8ExO/v3XB
	C0HE+uV+xeGDzzZjezjhmyLytbtx2RwQPK20983SStis8gOC+mOeTnC4VY3uuoVDCn+S90glZn4
	W1iDiWqV51lX8MVxwi3y8EUiRZ634F5lvBu7cETREsY1EygmTE1S/axNL4MoXpTAXtEmPb96beE
	0e6V6/P2Gh7EL12WtNc04GJiWGO3TqXdzOt9/oaU5QsStMRICzW79ukE9EpuHu+egB5Z2Tmg852
	qEoo5yjzpDBtslBnalO/32Y95u7mtqNtwgpfdfzSfNhvccVoKUWr0uJLG/GYfIC2jgqrHp3y2OU
	6MTXYwdndqt5Ur/tnCUe8/7z9NlAKOFuBFwoHg/xVKJd9Cwkl3+KfjcwXKmQvIY5G7cfFtk9zZW
	zBgfqr60zoOEqlKbLmi8wio1QtUlM5t9FOgg==
X-Received: by 2002:a05:6402:5165:b0:6b8:968e:a07b with SMTP id
 4fb4d7f45d1cf-6cdb6856794mr585518a12.10.1797630681361;
        Fri, 18 Dec 2026 13:51:21 -0800 (PST)
Received: from MacBookPro.lan ([2a10:3781:41a3:0:1d35:2350:642b:1849])
        by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c971a5955fsm3177344a12.27.2026.12.18.13.51.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:51:20 -0800 (PST)
From: Jan van der Lugt <janlugt@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	nouveau@lists.freedesktop.org
Subject: [PATCH 0/4] drm/nouveau: fixes for Tegra186 (Jetson TX2)
Date: Fri, 18 Dec 2026 22:50:23 +0100
Message-ID: <20261218215027.21486-1-janlugt@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailFrom: janlugt@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: 7GQG2AJJMJ6P2OA6A5U5RNGO5Q5LK7I4
X-Message-ID-Hash: 7GQG2AJJMJ6P2OA6A5U5RNGO5Q5LK7I4
X-Mailman-Approved-At: Sat, 19 Dec 2026 16:39:11 +0000
CC: Ben Skeggs <bskeggs@nvidia.com>, Dave Airlie <airlied@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thierry Reding <thierry.reding@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-tegra@vger.kernel.org, Jan van der Lugt <janlugt@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/7GQG2AJJMJ6P2OA6A5U5RNGO5Q5LK7I4/>
Archived-At: 
 <https://lore.freedesktop.org/20261218215027.21486-1-janlugt@gmail.com/>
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

Hi there,

I've been trying to run a mainline kernel on an NVIDIA Jetson TX2 for GPU
compute (llama.cpp with Vulkan backend). These four patches were
needed to make that work. I'm still working on making the performance
competitive with the latest L4T kernel for this board (4.9). I can contribute
patches related to that later.

<AI>
1. The channel semaphore that nouveau uses to track GPU progress is read
   through the CPU cache, which isn't coherent with the GPU on Tegra.
   With many queued submits the ring appears full forever and the
   channel is killed. This is a regression from v6.16.

2. GETPARAM GRAPH_UNITS returns 0 to the first process after the driver
   is loaded, because GR hasn't been initialised yet. NVK then sizes
   shader local memory as 0 and shaders that use it trap.

3. Buffers that share the VM's reservation object (NO_SHARE) wait for
   all GPU work in the VM whenever they are moved, even when they are
   brand new. During a long compute job, allocations then time out after
   15 seconds and userspace gets an out-of-memory error. This isn't
   Tegra-specific, but slow GPUs hit it first.

4. A job_timeout_ms module parameter, since long compute jobs can exceed
   the fixed 10 second job timeout. This one is more of a feature than a
   fix; I'm happy to drop it or change the approach if there's a better
   way to handle long-running compute jobs.
</AI>

All four were tested on a Jetson TX2 with Linux 7.3.9 and Mesa 26.1.6.
The patches are rebased onto the current master. I didn't re-run them on
master, but I can do that if requested.

AI disclosure: I'm not a kernel developer. These patches were written
by an LLM. It's been a back-and-forth, where I've focused on minimising
the patches.

Kind regards,
Jan van der Lugt

Jan van der Lugt (4):
  drm/nouveau: sync channel semaphore before CPU reads on Tegra
  drm/nouveau: start GR before reporting GRAPH_UNITS
  drm/nouveau: don't wait for idle when a BO gets its first backing
  drm/nouveau: add job_timeout_ms module parameter

 drivers/gpu/drm/nouveau/include/nvif/chan.h |  5 +++++
 drivers/gpu/drm/nouveau/nouveau_abi16.c     | 16 ++++++++++++++--
 drivers/gpu/drm/nouveau/nouveau_bo.c        |  9 ++++++---
 drivers/gpu/drm/nouveau/nouveau_chan.c      | 11 +++++++++++
 drivers/gpu/drm/nouveau/nouveau_sched.c     |  6 +++++-
 drivers/gpu/drm/nouveau/nvif/chan906f.c     |  4 ++++
 6 files changed, 45 insertions(+), 6 deletions(-)

-- 
2.50.1 (Apple Git-155)

