Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 687A0606A31D
	for <nouveau@archiver.kernel.org>; Thu, 10 Dec 2026 14:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fxr9sHvB
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 537A1112B3E;
	Thu, 10 Dec 2026 14:07:48 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 3BA8D405C4;
	Thu, 10 Dec 2026 14:07:43 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796911663;
 b=Af2lPSQE6COk+/fDEljD7CUMVIeSZ0C0OE80qQKdG/z50Ik9fKTHmntyUgeoDt9B6X3Kv
 q3XDLcCF5rp31T2CzRAG96y02DyFBzvySj6o0cobe6zKLpka8bbmNyIG1rbVnCbCQNCH1lF
 5DQk1UiyLjIboxl03enGFwem0zWVNqbS7/vT47wYo2QiYWyArawpnebBsxEMKmqYFdQBAIx
 XKUlRyAt+aeIhY1bY4CSyfS0Bt/830RDZZ5ZcKIfsMT5ujzyVeYvY86qw94jdY6oW6EYMFx
 i3tkiKC/eQP741qOBfdEDtdUGwlT3aMkZJG7WuW6bJ6NEnMlx0huer7frSaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796911663; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=iII1mhV8Z+eXO2DL1IBsnZ7HVytI+t1u3EwSadbyK6o=;
 b=oek903rvdKwyXaCdfoSJC73skdRtAKohw2X/Kkle5LJXw5pp5CBb4mfT3137a+2P+N/O7
 nsWPv8YiylZ0VGvQ/m8qx86UwzwqmbeatDQC7mquyKKwS3+s1pyxe6l35HoL3RhQm5UZpDv
 Xvq09160ejAUXpwstVBOuxwuLVjlpiIMmnyZbgIKB3usdLdnzjrWH37V3hptVmI+S9HcYmN
 IfP/48Knm/RCIoFg+FCZfmSCZs4DilHi6UmdC1aZ+FfSaN66+nb3FtoJvBihqzjfEWJVkje
 GErsgl3Fhx3HbpFO72vJoxIl4NIaMJFxsDZK//2IZnbAlTKQVFAodN6F7JAA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=intel.com header.i=@intel.com;
 arc=none;
 dmarc=pass header.from=linux.intel.com policy.dmarc=none
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=intel.com header.i=@intel.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used Org Domain Record) header.from=linux.intel.com
 policy.dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 0FD0940055
	for <nouveau@lists.freedesktop.org>; Thu, 10 Dec 2026 14:07:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	by gabe.freedesktop.org (Postfix) with ESMTPS id CC00810E067;
	Thu, 10 Dec 2026 14:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911655; x=1828447655;
  h=mime-version:content-transfer-encoding:in-reply-to:
   references:subject:from:cc:to:date:message-id;
  bh=iII1mhV8Z+eXO2DL1IBsnZ7HVytI+t1u3EwSadbyK6o=;
  b=Fxr9sHvBTE7npe9iESp8RID6H32T0nlEo8BMCV1E9QJMh8YfnAMSdO3F
   IMapE+ERdASAQ0bjt7L/2CZE7mB3Ew6ZHxzKyf2kNw/lpj35nbUKqH4qe
   2Jb/7MtMQdoa7zPquK9EXrtLzwx+KwHuKzU/PQSvOJVY+NYVZ6jPx7GG0
   3SNxhVavH/38oNld6bCskBz+bSZ63bXHYHxIz6q8uC3tHu4wglSeKCEEW
   UKcok/+QK4rcZIx1NbAC2RPtFePbMy9Mwj2P35I+pWnIr79ehEuLxfGrF
   uGOdxxfZXDeL9vHid6H1ObAAWYsmzXdAq4gKsqaIOIsFXhEsGbw3n5OKr
   g==;
X-CSE-ConnectionGUID: mU5FQgWMTZCcTzMsVl5rPA==
X-CSE-MsgGUID: 8gNhmdLYTsWVGJnky7RA8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5779494"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400";
   d="scan'208";a="5779494"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:07:34 -0800
X-CSE-ConnectionGUID: XcCUeMaORD+F9Zek03eoOA==
X-CSE-MsgGUID: rtlnFw1wQsWzJW+xp8LWjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400";
   d="scan'208";a="15704205"
Received: from hrotuna-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:07:28 -0800
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <06304278-540e-4326-8475-0fa0ecb51ef2@amd.com>
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
 <20261209-amd-staging-drm-next-v2-1-8d301401c16b@amd.com>
 <6e446e3e-1cde-4121-a6f2-2582b00b94ec@amd.com>
 <27e4d10c-992d-4c61-b690-b46d9d44269a@kernel.org>
 <06304278-540e-4326-8475-0fa0ecb51ef2@amd.com>
Subject: Re: [PATCH v2 1/6] drm/sysfs: add a gpu_type attribute
From: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
To: "Lazar, Lijo" <lijo.lazar@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian =?utf-8?q?K=C3=B6nig?= <christian.koenig@amd.com>,
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>,
 Jani Nikula <jani.nikula@linux.intel.com>, Lyude Paul <lyude@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Mario Limonciello <superm1@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>, Maxime Ripard <mripard@kernel.org>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Simona Vetter <simona@ffwll.ch>,
 Thomas =?utf-8?q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Tvrtko Ursulin <tursulin@ursulin.net>
Date: Thu, 10 Dec 2026 16:07:26 +0200
Message-ID: <179691164619.136079.9426672205250245524@jlahtine-mobl>
User-Agent: alot/0.13.dev2+g40c57d620
Message-ID-Hash: LPGHSC7IEI6I2BH3PTQX2EXWABDSLMOB
X-Message-ID-Hash: LPGHSC7IEI6I2BH3PTQX2EXWABDSLMOB
X-MailFrom: joonas.lahtinen@linux.intel.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: amd-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/LPGHSC7IEI6I2BH3PTQX2EXWABDSLMOB/>
Archived-At: 
 <https://lore.freedesktop.org/179691164619.136079.9426672205250245524@jlahtine-mobl/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Quoting Lazar, Lijo (2026-12-10 08:06:45)
>=20
>=20
> On 10-Dec-26 11:07 AM, Mario Limonciello wrote:
> >=20
> >=20
> > On 12/9/26 11:28 PM, Lazar, Lijo wrote:
> >>
> >>
> >> On 10-Dec-26 2:15 AM, Mario Limonciello wrote:
> >>> Userspace has no generic way to tell whether a DRM device is a
> >>> discrete or an integrated GPU.=C2=A0 A sysfs file can be read directl=
y by
> >>> scripts and udev rules, while an IOCTL needs a program to open the
> >>> device and issue it.
> >>>
> >>> Add a gpu_type enum to struct drm_device that drivers can set before
> >>> registering the device, and expose it as a read-only gpu_type file on
> >>> the card and render nodes.=C2=A0 It reads "integrated" or "discrete".
> >>>
> >>> The file is only present when a driver sets the type, so a driver that
> >>> has not been converted does not report a wrong answer.
> >>>
> >>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> >>> ---
> >>> =C2=A0 Documentation/ABI/testing/sysfs-class-drm |=C2=A0 9 ++++++++
> >>> =C2=A0 drivers/gpu/drm/drm_sysfs.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 38 ++++++++++++++++++=
++=20
> >>> + ++++++++++
> >>> =C2=A0 include/drm/drm_device.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 25 +++=
+++++++++++++++++
> >>> =C2=A0 3 files changed, 72 insertions(+)
> >>>
> >>> diff --git a/Documentation/ABI/testing/sysfs-class-drm b/=20
> >>> Documentation/ABI/testing/sysfs-class-drm
> >>> index d23fed5e29a74..fc28b32357293 100644
> >>> --- a/Documentation/ABI/testing/sysfs-class-drm
> >>> +++ b/Documentation/ABI/testing/sysfs-class-drm
> >>> @@ -6,3 +6,12 @@ Description:
> >>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 used to displa=
y the boot sequence.=C2=A0 If a display connected to
> >>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 the device was=
 used to display the boot sequence the file will
> >>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 be present and=
 contain "1".
> >>> +
> >>> +What:=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /sys/class/drm/.../g=
pu_type
> >>
> >> Can this be made as a generic dev_type?
> >>
> >> Thanks,
> >> Lijo
> >>
> >=20
> > Yeah of course.=C2=A0 Where are you going with this?=C2=A0 I wonder is =
the enum=20
> > sufficient enough when making this generic?
>=20
> I thought accel type (+ any variants) could use the same.

dev_type with "iGPU" or "dGPU" returns for integrated and discrete
GPUs respectively might make this easier to consume, indeed.

Regards, Joonas

> Thanks,
> Lijo
