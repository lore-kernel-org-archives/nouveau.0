Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0CB606A33F
	for <nouveau@archiver.kernel.org>; Fri, 11 Dec 2026 14:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqXKPXL2
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3813E113450;
	Fri, 11 Dec 2026 14:24:58 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 20FF140646;
	Fri, 11 Dec 2026 14:24:53 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796999092;
 b=ioGyWnvDQ0kCycPoUGToaP09oC7NsMegGM6qrPVRQPv3fJS2QOAvDXxbkMut+M4cD7qTl
 6ig2UVYwLLKXmSnK8P5hQuZTEF7qbnbH9Dm9yP7IpoyydxTS4V9NMHQ/VCd2bAoc0JSiqOJ
 DFhTahzeeo39V7lOFZ5/wZ2Aza9khvpGT66i5HSdoA6MKGi4uVtALWyeHghzisKG7/oXfhe
 9gJvpHRGuCniFYNp/L8Tu2c1Qmlbt8gJjGNbgMdMhAVzNGZ28QfaozCqYcDs2aZLIbvSbXt
 NJSohYHG0a/LbvlnTDiHfESISyaHyjpyGAU8tau34VrO81AHPdyBoQ+tc2vA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796999092; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=ZLfBgWJUVYzuc5h4HxwhXssOa+4T/y0AAoBeFjOsYT8=;
 b=yinMi23+1I9QJ9Pr/u/bMzB/ebUYREEEF8rlx4RwjtnPo00k0Q4Q239aWqoMz+tbDbGYt
 Sw/5iNXN9cZNyVmILZ5yNx5nRc2dt2yjAmTM1w4BhKtKH3FizamPMlDConYEQgg5DxsqQ0K
 59yNisUa9lFc5fHCoHIpD0imBY7oGhNEiFk4CFBemj0ulYMSphDnOroqHP2emC/XiQWWEWc
 kSfYHoH3ydgusMot8RU+bmbCTozfeBaydrbHQkzyaBzoCdeBzIJF1QsgGzDZLPpDEHAVNt4
 GV9NpLWrtCOpjJvDaCN1ca7SbUXEyooWKkPV2bH/e//wYiirZx6r59GojkFQ==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 4E4A84022A
	for <nouveau@lists.freedesktop.org>; Fri, 11 Dec 2026 14:24:50 +0000 (UTC)
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com
 [209.85.210.45])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 37DC7113426
	for <nouveau@lists.freedesktop.org>; Fri, 11 Dec 2026 14:24:45 +0000 (UTC)
Received: by mail-ot1-f45.google.com with SMTP id
 46e09a7af769-86156081432so180803a34.0
        for <nouveau@lists.freedesktop.org>;
 Fri, 11 Dec 2026 06:24:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796999084; cv=none;
        d=google.com; s=arc-20260327;
        b=ELFLlbFmwIK1wusmIk3Si5HFH7cr+aY7jFWaYOznbj3cjn72MSSac5AxG2VetncZnw
         wXTPnKRMyHeoJmCLA20rojB0NBFHlWmXLZgmBphYTqJWyh3qzFKMtcRCj7KumjqfHqS+
         Y+L6JQhtcsILZ817iPJxe14DomoEKgrzmKR1GWSJrlN3TCMM9LVECmdRNZl6HnuEfYNW
         3b1ZLfUU9X1vQMuMG6FgYNUWgvwzIfXM0ihSUgLscXzNAM/1/6Ybao4t9ECUJjYzwS5I
         ivAPcOaGTH38DzrIU9L3i0S1cHfn6cEVCTq+fUA02vfX5Qy9vUktTucalpvNyHe5rCNS
         H5+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZLfBgWJUVYzuc5h4HxwhXssOa+4T/y0AAoBeFjOsYT8=;
        fh=doU+nCvEwq/8EzemrFdsEK2Lkp176bnJgN59/KdnhPM=;
        b=ftbYvYszq2bAFado0L2wC/jGyHQaaW48Sg7cSWu83u4p1oUpR1dR46HhjrF3MCbSrv
         ks+c2XZ5Cf9/fp0lf7sUhitHJgByF+0q0cRtHwden3Q3gpKB+Q/877b+0ri4qu//qDRc
         7YwxzVjd6D3Lgg0NQEHSipaht7BjaCBUAgkbW8U8MDB9nt6FYCDAZujg566AkaiguYh8
         sBfF8mLa+eoLoSq9M0v7juQb7ssb5KDrhqwi1Msw8z7Lyya8GBW2Fz/avoFpLs3zPwqy
         6dWYfmHJvVwfeV/I4jcTxFgFSMs9d1qGU2/FjFGX++UODGhAnLcf3LFfA9dygUNh91VA
         /J+A==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999084; x=1797603884;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZLfBgWJUVYzuc5h4HxwhXssOa+4T/y0AAoBeFjOsYT8=;
        b=VqXKPXL26JxQe0hQzQfOGm20SW2gHn3uKtNTPd3+lH8sH5i/gMjkbwE9M/5Qsi/YV4
         eqLbLDmL1m5fkRAsI/JzcOqWgPKZt2BP41qxTS5UgFLB58WhdFRI/szVigMAgKX9ifeW
         BMXle2bGYgB9E7x/UyzxuRrzUU9Xc5CCFzL4wCSTi7IoTtHZ2SHnq21LrcjHoOyjte8B
         dG3yt4ZdX4P+2daOZaz60p/+p+z7uK+MciUp9L/vpgUUaoI0TutS0wBdb9rQUk0LXxVR
         1tKyn2wwC8D7PgjGKKMeV48gXNwV46Y0HetfnxUgh5Oqi3WcPA5fUBcZklUBWycScBOk
         ggQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999084; x=1797603884;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZLfBgWJUVYzuc5h4HxwhXssOa+4T/y0AAoBeFjOsYT8=;
        b=1qiBg6ylU2FFkNJdcSlsFbrpAoysotwBXZn8AwxedJGD7Ebm1esK7sWZ0cjCx2Z5eM
         e4/4v7OJnxJvvyjWjSmqajqH2qellu7ke6bJTIPhT6e6XJ9QJIuSpuKXzaK8WRCwj7Hl
         BQTl3UAQVkqXJLkmE3qz53D50S4Q7YUCAd7I8cPsIDLm4KlyNcb2zR5T08clmp7kv5IA
         9nYcWTLAIe+9OHU6zndTNFgG0r/CnIdWFniXmmZS+hZdX5XpezXcYt2fSojdkFTMA/+8
         wwLp/YOlXN6mLi6ocDxo+wLzxFzhRuuB9TlrSuaxUo18VzMoqrNnh3m0XrcB0G6RJneO
         f3uQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGxFEb81EAEdWep+OBeENl8WwKVVHITHbRKCGoq2Ph8mVgb7FJ11MK4W4oRY/EAeL3mVcR4J56q@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9og5NJAFgd6XeF7kQsqv2ooayBNTlkGd2zb9ccpFBKmg4QcIWF
	oRVve1T65v/5iuZ4BRrXYH2IOBMwj3RP5KkY5O6s2raF4d5eKaNNZw/q4/9I0BoAsi/d9wrpDL2
	2UlxniHu9abztb8pmP93amO5aYEC4/f0=
X-Gm-Gg: AZFdTZff4pZcWkWLozZmPj3Jp1R8CiwH9u/GsvbCrZW0V4HoRMwRaTjJxrhWhGnFetK
	toel43u11jf2Gi8EiBNai6c4aeDmf7l9uq7SLTWqyJgdbNrcmOdgzIl05neJgIKklnfRV33/dxU
	ukPmDQTqYATFziLG8namUf0MQ0HTnoGnwuN+S8pRKMcn/z7YXV11t/a+cTo1OAla2/61LTn4ZQl
	2Cfg1EXoWBBJkxPTFYmqKKD+erKZ1+/6qgxrCEMrG7UswIcNLwkgSwrBsICp/dtZRv10h0YgIh8
	1RGadSuT4JBZGH4Spmn9bFYWqAUe9RF1wVtehJlzKeKv4KIkGfEasg+Xt5xW3ebT4zDGBVVBnDF
	g4nC4edPorFDumhN+rfLj05/UVfNVoWAWwOecNz/ztT0zgEwXkCX30B475WprMy8VMOyRRGanh8
	cE8G6L1h155/LlsruWYBHWTW49P9ONUM5ceWkNtfC1puXBYN6B0CQN3tffafU=
X-Received: by 2002:a05:6820:c0c9:10b0:6d4:d6ba:c744 with SMTP id
 006d021491bc7-71c4cc272d1mr2359167eaf.0.1796999084124; Fri, 11 Dec 2026
 06:24:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
 <20261209-amd-staging-drm-next-v2-1-8d301401c16b@amd.com>
 <6e446e3e-1cde-4121-a6f2-2582b00b94ec@amd.com>
 <27e4d10c-992d-4c61-b690-b46d9d44269a@kernel.org>
 <06304278-540e-4326-8475-0fa0ecb51ef2@amd.com>
 <179691164619.136079.9426672205250245524@jlahtine-mobl>
 <1edd47f1-2d0c-4905-afd3-04c518d64d67@amd.com>
 <179697451416.14906.4974993424935964073@jlahtine-mobl>
In-Reply-To: <179697451416.14906.4974993424935964073@jlahtine-mobl>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Fri, 11 Dec 2026 09:24:32 -0500
X-Gm-Features: Aa3M54pG0UsfqISctzZ27a9yDSWYnof6YC4v0IQ54FF8dQVETl0vXnHH0hYeRkE
Message-ID: 
 <CADnq5_Pdj1Drw_r3==SRQmdig4BsZfS+Ax+rW+RTQgvmwE9hng@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] drm/sysfs: add a gpu_type attribute
To: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Message-ID-Hash: 7KJZS3PVALFCOJ7KFGGL4Y5MAWCF4CHD
X-Message-ID-Hash: 7KJZS3PVALFCOJ7KFGGL4Y5MAWCF4CHD
X-MailFrom: alexdeucher@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: "Lazar, Lijo" <lijo.lazar@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Mario Limonciello <superm1@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>, Maxime Ripard <mripard@kernel.org>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, amd-gfx@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/7KJZS3PVALFCOJ7KFGGL4Y5MAWCF4CHD/>
Archived-At: 
 <https://lore.freedesktop.org/CADnq5_Pdj1Drw_r3==SRQmdig4BsZfS+Ax+rW+RTQgvmwE9hng@mail.gmail.com/>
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

On Fri, Dec 11, 2026 at 2:51=E2=80=AFAM Joonas Lahtinen
<joonas.lahtinen@linux.intel.com> wrote:
>
> Quoting Mario Limonciello (2026-12-10 16:25:43)
> >
> >
> > On 12/10/26 08:07, Joonas Lahtinen wrote:
> > > Quoting Lazar, Lijo (2026-12-10 08:06:45)
> > >>
> > >>
> > >> On 10-Dec-26 11:07 AM, Mario Limonciello wrote:
> > >>>
> > >>>
> > >>> On 12/9/26 11:28 PM, Lazar, Lijo wrote:
> > >>>>
> > >>>>
> > >>>> On 10-Dec-26 2:15 AM, Mario Limonciello wrote:
> > >>>>> Userspace has no generic way to tell whether a DRM device is a
> > >>>>> discrete or an integrated GPU.  A sysfs file can be read directly=
 by
> > >>>>> scripts and udev rules, while an IOCTL needs a program to open th=
e
> > >>>>> device and issue it.
> > >>>>>
> > >>>>> Add a gpu_type enum to struct drm_device that drivers can set bef=
ore
> > >>>>> registering the device, and expose it as a read-only gpu_type fil=
e on
> > >>>>> the card and render nodes.  It reads "integrated" or "discrete".
> > >>>>>
> > >>>>> The file is only present when a driver sets the type, so a driver=
 that
> > >>>>> has not been converted does not report a wrong answer.
> > >>>>>
> > >>>>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> > >>>>> ---
> > >>>>>    Documentation/ABI/testing/sysfs-class-drm |  9 ++++++++
> > >>>>>    drivers/gpu/drm/drm_sysfs.c               | 38 +++++++++++++++=
+++++
> > >>>>> + ++++++++++
> > >>>>>    include/drm/drm_device.h                  | 25 +++++++++++++++=
+++++
> > >>>>>    3 files changed, 72 insertions(+)
> > >>>>>
> > >>>>> diff --git a/Documentation/ABI/testing/sysfs-class-drm b/
> > >>>>> Documentation/ABI/testing/sysfs-class-drm
> > >>>>> index d23fed5e29a74..fc28b32357293 100644
> > >>>>> --- a/Documentation/ABI/testing/sysfs-class-drm
> > >>>>> +++ b/Documentation/ABI/testing/sysfs-class-drm
> > >>>>> @@ -6,3 +6,12 @@ Description:
> > >>>>>            used to display the boot sequence.  If a display conne=
cted to
> > >>>>>            the device was used to display the boot sequence the f=
ile will
> > >>>>>            be present and contain "1".
> > >>>>> +
> > >>>>> +What:        /sys/class/drm/.../gpu_type
> > >>>>
> > >>>> Can this be made as a generic dev_type?
> > >>>>
> > >>>> Thanks,
> > >>>> Lijo
> > >>>>
> > >>>
> > >>> Yeah of course.  Where are you going with this?  I wonder is the en=
um
> > >>> sufficient enough when making this generic?
> > >>
> > >> I thought accel type (+ any variants) could use the same.
> > >
> > > dev_type with "iGPU" or "dGPU" returns for integrated and discrete
> > > GPUs respectively might make this easier to consume, indeed.
> > >
> >
> > As we have other types of accelerators besides GPUs, I'm cautious to us=
e
> > GPU in the name.
>
> But that'd be only returned for the GPU devices? I'd assume you would
> then return "iNPU", "dTPU" or whatever for other class of devices.
>
> > That's why I intentionally picked 'integrated' and 'discrete'.
>
> I'm not sure the classification of integrated vs. discrete is that
> clear cut outside of GPUs, or even within GPUs.
>
> Is it memory access over PCIe vs UMA? Is it presence of VRAM? What
> about accelerator without UMA but no VRAM? Being on same SoC as CPU?
>
> If it's about UMA or not, then wouldn't it make more sense to call
> it "is_uma" or something along those lines.
>

Maybe instead of type, the attribute should be local_memory or
dev_memory or something like that?  I think the presence of local
memory is what we are trying to convey here?

Alex
