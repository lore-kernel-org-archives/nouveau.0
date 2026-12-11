Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 279DF606A33C
	for <nouveau@archiver.kernel.org>; Fri, 11 Dec 2026 12:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sudmix.de header.i=@sudmix.de header.a=rsa-sha256 header.s=rsa2 header.b=Rm5qGprC;
	dkim=fail reason="signature verification failed" header.d=sudmix.de header.i=@sudmix.de header.a=ed25519-sha256 header.s=ed2 header.b=l+vh/MSP
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 13052113390;
	Fri, 11 Dec 2026 12:28:09 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id EBCD240645;
	Fri, 11 Dec 2026 12:28:03 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796992083;
 b=hWA9iH3xhRKlOuVWxnvW9kA3oXOPICeeb51Tx+j5ADrdrM1fuZeUZnMJJLyL9l5mlRyGn
 h6AwGDaiAWw8KJMYUjOcb16nrpXdqpiNW36Ar8zJoL85vMXNgL3Tt9o0inlthG9JzbNJMz8
 XhjatdGT1nyYnhAW24MIin8iR8Q/WkcQYPsjuReHc5purwY8clw2KxHk/DlHIhIlbBPytRb
 fJotzf5zCxjkS2vPoZwanNuSG2UO2tD/fd6+HhJVAqm66rOQgiEwCteqhChwpS9HIH8F+mt
 vfsPT3IZhSAprQ6+9VjcUgA9858A7DlI5xgrVG0bRfKqgkin3MY2bnA65xng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796992083; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=xid0Qmcm8OT/eQ8f7T4IS8XLKm8yMY726R9pqVorPtc=;
 b=uBNf4bt7UiFPEOEM38ro2g2a19rvpncz0PyF6kVf8TKRHisli7pHAXY7krUebR2zDr5yD
 pOMoorCUCHjC4nXYm1MVE3UFmFzL7BCPVk67lldxK+IPV7ca7KiEL5rXT8dmQjRirmST1oi
 L7IYm0PHenTuXDcS5/QX6iNqujGl9EALfQXUMviXPyM0DORCSCm0fJj21H9LWQS6ERV/pe8
 5CsVoieqlUn5swecU3ByGGMhJRRjKxP0DdP7JxYBriWFn/Obomm/4Lr//7RJ4k51IMmlHOJ
 Inb+OjDTFwNsqWYscDfPag0ZIyA9SSy+aSr4hvuL8Tv8mrehHFsgULJk8azw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail header.d=sudmix.de;
 arc=none;
 dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=fail header.d=sudmix.de;
 arc=none (Message is not ARC signed); dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 29EB24022A
	for <nouveau@lists.freedesktop.org>; Fri, 11 Dec 2026 12:28:00 +0000 (UTC)
Received: from mailrelay-egress1.pub.mailoutpod2-cph3.one.com
 (mailrelay-egress1.pub.mailoutpod2-cph3.one.com [46.30.211.176])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E84E010EC20
	for <nouveau@lists.freedesktop.org>; Fri, 11 Dec 2026 12:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796992072;
 x=1797596872;
	d=sudmix.de; s=rsa2;
	h=content-transfer-encoding:content-type:in-reply-to:from:references:cc:to:
	 subject:mime-version:date:message-id:from;
	bh=xid0Qmcm8OT/eQ8f7T4IS8XLKm8yMY726R9pqVorPtc=;
	b=Rm5qGprCJM9p32e/ReRnqmzdUtXneYMIJVAQFSRX9FIw+2/YcS+wgEkRizXpzQzazS7gMN7UG/zNZ
	 iBIkZJhuoM7KhOvrRByPDNmr4Q07Ipy3FyAuz3vIXVGcW4sRDwq3KpK7AALAGoVtkx/2NCzNlKaiZM
	 h/+9SFDkAa8ul8X+CXMmoKkAUOfofMp2E8J+4sUxU/mU6qOPqT2XX6uCsotHotNnMFTqZxlqDNI7s7
	 TMGTF1WPghIzIpqr79eDT5QNY92aqCPCyjLQesqnjQ5MXj5vuuLIUTCn2UmMIrFIAbU+fQBosZPKPh
	 teWTjMz9FUShT3A3DtOEyHpm2hWpmxw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796992072;
 x=1797596872;
	d=sudmix.de; s=ed2;
	h=content-transfer-encoding:content-type:in-reply-to:from:references:cc:to:
	 subject:mime-version:date:message-id:from;
	bh=xid0Qmcm8OT/eQ8f7T4IS8XLKm8yMY726R9pqVorPtc=;
	b=l+vh/MSPJsvWWvB9pIj11nZM5PRwce7SC7sJQE1BrVGU5iRqMeX+hoK95eTT601JWPT/ajrhA+BwK
	 yTymTQ4Bg==
X-HalOne-ID: 48421942-f55e-11f1-8fde-5feea43acd8c
Received: from [192.168.0.225] (unknown [94.31.108.188])
	by mailrelay6.pub.mailoutpod2-cph3.one.com (Halon) with ESMTPSA
	id 48421942-f55e-11f1-8fde-5feea43acd8c;
	Fri, 11 Dec 2026 12:27:51 +0000 (UTC)
Message-ID: <cee38e44-185e-48b4-a45d-8beb499048bb@sudmix.de>
Date: Fri, 11 Dec 2026 13:27:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/nouveau/gsp: skip address-only I2C starts with MOT on
 GSP-RM
To: David Airlie <airlied@redhat.com>
References: <20261021-nouveau-edid-segment-v1-1-101dd5aa3ecd@sudmix.de>
 <c6120042-0982-4a19-a90b-6459e3ae4ad9@sudmix.de>
 <CAMwc25pJqDz5fn=zumNfFCzYfGRAKHK7JRMU_+Gfep4w6xmc7w@mail.gmail.com>
Content-Language: en-US
From: Joe Finzel <joe@sudmix.de>
In-Reply-To: 
 <CAMwc25pJqDz5fn=zumNfFCzYfGRAKHK7JRMU_+Gfep4w6xmc7w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Message-ID-Hash: VCQZCRVX5PSFK6ZAUH3UMXQGJPOB7RCE
X-Message-ID-Hash: VCQZCRVX5PSFK6ZAUH3UMXQGJPOB7RCE
X-MailFrom: joe@sudmix.de
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/VCQZCRVX5PSFK6ZAUH3UMXQGJPOB7RCE/>
Archived-At: 
 <https://lore.freedesktop.org/cee38e44-185e-48b4-a45d-8beb499048bb@sudmix.de/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 11:59 AM Dave Airlie <airlied@redhat.com> wrote:
 > I applied this, does it affect needing this?
 >
 > commit 06bb2e5c71e9983519929a8482bea89da6d80ad8
 >     drm/dp: keep MOT set between messages when no_zero_sized is set

Not on its own: nouveau_connector_create() still sets no_zero_sized
only for GB202 and newer, so on my GA104 the helper still sends the
address-only start that GSP-RM turns into a stop.

Together with your "nouveau/connector: set no zero sized all
displayport on nouveau" it should: then there are no address-only
requests at all, and MOT stays set from the segment write to the
read, which is what NVIDIA's DP library does. I'll test that
combination on the RTX 3070 Ti with the AW2723DF and report back. If
block 2 reads correctly with it, my patch can be dropped.

thanks,
Joe
