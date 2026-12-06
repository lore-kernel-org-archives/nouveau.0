Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8A1606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 18:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TqriJroB
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5CB2D10EEAA;
	Sun,  6 Dec 2026 18:01:18 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 588A940521;
	Sun, 06 Dec 2026 18:01:13 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796580073;
 b=hdL3rPlTnBpK4zP6H54jJmbYb5zMakb10Qi2AGA8vBKNT4LfCN2uYo6AmwvflJiwThiIF
 1IDz480ppC/euMbB1PukupiZoZlFAPmByysRyfmdmqSRQpZtUh1XOpZRwE8zH96CFphesBw
 9hKCq0sJ0WM777XwaKGgZifl5iHNOG8z7kQ/RjpPPSbvEQFfDXDpSV+sqy43G6Z58LrHcpX
 PpE0eAeeCVuGBILGpn4rLcVJMj+9TNynPv0wtSPmF5h9KuJf3Pee89UzqOETNYqnthN9Rv0
 /0d7L5CuGQ4JLKgK5YWrlhRoDYhawpa6pbwiW9c0zaB7kF1KxDnRWO0xxRwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796580073; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=VVPK9KmyChDQ0h7T4qm3pd4KWCulFBv8KZP8vlMUt0U=;
 b=Ty2lx6MIgYUXZfeMaivbBnJ5T6WUfjPwbDaQTK0pII+ov61+bU5FclnoHHpp4La7CekgF
 nSqqApSFYAJeJj/IWXlhnJjn1eeu9AGlcLItvUXC3WE+gbIBJmOyQXWvdINgPgsb3tN6gAn
 9AE0OIZcmMk8cqfVBbYQArJ3+NNsOtLkFeRWW/cHgU1MDgY66fewQ3JRdPjYFagIaPZH4Cw
 3JwhGT5+1rNZf8DZSABtMOYin1KlfgY1I1Fbxc63n7ARtaw6nZQ/3+Z3c9CDKvEAmUC+Hsd
 LMQdwUhEE/YDwbFFy0d93M8586ONITbUQFh2Ik2zP9tohavAQQNdu5vLGikA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id AD348402ED
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 18:01:10 +0000 (UTC)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com
 [74.125.82.180])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A6B9510EA5B
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 18:01:05 +0000 (UTC)
Received: by mail-dy1-f180.google.com with SMTP id
 5a478bee46e88-38190551625so3189905eec.1
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 10:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796580065; x=1797184865;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVPK9KmyChDQ0h7T4qm3pd4KWCulFBv8KZP8vlMUt0U=;
        b=TqriJroBTcLUwNxC8bsKHCogC8Qd0pKBQBYej/SVsPGexT9iEev/Jp9L/JL43pA2EB
         qh0IxC/w6AWcS/+xdSqJDMRl+G8ncDo0FmyzX1ZkQ4UpUeHClHTMOfTaH4bcnk7Ps9mw
         Ril6tSJQvEVy5u/f8KScUOiWRJS1/Td0EHh8bSJF9EkYklbxMnEVe5A9htTQ3mWk1Cyj
         Ru79Sd9IJEKOUMVtbejEMMlsLiHVyN3fE7Xc0iJ1gFc8KB2bxoSI99/It8li/A5uP3n9
         pen7DvaoxYQqRz4B1/RJ46r3Et+oIZxUiMMVRrk+3kJH37SmezO3eAKNoKRz7tx8RwEJ
         Ds0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796580065; x=1797184865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VVPK9KmyChDQ0h7T4qm3pd4KWCulFBv8KZP8vlMUt0U=;
        b=lFJPX1SXDHjHsdG1Ua3/+ruwvcZTTYftwDw/dfmh09ZZkE7tZuo9mPrfR0pTMvNyQJ
         321nl1gqNB1S2QeRijXzmL16oeActPiDocEbG2eBWlu0fBHagegpHQV3d9Bp+jeYUw7/
         cmtDZgRm8el6OGrLGXLxOFeyaEFoksoW3hi+/J55hapUmP6T56/DyyhIQ7RHOAvVWwp9
         lC+ty/3y8Aq1Bd2ZRzQGXnHn6om+gGvuEbail4p6O5IOb6PuMySGDcAIdDXDjNdrvp2K
         yL0fjePAupFZRY3ZKO70hB8nTUO/uDXONQ8cb+Srk+weYBuokHinf8Eo2hn6XtVyZEVq
         2SRg==
X-Forwarded-Encrypted: i=1;
 AL+hErHo0Tcx86tLF135MTfumoR5/guJc7TJUcArdkxdjQY0vzzw10w+Q2LZU9D1SCWE2tAj1JOnadFZ@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGYxq1r9b6RFcCdsHx46KQwynAOSjLEEVfv88ZmWTkDnXgTVA7R
	lrj3rZ6qzIJ+2CDsZVhNxowG3OqNfR9Nn+Sm3c7EZ/Kga7tQ8/qGiXYn
X-Gm-Gg: AZFdTZdsmIVFioc8J1aDtvGuWqsoCq8Hb1W4nousR+4OyZnqKt49OFjmc/ZeikyF5S4
	DWVFkNaKJx7HR+B7wv4fl+mROFhC5VKR+4U+cO0veadNkvLFct5E/sbUI/oKUYHoBjM8VeDCZ/S
	/R1haETXN9wxjjtxNMQzoIqJzMYguL3Z+paa4ahsTsCXINzwg9OvKA6nNnRRkderBSXypsdwLkq
	wVohHqGLX8z2JTn59DciFIeBv/sFx8DmNzG8iNrQZfwTa9MaTwhjnUyhAk+jUC5MbVHopBhod0L
	1cch2SiatP94KibOhoInBSE9OvAgQb3PRgSkzqQmPDLEgS7V7LGkGBetXJd7UqD2aROM4PhYsFx
	HSNchOeXUkFicwBUnKSBvvFfkXR6nw4v/fTlIjZbJ4/cEJqPtARo7SQ0PSpV+3CNZmhaxI/6vov
	THe2UPCHH+4oq74AFEfeCWPy54pj3OA48kakQcSAfXxOiI6w2P0Pn9HPszivGXqsRxGrOLgw2qr
	2Mi+82yvF+saLcvg8isGzGCTvPBpLgeHVp7RVD+R5OaxzBOU9glJcBSdDaLS0jjeR1UBmfqXP+G
	g1ePFkLHHsEIRFxKl7iyrNUq8+cL5qdk1I3OOw==
X-Received: by 2002:a05:7300:2d06:b0:386:a7f2:88e2 with SMTP id
 5a478bee46e88-387521bed53mr11901787eec.23.1796580064637;
        Sun, 06 Dec 2026 10:01:04 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875222ff7fsm36023443eec.25.2026.12.06.10.01.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:01:04 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v5 0/2] drm/nouveau: add initial KUnit test suite
Date: Sun,  6 Dec 2026 15:00:56 -0300
Message-ID: <20261206180058.4148-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206164205.172896-1-muniquefeitoz4@gmail.com>
References: <20261206164205.172896-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 7BP7PGN5KTRZTKGMK7EVAWOFP2PZ6ZCP
X-Message-ID-Hash: 7BP7PGN5KTRZTKGMK7EVAWOFP2PZ6ZCP
X-MailFrom: muniquefeitoz4@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/7BP7PGN5KTRZTKGMK7EVAWOFP2PZ6ZCP/>
Archived-At: 
 <https://lore.freedesktop.org/20261206180058.4148-1-muniquefeitoz4@gmail.com/>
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

Changes in v5:
- Move the nouveau_nv50_head_kunit module naming in tests/Makefile into patch 1/2.

Munique Feitoza (2):
  drm/nouveau: add KUnit tests for dispnv50 head helpers
  drm/nouveau: add KUnit tests for gt215_pll_calc()

 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 drivers/gpu/drm/nouveau/Kconfig               |  11 +
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   7 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |  10 +
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |  12 +
 .../gpu/drm/nouveau/tests/nv50_head_test.c    | 260 ++++++++++++++++++
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 +++++++++
 8 files changed, 425 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
 create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

-- 
2.56.1

