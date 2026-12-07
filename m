Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88A2606A31D
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 05:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDczMYW4
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A2B0310EFE6;
	Mon,  7 Dec 2026 05:26:00 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 8567440446;
	Mon, 07 Dec 2026 05:25:55 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796621155;
 b=DLok96redBURmteUgiCM82a7kO10SPtwhSc7Z0rgeJGL6fbOL/DzM4ZSSTRUebR+HtcaW
 6Cx0dUGIg50y2G4YwHz7Dt1qTIeN/Ku731USMi1fDkRsapHxGCIJ+Ntd+vPQ5IuRsmOSMkG
 Luj8J8x9vlVEKEBodMKnmUeJd9aPd0hzqndd1Fja6ilsdty8IiPE6mZ6XigsXCb/Dg2dw83
 k6XrTXJBvXGI9AuhMp58HkoiiScB5nVgaUg57QRED9BQ/+WUZu1mdhwHwHlJ5u05HaJ5awg
 FrPrATiVbKHRTJRAehK/i+hqPhBHYy3/9fVpJDKf1MRleVCPYNxafVCQzpgw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796621155; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=WYynKT06ihKfcIfWiyuLBBhEopvYc/f3zhElMMEp5/0=;
 b=M/qSc1Oyy8bDVXtWemasFasplV2qdE2gy/0qUH2djyA36kZgCILkIGckWrpLaNNO6ZeDG
 rcBl+i7TfWQmmWvl9DIJ7DpbZcTz6zjUczbxk35TxGtP2v3fP5gbEGEohpRy9WFLrOEKHxS
 js4Nse0r0Xis1FzvHCpjJNyL9IrXobTgvy1UIt9iljryxcirV0/F0G4wzQHscmRGbI6K0lc
 27fUpXTtxINM3VTVQ4HIxMdec3tUMdvdTnoexrG3ao4aByW1xafrjEwh5ID+N5lS5CFlRsu
 ZXJ5/1ResPj2wM2PvFZ7Obk7u8COtTH8/Yaytn7Brfnlh7ONQbHbXPGCbaJw==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 42B5740055
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 05:25:52 +0000 (UTC)
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com
 [209.85.219.44])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2F8F110E60E
	for <nouveau@lists.freedesktop.org>; Mon,  7 Dec 2026 05:25:47 +0000 (UTC)
Received: by mail-qv1-f44.google.com with SMTP id
 6a1803df08f44-92123f02faeso36137486d6.1
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 21:25:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796621146; cv=none;
        d=google.com; s=arc-20260327;
        b=WhqwjQsltZ4ldJnC14jGYy0xtFcqu0fnryIkj7ji7QNSMAI21pDqj+n5Pb22Z7uuWB
         Fvtb+9u4DrS+wIoq4mofdteTBWkuwpiqOoUzRhzDej6NkVOKGNCIPRkOWIUyigHbN7pW
         2TAJMXSOBudLwgM7XpmA1fQLwkp0hQ0ZLafAk4m4jLLVBlxYCiPNMUakWzzUZso0gUSG
         d9djyUsYRtxfO+QZrOCg0el2gov587mJV26xQukSz5K/xDlLayDJq7KC0ilthHGK2h9M
         2vu/B4+v8UENuDtx23xqrszI7AH/4Nw1eEstkFB3+Gwgt2/TOEbHAmRYEK6fncfHp6c/
         x81Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WYynKT06ihKfcIfWiyuLBBhEopvYc/f3zhElMMEp5/0=;
        fh=1z5cnKQ/Zg2i9gK7edRbH2yupPr+VNAkRIinL0b+1FM=;
        b=bjX+kT70CfPvNHC6wgp9KUHTvbCz5HRGDthiuUZAXgHV2mGPaxf3CpsgyFT3oj5Ufh
         jG9OH6DHd3DGUKkozIQ9zNTQb2yOUPQ5atJyURsN51y0t/FZHzZYDQTiIIYLiIWxCLJH
         iFQAsjck5JzCv/Y0JA1Y8p8mj70QwwO/J88eJlg7tKvC0t9UQhQL2Q+LPkxZEJM15D8q
         HEaw9Om+QGHZcAbL5/cTNUHWqiQhCXr8sGfNp9TG313i/D+ng4wTcp4cQV/YhVQFWUKt
         hPWfLGvZoSU1/iSEYATRV04Gl0gRJhdqjO0rUj7uL8PHPjXQu4Kn1ShIJDVpqru8fINa
         /alg==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621146; x=1797225946;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WYynKT06ihKfcIfWiyuLBBhEopvYc/f3zhElMMEp5/0=;
        b=NDczMYW48gYtar2MW2pcRo3xOyVU93f6hwpQpTPabfSO+qxy0kJ+ZilXVL6JN+Dysz
         btZEVUAEZ4ADEgn04rukW9eNf6qszM3u9PNyPWzSAKdC0frZCfUjS6fIILfS2nlQsQvb
         PETDNfKjALbVZ2O7yd4FruMIFA/0pJLjzisUjIlAkJFpJRgGJMczJwWQwOaHJrbU9art
         ZisSm0zLSr8EU16pcdXI1/RsT3sIYyugIRWYJu7Gwz/KH/SgdinInCGm13XkJiqwKqQX
         nVepRzEwHRk0BKJrFdOiuaUijRbke1Y2GRm8N+CGIFBs6f1jvilqYQsvhWCXui3cWigQ
         xfCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621146; x=1797225946;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WYynKT06ihKfcIfWiyuLBBhEopvYc/f3zhElMMEp5/0=;
        b=C207/g8pxzFM3Bpu7/BCJiLNTXkctmIIO5gHiWAV1SNCU7mUU6FE8Q+ByNec76McUa
         f/AvRIMYY06EVyap5MNanQdTYBnYWH9U7D5gtjiMlJk5UiXOEEkkM1ApA7q9Vqj48HcX
         YH4v4DHAylQt8bgWVAXkJb1Eii4sx7OlS3BQ9//tNOcS1kNzfjG5DwE1hxlgIpMikkIm
         sOOTkVlDhpTTK/D0CgezkqCZgLO+JnwZqqd8HlmuovYlPytYMddYLV3ettia/lMw2Jzg
         ezqwA5p50m4B0ZOlt77FrHbLmp7Cfi3U0MekvI1sjAOBW5KAMe9k4SL5ZHM7uX0uSJQz
         GnfA==
X-Forwarded-Encrypted: i=1;
 AL+hErGCwOvMa2zS87pqwg0bW8AltAHKrwq0k5WR3gL+J95+/PwcC1UCbIrCQX6U3EHYgBpekSihmj+T@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/47itfzpBRUbS8FuNFCnqlCttvwojRcRyGF+ohLme03ANu1HoS
	K51ZpUsy2j/RR1xIHkiFa7xWuZtgt6CZFJTVQUfh1EpWxY5u6JtzVEgeT9sMV2sDmnZjdluiiK7
	Pjg2ROWhDl0OxkdPHQMN0yLIy69OYwVY=
X-Gm-Gg: AZFdTZfCk2Gh8hR9H4zGSlKohpKFvUCPGXAQ1j72us4TFcozCuYT9smCIq1h/+7b1Vc
	mHa3YNhRDVjQzW5b5G0/hbhFREGy6kMXbvmqhmf2Q1Cw8zIO3HZ8Qgcl79XHIPaC2D4GHMEQnKz
	jkpyUPGHnAdkFyu1E9IOMR0yKCYKaotd8Au2Msdk62dzrimRSyB6XdbRFmOJLjQvWE3ql4qkXxL
	nAt0tefuv2OZrdSqbWBNFrLBIDQtjvIFRxpmsP1MAC9X1Yq3kborcaGp1bR0Aic5cBa1NNC38Zx
	UdpTDt02iVbhOBDTNIMh5gSEn3NUkqXWc06hi2kTS2lElGHRaRrFXlu2t1PTEAkUCmDCnegQwYn
	pVFu6EI/tPXWAToXV2oP362rjKX5CRUWqLoOlyVjH3E6DslRg5ZBMx/CYYZCmqKQHW3UYQmFeBl
	iswq4DDz1CVglUR9UTsQIVCw==
X-Received: by 2002:a05:620a:2610:b0:949:71fa:5b0f with SMTP id
 af79cd13be357-94a82f1d96fmr1336082685a.61.1796621145889; Sun, 06 Dec 2026
 21:25:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
In-Reply-To: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
From: Dave Airlie <airlied@gmail.com>
Date: Mon, 7 Dec 2026 15:25:33 +1000
X-Gm-Features: Aa3M54r6snorlJU-2Km7Hn93b0ZxWeFnQlJ9ROUB3LsK_XsDSYehHrZmWBUAqUA
Message-ID: 
 <CAPM=9tyN6OmP5j=bG+Jev=0oBMxzWv3TV0cRK8KozdPvKcxeYw@mail.gmail.com>
Subject: Re: [PATCH 00/19] drm/nouveau: Enable the GV11B GPU on Tegra194
To: Mikko Perttunen <mperttunen@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Message-ID-Hash: BRGWONVWYGL323CQ4KE3M6UWVVNKNJLY
X-Message-ID-Hash: BRGWONVWYGL323CQ4KE3M6UWVVNKNJLY
X-MailFrom: airlied@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thierry Reding <thierry.reding@kernel.org>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, linux-tegra@vger.kernel.org,
 Thierry Reding <treding@nvidia.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/BRGWONVWYGL323CQ4KE3M6UWVVNKNJLY/>
Archived-At: 
 <https://lore.freedesktop.org/CAPM=9tyN6OmP5j=bG+Jev=0oBMxzWv3TV0cRK8KozdPvKcxeYw@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 15:26, Mikko Perttunen <mperttunen@nvidia.com> wrote:
> This series adds support for the GV11B GPU on the Tegra194 SoC.
>
> - Patches 1-2 fix GV100 fault decoding.
> - Patches 3-5 address programming of non-VRAM aperture IDs.
> - Patches 6-10 update CPU coherency setup and allow use of coherent
>   memory for USERD.
> - Patches 11-13 are related to GV11B having no CPU-visible BAR2.
> - Patch 14 adds the GV11B chipset and MMU configuration and lets the
>   Tegra suspend and resume callbacks skip devfreq on GV11B.
> - Patches 15-17 boot the ACR loader and PMU firmware, and have the
>   FECS/GPCCS/GR setup.
> - Patches 18-19 complete the Tegra platform configuration for GV11B.

I started reviewing this, I've pushed 2, 3,4,5 and 9 to drm-misc-next.
I already had 9 in a local tree for spark,

I think 1 just needs some fixes from Sashiko for turing if needed?

I'll try and get to the rest tomorrow, I've done some of this stuff
for Spark as well, so I'm trying to see where it overlaps.

Dave.
