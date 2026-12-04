Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26688606A322
	for <nouveau@archiver.kernel.org>; Fri,  4 Dec 2026 21:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=TdHyIM6n;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=pS+blj4b
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0FFFB1131A1;
	Fri,  4 Dec 2026 21:16:11 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id ECA164049B;
	Fri, 04 Dec 2026 21:16:00 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796418960;
 b=qkDWmNYzHpT734Jawd8MNP9ZVEjoD12s+Vmmdsnw/KK3hcuAA1UEROEt33bqEg3+y1zLA
 gOk054+pgtbc2CFOcll92hrWf2cIiIMHlzxwVn2g4nqjhLHeUW9ey81U69F7j746/eehgSp
 19f+EqSrQ1uxijTKIT9gYrIAZds+7jzvEuPjoHF0fkhjBFIkds/ZGkbDiRJRon0+pWc7Yfw
 VBHFyAS97sEBQZ3JpmvtCGqx3E74njhVHTBbnThtsiInrBI+UoTuxY3IwL/ZRK8KQXRJkAK
 qUvNJVH41jDdXUGJrbxQhAbORBlWLvnAB5lw39pxnQMV4rmCpa4EqkDe+tDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796418960; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=gmllMwLkebNtk7MCZiwrLUWzscmVm5V9FgAHQY3PgBA=;
 b=clqJ6tT6rtY33evVWtJVYvujBfRxAmvJf2GpZCaCbkOL7xGzWYRIFlMuKy7plwR6Jx+qv
 qOccOxD4WsOEwIYDEsl4Klxq5mF03DhpMqk3L4i2r2S2QecbjpW1r6Cvt+LCEf9g4wRKYL8
 XuRUFrh2ABs0RKAnIofk9SQ3Fzg0lSw8hqas/+ilqwZcVbq4YZ1AYMbMqNOJY6bCigTdOy5
 yHSRl9mYDZk9HIw5DFi66rWHmiimmH2m1JY2LlV2b8tPlqm7B0Ek4U4Ga39B+AsYBpWkVrp
 0WJCxrKUzb8iEk7I38bTFUrAZBRN8WxX/JZCWQ1qlFyzelWBLOEHKV/WYPKg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc;
 arc=none;
 dmarc=pass header.from=maintainer.cc policy.dmarc=reject
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=maintainer.cc
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 610FF403A3
	for <nouveau@lists.freedesktop.org>; Fri, 04 Dec 2026 21:15:57 +0000 (UTC)
X-Greylist: delayed 381 seconds by postgrey-1.36 at gabe;
 Fri, 04 Dec 2026 21:15:47 UTC
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.73])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4352E113180
	for <nouveau@lists.freedesktop.org>; Fri,  4 Dec 2026 21:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796418946;
 bh=gmllMwLkebNtk7MCZiwrLUWzscmVm5V9FgAHQY3PgBA=;
 b=TdHyIM6n6natea8Y2fr/Xo8KMlcTK0D8Yf6dzWLh6UBEfmNuwsvip/LhfHJ7xvgH2hK8J6ul4
 H840lK5QI/EczEBAUljggUByBR8Zxn5spinJddPbJBhRYTtbPDxgxKD8miJKYP/B+aMijpDXxau
 S00Yq92+w/dZci7LD49RI1w=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796418946;
 bh=gmllMwLkebNtk7MCZiwrLUWzscmVm5V9FgAHQY3PgBA=;
 b=pS+blj4bSy/+gaOeJT4vYGLxsf/JTR0LRh+EETHOU1BMtV3l5Yyck+G0PhOM2FIfs0Sm+LHum
 tTPV7KZUpz4cE4OMTEvPCfr66v0dsWoijx7admkdLk2SEAajQ7AWengKoN/hMsy4KCbgt+Vhfn8
 Dtu94F68eqdAtkSvFLXa0gg=
CFBL-Feedback-ID: 6b132c02760d62debcb2c0bf:d679d64096fe4fb814bcf053234fc269
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b132c02760d62debcb2c0bf
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 121.127.44.73
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <08be16e64db43a44f20fb5ce2bf727787257727c.camel@maintainer.cc>
Subject: Re: [PATCH v2] drm/nouveau/intr: do not unmask hardware interrupts
 while unarmed
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Pufan Jin <cyan2254650260@gmail.com>, Danilo Krummrich
 <dakr@kernel.org>,  Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann	
 <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter	
 <simona@ffwll.ch>
Date: Fri, 04 Dec 2026 16:09:21 -0500
In-Reply-To: <20261204113358.191974-1-cyan2254650260@gmail.com>
References: <20261204113358.191974-1-cyan2254650260@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID-Hash: H4IZ22C3XL74ROLC7FNBYNASL4OQZYKK
X-Message-ID-Hash: H4IZ22C3XL74ROLC7FNBYNASL4OQZYKK
X-MailFrom: SRS0=9626=JY=maintainer.cc=lyude.paul@fe-bounces.maintainer.cc
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/H4IZ22C3XL74ROLC7FNBYNASL4OQZYKK/>
Archived-At: 
 <https://lore.freedesktop.org/08be16e64db43a44f20fb5ce2bf727787257727c.camel@maintainer.cc/>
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>

Thanks for sending out a V2 with the additional fixes, I reverted the
V1 from the drm-misc-fixes branch and will push this one in a moment.

On Fri, 2026-12-04 at 19:33 +0800, Pufan Jin wrote:
> During device initialization in nvkm_device_init(), nvkm_intr_rearm()
> iterates through legacy subdevices and calls nvkm_intr_subdev_add(),
> which calls nvkm_inth_allow() -> nvkm_intr_allow_locked().
>=20
> nvkm_intr_allow_locked() directly writes to the hardware interrupt
> allow registers (e.g. PMC register 0x160 on GP100/GP10B) to unmask
> the subdevice's interrupt in hardware, and nvkm_inth_allow() then
> restores CPU interrupts via spin_unlock_irqrestore().
>=20
> However, at this point, device->intr.armed is still false because
> arming
> is performed only at the end of nvkm_intr_rearm(). On platforms where
> the GPU interrupt is level-triggered and directly wired to an
> interrupt
> controller (such as Tegra GP10B using GIC SPI 70), any pending
> interrupt
> assertion immediately triggers the top-level interrupt handler
> nvkm_intr().
>=20
> In nvkm_intr(), because device->intr.armed is false, the handler
> bails
> out early and returns IRQ_NONE without reading or clearing the
> interrupt:
>=20
> =C2=A0=C2=A0=C2=A0 spin_lock(&device->intr.lock);
> =C2=A0=C2=A0=C2=A0 if (!device->intr.armed)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto done_unlock;
>=20
> Because the level-triggered line remains continuously asserted, this
> causes an immediate interrupt storm, leading the kernel to disable
> the IRQ line with "nobody cared":
>=20
> =C2=A0=C2=A0=C2=A0 irq 142: nobody cared (try booting with the "irqpoll" =
option)
> =C2=A0=C2=A0=C2=A0 handlers:
> =C2=A0=C2=A0=C2=A0 [<...>] nvkm_intr [nouveau]
> =C2=A0=C2=A0=C2=A0 Disabling IRQ #142
>=20
> Fix this by only writing to the hardware allow/block registers in
> nvkm_intr_allow_locked() and nvkm_intr_block_locked() when
> device->intr.armed is true. While unarmed, only the software interest
> mask (intr->mask) is updated, and nvkm_intr_rearm() will later
> program
> and unmask the accumulated mask under spin_lock_irq() when arming the
> device.
>=20
> Fixes: 3ebd64aa3c4f ("drm/nouveau/intr: support multiple trees, and
> explicit interfaces")
> Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
> ---
> Changes in v2:
> - Drop the nvkm_intr_unarm_locked() call from the !device->intr.armed
> =C2=A0 path in nvkm_intr() to avoid BAR0 MMIO accesses while suspended in
> =C2=A0 D3 and racing with nvkm_intr_dtor().
> - Drop setting ret =3D IRQ_HANDLED in the unhandled-interrupt storm
> =C2=A0 mitigation path so spurious IRQ detection still works on GPUs
> =C2=A0 without intr->func->block (such as nv04_mc_intr).
> - Add Fixes tag for commit 3ebd64aa3c4f.
>=20
> =C2=A0drivers/gpu/drm/nouveau/nvkm/core/intr.c | 4 ++--
> =C2=A01 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nvkm/core/intr.c
> b/drivers/gpu/drm/nouveau/nvkm/core/intr.c
> index f31aca949e..ff9f1c36f1 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/core/intr.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/core/intr.c
> @@ -91,7 +91,7 @@ static void
> =C2=A0nvkm_intr_allow_locked(struct nvkm_intr *intr, int leaf, u32 mask)
> =C2=A0{
> =C2=A0	intr->mask[leaf] |=3D mask;
> -	if (intr->func->allow) {
> +	if (intr->subdev->device->intr.armed && intr->func->allow) {
> =C2=A0		if (intr->func->reset)
> =C2=A0			intr->func->reset(intr, leaf, mask);
> =C2=A0		intr->func->allow(intr, leaf, mask);
> @@ -120,7 +120,7 @@ static void
> =C2=A0nvkm_intr_block_locked(struct nvkm_intr *intr, int leaf, u32 mask)
> =C2=A0{
> =C2=A0	intr->mask[leaf] &=3D ~mask;
> -	if (intr->func->block)
> +	if (intr->subdev->device->intr.armed && intr->func->block)
> =C2=A0		intr->func->block(intr, leaf, mask);
> =C2=A0}
> =C2=A0
