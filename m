Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77264606A33C
	for <nouveau@archiver.kernel.org>; Mon, 30 Nov 2026 16:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Tt1vxL9L
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 6026A10F25E;
	Mon, 30 Nov 2026 16:13:00 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 4524F4047E;
	Mon, 30 Nov 2026 16:12:55 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796055175;
 b=DuSTxZ759i0HFAAyZsLWIHvazL3bd7H3u0cgucd5okJkK0LQZYv3H/Vw/eSbN7MCjyIcl
 ET8lKhU6+rRDMtDDJU/QbyCFK+2zzAuCX0nKXxBvYsnqfwxJrNnXz7DZz57q+BNCobJ2r+N
 +LRyy5qVE7mNHx70djpvAGAZi4DwOuQW2HxPkkxK1KJfHblRGj3qwW7JbaFr7AJCUUxj7Ei
 6fO9X6MOmzVzCRlqyiiHi3kOJg6z330xmpRsIeejogJTO60Ghi2deXSPlDrm7GJhYpEw9IA
 hOUOJPZTKsI/Zr0pELt+uhFjBAQxLsl3sj2t6DO9r0Yq40OeZorfGRmkhP0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796055175; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=9C5T+24zJjZzoi0+Dso1jtGvZbcfFJ56H9AneOS0Uo4=;
 b=CSLl3Uyj0Ki7rxV9vpvdVVYxJcj83aW0xA8xIIXdhjKO+1pywBGfrziPKVuFm4YRLgzYJ
 g2j81uQluOYW0dp6Bpfhi6loWVR9Q/SHIfgGeNagipOluUhAi69HIxahx7wZ+nE4j6+YTPK
 0ffOEuv4ojiZWIrEhS+5ElB18FaY1E4MCcal/Ld7EnIcRQAohfDimHKSuEF9Xa2ej0AdSrN
 iXA/zrkaGlSKwz4WDG514Ds8ZF1dRY4QS39bxKghoYBPSH30y83LIlTkJEoTbKdKU7Rf3Qe
 rrCbuow67dtlXEMuXpBLYE93dVdeiK2SuWaJZq5Rs/uW0+8ucOjjUFIFLWNQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=leemhuis.info;
 arc=none;
 dmarc=pass header.from=leemhuis.info policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=leemhuis.info; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=leemhuis.info
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 6DD4E40382
	for <nouveau@lists.freedesktop.org>; Mon, 30 Nov 2026 16:12:51 +0000 (UTC)
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de
 [185.244.194.184])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 335B210E919;
	Mon, 30 Nov 2026 16:12:46 +0000 (UTC)
Received: from relay01-mors.netcup.net (localhost [127.0.0.1])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jdTYC0PlMz9L3P;
	Mon, 30 Nov 2026 17:11:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796055103;
	bh=9C5T+24zJjZzoi0+Dso1jtGvZbcfFJ56H9AneOS0Uo4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Tt1vxL9LhVCfR8tFIlR61X7B2oprRThWk+/7SxtbJJb2ULNjHW/dkd+kUv643kweX
	 3cdcR0cyxSSWiIx/vkpJ6oeJlSjhuloeY3SMg1QEl8ixzI5cyceDv2g7x7C5xF3yzb
	 KTgNzD+DtGQfh7ZyznOgUozeneyY9U1gQ6m161joWInkCFuJMhG3bwFEGLErkIsfh+
	 9ip9OlyNMJ11cMAdAl412lBOen6YVIDyK2/EGYRRb9meNrcTOqpUK6ggQCCGtOGjsl
	 hTFVdsaXCkQcWrbQRt6e+kQCx2lUzptgbavHqa4ALpITGjWaHlzkKs276csDjjPqBq
	 vhKiIUnb+7pzA==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jdTYB6pvxz7wGP;
	Mon, 30 Nov 2026 17:11:42 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Score: -2.901
X-Spam-Level: 
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits)
 server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jdTY9310Kz8vKB;
	Mon, 30 Nov 2026 17:11:41 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown
 [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 386335F9D4;
	Mon, 30 Nov 2026 17:11:12 +0100 (CET)
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <87236b94-f411-4599-81a8-4fa55da75cb0@leemhuis.info>
Date: Mon, 30 Nov 2026 17:11:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] 6.12.118: nouveau skips devinit on GM108 (MX110) and
 hangs the boot since "drm/nouveau/devinit/gf100-: try to avoid double-running
 vbios scripts"
To: =?UTF-8?Q?Niccol=C3=B2_Viale?= <xnklp0x@gmail.com>, lyude@redhat.com,
 dakr@kernel.org
References: 
 <CAO7JX3mskTrStdbiLGAoCAfvTEYiuGF-1_nFvvGhZ4WyG8nHyA@mail.gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: 
 <CAO7JX3mskTrStdbiLGAoCAfvTEYiuGF-1_nFvvGhZ4WyG8nHyA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179605507268.2487927.5186312856932544148@mxe9fb.netcup.net>
X-NC-CID: 84QisF9+S0td475307zVgOj8Y3umWUUBunlOHoKmy00oeVTTsE4=
Message-ID-Hash: GDRKIY7KG5HMWI77EC4LRA42RTZYOAT7
X-Message-ID-Hash: GDRKIY7KG5HMWI77EC4LRA42RTZYOAT7
X-MailFrom: regressions@leemhuis.info
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org, regressions@lists.linux.dev,
 Sasha Levin <sashal@kernel.org>, Dave Airlie <airlied@redhat.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/GDRKIY7KG5HMWI77EC4LRA42RTZYOAT7/>
Archived-At: 
 <https://lore.freedesktop.org/87236b94-f411-4599-81a8-4fa55da75cb0@leemhuis.info/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/26 18:59, Niccolò Viale wrote:>
> after a Debian 13 (LMDE 7) laptop updated from kernel 6.12.117 to
> 6.12.118, it no longer boots: black screen, recovery mode included.
> Booting with modprobe.blacklist=nouveau works, and 6.12.117 works.
> [...]
> Suspected commit:
>   3bc8829ce429 ("drm/nouveau/devinit/gf100-: try to avoid double-running
> vbios scripts")
>   upstream commit 2139cb633d48ebbbaec88d2e5a8ebe8e774df4fb
Thx for the report, there were earlier ones and the culprit meanwhile
was reverted in the latest 6.12.y release.

Ciao, Thorsten


