Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43334606A331
	for <nouveau@archiver.kernel.org>; Tue,  1 Dec 2026 00:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=WDdX50tZ;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=otwg4vi1
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2E6A110F59C;
	Tue,  1 Dec 2026 00:07:28 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 154984047E;
	Tue, 01 Dec 2026 00:07:18 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796083637;
 b=zHIzTr4AhuFukz6WYPxDRJ5KeNqrzHztE3VozqmJT4Ssr47CtRZNq7ZlABG08Us6ANeKZ
 bJ5uFAwKz2wBHmrKTVAxlZVqOMDG50/MAtcRzBLtyhdHaRr0/q13gSBmbSFAeujywIyazqf
 Yxnw9kkUZAlBeoZ/EpN7iH2qbDdlxgxbaic3Wjv1KtO5BTel3PBmwO/7yEYvdu01RUToYBO
 tnWLDVGHXK9LTWPpCixjlljoGRY4JMBzwowYqS9dKyzXyYq2YjD/1XK8v+jA0vY+H0ZGL1S
 z+/GDmwKEsCcR4Z8zlRWOuw43agRG/YwYPh6d0n1A40Wv9sXGDvuU3FZG6yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796083637; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=1kkGiIe/BjuKanRyZm9QcGjCSr1tqrRQBl/nwuhOnUQ=;
 b=rqfGsVP0hx1q7+BzG5WkgQSQizSmW6RQr4WlAyxSkKDWECZqOiYrP+Y2hXkMHxjrQ9677
 0/dPxWEk0jLG4nPxQKxnOu7fBdXK84viHMICsiNnWwq/7T7HyBO/bQRxysxs3cUOG5UXqZB
 kL96FqZkxxSH8wxJcV/p/IZrPU1BZNZMURFd0O1731CSCXMhMRS8dux8X2MEi2XKeizJGul
 eJm646H9KeYYLaZhgsfsEkeB6uRGryJx5KItPdjinKmtkWob13X03JoYuekgw2a7V4D932P
 9192IrKyfD3BNEojOYkPyabWIaFskFpLRda9sO2YPpcvtwT2MGGYcsVuwrzg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc;
 arc=none;
 dmarc=pass header.from=maintainer.cc policy.dmarc=reject
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=maintainer.cc
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 5FD7040382
	for <nouveau@lists.freedesktop.org>; Tue, 01 Dec 2026 00:07:15 +0000 (UTC)
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4571010F566
	for <nouveau@lists.freedesktop.org>; Tue,  1 Dec 2026 00:07:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796083625;
 bh=1kkGiIe/BjuKanRyZm9QcGjCSr1tqrRQBl/nwuhOnUQ=;
 b=WDdX50tZ9VCTzDJIRO7hYqB1xhqYnMdWcSHCV2crtxsfCEfda/YNBEZTyCoR7khPCwRa9o6AU
 /b35MA1414+e+zq0bQpwX8H4a1SX9iAakbdmhvFsiXfQP0JkgkF2SKiop9ETHv3MTULk+9ut5It
 xlFgLBaZZJRuH4mCjuIjscc=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796083625;
 bh=1kkGiIe/BjuKanRyZm9QcGjCSr1tqrRQBl/nwuhOnUQ=;
 b=otwg4vi1gAwMChTh0FhtMkvSY4TYkv9+SHLcoSAhl2SRhAdwU1vRuGAEiOWwlxXlljLKjQwe5
 aCNHZZvFUDH8CUrNoMm0I6GtFu4iqAI5cVwWztdVpp4qHGyOLfyRBvPVWOca0+JcdCFfG9rkiXa
 lKraU31ZFERCVam/C2J9WhM=
CFBL-Feedback-ID: 6b0e0f9f6969532758fc499e:7eada4d189622b9ee889428334236436
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0e0f9f6969532758fc499e
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.40
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <dddb8c0cd9922773e19446d32f15953305c72cdd.camel@maintainer.cc>
Subject: Re: [PATCH 2/2] drm/nouveau/kms: Initialize primary_crc for RG CRC
 capture on GB20x
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Ian Rogers <irogers@google.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter	 <simona@ffwll.ch>
Date: Mon, 30 Nov 2026 19:06:53 -0500
In-Reply-To: 
 <8b8db80fa775d701fc94bf9e4aa4b0cc577febf3.1795106937.git.irogers@google.com>
References: <cover.1795106937.git.irogers@google.com>
	 <8b8db80fa775d701fc94bf9e4aa4b0cc577febf3.1795106937.git.irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID-Hash: CR2R2VUZFHF5IV3XPG5GY7IS7AQ6ZZV6
X-Message-ID-Hash: CR2R2VUZFHF5IV3XPG5GY7IS7AQ6ZZV6
X-MailFrom: SRS0=fdf7=JU=maintainer.cc=lyude.paul@fe-bounces.maintainer.cc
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/CR2R2VUZFHF5IV3XPG5GY7IS7AQ6ZZV6/>
Archived-At: 
 <https://lore.freedesktop.org/dddb8c0cd9922773e19446d32f15953305c72cdd.camel@maintainer.cc/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>

On Thu, 2026-11-19 at 09:03 -0800, Ian Rogers wrote:
> In crcca7d_set_src(), selecting the "rg" CRC source passes
> NV50_CRC_SOURCE_TYPE_RG, hitting the default case without
> initializing
> primary_crc before packing it into HEAD_SET_CRC_CONTROL's PRIMARY_CRC
> field.
>=20
> Initialize primary_crc to
> NVCA7D_HEAD_SET_CRC_CONTROL_PRIMARY_CRC_NONE
> in the default branch, matching crcc37d_set_src() where RG CRC
> capture
> leaves PRIMARY_CRC set to NONE.
>=20
> Found via Clang -Wconditional-uninitialized on an x86_64 allyesconfig
> build. Verified by building
> drivers/gpu/drm/nouveau/dispnv50/crcca7d.o
> with LLVM=3D1 W=3D1 (-Werror) and -Wconditional-uninitialized; not
> runtime-tested on NVIDIA Blackwell (GB20x) hardware.
>=20
> Fixes: 6cc6e08d4542 ("drm/nouveau/kms: add support for GB20x")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
> =C2=A0drivers/gpu/drm/nouveau/dispnv50/crcca7d.c | 1 +
> =C2=A01 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
> b/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
> index 912f59aebe87..02db81e5c8a3 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
> @@ -65,6 +65,7 @@ crcca7d_set_src(struct nv50_head *head, int or,
> enum nv50_crc_source_type source
> =C2=A0		primary_crc =3D
> NVCA7D_HEAD_SET_CRC_CONTROL_PRIMARY_CRC_SF;
> =C2=A0		break;
> =C2=A0	default:
> +		primary_crc =3D
> NVCA7D_HEAD_SET_CRC_CONTROL_PRIMARY_CRC_NONE;
> =C2=A0		break;
> =C2=A0	}
> =C2=A0
