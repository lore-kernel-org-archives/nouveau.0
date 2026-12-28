Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8883606A31F
	for <nouveau@archiver.kernel.org>; Mon, 28 Dec 2026 17:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dE50/au8
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 90B7210F08C;
	Mon, 28 Dec 2026 17:16:50 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id BC2FD40EF3;
	Mon, 28 Dec 2026 17:16:30 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798478190;
 b=LgzPYvAMrLYOZmWreAKCFXvSUZEWJW97i5KTp74NQ2Qy5No3uk2tLQmAqSqMUL8jmkqye
 qsJjRRovW+kzm+gPcGQq2k2Xr8zpVaaTFKIl2b3CRkGYoeu/WSd9ePdqMtCzp1KKpt1X1+8
 08GnQqCsWB3C86RKKX77L3w6MiwdYvJJWrF+SMFIbEvn1+VA7IujcNLoI4gbn2qvuPq3U50
 HRYCte1hmyqydDUR7xlPeehjKdsEpimuSV4OcR0oL/S8twcZ/dwxJu2vpsXznl4fR1Go/vD
 NPeFsgg0bSyRTBwNQPCeYeso6Jp/Aoxu4l4IXgjhkagV/frMEBrDL8IDF5rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798478190; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=YpxXW2Z62te+UFBIaR5MtJjn9bhidD07qmNw9S8FtAY=;
 b=oS1iAl/bRcqx8QlLfm4xT62t7OhkX1rpqRAVhs/hhdoqPlANlj0vepaM4L3KwIfLb1trh
 sgeBi07IDBXTmYX5YQRmPK880e6P6aOPxkO6A8930/McWoLtMsN2e/wbkkF1maAOlzCAunZ
 mQ3FmSmcGRk7pjT9THypIYUxW21Zw5W5HTNrtBTv456x0Jd5VOd3PjmRtvP93xcJ1VREqGo
 BtnmjmTmfVY5rbY0T1bSdIL8x2yHmz9m2NNLOLn92ClOggqILWsKJ8dg4h6VTsSP/xUd7Xj
 DLP9eeZUd+WqX86Vvqf9BO8b8EYO2hOCCQUYCjKB90X37QGeFAkF1VAdsLPQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id A61FE40DDF
	for <nouveau@lists.freedesktop.org>; Mon, 28 Dec 2026 17:16:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 7D45010F027;
	Mon, 28 Dec 2026 17:16:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F121961378;
	Mon, 28 Dec 2026 17:16:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 233EA1F000DB;
	Mon, 28 Dec 2026 17:16:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478182;
	bh=YpxXW2Z62te+UFBIaR5MtJjn9bhidD07qmNw9S8FtAY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dE50/au8k1MlKu68m/vh6daYvLBsXAyFAHYQWMrmaVCQ/ACx/OVmU3Li03GBrwfNI
	 AmwWOjuyWB9BQ8EDz6a8TOGP/CbktPaDuUbFGRnhYwBUV4A5S51eczoATEIfsZPfp1
	 gtPWJthIfVO/2iKMeGSKBaBYivWOPksDND5UiVxusnQd/Tovwlmx1AQqZPM7LM27J2
	 gxTdWAjHIeEDtLYUYmeItKQrrQ3npyhUYHHyIpaKtzrC04QmRI2BtLv1Lar7DAz6fV
	 TBy2+Yj9Bdpk+1EnITvYYcvePE0cEX3FEogJqu4A7oYulB1rUiz9bYuaMVJN5t7nAm
	 OCgrN+5q1YvOg==
From: "Mario Limonciello (AMD)" <superm1@kernel.org>
Date: Mon, 28 Dec 2026 11:16:02 -0600
Subject: [PATCH v13 07/13] drm/bridge: add connector luminance operations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261228-superm1-backlight-property-v13-7-ad85c77ae277@kernel.org>
References: 
 <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
In-Reply-To: 
 <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
To: Maxime Ripard <mripard@kernel.org>,
 Alex Deucher <alexander.deucher@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Harry Wentland <harry.wentland@amd.com>,
 Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>
X-Mailer: b4 0.16.0
Message-ID-Hash: WCUJB2TYM3BYHVS562TUVOPIVVPT4TD6
X-Message-ID-Hash: WCUJB2TYM3BYHVS562TUVOPIVVPT4TD6
X-MailFrom: superm1@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Mario Limonciello <superm1@kernel.org>, Xaver Hugl <xaver.hugl@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 Mario Limonciello <mario.limonciello@amd.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/WCUJB2TYM3BYHVS562TUVOPIVVPT4TD6/>
Archived-At: 
 <https://lore.freedesktop.org/20261228-superm1-backlight-property-v13-7-ad85c77ae277@kernel.org/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mario Limonciello <mario.limonciello@amd.com>

Allow bridges that own brightness control to advertise a luminance
operation and its supported relative range.

Acked-by: Javier Martinez Canillas <javierm@redhat.com>
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>

---
v12:
 * Add tag
v11:
 * Drop panel bridge declarations re-added by a bad rebase (Sashiko)
 * Document @luminance as the initial level
v10:
 * Split bridge operations out of the combined panel and bridge patch
---
 include/drm/drm_bridge.h | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/include/drm/drm_bridge.h b/include/drm/drm_bridge.h
index a22a0bdf32515..a6b77c07508e4 100644
--- a/include/drm/drm_bridge.h
+++ b/include/drm/drm_bridge.h
@@ -62,6 +62,15 @@ enum drm_bridge_attach_flags {
  * struct drm_bridge_funcs - drm_bridge control functions
  */
 struct drm_bridge_funcs {
+	/**
+	 * @set_luminance:
+	 *
+	 * Apply a relative luminance level to a bridge that controls panel
+	 * emission. Bridges implementing this callback shall set
+	 * @DRM_BRIDGE_OP_LUMINANCE.
+	 */
+	void (*set_luminance)(struct drm_bridge *bridge, unsigned int luminance);
+
 	/**
 	 * @attach:
 	 *
@@ -1021,6 +1030,11 @@ enum drm_bridge_ops {
 	 * &drm_bridge_funcs->hdmi_clear_spd_infoframe callbacks.
 	 */
 	DRM_BRIDGE_OP_HDMI_SPD_INFOFRAME = BIT(10),
+
+	/**
+	 * @DRM_BRIDGE_OP_LUMINANCE: The bridge controls panel luminance.
+	 */
+	DRM_BRIDGE_OP_LUMINANCE = BIT(11),
 };
 
 /**
@@ -1073,6 +1087,12 @@ struct drm_bridge {
 	void *driver_private;
 	/** @ops: bitmask of operations supported by the bridge */
 	enum drm_bridge_ops ops;
+
+	/** @luminance_max: Maximum relative luminance level. */
+	unsigned int luminance_max;
+
+	/** @luminance: Initial relative luminance level. */
+	unsigned int luminance;
 	/**
 	 * @type: Type of the connection at the bridge output
 	 * (DRM_MODE_CONNECTOR_*). For bridges at the end of this chain this

-- 
2.53.0

