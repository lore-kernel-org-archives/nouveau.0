Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DCD606A322
	for <nouveau@archiver.kernel.org>; Fri,  4 Dec 2026 16:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhZo0Aae
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 8E3301130B9;
	Fri,  4 Dec 2026 16:38:15 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 7018D404A0;
	Fri, 04 Dec 2026 16:38:10 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796402290;
 b=hzgeLV/bCuyXllKFhejTW+ohsMm/zcq3UiIojBBn4h4sPFIVSV+2xxZ73to4nP/WLx6e7
 Hhbj5UWgSEkxW2xjymkyDSx8IXC4u5d0Ekj/bWcpGEUSgqcZkz3fUhxNHh58hgZOlsvEnqU
 gPgbTTzRf62Lx5nrjC+ECoYRLZC+mswcaxVLfM2l83J4LWgc11h8XSsScVDofME1HfnkZC9
 iVE/ELpmpkIXEzGbp7jkeL9brjytlqrSgBZtnZBvxJFaPcDLuvZHgA4BXM4m9tNKL8yP8uG
 gBaCdj4rMvecdZlu7r8FpRwTDra4uVsW+4eisccZN74E6/9Suf+JsI/5C9/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796402290; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=vnMMaN/XBjUVXkY2qd8rfSin1ojW5nHtXTx91WsS3pY=;
 b=qxa/SGalSGvx0xdmJgjK3KejebjVBXcLKdQTC2sYxpsTvb46pZ7+6hLm/2r4q5nPbqIW9
 Cvo8p4u5InP6VoeNIrEM8MOYjocn93pzieYwSEhQ4SR2kiYPj3/rZCpqeO/owcWhnYumK8q
 mMTf0bJ9x5DC+OqKX0EHjxoDP5CTf0wbK2MawIzQyXkGDkFFU0dbBy01NW4mtEYkYPrZZdS
 mApXhO60XTzk6qrm2Lsk2PREWeMNVDIYHkTIde6Ye7A+dLulEVRbV1MT1G6yBPCPBrYEsrD
 gStD98TMicC7NAny5emw3v/1IJAfTVt6f3J3Qw/ldN0WjH+8pccKbuiBU66Q==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=fail header.from=debian.org policy.dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=fail (Used From Domain Record) header.from=debian.org policy.dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id EB5E3403A3
	for <nouveau@lists.freedesktop.org>; Fri, 04 Dec 2026 16:38:06 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D9AC711308F
	for <nouveau@lists.freedesktop.org>; Fri,  4 Dec 2026 16:38:01 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so1320992f8f.0
        for <nouveau@lists.freedesktop.org>;
 Fri, 04 Dec 2026 08:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796402280; x=1797007080;
 darn=lists.freedesktop.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vnMMaN/XBjUVXkY2qd8rfSin1ojW5nHtXTx91WsS3pY=;
        b=NhZo0AaeieM8j+VDVTNQdtHNyWdNtq3lGVNShvrwlzNVXhtLfj4+k2lg/2pcXV64++
         oYpulYTAVyA+HWLcWeylCvq2XM8Eapm7syUlD6x1HFVlEXlqHgyF6cDr65/t2WDQtzlH
         IGQAwPSPrbAsFOuZT4Ljg9aEeW7VDHnPoW6kvwdpa/opKnOLUgEXMsA+O7/rwQ4KVfPv
         R8X7bCbstFk5JYQkXZ1CKFiIvyUrtoyfy/nbvH9/GdV/Uzypi1z/RYSc/NbRr2HBs7Vm
         pV99HCugLtloZzBSOdyo3PHFZXlHXvSlqLzPpFqW2CVJrbVtKsy3xb2ZVexKCxAysf/O
         Nucg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402280; x=1797007080;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vnMMaN/XBjUVXkY2qd8rfSin1ojW5nHtXTx91WsS3pY=;
        b=0Q8QfI58E2p6yAErRmIgNhVgbNncPFI5aBJywTP0sYUgmGYpwhNp7g+5/Cpz9oRNIW
         mLFsMRlaFVO5Hi1xerFEFrovjZQlA5Xdqaxi1TEi3zCO6W69W323FPD9+elnjmY9te99
         Ca67VZpePuIXZA/32Dur6vHS0UKhvnZ5s4tRJAavYqXZmEfSGDyYP3bqYm/N/gaT6pQp
         fBYrgQ86Yr2OUVR6+nZM3WwzKFM1L4tAbN6qhyCEf6aZO7TD8zbLnZuElnBy7CR88xbk
         xwr0ZWZ8QQGd0F9JvafK5b+nMiaw73EU5aKYobyMvEai1I7ktluQEh8ZaR77YzhfR+ZL
         MRRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFPQPE88n11tT21zvyQlAYkqzlmFPPTMvSqGfx7n7XjG1Rth48/U9xSbBAvw844rHTKIObTCS3x@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/mJam/IGMgys8xdZV5LdnFfKSpLrxeilIhrtLV8khbhWjmK6JE
	f4TJ5JDsmEs8DUlC7SaElrkXdJYLVflxZXzBxz5vqsvwDY1g17GzHQFW
X-Gm-Gg: AZFdTZdGRwcgMkdi01uIZYMAqYyC6sncybNS2sWi4MeTaeGGQgtuuy/FJySu4N62J3P
	LoXFuknE0lh1IzyxGV2DNk1jdZo8dDgEdLnNN6eZF7AxNBdzt1usuqIVTcCEDusxZ7HiyJLU3J0
	G6uKiO837ZDUNRJhZ/CGf03aYztqMpPrO/cOlryPIlMbX4s+fwvrgBJA5/t9Fu/TZCg8/rRHWf0
	XZLtB966BslWnyTF/KomL2G45MY7cyjkt29gwFygiMO6N3scTue32Gzdv7YLg9pYpsuUkZXmE2p
	IEKSX4RNOwQcgmlIlatTeyMj3xe/wjHWpC/yDtO6duDgG4AmYmIlOq7383g8ndXqIRNqYzq77X/
	LP/Xn4eGck62xqRyHSXzMrlaBhLeeo02eCyo3B8SZmUblT+4ubF91SjaYJFi7DsiEO1L9CWWr/p
	gDugQxRgi/VKzQHwznRNxakkFgxA0GVTsYAkJ6kEsBCLAw/z2L59T2sw9ufa1LiKPYoxSTw+seq
	2YDLRPnKQRl1s5eM8COMeUMzk75RtLY6XjkEEk1LkIKCDTPjIQR5k/4SsxxNV6hzZlbFHYqkCdl
	qx4wl4AJ6+k6tfH5OLT+78PQLKKxxfH/IxhgP/RGJAVLeq2KnehPPfBnFka9Vzk=
X-Received: by 2002:a05:600c:3f10:b0:4a2:526b:d40f with SMTP id
 5b1f17b1804b1-4bbeb60246fmr56196345e9.0.1796402279980;
        Fri, 04 Dec 2026 08:37:59 -0800 (PST)
Received: from eldamar.lan (c-82-192-247-196.customer.ggaweb.ch.
 [82.192.247.196])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbdff53b41sm190394225e9.0.2026.12.04.08.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:37:59 -0800 (PST)
Sender: Salvatore Bonaccorso <salvatore.bonaccorso@gmail.com>
Received: by eldamar.lan (Postfix, from userid 1000)
	id 6D4C5DC05EC; Fri, 04 Dec 2026 17:37:58 +0100 (CET)
Date: Fri, 4 Dec 2026 17:37:58 +0100
From: Salvatore Bonaccorso <carnil@debian.org>
To: stable <stable@vger.kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Francis Laniel <laniel_francis@npnm.eu>
Subject: Please apply bf57105b00e3 ("drm/nouveau/devinit/gf100-: fix double
 vbios init checks") down to 6.12.y
Message-ID: <axLsZp9QlnabnNm2@eldamar.lan>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Message-ID-Hash: ALLCCOIATRWPYKNHZDOZMPSVNY3MNP7H
X-Message-ID-Hash: ALLCCOIATRWPYKNHZDOZMPSVNY3MNP7H
X-MailFrom: salvatore.bonaccorso@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Karol Herbst <kherbst@redhat.com>, Danilo Krummrich <dakr@redhat.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 1155040@bugs.debian.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/ALLCCOIATRWPYKNHZDOZMPSVNY3MNP7H/>
Archived-At: <https://lore.freedesktop.org/axLsZp9QlnabnNm2@eldamar.lan/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Greg, Sasha,

Francis posted this already some days ago in
https://lore.kernel.org/stable/20261125111925.8651-2-laniel_francis@npnm.eu/
. In Debian we got for 6.12.y a couple of regression reports, said to
be fixed with the bf57105b00e3 ("drm/nouveau/devinit/gf100-: fix
double vbios init checks")  commit.

The problem is that 2139cb633d48 ("drm/nouveau/devinit/gf100-: try to
avoid double-running vbios scripts") got backported to v6.12.118,
v6.18.64, v7.3.5, but bf57105b00e3 ("drm/nouveau/devinit/gf100-: fix
double vbios init checks") is missing.

Can you please queue it as well down to the 6.12.y series please?

Regards,
Salvatore
