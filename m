Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EF0606A322
	for <nouveau@archiver.kernel.org>; Fri,  4 Dec 2026 21:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=MJklagKj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=KmFPvLPu
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D79131131BA;
	Fri,  4 Dec 2026 21:51:31 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id C46C1404B9;
	Fri, 04 Dec 2026 21:51:21 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796421081;
 b=qPQhiZqnam670ZTP22KKXzLkP7/w17acEwcy2cT6hus9Y+hb3XLuNakgmKavS4cBGbUjY
 ozZLnaac+3gW1HZn8Vd4MA1ZnfVTa4Glkt8NTFzn8x5lNr63omDo28ipUY5n3bJuYggQd/R
 FBDvCTit2CdnXlRZBsUKslhghTa9SyUWgyS56ZdoBg/kdpzXymzOGomhL5/CFuXloXSCZ8x
 51gMcvqn4sAb4JYWa68gqAoydhRoMYoUp/5EIcy8vcksCEDfu8zA8cim6K0NcKN4JWpYSjN
 k58eA6peBfKaXEmRYKZG06/hLpLsv5GWtbkahXYezWlvQ/qw5kBtewtJv1eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796421081; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=5Uif40KZjNghxqsrA3Bl0KvFPN0YNUyolGcKf4wU4E8=;
 b=NntJDQ4pHo+9sCuvN1DlyvpPX4X5iem2A/FFsC5pa42QPgXTBK0/+tsZNyyf29nvbqsg9
 4Aw9tQoKtJj+a7kUdrkPsxxAd96BweFWtRhcCnWMw4rRzCQYePfbc/+kbiqJs91fZVjHKzr
 tE8vL6cNwKMTW1QcI0mZ6mYZdW5Po+ilEYS4h2nGIL87eiPYtysaHYnXTuI4d4cmRFTupzt
 wUmkjvkicYXx+5YZ/VnTwQnKVl4Vu4rqQhCZwD2sIgBDnTCzu2uTdObognR/x+GOtbbjv0M
 Sbv35ehk10lnetF7+ZcE1PExQZyLX6e9J1K8go/XyhWxBpEcEOEZW++d25vg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc;
 arc=none;
 dmarc=pass header.from=maintainer.cc policy.dmarc=reject
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=maintainer.cc
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 4318340460
	for <nouveau@lists.freedesktop.org>; Fri, 04 Dec 2026 21:51:18 +0000 (UTC)
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2F1D110ECD1
	for <nouveau@lists.freedesktop.org>; Fri,  4 Dec 2026 21:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796421067;
 bh=5Uif40KZjNghxqsrA3Bl0KvFPN0YNUyolGcKf4wU4E8=;
 b=MJklagKjflYmPAYw4T7w0gbY8CtRfuHqjWoSSW/nV+jPIl8EbMPKz5vdy20g8W6B8RvsW+LJS
 ZxUw3CihijhjU+rfDwklqsoabu2d5I/MQX2Xjw4kNKZwcv9TmpZ0LH4vB/S544VRG3LDWmuKAPU
 wr1TRI6LFWned9+fvpCaT2g=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796421067;
 bh=5Uif40KZjNghxqsrA3Bl0KvFPN0YNUyolGcKf4wU4E8=;
 b=KmFPvLPuq1lmWNTQBJNlg55gByCibg1kAq/cFeGfz90myvH8lu7wmFf89RG2HTSezkiUzIKJ+
 R1HK7tlMRtqZzPxSN0eoScoJrYt83YtA1AWjnEy0VtjRhc3qja860cOGCr9B4vj05pwVwfMHiPd
 J1jC+51txl8Djzg8LAA6doQ=
CFBL-Feedback-ID: 6b1335c773a2af1dac97f6c1:0bc0fe2524a1ad6e145617189a78540f
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b1335c773a2af1dac97f6c1
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <13c1438d479b292a81db412766a499a771ff7a85.camel@maintainer.cc>
Subject: Re: [PATCH] drm/nouveau: handle nouveau_hw_get_clock() return value
From: Lyude Paul <lyude.paul@maintainer.cc>
To: =?UTF-8?Q?=D0=9C=D0=B0=D1=80=D0=BA_=D0=91=D1=83=D0=BB=D0=B0=D1=82?=
 =?UTF-8?Q?=D0=BE=D0=B2?=
	 <ms.bulatov7@gmail.com>
Date: Fri, 04 Dec 2026 16:51:01 -0500
In-Reply-To: 
 <CAEyM3Y1QBGHedKixcW7o+9F=p7wQfDow6p2vzaK3fS4ZWP5Fxg@mail.gmail.com>
References: <20260514174008.4515-1-ms.bulatov7@gmail.com>
	 <CAEyM3Y1QBGHedKixcW7o+9F=p7wQfDow6p2vzaK3fS4ZWP5Fxg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID-Hash: LDWNI5ZBTELFP37HBWRMZJ54KPYIJN65
X-Message-ID-Hash: LDWNI5ZBTELFP37HBWRMZJ54KPYIJN65
X-MailFrom: SRS0=9626=JY=maintainer.cc=lyude.paul@fe-bounces.maintainer.cc
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Ben Skeggs <bskeggs@redhat.com>, Dave Airlie <airlied@redhat.com>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/LDWNI5ZBTELFP37HBWRMZJ54KPYIJN65/>
Archived-At: 
 <https://lore.freedesktop.org/13c1438d479b292a81db412766a499a771ff7a85.camel@maintainer.cc/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sorry about the delay btw! I spent pretty much all of November moving
into a new house so I'm only just catching up with the huge patch queue
for nouveau. Will review this in one moment

On Wed, 2026-11-25 at 15:46 +0300, =D0=9C=D0=B0=D1=80=D0=BA =D0=91=D1=83=D0=
=BB=D0=B0=D1=82=D0=BE=D0=B2 wrote:
> Hi,
> Gentle ping on this patch. Please let me know if any changes or
> further
> information are needed.
> Thanks,
> Mark.
>=20
>=20
> On Thu, 14 May 2026 at 20:41, Bulatov Mark <ms.bulatov7@gmail.com>
> wrote:
> >=20
> > From: Mark Bulatov <ms.bulatov7@gmail.com>
> >=20
> > In the nv04_update_arb() function, MClk and NVClk are passed to
> > nv04_calc_arb() or nv10_calc_arb(), where they are used as
> > divisors.
> > MClk and NVClk are calculated using nouveau_hw_get_clock(), which,
> > via
> > nouveau_hw_pllvals_to_clk(), can return 0, resulting in division by
> > 0.
> >=20
> > The result of nouveau_hw_get_pllvals() in the
> > nouveau_hw_get_clock()
> > function can also return -ENOENT, which is not checked anywhere.
> >=20
> > Fix all this by adding a check.
> >=20
> > Found by Linux Verification Center (linuxtesting.org) with SVACE.
> >=20
> > Fixes: 6ee738610f41 ("drm/nouveau: Add DRM driver for NVIDIA GPUs")
> > Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
> > ---
> > =C2=A0drivers/gpu/drm/nouveau/dispnv04/arb.c | 3 +++
> > =C2=A01 file changed, 3 insertions(+)
> >=20
> > diff --git a/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > b/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > index 1d3542d6006b..2f59b8739fc1 100644
> > --- a/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > +++ b/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > @@ -202,6 +202,9 @@ nv04_update_arb(struct drm_device *dev, int
> > VClk, int bpp,
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 uint32_t cfg1 =3D nvif_rd32(=
device, NV04_PFB_CFG1);
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct pci_dev *pdev =3D to_=
pci_dev(dev->dev);
> >=20
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (MClk <=3D 0 || NVClk <=3D 0)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 return;
> > +
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sim_data.pclk_khz =3D VClk;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sim_data.mclk_khz =3D MClk;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sim_data.nvclk_khz =3D NVClk=
;
> > --
> > 2.39.5
> >=20
