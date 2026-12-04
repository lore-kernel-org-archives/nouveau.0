Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3610606A32C
	for <nouveau@archiver.kernel.org>; Fri,  4 Dec 2026 22:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=M0fRAVHi;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=cWzU/5P0
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9900C10ECFF;
	Fri,  4 Dec 2026 22:09:19 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 83EA9404B0;
	Fri, 04 Dec 2026 22:09:09 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796422149;
 b=SMcwoNQe+8YjQF13yq4BRdbkoiWu5z6F0jJ3JufZMLcVKnBK/izri+7u+jBcMo0gRrgXj
 N0IdSfphXGc7fD+M09HBHruc5G0BY9IK5VxupKCaCMFfVLJXBeTugjD4mB4wSqvTW3Kxf9u
 MFT5ogfYoQxykLKmy/oe8u6IAgthv56UBM9IIQFfDxzLKPRYWxFMzQLMT/I4aDuiOH2DK0g
 c2wzKPteRUiQZfd1sKZhMT55bL1tWU6XIFskHSyZvxM47zJsndDepvxZ+S6BLwVoKWLN2bL
 0j+O6xlf0+3Cpj4rzxtAr87I2540xOJh0S+SVxxBfn5pGvvc0K3hKDd81eKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796422149; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=J4oVGh0XMJRxXbPXwqkmTKgJtBKNgyKixa1kEIjOo6g=;
 b=MD4qYRG9bTQdww3lMkU8HhIz/+HxxsrThQlO4RuAGbZyg5zS9dcws32evz/sKaXdaJZ4M
 F0jz/BLHdHVRgPjnHFG4XB1Ui2PnyH+BVPP7fJs5sGAP/eZWklyIPGzAf+n0XjZVRkLhPuD
 j88K4UonjLrkJGsrsCuyGd5k9tI5iLf+MC1dLLuyR5TMKUGhW58H0EHzx/dtnuBnqq9Xb+v
 DTYtytFq5mvO9xuiLw2j0OHhNWJ23GD9xYUpHopCT/whlaAUJFoz7LXxzEbY+f1j6plqDSW
 pyRTcWKk17uY+O0sBsSwfMNuzs2uKeWuEftk1oaxfTDJCHu9nDI6GcrsM0Rw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc;
 arc=none;
 dmarc=pass header.from=maintainer.cc policy.dmarc=reject
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=maintainer.cc
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 3FD8340460
	for <nouveau@lists.freedesktop.org>; Fri, 04 Dec 2026 22:09:07 +0000 (UTC)
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2538310ECDB
	for <nouveau@lists.freedesktop.org>; Fri,  4 Dec 2026 22:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796422136;
 bh=J4oVGh0XMJRxXbPXwqkmTKgJtBKNgyKixa1kEIjOo6g=;
 b=M0fRAVHi3kmYoidRFZ23FEggZFhpH/ztYLKRoR3ctmrXgGzAgkPXDrMRiKVT97vXie1GiWAcl
 0GR2pe/cWm8/3I1o80/ZPsmFkLLNbt3voG8cf7qjYutYkr9Op0tzcyJly/GR4OOGM9GapU0UzC4
 i1u8C/as+mRvxGwp+UGTmcw=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796422136;
 bh=J4oVGh0XMJRxXbPXwqkmTKgJtBKNgyKixa1kEIjOo6g=;
 b=cWzU/5P0BNfPCFUhsh8EgZ8zp6A+Mpsp121S3y17d/AcOYy4WpudBuEGy8t+ZwGbKo09Nq6k7
 +LoZgM25XBtSIZKBenJYHixciehQJQu2iR+nTu40TQYjf953eptASIrgF+s+fEVfDeztBP3TUPl
 1dTN9a2zFW5pjv9CHwDfims=
CFBL-Feedback-ID: 6b1339f673a2af1dac9805bd:72d8b74b1679990fa5d595ffb83a8478
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b1339f673a2af1dac9805bd
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 121.127.44.66
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <69435c0efcacffe361a1c284fc8f236029eaa202.camel@maintainer.cc>
Subject: Re: [PATCH] drm/nouveau/fb/ramnv50: Fixed DDR2 reclocking on NV50
 architectures
From: Lyude Paul <lyude.paul@maintainer.cc>
To: mahdisalimikingmallo@gmail.com, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter	 <simona@ffwll.ch>
Date: Fri, 04 Dec 2026 17:08:52 -0500
In-Reply-To: <20261125-ramnv50-ddr2-reclock-v1-1-64f046c1c95d@gmail.com>
References: <20261125-ramnv50-ddr2-reclock-v1-1-64f046c1c95d@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID-Hash: IXKFA2DYIDGI23UAPHHFL5OJVCPYB6PJ
X-Message-ID-Hash: IXKFA2DYIDGI23UAPHHFL5OJVCPYB6PJ
X-MailFrom: SRS0=9626=JY=maintainer.cc=lyude.paul@fe-bounces.maintainer.cc
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 Jonathan Fouquart <jfouquart@hotmail.fr>, Karol Herbst <kherbst@redhat.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/IXKFA2DYIDGI23UAPHHFL5OJVCPYB6PJ/>
Archived-At: 
 <https://lore.freedesktop.org/69435c0efcacffe361a1c284fc8f236029eaa202.camel@maintainer.cc/>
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

Sorry for the delay! It looks like Karol reviewed this and I trust like
that. Will push to drm-misc-next in a moment

On Wed, 2026-11-25 at 00:28 +0330, Mahdi Salimi via B4 Relay wrote:
> From: Jonathan Fouquart <jfouquart@hotmail.fr>
>=20
> Call nvkm_sddr2_calc when calculating the DDR2 memory clock frequency
> on
> NV50 architectures. With this change, there are no more errors when
> reclocking, the DDR2 memory frequency is correctly calculated, and
> there
> are a performance gain of around 30% on glxgears.
>=20
> Signed-off-by: Jonathan Fouquart <jfouquart@hotmail.fr>
> Reviewed-by: Karol Herbst <kherbst@redhat.com>
> Link: https://gitlab.freedesktop.org/drm/nouveau/-/merge_requests/23
> Tested-by: Mahdi Salimi <mahdisalimikingmallo@gmail.com>
> Signed-off-by: Mahdi Salimi <mahdisalimikingmallo@gmail.com>
> ---
> Forwarding Jonathan's reviewed patch from GitLab MR !23 as Lyude
> requested. Tested on an NVIDIA G96 with DDR2 memory (reclocking works
> without errors).
> ---
> =C2=A0drivers/gpu/drm/nouveau/nvkm/subdev/fb/ramnv50.c | 3 +++
> =C2=A01 file changed, 3 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/fb/ramnv50.c
> b/drivers/gpu/drm/nouveau/nvkm/subdev/fb/ramnv50.c
> index be15519d0..d013a2fd2 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/fb/ramnv50.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/fb/ramnv50.c
> @@ -288,6 +288,9 @@ nv50_ram_calc(struct nvkm_ram *base, u32 freq)
> =C2=A0	ram->base.mr[2] =3D ram_rd32(hwsq, mr[2]);
> =C2=A0
> =C2=A0	switch (ram->base.type) {
> +	case NVKM_RAM_TYPE_DDR2:
> +		ret =3D nvkm_sddr2_calc(&ram->base);
> +		break;
> =C2=A0	case NVKM_RAM_TYPE_GDDR3:
> =C2=A0		ret =3D nvkm_gddr3_calc(&ram->base);
> =C2=A0		break;
>=20
> ---
> base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
> change-id: 20261125-ramnv50-ddr2-reclock-b30ca9d5eded
>=20
> Best regards,
