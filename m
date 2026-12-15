Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1AEA606A31D
	for <nouveau@archiver.kernel.org>; Tue, 15 Dec 2026 21:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=mqJsTaRe;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=NvK/e/nO
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id CDBF31122E9;
	Tue, 15 Dec 2026 21:21:11 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 9A6CF40658;
	Tue, 15 Dec 2026 21:21:01 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797369661;
 b=tvVB2qBHoAmixTcwTs4Qqgvp78Lc/LbOUXQ4Cy1/o5r+B6le7nz/MAH4oxVJxkAUiezFm
 FGhReCwMilCQdCamq92MhZkd4/Sl77XWwsg8xSxl5Cfh5XF1enafQQxpjvUShQPoNY7g7wN
 MztaNv2HtZpIkOjSxyrfTSd8qJqw8+dgnN4OjmuR9EFCPwQOLawLWVV7Q2lBroYet6s2yIM
 30HwWdhtBU7dpQ829KqhGXVBbKIMPy/6y6FscrecAM6bfrGvU0hQSxUG9H5o24GMYYBJBX3
 pN7rkHkAZT+9JApey+nFc6yjJOl6v/Sv0qt6kiGIhbbziyaQfNNzwS/rYEXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797369661; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=wOScNLtcTW0VpoS88rH8M0bFH2wN89d/naRu5ueVzDQ=;
 b=wDxAtLeQeRevZc81ZHQxmZdpRoJEhhRQ4VLKBh5XjxFNjKOELLrhv8vy1oP9stiqdEPM1
 qUOz1SuyjlGOc+EVBKo7pF3E0NoCynjjnExZBKr7B1OvtTnSJI+8aisHBQQ3fQjcbLikvxJ
 NucKj1kajHX08Sd1ev9YCXfDUV/gDG0dIImtY0swaRo+VM9JbbUojjGzSun+3B7IngfHQ4W
 yhk5GeaMYuuDV/hIk5jiLF4UMG+qauQXCjQh5RuNC1Xcs+gaBO7g/RtvJcCkEanHczPIjFQ
 RD/YYZHK19kVmPphS6pQHfl1KRHYzBKsp2k/8HDiizUjaUhuoJYBro3UR9iw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc;
 arc=none;
 dmarc=pass header.from=maintainer.cc policy.dmarc=reject
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=maintainer.cc
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id C254540192
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 21:20:58 +0000 (UTC)
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	by gabe.freedesktop.org (Postfix) with ESMTPS id AC07C1122D5
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 21:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1797369647;
 bh=wOScNLtcTW0VpoS88rH8M0bFH2wN89d/naRu5ueVzDQ=;
 b=mqJsTaReLnNwoZqXMPpbZ3WgRZaOqtiDKlLZxHEMOkNKFdhOB3j7CABwz3deC75bIanPy5UFZ
 ll7qVTUlthHx2DGAbcXYwzM886Q6FD/cznRtckrdo26MKAthIhJxfBqZZhOfHux2Fu9qjeq+WLc
 KguS+6eQKB66mqEmx5xXaGw=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1797369647;
 bh=wOScNLtcTW0VpoS88rH8M0bFH2wN89d/naRu5ueVzDQ=;
 b=NvK/e/nOx/+u6qqroWu9eao2w8wEYG7JazW/r+XbcUdQmwaPVlLL4BvQypmQ4Ap8lXwjeMp0l
 +YKqjy15xljBU3DgwltdUvAMwmHdkbgSQtUiYjZrMiAm78UiWxjuk26EwMA180czEtHqw14tOMI
 qurpRM38d3jtV5OId8iz8Bk=
CFBL-Feedback-ID: 6b21aee92be0fd2ce6f4b10e:0d50f741939fdca22cf5b13dcdda4614
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b21aee92be0fd2ce6f4b10e
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.52
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <ed2a6eeb25c0038986ef34b32067d1e64939a748.camel@maintainer.cc>
Subject: Re: [PATCH 0/2] drm/nouveau/dispnv04: Support PMU sleep on the iMac
 G4
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Matt Turner <mattst88@gmail.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter	 <simona@ffwll.ch>, Ben Skeggs
 <bskeggs@nvidia.com>
Date: Tue, 15 Dec 2026 16:19:36 -0500
In-Reply-To: <20261119-nouveau-pmac-sleep-v1-0-360c08654a25@gmail.com>
References: <20261119-nouveau-pmac-sleep-v1-0-360c08654a25@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID-Hash: NFOXM5XJLWUJKZTXYMA2JS4DK4N65TFU
X-Message-ID-Hash: NFOXM5XJLWUJKZTXYMA2JS4DK4N65TFU
X-MailFrom: SRS0=8d79=KD=maintainer.cc=lyude.paul@fe-bounces.maintainer.cc
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: linuxppc-dev@lists.ozlabs.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/NFOXM5XJLWUJKZTXYMA2JS4DK4N65TFU/>
Archived-At: 
 <https://lore.freedesktop.org/ed2a6eeb25c0038986ef34b32067d1e64939a748.camel@maintainer.cc/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For the whole series:

Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>

I can't test this locally, so I'll trust you on this one :). I need to
figure out how we're going to get this into drm-misc-next though if
it's got a dep on powerpc

On Thu, 2026-11-19 at 16:26 -0500, Matt Turner wrote:
> With nouveau, the iMac G4 (PowerMac6,1, NV34M) only offers s2idle,
> and
> when PMU sleep is forced on, the panel stays dark after resume.
>=20
> The dark panel happens because the VBIOS init tables, which nouveau
> runs on every resume, reset the backlight PWM that Open Firmware set
> up. Patch 1 saves and restores it.
>=20
> PMU sleep is missing because boards flagged PMAC_MB_MAY_SLEEP need
> the
> video driver to call PMAC_FTR_DEVICE_CAN_WAKE, as radeonfb and
> aty128fb do. Patch 2 makes that call for the NV34M.
>=20
> With CONFIG_STRICT_KERNEL_RWX=3Dy, PMU sleep also needs
> "powerpc/powermac:
> Fix low_sleep_handler with STRICT_KERNEL_RWX", which goes through the
> powerpc tree. The testing here included it.
>=20
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
> Matt Turner (2):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 drm/nouveau/dispnv04: Restore Apple backli=
ght PWM on resume
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 drm/nouveau/dispnv04: Allow PMU sleep on i=
Mac G4 with NV34M
>=20
> =C2=A0drivers/gpu/drm/nouveau/dispnv04/dfp.c=C2=A0 |=C2=A0 6 +----
> =C2=A0drivers/gpu/drm/nouveau/dispnv04/disp.c | 41
> +++++++++++++++++++++++++++++++++
> =C2=A0drivers/gpu/drm/nouveau/dispnv04/disp.h |=C2=A0 2 ++
> =C2=A03 files changed, 44 insertions(+), 5 deletions(-)
> ---
> base-commit: 8e2afcd2b57990465f132367fd8fdc2e55c1adad
> change-id: 20261119-nouveau-pmac-sleep-c54e062bc2e7
>=20
> Best regards,
> --=C2=A0=20
> Matt Turner <mattst88@gmail.com>
