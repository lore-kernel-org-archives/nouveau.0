Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8B6606A31F
	for <nouveau@archiver.kernel.org>; Thu, 31 Dec 2026 19:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaURrTNr
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4BFDA10F34B;
	Thu, 31 Dec 2026 19:46:23 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 5A52E4079C;
	Thu, 31 Dec 2026 19:46:18 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798746378;
 b=0m+UvWWNF7yr/Dxic9Fz3uOUW3SxoYS3aEaL0fMigDr5/nCdf/iga/gZY+me5Kqnn+iie
 SupkzbbfdstVvqkgcupKRnkBvvjhWG4JkQNSW1VBlpovGLrGzbPpLQzvGE53NtYG4m+JmHd
 Sg0z6lZ4EcV2Zcg+ZFC+B99AM/N5txkVjE8UX65goP0wFyWuKr+oSeTgPUqnndDt5vn9xb1
 gVEZkqnlbtp/aStfF2Vh88cg5573ERDxcgqkiq+xWJDiLmzeWYprreGSQfRq3KfksMt4dsU
 uWUDMAfaFRLfkRW3qhZTHdvq9H4CcsolqoWd08DuaRX21BtYcoLkfDWs5zlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798746378; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=8pmk8vq3/ujLFirONd3z+DyiV/hGFUcfXjScUmdDP+k=;
 b=dIqH9voYfvzqSQmulaihfKKM9bhUgATI/V6a+q68l3Fx2m0UkmSnlWHnE9c6B1y5Qyzoo
 lTQZ2vXQGJN1wg0nL+KSsvJOCtCxX+F0upgFzJl0UIBPcx1oJ6aoLlvfMDmVBCvAxHY2G5f
 nZNIXokFO2eToIW64FkNKqSu6AUBV+O/P1sT6KiJ0ZRJwwAmD34NWEvNjU7o2A5xpNEgkXy
 BgEuU/QCcb/IAUNEKYizIXmQLxevGbPrAHgN0QVJDfDtQ1w1cAbXG2TyxTUKkHQHb4zXjNm
 bY3vOFQe2zQBYNDnGw9nvGZI3laxqiWbAumf4EppWNLl/zRLA8gDz9I0K7eQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail header.d=kernel.org;
 arc=none;
 dmarc=fail header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=fail header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=fail (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 8313A40740
	for <nouveau@lists.freedesktop.org>; Thu, 31 Dec 2026 19:46:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 7B97710E6B7;
	Thu, 31 Dec 2026 19:46:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 64AF74178C;
	Thu, 31 Dec 2026 19:46:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1813A1F000C4;
	Thu, 31 Dec 2026 19:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746370;
	bh=8pmk8vq3/ujLFirONd3z+DyiV/hGFUcfXjScUmdDP+k=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=BaURrTNrbcoJ5AZQxCmgadCNuj4zJ2ggCQPHd6Yz2PXZ5KJRybqMQNaAPmc3dZhxU
	 UIEOhv4+XGF/xnUjoHPE52wLqvnJYk8mADTecndIPMoiZiv669moDu+8PrtYIUfULK
	 zXwmD6aDloioyy9wUN2nYMfKQoimAuOxr+a0Ikyx8Bo51aKOAVzBqFbZL0honmqwON
	 u1vJh9R/lSXrve0nzwuIau+13qdfO5ebCJDLAKARwLspDkzuM2TBnNw9t8k1v/PfU9
	 zHvtsFTGM0XfzMzEE3Zjp62B4Eu4plMwubZEaNuWAjSu/7cR3L+j28IVB1Fl0YPe6L
	 9J5AEvrOqjEIA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 31 Dec 2026 20:46:06 +0100
Message-Id: <DNZ6DD83R6O6.2EXKPXFY0VH92@kernel.org>
Subject: Re: [PATCH v4 0/2] drm/nouveau: Fix memory leaks in debugfs and
 hwmon init error paths
To: "liupeng" <liupeng01@kylinos.cn>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261009115151.13877-1-liupeng01@kylinos.cn>
 <20261231033052.20929-1-liupeng01@kylinos.cn>
In-Reply-To: <20261231033052.20929-1-liupeng01@kylinos.cn>
Message-ID-Hash: 66JDRN5ZZNQ2E53XZUV57YYJWPNSYYKG
X-Message-ID-Hash: 66JDRN5ZZNQ2E53XZUV57YYJWPNSYYKG
X-MailFrom: dakr@kernel.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Lyude Paul <lyude.paul@maintainer.cc>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Guenter Roeck <linux@roeck-us.net>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/66JDRN5ZZNQ2E53XZUV57YYJWPNSYYKG/>
Archived-At: 
 <https://lore.freedesktop.org/DNZ6DD83R6O6.2EXKPXFY0VH92@kernel.org/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-3.7 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 31, 2026 at 4:30 AM CET, liupeng wrote:
> Gentle ping on this series.

I've picked up the first patch, the second one seems unnecessary,
nouveau_drm_device_fini() in nouveau_drm_device_init() should cover cleanup
already.

(I very much dislike that a lot of functions in nouveau do not have a
self-contained cleanup.)

Please make sure to not send new patch versions as reply to previous ones.

Thanks,
Danilo
