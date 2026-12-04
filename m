Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88760606A32C
	for <nouveau@archiver.kernel.org>; Fri,  4 Dec 2026 02:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=IHk26c+n;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=pZj9oaxZ
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 25124112BC1;
	Fri,  4 Dec 2026 02:25:44 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id F3CFA404A0;
	Fri, 04 Dec 2026 02:25:33 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796351133;
 b=cjFS8TbbrdqonRvqIY5Mug9QKH0+BUYRrKC00sd7EclGqX2n054t+oekTZWXqKM0RnalZ
 8h22w1PCfglMiYiK7ZXzA8+CoFdBXrwOGvIzmpawu04B8cYy72GBJ0TnQMXgGotxm8T/ix8
 Cp3LUTboCYRFUR813OnlzEflSzai414Ot1b9YBTGCLlvI4d6Ijs/JG9+0ddutg0lZFm8lR1
 nB9Obu4BCpu4c5LAGt6osBibjRyM7EQL/S5dw6uMEAVD+TLD8ha8ZcPcCMBT27SMrqmmdmP
 0gdPEtv9U+CndA7yTdUhfhZjwel3V7UI8VuK/YwUrAiQgFaXvtLqxkpmSOwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796351133; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=AAoJf3WukRpUOsxWKtkShmE3Enk/xSUD7/A7GHG6XYw=;
 b=PW2iCFDUpyjCXoaqTuXXfehwxYlVTXZS5N0rw6uNBagFIedDrhkJvPp9ewuHG0p254zaj
 YUVIACtFBanWU5zRxiFEoPfgfxciTJjvIkY5BijYXGF7HyFB4/rcOFafdugcOzdI89VfOY4
 zCz88UkiZcXY9RW8TKFzj3rLFhPB94/IS+dujpSP18nFH8h+LqZgXroO5y4S4FjlYArvK5Z
 bA9hotVzIsBSlaHwhhMrmhPh9X7E8UMAPWD/Q5eLawbgx9RWUDxtDbeQ8VdkAf8gO8ULre1
 lMUDKMHECHGLHF6VCPX9bsMMsCJMEJIQ/sH0QrArj7IW3QnW0wYzEGjb6Vyg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc;
 arc=none;
 dmarc=pass header.from=maintainer.cc policy.dmarc=reject
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=maintainer.cc
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 8168840097
	for <nouveau@lists.freedesktop.org>; Fri, 04 Dec 2026 02:25:31 +0000 (UTC)
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5CBBD10E651
	for <nouveau@lists.freedesktop.org>; Fri,  4 Dec 2026 02:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796351120;
 bh=AAoJf3WukRpUOsxWKtkShmE3Enk/xSUD7/A7GHG6XYw=;
 b=IHk26c+nPcgMv+utPORowHFJJ9RwsBfkZOje6hkEYvqXko31IVlqklSBzvflEUJq9Q9/m/doo
 mtTELN6hdQ9x8hkf84ySOr/tte2gbK6Bn7KnpYiU9Ot66I0vEPYHDHRmDmiPw5FVNcSIeT5Y3VH
 XY1GF4k0aOTurCm24U5pPHc=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796351120;
 bh=AAoJf3WukRpUOsxWKtkShmE3Enk/xSUD7/A7GHG6XYw=;
 b=pZj9oaxZlLpYZ0PYecW7goDp5HVQ2hSown7pgGtkCxTlBY2/rKt6ruheQTc/U1MjNpxBdaagd
 ZBeK3ULAp5tFv5EYGHKdkUiKjWIiB8Lde+9N9ZHrA++w004Ft6o4IPCiebfkYTyPfOvPVD1ruUx
 9kfcxOngAzv3kqgB0YbteHM=
CFBL-Feedback-ID: 6b12248cd6840ded548fe179:55efa50fc61df0c01fb12cf095aa6ece
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b12248cd6840ded548fe179
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 121.127.44.66
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <df416c87b5ccf1d4bb8c55d019de53a7bc9a3289.camel@maintainer.cc>
Subject: Re: [PATCH 0/2] drm/nouveau: fix GK107 VDPAU regressions
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Youssef Mahmoud <youssefma255681@gmail.com>, or.pajula@gmail.com
Date: Thu, 03 Dec 2026 21:25:15 -0500
In-Reply-To: <8b360042593f7efa4f7891ba81c3735b4aabb329.camel@gmail.com>
References: <8b360042593f7efa4f7891ba81c3735b4aabb329.camel@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID-Hash: JAJI6TP6RESPCPVIFIRXBC5MLDYV3FQE
X-Message-ID-Hash: JAJI6TP6RESPCPVIFIRXBC5MLDYV3FQE
X-MailFrom: SRS0=c9b9=JX=maintainer.cc=lyude.paul@fe-bounces.maintainer.cc
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dakr@kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/JAJI6TP6RESPCPVIFIRXBC5MLDYV3FQE/>
Archived-At: 
 <https://lore.freedesktop.org/df416c87b5ccf1d4bb8c55d019de53a7bc9a3289.camel@maintainer.cc/>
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

Thank you for taking the time to test this properly :)

On Sat, 2026-11-14 at 10:40 +0200, Youssef Mahmoud wrote:
> I have tested the patch series on NVIDIA GK104 (Kepler) using a Linux
> 7.2 based
> drm-misc tree:
> =C2=A0 drm/nouveau/fifo/gk104: fix legacy video engine context mappings
> =C2=A0 drm/nouveau/fifo: use global nonstall event on legacy FIFO
>=20
> =C2=A0drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c | 14 +++++++++++++=
+
> =C2=A0drivers/gpu/drm/nouveau/nvkm/engine/fifo/uchan.c | 3 ++-
> =C2=A02 files changed, 16 insertions(+), 1 deletion(-)
>=20
> Tested with Mesa (including patches from
> https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/45340), mpv
> (with
> VA-API), and Clapper.
>=20
> With both patches applied:
> - H.264 1920x1080: PASS
>=20
> Tested-by: Youssef Mahmoud <youssefma255681@gmail.com>
>=20
> Thanks,
> Youssef
