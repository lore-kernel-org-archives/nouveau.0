Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7284A606A32D
	for <nouveau@archiver.kernel.org>; Fri, 18 Dec 2026 22:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YoPABD+N
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5C46F10F262;
	Fri, 18 Dec 2026 22:45:02 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 241864065F;
	Fri, 18 Dec 2026 22:44:57 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797633896;
 b=iDJkfwKTorcO8+Fp50fzP1RMVCSkYO1F20D2q1vrybOxBx5vMTnN+LTKkAkeHbwKoLU43
 JW05d0UYAeAhvUG4xBtzdEtL4/phvpYfoFZWNyUzx80/t+I0j0NmsmWLSd1/7CQhZUOidtq
 zbDeepdeBqGZD2CHemor0iTxjwRmDp2hXVOBXjtJsU+LKcSGah919qcnqOnjgBRWfmLq0o3
 NTYiDiip8ZyPQBjfhFXiYvD4aCn5Cph3wsVVPk4r0gt4aKd23KY1bawMfNt8/o0q8J3tgBC
 YA3j8L4gZrocdOMUyLpRA5sxv8KcSCy2AsS6lqgzQTMjq3JK0cfF0tPz6Gqw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797633896; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=JAwliV5trLVWsCBbb23hgeBPxNDuB1NtDTr+sFkGdyE=;
 b=YXEiba8upDufYiFDg/vR7lVE9kysrygbVGAwX+4OMckFJIB3aRuDgHHypYIgP1qssni/a
 Bo+ZPtEvdqvy8fAmPaK2dEgshM07i2gRKJsfGG2ikllb1fjfUVOSyyxDFN2R842X8QG8VUn
 f/8xmMKJkW8q+F4mkvVHFthzvf98cd5BXxilRFVHoze51tCijU4s9tB/yLzPIkLsbD6FNbQ
 TKVucIO4q8SokQ83WbJy1OlIl+rFRxiq2ebxlM7PutxXoEHHoafjgGdwhEDsEyVKoantorN
 DwlYc8JNfQE1SepybNwx4v/S4qrd54u/1fYiizHc6pBTaLN5tjlk97HJcYvg==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 1925E40348
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 22:44:54 +0000 (UTC)
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com
 [209.85.215.177])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0945410E640
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 22:44:49 +0000 (UTC)
Received: by mail-pg1-f177.google.com with SMTP id
 41be03b00d2f7-ce3cb325425so1099562a12.1
        for <nouveau@lists.freedesktop.org>;
 Fri, 18 Dec 2026 14:44:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797633888; cv=none;
        d=google.com; s=arc-20260327;
        b=gIugRRSwpjSqEtkbazQuuAWJ30WsiMGLtEAflQh5+4x1NsQeI5P5E6PXKvpBySGBt6
         nBzO5nb7xYoIJAsPaaAxUBO5fboC7ImX+8I5m9W0o7grHhgR0zbOwYZt9shQRYsAix2n
         zxJGSnxdV7dM5VcQ5BkX1kw0otUfFCGkrCi7cttozUOMljq9u/BcFyxoVCUncQHZ3N/e
         rQa4QQC+A2Q0CQyB6rYNmRuxRd2rP0JJGQQea69I6FmEvXdPs/VmyrlHNIAgHb5mdIsg
         0Y+GEfK8TIaWT7y7HmQTKXxWMWxTJWkJwFZODULmQN8GjC+Frzm+aXeS0V4tRbQMrGQi
         CmqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JAwliV5trLVWsCBbb23hgeBPxNDuB1NtDTr+sFkGdyE=;
        fh=KIcM46LPcPkqH5U8D2BmnT3MYr/dFapH5ztzflmqrXM=;
        b=onlY+pF4AjIrONBhYyh+CvoqufSzozaGOP2FI0bZmn5M+Tf9pdap2F7RjPr8MviRwI
         Kt+VccEIQ/QRV5jBh1CQarNZf9KhOnvkrGD6dks/6Xr1awGNOERCkj7rw/lcLUh5YsVd
         9picNNiHpf1RdFoTr06v26yQi8APyeuGxtxGDTnK7p8rpTxYU/uFwIP7Ltutfqf8aP81
         Lf2pfjoQB7tQrcD52Vfggp+/QT+nuA7L2GzE12oJewJ6DNIrUdEli5W/0Jx5k13paaOk
         1LboRuD7lZX1M2kW6ON5WLu8LDKXeS+9Dmq3BIHLYYMMKzpzUItLLryMW417W0Sq3Dnd
         xzPg==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797633888; x=1798238688;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JAwliV5trLVWsCBbb23hgeBPxNDuB1NtDTr+sFkGdyE=;
        b=YoPABD+NIlAiBmICYIa7eqneYk6C4fWgt6Faj/XDhEZwpN2xTpWao/GaBIFyhan/+U
         Hjg3oFlCFp5t51d4YguiQ7KOgit9bWE/e0ZVoRSD5yzjfCy6SjzVMrZyVCWEk1Zi6X+8
         lm71J5UJRykeEEq87MIZhbjYEF4kHn8C6beZHxwUy2BDdxcjRyt6E34uXrE3yVtylXoO
         Y6TXtFVrCUs3BbnGkOr5+fO9TYNRNUb6lo06/3b+mfHJWau2r+Hm/DoHdkxTlcHC1QG0
         IZiLxNw+/isT2VAZcFmR7PhIdIWZBKhxEaSoYsUggGfKbhBRFphgoZ/y93dnBXdWtrMS
         0TRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797633888; x=1798238688;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JAwliV5trLVWsCBbb23hgeBPxNDuB1NtDTr+sFkGdyE=;
        b=uuVnAt2HtpFBKN6pKYCEOiHS1t1p198NSDFdRJ+kNzOY29yHNzFCveZPLU7R9xzTc8
         zc9BGBr1aWpZcycpnDI6MUGUxaJDNxuVY6BA6Y0s+VYVlF1em+vxv9Kkob6HKHtLUnHd
         ZPPv0buRS6U3JFI0cs6iorRMZeckNNZ7LSAHUE5TlUk5oOumNLLyN2l7a80iy1iALErv
         vCs85radxyrF9sGPKGJKifJdzdeSmwK4ysAc8hCSmzjiffw0vkwWrVMEdn1stEi/yeeZ
         5Kbni2PqJmDBb/Fp5VYTqtNVZgkwkIe/Rwfg+xSwSJc8VU+A08nMIJLgydEEoP99d/lU
         M2jA==
X-Forwarded-Encrypted: i=1;
 AL+hErHaesOUSTDMtpZrAO6cdOYvAJLPHabny84H8fXFakIzHWxOLcArQXnnLBPWfMjAeShsTnxDs/G1@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGTLgUsFigRU91NUePGto/+q5PdQnK0mnAC+hMVwrN7MCg6ccD2
	pZ+Egja/5vyE/+Hu9ivYQ+xzZwUkY8bokD3Za1QkGZrzxluVBhoX6S22cNABFN0NhIEFEE/FBC5
	4f2xBgmTknUD09uLFGteSuDOFbpfIhZo=
X-Gm-Gg: AZFdTZcMc/W7GYayzZs3QhyG6HCJEHIYlkm5eVUJLcgXqsc4QPSS2FG+pop5cOUng0P
	jZZnvH64DzRfIBQpHUwImspu0clFplmI4xhi8WtPIDMR1NJiOg9UMPWn5J85VtLjrD52Nl/xoKc
	zl3IlpDH0Oem5o0sBBareeLjrBJQVqqo+E8XlFgCd43ELsNHu/hG8LEGs6Wdku6hFnfueb/wRlk
	1LwX/9YlYROHIQLY5D2jSgDU/YXS903nWESNpshYoyItnO/l1wqZMQ/+HAehGuprQQzWsA4jZD+
	9qbUA6WgdEnIqfRg2VmMPpvipc3TjKmC5L5ScrbEOImwjcqTPr42IJKLdS3QT+DAiwK7HOgaYLK
	9pX62MI4aCiskBB1cVlOxyZDj3hWbfyxTp0BSwxblD9konzDm0pxftgHs3wL+Y94oLAOznesKNK
	DnhHsd5gNQejU716wbiaBlx5g2JQtK7Bl7Jo09xrHOJAnUY2KzjuiWnniIBU0vv5n7
X-Received: by 2002:a05:6300:210d:b0:3f8:e0d0:1de3 with SMTP id
 adf61e73a8af0-42cb777ce59mr44500637.46.1797633888392; Fri, 18 Dec 2026
 14:44:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218215027.21486-1-janlugt@gmail.com>
 <20261218215027.21486-4-janlugt@gmail.com>
In-Reply-To: <20261218215027.21486-4-janlugt@gmail.com>
From: Dave Airlie <airlied@gmail.com>
Date: Sat, 19 Dec 2026 08:44:33 +1000
X-Gm-Features: Aa3M54oq7ci0id01RhlM1DhxKdhbIdR-quc-mrpHCcaBLeg8c-tpaapB2UOPyuc
Message-ID: 
 <CAPM=9tz9hMPg1RHcvgVZuRLwvwqTWqcdcs9e=x0mwtksn24VoQ@mail.gmail.com>
Subject: Re: [PATCH 3/4] drm/nouveau: don't wait for idle when a BO gets its
 first backing
To: Jan van der Lugt <janlugt@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Message-ID-Hash: W3AY7GE7Z4JKAAK74UASP2JVSJJTIQDS
X-Message-ID-Hash: W3AY7GE7Z4JKAAK74UASP2JVSJJTIQDS
X-MailFrom: airlied@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Danilo Krummrich <dakr@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>,
 nouveau@lists.freedesktop.org, Dave Airlie <airlied@redhat.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-tegra@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/W3AY7GE7Z4JKAAK74UASP2JVSJJTIQDS/>
Archived-At: 
 <https://lore.freedesktop.org/CAPM=9tz9hMPg1RHcvgVZuRLwvwqTWqcdcs9e=x0mwtksn24VoQ@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

At least this one we've had patches on the list in the last week for this

https://lore.kernel.org/nouveau/20261217-nouveau-bo-wait-v5-0-17adcaaedddc@redhat.com/T/#t

Dave.


On Sat, 19 Dec 2026 at 07:51, Jan van der Lugt <janlugt@gmail.com> wrote:
>
> Since commit b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI"),
> buffers created with NOUVEAU_GEM_DOMAIN_NO_SHARE use the VM's
> reservation object, which also holds the fences of all GPU work
> submitted in that VM. nouveau_bo_move() calls ttm_bo_wait_ctx()
> unconditionally, so moving such a buffer waits for all outstanding GPU
> work in the VM, even when nothing on the GPU can be using the buffer:
> when it has no backing memory yet, or when it moves from SYSTEM to TT.
>
> ttm_bo_wait_ctx() gives up after 15 seconds and returns -EBUSY. While a
> long-running job is in flight, creating a new buffer therefore fails,
> and userspace sees an out-of-memory error (VK_ERROR_OUT_OF_DEVICE_MEMORY
> in NVK).
>
> Skip the wait when the buffer has no previous placement, or when it
> moves out of SYSTEM placement into TT or has no pages allocated yet. In
> those cases the GPU cannot have pending accesses to the buffer's memory.
>
> Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: a llama.cpp
> benchmark whose compute jobs run for more than 15 seconds failed with
> VK_ERROR_OUT_OF_DEVICE_MEMORY; with this patch it completes.
>
> The cause was found and this patch and commit message were written with
> the help of an AI coding assistant; the testing above was done on real
> hardware.
>
> Fixes: b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI")
> Cc: stable@vger.kernel.org # v6.6+
> Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
> ---
>  drivers/gpu/drm/nouveau/nouveau_bo.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
> index 6dcb92575eb4..a5bfeac0870b 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_bo.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
> @@ -1162,9 +1162,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
>
>         drm_gpuvm_bo_gem_evict(obj, evict);
>         nouveau_bo_move_ntfy(bo, new_reg);
> -       ret = ttm_bo_wait_ctx(bo, ctx);
> -       if (ret)
> -               goto out_ntfy;
> +       if (old_reg && !(old_reg->mem_type == TTM_PL_SYSTEM &&
> +                        (!bo->ttm || new_reg->mem_type == TTM_PL_TT))) {
> +               ret = ttm_bo_wait_ctx(bo, ctx);
> +               if (ret)
> +                       goto out_ntfy;
> +       }
>
>         if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
>                 ret = nouveau_bo_vm_bind(bo, new_reg, &new_tile);
> --
> 2.50.1 (Apple Git-155)
>
