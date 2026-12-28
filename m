Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB8A606A686
	for <nouveau@archiver.kernel.org>; Fri,  1 Jan 2027 16:00:27 +0000 (UTC)
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3FEED10E8EC;
	Fri,  1 Jan 2027 16:00:22 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 4D4304080C;
	Fri, 01 Jan 2027 16:00:21 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798819221;
 b=i64D01uMg1lpmO8Z92agsGGP16ZP3K20GmrbE37P3ZIWUcZKmhXMPR5I4AKrDVtoDstmV
 X9uavfZQgYqYnau7kDfugMQtIwY/0PPbBVLwuMykVecS3A1Hx+GcFqSO9B4MgM+Gx7WWTfs
 tHY7bEtXklZvqFD/GAfPf8pHVK+G6BFZTyaEc1uV+tYxkohycHLhQZ9kA7WyFsXoNlafxR/
 +AZrEaVPO+lUXo0UgKTsX3b6awPHJpyFrKM2LLoSHKQE+gXUe/w4UqY1pN6WnrejWh2cIhq
 b1EVV5p8WXAqwjevdX0FKJhT5qg+1cmatzjm7UUW6z4PvAVfoZJ0Iq57lSYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798819221; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=Og/RqLtpixVE8bmVIT6KkkzxXIeS/9zfobasqfJzTQs=;
 b=P1LrmHCZg89ze0/TiVbb0jW+D6+SfWMg27Jw6wPWxk6L9NZr/S9bmCqNbd3E2DDWvfw6M
 abmTqKB/NPP1Yl9Qi0Xa7AsBPuB7au1D5rfuziY8fyh5TzT3MBKZDp2wVIUsRoDPm4bafal
 eNITcatIYnVPGDCEw7/anGPvlQSAmTHWEhvMWXEcxJrntiXSFMeeteBSdVKqQXkLdyZ/MBG
 3S4VdqQJTC1xsBTC9MpxutAieE4O3A84/Ar4FTCqqKt2M0RAspxS9g5WDQdclDPiOotBQqP
 IbglJetz5aAo2xDcSwOabTGCxU9/EDfSvbzCdI/CTHMVK6Dmg2zRG5Dvv8TA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=benjamin.gaillard.name;
 arc=none;
 dmarc=pass header.from=benjamin.gaillard.name policy.dmarc=reject
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=benjamin.gaillard.name;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=benjamin.gaillard.name
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 8660640401
	for <nouveau@lists.freedesktop.org>; Mon, 28 Dec 2026 13:34:45 +0000 (UTC)
Received: from avoton.xop.fr (avoton.xop.fr [51.159.23.171])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5BEDC10E5A4;
	Mon, 28 Dec 2026 13:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=benjamin.gaillard.name; s=2017-08-15; t=1798464391;
	bh=0DRU8rVewY45YDaT26a8zvZoVv6MmAUyUtnDIkHzAj0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=QctU4vciaw/BupszfiKr9pto3gYA1z21Vq03oC/Rnc8h5YTJIaXD2knJUnAXqBizp
	 /Mh22JoxF1Vf7VN5XC4NB3/SFACRMedstLCiUY2Gbp6BGuIeLRo0zi+140Oxyf9969
	 hy3C9tcTeYj3233VOXXh+xpuVFPN1AGMVbP6XvGg+s3aYqYJ5AJw/f5bvpA6rx4g0i
	 vat+rvQ7JtGyqWA3+HQLhwjS/qhhWxvG18KmhKIToPNPkHoWAjt9vfSq29zwgprjpI
	 hQrHKE6a4XNBelA9sQZ0x3SHyMsMe/UiHbMxhdVNkrbWf49CV4QJacLWfnDHtV7G64
	 XVITBU5uOzefQ==
Received: by avoton.xop.fr (Postfix) id AA0B18D84C;
	Mon, 28 Dec 2026 14:26:31 +0100 (CET)
From: Benjamin Gaillard <git@benjamin.gaillard.name>
To: lyude.paul@maintainer.cc,
	dakr@kernel.org
Subject: [PATCH v2 2/2] drm/nouveau: probe the DP output first on DisplayPort
 connectors
Date: Mon, 28 Dec 2026 14:25:42 +0100
Message-ID: <20261228132542.13871-3-git@benjamin.gaillard.name>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261228132542.13871-1-git@benjamin.gaillard.name>
References: <20261228132542.13871-1-git@benjamin.gaillard.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 1.4.6 at avoton
X-Virus-Status: Clean
X-MailFrom: git@benjamin.gaillard.name
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: WBFR6YMPBPOV75BP3DIM4JAOW5A2Q4Q4
X-Message-ID-Hash: WBFR6YMPBPOV75BP3DIM4JAOW5A2Q4Q4
X-Mailman-Approved-At: Fri, 01 Jan 2027 16:00:18 +0000
CC: dparravicini@gmail.com, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org,
 Benjamin Gaillard <git@benjamin.gaillard.name>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/WBFR6YMPBPOV75BP3DIM4JAOW5A2Q4Q4/>
Archived-At: 
 <https://lore.freedesktop.org/20261228132542.13871-3-git@benjamin.gaillard.name/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daniele Parravicini <dparravicini@gmail.com>

nouveau_connector_ddc_detect() walks the encoders attached to a connector
in list order. Dual-mode DisplayPort connectors have both a TMDS and a DP
output, which share the same HPD line, and the TMDS one can come first.

Since commit a69eeb37f90d ("drm/nouveau/disp: add output detect method"),
an asserted HPD is enough for the TMDS output to be selected. A native
DisplayPort sink is then taken for a DVI/HDMI one, its EDID can't be read
over DDC, and the connector is reported as disconnected.

Only the DP output can tell whether the sink really speaks DisplayPort, so
ask it first, and fall back to the other outputs if there's no response
over AUX, eg. with a passive DVI or HDMI adapter.

Fixes: a69eeb37f90d ("drm/nouveau/disp: add output detect method")
Cc: stable@vger.kernel.org
Link: https://lore.freedesktop.org/CA+eWHqcvKvBoW=piGbbRLOMQi99Hsd_Qo3Ge+BGAMQ1ucOg03w@mail.gmail.com/
Signed-off-by: Daniele Parravicini <dparravicini@gmail.com>
[Benjamin Gaillard: probe the DP output only once, drop the connector type
 checks, reword comment and commit message]
Signed-off-by: Benjamin Gaillard <git@benjamin.gaillard.name>
---
 drivers/gpu/drm/nouveau/nouveau_connector.c | 22 ++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c b/drivers/gpu/drm/nouveau/nouveau_connector.c
index ebaa29f..b85238b 100644
--- a/drivers/gpu/drm/nouveau/nouveau_connector.c
+++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
@@ -418,6 +418,19 @@ nouveau_connector_ddc_detect(struct drm_connector *connector)
 	int ret;
 	bool switcheroo_ddc = false;
 
+	/* Dual-mode DP connectors share HPD between their TMDS and DP outputs,
+	 * so HPD alone can't tell them apart.  Try DP first, and fall back to
+	 * the others if there's no response over AUX.
+	 */
+	nv_encoder = find_encoder(connector, DCB_OUTPUT_DP);
+	if (nv_encoder && nvif_object_constructed(&nv_encoder->outp.object)) {
+		ret = nouveau_dp_detect(conn, nv_encoder);
+		if (ret == NOUVEAU_DP_MST)
+			return NULL;
+		if (ret == NOUVEAU_DP_SST)
+			return nv_encoder;
+	}
+
 	drm_connector_for_each_possible_encoder(connector, encoder) {
 		nv_encoder = nouveau_encoder(encoder);
 
@@ -425,13 +438,8 @@ nouveau_connector_ddc_detect(struct drm_connector *connector)
 			enum nvif_outp_detect_status status;
 
 			if (nv_encoder->dcb->type == DCB_OUTPUT_DP) {
-				ret = nouveau_dp_detect(conn, nv_encoder);
-				if (ret == NOUVEAU_DP_MST)
-					return NULL;
-				if (ret != NOUVEAU_DP_SST)
-					continue;
-
-				return nv_encoder;
+				/* Already handled above. */
+				continue;
 			} else {
 				status = nvif_outp_detect(&nv_encoder->outp);
 				switch (status) {
-- 
2.47.3

