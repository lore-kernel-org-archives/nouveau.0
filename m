Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1872E606A31A
	for <nouveau@archiver.kernel.org>; Thu, 24 Dec 2026 15:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=silasmueller.de header.i=@silasmueller.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=npHQORYu;
	dkim=pass header.d=silasmueller.de header.i=@silasmueller.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=cBHu3lsz
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 7BF1E10E84A;
	Thu, 24 Dec 2026 15:36:09 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 625124067F;
	Thu, 24 Dec 2026 15:36:04 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798126564;
 b=PojyNiPwtP4s3rBsfounSK3CFwozOmuugupyHG2Zzhbt33sofMDqdd16JTK+2I+yZnpcg
 jXA/ufiGFrlD9oQ0K957aI3iQJPJktgPmg7O8i6zZ1D/YlRcB4atvAwhkky8CnOvAub4klC
 Ry0CWSdkf9yZ2TcA9Hkl4rnZ2fX6P+pH0+PN64aQ5F1EgHgz08tU6nLy4e23MIxdNNU6M7K
 fAZUUKTGPa1lceWMtlMhbQzxQuX62GzpS9vDriHnG0yAR2DPRv39AblanqyZ/jclpo1X41L
 frtumEO3fkwV4SNQDi6MKMzSfKmxQ/F66mmGmcDFfa9oLfaNNfOxjlX5G0YA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798126564; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=rlNZanl/iKWOo3FNILkLSkw83hzsEkgGGzMonZd3gCo=;
 b=T8Ylu7h9aQicqa4wf8EpIdypBzdgVLW72FAGTsioGWSkkK7WdK+XqTrdkhUDJjjgym4OK
 iLBEsa8kkHlgayMc9BIW66kqmSK5FsTIxmkx7ik230l61Bjk85CYIxW1LK+8SEpamlSzUXz
 0tQr0JVmlfzNWtfABx/baanhcn0uCKW/GBSMJJyIFFsS+6kP8niTZ3N0LvOHlcCxx+M63SG
 CVCRpYPHJRYeXRj0rzT8OIYVbxTWCStAeV905sO1n2bD+whuEWQ3YyfuRfp1oVM148AjHKe
 RyrgLAyJL1UIgnDLRaK5uokQkYabIkJo4m24rsDr2OXqc/RL+F8f+erERE8Q==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=fail header.d=silasmueller.de;
 arc=pass;
 dmarc=none
Authentication-Results: mail.freedesktop.org;
 dkim=fail header.d=silasmueller.de; arc=pass; dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 8C228403AC
	for <nouveau@lists.freedesktop.org>; Wed, 23 Dec 2026 08:36:00 +0000 (UTC)
X-Greylist: delayed 359 seconds by postgrey-1.36 at gabe;
 Wed, 23 Dec 2026 08:35:55 UTC
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de
 [81.169.146.165])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0CC0510E0C7;
	Wed, 23 Dec 2026 08:35:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1798014227; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=bwjZH2aDDFnvT0JoKIWJb3fpWRDdczvCkoH14LKciFvOXZVCWt8hFLdWKeH8JpxBnB
    Ieb68rGPljbsGZuDolPDJ7f3qalcICacnCC6jAdRYD306kpJgKjJlmo4G4asxRMUGG8K
    +Ulr2sa3t8Bh7NKpNLNuPkMcFS1d7q63o8iDG53gdeihK/Ahoi+TKz1yAyw63yWg2/cY
    fruahqVlY6HBXpChFCJJ4aNTGvQuoE1OwDQz3EzZT38dplaHtceoVCKdaxb2V5bc24y3
    pJ6T+4Te3PTfzqWnXuAlHExmkGcp4qZ1DCjp3E1EiSz/NUBG/kd9BpgZ0TubmkHGdDcX
    hQsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798014227;
    s=strato-dkim-0002; d=strato.com;
    h=Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date:Cc:Date:
    From:Subject:Sender;
    bh=rlNZanl/iKWOo3FNILkLSkw83hzsEkgGGzMonZd3gCo=;
    b=LYBX30EBzYrswG/MdPbH0h+HeAj+lRbnue/6Ql2tk9qZK53Nzq8pF4dtrvI6odqTYP
    vB7sU0MffSngh1QGc3frutmwtZkSaiRA4f5vvZBxtP1F7qJKsfjrwawF4L6kucOWHQY1
    GLaMCncN/gcM+gmi4CTaTivJJSh4lioA7A3Jfx5pAnAQIsTRRoSpJEDy1RlPvtxj4qPO
    r5yld5KTB43GnNPw+zYRD/VOChTvML+i8tQ40WEWQlImBL2D+EYw0zU8c02GqMC6OxBm
    TH9ncPCa7HkQnt6DP1uWRDsbJHuZeg7aiHJg+XWGvHx38+xYMY1po1+n78YEofr4bWmj
    WyKg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798014227;
    s=strato-dkim-0002; d=silasmueller.de;
    h=Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date:Cc:Date:
    From:Subject:Sender;
    bh=rlNZanl/iKWOo3FNILkLSkw83hzsEkgGGzMonZd3gCo=;
    b=npHQORYue464EgoIL+Jv2Ki6dvAT58Z2TtJPPFOHgyCvYUhPBWccKDQM2GK0AG6Ggs
    7L0lmTcEekdzscfBxOq1HgWdurIg3bHm/6M0YhjAdLgsT+wfBJ4mPD9XRVx62Z2m9/d3
    bxps4tliBe4KiLUN1WkgZ93Mlrz25nd0WegB+sWRpp1wt4QjyhxRugjQTCMyNl5GDJYh
    nHKz1rm8OUiJWTWQ3DDwSfy8l7IpxSjbqUqlxTYOKl+MHNHYCf5xlb4efokcEzlf+OwS
    /r8M6laoNL6Et6B2th31opZK2dolsjc1M+L/TygX5wIsCELk/ABak0bvpwcHj0QyFYrj
    gxYw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798014227;
    s=strato-dkim-0003; d=silasmueller.de;
    h=Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date:Cc:Date:
    From:Subject:Sender;
    bh=rlNZanl/iKWOo3FNILkLSkw83hzsEkgGGzMonZd3gCo=;
    b=cBHu3lszWeNxMLb7B/CrmSr14l38A7DK8aZUsXgOWUWQjjlD8AJuYNdrbzeBvKtYhb
    ffB9R8lsfx8Jv4yjE4CQ==
X-RZG-AUTH: 
 ":K2UQfVWqW+xBL7FsIGMkiIfpnrOk5YR9njkZ1CfI9YgF9JSN8527q1LYilyENBJlTxuwxeq1"
Received: from
 open-xchange-core-mw-gw-9.open-xchange-core-mw-hazelcast-headless.open-xchange.svc.cluster.local
    by smtp-ox.front (RZmta 55.6.9 AUTH)
    with ESMTPSA id Id65162BN8Nl622
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256 bits))
	(Client did not present a certificate);
    Wed, 23 Dec 2026 09:23:47 +0100 (CET)
Date: Wed, 23 Dec 2026 09:23:47 +0100 (CET)
From: =?UTF-8?Q?Silas_M=C3=BCller?= <github@silasmueller.de>
To: Arthur Rasmusson <arthur@vgpu.io>, Danilo Krummrich <dakr@kernel.org>
Message-ID: <1725902202.211188.1798014227305@webmail.strato.de>
In-Reply-To: 
 <wREQpYucUfOqJ8m_J8-lQrhQFNlpXLgtfJal3ORcqH3x_MnPOK4bGVO5RcOq57emhOhLjns5E16SsfDOOcx1b-6jaIQoQOEiKLcz2nW1-qA=@vgpu.io>
References: 
 <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io>
 <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
 <wREQpYucUfOqJ8m_J8-lQrhQFNlpXLgtfJal3ORcqH3x_MnPOK4bGVO5RcOq57emhOhLjns5E16SsfDOOcx1b-6jaIQoQOEiKLcz2nW1-qA=@vgpu.io>
Subject: Re: [RFC] vfio/vgsp: mediated vGPU driver for GSP-capable NVIDIA
 GPUs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.46.154
X-Originating-Port: 48890
X-Originating-Client: open-xchange-appsuite
X-MailFrom: github@silasmueller.de
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: IQA7AINUGQN2T4DNDVB4QIMERBOKOKUM
X-Message-ID-Hash: IQA7AINUGQN2T4DNDVB4QIMERBOKOKUM
X-Mailman-Approved-At: Thu, 24 Dec 2026 15:36:01 +0000
CC: "alex@shazbot.org" <alex@shazbot.org>, "jgg@nvidia.com" <jgg@nvidia.com>,
 "kevin.tian@intel.com" <kevin.tian@intel.com>,
 "kwankhede@nvidia.com" <kwankhede@nvidia.com>,
 "acourbot@nvidia.com" <acourbot@nvidia.com>,
 "airlied@redhat.com" <airlied@redhat.com>,
 "simona.vetter@ffwll.ch" <simona.vetter@ffwll.ch>,
 "aliceryhl@google.com" <aliceryhl@google.com>,
 "lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>,
 "bhelgaas@google.com" <bhelgaas@google.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "nova-gpu@lists.linux.dev" <nova-gpu@lists.linux.dev>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "nouveau@lists.freedesktop.org" <nouveau@lists.freedesktop.org>,
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/IQA7AINUGQN2T4DNDVB4QIMERBOKOKUM/>
Archived-At: 
 <https://lore.freedesktop.org/1725902202.211188.1798014227305@webmail.strato.de/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Arthur, Hi Danilo,

@Arthur I briefly reviewed your work, and agree that there must be a
way to virtualize GPUs when the hardware is capable to do so, no matter
the fact that there is no support in the product description.

The approach to emulate the GSP for a full guest without driver
modification is also the right path in my opinion. But I am not sure if
such a thing should happen in kernelspace.

I implemented this approach using vfio-user-rs as a userspace device
that emulates PCI and GSP to utilize the GPU in guest environments. This
works with nvidia-open, nouveau and Windows guests. For nova and
nvdriver I just tested if the driver initializes, which it does.
Research prototype Leandro VFIO: https://github.com/silasmue/Caraxes
[AI coded prototype]

Most of this does not need kernel code. For example a short CUDA launch
takes about 9us in the guest and 7us on bare-metal which is totally
acceptable. If the kernel gets extended to support such use cases I
think it should be a small interface that provides what userspace cannot
do very well:

 - fixed VRAM and time-slices for processes (mostly VMs)
 - GPU pagetable updates that are checked by the kernel, not safe in
   userspace with CAP_SYS_ADMIN
 - GPU page faults delivered to the process that owns the channel, this
   may give us real UVM in VMs which vGPU only supports 1:1 (one GPU or
   MIG instance per VM)
 - GPU interrupts passed directly to the VM

For full SR-IOV capable devices this may not be necessary because the VF
can handle most of that. If it works only partly, the VF could sit
behind this interface and give vfio-user a point to interact with the
card directly, comparable to KVM.

I will create a PoC for the nvidia-open driver at some point, if this
works it could be a suitable approach for nova as well.

Best regards,

Silas
