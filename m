Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE45606B7E9
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 16:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SdtyVJpM
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 64FF1113215;
	Thu, 17 Dec 2026 16:06:36 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 566B04065F;
	Thu, 17 Dec 2026 16:06:31 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797523591;
 b=uUjmQnqDy1F7s6ttjQS/QGWk2Dt3xixuW0StHoCC8VAcwM6wh8Tzvdg0UxWeKU1jiQUym
 Qktc30hf2GveStPzFH9mPJ9yNZJnw4rh5V51TMud/BmaHqdMRGQCrdQI4+8UrZC+JlCcToh
 OKDrFjtJvDxV/YX3XOHKzeKJ8SkGoLMXWSnJyWTAiVOKk79Qgbpql9qBVIe5UDVO/aA2oA0
 SZ+EzZCN4VuoDRH4raDMvS7VQpH/aWsyvvR9xl5LPbKH0Xpx9U2wO8HfDRwL4oAai7UpyOI
 Kk/QJ25l5MNZOjtZRBENHucSOCn2xGqmrbTtobrD26fExZwusJMjkRvbnlTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797523591; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=tRefZjX/z/JjYD371hUi+LPspg/QhWxkKw0UaMxAgts=;
 b=GlRqXKB8Shu3TgiYqAbQZJ6D1agWW7e/TxzfwfFo2TcfyIt7yaOyNm5Q6lGCYzsMFTLmo
 4DlOV1bJaFAn/yJlVkL8eid9Qn52XoL0uvrK0vtZbQyCSabFi1cX+R7CbKuIVvZ4YjvTx+c
 l4QZ8It3TtusJl54JRhtOXvCykaqILNhZGzlEo87h1uudXFCXNetogGubrUrlyPjZQ9AgrH
 SAUV8N7jMMV2IPoV99OjHRNkfbbEa+BcmuUslcP1irxXuCr8CbVFGZrTQ1+pniFixuGLDh6
 7VLVmaZBIhQSViWIe2SFzPDZJf1P6yzGqV+vdvsnD3gCK7BMWHa9JQ+pJ5rg==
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
	by kara.freedesktop.org (Postfix) with ESMTPS id 481C6403C3
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 16:06:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 119191131A8;
	Thu, 17 Dec 2026 16:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797523584; x=1829059584;
  h=date:from:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=smXshlyKjJ02PF1Ct76Wfcx4JyY87J+f+nloYqfuLy4=;
  b=SdtyVJpMMPDni1uE7nKiTUVwkkCr4ICHaGSbBVDipdWUNqup3xmNzdr1
   V0G5maoUY9lbAWARw6hEeHBTg/i2bh7nAaZ4or8E69pCA6HeXd704ZYqa
   jhdQiCES4iZUfQI+KFW+zRHDcwb5xfhKzfpBEWmGalasnvJzI0vhmbtqL
   TFQzkKc/6EVNo1DICYKD2ENvJl92TIUO1B1n2ISU/QM8EBwXIeXTPMFX0
   hPfFfo8bKFYGK44+RNHKGMywTFsagmUd5sngZGcLk08rF6ctD0MObTDOK
   IjYp0t0CT1TaRB1s3TtEjhKr4PuQ9Ds7i7L/7QXBY8Bkse5hcGYQlb358
   w==;
X-CSE-ConnectionGUID: 5N1jImyaSAqcfSOuWErQ7A==
X-CSE-MsgGUID: Rr1UwVu/RbGP5pfqLdirfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="172346"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400";
   d="scan'208";a="172346"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 08:06:23 -0800
X-CSE-ConnectionGUID: 1NLURH2mTJOSqnUctbG6gA==
X-CSE-MsgGUID: E+Bd2q0WSpaN0kuVcFwI5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400";
   d="scan'208";a="17889228"
Received: from ettammin-mobl3.ger.corp.intel.com ([10.245.245.231])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 08:06:17 -0800
Date: Thu, 17 Dec 2026 18:03:31 +0200 (EET)
From: Kai Vehmanen <kai.vehmanen@linux.intel.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
    Maxime Ripard <mripard@kernel.org>,
    Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2 0/2] drm: Populate ELD Port_ID to identify audio
 endpoints
In-Reply-To: <20261130142352.635531-1-kai.vehmanen@linux.intel.com>
Message-ID: <289a66c1-af26-a8ba-b826-703da36c30ce@linux.intel.com>
References: <20261130142352.635531-1-kai.vehmanen@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - Westendinkatu 7 02160 Espoo
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Message-ID-Hash: 5POMEY6KKA7MQTVNCMD3PKHX3FXJUJ32
X-Message-ID-Hash: 5POMEY6KKA7MQTVNCMD3PKHX3FXJUJ32
X-MailFrom: kai.vehmanen@linux.intel.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 Jani Nikula <jani.nikula@linux.intel.com>,
 =?ISO-8859-15?Q?Ville_Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, Simona Vetter <simona@ffwll.ch>,
 Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>,
 linux-sound@vger.kernel.org, Harry Wentland <harry.wentland@amd.com>,
 Leo Li <sunpeng.li@amd.com>, Alex Deucher <alexander.deucher@amd.com>,
 amd-gfx@lists.freedesktop.org, Danilo Krummrich <dakr@kernel.org>,
 =?ISO-8859-15?Q?Tom=E1=A8_Hnyk?= <tomashnyk@gmail.com>,
 Wim Taymans <wtaymans@redhat.com>, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/5POMEY6KKA7MQTVNCMD3PKHX3FXJUJ32/>
Archived-At: 
 <https://lore.freedesktop.org/289a66c1-af26-a8ba-b826-703da36c30ce@linux.intel.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey,

On Mon, 30 Nov 2026, Kai Vehmanen wrote:

> The ELD Port_ID field (bytes 8..15 of the baseline block) is typically
> zero on Linux today: drm_edid_to_eld() leaves it empty and no in-tree driver
> fills it in. amdgpu, radeon and nouveau pass the raw connector->eld to
> the audio component. On the amdgpu DC Azalia register path the value
> is a hardcoded constant, the same for every port.
> Only closed display drivers fill the value.
[...]
> so every driver gets it without changes. I went with an opt-in helper
> to avoid changing the ELD contents seen by all drivers and existing
> userspace at once.
[...]
> Pipewire added support for "Port_ID" in merge request:
> https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_requests/3025

a friendly ping on this series. Patches 1-2 have reviews from 
sound and xe/i915 maintainers. No comments from other GPU drivers.

Is the common bit ok for drm-misc?

To clarify the merge path: would drm-misc maintainers be okay with acking 
patch 1 so the whole series can go through drm-intel-next (or should I 
split patch 1 out for drm-misc-next)?

Br, Kai
