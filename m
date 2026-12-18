Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F8D606A32F
	for <nouveau@archiver.kernel.org>; Sat, 19 Dec 2026 16:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fc63f/H6
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 36ED310F368;
	Sat, 19 Dec 2026 16:39:35 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id A9D51406BC;
	Sat, 19 Dec 2026 16:39:34 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797698374;
 b=oe/Z3Py6ewRmoLtrlYZ8kc45LsS0OzhMojTXZgLIpvC9hZ9vPxPOIzWAUtGO5KD+Yy3QT
 ToTlSTY0HWHC7H8px2hKh7n29aocHtqraqiIbmpanl4ygarpIYwjQ6Ed1v/mRGz6idO2bsP
 0AidkDOakqOnDdKGMxT8LbUrajvV0Gxc4AZOo/FNeAENhDHbEswGqnhWi+JfFGK1YBsfJm/
 En56HVzjh0Mre+7PRry+fG7EJAEDux1BIdnrcOEfbBtWiDVZWsYaTlpqswyfd6voPJgaDJz
 LJ9i/I+aPcdSf7Mi+aidhJFppW23zuj4BMIIrfUfMPPWKZBBz+kRsfPpXyJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797698374; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=CrtgwD70VqHhhRKOdqbzykgF0Lew/LzK8BbJg3weaLo=;
 b=JUgYbAhLw6xWhYZNbS/l6Qj3DvMX4sYU1eCvjwJlV/FDdM+wz+ouqc/QJqWUYwLBwUDCn
 8xzxkw5BioHN+5+T7gl9EiaUWkop4hrNO8gd5EsWM3lQuZdq2HhFPGq1LMzgf//bk6a4BJ6
 mzkN/HHQGroCKsvZECt7XGTVdNTvyLEIXGWFawCY+svmZVyF4WP5jBJpSlywe8FD7IkA2/q
 50FKwlQVYFeSshOstDOkuTDYySEPUYA7SOpis8EfN8j3cQR/c2zmDWkvzzwDq3tXnUjbIwh
 1Nn1U0eQe2O2SKe9CDkijBp6/7K9lMT8AiPV8Z2b05ZRJYgOXoa+P//sSXBw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 1018D40348
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 21:51:42 +0000 (UTC)
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com
 [209.85.208.42])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0A54F10EB38
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 21:51:37 +0000 (UTC)
Received: by mail-ed1-f42.google.com with SMTP id
 4fb4d7f45d1cf-6b86bbce3d1so2788635a12.0
        for <nouveau@lists.freedesktop.org>;
 Fri, 18 Dec 2026 13:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797630695; x=1798235495;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CrtgwD70VqHhhRKOdqbzykgF0Lew/LzK8BbJg3weaLo=;
        b=fc63f/H6De/FizY21EQoRgC0goc+DvBMr+3tilRrk+Tba8o65sqZRZ3eZEq3+bYIOr
         RzHp8g0Ixzjb02EdUeyPWOokvvdWAOOz4l6K1rWrhOIBgsHPm4Fx8Dciyl7m5dc801cG
         41wxIniWE8xeytFy3nkTVVQM8m46nVycSvqrcm0tDZEYFhDpW4i5uBdiCgfr4aDapLlt
         /MaGoajFEByWq+OCXX4kkSrqmMV+8sf3JnFUxPgAOrwwyKnh2qVCLjlfktINwujhHvLq
         +brqZ8cItjRKOqzMqrrWx0TC+jrAz+iXZuQVhVMV/4FxAFD0SCkVAhLCJF3ctva5XzOi
         n2fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630695; x=1798235495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CrtgwD70VqHhhRKOdqbzykgF0Lew/LzK8BbJg3weaLo=;
        b=N5prhjtI0pXSsIG7w7S4+5DL0usSVF2zOwyIQRleo297812keD7D8BuMr+rnhLF0b2
         0F3zX7TjqtLyZhlXF+Z6P0np1/3UlFiIvOpRf7uDBXLxqSSRZMot+g6fNHdtk68gXw8N
         W7fXd6qhrgNDPKW+uDiw9LL653Ae8wm2MU4w/l0D+91hDOgcD6bggQJuWGjG2q2ocoFC
         fPrx3NwektQLz3b9NJmzcPE6gKWK4jmUyA4uUm2Z/QM30EmDes7qz+1jJhdTFtLUU6kl
         7h+EZjk56ubKoymgFOu25mAs2c47iXoKa5IeX+6MF1YrrAQ6x4R/M0aJzpx9X1iJTerx
         4d7A==
X-Forwarded-Encrypted: i=1;
 AL+hErE0D4FpkLHSMbOSiZBamKmiEonExCI6RxLAx1G1d07ixKYZ/1tRZNecfRFKus3baBpoY2JPP15b@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHcmkt1E3+Aq3kablFlq6bCMJtAPtMX5clwjOue5qQDJ5RsHJsm
	LT5zr7aN13vspip/FmYIGFJzThf8i+j6s5Pcls9NWIoTP0MryqvEyT+R
X-Gm-Gg: AZFdTZeBHBcoFzOBX7vazPXGhww6T2MZMplzL9JdnAZaJZHgRUvxKnkUY8Aluo96qf1
	IIRV5GLOkHeGOvx7LFCuoYurL6ot3aM/hINj2fwnN406sgnYWXJIpMdzlUNG0PbJTqGI9kOk3QE
	OvwE/DdGvDBFwGOwVRasC1vEMpJ2PGspZTPHoCiOpWZRkf9GUDyz/iUVDp8HeizZYDuNJq5WVdr
	H5symPiBP98Emf7dLiBGaWn/YQII99UsyKx23HN3WbgJUUK/co0461Bwt5RZk8zZGcDdE1tHZbq
	CMmwJhFGy1ieealoxDkjKDtM3HIYjx/l/htNussK8db3TAWJr4tPDCuNSOUGHh9kgPvFNAjKOeh
	tmA87BsCVcgASbwVLO+mE4cpYOz87XHqvNFjvjDZNGGknto3BsSv0JWJSAIa1gh0mj2+bJXb3G7
	TciJd2ZOoa1wF4C5hj36LRLizFUaT06GYOLaQd55LaPFnvBIve0ZbeVrcTuwx5Cj1CDN+t3ifp4
	QNjvMJ3OI1H46H8QFfv3LvHQQy4e86FzKdFfB5kIYysOuN4kj1W8xlucJ2q/VrJ5r02iMV71XOb
	1JHykfxLVhPqOdTjXrFT4iK2dX5eM6/86me7qRtXgHMvvZzDZWYybAA8y59++mgP/eSKeofc/kr
	D5Vk9gW4G3kt3UmvYLRsKP9aifrwZnSVZuSDG34Ru42d4ABb7xXU9pFxgjlIsY8O4PR9h51NeVQ
	1whZAeky2xzEMPf4ITenzf06R8ME/FJQ4/gA==
X-Received: by 2002:a05:6402:42d2:b0:6c4:4db9:1310 with SMTP id
 4fb4d7f45d1cf-6cb34dad20dmr4088238a12.18.1797630695081;
        Fri, 18 Dec 2026 13:51:35 -0800 (PST)
Received: from MacBookPro.lan ([2a10:3781:41a3:0:1d35:2350:642b:1849])
        by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c971a5955fsm3177344a12.27.2026.12.18.13.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:51:33 -0800 (PST)
From: Jan van der Lugt <janlugt@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	nouveau@lists.freedesktop.org
Subject: [PATCH 2/4] drm/nouveau: start GR before reporting GRAPH_UNITS
Date: Fri, 18 Dec 2026 22:50:25 +0100
Message-ID: <20261218215027.21486-3-janlugt@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218215027.21486-1-janlugt@gmail.com>
References: <20261218215027.21486-1-janlugt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailFrom: janlugt@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: N74C4UYCT3Y6GIOEP3ZAIO5AMPYUBIGL
X-Message-ID-Hash: N74C4UYCT3Y6GIOEP3ZAIO5AMPYUBIGL
X-Mailman-Approved-At: Sat, 19 Dec 2026 16:39:32 +0000
CC: Ben Skeggs <bskeggs@nvidia.com>, Dave Airlie <airlied@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thierry Reding <thierry.reding@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-tegra@vger.kernel.org, Jan van der Lugt <janlugt@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/N74C4UYCT3Y6GIOEP3ZAIO5AMPYUBIGL/>
Archived-At: 
 <https://lore.freedesktop.org/20261218215027.21486-3-janlugt@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tegra (seen on GP10B), nvkm_gr_units() returns 0 until the GR engine
has been initialised, which only happens on first use. As a result,
NOUVEAU_GETPARAM_GRAPH_UNITS reports 0 to the first process that asks
after the driver is loaded; later processes get the correct value.

NVK uses this value to size shader local memory. With 0 units, a shader
that needs local memory traps with "SKED: 00001000 [TOTAL_TEMP_SIZE]"
and does not run.

Take a reference on the GR engine while reading the unit count, which
initialises the engine if needed, and drop it afterwards. If there is no
GR engine, keep reporting 0.

Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: as the first process
after loading nouveau, a compute shader using local memory now runs
instead of trapping, and GRAPH_UNITS reads 0x200000201 instead of 0.

The cause was found and this patch and commit message were written with
the help of an AI coding assistant; the testing above was done on real
hardware.

Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_abi16.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_abi16.c b/drivers/gpu/drm/nouveau/nouveau_abi16.c
index edf867c1fdcb..0ce9494f2cec 100644
--- a/drivers/gpu/drm/nouveau/nouveau_abi16.c
+++ b/drivers/gpu/drm/nouveau/nouveau_abi16.c
@@ -305,9 +305,21 @@ nouveau_abi16_ioctl_getparam(ABI16_IOCTL_ARGS)
 	case NOUVEAU_GETPARAM_HAS_PAGEFLIP:
 		getparam->value = 1;
 		break;
-	case NOUVEAU_GETPARAM_GRAPH_UNITS:
-		getparam->value = gr ? nvkm_gr_units(gr) : 0;
+	case NOUVEAU_GETPARAM_GRAPH_UNITS: {
+		struct nvkm_engine *engine;
+
+		if (!gr) {
+			getparam->value = 0;
+			break;
+		}
+
+		engine = nvkm_engine_ref(&gr->engine);
+		if (IS_ERR(engine))
+			return PTR_ERR(engine);
+		getparam->value = nvkm_gr_units(gr);
+		nvkm_engine_unref(&engine);
 		break;
+	}
 	case NOUVEAU_GETPARAM_EXEC_PUSH_MAX: {
 		int ib_max = getparam_dma_ib_max(device);
 
-- 
2.50.1 (Apple Git-155)

