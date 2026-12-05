Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60367606A31F
	for <nouveau@archiver.kernel.org>; Sat,  5 Dec 2026 21:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tb9QCbbz
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4BB5910EDE4;
	Sat,  5 Dec 2026 21:56:03 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 39770404B9;
	Sat, 05 Dec 2026 21:55:58 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796507757;
 b=ZwEL9hKEHStTvOhvp4mNxfCff+6QJouX/15camaoG1xddRw5e068zyU27nK6QIu1dFMH5
 +2At7a6lbaSftv5WVt6j7YINqogjohKpc/glDE3bhbMPa0MFdcdo4HlKv8cDUeeTV5Ub8Ex
 wNvt4BuXx/yTfMb6AKCPMsnWMaVmHwIyUE0wQzhYbwHc7i6vPQlBdqRjHs1W6Y9GGuFPQbj
 b85bwV/fSsT4KVY5NeoCAJoP/JlpWoMMM2WRiH0GRujC3dYlw6kpe7GP89gHl3ZBjI0SbS2
 eNVWMl1W27Ro0kGXCMpM0nANc8FrnE0PnUJK7ojVaFQybFgnbTLcbNIIbf/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796507757; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=zX3cKYcRM3IaTop7nRYKWiqpYtsAGXDHxYYLQ+/HUWY=;
 b=yXyrMAMs7qY5UvrAsE5eq2R+Z/eNJSM0sfYCDSM/OFI/iNKD40ngzKCmKb7Bo5veBar9t
 X7KpUmRoy72QJiRgxF9AgYj3iW3vXLTDaEie1s57hTa3juoYZvleOAu2H330xZb8HsJ5P4w
 zcbf3LVCRbzETRDivruHgjHqlEWxA0zjWVxIrbOwc5pmOFCSIbpDpA/uNyzl9il7j1gOjG2
 DQwt82XezIj+qgznTHQ8qTQDqMPOKJKQN7LhNqcPwJktDiabpZ2EK2VLjrIR4DvP076Y4Vx
 RY4Ru43BboPw0gnnESHqf2Nb2eKWFXBveBKuLxUlO027N+wDGp+byQCBLUyg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id BBB4140188
	for <nouveau@lists.freedesktop.org>; Sat, 05 Dec 2026 21:55:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9C82D10E1AC;
	Sat,  5 Dec 2026 21:55:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8AC4660A4D;
	Sat,  5 Dec 2026 21:55:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB95D1F00936;
	Sat,  5 Dec 2026 21:55:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507749;
	bh=zX3cKYcRM3IaTop7nRYKWiqpYtsAGXDHxYYLQ+/HUWY=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=Tb9QCbbzFYE70o2OD2HRPfvbPLLZShD4dRx9O+fnWZEhBMoI7ae1+3P5TzqanKlA+
	 aU6ZTExK9mMWHQ5rN5Edqon2FzfiVxp0GzwoB3Fm97FrQSY7bo8FbqteN7kmcktkfr
	 bLU8/I9w+LFpDAlHW2TXYEtnUd5kNz2f9ZaQd7SEEQ/mj0ctM3L2F/VxLdRvTlggSF
	 aZFqzjbMcJYS9Pb9H/GzQViNtgJAqzvLxRTVs8nr4H7K3n1rsaBPb28Ovy7kd0Yq2F
	 EfblPGcg1+vpG+bONOpOcSRPAQ6UAD+8TJ1NmBnuGMhtLZ93rm0pzLLLdsmxRhf3RP
	 5oBtHRGN1xoug==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 22:55:46 +0100
Message-Id: <DND4UH9CTGQ7.2D2OXLOYJCI9O@kernel.org>
Subject: Re: [PATCH v2] drm/nouveau/therm: mask the update bit when reading
 back the fan PWM duty
To: "Alex" <xnderv@yandex.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261029130012.21738-1-xnderv@yandex.com>
In-Reply-To: <20261029130012.21738-1-xnderv@yandex.com>
Message-ID-Hash: JLMOMDTONJHEOC6LTEZE2JDSQ3LKYVH7
X-Message-ID-Hash: JLMOMDTONJHEOC6LTEZE2JDSQ3LKYVH7
X-MailFrom: dakr@kernel.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Martin Roukala <martin.roukala@mupuf.org>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/JLMOMDTONJHEOC6LTEZE2JDSQ3LKYVH7/>
Archived-At: 
 <https://lore.freedesktop.org/DND4UH9CTGQ7.2D2OXLOYJCI9O@kernel.org/>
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

On Thu Oct 29, 2026 at 2:00 PM CET, Alex wrote:
> Fixes: cb9fa62671ac ("drm/nv50/pm: add support for pwm fan control")
> Fixes: bc79202f4c8f ("nvd0/therm: implement more appropriate pwm fan cont=
rol functions")

<snip>

> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c b/drivers/=
gpu/drm/nouveau/nvkm/subdev/therm/gf119.c
> index 684aff7..f56e763 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c
> @@ -74,7 +74,11 @@ gf119_fan_pwm_get(struct nvkm_therm *therm, int line, =
u32 *divs, u32 *duty)
>  	else if (indx < 2) {
>  		if (nvkm_rd32(device, 0x00d610 + (line * 0x04)) & 0x00000040) {
>  			*divs =3D nvkm_rd32(device, 0x00e114 + (indx * 8));
> -			*duty =3D nvkm_rd32(device, 0x00e118 + (indx * 8));
> +			/*
> +			 * Bit 31 is the update trigger set by pwm_set();
> +			 * it can still read back as set after a write.
> +			 */
> +			*duty =3D nvkm_rd32(device, 0x00e118 + (indx * 8)) & 0x7fffffff;
>  			return 0;
>  		}
>  	} else if (indx =3D=3D 2) {
> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c b/drivers/g=
pu/drm/nouveau/nvkm/subdev/therm/nv50.c
> index 9cf16a7..9272256 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c
> @@ -72,7 +72,11 @@ nv50_fan_pwm_get(struct nvkm_therm *therm, int line, u=
32 *divs, u32 *duty)
> =20
>  	if (nvkm_rd32(device, ctrl) & (1 << line)) {
>  		*divs =3D nvkm_rd32(device, 0x00e114 + (id * 8));
> -		*duty =3D nvkm_rd32(device, 0x00e118 + (id * 8));
> +		/*
> +		 * Bit 31 is the update trigger set by pwm_set();
> +		 * it can still read back as set after a write.
> +		 */
> +		*duty =3D nvkm_rd32(device, 0x00e118 + (id * 8)) & 0x7fffffff;
>  		return 0;
>  	}

Those should be two separate patches, can you please split this one up and
resend?

Thanks,
Danilo
