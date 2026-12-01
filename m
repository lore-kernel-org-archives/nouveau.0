Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A00606A325
	for <nouveau@archiver.kernel.org>; Tue,  1 Dec 2026 00:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bfz/+Qrx
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 6FA4510F58B;
	Tue,  1 Dec 2026 00:04:50 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 636A040482;
	Tue, 01 Dec 2026 00:04:45 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796083484;
 b=Iy8WT37IaxZeCRieFqv0Mz25DpQn4u6Up9oVR29T9q8dsMs0Qzz1FeM2w2psaTIknSFma
 MlWs5atFye24OVle12I64MRBfLJGLfpqDDQBiAd8MQTu7yddHe7UzSkxaFgOrH79uLzlSI/
 /9GTtcvlPrDYysUunCN+xckMI7be5oNAkzbFDwEgST+dfSpyqjUXp4qlaJtmgh2bJeKrGrQ
 K2AnrBUQUQqwqiytKOTFSE1fKAr6tHgfiAotmhwmW2G5X2sxxW5aCsznVwzULX99uMwG16k
 NZUAlme9WXtcw9EitLGolK/D9qYDex3mPZKmZYrDAr9/JmDoTb+u339n/qkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796083484; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=yrWYIoWIWV5FcGHxPzjR7V26JIn9gUQnNWxyDbkfNlI=;
 b=V7AOVRdrviGLWd+MFFrtnEWcaKp5CFhJA3Fst24zWLYeWyekkapIOaBtL145flz/BNrPA
 pIAuWBhGBHaZeUyrXyTvzUg4DRHuzsz4TlZqCnVjKlIuVF1Vc4KuEJFSRSQiWlJkzyuILFt
 hJMyiKdZXdfRfhFjs9yyhXGAj4UAuQhwPCLpu/wbj4tnDEoo/3HbUUv/PwvaBCVdQNV3kzS
 gm3JLbIREkyhs+Peo+QX69FdCvh90HU4bnfZi6jJauf+/2ajb2V8MFhd9A6D3fLXUIwHUbl
 Vea+CahGPpKHTpemgqUeGKv1FdUDJ1/Dp8uBy+vHq49IS3foiagf0QZcraNA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=redhat.com;
 arc=none;
 dmarc=pass header.from=redhat.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=redhat.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=redhat.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 428EC40382
	for <nouveau@lists.freedesktop.org>; Tue, 01 Dec 2026 00:04:42 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 1114910E6B0
	for <nouveau@lists.freedesktop.org>; Tue,  1 Dec 2026 00:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796083476;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yrWYIoWIWV5FcGHxPzjR7V26JIn9gUQnNWxyDbkfNlI=;
	b=bfz/+QrxCBwzl6UP6sJcOuTsl2ZrVc7hvElzi/XxRWX8W2lbOt98u6yv53Wx28vqY1dfh1
	zhQQ4Zo/zn2OJWYKfu4v5pq4m6E9CuzyKH2tG+jR9jLvzRJhx9Ik4LSTDVICaTuXLvOGtN
	L1+N6fchJ06xfnB78ONg23pE5LkVd2k=
X-MC-Rep: binary re single
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-349-tMZKg9-UNyWMAu4Q9MxXnQ-1; Tue, 1 Dec 2026 00:04:33 +0000
X-MC-Unique: tMZKg9-UNyWMAu4Q9MxXnQ-1
X-Mimecast-MFC-AGG-ID: tMZKg9-UNyWMAu4Q9MxXnQ_1796083473
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55c5caceee8so181810711cf.1
        for <nouveau@lists.freedesktop.org>;
 Mon, 30 Nov 2026 16:04:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083473; x=1796688273;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qQB08N8nhku/+LIqYU6102gZCt12LndZBamzO3OC+xs=;
        b=PI+KzWjzCCbBLROSdO96Cnjf5CLouIATOxivuwZ3SxymsVUJU2t666hGKyMmK9RPJr
         sjOotm89qd/pzkRI26wk1HdBCp8+E0Nm+qmeS+UOw+0REtMc3JWiBKPuvJfrxLEk2q/g
         dCdSarz87hOEhHrx61h6pi9CDh36sUch13N+Nl2lJ8R9WSRSqyGcNuOUZ4+YJxZZQovi
         aNP8SE9QN0clIMOym8Dcnbm5KQScVTESURwzruTmPi2Zyu9WX52LHu09eS27W4QTDD4P
         MeXVrLh9opuaLBUIannDm2Y8fS7oIKZK9cR8Jew/XHtfSUL1t9hUlZAOiTMaAEvwK1wr
         C2UA==
X-Forwarded-Encrypted: i=1;
 AL+hErFtU5A55xPK6A3/tImCqq0r9W9pU8eaeqPWdZJQx2re4vn3svCoLqKM6aexonhokuXslq1oPCEz@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+6nLNyq8YdDS/DrjgO498O+YXfFMGwCz8DDHB5KAx2EseiNFBp
	mc7H8GkNuLmp8+K0Hnsf0Yx8OrAPsSCs+UnPNv82wVycgJm4b1Bzf67qTbKjuUeAT2St1Tjv6/P
	qJi3Kup4qbfG8nRxOp9kqBYzfq/+qsL3Dym+Ms8wqJq4pHMCe5kSyUs2Lf9PBOFk2EG8=
X-Gm-Gg: AZFdTZdOa5tqDWLXvI8GDFMfq6n9Y31l5dTvVetXp942NkRanNctR5YNE64G6XqCrij
	9+yfSGV//eVH8lFMWEallAuzUwqc+WXD1T0/IF4rI+f1F5T/J8/KCcr6GRfNQYO5iRg5FN2dFdy
	+UPtVgCTn/2nK3j8iJRxGf+vzZm0LgHMuzZZ31pBr75dGfgsits1REm758ymn11Is3t8UuK4o26
	0st1SMax1lyzWV9URoTQUrAG875LYsYMB8zFZUVnac5xaa2ch+O+WiEceetzmnzOchYOHQIoKOe
	45lRZ/gwW15H3oQLzsPn6/e5ape0mLmY9IWcMovtg7ICNf9KVvvglF/FXA9uSEj1EiYoFoIbEiF
	0KOgzx8RnHES6GwaOaxAxWwmWSeItkIC/Iws7SNkvbAk0N1npAidEOfwUjjslJbP++SIZxPzJ3t
	Q=
X-Received: by 2002:a05:622a:2587:b0:55d:2c25:9c77 with SMTP id
 d75a77b69052e-55d76a8793fmr662219761cf.48.1796083473182;
        Mon, 30 Nov 2026 16:04:33 -0800 (PST)
X-Received: by 2002:a05:622a:2587:b0:55d:2c25:9c77 with SMTP id
 d75a77b69052e-55d76a8793fmr662219261cf.48.1796083472658;
        Mon, 30 Nov 2026 16:04:32 -0800 (PST)
Received: from [192.168.5.11] (pool-108-49-8-79.bstnma.east.verizon.net.
 [108.49.8.79])
        by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55d78812968sm296016381cf.9.2026.11.30.16.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:04:31 -0800 (PST)
Message-ID: <b428ecca73fe06438bbf676e8ef1176999308fb7.camel@redhat.com>
Subject: Re: [PATCH 1/2] drm/nouveau: Handle NVIF_CONN_TV and fix error
 cleanup in nouveau_connector_create()
From: lyude@redhat.com
To: Ian Rogers <irogers@google.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter	 <simona@ffwll.ch>
Date: Mon, 30 Nov 2026 19:04:30 -0500
In-Reply-To: 
 <f0db7ca640d19d1021b4031b08be426532425095.1795106937.git.irogers@google.com>
References: <cover.1795106937.git.irogers@google.com>
	 <f0db7ca640d19d1021b4031b08be426532425095.1795106937.git.irogers@google.com>
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: GFA8KICIDsHDiikKnEIBr6hxsK922cAGkbQpRj9QkE8_1796083473
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Message-ID-Hash: YOET66VPWNZ6PV7DB72GKDHP27D2YLKA
X-Message-ID-Hash: YOET66VPWNZ6PV7DB72GKDHP27D2YLKA
X-MailFrom: lyude@redhat.com
X-Mailman-Rule-Hits: member-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
 Elkin Cruz <elkin@google.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/YOET66VPWNZ6PV7DB72GKDHP27D2YLKA/>
Archived-At: 
 <https://lore.freedesktop.org/b428ecca73fe06438bbf676e8ef1176999308fb7.camel@redhat.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-11-19 at 09:03 -0800, Ian Rogers wrote:
> In nouveau_connector_create(), the switch translating nvif connector
> types (nv_connector->conn.info.type) to DCB connector types omits
> NVIF_CONN_TV, even though nvkm_uconn_new() maps DCB TV connectors to
> NVIF_CONN_V0_TV -> NVIF_CONN_TV and the rest of nouveau_connector.c
> handles DCB_CONNECTOR_TV_0.
>=20
> Furthermore, the default branch returns NULL without destroying
> nv_connector->conn or freeing nv_connector, whereas both callers
> (nv50_display_create() and nv04_display_create()) check only
> IS_ERR(connector) and immediately dereference connector on NULL.
>=20
> Map NVIF_CONN_TV to DCB_CONNECTOR_TV_0, and clean up nv_connector-
> >conn
> and nv_connector before returning ERR_PTR(-EINVAL) in the default
> branch.
>=20
> Found by enabling Clang's -Wswitch-enum on an x86_64 allyesconfig
> build,
> with AI coding assistant help to audit the warning and prepare the
> fix.
> Build-tested with Clang; not runtime-tested on NVIDIA GPU hardware.
>=20
> Fixes: 8b7d92cad953 ("drm/nouveau/kms/nv50-: create connectors based
> on nvkm info")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
> =C2=A0drivers/gpu/drm/nouveau/nouveau_connector.c | 7 ++++++-
> =C2=A01 file changed, 6 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c
> b/drivers/gpu/drm/nouveau/nouveau_connector.c
> index cc3caf8de64b..51580824df36 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_connector.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
> @@ -1394,6 +1394,9 @@ nouveau_connector_create(struct drm_device
> *dev, int index)
> =C2=A0
> =C2=A0=09=09switch (nv_connector->conn.info.type) {
> =C2=A0=09=09case NVIF_CONN_VGA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : type =3D D=
CB_CONNECTOR_VGA;
> break;
> +=09=09case NVIF_CONN_TV:
> +=09=09=09type =3D DCB_CONNECTOR_TV_0;
> +=09=09=09break;

Make sure that the formatting of patches that you send matches the
formatting of the lines around it

Also, this should be split into two patches.

> =C2=A0=09=09case NVIF_CONN_DVI_I=C2=A0=C2=A0=C2=A0 : type =3D
> DCB_CONNECTOR_DVI_I; break;
> =C2=A0=09=09case NVIF_CONN_DVI_D=C2=A0=C2=A0=C2=A0 : type =3D
> DCB_CONNECTOR_DVI_D; break;
> =C2=A0=09=09case NVIF_CONN_LVDS=C2=A0=C2=A0=C2=A0=C2=A0 : type =3D DCB_CO=
NNECTOR_LVDS;
> break;
> @@ -1403,7 +1406,9 @@ nouveau_connector_create(struct drm_device
> *dev, int index)
> =C2=A0=09=09case NVIF_CONN_HDMI=C2=A0=C2=A0=C2=A0=C2=A0 : type =3D
> DCB_CONNECTOR_HDMI_0; break;
> =C2=A0=09=09default:
> =C2=A0=09=09=09WARN_ON(1);
> -=09=09=09return NULL;
> +=09=09=09nvif_conn_dtor(&nv_connector->conn);
> +=09=09=09kfree(nv_connector);
> +=09=09=09return ERR_PTR(-EINVAL);
> =C2=A0=09=09}
> =C2=A0
> =C2=A0=09=09nv_connector->type =3D type;
