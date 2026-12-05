Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E411C606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 01:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sudmix.de header.i=@sudmix.de header.a=rsa-sha256 header.s=rsa1 header.b=hzFl+ihd;
	dkim=pass header.d=sudmix.de header.i=@sudmix.de header.a=ed25519-sha256 header.s=ed1 header.b=37DATN5f
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 8CFA510EE00;
	Sun,  6 Dec 2026 01:45:02 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 2C041404D9;
	Sun, 06 Dec 2026 01:44:57 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796521496;
 b=wsd7ofyAEgOjlL3pnKR8oJZSp5mcs6kO+1yH7Hue/rImLpQf6fOm5GzpLeuHTxSwCcx/G
 ia1zTSbPe+X2b6h7EDTg5EOpojFO74QvcCg0SyMxDSaMmTGsYXpQVqoWZxt8vcd16GhZKlD
 a5wVt+DS76Y30COcJ/B/WrHXYw17D6NTzEIVmKnHgRx4ENQzRgM9B+5s/1+aMAVH1SyFDOB
 JaHsAZR9jhy8+/C4uAp3eYozPpQzd4ErIh3aZC10sZcSn7Ij0eoP2A8VCan13n5tRfMav2w
 hFCzM9UIIxXQ+BnwnuJjHboHl817c4psuTeID4LHK+4LP8LXl3j+PBiN8Skw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796521496; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=18HTqtYLNTWeZjV1qRXOPqd8GyhG1RdDePN71JSDdy8=;
 b=wsjdlqTklSKPyOliA4h5+f/MGFxgThJgDCo6f0BxMceSY2XZxF+louDsd6VAMXqxWadIt
 vtemMGZO1UYnbxwVkkP//pPZtunnJJikrrN06ovsRYeyMUYblODnbgct3tUXkSR1inBI6L/
 Cajr3UphTHmIAdUar5+TEwiFkj6tSoGVco2SKly+n9lHwSZ1s20fvCRx6ZbDYfChtieEiU6
 S7i52V70PyzTDjAdVw94Z+6rOUI7wiAi3ihGvuwvvEXxXK212jpzWD8yWRkOBFEO+0XbiHP
 TFgJjYKHv0sm/BGzTFOR0Ohd9idYuTJ7EMsQtw0kOfl3JJAUVHY7MGklme2g==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail header.d=sudmix.de;
 arc=none;
 dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=fail header.d=sudmix.de;
 arc=none (Message is not ARC signed); dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 6A46740188
	for <nouveau@lists.freedesktop.org>; Sat, 05 Dec 2026 11:59:17 +0000 (UTC)
X-Greylist: delayed 963 seconds by postgrey-1.36 at gabe;
 Sat, 05 Dec 2026 11:59:12 UTC
Received: from mailrelay-egress1.pub.mailoutpod2-cph3.one.com
 (mailrelay-egress1.pub.mailoutpod2-cph3.one.com [46.30.211.176])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3611310E0BF
	for <nouveau@lists.freedesktop.org>; Sat,  5 Dec 2026 11:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796470986;
 x=1797075786;
	d=sudmix.de; s=rsa1;
	h=content-transfer-encoding:content-type:in-reply-to:from:references:cc:to:
	 subject:mime-version:date:message-id:from;
	bh=18HTqtYLNTWeZjV1qRXOPqd8GyhG1RdDePN71JSDdy8=;
	b=hzFl+ihdSa3P0TsWw9/azXRlwHPxKmAajznmu+nxdsz3+0QePmW/rTI33R2OiWVRDTu317JhsPtmb
	 g485+VVBAv2eHBw2rGY/YPxXPs7ftuGUY3nSKKDRR9Cr4pxgAfDHf7W6S8TvZK9NoQC9Q8RTKnX24d
	 BXm52RMJda70a6/HvlJESTlc3wk7IZ0ZoSoz+1bbeuQvKvhtaSjIFle/waY3dXsMkXwORBu1HE03po
	 FcsavrZG0bsu/BmBFl24u45AjTZciGs09PeZ9JGGTYz89hx9mdR9XT11RRdX/DUvAKYWFv3q+pUB6O
	 XWodg9+WyA4cqAweqIp7ve8MvnaloVA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796470986;
 x=1797075786;
	d=sudmix.de; s=ed1;
	h=content-transfer-encoding:content-type:in-reply-to:from:references:cc:to:
	 subject:mime-version:date:message-id:from;
	bh=18HTqtYLNTWeZjV1qRXOPqd8GyhG1RdDePN71JSDdy8=;
	b=37DATN5fEA3w0WoO08b+OpNbfRZW8xnn275lXXc/8nYr6Yq++4asBwBOzm/Bi0P31A5VWaAK6lW4v
	 p6QBYzaDg==
X-HalOne-ID: 08cb66a7-f0a1-11f1-9410-2383db88516b
Received: from [192.168.0.225] (unknown [94.31.108.188])
	by mailrelay1.pub.mailoutpod2-cph3.one.com (Halon) with ESMTPSA
	id 08cb66a7-f0a1-11f1-9410-2383db88516b;
	Sat, 05 Dec 2026 11:43:06 +0000 (UTC)
Message-ID: <c6120042-0982-4a19-a90b-6459e3ae4ad9@sudmix.de>
Date: Sat, 5 Dec 2026 12:43:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/nouveau/gsp: skip address-only I2C starts with MOT on
 GSP-RM
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dave Airlie <airlied@redhat.com>, Ben Skeggs <bskeggs@nvidia.com>
References: <20261021-nouveau-edid-segment-v1-1-101dd5aa3ecd@sudmix.de>
Content-Language: en-US
From: Joe Finzel <joe@sudmix.de>
In-Reply-To: <20261021-nouveau-edid-segment-v1-1-101dd5aa3ecd@sudmix.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MailFrom: joe@sudmix.de
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: CZD2UABZMWAAOWFI4ANSWBS2XE57IPH7
X-Message-ID-Hash: CZD2UABZMWAAOWFI4ANSWBS2XE57IPH7
X-Mailman-Approved-At: Sun, 06 Dec 2026 01:44:54 +0000
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/CZD2UABZMWAAOWFI4ANSWBS2XE57IPH7/>
Archived-At: 
 <https://lore.freedesktop.org/c6120042-0982-4a19-a90b-6459e3ae4ad9@sudmix.de/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

gentle ping on this one. It still applies to drm-misc-next and mainline,
and it has been running on my machine (RTX 3070 Ti, Dell AW2723DF) for
the past month without problems. Happy to change or test anything if
needed.

thanks,
Joe
