Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF239606A31F
	for <nouveau@archiver.kernel.org>; Thu, 31 Dec 2026 14:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=YUm5IqH+
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C6B7510F409;
	Thu, 31 Dec 2026 14:59:49 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id A4ADF40720;
	Thu, 31 Dec 2026 14:59:44 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798729184;
 b=PinLDc26G7BhyaqHHG7COfKkOMPKSYQFEZ+Xc6L/Ouy7N8v5EeEzA207kOg2wUo3qvKKt
 pXdiwdI3rcfaalQvuOHrk8/V9iXBjvS1sAYJqApmnaGwnilUMk7wZ1ERaULIRRvutUQWtJq
 gxz1MV/NPEz/66gOTjgjHehl5ekV191yNZ4y3BqqdJfTW1PdKzOzUb/LZKTZmodNAGxTCqU
 2LU61paPsGazz7JNyUOCdNkuarSKx5FMVdphOBYFI94PeRk0kxbVKOGB+klOC2hz2NioPeQ
 mB9lqZENXl3n/OLQPhJDR+pTTPWTJdRaUCRXXAdDOki0hNwdT/Joq6vjBHmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798729184; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=e9rRQ7q+yuh9impalqZUqu2VQ1z4GTolhYJ5fsut8Xc=;
 b=tFLK2Sq39IkJA+l4YL+/t5mGRoCu/TwCb5gBPZnQXtERHgiMpj9J05Djf1jhBJBnBmM2Y
 QwzvgT7/Cp7Bbw2kuz3+T2Sd4lAKnYIXyrSmYQTxbI9ih0wQcAg1ueiQGaavO0hbX4PRbEp
 kCRHpbqHNKRh+TrY4SFREvoy/liRfgv9qcDZuBtOFhNHhEF6j29PG4k9OPs+VSXvU7U4dlM
 QPvAQPl+X5NCZHma7pQzya7cBC+9L81Yko6uO9PgGMxbqqTkwrTI0Y/kMYYHK11Xvm64Q7d
 yPtIVB2hTa2S/1OF+KOz/tzDiPBgUXHY+drE729qzWFPq/29ZfbggczqsZPQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=nabladev.com;
 arc=none;
 dmarc=pass header.from=nabladev.com policy.dmarc=reject
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=nabladev.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=nabladev.com
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 0A1924067D
	for <nouveau@lists.freedesktop.org>; Thu, 31 Dec 2026 14:59:41 +0000 (UTC)
X-Greylist: delayed 349 seconds by postgrey-1.36 at gabe;
 Thu, 31 Dec 2026 14:59:35 UTC
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C5F4310E38E;
	Thu, 31 Dec 2026 14:59:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 410A510DEAD;
	Thu, 31 Dec 2026 15:53:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798728820;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=e9rRQ7q+yuh9impalqZUqu2VQ1z4GTolhYJ5fsut8Xc=;
	b=YUm5IqH+OThAHYq22gd6VoFGG/59ZOBHyBSdhj9nvmNTU/47DfS2orz6/+2nUFfo0DDwAq
	AF86fxb4Kvty6FoVxRK4s/F79r0nSAk5C5fUDRuLzJ6H9/0OLqeObuAGMcbIAQgl1vDace
	rhSU+BSyqOoVESaeNw8mbS56Y2Tze1DGe0K9i3n7Co4jurapHmprgbm8ar82ChROlm4GQV
	ABJcIBbzWxa5fuhz2oxjmJSum7fZ6jIeVDphoP7hxfNtPtFdxIpTxmcFE4ojzYUD5mcXym
	gasQ86tHM87EI7LherEovMvCW4WNgNyTFwZqjoaUarbpu0FW0Yvka8cBXiSDgg==
Message-ID: <2532f7d5-12df-4673-bbbf-3d0728785915@nabladev.com>
Date: Thu, 31 Dec 2026 13:55:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Revert "nouveau: pci: quiesce GPU on shutdown"
To: Thorsten Leemhuis <regressions@leemhuis.info>,
 Lyude Paul <lyude.paul@maintainer.cc>, David Airlie <airlied@gmail.com>
References: <20261025213027.842978-1-marex@nabladev.com>
 <b27e10f8-840b-47ca-a5e6-50db3a73313d@leemhuis.info>
 <19567e04deaeac6d444ccc9fc0ca61a8dd348d47.camel@maintainer.cc>
 <5f21cb75-36ea-4fab-860f-b3a6f3442fb2@leemhuis.info>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <5f21cb75-36ea-4fab-860f-b3a6f3442fb2@leemhuis.info>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
Message-ID-Hash: I7QNCJNFS76VPW46KRT5CJVIAMGGRW3D
X-Message-ID-Hash: I7QNCJNFS76VPW46KRT5CJVIAMGGRW3D
X-MailFrom: marex@nabladev.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: dri-devel@lists.freedesktop.org, Danilo Krummrich <dakr@kernel.org>,
 Li Chen <me@linux.beauty>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Ole Carlsen <ole.carlsen@tutamail.com>,
 Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@debian.org>,
 linux-kernel@vger.kernel.org, nouveau@lists.freedesktop.org,
 Linux kernel regressions list <regressions@lists.linux.dev>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/I7QNCJNFS76VPW46KRT5CJVIAMGGRW3D/>
Archived-At: 
 <https://lore.freedesktop.org/2532f7d5-12df-4673-bbbf-3d0728785915@nabladev.com/>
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

On 12/5/26 5:36 AM, Thorsten Leemhuis wrote:
> On 12/4/26 22:48, Lyude Paul wrote:
>> Hi - did Dave ever pick this up? I'm back so I can look at this if not
> 
> Lo & welcome back! No, he afaics did not. Ciao, Thorsten
Could it be picked up ? My laptop still cannot shut down.

Thank you !
