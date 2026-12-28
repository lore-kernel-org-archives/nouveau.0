Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E31606A31F
	for <nouveau@archiver.kernel.org>; Mon, 28 Dec 2026 17:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Amw0VGum
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id AC73B10F118;
	Mon, 28 Dec 2026 17:57:30 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id A5A3D40682;
	Mon, 28 Dec 2026 17:57:25 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798480645;
 b=fZixf4AFQQByGWpskGqL8mjIYg5d1508z6+PEfQUDOKSYjdCe2xxLIu6g7kT3a246fUvd
 CQ6NRNm2I9K2eAwYLqHYtwMcDaxJBZa8dFjNC5RYGu5HFvXSKkzrpiVKiM3jzWXXgkkjTAh
 0cFzlkfAkthsGjD8J0HWOuGwrvD4segjaWp5uZprdyt4nTaIUetr6ZuOlMEdjLxt4UBnfcD
 M1ytiqikSbs1ZEWlCdAGNRqty3tHAC9NeOFwnfdCKD+2oIY2IIX2uiRLiwqVUspzdaOiHGF
 ihIpsyXI/ljWq/I/xZfo8eejjtU33Vd+tAb4Z2VTO1GgbNjutNvJ/f7meX3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798480645; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=GRUTrhlLeoW5dkoDgziEkLq6E7n58bLZJWq2TRbITBQ=;
 b=TIgb+4YnUyGkApJjiKLXoD3hq0Ju0gxdxPEIxp7CF1EL46r4iUIScsgDFQcHBC89wX/mt
 HM2XkrosC6fgcMaPQmS5XEZivV54JGndbzSHBs9HRIAuNqXZTF8mADCVdj/Hpa/oeTs+NvO
 cWQuAY/iixaapNvGiAGtZrK/XVB6EjmrysXSqygV7LAAYmyWNia3REP8b+JsIx4COZHD8lC
 r8ZcSFfD/iqzX/F8os/075sDeDYkHuNe+kkz+JFT/84L2jaNFzCon+L6HTVxDJmLccZoLgL
 uJARLWjKIplaO52USHxc8eD9YyzW5OKEDEz2+ftMvpjie1Qiq06TAYWdKFhA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail header.d=web.de header.i=markus.elfring@web.de;
 arc=none;
 dmarc=fail header.from=web.de policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org;
 dkim=fail header.d=web.de header.i=markus.elfring@web.de;
 arc=none (Message is not ARC signed);
 dmarc=fail (Used From Domain Record) header.from=web.de
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id BEEFA40401
	for <nouveau@lists.freedesktop.org>; Mon, 28 Dec 2026 17:57:22 +0000 (UTC)
X-Greylist: delayed 384 seconds by postgrey-1.36 at gabe;
 Mon, 28 Dec 2026 17:57:17 UTC
Received: from mout.web.de (mout.web.de [212.227.15.4])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3C3C110E034
	for <nouveau@lists.freedesktop.org>; Mon, 28 Dec 2026 17:57:17 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798480635;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PG5vdXZlYXVAbGlzdHMuZnJlZWRlc2t0b3Aub3JnPg==;
 d=web.de;
 s=s29768273:rsa-sha256:AlYnFSmdtn0p18WwLRdPfWkp9Evb
   LsKOTsXHcWWUY6MjP35nrzsoeSEgWIVxiqCwNEcCVFEct0pYYRf0EhGFFL9119/xq9KtAPBO8aD
   4FpGe5qjbQh8W16UyJhP6UG2m5mkoIzh5zkIokWO0R98ybrAtFTKkAgNuKqscIFLo+jwzzkv13Q
   mGkm0sh2mCEZT3yl3oqTkrHGjT1eaSLx8bG5HglqJubaj2G6u76g4tXU97a2uRcca9+UtoWStD1
   2p03IdFOK9xTIFx6yAvwNxeXq1odzFfOmM26Atugc4ADvqRm/hoxBBWwIdi1jjQVT8328ICVmd8
   9GBb9OT1UYNFEg==;
Message-Instance: m=1;
 h=sha256:
   O5aci6hn02QM926snKtMjsPdkFdXiNVKOmhQ/y0ZYNo=:
   CogV55F6rz3cPVw25L/r6E13ffg4EwDqIkQGc+eRLv4=,
  sha512:
   TDpsy85WSIqd9JUML0l5c/qveu4j2hIz4ePwcFcMLh8DE6MxDn8GXM0Qkes6XaM9n8KMLp896wTgqueEinr6wg==:
   xc4uLWSpfmvoInUnD4DiVEAu4fUSyvTBP4JDxnXe+TkbTL0W/P7k6XORITvIrQ1CqZ0HTETpkiuDmYSgaqLBFg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798480621; x=1799085421; i=markus.elfring@web.de;
	bh=GRUTrhlLeoW5dkoDgziEkLq6E7n58bLZJWq2TRbITBQ=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Amw0VGum3Q2fB2useurmqs640LmyqPaVU1zKcoUmCJgt5gqN+pZjo3o0yzovMiAu
	 qtCq2vFNO+1lgP/Mk2c/xlPO1lT8l0gDCoKfQzAI3tlfqEiAkS3NjCbS1XEuQA5fu
	 Y9SrLCV7St59c1xtDV2Qawz2Fv2tKTvJAos5A6QhPWLtAKr4zOAowMO/kFvxYZRmr
	 r24M0sx7P02bTRyAJikVNymDuH2jZ4jrgBdKCeX2OY+DPDqiyfCy8q5xTwA8+vxrw
	 y0uhD1epHjoHVRWrzBM3ujw0ta3lhP5J06LeDmM0WsNDuEwPdoQovfpgJ0APYczSs
	 pUD/JPnAq/WxS80pzw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MYLig-1xm8rd1Pnu-00U0Ww; Mon, 28
 Dec 2026 18:50:23 +0100
Message-ID: <35082691-a322-4469-8bab-1ec43ada691b@web.de>
Date: Mon, 28 Dec 2026 18:50:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Mario Limonciello <mario.limonciello@amd.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>,
 David Airlie <airlied@gmail.com>, Harry Wentland <harry.wentland@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Javier Martinez Canillas <javierm@redhat.com>, Leo Li <sunpeng.li@amd.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Rodrigo Siqueira <siqueira@igalia.com>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>
References: 
 <20261228-superm1-backlight-property-v13-11-ad85c77ae277@kernel.org>
Subject: Re: [PATCH v13 11/13] drm/gud: add connector luminance support
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: 
 <20261228-superm1-backlight-property-v13-11-ad85c77ae277@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:GJcCI6CsOKjY1AyYtnmtSUgdKzCvFkHXwMaj4IVViykQbtXRiEv
 yqcndBd+5rwGd0D+2im0RiwcCY1d4QJ2OEROc4rywj/f1g5gjggVaVQ43PXTaXqlsjSQ7cM
 9xPkw9J2UVf+ptlPrNGRWDWfXtN9cu67VFRVAQjWin00uaFR91+pPaZY6nZXZAMcVGKANZc
 qkRBcZuiSLDWbTA/1nIrg==
UI-OutboundReport: notjunk:1;M01:P0:CfACBOTMW1c=;KF2VV7FScjdidSDucjkKCz/4tCS
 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
 NGI=
Message-ID-Hash: D6XSRCMSQZ3GNQWBAIOXYOSXDJNLR4F7
X-Message-ID-Hash: D6XSRCMSQZ3GNQWBAIOXYOSXDJNLR4F7
X-MailFrom: Markus.Elfring@web.de
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Mario Limonciello <superm1@kernel.org>, Xaver Hugl <xaver.hugl@gmail.com>,
 LKML <linux-kernel@vger.kernel.org>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/D6XSRCMSQZ3GNQWBAIOXYOSXDJNLR4F7/>
Archived-At: 
 <https://lore.freedesktop.org/35082691-a322-4469-8bab-1ec43ada691b@web.de/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E2=80=A6
> +++ b/drivers/gpu/drm/gud/gud_pipe.c
=E2=80=A6
>  void gud_crtc_atomic_enable(struct drm_crtc *crtc,
>  			    struct drm_atomic_commit *state)
>  {
=E2=80=A6
> +	} else {
> +		mutex_lock(&gdrm->state_lock);
> +		gud_usb_set(gdrm, GUD_REQ_SET_STATE_COMMIT, 0, NULL, 0);
> +		mutex_unlock(&gdrm->state_lock);
> +	}
>  	gud_usb_set_u8(gdrm, GUD_REQ_SET_DISPLAY_ENABLE, 1);
=E2=80=A6

Would you become interested to apply a statement like =E2=80=9Cguard(mutex=
)(&gdrm->state_lock);=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253

Regards,
Markus

