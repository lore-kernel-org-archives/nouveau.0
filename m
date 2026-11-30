Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEA1606A32D
	for <nouveau@archiver.kernel.org>; Mon, 30 Nov 2026 14:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hG2968an
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 62EBA10F10B;
	Mon, 30 Nov 2026 14:24:45 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id B0B24404BE;
	Mon, 30 Nov 2026 14:24:36 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796048676;
 b=AldNWkDZRHmtwwOISb6K/XfLuHLMhnfBD2g/EeU7jGTBVrawxrD2DhNkQBimWPUeoZdXU
 3fsNVDFGoj8hWJxSCLcR6eVVtGMnpNYEP9IZUEsTlhlUdQDrvAeFmOxNSekmD4xUgAmBzyb
 NtQIbqtujH2Rtu5hbZY/2eIa8Wp+xOPddY88G6hucSk7ZdIauY2dfCYG38XIxLPVdpKQCuP
 alf/ih3KokGrqcy+zOe2nB7EKdcrUVBqn+MZVCdd7wfBu2yU7X7b3YAUfdvJB2vmvIQM1VU
 59WAzsU9gdv8o4VEvc9phzB2tlyaVtpBzEg5FPR+HtMjc4OXiWIx1KXPszrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796048676; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=8rFO2bhVpjfDhBznIo9zzFELdXr7i1wX9mpGhGnNUuc=;
 b=T3wPFaa40fJhJbBYi5qfYfbbPAVhoWoRJdkHBY5phpUK0QUGc5ea5/JoRHZkLqB58atL+
 xSAHx9ovZLVdd6Xnjd9Dl9LhDvLBHPKcou7O3AoriIpmJAO1hC9OQ4/19YAwP8K2d3JK3iM
 Ok07i92pTxLoFxKOgou0IunJxLglg0ymI297sZI1Nf7xj/mxAszhyzzHnz71crfRPgeM1KT
 1m5W1gWUl1ClnypwLSbXNKBV3GBth3Z0PF4XFMbvnkDMjhqjif0ZQaU+VreN3wI9rS19y/y
 8brtqeqEk+Mmj+Oubts4XfRGXPbukcvEaAEsIQpSuzWHxGIteBsWZG83GqEA==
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
	by kara.freedesktop.org (Postfix) with ESMTPS id D2E8640382
	for <nouveau@lists.freedesktop.org>; Mon, 30 Nov 2026 14:24:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9D4A810F0FA;
	Mon, 30 Nov 2026 14:24:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796048670; x=1827584670;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=8rFO2bhVpjfDhBznIo9zzFELdXr7i1wX9mpGhGnNUuc=;
  b=hG2968anQrbe7qfsVOZBjDNiVBgCsBNQgsRE+KF+fdAnPVyFBqfIg4HQ
   nwW5kqrzlHaQFd9vMTKLxidYE2jqOpMFGqWMmtsk8a4SRlh6Xcj5j3Uu6
   UtGlNUqxiYZa2IQNPCOVoP63EsVULtuVr7JV9AvEEUh++5t8IQ4xiLP1Y
   kO8OgRohafg/9iKy7oKTNdvxdeyg3iqKRjfNil/mG96wylIL0V7zTWdr4
   scWNg2bMsRHP3sJezbHM4HB82EkPe1qVyaoHMUmTDtVdYmGbDemVN2BAE
   sCZbJOoM12ccgTNs1+Mb6s9+z3PLALcB1F6LWr3QMgpuGCo5UI5SU859j
   A==;
X-CSE-ConnectionGUID: 9FuPm3aiRGGYlLTQqYji8A==
X-CSE-MsgGUID: H49EVDNkSw66hy7OnS676Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4769265"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400";
   d="scan'208";a="4769265"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 06:24:28 -0800
X-CSE-ConnectionGUID: KnmDJs8yTCODIWdJ2eOCdQ==
X-CSE-MsgGUID: IMSmQjKMRoKaAel9Jb5e1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400";
   d="scan'208";a="12943711"
Received: from amilburn-desk.amilburn-desk (HELO
 kvehmane-desk1.ger.corp.intel.com) ([10.245.244.87])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 06:24:22 -0800
From: Kai Vehmanen <kai.vehmanen@linux.intel.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Subject: [PATCH v2 2/2] drm/i915/audio: Populate ELD Port_ID
Date: Mon, 30 Nov 2026 16:23:52 +0200
Message-ID: <20261130142352.635531-3-kai.vehmanen@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130142352.635531-1-kai.vehmanen@linux.intel.com>
References: <20261130142352.635531-1-kai.vehmanen@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID-Hash: X2IVVEIU4JERAMM4BUX2TZE37NMPJDOV
X-Message-ID-Hash: X2IVVEIU4JERAMM4BUX2TZE37NMPJDOV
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
 linux-kernel@vger.kernel.org, Takashi Iwai <tiwai@suse.de>,
 Jani Nikula <jani.nikula@intel.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/X2IVVEIU4JERAMM4BUX2TZE37NMPJDOV/>
Archived-At: 
 <https://lore.freedesktop.org/20261130142352.635531-3-kai.vehmanen@linux.intel.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i915 never fills in the ELD Port_ID field, so it is always zero, and
the ELDs of identical monitors connected to different outputs are
byte-identical. Userspace then cannot tell which HDMI/DP PCM belongs to
which DRM connector without toggling the connector audio property.

Use drm_eld_set_port_id() when computing the audio config, so the value
reaches the audio driver through every path: the audio component
get_eld() callback, the hardware ELD buffer, SDVO and LPE audio.

The value is fixed for the lifetime of the connector, so it does not
cause extra audio re-enables when the ELD is compared across commits,
and state readout stays consistent because it is copied from the
programmed ELD.

Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/16693
Reviewed-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Reviewed-by: Takashi Iwai <tiwai@suse.de>
Acked-by: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Kai Vehmanen <kai.vehmanen@linux.intel.com>
---
 drivers/gpu/drm/i915/display/intel_audio.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_audio.c b/drivers/gpu/drm/i915/display/intel_audio.c
index 32f8c5e55319..3277e67748ee 100644
--- a/drivers/gpu/drm/i915/display/intel_audio.c
+++ b/drivers/gpu/drm/i915/display/intel_audio.c
@@ -881,6 +881,8 @@ bool intel_audio_compute_config(struct intel_encoder *encoder,
 	crtc_state->eld[6] = drm_av_sync_delay(connector, adjusted_mode) / 2;
 	mutex_unlock(&connector->eld_mutex);
 
+	drm_eld_set_port_id(crtc_state->eld, connector);
+
 	return true;
 }
 
-- 
2.43.0

