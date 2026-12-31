Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E7A606A68E
	for <nouveau@archiver.kernel.org>; Thu, 31 Dec 2026 06:10:41 +0000 (UTC)
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5EFFF10F25D;
	Thu, 31 Dec 2026 06:10:38 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 3DBA440707;
	Thu, 31 Dec 2026 06:10:38 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798697437;
 b=ASuY68zV2ddv5Foa0AUKZH8HZHCngHlK05aP1cGT2SMjLD/KzkPWs67hdU1NnnX19XUZ5
 cAIfUSWtM1auN3u/ofPOtt1ZUcaGG398Tn2YbSER17YfT1onSOfaspgeAd+0LJsy7gxUlZr
 50HeprD3NSfJZj1OAoy+lXX0z9NhhtRf/F++idA3Obv7LdBhVRfGPjovz39JCcERqO7COvB
 3aIdVx3/qJpz09PPQtKQR9s3iFp3Dr3+G74Sp/uyeou6Mh8MeY7bsQivaW6dlC5Z28vHzVY
 2lkMH4L7s1Z2UonTdq+U6xG/fJuLxVKFrBFXUS6Rruk1l7Z+EAvHaoeYLGzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798697437; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=gzPYon+Zg9LoX75my7Tjmb3pXsmYu/TYIcZdrPzL204=;
 b=qcwTVtkO/7dq6KX4PmGpkvM02j0MUtPN/QleTNOGLNHbsLGPytvr3dyKzK9yzzCX5+gAA
 KvD1kENpVxhG0VuEPIci2sXoytYpekqyVA6PYvom4z5QRkz3oHZqj/LtRqr1qS8V7bp2bZs
 6Dk8FcXxvhunQMNPxJfk6rrJVh8lQeulT+bYPQrd1Uy9mSMP1ofQK/INMIIEuizUcoX0k+w
 8r7Wz8G8YakjcWikPFvtISavs9bVNepWdChcXhB0JsRlxfKQYFHoZJJaALJ+wHqnQibMewd
 KeqS6Ih60T7WFxxQD29zSyszvqHkh2WJAUomGhJCTPpsgcT+8BENz8Ij0tsQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail;
 arc=none;
 dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=fail;
 arc=none (Message is not ARC signed); dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 142D54067D
	for <nouveau@lists.freedesktop.org>; Thu, 31 Dec 2026 06:10:36 +0000 (UTC)
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4A1C210F216;
	Thu, 31 Dec 2026 06:10:34 +0000 (UTC)
X-UUID: de75be3204e011f29a56ed5b684f684d-20261231
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:2a7c4017-8167-4bb7-8778-00ce542b5a8f,IP:0,U
	RL:25,TC:0,Content:-25,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:e4b4168ef3c4029730250dc3e457381b,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|865|898,TC:nil,Content:0|15|50|99,EDM:5,
	IP:nil,URL:99|85|11|1,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,
	OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: de75be3204e011f29a56ed5b684f684d-20261231
X-User: liupeng01@kylinos.cn
Received: from t14 [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <liupeng01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1875389874; Thu, 31 Dec 2026 14:10:25 +0800
From: liupeng <liupeng01@kylinos.cn>
To: lyude.paul@maintainer.cc,
	dakr@kernel.org
Subject: [PATCH v2] drm/nouveau/disp: use trained link config for DP SST
 watermarks
Date: Thu, 31 Dec 2026 14:10:22 +0800
Message-ID: <20261231061022.29343-1-liupeng01@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231030750.17890-1-liupeng01@kylinos.cn>
References: <20261231030750.17890-1-liupeng01@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: YPUXPUQV3EK773GTNS2XNYVI23G5OUTB
X-Message-ID-Hash: YPUXPUQV3EK773GTNS2XNYVI23G5OUTB
X-MailFrom: liupeng01@kylinos.cn
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: maarten.lankhorst@linux.intel.com, mripard@kernel.org, simona@ffwll.ch,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 liupeng <liupeng01@kylinos.cn>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/YPUXPUQV3EK773GTNS2XNYVI23G5OUTB/>
Archived-At: 
 <https://lore.freedesktop.org/20261231061022.29343-1-liupeng01@kylinos.cn/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nv50_sor_atomic_enable() trains the DP link with nouveau_dp_train() and
then calls nv50_sor_dp_watermark_sst(), which computes the watermark and
the HBlank/VBlank symbol counts for nvif_outp_dp_sst().  Those values
describe the link that carries the stream, so they must be derived from
the configuration training selected in outp->dp.lt.

The function uses outp->dp.link_bw and outp->dp.link_nr instead, which
nouveau_dp_probe_dpcd() fills from the sink's DPCD MAX_LINK_RATE and
MAX_LANE_COUNT.  When training falls back to a lower rate or lane count,
for example with a marginal cable or an adapter, the calculation is
sized for a link that does not exist: for 1920x1080@60 10bpc the
function produces hblanksym 1449 and vblanksym 10241 for 4x810000, but
960 and 6823 for 4x540000.

The nvkm supervisor already computes the same quantities from the
trained ior->dp values; the GSP-RM path added in commit 9e9944449023
("drm/nouveau/disp/r535: initial support") is the one using the
advertised maximum.  Use dp.lt here as well.  No extra zero check is
needed: the mode-fits-link test below already returns false for a zero
dp.lt, and a failed training leaves dp.lt at the last attempted
combination, like ior->dp in the supervisor.

Measured on a TU116 (GSP-RM 570.144, 7.3.11) with drm.debug=0x106:

  Lenovo T2214sA  DP->VGA  2x270000  1080p60         22 / 266 / 3642
  Samsung G7      DP1.2    4x540000  1080p120 10bpc  25 / 473 / 3405
  Samsung G7      DP1.4    4x810000  1080p60 10bpc   22 / 1449 / 10241

The fallback path was exercised with a test-only change (not part of
this patch) that skips the highest rate when the next lower rate still
satisfies the mode: 1920x1080@60 10bpc advertised 4x810000 and trained
at 4x540000 changed from 22/1449/10241 to 22/960/6823, and
1920x1080@120 10bpc trained at 4x540000 changed from 24/715/5114 to
25/473/3405.

An AI coding assistant (OpenAI Codex) was used for the code analysis
and to draft this changelog.  The submitter reviewed the change, ran the
builds and measurements above, and is responsible for the submission.

Fixes: 9e9944449023 ("drm/nouveau/disp/r535: initial support")
Cc: stable@vger.kernel.org
Signed-off-by: liupeng <liupeng01@kylinos.cn>
---
v1 -> v2: drop the redundant zero check on dp.lt.bw/dp.lt.nr (the
mode-fits-link test below already covers it, and a failed training
leaves dp.lt set anyway).  Noted by Sashiko.
---
 drivers/gpu/drm/nouveau/dispnv50/disp.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index 9966c02ffecc..c22422fdf75b 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
@@ -1618,8 +1618,10 @@ static bool
 nv50_sor_dp_watermark_sst(struct nouveau_encoder *outp,
 			  struct nv50_head *head, struct nv50_head_atom *asyh)
 {
+	const u32 link_bw = outp->dp.lt.bw;
+	const u32 link_nr = outp->dp.lt.nr;
 	bool enhancedFraming = outp->dp.dpcd[DP_MAX_LANE_COUNT] & DP_ENHANCED_FRAME_CAP;
-	u64 minRate = outp->dp.link_bw * 1000;
+	u64 minRate = (u64)link_bw * 1000;
 	unsigned tuSize = 64;
 	unsigned waterMark;
 	unsigned hBlankSym;
@@ -1637,7 +1639,7 @@ nv50_sor_dp_watermark_sst(struct nouveau_encoder *outp,
 	unsigned DSC_FACTOR = bEnableDsc ? 16 : 1;
 	u64 pixelClockHz = asyh->mode.clock * 1000;
 	u64 PrecisionFactor = 100000, ratioF, watermarkF;
-	u32 numLanesPerLink = outp->dp.link_nr;
+	u32 numLanesPerLink = link_nr;
 	u32 numSymbolsPerLine;
 	u32 BlankingBits;
 	u32 surfaceWidthPerLink;
@@ -1650,17 +1652,15 @@ nv50_sor_dp_watermark_sst(struct nouveau_encoder *outp,
 		watermarkMinimum = DP_CONFIG_INCREASED_WATERMARK_LIMIT;
 	}
 
-	if ((pixelClockHz * depth) >= (8 * minRate * outp->dp.link_nr * DSC_FACTOR))
-	{
+	if ((pixelClockHz * depth) >= (8 * minRate * link_nr * DSC_FACTOR))
 		return false;
-	}
 
 	//
 	// For DSC, if (pclk * bpp) < (1/64 * orclk * 8 * lanes) then some TU may end up with
 	// 0 active symbols. This may cause HW hang. Bug 200379426
 	//
 	if ((bEnableDsc) &&
-	    ((pixelClockHz * depth) < div_u64(8 * minRate * outp->dp.link_nr * DSC_FACTOR, 64)))
+	    ((pixelClockHz * depth) < div_u64(8 * minRate * link_nr * DSC_FACTOR, 64)))
 	{
 		return false;
 	}
@@ -1672,7 +1672,7 @@ nv50_sor_dp_watermark_sst(struct nouveau_encoder *outp,
 	//
 	ratioF = div_u64((u64)pixelClockHz * depth * PrecisionFactor, DSC_FACTOR);
 
-	ratioF = div64_u64(ratioF, 8 * minRate * outp->dp.link_nr);
+	ratioF = div64_u64(ratioF, 8 * minRate * link_nr);
 
 	if (PrecisionFactor < ratioF) // Assert if we will end up with a negative number in below
 		return false;
@@ -1683,7 +1683,7 @@ nv50_sor_dp_watermark_sst(struct nouveau_encoder *outp,
 	//
 	//  Bounds check the watermark
 	//
-	numSymbolsPerLine = div_u64(surfaceWidth * depth, 8 * outp->dp.link_nr * DSC_FACTOR);
+	numSymbolsPerLine = div_u64(surfaceWidth * depth, 8 * link_nr * DSC_FACTOR);
 
 	if (WARN_ON(waterMark > 39 || waterMark > numSymbolsPerLine))
 		return false;
-- 
2.53.0

