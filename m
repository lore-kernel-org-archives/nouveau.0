Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8741F606A336
	for <nouveau@archiver.kernel.org>; Fri,  4 Dec 2026 02:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=TaO2zwyD;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=TrFrzVyV
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 38187112CC2;
	Fri,  4 Dec 2026 02:18:45 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 4735B404A4;
	Fri, 04 Dec 2026 02:18:35 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796350714;
 b=vKUucJEylDzZtQ7etX1bXCzxT+W1rEmvqFU610wYDYDatctNx9F73LNYLEMTcoPNDBiIE
 SBB9PHsHrUvQlI1y8rVE2Luvp09V4zUANFdyCMMay0wGPBLyEcrkiYSaNydsIzIqfmzKoL4
 QUqhWLnOP8ndk2QW8hHeEnbrqxeawh661T8AKjX7C5SCejGWioTa7TLu/R61BCACu566dhy
 akwnh3hpn736xIwmiLosP26vpK2WTFqUNOHU9E3pZLd8Nu4Z9n0n/46pXgBzuawohzh9W6p
 U3KFW6nsQGxaUXunRcZtm6aClXzJRj+6bhj6y3iYYh2Vd8QXB1KFf0AZJOig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796350714; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=QTphd/q2HLlMOipUmhF2/D924G+3sPwQngLarETUmXo=;
 b=fqlKwmfQo50xOM6cYTm55sIW058JEU27MD5pBY8DBTWlgOHfdPyU638qbFc2PIMmtxW73
 Ft4pB+6cyge/ewnTe/aO9PlXlAv5l0YqF9gcH2alK3HOrs2kEzQ+qw7FFA0BIafjVPcbXX0
 2kgqlcF5PJXF4sgN+ZjOMqJAAXzlwVycf2U2wrM77mo5U/uV1+1JRNRdT9nE3W+Toj9IBB2
 TXBRXxTojkZeNO7IPfLJR5wYqJuo6V+FhVsH/MhyMVRH5WoAm5v7UoDVTTQzr5EoWcvfG7Q
 LFVwGui/m1u2C9cd9jKBzsLdkTehj0tMj8vhc0JX3Wa5S5e3iKUlrRP90cLw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc;
 arc=none;
 dmarc=pass header.from=maintainer.cc policy.dmarc=reject
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=maintainer.cc
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 0F12F40097
	for <nouveau@lists.freedesktop.org>; Fri, 04 Dec 2026 02:18:33 +0000 (UTC)
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E978710EBC2
	for <nouveau@lists.freedesktop.org>; Fri,  4 Dec 2026 02:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796350702;
 bh=QTphd/q2HLlMOipUmhF2/D924G+3sPwQngLarETUmXo=;
 b=TaO2zwyDLOAZXL6kv0pRcEaCzSW7VQqPsymxE+h8rQgwDPAoQlY+iezY0uY6i9/YzQqPEM3k7
 6kR1TjmpDXrLXRLgeEMUpD7XTHxOGeipt6Zv+cNvxGWSIolLAHctx2MJjbc/dmuBUHPw2Qdog1h
 xJbLvpRFZCpJDbXTYOfxHy8=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796350702;
 bh=QTphd/q2HLlMOipUmhF2/D924G+3sPwQngLarETUmXo=;
 b=TrFrzVyV7nWtrckJqJXSbj2gbUWsYyQOt5idkUeG+F2pmOFggXY3F3yPc/4TmY7f1wn/N3zY4
 oL3wiuXkdhoh0zH9bh/dugKYz/jOW0wJ1IAXr7YACZqvWNl9k03VvfOV38IJRVtQ23DVhnFq1B5
 SCa8aPdQ9ni/j0jSpxkhgZY=
CFBL-Feedback-ID: 6b1222e8fbac5e9026047166:b90c41b745a1ae8a409bfbbceae48841
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b1222e8fbac5e9026047166
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <a8c50e2de2f36cb4075329d17337d2035d2c4241.camel@maintainer.cc>
Subject: Re: [PATCH] drm/nouveau/dispnv04: Fix PCI device reference leaks on
 nForce
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Yuho Choi <oss.patchbox@gmail.com>, Danilo Krummrich <dakr@kernel.org>
Date: Thu, 03 Dec 2026 21:18:15 -0500
In-Reply-To: <20261129050056.953620-2-oss.patchbox@gmail.com>
References: <20261129050056.953620-2-oss.patchbox@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID-Hash: G7HOFTHVJCNLPSCGI52P7TJGTGXR5A53
X-Message-ID-Hash: G7HOFTHVJCNLPSCGI52P7TJGTGXR5A53
X-MailFrom: SRS0=c9b9=JX=maintainer.cc=lyude.paul@fe-bounces.maintainer.cc
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/G7HOFTHVJCNLPSCGI52P7TJGTGXR5A53/>
Archived-At: 
 <https://lore.freedesktop.org/a8c50e2de2f36cb4075329d17337d2035d2c4241.camel@maintainer.cc/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>

Will push to drm-misc-next in a moment

On Sun, 2026-11-29 at 05:00 +0000, Yuho Choi wrote:
> nv04_update_arb() and nouveau_hw_get_clock() read memory settings
> from
> functions of the nForce/nForce2 host bridge. They look the device up
> with pci_get_domain_bus_and_slot(), which returns it with an elevated
> reference count, and pass it straight to pci_read_config_dword()
> without ever dropping that reference.
>=20
> Both are called from nv04_crtc_do_mode_set_base() through
> nouveau_calc_arb(), so every mode set on an nForce or nForce2 IGP
> leaks two references to host bridge functions.
>=20
> Keep the device in a local variable and call pci_dev_put() once its
> config space has been read, as nv1a_ram_new() does for the same host
> bridge.
>=20
> Fixes: 6ee738610f41 ("drm/nouveau: Add DRM driver for NVIDIA GPUs")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> Compile-tested only (x86_64, DRM_NOUVEAU=3Dm, W=3D1, on drm-misc-fixes).
> I
> don't have an nForce or nForce2 board, and QEMU does not emulate
> these
> GPUs, so I could not run this path.
>=20
> The lookups could in theory return NULL; that is unchanged here,
> since
> these host bridge functions are always present on nForce chipsets.
>=20
> =C2=A0drivers/gpu/drm/nouveau/dispnv04/arb.c |=C2=A0 6 ++++--
> =C2=A0drivers/gpu/drm/nouveau/dispnv04/hw.c=C2=A0 | 13 +++++++++----
> =C2=A02 files changed, 13 insertions(+), 6 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/dispnv04/arb.c
> b/drivers/gpu/drm/nouveau/dispnv04/arb.c
> index 1d3542d6006b..15859ec5a532 100644
> --- a/drivers/gpu/drm/nouveau/dispnv04/arb.c
> +++ b/drivers/gpu/drm/nouveau/dispnv04/arb.c
> @@ -209,11 +209,13 @@ nv04_update_arb(struct drm_device *dev, int
> VClk, int bpp,
> =C2=A0	sim_data.two_heads =3D nv_two_heads(dev);
> =C2=A0	if ((pdev->device & 0xffff) =3D=3D 0x01a0 /*CHIPSET_NFORCE*/ ||
> =C2=A0	=C2=A0=C2=A0=C2=A0 (pdev->device & 0xffff) =3D=3D 0x01f0 /*CHIPSET=
_NFORCE2*/) {
> +		struct pci_dev *bridge;
> =C2=A0		uint32_t type;
> =C2=A0		int domain =3D pci_domain_nr(pdev->bus);
> =C2=A0
> -
> 		pci_read_config_dword(pci_get_domain_bus_and_slot(domain, 0, 1),
> -				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x7c, &type);
> +		bridge =3D pci_get_domain_bus_and_slot(domain, 0, 1);
> +		pci_read_config_dword(bridge, 0x7c, &type);
> +		pci_dev_put(bridge);
> =C2=A0
> =C2=A0		sim_data.memory_type =3D (type >> 12) & 1;
> =C2=A0		sim_data.memory_width =3D 64;
> diff --git a/drivers/gpu/drm/nouveau/dispnv04/hw.c
> b/drivers/gpu/drm/nouveau/dispnv04/hw.c
> index 8b376f9c8746..4b29b77baaac 100644
> --- a/drivers/gpu/drm/nouveau/dispnv04/hw.c
> +++ b/drivers/gpu/drm/nouveau/dispnv04/hw.c
> @@ -223,9 +223,12 @@ nouveau_hw_get_clock(struct drm_device *dev,
> enum nvbios_pll_type plltype)
> =C2=A0
> =C2=A0	if (plltype =3D=3D PLL_MEMORY &&
> =C2=A0	=C2=A0=C2=A0=C2=A0 (pdev->device & 0x0ff0) =3D=3D CHIPSET_NFORCE) =
{
> +		struct pci_dev *bridge;
> =C2=A0		uint32_t mpllP;
> -
> 		pci_read_config_dword(pci_get_domain_bus_and_slot(domain, 0, 3),
> -				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x6c, &mpllP);
> +
> +		bridge =3D pci_get_domain_bus_and_slot(domain, 0, 3);
> +		pci_read_config_dword(bridge, 0x6c, &mpllP);
> +		pci_dev_put(bridge);
> =C2=A0		mpllP =3D (mpllP >> 8) & 0xf;
> =C2=A0		if (!mpllP)
> =C2=A0			mpllP =3D 4;
> @@ -234,10 +237,12 @@ nouveau_hw_get_clock(struct drm_device *dev,
> enum nvbios_pll_type plltype)
> =C2=A0	} else
> =C2=A0	if (plltype =3D=3D PLL_MEMORY &&
> =C2=A0	=C2=A0=C2=A0=C2=A0 (pdev->device & 0xff0) =3D=3D CHIPSET_NFORCE2) =
{
> +		struct pci_dev *bridge;
> =C2=A0		uint32_t clock;
> =C2=A0
> -
> 		pci_read_config_dword(pci_get_domain_bus_and_slot(domain, 0, 5),
> -				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x4c, &clock);
> +		bridge =3D pci_get_domain_bus_and_slot(domain, 0, 5);
> +		pci_read_config_dword(bridge, 0x4c, &clock);
> +		pci_dev_put(bridge);
> =C2=A0		return clock / 1000;
> =C2=A0	}
> =C2=A0
>=20
> base-commit: e950f467b8adbfb2f460d9b9454280cdbf597885
