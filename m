Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E49606A322
	for <nouveau@archiver.kernel.org>; Fri,  4 Dec 2026 01:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=Iz0SmXRU;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=djrzXSzi
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 71AFF10EBD5;
	Fri,  4 Dec 2026 01:31:16 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 5CD58404A0;
	Fri, 04 Dec 2026 01:31:06 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796347866;
 b=eKZ5xYHPEjDms7fQSoUmeQ01EIeXkSY/6klaHEj1/q48MH0EIknu28b4i3XQSnAihEG8s
 4jzcAage4GuN4phLDcWTWVSq7kPq5JPT+1uyMtgTT8php8XQA87Lj9Iwb0Uw5DGZOWhMZIH
 3iN6cxbjDoctqxQGru6tO++VDgFJqMIO9uxv65s4d53aE4C0EX9e0GbDVlJncteVmz816O3
 RSwEbOrXeJcFawocV7a88ZwtSyreRds2lhkuih28i532ctaYNTFsVtStPDqxHzqeK6k4P1B
 Ndmv/I8NsKZzre9CSG0iG+uvzywYfYDNwEz552/jw7eDsw2m3urTfhJEME/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796347866; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=QFMvWljRebbbIkw3x2be5z+WMKyVVDuSsP9wdZ5lMgg=;
 b=0lTBwIboWL+9CM8v5lwHdPOi2MQ5geKXugZCR1WDQkMue6cm8qVN8WgIMXLS+yFrKR8q6
 sbj5B95YnS3xyOWXrO/Nq1ACv9zjb2osjGPdKmLOKNNaZlW+whgM+fHbXK1IwGNs15izkFx
 noSxH3DSzY6S8P3GOvm7agxL93tieapFsD+ec/7T3iE7YNvf3LXDcLjmDAYmkPYWfSOmEWp
 b2SReUsJdh3UjquEmZIvXMxcplpzrTRGrU6bDJgDwN/xPAyR6B8sWD4ErmrP0v5/e3h7Yhn
 xdUY/yKsPNmWR3/UsKrsmeIjdycRUZ3ngakkLZs9M9vfApwQHCpCBzOkPziw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc;
 arc=none;
 dmarc=pass header.from=maintainer.cc policy.dmarc=reject
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=maintainer.cc
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 132B640097
	for <nouveau@lists.freedesktop.org>; Fri, 04 Dec 2026 01:31:03 +0000 (UTC)
X-Greylist: delayed 383 seconds by postgrey-1.36 at gabe;
 Fri, 04 Dec 2026 01:30:52 UTC
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	by gabe.freedesktop.org (Postfix) with ESMTPS id F097410EBBB
	for <nouveau@lists.freedesktop.org>; Fri,  4 Dec 2026 01:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796347852;
 bh=QFMvWljRebbbIkw3x2be5z+WMKyVVDuSsP9wdZ5lMgg=;
 b=Iz0SmXRUzj2rtu+qQVFXLsGQKwv9diJT4ju7thvFlNN4M/wUC/avlf/QfX3gl4LozNcTH6CV9
 gm7eQXsRgY3QTT6InBiZByIrNLPSW9mLWyqlkFs/2owx0PeRbOm++Klq1tF7vNrhC1OlHMB3w9Y
 xf6zFiyb9ckLSUuz07Y46sI=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796347852;
 bh=QFMvWljRebbbIkw3x2be5z+WMKyVVDuSsP9wdZ5lMgg=;
 b=djrzXSzipEiiBUJsPQPkN8JMXOpJ7aySY7H+BS2v3b0rULzf4wQF3O805FBj9dQGff/a/q/8D
 jLZyMVJlF/zdwqzSCAkuZCLAADVsXo5a3iLjCXNIIqpuGISufgjQU7ESrjhScCK9OtRTYIwwZBf
 2hJneDOxDeo+FI3dSkIXa5Q=
CFBL-Feedback-ID: 6b121642d6840ded548fba92:8b94c71cb29da36226994f08e1081ee2
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b121642d6840ded548fba92
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <333d391a5633f5b2e0d6b616c825a41d1fd65ac9.camel@maintainer.cc>
Subject: Re: [PATCH] drm/nouveau/iccsense: Free temporary BIOS rail table
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Haoxiang Li <haoxiang_li2024@163.com>, dakr@kernel.org,
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 	airlied@gmail.com, simona@ffwll.ch, martin.peres@free.fr,
 nouveau@karolherbst.de
Date: Thu, 03 Dec 2026 20:24:17 -0500
In-Reply-To: <20261119041556.2837468-1-haoxiang_li2024@163.com>
References: <20261119041556.2837468-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID-Hash: 6DSDZEYFWGC4UMWSBECFGULHVYGSJEJB
X-Message-ID-Hash: 6DSDZEYFWGC4UMWSBECFGULHVYGSJEJB
X-MailFrom: SRS0=c9b9=JX=maintainer.cc=lyude.paul@fe-bounces.maintainer.cc
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/6DSDZEYFWGC4UMWSBECFGULHVYGSJEJB/>
Archived-At: 
 <https://lore.freedesktop.org/333d391a5633f5b2e0d6b616c825a41d1fd65ac9.camel@maintainer.cc/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>

Will push to drm-misc-next in a moment

On Thu, 2026-11-19 at 12:15 +0800, Haoxiang Li wrote:
> nvbios_iccsense_parse() allocates stbl.rail, but=C2=A0 never releases it,
> leaking the allocation both on successful initialization and when
> allocating a runtime rail fails.
>=20
> The sensor and runtime rail objects store copies of the parsed
> fields, so the temporary table is not owned or freed by the
> subdevice destructor.
>=20
> Free stbl.rail after processing the entries and before returning
> on runtime rail allocation failure.
>=20
> Fixes: b71c0892631a ("drm/nouveau/iccsense: implement for ina209,
> ina219 and ina3221")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---
> =C2=A0drivers/gpu/drm/nouveau/nvkm/subdev/iccsense/base.c | 5 ++++-
> =C2=A01 file changed, 4 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/iccsense/base.c
> b/drivers/gpu/drm/nouveau/nvkm/subdev/iccsense/base.c
> index 3ccdbbe2fad0..85fd891442e4 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/iccsense/base.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/iccsense/base.c
> @@ -280,8 +280,10 @@ nvkm_iccsense_oneinit(struct nvkm_subdev
> *subdev)
> =C2=A0			}
> =C2=A0
> =C2=A0			rail =3D kmalloc_obj(*rail);
> -			if (!rail)
> +			if (!rail) {
> +				kfree(stbl.rail);
> =C2=A0				return -ENOMEM;
> +			}
> =C2=A0
> =C2=A0			rail->read =3D read;
> =C2=A0			rail->sensor =3D sensor;
> @@ -291,6 +293,7 @@ nvkm_iccsense_oneinit(struct nvkm_subdev *subdev)
> =C2=A0			list_add_tail(&rail->head, &iccsense-
> >rails);
> =C2=A0		}
> =C2=A0	}
> +	kfree(stbl.rail);
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0
