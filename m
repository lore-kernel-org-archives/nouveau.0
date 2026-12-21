Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FED606A31A
	for <nouveau@archiver.kernel.org>; Mon, 21 Dec 2026 12:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmHbsXC1
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0099110F5D1;
	Mon, 21 Dec 2026 12:16:57 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id D8FFE4067F;
	Mon, 21 Dec 2026 12:16:51 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797855411;
 b=V2syrgENx8bYxa0jgpVHGcXmhmreZmBOoG6kdyiwq9BlyMRLuHtmYf03DxbR/MhsVveLn
 QKVglDVu3ryfrq5glRm3ealZoJ6ZChb02pBhGJlxAa2GZRdpc/Xd7vZwiy4Syt3b3tl2X2N
 JfmrvhnXyGApU9374/aa8z2K/+6WGItxHwbaiVajKk4kF23SGUfgQiTk1yNkrgEleuftKYp
 tUqMPOafHFXuuwCVp/g7BTbwaY4ZmQZ4XFfBiBfnaVZLQxIraS1bxtZNcCooWcTNg8gm6bh
 eNO3+cdwpRrHZWIzb03Wug6y8PjXMfxue2UJfLteS6kdNdpIhOlb+Oq7Q3rw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797855411; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=6w005wNrywXjxFeJNkVEpIqMQR1bw2qhsMSWqUDSIEg=;
 b=G6svuyNaRcTvaNgTMudz8tSYS4cyOujuN1jPvLZ6ntxFDdMOIIOv6RUCJoJT562iO1uC3
 k8yd2ra6hx4WqLUcPaK14qufio5mLI/ib3rLIW1np8I6BrNJ0sdbncy1ddZ7Wr6GiyADKdJ
 4QLFLNOv+kTjRR/HXbtFmPJys9O4vTl+0sWK8H1oAyXPy77kFn4pZe2UmttpQ93tihrVhRK
 mrFGWCwJmgZ9mSuRASJbGawUQr2TyJmAaYF8V13DK+qi4+mc4E85OSur0+hyIsPtIIvMAyd
 ax/My76no/4IvR+YL2zcuqdQ3sgx1g259QjFvAkrzuX9wbk0c/FWu1W98/jg==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 0273840348
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 12:16:48 +0000 (UTC)
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com
 [209.85.208.54])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E3C3910E461
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 12:16:42 +0000 (UTC)
Received: by mail-ed1-f54.google.com with SMTP id
 4fb4d7f45d1cf-6c7f70dd51aso6086149a12.3
        for <nouveau@lists.freedesktop.org>;
 Mon, 21 Dec 2026 04:16:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797855401; cv=none;
        d=google.com; s=arc-20260327;
        b=Ffrh3gnkqtWl5Ou0d+eJ/MYJlpSSIGmWwSzswBiSgPEky8Rqy3bbmGyRLK0Emb8sA2
         r2Q9+jcu+wUVIKQ+8zDA2usuXBQAjY/hRu3pCBlXlcFq2xS+/Yx8FlZno1I3AKGnPMAE
         MjB6OJB+Etg6xHXSp1QMjpdQgLfMJcqRLlH1XRLnC4PB5mTU3Npfjrx3QkjWZgX71tIf
         ZqYngGcXGHmhtPQe0vkV0XOVIsPcW3BTmR7CarpTJY4SqdsOCC++TblZn3NtDg8+Epq0
         UF77RhBhlcPdAyX5m73vzWx1zVWj+nimGxDgEyeTCiTxVYdnc+v8gEm0dsummb3cP2Mi
         o/8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6w005wNrywXjxFeJNkVEpIqMQR1bw2qhsMSWqUDSIEg=;
        fh=Wa87u1N5/1YcfqfzcQyQW0E/qfOpgsPL48sy4RHrT44=;
        b=F2wb9msKCF1WpITVMa4q2Ip2ajYbt5y44ITDEzJdhMnJfPM2TACgrzKtWZxqFa9uwi
         OX+d9M6uXq2spKz7fq04WS+RVLzcLWaLdzHx0o5OmDbVjW9DP9kYkZDzNkuS9cmC3zK5
         +lDF3OilrfD8YjNooGgLPk5I/WCA7+hoinl+wFlG6qJF6VWXpJxtCRhjiHMElFY+M+gT
         4KGKM4lsC+0hY6WLWQAZwcUWkfGr8mo7M8V/y1yVV6TwU+ZespovWl0Dbt4pIGVIf72s
         p114YHM2S64m82csA+0fExvo0LXTsKw48GE3x8nMjgss4zorNNOqdMBZnMkNReoryLus
         Yt3g==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855401; x=1798460201;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6w005wNrywXjxFeJNkVEpIqMQR1bw2qhsMSWqUDSIEg=;
        b=zmHbsXC1oTxnjP+WkRyw2ET3mU08rHZjRy6ZtkgEGZcJMit3JIxxVxXQoikWumBCcz
         QkEcRB1tGGrBGAeR8gxifiepHv6qGsGeNo21bJpM3gDDga9kOqqyOVeoNZr71GK2800k
         8i7pRY/yyEO8QKbs+4nv2EbrTvbbiy1jk9dI38rnpJwFvghPd1plMd6W9wU+vGVei5TY
         qQeeFueCJhPp3/x7iHARHkehaV7CRvUe9MIDFyCTJJLjfV0CFu03jc1WmU3YqammfXtl
         Hjv+NXvyYvrUGOb0aCrt7g1Y8XJVCDUkrFeWhq/6JubXOrlCICanKHrHAP/QRQ0Rp9Zs
         5N9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855401; x=1798460201;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6w005wNrywXjxFeJNkVEpIqMQR1bw2qhsMSWqUDSIEg=;
        b=dd1IMaZFERPDh2bTaWONsjbrwKuvkpI6zPfg1KMtZAok3dF23zogDApiRUxZVfuv1t
         og9hvG9j18Wzcny+Tl8gr+fQcvScSsdM0Skb1zAFPCMUzY5saqQ8O4caym3BdF8d/r95
         QnPNKsnmz9b6cqU0+bIo+DINb36QhbAQvqbVSZppYLCIY8YKl6jMRP04YAel6e+6rnsG
         ceW0Ya9uQgI+00ykWXlTaWHGMns70SCy8e4m/6tvPXt2E9LCPrz1mX2QFJO520Q276np
         kgwpFU/c1pfT1pxOtbGKFJUgehnDL79gegoRT5401VRuB0OONP2Hl/aM1LBVbe74iZ+L
         eO5A==
X-Forwarded-Encrypted: i=1;
 AL+hErHrmDboSPUvUM44q/giGzVBaEhTNrZ/6vh/1+GSto4uz/DT78NxcEznv9dMNlhdCbR5Xp80L+XL@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEnhrghXwcs0I+R9s/1i0OUFwEZRxYESWwKzgoQFwugqJRlY1Lw
	cBxYB0Z/wv2rqaXt4XtCzLY3FACHEqHyNA2B6nO5VqvMOYbI0suxEt51mIiU0HLUsR/kt3wyYuf
	mFsFd3ogiECfbGbEBY01HNn+KFtY5bw==
X-Gm-Gg: AZFdTZf1UMjzGoWg1SgfvEVJlApAY21hWPuD4vVD9UYThVjcyzDwtvXK3Yr/YMDYjd3
	VoUY8QyrjydFht/prD9ITvyQq4LWIR/Fm6tSKYKk4vnmTSm6rkP4QCBc5ps546q7Rk5X8e0srub
	SEu6Pt1mnPDtzK4gXfizC1sjmcVT8Wcwg6+ErF+PZKZHyc6dIYCsmT9M4FDR80bD3fuub+vD9dD
	Spcay3Za1tGBEPOArkfZG/GQLci1FpXFIOG9NmpJ1TtiLue1Zv1uW93QwNLcVY8jSPwPKFps+pD
	SoMtom7wmDVoIgAvBr2UzfqEj1/JMEXfwvn7k4ZHx1U5CLg00pDUs2ozMBYTPVbUD+IIB0xNwFm
	BtQEkxc457S1BfurRBodZ6uFu6AChEKCXm6pWwmLxNPDSVnVBomdT3OI2CUkXyTE7AvuS6kQGcE
	vUbZKY6fBDG1S4Jg6lpEs=
X-Received: by 2002:a17:907:3f28:b0:c56:7578:fc8 with SMTP id
 a640c23a62f3a-c599c656a5dmr424749166b.19.1797855400878; Mon, 21 Dec 2026
 04:16:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209024615.80090-1-phomes@gmail.com>
 <sashiko-outbox-259136@kernel.org>
In-Reply-To: <sashiko-outbox-259136@kernel.org>
From: "Thomas H.P. Andersen" <phomes@gmail.com>
Date: Mon, 21 Dec 2026 13:16:29 +0100
X-Gm-Features: Aa3M54pQoRmdd7T3pWRl5faAn4rNlEQBEAfCqQ-2By3gYvAwvYlkrEgFNp2e9no
Message-ID: 
 <CAJ+BJszqWuVM9swtGJUKoaVfWrK-4=92XuXR07MKkRiRuoj87A@mail.gmail.com>
Subject: Re: [PATCH] drm/nouveau/kms/nv50-: don't truncate the cursor offset
 to 32 bits
To: Lyude Paul <lyude.paul@maintainer.cc>, Dave Airlie <airlied@redhat.com>,
	"Thomas H.P. Andersen" <phomes@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Message-ID-Hash: IO6KQMD4NHBRVYV75G3NBNOIE2DV4KMC
X-Message-ID-Hash: IO6KQMD4NHBRVYV75G3NBNOIE2DV4KMC
X-MailFrom: phomes@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/IO6KQMD4NHBRVYV75G3NBNOIE2DV4KMC/>
Archived-At: 
 <https://lore.freedesktop.org/CAJ+BJszqWuVM9swtGJUKoaVfWrK-4=92XuXR07MKkRiRuoj87A@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 5:06=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/nouveau: missing Fixes trailer for curs507a_prepare() bug
>   fix
> --
>
> commit 2dfbfaef49dbd454909ecb7ae64d7446c1c6b976
> Author: Thomas H.P. Andersen <phomes@gmail.com>
>
> > drm/nouveau/kms/nv50-: don't truncate the cursor offset to 32 bits
> >
> > curs507a_prepare() stores the cursor surface offset in a u32. When the
> > cursor buffer is placed above 4 GiB in VRAM the cursor is scanned out
> > from the wrong address, and shows a 256x256 square of whatever other
> > buffer is there.
> >
> > This happens in games that fill up VRAM.
> >
> > Use a u64, like the rest of the offset handling.
> >
> > Signed-off-by: Thomas H.P. Andersen <phomes@gmail.com>
>
> [Severity: Low]
> This fixes a 32-bit truncation introduced when nv50_curs_prepare()
> (later split into curs507a_prepare()) stored the cursor offset in a
> local u32.  Should this include:
>
>   Fixes: e6db95799b1b ("drm/nouveau/kms/nv50: skip core channel cursor up=
date on position-only changes")

yes that is correct:

Fixes: e6db95799b1b ("drm/nouveau/kms/nv50: skip core channel cursor
update on position-only changes")
Cc: stable@vger.kernel.org

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209024615.80=
090-1-phomes@gmail.com?part=3D1
