Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20955606A31D
	for <nouveau@archiver.kernel.org>; Tue, 15 Dec 2026 21:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwQPgb2n
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0A44A11230A;
	Tue, 15 Dec 2026 21:22:17 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 091E440658;
	Tue, 15 Dec 2026 21:22:12 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797369731;
 b=m0EY42dQ81YeSdOd+p4CIM0hc4uzS47TJjM1aYpWlEw6EvJAMJY5c4oyuClsL+nmGiou3
 Fx1AC9RYSpkP2Nmp97dwVCkeUuPF0Ctq66zNbfr0iXl7KtZrNcPzDHptqAv++dRtKCHUPwq
 v1q9FXkBP5C16F4EjkG4QrSlPyT0EeqXfA9UhWfabj9YxFuOzr3R7AQjIVj0K0YWQzdndLQ
 9uaqgUFGZG9XmivIM1bWE05tnH+KAG52vvr3VFPMfvV/qPfw5/MsURUNaKlV9HvyVkM8qoE
 A8joOgVEVRHdhJRgsVfRK77/q4V4DYotEjg/4LJIwPZ0OjK4LCZQNEr2k3Zw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797369731; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=HbI5o9qCRcSQji/qpyfkeN0cFi+diqcbQjNPCqi68Zw=;
 b=k5ixPOaYg8Kx5ZLqkm48I/YzfsnEy73NglPUn+GzYwR1L9E4TIOE5ORy+N2iqJWuVeyOF
 3gCpEGakLLL+1zv6nRucA2p/I9phHmbHSvEMc7F3yLRkHFJG5XZPSesRzhFMl9aUeuAP+er
 3JR2smUjOFYBvpDwwEb3/LYmYmlFZpAOFKmUx1CG1YQvgfWtZzRQjj97JxkCiTcSiBKfWOK
 BDFAlxRck9w1FshJd5AjsfhYl0Y38PNLOfqLzfzjJTH4+1BfNjcMJXPX67pVKrN9Vno5Pnt
 Ra9dUk5F1jmq6b37rMN3ZHto4qaZ+TI/ij976DGPq+BrMtURbeqTcde+OIlg==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id B886840192
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 21:22:08 +0000 (UTC)
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com
 [209.85.208.170])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 696CB10EDD9
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 21:22:02 +0000 (UTC)
Received: by mail-lj1-f170.google.com with SMTP id
 38308e7fff4ca-3ae7d1ce1bfso12693751fa.1
        for <nouveau@lists.freedesktop.org>;
 Tue, 15 Dec 2026 13:22:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797369720; cv=none;
        d=google.com; s=arc-20260327;
        b=NjgUYu+Pe+7RadHm99es/rkqYm3dnDoeqi9NEFBKJLyyKnZsjityfr5U348PDJIDfb
         HIsWIejqk4PMjMMlaAal86Xr5R/VYq8SYmRXgFnpCPZg6dszO+Rlqcb+vao3Ht4tqiND
         ie6MvE9nLaXq8dTO8PDIX4jMCf3BYyCoGcWfqvvEn+H+SMDA4BJP9i3jv5RnXN4wDKHN
         BGuLxBt6d0jaqRE4UH8IfDAIr2tlax+NZ4WuN8Ki831hZ4SdLRqAj2xBAYv6sqBm6DFy
         j8HtJY0eSt50pcHs2MShM+2g5J+gqmFA+5ieWSb7Vdjf/VrvUOC+McwnwhtK3nZXvM5a
         P1cA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HbI5o9qCRcSQji/qpyfkeN0cFi+diqcbQjNPCqi68Zw=;
        fh=2aVqWDP8xgrpyIqWuv/ILxHcPXfdujJHFRRjh9v8zRM=;
        b=IRHq1G+EDivTAfJGUIZyQrKoSJ5ODN3qh2FNeRbobzxrdWZY58lW654Cu3zfVdcmfb
         UMitQje8K3niBn2cuf315s58Yn6/OvWB8GPsh2Lv9OOAKksE2zH5DR95Qf0ttQNGbCD4
         tPaw939Gu2gENEgYRkyTNEnD1lbOIjjbkNmoovCglT1bDVnS8JGKJtmRnOpKEB/3Vg1B
         YsyAGPZgOFZUBg2/kxakMbYiu1ltaFNrISz3WnTMt5j32zK/DbKb0oN8IkD6R7J5Rk2K
         yKJtJQJSRjFfSJ8TZGJ75EpLZNkVwv4WAQZRfQ4PKfbb9BxDxMs01mXpmsPLIiUBGsJA
         C5qg==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797369720; x=1797974520;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HbI5o9qCRcSQji/qpyfkeN0cFi+diqcbQjNPCqi68Zw=;
        b=CwQPgb2neyJ8Hjvbu47Z15DFSQ4GlB43NqXsNGIlKeTJ9oBSnLt/FLLxnXqRKw0aFh
         Int1eDrjPMVGZ+i0BBZ/2XGC7KjqxCygLnaJ4DOhjyU2U8z0zCcvoSYKzJOBUhJU3y2I
         JU+RlJ/2DOgfBj3KcYIy4ZyvSzan18MH2sXKEzIV8JO1J9ziHdFle7YZS+BgG23JmGDB
         uXbfop8mkwX+/CiNZ0+qrOL+UrvRSL/jQwGXgVUktTO4B1cgk8DNqzEKVf5+SGzXKwlJ
         y0Z3RWSWY8mP2B60w7EL2xZNbkFumx1f60T5m5bz/P2sV566KJz34muityYyyI4/wnaU
         phGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369720; x=1797974520;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HbI5o9qCRcSQji/qpyfkeN0cFi+diqcbQjNPCqi68Zw=;
        b=bbkaJdYb0IqUR1Ui6k/Tg1y5zxzdlilQVJAwcYZVhswAkrk+1xsgaD5VrtXKEYGiM2
         jm29N7R5VLICv16+HpWQxqfF1r9IOmLyeCVsIbypEv1y3Zl6Sg5ARi8e81cZH+SlwBH0
         Y2PpAIFNhdoZUsqRh74ubRS041Y0Bm6HmGATuvMiqfvSTNo9xP6yE7Xa7qRY77cRNjJQ
         m1QORKWaGAY+wxhYHKl0s7tFwdc11DwttDLApLPTVvclLN9ccrD/GMSm3C6rAZQLUdqm
         QTp+Wk2OQmtKSxP9cOH0+5+HJbpMkjBCwTO9PHXrjRx0/Ezeqk5MZypvPBHEMsbdjicv
         wX9Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFJ2l4ChGwmFkV8MVzU+TSYuIgBGY92CzXaSXw20qR549/WpxppSbVS7Lexq7XzcYeRspYAmBwB@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHUU/KiwtAWKgVNzfiMdxlimLGkntGW4VJO6rIqQwCR0KtSp6Of
	ZMTJkgDcA6OPE5PWeVW7mCEhN4WJpEU5zmPh6+KVHnQUIsyXR1RUXYD/3ZHTgWlGe7D0z1qf2rX
	1pbGodeIcJV40bH4DZwdqkbjICWB1gSU=
X-Gm-Gg: AZFdTZcnZNTBBDfm5Gf0hyo2U9xebvNcqHxzq01VFFlCElj9w5VxiXFZbB1kzLZ86hu
	mL8aze4O19XtswanEiXMRmK9XTLa3zbpliUubt8JKxS8TlMuOpZo+NOUkJdzQXVmcoKIUhJTnrE
	j2vwhJBuqlAM0S/8a7MCX2bByAKUVqx/PrySDutDRjTwrnFBF4NKIfdBTOkacfP39xIBc6LF4Y6
	agLc4UYz0BW6Aux1a76kjxdbMsul9nyF00l5WeB0VJZdZ1eUKm2C5bVuhDkzo8WSw/4LITpreO9
	AxmI97DJVvkxY6AMzjpRp9mP17fPO78sSkfpM8RY5EGkxYAC92KwETL45+MNISPyC2/2SBDWboN
	noRrkd+xB4iuL/tSutRbzWRXHOiVu/xDbMb9Ci9VAXHp0banmwqU1egr0UhI5GGLsUTOtYE/hGx
	9hxIh9kTfkmg0OVOeM2oPexe6CANtz8IjE4qPb/BFIsO4/WGLZH0YJVtUlSYYkBerX8+VOjeOPi
	Q8OkG5PlwYubrHS05qxnaSpr90bssBOPwbvHHfrGcZv7FTrbrBNstIh
X-Received: by 2002:a05:651c:b10:b0:3b0:2e25:9f48 with SMTP id
 38308e7fff4ca-3ba07cd2f92mr14111fa.19.1797369720057; Tue, 15 Dec 2026
 13:22:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119-nouveau-pmac-sleep-v1-0-360c08654a25@gmail.com>
 <ed2a6eeb25c0038986ef34b32067d1e64939a748.camel@maintainer.cc>
In-Reply-To: <ed2a6eeb25c0038986ef34b32067d1e64939a748.camel@maintainer.cc>
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 16:21:46 -0500
X-Gm-Features: Aa3M54qxGQ7FLCxUpuZ08Regg-Zhei9Na1PnBCSZNKb-AUaxQPhAnxOVMs5bzfo
Message-ID: 
 <CAEdQ38GAQiw8wCyB40rJ6eFxp6=2ZqEg1d7J1urq3KBBWBw_Eg@mail.gmail.com>
Subject: Re: [PATCH 0/2] drm/nouveau/dispnv04: Support PMU sleep on the iMac
 G4
To: Lyude Paul <lyude.paul@maintainer.cc>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Message-ID-Hash: FU4B3GTOHBLYHTIBRRPGNVS75GYPLY4S
X-Message-ID-Hash: FU4B3GTOHBLYHTIBRRPGNVS75GYPLY4S
X-MailFrom: mattst88@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Ben Skeggs <bskeggs@nvidia.com>, linuxppc-dev@lists.ozlabs.org,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/FU4B3GTOHBLYHTIBRRPGNVS75GYPLY4S/>
Archived-At: 
 <https://lore.freedesktop.org/CAEdQ38GAQiw8wCyB40rJ6eFxp6=2ZqEg1d7J1urq3KBBWBw_Eg@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 4:19=E2=80=AFPM Lyude Paul <lyude.paul@maintainer.c=
c> wrote:
>
> For the whole series:
>
> Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>
>
> I can't test this locally, so I'll trust you on this one :). I need to
> figure out how we're going to get this into drm-misc-next though if
> it's got a dep on powerpc

Thanks!

It's safe to take through drm-misc-next even without the PPC fix. It's
just that suspend/resume will crash on PPC without that fix, so the
nouveau patches aren't useful in that case :)
