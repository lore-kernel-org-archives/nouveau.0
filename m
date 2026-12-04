Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8C8606A322
	for <nouveau@archiver.kernel.org>; Fri,  4 Dec 2026 21:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=hs20+1iH;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=oOxpQ+87
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E13D011319E;
	Fri,  4 Dec 2026 21:36:34 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id CAFDA4049B;
	Fri, 04 Dec 2026 21:36:24 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796420184;
 b=dHHUlmmenYMvkPjddA05z4C3SgAM0S8FtLTwrakNYRgFz90DRh+Tm6++mg6+VkIkwgFGx
 6KWEff/8wJrmbgHfXH2BSNw2tRPH7Rknr5/P38nRqLAe2ZI+YXHEuMCvwaLA+r4elOjtfnh
 bA85/FAavBovEh2xeFnF8GJouYYCTbuoBfHieXkGkviH8vjTCDNs637O/akFH4KtN8URyhQ
 3wy5Jvz0C9XVxBaiVmBMY6HN7NkIxolPjo8/fX84ywaATzM/PpiUeptX8WMUfc+faVD+O2r
 qTU77w7Ef9x5Cy9rWkN/yPFgwn8Xa4/4VuP2ttH/YJx+xCxNLf/i4z23BDtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796420184; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=XOrMFQXYsaQKNyTutgELF+ukJDcZFYhTDLcmrP5QcKI=;
 b=0+6bfKWPZ7ga7x/kpZGS9NecnB0wz1zPx3oPcqAeOm06ZjU9KopubCp4W7zNtQ+n8/2b+
 Dqq6CQpN0jRFP80w5YnkNPS7RYgZuOC2sdzpvwooASvB1ogJeFXJa/3LkgkE5ofJpo578G1
 geCrupCUTDVghEMJsuUpXC6G6gME4o5ELPELVDCX5pnu/HZHkNwSTmWfn9RS4NIKtO05Cz/
 r/SvWO6wDlaXxeZO/WK1CIsp+LZ8UQXnWI7hgSbcqRy9I2H1MpFcYVDHcy+M4clWeVJYcRi
 ZKTwtEnJ8XUIl02P4jUa71qJlKTFWpyur2QKDXMbLYjeUoC/w44PwMN3ZX9A==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc;
 arc=none;
 dmarc=pass header.from=maintainer.cc policy.dmarc=reject
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=maintainer.cc
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 93A84403A3
	for <nouveau@lists.freedesktop.org>; Fri, 04 Dec 2026 21:36:21 +0000 (UTC)
X-Greylist: delayed 1537 seconds by postgrey-1.36 at gabe;
 Fri, 04 Dec 2026 21:36:11 UTC
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 7B6FE10E790
	for <nouveau@lists.freedesktop.org>; Fri,  4 Dec 2026 21:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796420171;
 bh=XOrMFQXYsaQKNyTutgELF+ukJDcZFYhTDLcmrP5QcKI=;
 b=hs20+1iHvf9zoEjpZ+ZwMWrl8v9YwEME09unhNQ9XIC8thi8QmgIBWxx1Av4rBvEckNk2Y6ur
 o4u8tPv7XgEGdGfPkFzVrLSD2RN/uFuHlDvOb4IxYwGlhK8AlhPRuOl6DsB9IDyo5fzXQ2U1rMN
 5yjpPy/r33g/VtWJC7t7kGw=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796420171;
 bh=XOrMFQXYsaQKNyTutgELF+ukJDcZFYhTDLcmrP5QcKI=;
 b=oOxpQ+87ibkk6fQwI9IWSADLBAeYs9S87x1l0Vv0YJrrcc6/8RQXq8dUGin6YiPsJ1fDBaUrH
 6eRgWpcUux4bXK9LOgKtZV9xVWHeoXPDTPh/tpGeSaSGYdqUlO6pr47pYTVYNsNz5EPVHO9YQNB
 +XsSgxct8ZkEaftn6V/Ll84=
CFBL-Feedback-ID: 6b133246b6ab394d097fd262:8538425a2ac88e9f36f3775fd88c7417
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b133246b6ab394d097fd262
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <31134d457b20a014ab833c6bb17f9560d0bf4def.camel@maintainer.cc>
Subject: Re: [PATCH v2 0/3] drm/nouveau: Three fixes from Clang warning audit
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Ian Rogers <irogers@google.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter	 <simona@ffwll.ch>
Date: Fri, 04 Dec 2026 16:36:05 -0500
In-Reply-To: <20261203172742.470932-1-irogers@google.com>
References: <20261203172742.470932-1-irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID-Hash: S6LWAWWYBV4XJMHOJMC7IB3HZ5X4EAMF
X-Message-ID-Hash: S6LWAWWYBV4XJMHOJMC7IB3HZ5X4EAMF
X-MailFrom: SRS0=9626=JY=maintainer.cc=lyude.paul@fe-bounces.maintainer.cc
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
 Elkin Cruz <elkin@google.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/S6LWAWWYBV4XJMHOJMC7IB3HZ5X4EAMF/>
Archived-At: 
 <https://lore.freedesktop.org/31134d457b20a014ab833c6bb17f9560d0bf4def.camel@maintainer.cc/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For the whole series:

Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>

Will push to drm-misc-next in just a moment

On Thu, 2026-12-03 at 09:27 -0800, Ian Rogers wrote:
> Three fixes in drm/nouveau found while auditing Clang warnings
> (-Wswitch-enum and -Wconditional-uninitialized) on an x86_64
> allyesconfig build:
>=20
> 1. Map NVIF_CONN_TV to DCB_CONNECTOR_TV_0 in
> nouveau_connector_create().
> 2. Clean up nv_connector and return ERR_PTR(-EINVAL) instead of NULL
> on
> =C2=A0=C2=A0 the default branch in nouveau_connector_create().
> 3. Initialize primary_crc in crcca7d_set_src() for GB20x RG CRC
> capture.
>=20
> Changes in v2:
> - Split v1 patch 1/2 into two patches (NVIF_CONN_TV mapping and
> default
> =C2=A0 error-path cleanup) and aligned the NVIF_CONN_TV case with the
> =C2=A0 surrounding switch formatting (Lyude Paul).
> - Carried Reviewed-by from Lyude Paul on patch 3/3 (unchanged from v1
> =C2=A0 patch 2/2).
>=20
> v1: https://lore.kernel.org/r/cover.1795106937.git.irogers@google.com
>=20
> Ian Rogers (3):
> =C2=A0 drm/nouveau: Handle NVIF_CONN_TV in nouveau_connector_create()
> =C2=A0 drm/nouveau: Fix error cleanup in nouveau_connector_create()
> default
> =C2=A0=C2=A0=C2=A0 case
> =C2=A0 drm/nouveau/kms: Initialize primary_crc for RG CRC capture on GB20=
x
>=20
> =C2=A0drivers/gpu/drm/nouveau/dispnv50/crcca7d.c=C2=A0 | 1 +
> =C2=A0drivers/gpu/drm/nouveau/nouveau_connector.c | 5 ++++-
> =C2=A02 files changed, 5 insertions(+), 1 deletion(-)
