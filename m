Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A35606A31F
	for <nouveau@archiver.kernel.org>; Thu, 31 Dec 2026 21:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=RXTPxAJS
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id AAD8E10F4B0;
	Thu, 31 Dec 2026 21:07:54 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 8C89440720;
	Thu, 31 Dec 2026 21:07:49 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798751269;
 b=XjzWlznveRc5FtCGdAev3GMVGo0ig6WD6Q7+wCS1SII5FeVLIEYx+XNIYg8sBmLs5qPDN
 ch6DjQyvADWu96uEo+vd9q/fyecGEiWeHwwdgYhu12n4ODUyUqTXBZpu1PApmd/MtkeKkfI
 3x7KO+DU/k3q5yAutsEgL6bfTAxDKPHUOQH+Mt6+C70nyI1IusMRB7HwGCfgnXZlTfMXD1K
 NLI2tsUpCCXuX0LG8B1J+8NgmT8asz0bTaKn7k0tnFbbqjtwFDZl+Hr4GQtioeAW8c/HpUR
 GVtf76cIKRwqgNP7qa8Q5DqkPAypWh5ywm3fqE/ydosC/BMGB06irpLAEr9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798751269; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=Asq2dnjhNqx+D9kxbOtAPH6S9UOaiYzBsDRvVTn6GVM=;
 b=lCDQ/FLTAvV+G6A88tbTIWfxyhV8uAhLJeJ6mcDPvusO10mOd4/hpawqLoGWHWeuR9CfO
 xypwy8e9vUACsVITmt33QEK4ztRi4zD7hr0nUcrG547X6nGWa9ItIXsz8XMasXFQoFi1mzO
 9VrhYSbdy7XucyYOga81XZ87qFbgvh7m3pzdCr5bVsvznCYHCTY+QlCesTzBtA998A/m/H6
 71CoC1iGjW4tz7v00JNh0uleXpMUZbM7RoTkWJLRdghuYFEG9Mdjw8Kzlxz4QCzOTXZtsCp
 azpOXK3Y4ITTP6Qg012ze1nhiZYCyq0NOerobqPCyAgbJ9s8jxobvVSCV+0A==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=nabladev.com;
 arc=none;
 dmarc=pass header.from=nabladev.com policy.dmarc=reject
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=nabladev.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=nabladev.com
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id A96684067D
	for <nouveau@lists.freedesktop.org>; Thu, 31 Dec 2026 21:07:46 +0000 (UTC)
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 70FF110E219;
	Thu, 31 Dec 2026 21:07:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 03A0710F02F;
	Thu, 31 Dec 2026 22:07:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798751255;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=Asq2dnjhNqx+D9kxbOtAPH6S9UOaiYzBsDRvVTn6GVM=;
	b=RXTPxAJSChhYw/asdDFMsiuHp1p2YD1ty/Cpw8/J9TMpN11ZqhYuWJpVXqCKaffHVR6bKY
	hf5hxrK4gZoDYuFAL/KsuHg+Omfg+tNBLthdpbW6SpE3UlFK9BkwpY1zv5+Aq7QyNsToEA
	ZKuapCUdh6+XMZ98ycFw9Tsxng6cTWusIvSjU8mwaZGtrQJytjWqD8DbcyrGpFOSXG6Okx
	Fs7s/VK0CRjzeCKKkgSBXBVBle+qP0xdjT9O7g8FAM49UyBwrM5Yi/o5leIYVJ9+EJxUGc
	ZCKczXQHRNgnTviIyCNS7AIVrdlDV+QUsAupS0AxLn3GDifKyTUtkuQ/GJjKwg==
Message-ID: <37aa910c-ca96-4a5e-bced-7c567562ab84@nabladev.com>
Date: Thu, 31 Dec 2026 22:07:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Revert "nouveau: pci: quiesce GPU on shutdown"
To: Danilo Krummrich <dakr@kernel.org>
References: <20261025213027.842978-1-marex@nabladev.com>
 <20261231204828.2678085-1-dakr@kernel.org>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <20261231204828.2678085-1-dakr@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
Message-ID-Hash: EZN7PAUMQEU4UCEJCYO556JIPDNTKPHG
X-Message-ID-Hash: EZN7PAUMQEU4UCEJCYO556JIPDNTKPHG
X-MailFrom: marex@nabladev.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: dri-devel@lists.freedesktop.org, Li Chen <me@linux.beauty>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Ole Carlsen <ole.carlsen@tutamail.com>,
 Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@debian.org>,
 linux-kernel@vger.kernel.org, nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/EZN7PAUMQEU4UCEJCYO556JIPDNTKPHG/>
Archived-At: 
 <https://lore.freedesktop.org/37aa910c-ca96-4a5e-bced-7c567562ab84@nabladev.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 9:48 PM, Danilo Krummrich wrote:
> On Sun, 25 Oct 2026 22:30:06 +0100, Marek Vasut wrote:
>> [PATCH] Revert "nouveau: pci: quiesce GPU on shutdown"
> 
> Applied, thanks!
> 
>    Branch: drm-misc-fixes
>    Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git
> 
> [1/1] Revert "nouveau: pci: quiesce GPU on shutdown"
>        commit: 4d4037e1b5ea
> 
> The patch will appear in the next linux-next integration (typically within 24
> hours on weekdays).
> 
> The patch is queued up for Linus's tree and should land in the next -rc release.

Thank you very much !
