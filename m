Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C26D6606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 15:29:40 +0000 (UTC)
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2D6531131BA;
	Thu, 17 Dec 2026 15:29:40 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 17D074056F;
	Thu, 17 Dec 2026 15:29:40 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797521379;
 b=pmJvT4cPogLT8ivRqVtW0aGZ3iSA/QvnmW3Smz9peMz1GyvF3Sv9lOz+DfrAk+0yqwD/t
 4HFq9768tBS7VPrAi6cvQHhyh2mz5ryPmJ+oPQMIVSef+Mx+d4sG9jhMg/OeBdA9qJ9ud6E
 HiMVcsL1ZJMVdrBBlug3chELaDxVc6cYX7DXRFLRsrKk2/nBLxnOr3lK6zuzdeSVMdpHCAp
 tNSmBuG+W6AE/L1GbsCA/tdTyudBluC2zGdnP4R88Z/9FcC6kkXS9tVjfq4q6kM4qKq5tOw
 h5NAab1VNUd/R/8cIAmwQnYqFb/EGNRXwx2myGyoEQMfhRqP07TB0vcinBtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797521379; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=TnTmNP6TgkRZwOenheHaqfLTiotZNbL/ycNXlFxG2dg=;
 b=NEsYX7DzHdYW7Iky2dnErR57HnyHPRpUUrdQvvuCqAYCxbR8K4Pvjiv9kl4Tl3EfBAIa2
 6kAFQQLk57lzUMA9WsvkuwslSUKWMsiCPL5tvIO2tOi/dKqy0/h3m1RdiXCxWIR4XmVCiy5
 xUBrDWPCJ9TbKun2kNyEOamIRJZsq55Tm7Er7DJany49lXcNzLitWDShmYUVVwEXB4SxvfH
 27mu80gjiBzlSS3JUWt99uYHzn/yPo42QCH5ezcA596iIqIir6yw+SXRPS29aXm2nAellcu
 Q3cTBYWNGLg9jp709X3ECL3aGTnubIceHXOw7a/isr5F46pd06A1rUXNqd3A==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail;
 arc=none;
 dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=fail;
 arc=none (Message is not ARC signed); dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id A0D8440041
	for <nouveau@lists.freedesktop.org>; Mon, 14 Dec 2026 05:15:40 +0000 (UTC)
X-Greylist: delayed 1750 seconds by postgrey-1.36 at gabe;
 Mon, 14 Dec 2026 05:15:40 UTC
Received: from r502br.hmservers.net (r502br.hmservers.net [189.113.11.136])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 64F2110E0B8;
	Mon, 14 Dec 2026 05:15:40 +0000 (UTC)
Received: from [177.10.225.7] (port=9530 helo=DellNote)
	by r502br.hmservers.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <gustavo.c.assis@deverity.com.br>)
	id 1xcxy9-00000005mYR-08IP;
	Mon, 14 Dec 2026 01:47:26 -0300
From: Gustavo Camillo <gustavo.c.assis@deverity.com.br>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [RFC PATCH 2/2] drm/nouveau/clk: use the current temperature when
 programming a cstate
Date: Mon, 14 Dec 2026 01:45:10 -0300
Message-ID: <20261214044510.30328-3-gustavo.c.assis@deverity.com.br>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214044510.30328-1-gustavo.c.assis@deverity.com.br>
References: <20261214044510.30328-1-gustavo.c.assis@deverity.com.br>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - r502br.hmservers.net
X-AntiAbuse: Original Domain - lists.freedesktop.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - deverity.com.br
X-Get-Message-Sender-Via: r502br.hmservers.net: authenticated_id:
 gustavo.c.assis@deverity.com.br
X-Authenticated-Sender: r502br.hmservers.net: gustavo.c.assis@deverity.com.br
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-MailFrom: gustavo.c.assis@deverity.com.br
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: YYFOF7TYT57S626LZZ6IC2GZS4S4LAAU
X-Message-ID-Hash: YYFOF7TYT57S626LZZ6IC2GZS4S4LAAU
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:29:37 +0000
CC: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Gustavo Camillo <gustavo.c.assis@deverity.com.br>,
 Gustavo Camillo <guto00741@yahoo.com.br>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/YYFOF7TYT57S626LZZ6IC2GZS4S4LAAU/>
Archived-At: 
 <https://lore.freedesktop.org/20261214044510.30328-3-gustavo.c.assis@deverity.com.br/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 61a8b84f1cff ("drm/nouveau/clk: Let nvkm_clk_tstate take a
temperature value"), other subdevs are expected to report temperature
changes through nvkm_clk_tstate(). Nothing calls it, so clk->temp stays
at its init value of 90 C forever. The cstate validity check and
nvkm_volt_set_id() both pass clk->temp to nvkm_volt_map(), so any VBIOS
voltage curve with a temperature term is always evaluated for a hot
chip.

On GK107 (Quadro K1000M), the vmap entries add 31.25 mV below 60 C.
With clk->temp stuck at 90, the 645 MHz cstate ran at 925 mV while the
chip was at 40-56 C. The VBIOS asks for 956.25 mV in that range.

Read the sensor in nvkm_cstate_prog() before choosing the cstate and
setting the voltage, so that the selection follows the VBIOS curve for
the actual temperature. Nothing changes when the sensor is unavailable.

This is not a complete fix: nothing re-evaluates the cstate when only
the temperature changes after programming. That would need periodic
nvkm_clk_tstate() calls with some hysteresis, plus nvkm_pstate_work()
re-running nvkm_cstate_prog() when only clk->temp changed. I am happy
to work on that if the approach is acceptable.

Tested on the Quadro K1000M with the GPIO VID quirk from the previous
patch (max VID 7). Setting pstate 0f at about 40 C now selects 585 MHz
at 925 mV, the highest cstate whose vmap voltage fits under the 925 mV
limit at that temperature, with no errors. glxgears runs at about 985
FPS, versus about 1058 at 645 MHz without this patch.

This patch was developed with an AI coding assistant (Claude Opus 5.5
by Anthropic). It found the missing caller, wrote the code and drafted
this description. I reviewed the result and ran the tests on my
hardware.

Fixes: 61a8b84f1cff ("drm/nouveau/clk: Let nvkm_clk_tstate take a temperature value")
Signed-off-by: Gustavo Camillo <guto00741@yahoo.com.br>
Signed-off-by: Gustavo Camillo <gustavo.c.assis@deverity.com.br>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/clk/base.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/base.c b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/base.c
index 1cb83ed..21c832e 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/base.c
@@ -166,6 +166,23 @@ nvkm_cstate_prog(struct nvkm_clk *clk, struct nvkm_pstate *pstate, int cstatei)
 	struct nvkm_cstate *cstate;
 	int ret;
 
+	/*
+	 * nvkm_clk_tstate() has no callers, so clk->temp otherwise stays at the
+	 * init default of 90C.  Vmap entries with temperature terms (e.g. extra
+	 * voltage below 60C on GK107) are then evaluated for a hot chip, and a
+	 * cold chip runs below the VBIOS voltage for the chosen cstate.  Use the
+	 * current sensor reading when programming a cstate.
+	 */
+	if (therm) {
+		int temp = nvkm_therm_temp_get(therm);
+
+		if (temp >= 0 && temp != clk->temp) {
+			nvkm_debug(subdev, "cstate prog: temperature %d -> %d C\n",
+				   clk->temp, temp);
+			clk->temp = temp;
+		}
+	}
+
 	if (!list_empty(&pstate->list)) {
 		cstate = nvkm_cstate_get(clk, pstate, cstatei);
 		cstate = nvkm_cstate_find_best(clk, pstate, cstate);
-- 
2.56.1

