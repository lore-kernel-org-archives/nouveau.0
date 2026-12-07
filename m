Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF05606A33C
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 21:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=VEfStjBi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=IUYgkPp3
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 15FDB10F6C8;
	Mon,  7 Dec 2026 21:38:13 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id EDF1740613;
	Mon, 07 Dec 2026 21:38:02 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796679482;
 b=hkeS5VdJ+x4YBP/3S30UgVD0/XMe3U5IQTVZ1ciOtWMv3byaiNweYBgkLbu9XorlnPe7A
 WD4SGoMrg4QDu7G9tOeLf2q9HoEO9BAxC71J8AWH6MicRK4EifkLwA2i5RuiLG+R9+do/GK
 IgNt2sRcSSDvoorjI9atb1a7VV6SecYFFvWMuirTFiIKdTRk5bHXhXPlnmYithhqXbyA/LE
 0o7wQhxGVCb6DU5yBN87CkV6OGsMsS9aXFFIIn835y6uoX3MZZCG8g4a/n+Qrx07iJvKU5p
 JEOboAjfE41Mi9okPLTMQQXBzrnOytcPhLuGkrRz8pKCGu0KoS8XsdnbgdZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796679482; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=vmlC7mn0bTTz2xxvx641TB4p9DVPKeCHHsuQLs7W48Y=;
 b=pIgjpkgw+zwugio3My9NXX4iSlEkfNEfJlMQI7oTJbtMAx0vaK196F6IWqgkNU4xWbGbo
 ZYLzdMHdCovn8YMmGSTMOXXlp+Xu3sD07ch/teZTdQNXCTIv8CuSOL4hSJqXP0RiZnTJGXy
 ZvLy4oYBio2wbh8HY5yRP6cVVfmt/2WuOh9LaQyeHDSFfUPQRSlCAjz3FNAF7JG5k1lvQC5
 0ftgtIZ8w6ZXAcUxzSwXLD869jCwQap7yRoTxmY3HO/JfjRSvqZCSwfdjc4mPVXC4t7s/Z8
 Dr3BB0NrrwPbBb2AKUHNTMNTRbguw1TIT23Yz7/VkBfDFAyg5bLJ96fS8p4A==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc;
 arc=none;
 dmarc=pass header.from=maintainer.cc policy.dmarc=reject
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=maintainer.cc
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 621ED40183
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 21:38:00 +0000 (UTC)
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.73])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 43D3E10F621
	for <nouveau@lists.freedesktop.org>; Mon,  7 Dec 2026 21:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796679469;
 bh=vmlC7mn0bTTz2xxvx641TB4p9DVPKeCHHsuQLs7W48Y=;
 b=VEfStjBin7Rr4Zs7Qdu3Y8idUUuAMdZmfiyKWEmBOj3syOf6zlB/rr0LFqnV3bTHfG+s09OTT
 DKrx1Y2wKD6FofpI2hL883mQ7c1d/gxsAznmeF6UpMn54VWaT07hKrcrrGXa/JIqLZ2l42vCDD9
 I/gz6tDiyuEpk4MkJG9LW5Y=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796679469;
 bh=vmlC7mn0bTTz2xxvx641TB4p9DVPKeCHHsuQLs7W48Y=;
 b=IUYgkPp3FSqYU0Bmql6qqLckRVHT0vQS53NTkA+XVt+H5uhBZi5ssqnkX9s6upgDFheaAVzEx
 lREP03eNIjFImTYWeHk3d0nJwFG0nGm+moEYdB8pl2URMx5JWhxV//0WdS/zHOX6+ibwpofFMiU
 c0lNiq/wOxKmkd3CNmF5Sh0=
CFBL-Feedback-ID: 6b17272c5043de12b999935e:3336a008df49b835d44ea2a549e317a0
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b17272c5043de12b999935e
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 121.127.44.73
X-Forward-Email-Version: 2.19.48
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <612b423898fa80b869266fc40531352bb4d0df47.camel@maintainer.cc>
Subject: Re: [PATCH v5 0/2] drm/nouveau: add initial KUnit test suite
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Munique Feitoza <muniquefeitoz4@gmail.com>, Danilo Krummrich
	 <dakr@kernel.org>
Date: Mon, 07 Dec 2026 16:37:47 -0500
In-Reply-To: <20261206180058.4148-1-muniquefeitoz4@gmail.com>
References: <20261206164205.172896-1-muniquefeitoz4@gmail.com>
	 <20261206180058.4148-1-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID-Hash: IGXTUQKDOPETJRA6NK4RCFV2OME54ELD
X-Message-ID-Hash: IGXTUQKDOPETJRA6NK4RCFV2OME54ELD
X-MailFrom: SRS0=e071=J3=maintainer.cc=lyude.paul@fe-bounces.maintainer.cc
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/IGXTUQKDOPETJRA6NK4RCFV2OME54ELD/>
Archived-At: 
 <https://lore.freedesktop.org/612b423898fa80b869266fc40531352bb4d0df47.camel@maintainer.cc/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

How exactly were these patches written, was an LLM used? And how was
this tested?

On Sun, 2026-12-06 at 15:00 -0300, Munique Feitoza wrote:
> Changes in v5:
> - Move the nouveau_nv50_head_kunit module naming in tests/Makefile
> into patch 1/2.
>=20
> Munique Feitoza (2):
> =C2=A0 drm/nouveau: add KUnit tests for dispnv50 head helpers
> =C2=A0 drm/nouveau: add KUnit tests for gt215_pll_calc()
>=20
> =C2=A0drivers/gpu/drm/nouveau/Kbuild=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 1 +
> =C2=A0drivers/gpu/drm/nouveau/Kconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 11 +
> =C2=A0drivers/gpu/drm/nouveau/dispnv50/head.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 |=C2=A0=C2=A0 7 +-
> =C2=A0drivers/gpu/drm/nouveau/dispnv50/head.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 |=C2=A0 10 +
> =C2=A0.../drm/nouveau/nvkm/subdev/clk/pllgt215.c=C2=A0=C2=A0=C2=A0 |=C2=
=A0=C2=A0 2 +
> =C2=A0drivers/gpu/drm/nouveau/tests/Makefile=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 |=C2=A0 12 +
> =C2=A0.../gpu/drm/nouveau/tests/nv50_head_test.c=C2=A0=C2=A0=C2=A0 | 260
> ++++++++++++++++++
> =C2=A0drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 +++++++++
> =C2=A08 files changed, 425 insertions(+), 2 deletions(-)
> =C2=A0create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
> =C2=A0create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c
> =C2=A0create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c
