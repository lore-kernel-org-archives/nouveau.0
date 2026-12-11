Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B363606A31D
	for <nouveau@archiver.kernel.org>; Fri, 11 Dec 2026 04:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnMt9PgL
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 65DD610ED6C;
	Fri, 11 Dec 2026 04:45:49 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 4BAF040646;
	Fri, 11 Dec 2026 04:45:44 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796964344;
 b=KxbVH7RTkxx8vZYZQAJSofZWc2Y108Woc+0iy/R/fkUA675yyOWDnsisA42aXu/jUAvyc
 lZbnOXaz2BhdyiUhIXClVz6BLwXE77ooOo7LKQuSmktr101SBX1t74YYl/jHnQlYWvZdKLX
 8n+HqdM24ZWlxLOYwc+7ZIQyv4ACW9EUPKjsjcCDmUnZiN5QVLpEBctLPSR1SGknQHz8xP/
 tbsH38PeCodYFHJF47GQcvX63LmngR70L/FLyPP7kwvz1C3nSe1V1M1V6f2LEfBFcx+uewW
 MxN8CvHKODffy9a2iVfc0f2zp4RaHgkTD6oypnJJbelKbByaMHUsDp/Y61QQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796964344; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
 b=c3bHKF5nMR7f0DnwnMJvM4ZttBRtJeYTNoewOTc7mShz8gs1gr4DyyAQpdsgQKlpnHjWA
 8HkjwdOMLxblf1oEOHx0N1yfbd36ZNh1ySGm26BD+iHqSV/21OWyZWADt3OtJgoGjorbAEz
 l8JbCs+OdgO1UD2sbfoxBUOtCyuAFpXrqKk4d9VCQ9Ww6XP7CIe3As3r2z/6ra+ussXUVeb
 CjBF5+CONY+kdI/RO+A/ZyrLEGG7yNbh9aTJcmc940ulj0I+rvO8DZS/gH3OGtLQvK1nQcm
 xEG5Mwu9cIfXhlTd1W9Xifsy/uKnv5qqYT0M+SyHaDiXQ7nebyeQs96gDENQ==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id D808E4034D
	for <nouveau@lists.freedesktop.org>; Fri, 11 Dec 2026 04:45:41 +0000 (UTC)
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com
 [209.85.222.180])
	by gabe.freedesktop.org (Postfix) with ESMTPS id BE6A810E202
	for <nouveau@lists.freedesktop.org>; Fri, 11 Dec 2026 04:45:36 +0000 (UTC)
Received: by mail-qk1-f180.google.com with SMTP id
 af79cd13be357-93f3c616c84so21275685a.1
        for <nouveau@lists.freedesktop.org>;
 Thu, 10 Dec 2026 20:45:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796964336; cv=none;
        d=google.com; s=arc-20260327;
        b=Xs19KAeJLDg528Rc/EwFxOudOdKa0+DTgpX7Iy5t/oLOxJb6W4Jn2XGtb4QKHWphQV
         orsoj4PYUMXiBkVaUWwqElEXP8a9LqHLRC/4ucUFUj2fMklD93po/izLY5gSkwDxZeoG
         /B6yheq9PnKugh/7iwjc99ij2Var6+zlnQOCINmtcORxOvzof1GPtzyZHvjkLsb3y3JI
         05avLDp9w6+eVV2XBzyfn7IcQ7QBHSfmRPuWF0lEKsu210K/mYn7uUD4L28Bi5UTmn77
         VsVvqKu5VzaKaJY4CKlsQwXUk8Z/mpU9ugc2ikJ9P6+8iGez3MAo6sbTgDOaeejyMn74
         u2MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
        fh=wcx+qopqHcgs89y6x0QbfoONTKXmtlPOUNcr99U32co=;
        b=rSMlifJhxwPDBLxTe2oMySbmkfVB/VkZQsrIFeJTCNKPT5viwfSg1kJMOwxkh+Y+xn
         naLWpz75ArYYuR0amGovm3BnDljeBObDrx1RS04OYqLF0k9BAT+1oMkqddYijyZ2enLS
         /2pzDWiVcidfztz2pEF/f9kWcYQVYa3eq5+tysor7Plq2yUpixP9pRqJwaoK9VqOtJtk
         xQGPMgh5R/5q4X1L33OOHys4j4DR3M5H+mGOc9okPORtVBkuLaY59KdiGV0rWm/6cH/v
         r+X27GmYtBM519NUzLdY82McwCsTQA4W6027RR/eOpvVdoJYu2Iu7mgHGimUiSkg5uMg
         3MuQ==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964336; x=1797569136;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
        b=tnMt9PgLN1VM95aPRcg/61RSC354/VL5JL3IybcKn8JDx1QTAT/d1Gi0kczXl19X/f
         lTxFx2iNJTCldw8F+34wRvlgyuDUd9JurfwcafM9qnOvjwuAQ9YhtTiiG4JEbttVFf9E
         MSkQhLQChDcyQmjwHmJiVEY1VLiqyJ6xBb7DmF0G/oWoxYuLHSfud41C2YFEgXYwkVz8
         Lv3xukY3AI62DIt9X+Sh6Z9jwY9kQQDKwBvK/QZPhQdXBcTZ/LOoqpFBA7l3BXA8Z/k7
         /OkS5cjP/GTzJ2hbZ9vgm9AWGydmiYt8GfDc6/XgHFBqw89eY9tYDy+tOt7tOfBfElmE
         bbDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964336; x=1797569136;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
        b=bWwoml9cdMe3Yal2f9d6idCHEWOHDeY+zzVCzEnLRZ44cgGqC57QDMuWntmF/8yr/v
         GN26PwhmypygQ+my7A/TYmzzvWiv8+FHYay2enLagYm4lzPYCp959+V8eUuENB2HrrNJ
         fMNLQUL3hCYcz5nncpls7ZHBUMUPozFwES6IOiPuqpU/3aF3EzwP5iSTeDohwumtRzvu
         TPojvN75d6pIfmR/7p+xtkljn6wSaya2auWPOoIRHZ2PDJcSEOfQIj05+/SzsDT2nB+0
         dZsHufsH1mhEHx4uyKPf6DhlRB95eGATam5/HnbvaGb+YJNUW2dVAu6xfVOR5NoTEFu3
         lFvg==
X-Forwarded-Encrypted: i=1;
 AL+hErEajnkXKulyEEkaXJBxJRJWy5wLuJdMaJsrG2sqRTgwqKzfH7SwYLHwyncgWEHH3cCPzYSwpl91@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8CtZCn/PfCMLIfqzYCUjHJcbz53TP9ycX5PneJJsOCddDGHa40
	YLSRDk4IhcmalVOtPFOZk7UGq08pGAa6tMqh9T1YunVFIWSKmJv2rQlh/26cFXJbl8lzfGn7p4K
	S8QCovRMH1/N3EK4+2/D36j84SF/etN4=
X-Gm-Gg: AZFdTZfu3ZBKNoX22i5wbVb3dzLeuNioYfYdHpb9LDQ696za79YRz94fSeNjibNLDA2
	mnijOkslIsUAtBkBEqWm9Kv7o/XM39sGIiYd8WeVneQCnJmly7NO716H2s/SA+h65j+AR3jlNlL
	1/S1+IkkF82b0djXPK59Jxc5jhsipFzo6LDsTk9SYZyBtolfYYgtW5u5AFxOv51/V4ZfYtJ92eE
	4mv6aNQ0IxOXStC3Ap8TWANu81sb9wh/8XLkZ7hnwTpnu6RGOquhgaGu0jms3ua1/uNSpgovNF8
	o60nvZkL9jncfr+Mb++Vo0kHXoxSdfyxDf6Ew4Cv/Bd3TV8UfwI0ZzjF0FNJ3OcZBITp31o30zn
	dzRWZMllSDc8r/EizX/lJDDXkipee66XjYL6ZNlyQrmL1z5NC0xsJju2JjpUfH5V8FUpY4/wGfl
	fVNqq/YYmxhXrGF/7lh9cyoA==
X-Received: by 2002:a05:620a:2941:b0:949:7920:9d09 with SMTP id
 af79cd13be357-94ae6ce4e07mr205663285a.35.1796964335614; Thu, 10 Dec 2026
 20:45:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261016160700.3831336-1-sashal@kernel.org>
 <20261016160700.3831336-7-sashal@kernel.org>
 <vaif4BJtRCizzGlGyucUTw@nvidia.com>
In-Reply-To: <vaif4BJtRCizzGlGyucUTw@nvidia.com>
From: Dave Airlie <airlied@gmail.com>
Date: Fri, 11 Dec 2026 14:45:22 +1000
X-Gm-Features: Aa3M54qPbfs_gokrQ6DKYEa9gXdnopLHe6erhK9t1w0x9X5JPyDzKLdNQF0m2-A
Message-ID: 
 <CAPM=9tyo+bQ=-2M1CnvDTwutKG3vZiqXypSLUdsVfm4Bg7FwkQ@mail.gmail.com>
Subject: Re: [PATCH v2 6/6] drm/nouveau/tegra: Keep the fuse clock enabled
 while the GPU is powered
To: Mikko Perttunen <mperttunen@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Message-ID-Hash: SI7UPQOPYIGYRCQMSO7KS5YTWS2Y2NAG
X-Message-ID-Hash: SI7UPQOPYIGYRCQMSO7KS5YTWS2Y2NAG
X-MailFrom: airlied@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Thierry Reding <thierry.reding@kernel.org>,
 Danilo Krummrich <dakr@kernel.org>, Sasha Levin <sashal@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>,
 Aaron Kling <webgeek1234@gmail.com>, Diogo Ivo <diogo.ivo@bootlin.com>,
 Svyatoslav Ryhel <clamor95@gmail.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/SI7UPQOPYIGYRCQMSO7KS5YTWS2Y2NAG/>
Archived-At: 
 <https://lore.freedesktop.org/CAPM=9tyo+bQ=-2M1CnvDTwutKG3vZiqXypSLUdsVfm4Bg7FwkQ@mail.gmail.com/>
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

On Thu, 26 Nov 2026 at 17:09, Mikko Perttunen <mperttunen@nvidia.com> wrote=
:
>
> On Saturday, October 17, 2026 1:06=E2=80=AFAM Sasha Levin wrote:
> > Since the GPU on the Jetson TX1 was enabled in commit d1b725476104
> > ("arm64: tegra: p2180: Explicitly enable GPU"), nouveau often fails to
> > bring up the GM20B. Either BOOT_0 reads back garbage ("unknown chipset
> > (5ffefa47)"), or PRI reads of the GPC PLL time out ("MMIO read of
> > 00000000 FAULT at 137000 [ TIMEOUT ]"), or the first register reads in
> > nvkm_device_ctor() stall until an asynchronous SError. How often depend=
s
> > on the board; one board fails on every boot.
> >
> > nouveau powers the GPU up with the fuse clock gated: since commit
> > 24a15252ff04 ("soc/tegra: fuse: Add runtime PM support"), the Tegra fus=
e
> > driver only enables that clock around its own fuse reads. NVIDIA's
> > downstream nvgpu driver enables the fuse clock along with the other GPU
> > clocks whenever the GPU is powered. Do the same: take an optional "fuse=
"
> > clock and keep it enabled from before the GPU rail is turned on until
> > after it is turned off. The clock is optional so that device trees that
> > lack it keep working as before.
> >
> > Tested on eight Jetson TX1 devkits, on mainline and on v6.18. Without
> > this patch, the GPU failed to come up in 27 of 109 boots; with it, in 1=
1
> > of 291, none of them with a garbage BOOT_0. On the board that failed on
> > every boot, 38 of 40 boots now succeed. The remaining failures are
> > mostly a register read that stalls until an SError; wherever the consol=
e
> > shows when, nouveau had already finished probing. Such stalls also occu=
r
> > without this patch and are a separate problem. The Jetson Nano, which
> > shares the Tegra210 GPU node, still works (24 of 24 boots).
> >
> > Fixes: d1b725476104 ("arm64: tegra: p2180: Explicitly enable GPU")
> > Assisted-by: LLM
> > Signed-off-by: Sasha Levin <sashal@kernel.org>

Since the later tegra enablement seems to depend on this, is there a
plan to land it

Acked-by: Dave Airlie <airlied@redhat.com> for the nouveau bit if needed.

Dave.
