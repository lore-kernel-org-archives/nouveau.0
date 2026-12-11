Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BC0606A31D
	for <nouveau@archiver.kernel.org>; Fri, 11 Dec 2026 05:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDdpoJ8K
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id EF96711216D;
	Fri, 11 Dec 2026 05:17:01 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id D45AF40646;
	Fri, 11 Dec 2026 05:16:56 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796966216;
 b=Cc6c799Cdl01FvyYNCkS3KG6O+k7K9Q1644uR3nNX7lKAy8KYuWx5mOpqS2nFd9nKqkhu
 M7u88vHfGBx1Gi3k9chufkH7TKAKbC2RdnJwMn9KwlzKgneiuwRlqN5gHSkM0zVdKm00mek
 o1APBZ7vWBuJlCw4Qkb9IAoT/f1SY4rwmJ/tjek1EJZGRAi6uJhbTSaaUhThtHrkCNCznbJ
 HJWWgWj9ATRt+Yfm58b0vTq7mQseSCEhEI13EdAO3+KPLWG60UWMvkZ/xk0fEfw5cKCF7iS
 cP/N/Ilg5B6Y0owCXV9U8ofvoLh4HQ/2x84eMedbXM0WhSz6h0jI3STYbLPQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796966216; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=vCzqJu4L82Jiia+2h+vZfVRIWmPL5F1PqHS54HtGY4E=;
 b=OZBINPcPhhjwXsMbYP/eAF/H+k/GBBFfNOzY94zF5auAg7QPjlUy76THxx2ptEnHT9VTX
 CyMP9LWgR3KLmeWBhlYFzhKlLsCpW5Sh4L8Th0mYvQN922b6WzJxJIEdZ2+6Io5nk0tg/jP
 QqjBtGK8N4FzredFiFLQ1kIWET71g1PAhykMt1dbAB6WuHgAWgYYETBtSJ1Ym/G/oNu8Pha
 9EJD+GIlTyVnmyeaOQuNUjx/5yU1lvKNvNWJg6KpSzTC4G83JfIEmDXJtDkhyyl9rUcV4r5
 gwyTYs33EyqzoqYGMJZ/l/oV6nip3MGn4cW1wHbI1HFy3YiMjE+FCf0cWqeQ==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 7480F4034D
	for <nouveau@lists.freedesktop.org>; Fri, 11 Dec 2026 05:16:54 +0000 (UTC)
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com
 [209.85.222.180])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 6062210E060
	for <nouveau@lists.freedesktop.org>; Fri, 11 Dec 2026 05:16:49 +0000 (UTC)
Received: by mail-qk1-f180.google.com with SMTP id
 af79cd13be357-949664ee41cso57798185a.3
        for <nouveau@lists.freedesktop.org>;
 Thu, 10 Dec 2026 21:16:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796966208; cv=none;
        d=google.com; s=arc-20260327;
        b=nCDqT+ngXUiMmm2Vq4btYe8WcY3EGAbvN1CBIHNslLiKnwilns8xnRgXl0UE/SsP2Q
         Hv/aTs27nrlBDCgxqV5edYJ52YhMFzkCWUaUoluJP7I6SwN4w+ruwL+cAD64paAfBG7P
         bgxIFLch/evIvnmLO/PCUdBLOKktqPjRAPNL2Eh91PtyP5ZcZFUKIpULjS4MZR5rYR06
         /G7LPTbwmsukjBm41j/4ZiH6cdYVp2OgyO108y9eJXcX4uOQcd5aADxyZGZr/NrdZg4s
         k47ia9XoZj6tsGYDUkwjfmJPaZcglEDHbvpVkfjzLHtoLr4dNpi0XhrsKld0L2V+ljPP
         qAgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vCzqJu4L82Jiia+2h+vZfVRIWmPL5F1PqHS54HtGY4E=;
        fh=DdJUP+CAwwKK2QvPjLCPl07h0irZKqCLDQ+MwB99xfs=;
        b=Gq74HAW+cUR5vKWGGyTCNEuzFPX8cSipXiNnWGRbjGdoD0XjjutRg5GMfO8DLjkL4d
         q43C+T89RxWsqtEpDDOrNSgs66lDYYb7OymIR0TKF8ghOk0TdBPWBqbpFznUHHPOCQ4F
         MXA3AKeNKkrqxmrJmmhVq6uPwB3W7vJQ040YJB1RQrDIT190fNODcm2gY5mLQl3Cowro
         YCntOgvGOOlike8Nrj9va069UxzsLuws1LwyOtptLwMyqu+9mhIPyUGOlamhPzEc81AE
         hjkgduDEy/04wQ3+NoI5qZD5/D5AE/dPDOUmZLL4JwV4uc6PCLfB27cp9XSGykWJO3g4
         R39g==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796966208; x=1797571008;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vCzqJu4L82Jiia+2h+vZfVRIWmPL5F1PqHS54HtGY4E=;
        b=EDdpoJ8KdNXdnhlFwzX9IHX3jjx4mLKJeKj1dF+LehenbA8uBr8ag7BctpIRFvHaoz
         i5x9J0EhWfaneGrOkhlWVIEjl8Au3/F99AhmkI4R+pQlz/mkIW437Gb1NAuro7iSpT7C
         /u/EkIGfZZgebkxJXZxfaUtLC/9rX/wwyBpR8jlRXi5oqkgBWj8BfGMTPoFBYPcOdae3
         Z6szxOMPNMLCx0nJ6pF+vplVpUpuMz2x5/nYAqFd1Ugg+lE4HpgeUbkSP81AWqzYLIkS
         j2Y1XI9JKQSrZybfcyhqfL40WLfwWMA6vSRzjp5Z7VaLvGyBgFyl7+me0VYfp78M1HV8
         0AIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966208; x=1797571008;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vCzqJu4L82Jiia+2h+vZfVRIWmPL5F1PqHS54HtGY4E=;
        b=p2ZL2UduJWGQ11f0c+LE3lKtOSd6EMzSdPLGrOkHFVjiKkO+6uRazMwqf3ew8s9T8U
         Pz7Ql2AC1DANv0nBYzi4HHG7snmVSljIpBeEQkUZmIVIqET3wM3BsbR4FkUHfGZP+m0B
         nvUXtYuL9vKvkgSBuNNIEZjGEH4HqwgyTFjD49XW15WijauG/bXYLzZSp2Lr9JeP3Re0
         oDKodcEcJZXPv9EICLSC62K2EFWYe0b/VmN+I44/Jg13REU1W2bi8hwG7VI3d7lUrz/M
         QeUAFEzUgryNLGiRtwAaGf0fudfvsJLwt96jmXdWSs+lBUEvGo6z11BVSiWi9ahw+DLS
         M7ZA==
X-Forwarded-Encrypted: i=1;
 AL+hErF5Upoc/udFMfZ2qxbI40KGv843P3a8rwcjIHK/cxcOJcLQIfRQcKarY6MXck5oMagbphDHvEAs@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+tJf8pbFuMUgHVpfkD/9tveggeXlgmxhh+TZtKCqvrqWIH8PE6
	YBUMOzq+YBj9pHsb03YoUC/LQZL+gGtdrSy106yFSrAR/nkePxELt7W6Fx90Gih2tI3Ia2Zh62s
	iwkJUTvBA/jn4nQQmcZhVZQNWhdYQtQA=
X-Gm-Gg: AZFdTZc5dgu4SKNG3bblGz4mOVlJpRsZtWhxwJq7LN2tNIcHAUxObFWJ7EN7wyCltX8
	xUUqUvLXNB6HqSL5Bb7xCXNv897YkRddQiXZMaAtrofYvntOSzuD4VwzgSxIdMSNz9X3u5/iRrb
	TipA0DJq77A1VcNTb01y1W1WfeCjrCGDbrQUJe5Ojaq8HQ9j7ffoiak3tvNhQ7BjLEMcQ95xOoW
	xn3wnbnxni5GaI9BuaLpea+lqQJuFcRfnMjVBKSThSoYrC3lcJuh4SOU6N9xk6TaOM/oVpV05Ff
	3e+PecT9lIVvnwab4GQhyiNLehKTZSLrDjLSUn6mT4eiVr5lD9Gt8va0PejL528zVSfzkyrKcRv
	28g7HpxyvJ2/XDgmzCBAhhTmJaMstcRjTq4S4RlPOsIsuVvtmebSIVQYLNnSt41XVgOBk/WfxCm
	gpo/QGtkO3n1Uwt/NJLSuRvg==
X-Received: by 2002:a05:620a:6cc2:b0:93c:7040:bf7b with SMTP id
 af79cd13be357-94ae6aa8021mr205680185a.9.1796966208329; Thu, 10 Dec 2026
 21:16:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
 <CAPM=9tyN6OmP5j=bG+Jev=0oBMxzWv3TV0cRK8KozdPvKcxeYw@mail.gmail.com>
 <pId5Ep6SRVyZFHputFkh0g@nvidia.com>
In-Reply-To: <pId5Ep6SRVyZFHputFkh0g@nvidia.com>
From: Dave Airlie <airlied@gmail.com>
Date: Fri, 11 Dec 2026 15:16:35 +1000
X-Gm-Features: Aa3M54pTjYqXPLqXo-1n_84Bmh3Padf4l7iw5u6w96TRVZK-XWPhRGtU2xodZtA
Message-ID: 
 <CAPM=9twf95G-OdLutU78nfJNd7y=z4MM1toGXHzNWaK_UEPjXA@mail.gmail.com>
Subject: Re: [PATCH 00/19] drm/nouveau: Enable the GV11B GPU on Tegra194
To: Mikko Perttunen <mperttunen@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Message-ID-Hash: 5CVYXFVNZEEOVML6XPNYAA5LJU34ZIXA
X-Message-ID-Hash: 5CVYXFVNZEEOVML6XPNYAA5LJU34ZIXA
X-MailFrom: airlied@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: linux-tegra@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thierry Reding <thierry.reding@kernel.org>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, Thierry Reding <treding@nvidia.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/5CVYXFVNZEEOVML6XPNYAA5LJU34ZIXA/>
Archived-At: 
 <https://lore.freedesktop.org/CAPM=9twf95G-OdLutU78nfJNd7y=z4MM1toGXHzNWaK_UEPjXA@mail.gmail.com/>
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

On Mon, 7 Dec 2026 at 18:31, Mikko Perttunen <mperttunen@nvidia.com> wrote:
>
> On Monday, December 7, 2026 2:25=E2=80=AFPM Dave Airlie wrote:
> > On Wed, 2 Dec 2026 at 15:26, Mikko Perttunen <mperttunen@nvidia.com> wr=
ote:
> > > This series adds support for the GV11B GPU on the Tegra194 SoC.
> > >
> > > - Patches 1-2 fix GV100 fault decoding.
> > > - Patches 3-5 address programming of non-VRAM aperture IDs.
> > > - Patches 6-10 update CPU coherency setup and allow use of coherent
> > >   memory for USERD.
> > > - Patches 11-13 are related to GV11B having no CPU-visible BAR2.
> > > - Patch 14 adds the GV11B chipset and MMU configuration and lets the
> > >   Tegra suspend and resume callbacks skip devfreq on GV11B.
> > > - Patches 15-17 boot the ACR loader and PMU firmware, and have the
> > >   FECS/GPCCS/GR setup.
> > > - Patches 18-19 complete the Tegra platform configuration for GV11B.
> >
> > I started reviewing this, I've pushed 2, 3,4,5 and 9 to drm-misc-next.
> > I already had 9 in a local tree for spark,
> >
> > I think 1 just needs some fixes from Sashiko for turing if needed?
>
> I don't expect it to break anything for Turing -- looking at official
> headers the engine IDs don't have the high bit set unlike what Sashiko
> suggests.
>
> OTOH, it's also not really for this series. I'm planning to send other
> fixes later so I can add the missing Turing path changes to the patch
> and respin later.
>
> The same applies to the other Sashiko findings; they shouldn't break any
> existing platform and I think they are better addressed with separate
> fix patches rather than changing the patches in this series.

Okay I've pushed every patch in this series to the 7.6 -next queue
except the last one and the precursor from Sascha,

If we can work out the plan to land that, then we can push the enable
one, if you feel we can push the enable one with the clock fix, I'm
also okay to do it.

Dave.
