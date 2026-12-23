Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F53606A31A
	for <nouveau@archiver.kernel.org>; Wed, 23 Dec 2026 23:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=darkrefraction-com.20260707.gappssmtp.com header.i=@darkrefraction-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DL+oSnYY
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A001A10F256;
	Wed, 23 Dec 2026 23:38:36 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 81E114067F;
	Wed, 23 Dec 2026 23:38:31 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798069111;
 b=nbwn2i6P5r3QK3o5lliflzIddW0/KgI4VuLPr//Yed2zleCUrAqoLqBhWZYVIQ77kezG/
 T86KnHAd9euh+Mifl3oywbqH6jHxVBnTJ0J5aD/zhSqeYdC0aFqVmcpC0A2aFXEuMCNaIeN
 ugAakiPRihRiw2u6RXyS9Ot6/IUnfREfx75yQXv83cF1GL5FGHObVcNWAHcVJuVAN5Q4i/X
 cPVK4n5Ny5SDQYWba6MuFw26ABVHI/vc9pKzMl3oMToEp7RJI24S8+wUZd2iuP4ra4XFv8N
 xOop84IafWEJkZN905tnDH0o9nBtOVZMO4/Qa1Zo0+iLhxNWEnGFup4YMhRA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798069111; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=Msfl8VLfbqnoObOsSccCf94UTk5LmONvDmBMSERADlU=;
 b=ODrjnRtLM1v6uGq6xfAk0nBFQvvaABX/7beLLDY0gIM5hlMp2rF7aC2z0f4PpkS+Yj4c5
 p5dxdeI3QNkzKbusZ0mOwiCXrCsjspXo+sjRbTbqHW5i1HbYEQNcyg6E+UChMLvCHXpDfHL
 w5vMn1TzMPkUk2DhICv2hUE7pssRUIAgf073aHwyMKps9GyvIg12TyvpuiQTeh/LZTVMaE4
 qwDkI8OBvr+78obM1GptaNWaW0zAh7zGUuWBbZ97cdU1J5Oza0C8Dfdj9z71x/794JVyuUm
 lQgeNRxe3IXk1pBTUot9ZUJAjzQmBwK+AakobU4CHI1mn3aIeUY8QgEr/FXA==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=darkrefraction-com.20260707.gappssmtp.com;
 arc=pass;
 dmarc=none
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=darkrefraction-com.20260707.gappssmtp.com; arc=pass;
 dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 7131C403AC
	for <nouveau@lists.freedesktop.org>; Wed, 23 Dec 2026 23:38:28 +0000 (UTC)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com
 [209.85.218.52])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5DC9B10E19D
	for <nouveau@lists.freedesktop.org>; Wed, 23 Dec 2026 23:38:23 +0000 (UTC)
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-c56c8410f28so459926166b.0
        for <nouveau@lists.freedesktop.org>;
 Wed, 23 Dec 2026 15:38:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798069102; cv=none;
        d=google.com; s=arc-20260327;
        b=UoAXmnzwILKeehGaPXMkGEU8qvQxitVp487vqYjPtG6vKBOVpW9cYtEZEbFgwAk8vj
         +RwRoHYzyolurbj2yJBOIqyld67/Iw+OlcsaQ83eAVt4+IOwoVA/Alb0+o575NOqFaaU
         pBH0U/TZEEd6hwXrP02UE+BbfEAOJ62SZQdggwv+1OAhRhCmmkweIXLGY8HxxWXVrMn4
         np/+6SUjMe9h9enIq8l3CzDSPcd8KYZqUosYyucXsnpKGPPrfeWvtxkuFMhVGbKduBiT
         Ip+Ma5xOS9SGuZYQKHAT/2Mlr9nrbImz8Dbui4sa592iNAGyn8W6WHhTGHx8JVqzGQDl
         5LJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Msfl8VLfbqnoObOsSccCf94UTk5LmONvDmBMSERADlU=;
        fh=zdEldip431eFBpi/160xoYg0yM8M343duQJTSwcifCA=;
        b=sLH/kv6iKLO3+kmdDy8I+fOJPaeBJLV+I2NsFd6EVfRcCI9NeDXwHU6MBXsYGJDlGn
         2lJnkBBbvMIZQXTVlpsZn271nzTk3GvXSdscAtdExCBOcz7GUsSZ3t+fZvOgLoGnUuLo
         5FBKuEzA+hOUSp8RY03aPF/8i4i+DsjCHJ7WncG4N99mEcp0rLK0LVAPGm4gh6pwNAWi
         gACCFNJpzAT7WMU/GMKtz7odrHqQJeNlenhxErD7T4rrjW98A+KVO/VG8B3mo5h7zQD3
         c6GypCrmeBQNr9S8EJzaT47nUHqI66Fj55ubkmfO0DrBqf1Qra2Nj/9DHLb1xYY+VvlY
         5VSw==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=darkrefraction-com.20260707.gappssmtp.com; s=20260707; t=1798069102;
 x=1798673902; darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Msfl8VLfbqnoObOsSccCf94UTk5LmONvDmBMSERADlU=;
        b=DL+oSnYYUwYs8u8nq/ACIjb2bRzgZi0rmiUpHL0PEyymyB9NOFNFf2Nh3e14/4TK5K
         7FzaVVeDAD7M1HZNnFkuPq5imJKWE3/nHlR1Ftl4FkK0kmXHHf6rLfpHKBMCAhzsdTbB
         A825daKJRJOu/YUN1ILBPRwzhZPKzbNxq6YHtByHgUnPqa7uFSxWEMzHgbXwOJQn05Vo
         fQxUFSSiAGsmpm+EcSzZWXAaxICbJr2jQXg0yg/Ea8dw/uEXkJrOQtUryBcQTK1eizkJ
         dUQPJzYWVm4bc982CnBOYlfDxyWuKByZ6ql7lp139765AgwEwq9OqfUms/1ER6QcyAt8
         PaMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798069102; x=1798673902;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Msfl8VLfbqnoObOsSccCf94UTk5LmONvDmBMSERADlU=;
        b=QaevqV+CUrwG43aDVu8VMu7Bol7PdjgIBRfRuiDVcuStV2YTnFf9fRgRbf/+BUd1XU
         mmZrBIsi5WhIcmLCw9oIZSJjK1lV5iWpfJNJQdCdj0OYaMf4LItp5g2Fw/lq5F1XUMr3
         DnSxrpM2sUIKJs4vclqO81hBjS2qjlbG7PO66CIEN7I2wFhw7lKLtP7nk62btPqv/hrR
         3dllEGL/NY/6ca0Zcr6vWN+x8XMAWIz70/CqXNaHBw3VpagyPcNORmYtZYSLq0ywAK0t
         Fwct8OELv4cpNPDmOhuIZT9mmnLz5kCmeSKXSQGhit+Gdh9vVakLehRai09bQYY5N8vF
         v96A==
X-Gm-Message-State: AB4q+uEqQzGErj9Iz1nHeqckFMIhHVhO/1bBTCLyDAaDOdoOe0s+RvkD
	H3HIyYGMq9rCkvCrPkYBvKBRJaooWyBTZ4uZTWFhWyEWnzLbng5mGU/sLTatcWbrSPCVtlnazSF
	S0nIRPUv4RsSCGjDYRyAiNDgpQcNRRsOSLFxmFYxt0QQaUvYfeSXD324=
X-Gm-Gg: AZFdTZfkvBl6B+cUrKNFCTtMPOmcpHTO/flG6abW1Wi2843TMNoOqiQkMgHoBGZrzFJ
	8LFLi9z20EN8fNffKtIVP0n45MNjbSWpqzQZi2anjXTJtHOe+Eapaqo7sfW0MjE74HrRVYDMlSt
	ACJCCmfQOdHdOq/hWkmAJxqZcdeD+ejPoJL8ptvwYQBE4hWFmPqpt21efkWexUr0bYX4d5P5/dx
	pB+Q/RYw3mw4aknZXj5g63eE6rfGzgBhWu+kwSptTAN56F4ZHkmmaTn42+ZOdR7lnROFgfojErh
	UQQpMuMYGZjmAnANP2h07JQvALyAF93rC6Zp/AzyhvD8Vfd6KDx1HjypJqqUrgF0L2GwnwZd8Jy
	Ww3fQBdyR3KXigmfbA4n5Z64rDcDzfBmg0fSDk6KHxPsX/1CzXQDHjHldJM2Cz2eDmRw0cpGMPx
	S3DdoFQEuz4XjW/KuECY+Ebj3yPZSUR76N1oKW
X-Received: by 2002:a17:907:7d11:b0:c55:96c1:b1ec with SMTP id
 a640c23a62f3a-c59e12c22b5mr556755666b.16.1798069101520; Wed, 23 Dec 2026
 15:38:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: 
 <CAG_2M5_4iW0rsveq58qDRN0ZEhK-9fx33qrqVSCsi8XzzvPk1w@mail.gmail.com>
 <CAG_2M58V4-poYfO6vxyXv7OMemj8_iRC3TurzjEnWpUPEm0HxQ@mail.gmail.com>
In-Reply-To: 
 <CAG_2M58V4-poYfO6vxyXv7OMemj8_iRC3TurzjEnWpUPEm0HxQ@mail.gmail.com>
From: M Henning <mhenning@darkrefraction.com>
Date: Wed, 23 Dec 2026 18:37:55 -0500
X-Gm-Features: Aa3M54pipbsXbGtr7FCEf-IdDvujlX9mPkNMpjp1Ne4cs4ZF-pF2HrcDkmi5Bhc
Message-ID: 
 <CAAgWFh1SoOxUF0KLURqLT64p+d2w8TJUisFGVftx==NjPLvekg@mail.gmail.com>
Subject: Re: [RFC PATCH 00/13] drm/nouveau: GK107 suspend/resume corruption on
 MacBookPro10,1
To: John Syne <john3909@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Message-ID-Hash: 6MD3KHTALXTUL6D5PJI2CXSWY2AKOMX5
X-Message-ID-Hash: 6MD3KHTALXTUL6D5PJI2CXSWY2AKOMX5
X-MailFrom: drawoc@darkrefraction.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 lyude.paul@maintainer.cc, dakr@kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/6MD3KHTALXTUL6D5PJI2CXSWY2AKOMX5/>
Archived-At: 
 <https://lore.freedesktop.org/CAAgWFh1SoOxUF0KLURqLT64p+d2w8TJUisFGVftx==NjPLvekg@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 6:19=E2=80=AFAM John Syne <john3909@gmail.com> wrot=
e:
> I would appreciate guidance on the intended contract between VM_BIND
> image kinds and TTM migration, especially for a BO containing ranges
> mapped with different kinds. Should migration preserve a raw layout
> regardless of image aliases, or should NVK ensure matching backing
> kinds on this hardware? ...

The kernel needs to preserve the contents of the buffer correctly
regardless of aliases. In general, aliasing cannot be avoided in
userspace because vulkan puts aliasing in control of the application.
