Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FFC606A31D
	for <nouveau@archiver.kernel.org>; Mon, 14 Dec 2026 22:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bg6ul7hC
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 6132D10FB0E;
	Mon, 14 Dec 2026 22:44:02 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 4490B40669;
	Mon, 14 Dec 2026 22:43:57 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797288237;
 b=y8OZ0j9o0dVoMbaG/K5YsSKAEVP8Axv5Voj+WaYJAtDwtbwgGgN0juwgOdLToPM2to/mh
 ML353ntvpTshYluLQCYpKguMVyrV21ww4WpWh+BQK1RsJlt2eHI7J9jqYFBPphcwWy4agWI
 S9CGqeoFYEYlQ+PrdjWitRHWCxROsp2sGwkhTwmiZPxFS5XqX/Z91hO+uAVaB/QTRvCiLov
 jUrQ6rQyp3OqbmMQQHYYBweCdYzIrBhgdFzKFiUwdgHCcbJ2muj9Osy//u4n7vzk4UCfBQW
 2xVUDxqNT97vMuAzdwgvQB+YhJWeMvjr7ko2yTO0h6mNLtFRCjqkvjSfcb5g==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797288237; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=6yi89f+cQbTWwmf31Vq6cbrscXSAjF5iuMhGganhxHA=;
 b=rV06d/GGfVQahr28ehiYCAa26lzXwhonJ35UeL1wAsmqjuAepUWflxHWjJ7HfcbzueSe/
 Hp67Jo9XlqWx0Luhuay9KtcLuDENxDkQJlrE1VU9defbrFIkBIz+bYKtPDXEZvsWgRHEK8o
 fJ6KRTUI/mDAYV3ewxQX/y2h9BU4LZpXAafgvtsly32hxx8HxQBn8Q0Nltb0w08lYYKeadK
 ReESDDlxm4/rytGN8tscOAGsBUza8Nt5K1MQ1zis5H5We8h9mfyf14hLV85hc7OxKtcv/Yi
 W+Uy45+Ob99J58qkjJw//qBHdg77kJuAvdg96ZyePeokHyU8XEjgj7MSypQg==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 20432401C9
	for <nouveau@lists.freedesktop.org>; Mon, 14 Dec 2026 22:43:54 +0000 (UTC)
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com
 [209.85.222.177])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0F2AE10ECB5
	for <nouveau@lists.freedesktop.org>; Mon, 14 Dec 2026 22:43:49 +0000 (UTC)
Received: by mail-qk1-f177.google.com with SMTP id
 af79cd13be357-94caa6bc4d1so19855985a.1
        for <nouveau@lists.freedesktop.org>;
 Mon, 14 Dec 2026 14:43:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288228; cv=none;
        d=google.com; s=arc-20260327;
        b=VqYZRGVhtOHgqKGFluTBQ3ejOpxXQQApV6Oj5X79GPzhC6Z84bRj+hmhV62UXg+TWP
         26uKz7DBoj33yScGsiwkfey9O7oXdM07QMc33W8c6AsJL3D2cgp/FyRi3ew5QVoesozD
         VDHV8N5lOq1uPQg0QVIQfCcaB2QzT0/Bgzv2MNJtFbvEjRbHuB5q8R+hve2sZOefvzHD
         S/rfyUQ/t3brh2R4drMWixZsTxwz5JchfZQY70WnClBAebyG4F73+RB6/crJkGxKDK0r
         sp9vLZQg20u2h8xn18080VuromZ3yjBT18VQGw4lAVsDhq8AUIh8dGyzxKF85Qvj9z+a
         5ktg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6yi89f+cQbTWwmf31Vq6cbrscXSAjF5iuMhGganhxHA=;
        fh=UjjWh8hoX4leXtp8RKvatQ07tpJGvfecl/HFe+H9mKY=;
        b=V4W+NHh+VrW6xjsVPiizcYLPj+B9GOBMQ3slR3QO8f1u+uxGmJc/LYSApD0IK+8pMN
         v7NNxVlWi3EF/+NdYEPuahwQRidVAi5ShtM7gvVOGCFHCuQTsUv/y4nnqyyvWzYD4mpb
         wQHJ43i0AyXxQ/NcJ0KXO1QJK1l6DAfa9j1n6Y7I+sgErq7VC1sqyGx1tROjtsGI9r2+
         3b6LmjhXBTYhTK4RxDTA0QSR/tQ2JApRuGyJX+1d9KQxTXM1yI8WxjLcfVLPZF2tvZX9
         4+JcLCWzFjDFH2ppcnMyqms2nM5Gqv1Houi4QZ3y+4s0cNQcrmELWXkyu7X1+KYl4ZmC
         W+4A==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797288228; x=1797893028;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6yi89f+cQbTWwmf31Vq6cbrscXSAjF5iuMhGganhxHA=;
        b=bg6ul7hCYRO9DOw4lP9zv02KpMZaDIQnmXrOIlgcejhDLcdvXHSAI0Fpfr9G5qJY47
         6ijJxnLeoZ9+vHXh/yZPzP2SliwBNqmEv1aEixUiDT4tmSSD+e4AwWDwirViy63qXVqo
         iXjYTbWAkmf3q/L8ElIVKPrjtwtuwicBdyWjgL9BrU/rTKHvWnjejVVWvoRKVbV/3tAq
         mtbUJCkw+7QjrFKgT1J208oTdZz7b4vMR9hre/LwrYLdhimRvZg7UH1MQfPaz4fKqEuD
         1UBCTkozc6BviiRYv/x6YurKVqwbV5cO46xXEyTAkQITeelzs83+1TyrAqU24BI161Xb
         QXsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288228; x=1797893028;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6yi89f+cQbTWwmf31Vq6cbrscXSAjF5iuMhGganhxHA=;
        b=MP6RfOwrs3FZExmDeuVgvF+e5IgjvgxDQnlc7f3kSE/T+TcEecgnD7kcxveqyc7l55
         vuypkOn/raZokzZixs8jG2CfP4Cxr+NDNX41fFXZOKsxuIfn+8S7AI8yMNPBg9bHiDlE
         72IapLMgMm/s2q5PE1l7XioS1uPpH2Q0gKt+2l84Z4xWefjrV3KkZVkTbiGxS/GmRynl
         mXaAXzPHKLCTvDEBM51r9UDyzwLjARKsiTJuj0dyutGudyMmZe4lAPiz5zXMgMTmycYr
         HY+lxeuh0o2LgalbiUIAxqJM8wrK64PWJll4lLm07HCB7GwlvnG9mx8mFL1nJnGW3hYe
         borQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFrnL3ZH8QlvAF8o0tzjTaV9nA5aJDOU6U1V0sKquzoCvWpnVA6bHILxO/S/YDB+7rUyix3VJU+@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9FMpFTmvLX9/jq2x4pmkSXVqQgVMu8JMQuiVaW331vPpgiSoBz
	E5NEfu1HmWjivdc3O3yKzyoaMFjn2fTLxHQ2nTgKvWXuCCbvvG7OorDFUPTPHWtitWj5U0AG0k/
	MslbRYZJPeNZ4ew5AMq/DHEAoIuAwHkU=
X-Gm-Gg: AZFdTZcQHvaAwd2WYMDNsxfncVQFzcyd5GDXAJWLiBIB/mzp9dVOJrfN641+Z7IP3CG
	9XITPDXWscm+SHpbOnITLiMw5A1MSLvBYgQ5qaJWzx8pE1FjWfQ0ewdxL9cODpztLXWcRNlNzNV
	PrRlShg10lz7tfeoA1ciT9Nop962kssDQYwJOe2xa885jMefHOWiodWqbDimsfYJZThxIQOCMuT
	RXBdjgnqt687xY69Ljx9IpO2oyN4hGa2kq85DbZsjBFqwC21fOw73X7XWRZFurqYMt7QkVt+ZQf
	qIXHv4L2QmX+VN0g09N3j85RX0GbKcF17MG0VuHYgi5XCaHWP1QBGrC6i5ijHmEM97F8LRzBg43
	ByAHgNcRr4KtOwfQOg551dLkJQUD76ZGl0cIb0jqB1h3uAKxxhoCuCzHHuxkd9rZor879RF9cCn
	5NHWJmfs18mgV8xb1nUrcnsFQ=
X-Received: by 2002:a05:620a:f04:b0:94c:9c60:bf42 with SMTP id
 af79cd13be357-94c9c60d207mr576542985a.16.1797288227576; Mon, 14 Dec 2026
 14:43:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214222318.17420-1-mohamedahmedegypt2001@gmail.com>
 <20261214222318.17420-3-mohamedahmedegypt2001@gmail.com>
In-Reply-To: <20261214222318.17420-3-mohamedahmedegypt2001@gmail.com>
From: Dave Airlie <airlied@gmail.com>
Date: Tue, 15 Dec 2026 08:43:35 +1000
X-Gm-Features: Aa3M54p89lpWgTDSPnU0T8La53nb3-s6YzHodx2f4qvyWxU5Xxkb0CVEjOz1zl4
Message-ID: 
 <CAPM=9tyPtsXnmhHW9VqEaZJVHpSc0OqhXO+qqMOXRWEJMu+jOw@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper
 and Blackwell
To: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Message-ID-Hash: 4GDCO7NCSFEGNOIVPSYQNPYZO7EDN2BX
X-Message-ID-Hash: 4GDCO7NCSFEGNOIVPSYQNPYZO7EDN2BX
X-MailFrom: airlied@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Mary Guillemard <mary@mary.zone>, nouveau@lists.freedesktop.org,
 stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/4GDCO7NCSFEGNOIVPSYQNPYZO7EDN2BX/>
Archived-At: 
 <https://lore.freedesktop.org/CAPM=9tyPtsXnmhHW9VqEaZJVHpSc0OqhXO+qqMOXRWEJMu+jOw@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> --- /dev/null
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c
> @@ -0,0 +1,45 @@
> +// SPDX-License-Identifier: MIT
> +#include "gf100.h"
> +
> +#include <nvhw/ref/gh100/pri_nv_xal_ep.h>
> +#include <subdev/gsp.h>
> +#include <subdev/timer.h>
> +
> +static void
> +gh100_bar_flush(struct nvkm_bar *bar)
> +{
> +       struct nvkm_device *device = bar->subdev.device;
> +       unsigned long flags;
> +       u32 token;
> +
> +       spin_lock_irqsave(&bar->lock, flags);
> +       token = nvkm_rd32(device, NV_XAL_EP_UFLUSH_FB_FLUSH) & 0x7fffffff;
> +       nvkm_msec(device, 2000,
> +               u32 done = nvkm_rd32(device, NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED);
> +
> +               if (!(done & BIT(31)) ||
> +                   ((token - (done & 0x7fffffff)) & 0x7fffffff) >
> +                   NV_XAL_EP_MEMOP_MAX_OUTSTANDING)
> +                       break;
> +       );
> +       spin_unlock_irqrestore(&bar->lock, flags);
> +}

I think I'd like this split out like

https://gitlab.freedesktop.org/nouvelles/kernel/-/blob/nouveau-bar-ltc-changes/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c#L44

I also don't think we need the spin lock here, the hw design is suck
that each thread can get it's own token and wait for it independently.

Dave.
