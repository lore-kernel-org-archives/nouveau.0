Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36BF2606A337
	for <nouveau@archiver.kernel.org>; Thu,  3 Dec 2026 03:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMOGyTtp
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 1E74410F827;
	Thu,  3 Dec 2026 03:51:34 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 06A59404B0;
	Thu, 03 Dec 2026 03:51:29 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796269888;
 b=a45Ryr4XA7pbMnGeAU4MsyuwN6VmvMHp/nZYkoP72x9d+7bR2elROgwU/EK6dNhNxRcvO
 +W5531qxV4o/psLyEdhZ//qXW1gh6r6IfZ5hAbdiHgrvgg7DatfC6AjpYvxW3pY4q0gx3wK
 Oo4vr6XdO8SMZ4lSNe7syj3h4TzNJ8bivMNZiiGGpPepJjHUgOTg744Wvt2/H7bkwSO5tLf
 eLFabVeDFKhzWcbaETWgpyE53WdhnkC3y86bAnfVY0VqPfHT2+aJ1QfHXPZ6HhWQuhu0PxW
 GXzOWUKTJK5Kg3OEi+ROr0lxQVzH4Vxa4JI1qMLjmyGcHYhoCLiwbUL8fT6g==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796269888; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=gYXJ4lwbEzdhLF7lUBUkXJyBgpkbLDHcaSknjEIYFoE=;
 b=FPkSyVy+qJ+8owyKrqmOH45DweTBrtzRxbMy6E3C7CqspHZaIgkxQHHwTsm/yEBShMKa2
 GZLVy/gwdCWwuZorwg2K5uN/X9FyZSe9yycFvX28bgKJW0C6S2MzVDVw9Ntjgb3HTADTReW
 yhb/7No5rzBplUB75Bs+UnHC6EBJdC/e2b0AFpzmKtmRsWUgm3ISggZIJQGNSS7haX/P+0U
 eN7/t3BJuoXrYXA7EQoy006v7XKJI8fW6H0bXd7z35t5sGiYX1q6Cg004ikUezBVW+UIEBE
 FmXHtT6+cVFTMD9K+znK+Q/1JxZB3wW4hWCjef3JBCvj0RyGLP/uuB+Lb9Sw==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id AE831403A3
	for <nouveau@lists.freedesktop.org>; Thu, 03 Dec 2026 03:51:25 +0000 (UTC)
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com
 [209.85.222.181])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9CE8E10EA34
	for <nouveau@lists.freedesktop.org>; Thu,  3 Dec 2026 03:51:20 +0000 (UTC)
Received: by mail-qk1-f181.google.com with SMTP id
 af79cd13be357-94999a08973so1256536285a.0
        for <nouveau@lists.freedesktop.org>;
 Wed, 02 Dec 2026 19:51:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796269879; cv=none;
        d=google.com; s=arc-20260327;
        b=P+A9704pny4o9CF39xlX9bHu9lMd1zLF50Y6h/KZc+moakwQDwu1gnJ7ySg8U4Lntq
         kzeVqad0ddoVR7hWxiY4kW2BQCKJG0P8Rb/FTDejCCiqM557kA9TZfFFto59ddzVMY5H
         so3568hvPGZzTjI2sl0yjVfXA42yORm2ATbdDYWDzzF3/ldhERZZth7WAjZnCR5xIAzz
         wSSYJIfyBofxYLaKR7HrQ+4KZLM1CtboLNmg/fN+DtO23CER5nEuY+qh9pmCG++eNDuC
         H7K3ck3s7SS0jkePiqG0+oWR7bowKxu/HlD12MLXQNeOwvMK+7UGsvE2FL3WPsdZG0yR
         b5Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gYXJ4lwbEzdhLF7lUBUkXJyBgpkbLDHcaSknjEIYFoE=;
        fh=77OefeeRWEZImZ223ZF4U9IzZ+6BQiSmgi+sRNPSmmQ=;
        b=TAslq5JgUe+q7tOfP9GDzn11Nu3mWnD7NfTwYe91t6qsep2bz1kqKcxTZiB64P0MWo
         I98yZ/mCxGXBzyx5Vm2NyZKcarJ2lLbuuDrJ3B0nN3fw5B7dbIHRgkD7N5Lh2AoCRSxw
         gOuUWN8bzEJOmYejPI8M9smex0swpvg1c3hghch4Cbc+tK8peX/u48podw9DfNdBwGJU
         Tq/2X7M0Mpp1uiAARZCza79rd+sjpbPavox6xl3uZWHGLlCIxrd9JYa56VddcV+4ozCw
         74+PJp1Xj6w/gE4PYQh7CCnOmlYNHcNTNQnH4BJSGEI2BiUT14z13nO/3eCFu8a9Kv8u
         TWQw==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269879; x=1796874679;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gYXJ4lwbEzdhLF7lUBUkXJyBgpkbLDHcaSknjEIYFoE=;
        b=FMOGyTtpwkLwl7hzWVGWLw7X8UrQa2ZXHqQ8yRYDGqGgAJsCyVG9TfmGH0+2ABa+KJ
         5JYtJXaodwU0kaF7G/pRLtA6rPmZSMeJxI1zbWWJAgdLzJm0v16HztdHziLqLY5enlUD
         18cyjM4Iyft4pzX0FimkU4CjGXU+A+E2e1oiwRANAXZkobzvbRPRFjKRpYUF0LPg5mar
         96KrBtUwOwvUp5qq2Tq+H2XO1Bd3AzSPTCGkEdogL7E25MfvYcP2UcnydxXArKufch8T
         90IAIuNR26fD/ZjkEJyPfa3F53e4LmtGpIvcWAsSJ+I4h4zL8Se90SAkkR/7iBsLAOnn
         e9eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269879; x=1796874679;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gYXJ4lwbEzdhLF7lUBUkXJyBgpkbLDHcaSknjEIYFoE=;
        b=r4NHfqk01KXJcHReu8XZtL0FrAnCsQq0nHuOIy0rkpMDfwzfiaCx2l+20RjuMe8Qie
         uQ6ORmwT9cELcO+sXqI4V3YmZzam5uDlgH+EKhIcq4NK/+7995oXd7bZjqFolV/bfdBw
         rRaIJsYY/8Rq9dRH+v09iu4Mo+4lO74pvcKaEu+I7RjF+wMiiVLekxZ/NXafair4tZv0
         ysSciyAiOJIM6QOWIL05xdeySfV0XXlAuuweY0ty/enVoK9w5Zy85ifH8Umg9cy+7nJ3
         p+3BBrLUZ/Z3RkfHRWxWEQtx6+Q2qHXPkFCSgPnUdFPeAb625xuPececwxE61N9CGt6P
         qagw==
X-Forwarded-Encrypted: i=1;
 AL+hErFFd39l8Ja2kry25JHSjTS4hnvH6Kg3VYjeYy4GvRPwxalCbuNY8L3NMFmqHWevd3Pa8ZYZxxQ3@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8nKVS7prMTCT/Fn4hd/Tngn4y13Xn98hmPJtQz5II/wjA4WqvY
	6PTwll5XPN4EDkSY1wcWCQa+/QDwssKsc4o2Llyzt+GabQLyIOJKxOYoFhSMn4/RKsJOkRUyPCw
	WnjfXw6cBGokhOUXbk9jaZ8LHDGidKQM=
X-Gm-Gg: AZFdTZeRyUjILICx4VYpLmV+4rLetf+GRdHsFPiHddHbg6xD8OgSdViJzojmLSfFupB
	xK7rHJWSfMmFtaupxHNoM81sucAkWq3qHXHP8S0GOIcexkB2ID4NFxlESPId7Z6zhdP1HOX7Bbo
	ZCNGT/JM/KLXqtfKLbMwxKaLxQovbhstIhTOuN8xtuXj727eiaKCa0JRpOE77WIgmXI1Y+pjgZW
	OC9p2RWJMuCFyUHfPuQ/L1PF6bzoptrn72yJQOPcu3ZZDNmy2oD1uG90AncVlTo4U/zN0NPeofQ
	4KcnLNIwH+t4PmDFY0TpsfkEYax8Joclmj216C46HCs07ykyJniJfE/DL+4nXUqz3TVXvtDEVR1
	lXIgPJIS1P0+biSQtjtwWsvAaxnKw/8WHbkwav1jcnGdmXs3g+xBQq0rMVKCrb2QKZIipMPy40c
	dTsQTW5yrk5jtkynKuuepBAA==
X-Received: by 2002:a05:6214:f09:b0:921:167f:740 with SMTP id
 6a1803df08f44-92134988d40mr818989006d6.2.1796269879273; Wed, 02 Dec 2026
 19:51:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-nova-nouveau-gsp-v3-0-e1440479ded6@redhat.com>
 <20261124-nova-nouveau-gsp-v3-2-e1440479ded6@redhat.com>
 <DN3IDZ94G4NN.1FUTSE7B4G1ZK@garyguo.net>
In-Reply-To: <DN3IDZ94G4NN.1FUTSE7B4G1ZK@garyguo.net>
From: Dave Airlie <airlied@gmail.com>
Date: Thu, 3 Dec 2026 13:51:07 +1000
X-Gm-Features: Aa3M54r3ocOznxEaGi59s1nEsP2qp8V3bcSuDoPzJ7li1ecScFdceZUZgXMiLa4
Message-ID: 
 <CAPM=9ty4D=Puo4C5-B9fDtGNSu52h-ZUQgaiNBcw0LeXxfh6Dg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] nova-core: only bind to GPUs when explicitly
 requested
To: Gary Guo <gary@garyguo.net>
Content-Type: text/plain; charset="UTF-8"
Message-ID-Hash: GKPY6ZEDQQVYAYHVI4LHDG5SLDNMF4OC
X-Message-ID-Hash: GKPY6ZEDQQVYAYHVI4LHDG5SLDNMF4OC
X-MailFrom: airlied@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: airlied@redhat.com, Danilo Krummrich <dakr@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, nova-gpu@lists.linux.dev
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/GKPY6ZEDQQVYAYHVI4LHDG5SLDNMF4OC/>
Archived-At: 
 <https://lore.freedesktop.org/CAPM=9ty4D=Puo4C5-B9fDtGNSu52h-ZUQgaiNBcw0LeXxfh6Dg@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 at 00:26, Gary Guo <gary@garyguo.net> wrote:
>
> On Tue Nov 24, 2026 at 5:50 AM GMT, Dave Airlie via B4 Relay wrote:
> > From: Dave Airlie <airlied@redhat.com>
> >
> > nova-core currently binds to every NVIDIA GPU it supports
> > (GSP-capable, Turing and later GPUs), competing with nouveau for the
> > same devices.
> >
> > Add the NOVA_CORE_BIND_GSP Kconfig option (default n) and a bind_gsp
> > module parameter, defaulting to the Kconfig value and able to override
> > it in both directions. Unless one of them requests binding, probe()
> > rejects the GPU with -ENODEV and leaves the device to other drivers,
> > such as nouveau. The PCI driver still registers, so module autoloading
> > via modalias keeps working when binding is disabled.
> >
> > Signed-off-by: Dave Airlie <airlied@redhat.com>
> > ---
> >  drivers/gpu/nova-core/Kconfig      | 21 +++++++++++++++++++++
> >  drivers/gpu/nova-core/driver.rs    |  4 ++++
> >  drivers/gpu/nova-core/nova_core.rs | 23 +++++++++++++++++++++++
> >  3 files changed, 48 insertions(+)
> >
> > diff --git a/drivers/gpu/nova-core/Kconfig b/drivers/gpu/nova-core/Kconfig
> > index 2e11e46c99c7..058742d50692 100644
> > --- a/drivers/gpu/nova-core/Kconfig
> > +++ b/drivers/gpu/nova-core/Kconfig
> > @@ -30,3 +30,24 @@ config NOVA_CORE_SELFTESTS
> >         logs its failure and lets the probe continue.
> >
> >         If unsure, say N.
> > +
> > +config NOVA_CORE_BIND_GSP
> > +     bool "Make nova-core the default driver for GSP-capable GPUs"
> > +     depends on NOVA_CORE
> > +     default n
>
> Quite a few distros have script that automatically select Y regardless defaults.
> What about just using !NOUVEAU_CORE_BIND_GSP?
>
> > +     help
> > +       Make nova-core bind to all NVIDIA GPUs it supports by default.
> > +
> > +       By default nova-core does not bind to any GPU and leaves NVIDIA
> > +       GPUs to other drivers, such as nouveau. Say Y here, or boot with
> > +       nova-core.bind_gsp=1, to make nova-core claim NVIDIA GPUs
> > +       instead.
> > +
> > +       nova-core is work in progress and may not be functional, so this
> > +       is intended for nova developers and testers only. When enabled,
> > +       nouveau must not bind to the same (GSP-capable) GPUs, i.e.
> > +       CONFIG_DRM_NOUVEAU_BIND_GSP=N or nouveau.bind_gsp=0 is required.
> > +       Otherwise both drivers compete for the same devices and
> > +       whichever is loaded first wins.
> > +
> > +       If unsure, say N.
> > diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
> > index d6bc972d47c7..e89967ef0cd5 100644
> > --- a/drivers/gpu/nova-core/driver.rs
> > +++ b/drivers/gpu/nova-core/driver.rs
> > @@ -105,6 +105,10 @@ fn probe<'bound>(
> >          dev_dbg!(pdev, "Probe Nova Core GPU driver.\n");
> >
> >          try_pin_init!(NovaCore {
> > +            _: {
> > +                crate::NovaCoreModule::check_bind_allowed(pdev)?;
> > +            },
> > +
> >              _: {
> >                  pdev.enable_device_mem()?;
> >                  pdev.set_master();
> > diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/nova_core.rs
> > index 84f777844592..483e5c1d427b 100644
> > --- a/drivers/gpu/nova-core/nova_core.rs
> > +++ b/drivers/gpu/nova-core/nova_core.rs
> > @@ -68,6 +68,25 @@ pub(crate) fn debugfs_data<'a>(_dev: &'a device::Device<device::Bound>) -> &'a D
> >      }
> >  }
> >
> > +impl NovaCoreModule {
> > +    /// Check whether nova-core is allowed to bind to GPUs.
> > +    ///
> > +    /// Binding needs to be requested explicitly, either through the
> > +    /// NOVA_CORE_BIND_GSP Kconfig option or the `bind_gsp` module parameter.
> > +    /// Otherwise, NVIDIA GPUs are left to other drivers, such as nouveau.
> > +    pub(crate) fn check_bind_allowed(pdev: &pci::Device<device::Core<'_>>) -> Result {
> > +        if crate::module_parameters::bind_gsp.value() {
> > +            return Ok(());
> > +        }
>
> This will reject binding via sysfs, which I think should still be allowed
> despite CONFIG_NOVA_CORE_BIND_GSP. I wonder if we can support such cases just by
> setting ID table to override_only if the config option is set?
>
> If module parameter is set, then we can pci_add_dynid to add a match without
> override_only being set.
>

While I think it "should" be allowed, it's not a simple case to just make work,

the current override stuff is vfio only so we'd need to extend the PCI
override, which I think if this is something we want people can do it
later, it's over complicating this series, whose main goal is stop
distros doing stupid things, not enable users to do more stupid
things.

Dave.
