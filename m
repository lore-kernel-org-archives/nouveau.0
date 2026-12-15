Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F106606A31D
	for <nouveau@archiver.kernel.org>; Tue, 15 Dec 2026 09:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EyOm0z4O
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id EE00B10FD2F;
	Tue, 15 Dec 2026 09:56:35 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id ED2F74067F;
	Tue, 15 Dec 2026 09:56:30 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797328590;
 b=P/j3DpcY9qD4NJr8ACakD3zhoHX8LOccbf82qThVqZ2tySO1L8jl7oJDkS3l77DSbo5xh
 2Uu57+aH61w3XE5lEMjjUVPbRrnJ8RYLCMCUIFwdY3FV5aFyd930Hf8uUl4ENf5Q0Obm2aZ
 VnU+ImH+ZmHJUUSboG9rDGI8Y+9PqNX2TcVlUe+6jBZ1DpH3r3J2/mpiDoOOvW/tLrEPLdN
 Qv6YmeMbngh4AAsgoG7HF23Bjh8AYSdimcqGes8mxRmfmgAfus2kON1Sq+7fpb5rZ1H21hS
 P4A0O8K4dRMBCSIQO1oNPC0BGAcc1WvajhYXvT02ZbOlXaQt19oMNH0y6nfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797328590; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=cZtLRe86eY/AO55U+HUMNP/0wRxUkPhh8UL+SePyv/0=;
 b=RZntFggLXo/gBn3QYhZYHkXGFdLimRE8adBTw8hkbWZHe9e/tgA4WU5WMcSTdrGakqz6j
 U2FozinoRsugMlWdGmYkGzbbealVbOg2UkH57Nad/0WZ3pvNYgF8+PMT3Q8zNqsLyVnGoYW
 uG+q7dI53lCTFH/K9psot6nH3hvr+pTnl8ISN1FjsSLR74XoO/V1k3j9C4zBdD/ge5lcmQe
 peoeSzBXzK2IU4gC9fftlEBaaGcmMbGY0X7Yww5UnqUy+gJgBn8zPNuGt23SftRmRF2oATK
 bdvkpYpEwxneBYwILzLLfomj6v5Y6UTR9AhFX9iwkrwYqOWlnpgm077HTf0g==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=baylibre.com;
 arc=none;
 dmarc=pass header.from=baylibre.com policy.dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=baylibre.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=baylibre.com
 policy.dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 5672C40192
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 09:56:27 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3E5B510FD1F
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 09:56:22 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso433726f8f.3
        for <nouveau@lists.freedesktop.org>;
 Tue, 15 Dec 2026 01:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797328580; x=1797933380;
 darn=lists.freedesktop.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cZtLRe86eY/AO55U+HUMNP/0wRxUkPhh8UL+SePyv/0=;
        b=EyOm0z4OCWDm+w3QJn5RVHGIgXtYqH5dbUm9iZaq47yMvVnUjxjlE6P5pRDitM8CyG
         zzkN0C78s04F2FnI06NrxhdD4WK8PcQSHn9sGE7rJ1Yj8aeg27BGa/0fD+UgUlrxgK+W
         TXS2IZxhoDs1QRZrV1VKoR3b7WvNK2wXUgyGFEt6JVjEi+CCJh5c7noJ6+6QUA+UCeKo
         kjUZWC+B5l9y0UVP8BR8K5867MswbmjKa/lx+6GQnCQkn6bpw65NyB4Qjo2akHz5Wn4g
         jrp+cFyQAols2Zhb2RZKofMIRBc0X2o7YtFq4yV/28Or7sKKRagenrka6UuTkMfujuro
         urbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328580; x=1797933380;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZtLRe86eY/AO55U+HUMNP/0wRxUkPhh8UL+SePyv/0=;
        b=gbaWqIwcddgIr+VwVnAAlXjzj37SSjL3NNKyIYZhfIVad/X/Lulhk8NdG53eAPGnYE
         JjFEv5k4F5pC8Pa/vRym6UyKdJviOaGwR0z1US+2BXpYTnoXoWs+rTDkCd3HTa5WDptv
         2pb/a9uRq5m7lb8QDG0k5TbVCrTerT17oVasqDaMfMF+d2mktuJX5IxhJ/9g/ZeMx3Ms
         vuwp6lWrhw5hnZrfPVkXWG38+EGlJeLwaKDjhSPN7C4f3PJ0NGuIAAVxA6CHssFp5F2Q
         m3L+z0+crpcY/3QtRiAbCPC0pYshNkuiwH3SVM0dOmyxMbluJY/XPpZL+fOxZGHoUBuc
         pL7g==
X-Forwarded-Encrypted: i=1;
 AL+hErFQDbjpKRewvxILhpkGPeRqCHdwbMRZF8a7nPOrTBC5Iz5JnhZUnFDaTvA6sf1Ym/8fHaVyz4hH@lists.freedesktop.org
X-Gm-Message-State: APuU4Z81ENEwdnpu96inaWIseshiGa6gtjybnRKW0wwrK9kszPXNv+vL
	M/qNb9U6qRgP0EifxYfnBZY+VE8RJduz/QCh4gJn4zvKtG+p1og5iYyIY0vsGja46Q8=
X-Gm-Gg: AZFdTZe6mtevcItdopKLeyJyLdDhtvEDpLB4hquB7ABTjQLbClqAI8po/VkK4X7eBOz
	/3d0agNdPQt/ee4n0wdOvSEm6P3j+7BFwE0FZQbEpLV9qqsLpGZeVmhVnxXB7JTk2J22bizCsnX
	I8RsOMklCXjqu3IGM3WbuLwiQ68tn0VOW1zpdwZOLmnEf+P/BLIGPRRv3a+/WpeF2FS3bAALJU2
	AO0H6+4cbOFrLEphIGDu3Ca5kj6Co0r2VProyyd7IZ9MpkicdeLHaGBqZ0N+vM2qlu6++uRbaKF
	uj0kCSRAB4xNLhc7m6pGWk71RsnAM5H3DWxNzKKDuCRV9ia7+igb9YKftgTrueInlLDj6X7Pgfq
	/YNQiTl+N0omcO70lrfE6NYd32jnjdcK1uEUbz7cp4m9JqH8DzVYC6bj/WMoi2zbEuzYLLlzFfZ
	coXazZZe+2fBTfQtPc/imeMwYx6C4bHasLPmCgFWIid0nHFPkESw1APhEZakBhiQo8e9V/JqPFV
	PK2+YH189Z+nYwLwaFfr0V+NKF3OCiNxuSc3uyJgKFyyMPhPa9iYUwffFRN2fIG+YnD0rqUPtZM
	4MbSGl/ut9aLHqGv4V1g2RAbiilF6tRzMz+oRrPRNDiHqlNNQVLiGs5/IS1c4EnBqVTGLjPeN38
	g+xom6DXgIUD6s2fPtY+jE7ecd0MholtrpYweTg==
X-Received: by 2002:a05:600c:4e08:b0:4bc:2d18:a4a with SMTP id
 5b1f17b1804b1-4bc368921aamr162845455e9.18.1797328580188;
        Tue, 15 Dec 2026 01:56:20 -0800 (PST)
Received: from localhost
 (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de.
 [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897ce769sm91013855e9.15.2026.12.15.01.56.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:56:19 -0800 (PST)
Date: Tue, 15 Dec 2026 10:56:17 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Subject: Re: [PATCH v1 0/9] drm: Improvements around device-id arrays
Message-ID: <ayEMMoFKaPA4fFuW@monoceros>
References: <cover.1795002467.git.ukleinek@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="6wmesjc76ke5t6xp"
Content-Disposition: inline
In-Reply-To: <cover.1795002467.git.ukleinek@kernel.org>
Message-ID-Hash: XLUVXTNTK7JSSMA3UHV6RMZT3FHIR6NI
X-Message-ID-Hash: XLUVXTNTK7JSSMA3UHV6RMZT3FHIR6NI
X-MailFrom: ukleinek@baylibre.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Alex Deucher <alexander.deucher@amd.com>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
 Lijo Lazar <lijo.lazar@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 "Mario Limonciello (AMD)" <superm1@kernel.org>,
 "Yo-Jung Leo Lin (AMD)" <Leo.Lin@amd.com>, Hugo Sales <hugo@hsal.es>,
 Wentao Liang <vulab@iscas.ac.cn>, Zhigang Luo <Zhigang.Luo@amd.com>,
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Marcus Folkesson <marcus.folkesson@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, David Lechner <david@lechnology.com>,
 Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>,
 Alex Lanzano <lanzano.alex@gmail.com>, LiangCheng Wang <zaq14760@gmail.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Dave Airlie <airlied@redhat.com>, Jani Nikula <jani.nikula@intel.com>,
 Kees Cook <kees+treewide@kernel.org>, Michael Walle <mwalle@kernel.org>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Linus Walleij <linusw@kernel.org>, Jagan Teki <jagan@amarulasolutions.com>,
 Iker Pedrosa <ikerpedrosam@gmail.com>, Danilo Krummrich <dakr@kernel.org>,
 nouveau@lists.freedesktop.org,
 =?utf-8?B?TWHDrXJh?= Canal <mcanal@igalia.com>,
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
 Jocelyn Falempe <jfalempe@redhat.com>, Yongbang Shi <shiyongbang@huawei.com>,
 Tian Tao <tiantao6@hisilicon.com>,
 Xinwei Kong <kong.kongxinwei@hisilicon.com>,
 Sasha Finkelstein <k@chaosmail.tech>,
 Andrzej Hajda <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>,
 asahi@lists.linux.dev, linux-aspeed@lists.ozlabs.org,
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev,
 linux-riscv@lists.infradead.org, etnaviv@lists.freedesktop.org,
 linux-samsung-soc@vger.kernel.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, imagination@lists.freedesktop.org,
 linux-mips@vger.kernel.org, lima@lists.freedesktop.org,
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-amlogic@lists.infradead.org, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org, virtualization@lists.linux.dev,
 spice-devel@lists.freedesktop.org, linux-renesas-soc@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/XLUVXTNTK7JSSMA3UHV6RMZT3FHIR6NI/>
Archived-At: <https://lore.freedesktop.org/ayEMMoFKaPA4fFuW@monoceros/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--6wmesjc76ke5t6xp
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 0/9] drm: Improvements around device-id arrays
MIME-Version: 1.0

Hello,

On Wed, Nov 18, 2026 at 01:08:07PM +0100, Uwe Kleine-K=F6nig wrote:
> the motivation for this series is the wish to replace .driver_data in
> various *_device_id structs by an anonymous union. See
> https://lore.kernel.org/all/cover.1780048925.git.u.kleine-koenig@baylibre=
=2Ecom/
> for the idea behind that and the added benefit.
>=20
> This bases on top of yesterday's next. (Note:
> https://lore.kernel.org/all/cover.1794469153.git.u.kleine-koenig@baylibre=
=2Ecom/
> is also needed for my quest, but this is orthogonal to this series.)
>=20
> I didn't split the patches per driver or maintainer team, and I hope I
> don't need to because that is quite some effort for very little gain.
> I'm happy to provide a stable branch for the unsplit series if desired.
> For that I'd rebase on top of v7.4-rc1 in the hope that there aren't too
> many changes that were introduced after that point that need adaption
> here.
>=20
> All but the last patch is necessary to progress with the quest pointed
> out above. If you consider the last patch churn, that's fine for me,
> just drop it then.
>=20
> I didn't add everyone to Cc: who was emitted by get_maintainer.pl to not
> trigger mail server limits. Even only keeping maintainers and lists was t=
oo
> much.

I got mostly positive feedback for this series, only some concerns about
patch #9 that I don't care about much (the patch, not the concerns) and
which also isn't needed for my quest described above. What is the
maintainer opinion here? Should these go in all together? Or should I
prod the respective submaintainer given that the patches #1 - #8 have no
interdependencies? Would you prefer a pull-request?

The series isn't applicable to next-20261214, due to commit
86808ff9b455 ("drm/panel: ilitek-ili9881c: add Mingjun MJ070BI30IA2").
The conflict is simple to resolve:

diff --cc drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
index 0854c4cf7ebd,bdbe1fe9c879..000000000000
--- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
+++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
@@@ -3145,9 -2924,8 +3145,9 @@@ static const struct of_device_id ili988
  	{ .compatible =3D "wanchanglong,w552946aba", .data =3D &w552946aba_desc =
},
  	{ .compatible =3D "waveshare,7.0-dsi-touch-a", .data =3D &waveshare_7inc=
h_a_desc },
  	{ .compatible =3D "ampire,am8001280g", .data =3D &am8001280g_desc },
 +	{ .compatible =3D "mingjun,mj070bi30ia2", .data =3D &mj070bi30ia2_desc },
- 	{ .compatible =3D "raspberrypi,dsi-5inch", &rpi_5inch_desc },
- 	{ .compatible =3D "raspberrypi,dsi-7inch", &rpi_7inch_desc },
+ 	{ .compatible =3D "raspberrypi,dsi-5inch", .data =3D &rpi_5inch_desc },
+ 	{ .compatible =3D "raspberrypi,dsi-7inch", .data =3D &rpi_7inch_desc },
  	{ }
  };
  MODULE_DEVICE_TABLE(of, ili9881c_of_match);

Should I resend?

Best regards
Uwe

--6wmesjc76ke5t6xp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmshDr8ACgkQj4D7WH0S
/k6dIQf/dqWzmDeji8JGZBvyjBa4oTxO1dVRYHJLIBq2+K71lQ11B3wfKHoSHWLU
89Eop+UNFSjGDW1yJPWMBtPDFDvyrJEZCdGkEbc6ho5rs+LFQz/ouBzgUrhSoBzt
n1fq9qNS6KoGD0M3Q4+9rWm7/io9jmhQM62qEZuBIOugDdoOPPN/GdYDX04VAYMp
NqlV8tBh00aUGjn4++UFXPboedKuk/Lc21fYDBr96+URWiFQn0g4KoUeUU9Qhyfp
m0Es/A21O36hxMxPjL4ihctWe2oiBP1szPl7BEuUhWmFlS441V0nvI/8poJs1auj
Ct9cPMsWIsbZpnCWKv3TSrkkMQhM8g==
=0HY4
-----END PGP SIGNATURE-----

--6wmesjc76ke5t6xp--
