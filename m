Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209F2606A33A
	for <nouveau@archiver.kernel.org>; Tue,  8 Dec 2026 21:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OY5R9CJX
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A956210FE99;
	Tue,  8 Dec 2026 21:28:38 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 92E1140625;
	Tue, 08 Dec 2026 21:28:33 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796765313;
 b=Kk5URl8bBGAiradclip8lpVMHsYTk1r9VDAmbPA4Pl5r/SoPti0C/749w7ahIVH6AhBEJ
 L2X1EE0BmuqZ9XwmcTVurbNDYY8jl52v8oIBUDmEM9xKaGyIqzUOsB60PzK6IouDb+M2x87
 02IAKpePKJIheDYw5VdjQ/bPuH24dmgeB2CogDnFzBPrpgA/XsCxYTQpU68853TmuILREka
 6b6nqdQ64DvGvpCo0C7k870pp05DGMzbsqSQC0RaMT0Awanqfs8mevdS7xfxT/JGjJaot0H
 T4TRavJ0olPrezZSyIPNi/34pXfxKXJY75II1I9lI6zNyTPK9m6nFsLAEd4w==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796765313; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=9x6WocjLFLbrkMcS3Pxah5K5zcB3KaE+cww5tArIKDg=;
 b=UsYLfyrXWRFzZfGDVSEGPxybN4ga0lfwdpeAiYIGIrt338i0VJfeZCVkjMms4lQEuWgd6
 qTk6RSoDRZte+Tv3VcNyAQ9aEhNMAyPaz0T4KIJr2i9TeDSSbnukKz1PX31EfiB5x/wtn/a
 ZMSE3CizvY+5T9K+JqYhHc3mL0RYjB3DyVrRtN+UakEFGAchaKUYmkj35SRgMNkNOcyf/ij
 YicE7Bs3fk/Nmi3RkGOSS+xJBCKuH5sh8abbNjPOxiNrLURJ62Im/K0HOz3O7VVHUwerZix
 o4K2h1TLT9zZR6xNxcX/U4875av9eDjkSYKUUFThOucyukj2O6kByEq5sT1A==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id DB31F400AB
	for <nouveau@lists.freedesktop.org>; Tue, 08 Dec 2026 21:28:30 +0000 (UTC)
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com
 [209.85.222.171])
	by gabe.freedesktop.org (Postfix) with ESMTPS id CD19010FE6E
	for <nouveau@lists.freedesktop.org>; Tue,  8 Dec 2026 21:28:25 +0000 (UTC)
Received: by mail-qk1-f171.google.com with SMTP id
 af79cd13be357-94959217274so4301985a.0
        for <nouveau@lists.freedesktop.org>;
 Tue, 08 Dec 2026 13:28:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765305; cv=none;
        d=google.com; s=arc-20260327;
        b=md12F6maTrTbO70xxaP9ACLCK7jMd4Bez1cyaWJSq7BGuu6QBc9jFqVbKXzcFfWpV/
         BxDWtTCcqBEIJRvfsKKH/A6SljLIXa+0cLDaYuVlCGuj5VzC5V9f6FfVY2FGGtC5UdP7
         UQux7jKUS3e0xg6SK9Z5iB48zSJozkFTI80O9WaorHV4b6vrWD9Nt/1zpQwOnf4J9HEr
         MRD7uVTFpO1lSZ36tpe7fO930I3FcAafjJPGUBMSShQhTwrp5z3QvMaZCQ8Ldjgz4C9u
         ZkRPSviWcCdLn+RM4bg65DNcRpLBd8keDwq+EfLGCKakvi3NoDtVYcwK7GFb07Y3+qoF
         7U3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9x6WocjLFLbrkMcS3Pxah5K5zcB3KaE+cww5tArIKDg=;
        fh=g12vK4GnzkuLNTyvgtG042oeFWSjI1eeAmST/spVkQI=;
        b=hwyk7R5M1PErZtFI0Jig3M5DdC9IkSInur0GDvbZDbyqF42RvlthjO5wSFnS3ipXbo
         AgV4ar91fqW92g1g26Q76XvJ6rmV5tFfU0xT2u60eHTV+sf6bGUoQ7o4uZSGR2HR4P2J
         scKyXO3adeYXhOxlhWPdC6ZgtIAP+tbI2pIKzUuNdbJwbjs2NjCIKiKolZnKQ4DaHhXP
         2ldcvpbByCCwK54m2s7lHaW5UfgxwwGcn3KERS1KKRrJFcZi31Swd87JdVUq+x8rxRpn
         bc8uuJHLP/XK/qF6HQ+TOIbDmyCISrQx9qvYVSLMwCtNRAnroHegjOWraOb5HtM7LTEs
         ZRkg==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796765305; x=1797370105;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9x6WocjLFLbrkMcS3Pxah5K5zcB3KaE+cww5tArIKDg=;
        b=OY5R9CJXfBmNJozU1HmPNfXXQHkZ2tef2e6RMhFL+eZLgRfFkBE4M7U1HfNxel/U4k
         1RFF7I6WSjFECVPcMyv1BHYLyhvS4d8D5v2XonqF9LuCs9iviww7BUDOmB2GdnGlTjCd
         Pq6Z4hyrDvMSytVCbNqPOUk6czewq3maxI1yYKzxFwn6/tnxXmGe9yW6kpqTI4e6CMng
         PTzdQO+Tcg076m2MCYjwzMTQN9dw9uIEi3GTg1YvlDjMmivcEdvSUkRhAMidTAI9MaCB
         pUQUGvCe1tnLS7eAtclLUN4NsgC8UVmWkZ574BgnY3Dn9GpYuUaJgluvXjKbqosQJUHK
         bFUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765305; x=1797370105;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9x6WocjLFLbrkMcS3Pxah5K5zcB3KaE+cww5tArIKDg=;
        b=fk1uNoRrUaK4X8S512PK5+74TUCktMGllCNo1w6dybJtCPbMmMWsZvbAQeFN1eBk3J
         aE32uvIB0wiTDn+G3hJtVq6Vik6QRH95duU6oLkTtUUPXfw7abdrao3qczyr6+7mmY4+
         RCHMx+uTBlfysqIYVA/y6jz9ubCcne8m82Qs5UQm6lxQ88owN0fLBEo+MR7Da8C7rzEe
         c2RjrdBQN+sGF9v1IyHTu7oEPJFaHVNoU+9uKJmet2W3Wsj7BrGlr2HJ1ExVegYDhY7G
         lD3fNCvgxP7jx77KO/VXn8dEBI2jpWmKgro7jLy4nmAV+5nnbKhqXGO14RV6Mo0TxA/G
         gWZw==
X-Gm-Message-State: APuU4Z/I24PKW8cIrWC4J6uyCLnyv8seZFOMsl4AJ+jXe6PutBwWSsEe
	uoe5L3Ncl91LwYvZa4Ce9HSaQurzlrECSh82zSesDNT64j3//O6MobHFfR/2yzgQRlTqqzYkPar
	talO0/VR/ng40LG+FYAc8uUQ9nKnszo8=
X-Gm-Gg: AZFdTZcC4ClydTP/isNbDWBX8YjpQxqjVYAeeIs379ujGHRdR+VsJyW4mLaV1hPhCE2
	8A1LSuPqJOrfElD0L03apiqwT4eQqNiERn/4N1Ei1POHgCMttod/RB3ww8uL4Im8ukb1JHnd7q5
	3hTcipbzZyPrn2NXy/UNFjr789ma5B4T7QRZQcRcgIioLCLyros7+0crS4j4DuQA6eernuHLvEo
	dSJji1o4DxEQ4lNMXsgSg5aHAjtEvWdMbTsARlaj+yNmrI20aDeb89khKQR6H0LtMqhWGxVIHw3
	FqKZRtAc8x+gVAR8lXOh4V5oikYh6Xr3iEM4gjWAnKxpFHIO+lA+/DEhisl4Qi8qiXO/E0Xycdy
	EB01l6VUXblsJIgNvL9m9+q8/oDEq992RFyYd5KCIEzeTUGD51PVpIxrlZiFS3zhvdxRwzLLvbC
	jzTERszqnclt8Q1ErValSWYA==
X-Received: by 2002:a05:620a:4895:b0:949:6fd4:353b with SMTP id
 af79cd13be357-94ac2ccc7e6mr158562385a.10.1796765304630; Tue, 08 Dec 2026
 13:28:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: 
 <CAFt4h00GvrXQzu=HnebntN-F+tfe=_E1cbOspLfkzJyDA-bKOw@mail.gmail.com>
In-Reply-To: 
 <CAFt4h00GvrXQzu=HnebntN-F+tfe=_E1cbOspLfkzJyDA-bKOw@mail.gmail.com>
From: Dave Airlie <airlied@gmail.com>
Date: Wed, 9 Dec 2026 07:28:12 +1000
X-Gm-Features: Aa3M54o2jzdlJMB7O-sLpytD6USXejYHpc4snx0urIj8dSdQJIY58oN52y4kzUY
Message-ID: 
 <CAPM=9txgO842jqzz8VO3rQ6rPzQ6DjoV0O8MYK0zD5SLjC+imQ@mail.gmail.com>
Subject: Re: GB206 + GSP-RM 570.144: any pixel clock change hits
 GFW_BOOT_PROGRESS assert, output dies
To: SirMrCow <sirmrcow@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Message-ID-Hash: 2SGC3CFHQ7TPRS7R2FO2TQURSRFTEZT6
X-Message-ID-Hash: 2SGC3CFHQ7TPRS7R2FO2TQURSRFTEZT6
X-MailFrom: airlied@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/2SGC3CFHQ7TPRS7R2FO2TQURSRFTEZT6/>
Archived-At: 
 <https://lore.freedesktop.org/CAPM=9txgO842jqzz8VO3rQ6rPzQ6DjoV0O8MYK0zD5SLjC+imQ@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 6 Dec 2026 at 11:45, SirMrCow <sirmrcow@gmail.com> wrote:
>
> Hi,
>
> I'm writing my own driver for an RTX 5060 (GB206, 10de:2d05) on a hobby OS,
> following nouveau's GB20x recipe with GSP-RM 570.144 (FSP chain of trust,
> then GSP-RM INIT_DONE). Booting GSP-RM, the copy engine, and taking over the
> display with our own core and window channels all work; the firmware's
> 1920x1080@60 mode keeps showing our picture.
>
> What fails is any mode change that alters the head's pixel clock. The monitor
> is on DisplayPort (SOR 1, link B, head 0), 4 lanes at RBR from the firmware.
>
> Every core update that reprograms the clock produces a POST_NOCAT_RECORD
> whose text is:
>
> "ASSERT" "NV_PGC6_AON_SECURE_SCRATCH_GROUP_05_0_GFW_BOOT_PROGRESS_N"

The problem here is the second string i leftover garbage and
meaningless. The ASSERT is all the info
we get from GSP, the rest is a distraction and not the problem.

> 1. Is GFW_BOOT_PROGRESS expected to read 0 on GB20x after an FSP boot, or
> should something have set it to COMPLETED (0xff) before GSP-RM starts?
> 2. Does GSP-RM 570.144 need anything from the host driver before it can
> program a new pixel clock on GB20x (an RPC, registry key, or system info
> field that nouveau sends and I might be missing)?
> 3. Has anyone had nouveau change modes (not just keep the boot mode) on a
> GB20x board with 570.144?

I've changed modes on laptop and dGPU lots.

Dave.
