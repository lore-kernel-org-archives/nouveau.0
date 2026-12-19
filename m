Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBC5606A32F
	for <nouveau@archiver.kernel.org>; Sat, 19 Dec 2026 16:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vgpu.io header.i=@vgpu.io header.a=rsa-sha256 header.s=protonmail2 header.b=CrGsgZwV
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3725410F34D;
	Sat, 19 Dec 2026 16:38:13 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 1520D40669;
	Sat, 19 Dec 2026 16:38:08 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797698287;
 b=Q99riR2GRmkXvrZuRSy+OM45b9zmW9NOG7PulLQIm+J1QucotW19O1b53yePpq/p2Oo5a
 hZ1lfWLJlccpIRCOwX1S7AGAjjgLH9WaqFaz9loJOYSIdV6cqoKwix06MuEuzrd/VDBtr8A
 Tdlg0N9XMM4cRiG1aPaUCQEB4wm7UB06MWdxITyUz+tltQW7YMYXpqlmsmuB+yKjTvrxeQT
 aE+zWBTcmD7bw+EC9oXFPlGa5S4AOqxWs1GHbAILNyOcemt2tziJqxcokGOtHbdKK4tDtfR
 RpejgUtlyF1py3DPW/4M+GY2MlYF8j0RYfu23KWaFzSordKHncxk6hOxOi9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797698287; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=WS47Iha4wqsBd/yWbOVSqjLB/zOG1fXcp0qCQ/AQjzE=;
 b=fElJWmF2djPlmpB0YOJ9j9yT4scNerUgYgB29ub0yizeJy9TsD6VNieHPw0BL0shwyDnB
 I875MwYr3FlNlk1SKc+Ok9JiFdtNnCmfx1P+crsXtcVzQz92h6LvHQVEAK2jjoyJoDUVZ9f
 wcB7U3bfshpqdwsv8w1Xh3HF6AHJu8YYMb4+KBxF3vbZZU/01O1QXK8bv8Nv+VgSBlWXIuN
 aCPnGGfDdsBbN0I7bl9ZJJBNSJnJTQD+awcH+rlzQZrWUfa0Q3K4Z5Y/oOV5/X3m8vb6YPW
 CX0tf/HM6SJGCjb+gu/uZ6UmUBj3sUE0Jui9NoOMwE4INUEhaNTcszun7S8w==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=vgpu.io;
 arc=none;
 dmarc=pass header.from=vgpu.io policy.dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=vgpu.io;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=vgpu.io policy.dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 8A64B40348
	for <nouveau@lists.freedesktop.org>; Sat, 19 Dec 2026 13:43:08 +0000 (UTC)
X-Greylist: delayed 18927 seconds by postgrey-1.36 at gabe;
 Sat, 19 Dec 2026 13:43:03 UTC
Received: from mail-4399.protonmail.ch (mail-4399.protonmail.ch
 [185.70.43.99])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5396910E0D5
	for <nouveau@lists.freedesktop.org>; Sat, 19 Dec 2026 13:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vgpu.io;
	s=protonmail2; t=1797687780; x=1797946980;
	bh=WS47Iha4wqsBd/yWbOVSqjLB/zOG1fXcp0qCQ/AQjzE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=CrGsgZwVE+M85pFL0XBrnTr40e53DyedGvExg6Ukqw4fCFaWrwF+Y2IQYSMDKxraw
	 U2Lp6oEmByGi+MdrOlTLGFdK4QX0Xz88w86FPbGyEMGF8TSMh25D2jCvDLsJH7lR01
	 G9lo5xG+bQkKQxYpFIeBfHoJAkn0HLxoI+akCqqLQNQGdTdI+0OPkKt0oL+y0h4j/L
	 mA9PGQJOcrmHZPKnzGn/yn5mVraEJlcrOTDXct7MvzC3i6bP/tYupGWWhngvhAO4po
	 yrBKNOu3RF1+V8mx8BUrOljwJ2hemrFSAaAD+uSIc753h5BWJ0vqvHUtmkgn8SXlzi
	 kMFnpTFpxlOAg==
Date: Sat, 19 Dec 2026 13:42:57 +0000
To: Danilo Krummrich <dakr@kernel.org>
From: Arthur Rasmusson <arthur@vgpu.io>
Subject: Re: [RFC] vfio/vgsp: mediated vGPU driver for GSP-capable NVIDIA GPUs
Message-ID: 
 <wREQpYucUfOqJ8m_J8-lQrhQFNlpXLgtfJal3ORcqH3x_MnPOK4bGVO5RcOq57emhOhLjns5E16SsfDOOcx1b-6jaIQoQOEiKLcz2nW1-qA=@vgpu.io>
In-Reply-To: <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
References: 
 <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io>
 <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
Feedback-ID: 83849675:user:proton
X-Pm-Message-ID: 9a794764b020868426fa3957e33c8cc87922df13
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
 micalg=pgp-sha512;
 boundary="------c904cda020ae502421181652b3aaa7151f70acdf03578f024cccc752d86e25e4";
 charset=utf-8
X-MailFrom: arthur@vgpu.io
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: KDMOXD7WRHKT45RS662OVDPL5UREXHB5
X-Message-ID-Hash: KDMOXD7WRHKT45RS662OVDPL5UREXHB5
X-Mailman-Approved-At: Sat, 19 Dec 2026 16:38:05 +0000
CC: "alex@shazbot.org" <alex@shazbot.org>, "jgg@nvidia.com" <jgg@nvidia.com>,
 "kevin.tian@intel.com" <kevin.tian@intel.com>,
 "kwankhede@nvidia.com" <kwankhede@nvidia.com>,
 "acourbot@nvidia.com" <acourbot@nvidia.com>,
 "airlied@redhat.com" <airlied@redhat.com>,
 "simona.vetter@ffwll.ch" <simona.vetter@ffwll.ch>,
 "aliceryhl@google.com" <aliceryhl@google.com>,
 "lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>,
 "bhelgaas@google.com" <bhelgaas@google.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "nova-gpu@lists.linux.dev" <nova-gpu@lists.linux.dev>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "nouveau@lists.freedesktop.org" <nouveau@lists.freedesktop.org>,
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/KDMOXD7WRHKT45RS662OVDPL5UREXHB5/>
Archived-At: 
 <https://lore.freedesktop.org/wREQpYucUfOqJ8m_J8-lQrhQFNlpXLgtfJal3ORcqH3x_MnPOK4bGVO5RcOq57emhOhLjns5E16SsfDOOcx1b-6jaIQoQOEiKLcz2nW1-qA=@vgpu.io/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------c904cda020ae502421181652b3aaa7151f70acdf03578f024cccc752d86e25e4
Content-Type: multipart/mixed;boundary=---------------------3944c88e6c464ec4596995f42be0cdae

-----------------------3944c88e6c464ec4596995f42be0cdae
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

On Sat Dec 19, 2026 at 1:26 PM CET, Danilo Krummrich wrote:
> The Nova driver project provides the designated upstream solution for
> the hardware and features described above.

Hi Danilo,

Nova's vGPU path (Zhi's vGPU manager and VFIO variant driver on
nova-core) is SR-IOV based, so it only covers NVIDIA's vGPU-capable
parts. vgsp targets the GPUs it does not: GeForce and other non-SR-IOV
parts, running unmodified stock guest drivers.

Is mediated sharing of non-SR-IOV GPUs planned for Nova? If so, please
point me to it and I'll align with it rather than duplicate it.

If the answer is that this should be built on nova-core, I'm open to
discussing what that would take.

Thanks,
Arthur
-----------------------3944c88e6c464ec4596995f42be0cdae--

--------c904cda020ae502421181652b3aaa7151f70acdf03578f024cccc752d86e25e4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmsmidMJEJZwgIvQZNQcRRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmdBwQ6H2CXb8pxvEwt2bodzbi1H2O0K2nuwkdH3
r9Jk9xYhBJ78HALm50On/E8sR5ZwgIvQZNQcAAAefAD/eFwNg7GVaFrC6eWq
mtINTaSdRQHj0ueKNIEYghVrZ54A/1Q6LueRa2PiS+z+46036bNUWxIAQwN8
XqgAM6d5B0kD
=rrMw
-----END PGP SIGNATURE-----


--------c904cda020ae502421181652b3aaa7151f70acdf03578f024cccc752d86e25e4--

