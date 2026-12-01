Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40D8606A31A
	for <nouveau@archiver.kernel.org>; Tue,  1 Dec 2026 03:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ME+fXiD8
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id BA52710E4DD;
	Tue,  1 Dec 2026 03:50:04 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 92FB640483;
	Tue, 01 Dec 2026 03:49:59 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796096999;
 b=uEQaSg6H31Ba8TrGnhh52tbpujjTAc4kLBEiGX+uTMECmnOXzqMJjDnHWaupovmUZI6tH
 EV8CQKw/cAiFlHRqcXZD+MNUWKwTENlwjKVyg23uZLuTNGekDoo2J8Rqkm4dj+5z4FNpkWT
 inEWLuyHxJXlXydT8W0hI81sYaPCRjouUosOe398fh5TeZkdPk9XgmjM/opz7QPeao1oXp5
 p97LacEPynV5og58ginyS9LTjSXSGfX404sz2/G3wDQ/xRYv0/vCQxhQ0rosLx2d1NPvLQZ
 dyZlFY+yx7Prtr8GX+qk4M6JeuqGXZWNIgl3t5VBjTpRizA/JUSsS4ZKQr6w==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796096999; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=6SUd7fe7aW6UcSm2HFPLUxdPwUo12jpcW/SR1ancVtA=;
 b=ny2dcioIX0sFkYb5UKM86VBwja2STrOToGzNggtLlCBQp4Z8Kc80U02g0cKR7Ml9+OkXa
 OLNnxOD9gFg53FjgmeNGKT6lX7aGN775wvoDaw8Abw5D5yjn4z+HA4TzJdJ2uA/qUKsalIS
 /jC7gF7fnHcR1DkXLx25ZOdVaCs0bC9B7z+j5YF7/+m1De45yqGeAY3X8/HVv3+Rq38PsQb
 RAL19bg3rO/YM0a6bUt7RnXWP6oKvRonqOOKbn46ggGlQyw9t7JejbLWHdfFBhQg7gQHY0e
 l3KVZTIPvT6aiEGK1v5B025jEBo0ZTPMVkNAD6lZ/IER4AeZK/mhBSxhvaSw==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 490C840382
	for <nouveau@lists.freedesktop.org>; Tue, 01 Dec 2026 03:49:56 +0000 (UTC)
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com
 [209.85.160.172])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 30AB410E166
	for <nouveau@lists.freedesktop.org>; Tue,  1 Dec 2026 03:49:51 +0000 (UTC)
Received: by mail-qt1-f172.google.com with SMTP id
 d75a77b69052e-5361e313e63so157412161cf.3
        for <nouveau@lists.freedesktop.org>;
 Mon, 30 Nov 2026 19:49:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796096990; cv=none;
        d=google.com; s=arc-20260327;
        b=ibo5iOgvYO+R5cxLcdKD6rtf4PWWto+knt42W5JFI1JwL+UvwZDwui09AJQTcsqiqd
         EgiqNwXwj3mQS7eBtpxmbyWrhd9VoSYtlaOSX6liUXPi4SC8HvKXAp6s7KKQL7OTh9Gf
         T4f8+SR7yi0ZydVWfkCFymOQfdz9s3zIHRLGuI4OhtnudB777dctpYbe61rcQbiYccZb
         NUpcZhbHZW9wV/nZ7SvDpbwQRLy9EKO48+wCwuMFw8EStyBpyR6eYCNwa1O6KnxcsFU4
         74WsYbauX6O3CjK8xBGcAw6oLAdDagyJDgGUw27R86s863PsPY/gFrOXlJrUt4hxmYvx
         4png==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6SUd7fe7aW6UcSm2HFPLUxdPwUo12jpcW/SR1ancVtA=;
        fh=SGbhaV7mdUZCfSoEaA5ppO2zpX40UhQNtzTIaCrmqdI=;
        b=lv7BVkUI6kLWuU46fdgqtD5wBes9n/FkxgJ13jl5sG//+uSIzL9cz3iKMBCIS0Lw1H
         j3DL/gyAGhOOgpmzk6g7KAmq9NAcAbPTnCoh+AT0S+IQbvWOLhyuXOHgWGk1eHfY2eEa
         09QbYLOo4cXLgYpUrRoX9rhWMPKQYVrJQdzRVyC605qc42UtXREIWCK53aKBzV0EWMdC
         8z4upBHewcNP9ILrURIYIVJr53ew89Nmf6Rf+qnrb9Ie1LO0Vh11tRYEgPWwOs8lbiod
         Azf0uB79sk4NAfiwnv5W4/aP5+QDsw5BGcDUQ6WYaed4K/hxAMUpcK3OE6W/x18sxiv0
         7HBw==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796096990; x=1796701790;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6SUd7fe7aW6UcSm2HFPLUxdPwUo12jpcW/SR1ancVtA=;
        b=ME+fXiD8NUodl7WYfUuUY1+RClSowWV0OmHh8zBgklyTKGTFbn39jXMM8qJUfclg15
         pWAo15k61/Cpa5Ie3Rjwh1Ftk5GF5HmJHslhbnrhiZ8txW2JibonsZb1QZlvtakdlYJ/
         SkDSGjE+q1nSeZgNBzo+ns4kxEoQ1f66LHwOH3xV+6/KlbOvWUnd8DIIZOSOiLGlJGBb
         gxf9BKM82lNbTD/e1Ya5KsxQIitx1OLRQOkUDgoFB+FGW/UHkigh7/4iq6pS0KJhwIPo
         1rDEeedtn3zJFT5axlLTY3L9VWbnDDjbW47hKcUvmgsLevo9OOv3GAizTtSoTPBrijhm
         3l2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796096990; x=1796701790;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6SUd7fe7aW6UcSm2HFPLUxdPwUo12jpcW/SR1ancVtA=;
        b=YeeDl5vfvUtiQ8y2Vsk9ihpW2fZ/30oDamV+Cq7cnmmb/Q5seKriT3KKPc3cjfTtV+
         du1V2D6gttHRpWPD3lpAAtkElvZRGuQHoPmLVWRy3F9FFlw5xOjXQ1orEvpQ6oBwJNkv
         dq4Ku03yimDpQhqlnHLN8dCSwLzn9qft12/gpOufqHspQAVxng1p5HsmEccKYIjuWDcD
         PP/HEi6OiGUtKgZjbXzEKVusbElATnHF1qxUWJtQdQfqRuUEuLCi/kjiS9dwPu4HuYEi
         +SagMUamnGx0Rw96jeWiMuYK7+e9J73TjvGLBNMZu3FQb5PXIK/CgSdx4IQ/AV+D82KV
         /IWg==
X-Forwarded-Encrypted: i=1;
 AL+hErE88EjdKZ9XBUZ4ULHw8x4JOkqsGPzGSirc97c97FcQEmEBKCuM0hkQFDL3jQT45n20TtXL65Ep@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8x96MMfy3/tHiPeItDRRNW662IMbIs8O9cX/VrRMpsdmoll44m
	RdWgZrGke+NWlMgIim2uoME1s6mNjsOIWWt1eykV7cg6x0yPdJTa7KsQ/+TZ6nTLHperNdiRMgg
	bDyAwK8gpJXaEarMkX1KpsbUQhsjxoLY=
X-Gm-Gg: AZFdTZcpnTeY7kpTwt3qw5ChZTyS71ng+wrO566oHvTGs0m76MHHKUZBjm3HiJL94ks
	7ghHQcYZQiJX0XDlwPGJnXAVuFG704x2F1kbkT6IMUtF97I4ekfHZ3yVgJqw6EDHGybWFdToFAJ
	pksrEu2X54yNnchTfDQgvrpxlz+FCUSv/PoGsYRJmBnh+LEEklmA4xFDukua0/Mw63rEA51Kr4L
	7oTEX5TOeiBSH68sF9WmLUqKO4SaxdYDBIMaKG1XLGoDKdZvPtyB19uy6XVzwObG167ZFE8bDO7
	OZxRLgwcJwJsGxz2mDdkhhbdczLwS2Ax6QTKeFSlEFEgPbajG8iQCuWoSj1pM3VTf+gAWvro62D
	dq8EzR+XG9hArnbBkuvWgAZw9tahm0GOx3726yVk8qcFCSrxyv/xSQCw7GFLQ2pFXj02YvqKJsP
	P4+ch/sfPopF85dwtotv+MUQ==
X-Received: by 2002:a05:622a:5916:b0:536:5004:6347 with SMTP id
 d75a77b69052e-55d769e11c6mr651794931cf.25.1796096990005; Mon, 30 Nov 2026
 19:49:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130224525.188618-1-lyude.paul@maintainer.cc>
In-Reply-To: <20261130224525.188618-1-lyude.paul@maintainer.cc>
From: Dave Airlie <airlied@gmail.com>
Date: Tue, 1 Dec 2026 13:49:38 +1000
X-Gm-Features: Aa3M54oaNW_NliOALc7IwlUNBqBOG-vfiQMMw8MKjYgfHyz1DT0lzoZ5YxGR_YM
Message-ID: 
 <CAPM=9twjcT-eZpfSoZP_2Z+Nsbr+Zfmu2OW+SUSH=5Y+zuJ_PA@mail.gmail.com>
Subject: Re: [PATCH] drm/nouveau: Update my email in MAINTAINERS
To: Lyude Paul <lyude.paul@maintainer.cc>
Content-Type: text/plain; charset="UTF-8"
Message-ID-Hash: DECOWMEZJVLWPUGOBZPNGDXGVQ54STUS
X-Message-ID-Hash: DECOWMEZJVLWPUGOBZPNGDXGVQ54STUS
X-MailFrom: airlied@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/DECOWMEZJVLWPUGOBZPNGDXGVQ54STUS/>
Archived-At: 
 <https://lore.freedesktop.org/CAPM=9twjcT-eZpfSoZP_2Z+Nsbr+Zfmu2OW+SUSH=5Y+zuJ_PA@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 at 08:51, Lyude Paul <lyude.paul@maintainer.cc> wrote:
>
> I'm not using my Red Hat email for patch submission or review anymore, so
> let's update this now that my maintainer.cc address is finally working.
>
> Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>

Reviewed-by: Dave Airlie <airlied@redhat.com>
> ---
>  MAINTAINERS | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 0afa391498d0e..9965093264303 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -8574,7 +8574,7 @@ F:        Documentation/devicetree/bindings/display/panel/novatek,nt51021.yaml
>  F:     drivers/gpu/drm/panel/panel-novatek-nt51021.c
>
>  DRM DRIVER FOR NVIDIA GEFORCE/QUADRO GPUS
> -M:     Lyude Paul <lyude@redhat.com>
> +M:     Lyude Paul <lyude.paul@maintainer.cc>
>  M:     Danilo Krummrich <dakr@kernel.org>
>  L:     dri-devel@lists.freedesktop.org
>  L:     nouveau@lists.freedesktop.org
>
> base-commit: 89e6c97edc99949b51aad91072caf61b07bfde66

> --
> 2.56.1
>
