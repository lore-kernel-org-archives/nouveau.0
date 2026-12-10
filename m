Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A34606A323
	for <nouveau@archiver.kernel.org>; Thu, 10 Dec 2026 10:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nVaMMYeC
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id CB918112A04;
	Thu, 10 Dec 2026 10:57:54 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id ABDC54059D;
	Thu, 10 Dec 2026 10:57:49 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796900269;
 b=IaaH/fX3dAbwaUSNuDciUUi/IY1NI2/siMzClopzaJ0AuuPgGMIZ214hxjHxAa1VX/DmK
 EqcO3QgF0W3YlhwKw5s0GKivKc+7if45GVzquMeaFF2sHXUu8WKghjnNk42CjzFQ2hl/FHF
 yjIVG2XZ7BsN0LCvRMLZSRFQr1YDPvn9g9JYH1nmWrsLQLsjhChQzxr8rCFXO7jFUy9dYXt
 76GruVL+ymWvHaLBoXfQm3+E+hYmReCjOO/fiD3tTGtUHmIWuJpi9Ml8ZSEQlLKO6a/ZtHu
 U5YtauZVjKM78gTnrV98HohFGH5djWT486JxwL2H8s8ANjgwpg9ooKDrKm7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796900269; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=4LgWEOMkkpAQRpk2rte3GAfIJ0D453EPOWhSgfw6PsY=;
 b=GAxhG6cz8DA7N2806turHk5ppyzhlLa6n5HpYIEK86A+f444Cc86eydVs9kJzyaMADkKZ
 T67QE8IVLj8/1fYJodkKELiEzjdLrZaVnrtS/73BHOGRSDtM9/M/GfGzXTpO8PeBUPt76hf
 4ZNwlvgc7nfsJouMx8q/zRrL5/Ik9crh8t+t5oVXwvtlvvmu+H6asp0XOxwJP1gCJAY0820
 RJloLmxPkc0i0gk6lroIYmX36bjWoymm4EiclASxNrjGYcAYYG0/tm3KdrfGXdClDB2DQdt
 6nU/dQwhQtsc46QNswF8CIEoziCriXHLp3cZyJX2bu7kDUxNC3CeAlMCzWuw==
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
	by kara.freedesktop.org (Postfix) with ESMTPS id 738E940055
	for <nouveau@lists.freedesktop.org>; Thu, 10 Dec 2026 10:57:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3CF8510E4A8;
	Thu, 10 Dec 2026 10:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796900261; x=1828436261;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version;
  bh=4LgWEOMkkpAQRpk2rte3GAfIJ0D453EPOWhSgfw6PsY=;
  b=nVaMMYeCNfqrnkKF5e/lDcvBShXF55OVXPJpSBhli+sS0EoX0sARXNk7
   fbeJ2U5yVfiIIAUS4C1kbAZzAE5iK4f7J5tyrF9iqU3eYNnMkQ0KVp8SW
   pNvm+NFq8PBptCGAR1pRuhnIIui7ilQSXffOEZSfPbYmoFnKAV4pDJ2iP
   AUIC/olaWelNCWA+92nR9HCppEPgwXuWt7Il+3E/XHM9PYqND5/HTIKm8
   se3Eew8CoT91zWYTnyzMT8xznGnCp5pFlaWgUAiAYMOpFpqzy6XMHFFj7
   jDyozYvy1+BzS1zXHZuRaDjo2RAKqn/NvLWeQ3XFnK/YOFe9Gt8Pqp0TA
   g==;
X-CSE-ConnectionGUID: P4o8Dr+2TsKeLQ+RyLD9IA==
X-CSE-MsgGUID: h96euQc4SlO9CVy/G9jgWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5919045"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400";
   d="scan'208";a="5919045"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:57:39 -0800
X-CSE-ConnectionGUID: Tml5O/p8RNKNfOt1DcAQWw==
X-CSE-MsgGUID: ir5P6h2xQMGFsahwKQEuzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400";
   d="scan'208";a="15667928"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.32])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:57:34 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Matthew Brost <matthew.brost@intel.com>, Mario Limonciello
 <mario.limonciello@amd.com>
Subject: Re: [PATCH v2 4/6] drm/xe: report the GPU type
In-Reply-To: <axnGvuHHEADEz+wH@gsse-cloud1.jf.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
 <20261209-amd-staging-drm-next-v2-4-8d301401c16b@amd.com>
 <axnGvuHHEADEz+wH@gsse-cloud1.jf.intel.com>
Date: Thu, 10 Dec 2026 12:57:30 +0200
Message-ID: <6cf54a48505f052ea6d27e8a9ec5af70115b76bf@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
Message-ID-Hash: SZYJQTKPQYEHY6QZI26ZGEJF3CG4QIR2
X-Message-ID-Hash: SZYJQTKPQYEHY6QZI26ZGEJF3CG4QIR2
X-MailFrom: jani.nikula@intel.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>,
 Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Danilo Krummrich <dakr@kernel.org>, amd-gfx@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/SZYJQTKPQYEHY6QZI26ZGEJF3CG4QIR2/>
Archived-At: 
 <https://lore.freedesktop.org/6cf54a48505f052ea6d27e8a9ec5af70115b76bf@intel.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026, Matthew Brost <matthew.brost@intel.com> wrote:
> On Wed, Dec 09, 2026 at 02:45:19PM -0600, Mario Limonciello wrote:
>> Set drm_device->gpu_type so that the generic gpu_type sysfs attribute
>> reports whether the device is discrete or integrated.  The type comes
>> from IS_DGFX().
>> 
>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
>> ---
>>  drivers/gpu/drm/xe/xe_device.c | 2 ++
>>  1 file changed, 2 insertions(+)
>> 
>> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
>> index 7e6027f49a4ca..5235eaee5dc91 100644
>> --- a/drivers/gpu/drm/xe/xe_device.c
>> +++ b/drivers/gpu/drm/xe/xe_device.c
>> @@ -1049,6 +1049,8 @@ int xe_device_probe(struct xe_device *xe)
>>  	if (err)
>>  		return err;
>>  
>> +	xe->drm.gpu_type = IS_DGFX(xe) ? DRM_GPU_DISCRETE : DRM_GPU_INTEGRATED;
>
> No opinion on if DRM_GPU_* is needed but should DRM provide an inline
> helper to set the gpu_type field?

Yeah, it would be helpful for future refactoring, should something
arise.

BR,
Jani.

>
> Either way, if this series lands:
> Reviewed-by: Matthew Brost <matthew.brost@intel.com>
>
>> +
>>  	err = drm_dev_register(&xe->drm, 0);
>>  	if (err)
>>  		return err;
>> 
>> -- 
>> 2.43.0
>> 

-- 
Jani Nikula, Intel
