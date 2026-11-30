Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB58B606A335
	for <nouveau@archiver.kernel.org>; Mon, 30 Nov 2026 14:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ex143Rmm
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C7B7D10F0F0;
	Mon, 30 Nov 2026 14:24:24 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id BAE3A4047E;
	Mon, 30 Nov 2026 14:24:19 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796048659;
 b=VutB44fU0KlUWlgyg5279nOHXoV97hMPf90TWCPJfD0Lo7alFLI6WofFfk1swIOJplMjX
 sJPRPSHqPB7c9VUM1Ai28Mj6Limmv/eHXIj+c/22XZaq/gwIygurwU9pftZFQ/PxV8fuRi7
 giYWcu7OqOi+UeizeXOIg+/QFe4NEZLTvO31rf5JoxSd4Mc3mCBPfcFCJ+oA7UZGpycHtN4
 EnyMubxxedG9sdsLS5DyEJMIoeZ2sIZykBAPmD9admXS5W2K/x+7QlNCpAQGSomOrfSib/u
 x6q93OIzZM+QbyfJ8/LIQYdOUa6EHGgvryyL5X730dC5Z6NGzyORMQ1uMqYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796048659; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=b5kJrgIGMTTVwwZ2Qh2SU5fNtT4UWs588wCJiTA0JRQ=;
 b=MGbtQm4w4SDeSfDj8grGmhU+qbzVA5obBM1eo5DXIweeCka5J7vkBXpyrMBGJARKOT/BU
 08C1YFGSGy3iNhjel2UGKaTucFBJzsMxoF64lN1djwMdghxSEpAqyH0GEVoYb/SaI2qON6i
 RiYrtW8L/ADfT9usZP2XW7C9BAg8hpNZRVoYhx0gdMP924KLo2xRC0L+1tc4Emf5iAKMng3
 bw3DER4eirM0YvH8+3+1jjmAIrPm2xFp8ZbsCHTtrUbomTRgzHPNEFvnapkBp3TQybV9n6t
 PQDGhbi3wkwW5bnqIRJrVozvA71iV8IyXDJ2DJV1bUAA2T/2LSGGwDuUT0YA==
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
	by kara.freedesktop.org (Postfix) with ESMTPS id E702340382
	for <nouveau@lists.freedesktop.org>; Mon, 30 Nov 2026 14:24:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	by gabe.freedesktop.org (Postfix) with ESMTPS id ADC1510E8D1;
	Mon, 30 Nov 2026 14:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796048651; x=1827584651;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=b5kJrgIGMTTVwwZ2Qh2SU5fNtT4UWs588wCJiTA0JRQ=;
  b=Ex143Rmm8eSmwU2G5zgsPVFPmFkTOBeVip/rHoMIVNHSt0hi7DQ7nJ96
   1rKFHYwZSYeit+NUnSMM5PfkdKTC4U5h0ZpCHi7ZHtBAEsPb4cu20RJAi
   wpSSJsWFboKosbifg65R4twXuftl7CL1YS8wEaWxF0g46txx7FJ0LkDXS
   l6H1gGtKSyGGR93hae1Hhjn1oXXhL8e4YTSgKpv3xIc1ZFn9ghvjSEDdC
   b70SQ0pk/ldd4K33yR5gNnhLebfp84dHXy/fumsXD6eNX/b0jH5QQnobu
   s/b6mx/bJnvVK/w9rp4OZqXIh5iq0VSxgnEown2Evd9wjibHaZpu+I7ky
   A==;
X-CSE-ConnectionGUID: Mdfx78DTQdeKibdhqu4Rag==
X-CSE-MsgGUID: uyEhtEZ+STulhDeBvc4oKA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4769167"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400";
   d="scan'208";a="4769167"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 06:24:10 -0800
X-CSE-ConnectionGUID: 1EKmnDDDQ2qkITvDppBFlA==
X-CSE-MsgGUID: uF68sGieSEiZsleTFZikFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400";
   d="scan'208";a="12943668"
Received: from amilburn-desk.amilburn-desk (HELO
 kvehmane-desk1.ger.corp.intel.com) ([10.245.244.87])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 06:24:05 -0800
From: Kai Vehmanen <kai.vehmanen@linux.intel.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Subject: [PATCH v2 0/2] drm: Populate ELD Port_ID to identify audio endpoints
Date: Mon, 30 Nov 2026 16:23:50 +0200
Message-ID: <20261130142352.635531-1-kai.vehmanen@linux.intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID-Hash: K3DEXZRA4P5J5EL2XILKOFPOLTK2T6AH
X-Message-ID-Hash: K3DEXZRA4P5J5EL2XILKOFPOLTK2T6AH
X-MailFrom: kai.vehmanen@linux.intel.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: kai.vehmanen@linux.intel.com, Jani Nikula <jani.nikula@linux.intel.com>,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, Simona Vetter <simona@ffwll.ch>,
 Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>,
 linux-sound@vger.kernel.org, Harry Wentland <harry.wentland@amd.com>,
 Leo Li <sunpeng.li@amd.com>, Alex Deucher <alexander.deucher@amd.com>,
 amd-gfx@lists.freedesktop.org, Danilo Krummrich <dakr@kernel.org>,
 =?UTF-8?q?Tom=C3=A1=C5=A1=20Hnyk?= <tomashnyk@gmail.com>,
 Wim Taymans <wtaymans@redhat.com>, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/K3DEXZRA4P5J5EL2XILKOFPOLTK2T6AH/>
Archived-At: 
 <https://lore.freedesktop.org/20261130142352.635531-1-kai.vehmanen@linux.intel.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-11.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ELD Port_ID field (bytes 8..15 of the baseline block) is typically
zero on Linux today: drm_edid_to_eld() leaves it empty and no in-tree driver
fills it in. amdgpu, radeon and nouveau pass the raw connector->eld to
the audio component. On the amdgpu DC Azalia register path the value
is a hardcoded constant, the same for every port.
Only closed display drivers fill the value.

Pipewire added support for "Port_ID" in merge request:
https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_requests/3025

As a result, when two identical monitors are connected their ELDs are
byte-identical, and userspace (e.g. PipeWire/WirePlumber) cannot
passively tell which HDMI/DP PCM belongs to which DRM connector.

This series adds a DRM helper that fills Port_ID with a common layout,
and uses it in i915:

  bits 63:48 - PCI domain of the DRM device
  bits 47:32 - PCI bus/device/function of the DRM device
  bits 31:0  - DRM connector object ID

The upper half follows the layout documented for the AMD Azalia sink
info registers (dce_audio.c: "PORT_ID1 = 16bit BDF"). The aim is for
this to become a convention other drivers can opt into. For drivers
that copy connector->eld to the audio component (amdgpu DM, radeon,
nouveau), adopting it would be a one-line change. Comments from the
AMD and nouveau folks on whether the layout works for them are very
welcome.

An alternative would be to fill Port_ID directly in drm_edid_to_eld(),
so every driver gets it without changes. I went with an opt-in helper
to avoid changing the ELD contents seen by all drivers and existing
userspace at once.

The value is exposed to userspace via the ALSA ELD control and
/proc/asound/cardX/eld#Y.

Changes in V2:
- rebased on top of latest drm-misc-next
- added reviewed/acked-by received so far

Kai Vehmanen (2):
  drm/eld: Add drm_eld_set_port_id() helper
  drm/i915/audio: Populate ELD Port_ID

 drivers/gpu/drm/drm_eld.c                  | 42 ++++++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_audio.c |  2 ++
 include/drm/drm_eld.h                      |  3 ++
 3 files changed, 47 insertions(+)


base-commit: 4991c2c80fb984b50c3b405bc4f4472d21dee049
-- 
2.43.0

