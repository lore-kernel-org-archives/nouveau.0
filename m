Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA46606A32F
	for <nouveau@archiver.kernel.org>; Sat, 19 Dec 2026 16:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7rjeblt
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 160DE10F35D;
	Sat, 19 Dec 2026 16:39:46 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id CA4EA409A7;
	Sat, 19 Dec 2026 16:39:36 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797698376;
 b=UxO+yep+UO0Sxx5580G/xOReWR0HUW0mFk/E5u0JXer7y23PUckBoOYJcjD/+RK/0MgkO
 Mi3SM0n96lg9mcdIQWVr2yFMKYWlIQrKdcItcAQNBHOfyYlFvKFjNKuvyNSs439qExDnwJc
 MKicm0QHNF7CMDGzcZ9BnBx9P5rW8qctsbdcBCa773M/Be57HrGyisnP6nx0C7WBrZHsP0e
 0bEMgaMXcUBmDXxysmgzLoCyYrx6mjyNAdxlj7cRZu6gaNz99qUkYlCURZXpZL+4F9xD3li
 Ikf49FKWH5TbYNifHPx9lnN3sqS/YwIptb0COE4i6raTMhoUKbGliDC/4HDg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797698376; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=0d3KsHvYkLZek4kURn43K3EXk3+jIJIDQ/IPKtv33Ts=;
 b=SMHb+wXyE102wQGO7axULjw0EC+07mJtpb9fAaeksSBzRCfy6s0pB4wjvH3qsz5J4HPUt
 6EmGBKSC5S0Zl3mTuFxgl8gyzXSxfl+VQBgU9Wo97IfxBVTEFCgdv05DLjGbtySg+eeKPPh
 wMmtBZ+7sYxHGfncPTcykgmPf28SIEgvyEPJ24dTQ5pJ8KG+jeEsa+Hb2LuziTALn7HjqVV
 bTAPWONkHtT2EQf/B+tjAJG9gPeiRaCcIgdJYtpMuKCNWNZTJFUOIRvcnYB1rI3MXmvkMVw
 o+jUYdUsxL3shxOMEMCSjLRbfNFqXlX+Y8HCXzpn4whTljoP2wR4vZQZrCBQ==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id DBD9740348
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 22:51:24 +0000 (UTC)
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com
 [209.85.128.171])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C7C6510E60F
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 22:51:19 +0000 (UTC)
Received: by mail-yw1-f171.google.com with SMTP id
 00721157ae682-8b4efdc8c20so18756607b3.1
        for <nouveau@lists.freedesktop.org>;
 Fri, 18 Dec 2026 14:51:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797634279; cv=none;
        d=google.com; s=arc-20260327;
        b=CGMnIINA7hLO1xgt6B++8M7WwnYGQMSCwsBHefaFqNse2JUu4E8eJL7j/xh/hlw18x
         v0k632/vV1d9lJ3IR+EAUTVdsIVUSwq0hUfl71VGLUiEIWQwD5ISvFwiJRngmICQBNrj
         VxkHdiRiAjSacDjXlb7dAHFoTiUjiwbOValp3MaqG4rdVygvjNQxauwyRvsANIEQEOx1
         FBVHuPQi7VeyuUv3u7x2dioR/ocXfXnSZ1tiB5manU5W8xA4F6kB/+dWsVUbVE4fanAq
         8h9ytMjEiDA0OF3c0o7SGhDwW2T4z37ZtAONms63Nt6Qnr2ut3fUPNFVtutvV2nej79V
         KlLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0d3KsHvYkLZek4kURn43K3EXk3+jIJIDQ/IPKtv33Ts=;
        fh=aYREP7AruuZV9QliMtdZ5fMItlwBqwzm9J9PBc2jxxs=;
        b=JH7NqiBtuDS9LXhbqTXRKTvgMs1l/3YaEQ3TH0BfNFzQC6gMpFdOVgcmy+yYo0YVWA
         m97l8QCFh1CI/ynxt2BiZkujBv8JJsV3B846L26yYhCBv6ZThER8WhEK9+Euv9Hubsee
         9bNgYP8b9fLkplhJEj8EakxqD2/I9b8bS3SFvLsfrm0ePLjbdxd4Jh/oBvv98UN2dnh+
         K2/munvr7Y1DTeGAoZAbHKdv9XEZz3B6wzZ5SFRNKANEXPe9JpevKNq4wRr/GbyrjgkW
         fJxsaCO6MYQEKK3WvjxbkzM9sf7uZXiKyJjgqBM6KOW89tZtR63rakWLxSClLDnAAzVe
         AbEA==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797634279; x=1798239079;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0d3KsHvYkLZek4kURn43K3EXk3+jIJIDQ/IPKtv33Ts=;
        b=p7rjeblttjDnI66Od3G17UWHIxfgEDU83Fw7Rw9fhfsrqR5Bf7GX6BvGDKjykaTvxH
         I6cCIMtXDEThzP8pOt+XKlCI0ImkcSAnBpyp8oNutRX/hp54uInY93gynvophONuVK5p
         dveD5dSr5L7mVEC42IS33KxtZJRwXQOgbpNM+8HMgSWRQUHq60akr63WJMw+tyCijv5Q
         bYhRyTgQeUDuTImUxnsSYPQDzpDss71cOCefeKlWDVxmBO2oe99JA0ASePengkHiie3k
         7Xuq/5Su80Gl5Df0pOpAq7JOLh33EvMc03TyFL/aMjBDw/5bhhlZLA1A9qK7HShV6Y4/
         1/Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797634279; x=1798239079;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0d3KsHvYkLZek4kURn43K3EXk3+jIJIDQ/IPKtv33Ts=;
        b=XBMvcd+TxwhqRGiohkYTRQwZgUDJBWj56QaGR0JDB8/tyPfOVDBJCylW4frJpcSQH2
         HhywJE5+O8BfCP69ThBfLpkr7fw6p9q92UxScpRpHaUoek/mSxdL8WMWkYBVxIsAOJsV
         J83IC4C9T5Ph1mVWBbNCfGUUBT6HR9tdtI7Ckwuh1qDSVM4vsnYZkI0vTPGB+oQAnlVM
         tUFk4qSNepOWzl0V69IzO3CVThKf0gT3J5yfA5dY1UOwn29GqECWo40aBmipLct3vBgk
         mPuy8eHNFD1stj+XiWjM/uLuJQMre9P/3eBbgjQYcofs1UB5xbe3xDnSMjNR5a0o5Qcd
         1zTw==
X-Forwarded-Encrypted: i=1;
 AL+hErHGr9ilP/gAJy8rEiAVqoerhCGSz7HZEU/Qg51iLCSbyIOgmBwYCH1/RY6Ab7NL/xPAmim25z3P@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFrBkfIKGmL+q9PjORuTXNs/DP+x6MCQRufGVyVod84dCOn0Vyh
	ymzYklkc2p8cf9nUQmeB/QIX2hrabr9Fv5XNZBtvdMXXy7FHlc+HT5ttFsZpeIfZfleMzc/3Y5b
	0RSZWkFlcO3rBJKjp53yu0G4Yah6dBrY=
X-Gm-Gg: AZFdTZeEfl6p4CoZSZSTs2yQx/yua4YPkjN9eyA8wNYlYk++F3D8YlOne4OTzW0iw8m
	2mliJJR8vR4eeTEvZlU923kgKGaPErparDK72slUlk95+SMiaibbsfiTL65oHI5u6Nxcd4MDbPE
	DGTqv2dMhmqAZoPuvCmmFdVhzSMAV55h4/BAZg0vu5flRnDtjKcBCb3UMEYhQjm5HVz/WWJrN1M
	Z/NiveFkr0NFIGJeUUmZQYc+k30Cd2ZAUpovaFjMXilQYzmXZfBi3/JQKNujt7IXlFAKSX0e7hi
	o9RYznjqO50HzvDHZFxT/QovYNZlAuJlZFVy4eIV2OqSwZGusUaHDslQZNB9BF87mpg7qHuMB++
	mRomr09i6IbgrTh2pzLROzblEinCqHB/mal1eOt/4IUPyWUdfLCWEeAYpzeEP/glXPTtLWil+0x
	wXJBWORSjl5MjAFHymFeC2MFdchLkYWImZ/O3sy3ZHNKCOVufqUCiO0XKQMMm6Z01ba40i+k6Uy
	Q/X3+Zs3UqjtC/3UiPipmktE4lK6eKHuQwNODixKDG1EnjBA6Ar9pAelDg=
X-Received: by 2002:a05:690c:e189:10b0:8b8:e345:7378 with SMTP id
 00721157ae682-8b8e3457563mr286237b3.35.1797634278566; Fri, 18 Dec 2026
 14:51:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218215027.21486-1-janlugt@gmail.com>
 <20261218215027.21486-4-janlugt@gmail.com>
 <CAPM=9tz9hMPg1RHcvgVZuRLwvwqTWqcdcs9e=x0mwtksn24VoQ@mail.gmail.com>
In-Reply-To: 
 <CAPM=9tz9hMPg1RHcvgVZuRLwvwqTWqcdcs9e=x0mwtksn24VoQ@mail.gmail.com>
From: Jan van der Lugt <janlugt@gmail.com>
Date: Fri, 18 Dec 2026 23:51:07 +0100
X-Gm-Features: Aa3M54oeoYXJRiEuNlzaMnR8NXinI3oE2tCJpk_WLbttm29i3rlnZwt1gFFxIc0
Message-ID: 
 <CAMOYj4BttKAYVGV07EV_TsMepuGCNeF5zOcJNfV3baZTKMgzNA@mail.gmail.com>
Subject: Re: [PATCH 3/4] drm/nouveau: don't wait for idle when a BO gets its
 first backing
To: Dave Airlie <airlied@gmail.com>
Content-Type: multipart/alternative; boundary="0000000000009c2e320662f058c1"
X-MailFrom: janlugt@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: CTJEV6IW2DWZUEIHE5KTQCE6N64CXOYI
X-Message-ID-Hash: CTJEV6IW2DWZUEIHE5KTQCE6N64CXOYI
X-Mailman-Approved-At: Sat, 19 Dec 2026 16:39:32 +0000
CC: Danilo Krummrich <dakr@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>,
 nouveau@lists.freedesktop.org, Dave Airlie <airlied@redhat.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-tegra@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/CTJEV6IW2DWZUEIHE5KTQCE6N64CXOYI/>
Archived-At: 
 <https://lore.freedesktop.org/CAMOYj4BttKAYVGV07EV_TsMepuGCNeF5zOcJNfV3baZTKMgzNA@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000009c2e320662f058c1
Content-Type: text/plain; charset="UTF-8"

Great! I worked on this last week, when that patch wasn't posted yet, but I
probably would have missed it anyway until it would've been merged :-)
Assuming that patch goes through, mine can be dropped.

On Fri, 18 Dec 2026 at 23:44, Dave Airlie <airlied@gmail.com> wrote:

> At least this one we've had patches on the list in the last week for this
>
>
> https://lore.kernel.org/nouveau/20261217-nouveau-bo-wait-v5-0-17adcaaedddc@redhat.com/T/#t
>
> Dave.
>
>
> On Sat, 19 Dec 2026 at 07:51, Jan van der Lugt <janlugt@gmail.com> wrote:
> >
> > Since commit b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI"),
> > buffers created with NOUVEAU_GEM_DOMAIN_NO_SHARE use the VM's
> > reservation object, which also holds the fences of all GPU work
> > submitted in that VM. nouveau_bo_move() calls ttm_bo_wait_ctx()
> > unconditionally, so moving such a buffer waits for all outstanding GPU
> > work in the VM, even when nothing on the GPU can be using the buffer:
> > when it has no backing memory yet, or when it moves from SYSTEM to TT.
> >
> > ttm_bo_wait_ctx() gives up after 15 seconds and returns -EBUSY. While a
> > long-running job is in flight, creating a new buffer therefore fails,
> > and userspace sees an out-of-memory error (VK_ERROR_OUT_OF_DEVICE_MEMORY
> > in NVK).
> >
> > Skip the wait when the buffer has no previous placement, or when it
> > moves out of SYSTEM placement into TT or has no pages allocated yet. In
> > those cases the GPU cannot have pending accesses to the buffer's memory.
> >
> > Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: a llama.cpp
> > benchmark whose compute jobs run for more than 15 seconds failed with
> > VK_ERROR_OUT_OF_DEVICE_MEMORY; with this patch it completes.
> >
> > The cause was found and this patch and commit message were written with
> > the help of an AI coding assistant; the testing above was done on real
> > hardware.
> >
> > Fixes: b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI")
> > Cc: stable@vger.kernel.org # v6.6+
> > Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
> > ---
> >  drivers/gpu/drm/nouveau/nouveau_bo.c | 9 ++++++---
> >  1 file changed, 6 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c
> b/drivers/gpu/drm/nouveau/nouveau_bo.c
> > index 6dcb92575eb4..a5bfeac0870b 100644
> > --- a/drivers/gpu/drm/nouveau/nouveau_bo.c
> > +++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
> > @@ -1162,9 +1162,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo,
> bool evict,
> >
> >         drm_gpuvm_bo_gem_evict(obj, evict);
> >         nouveau_bo_move_ntfy(bo, new_reg);
> > -       ret = ttm_bo_wait_ctx(bo, ctx);
> > -       if (ret)
> > -               goto out_ntfy;
> > +       if (old_reg && !(old_reg->mem_type == TTM_PL_SYSTEM &&
> > +                        (!bo->ttm || new_reg->mem_type == TTM_PL_TT))) {
> > +               ret = ttm_bo_wait_ctx(bo, ctx);
> > +               if (ret)
> > +                       goto out_ntfy;
> > +       }
> >
> >         if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
> >                 ret = nouveau_bo_vm_bind(bo, new_reg, &new_tile);
> > --
> > 2.50.1 (Apple Git-155)
> >
>

--0000000000009c2e320662f058c1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Great! I worked on this last week, when that patch wasn&#3=
9;t posted yet, but I probably would have missed it anyway until it would&#=
39;ve been merged :-) Assuming that patch goes through, mine can be dropped=
.</div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr=
" class=3D"gmail_attr">On Fri, 18 Dec 2026 at 23:44, Dave Airlie &lt;<a hre=
f=3D"mailto:airlied@gmail.com">airlied@gmail.com</a>&gt; wrote:<br></div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-le=
ft:1px solid rgb(204,204,204);padding-left:1ex">At least this one we&#39;ve=
 had patches on the list in the last week for this<br>
<br>
<a href=3D"https://lore.kernel.org/nouveau/20261217-nouveau-bo-wait-v5-0-17=
adcaaedddc@redhat.com/T/#t" rel=3D"noreferrer" target=3D"_blank">https://lo=
re.kernel.org/nouveau/20261217-nouveau-bo-wait-v5-0-17adcaaedddc@redhat.com=
/T/#t</a><br>
<br>
Dave.<br>
<br>
<br>
On Sat, 19 Dec 2026 at 07:51, Jan van der Lugt &lt;<a href=3D"mailto:janlug=
t@gmail.com" target=3D"_blank">janlugt@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; Since commit b88baab82871 (&quot;drm/nouveau: implement new VM_BIND uA=
PI&quot;),<br>
&gt; buffers created with NOUVEAU_GEM_DOMAIN_NO_SHARE use the VM&#39;s<br>
&gt; reservation object, which also holds the fences of all GPU work<br>
&gt; submitted in that VM. nouveau_bo_move() calls ttm_bo_wait_ctx()<br>
&gt; unconditionally, so moving such a buffer waits for all outstanding GPU=
<br>
&gt; work in the VM, even when nothing on the GPU can be using the buffer:<=
br>
&gt; when it has no backing memory yet, or when it moves from SYSTEM to TT.=
<br>
&gt;<br>
&gt; ttm_bo_wait_ctx() gives up after 15 seconds and returns -EBUSY. While =
a<br>
&gt; long-running job is in flight, creating a new buffer therefore fails,<=
br>
&gt; and userspace sees an out-of-memory error (VK_ERROR_OUT_OF_DEVICE_MEMO=
RY<br>
&gt; in NVK).<br>
&gt;<br>
&gt; Skip the wait when the buffer has no previous placement, or when it<br=
>
&gt; moves out of SYSTEM placement into TT or has no pages allocated yet. I=
n<br>
&gt; those cases the GPU cannot have pending accesses to the buffer&#39;s m=
emory.<br>
&gt;<br>
&gt; Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: a llama.cpp<br>
&gt; benchmark whose compute jobs run for more than 15 seconds failed with<=
br>
&gt; VK_ERROR_OUT_OF_DEVICE_MEMORY; with this patch it completes.<br>
&gt;<br>
&gt; The cause was found and this patch and commit message were written wit=
h<br>
&gt; the help of an AI coding assistant; the testing above was done on real=
<br>
&gt; hardware.<br>
&gt;<br>
&gt; Fixes: b88baab82871 (&quot;drm/nouveau: implement new VM_BIND uAPI&quo=
t;)<br>
&gt; Cc: <a href=3D"mailto:stable@vger.kernel.org" target=3D"_blank">stable=
@vger.kernel.org</a> # v6.6+<br>
&gt; Signed-off-by: Jan van der Lugt &lt;<a href=3D"mailto:janlugt@gmail.co=
m" target=3D"_blank">janlugt@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 drivers/gpu/drm/nouveau/nouveau_bo.c | 9 ++++++---<br>
&gt;=C2=A0 1 file changed, 6 insertions(+), 3 deletions(-)<br>
&gt;<br>
&gt; diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/no=
uveau/nouveau_bo.c<br>
&gt; index 6dcb92575eb4..a5bfeac0870b 100644<br>
&gt; --- a/drivers/gpu/drm/nouveau/nouveau_bo.c<br>
&gt; +++ b/drivers/gpu/drm/nouveau/nouveau_bo.c<br>
&gt; @@ -1162,9 +1162,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo, b=
ool evict,<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0drm_gpuvm_bo_gem_evict(obj, evict);<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0nouveau_bo_move_ntfy(bo, new_reg);<br=
>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D ttm_bo_wait_ctx(bo, ctx);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto out_ntfy;=
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (old_reg &amp;&amp; !(old_reg-&gt;mem_t=
ype =3D=3D TTM_PL_SYSTEM &amp;&amp;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 (!bo-&gt;ttm || new_reg-&gt;mem_type =3D=3D TTM_PL_TT))) {<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D ttm_bo=
_wait_ctx(bo, ctx);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0goto out_ntfy;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (drm-&gt;<a href=3D"http://client.=
device.info" target=3D"_blank">client.device.info</a>.family &lt; NV_DEVICE=
_INFO_V0_TESLA) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D n=
ouveau_bo_vm_bind(bo, new_reg, &amp;new_tile);<br>
&gt; --<br>
&gt; 2.50.1 (Apple Git-155)<br>
&gt;<br>
</blockquote></div>

--0000000000009c2e320662f058c1--
