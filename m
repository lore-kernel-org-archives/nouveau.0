Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A0A606A31F
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 03:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ag5ah2Fj
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 67D7810E9A6;
	Mon,  7 Dec 2026 03:28:56 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 61236404EE;
	Mon, 07 Dec 2026 03:28:51 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796614130;
 b=gAjs0ff2m559ozIYoELSnuSY9QOWmad6lGug/WHYQgTyReX16Py5r6cipKX4hQjoqCI5I
 6zZlO3YXS18uxzO/OIdpaPgQx5E5+xdmsxIoVx5r+cf7CcCv/V5z0ojYuo3DANagUBEylIG
 gEHyEScstMDkY2zjDMiGwSReqA4UyxbCA5ONnMAoLlFm71p2dBugqiZYH430uGB3olboK3H
 kKqUiRuavkcanKvAV6+3OaojfKel38PE+YBBSGOgOL6wVStxdvRxh9pV9Ac1sfUQUMK3BLE
 iLTO++vZHBzAVKrb/p7BN8u7J2H1vCoU5RM9XNDr7IFozb2/c2bo47LN86mw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796614130; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=29x75DtNeW//G1bMHbliiSPGN4NEcPJUUclrHe/OJZY=;
 b=i0S0knddevpcNnL57Gau5g4xD8jPzh2zpPp/8OIHIc+LU9R0DnK2m4FP+vDR9ptTbFs1H
 y4HPqvwXdi69qeIY1Fi8SMIJaVgrleRL2bAVnBkoPmEJOjyqUDEsWPh4tKX+YeBJBewBUhP
 saFyTXqgBYN0zm0lL+S3D19R69+pkoQ4MlzmOZrcyIYfFXtiv8pALIVCCOZgGitr99VsbbN
 syLCl2iM2KxYtmeOtKdokIExS6z2Jg9ow6edJ0NR86sH0qwQiq9urvNLuWjM6kahWo34UZM
 G4awT5Lv+m9S+FlkmmS3wkn6/f8XkOadCTdHrYQdTtiRKE7iDTiKWD+hrZeA==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id CFE4E4035E
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 03:28:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A2AE710E004;
	Mon,  7 Dec 2026 03:28:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AC5C961B17;
	Mon,  7 Dec 2026 03:28:41 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796614121;
	b=bJU8YVz0ME377D8wst8SemdAe34Cjq7WnlQb+3LOt3ORE2hGm0HtQEKI1YBwjF24dLNM
	 3ZxYEyeeKw9KGdZCAoWsAZ5+bu07dgbqmRbcW+mArDVYweyaosyBN4p+1gmwONICGiECg
	 SpTpedABJXRFYokulomJXJZ5h4hCtF3cSskuU0u9ID3EcIdeK94msmkXw4etQP0DAM1GM
	 fcl76XXdPmovMV9eyYm18QsoiRAi6zJF9SLu4evtksjKAwPB9XLQF7xIARA/sdL5KYeMY
	 Ezv8MCoAHWJcmQdiWRuUjOLe92NMigRqCR+kcU6AgWRqbnq/1mSbPRqtKKZ614CY0EA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796614121;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=29x75DtNeW//G1bMHbliiSPGN4NEcPJUUclrHe/OJZY=;
	b=pibn1pE+7UaMCqW7JRTDm92sqCD0zijGX47O+AiwS8Z8ly/B5MZZB32X7dF/CsYXoEuZ
	 QzCztr9VDachF8El2zzH3S3JEe88B10Y9O2kWDlNro+R/3wjtUobEslqPgI6RPCjAZ8TS
	 qPcPK/GRRxqzevRqllJEl3qg3D0O3/JIarri4oo27m6aK8bQh+7C8vPduZcp7z+/LcS/N
	 +DaqoQf30sNdokBBmmy+y8uuZKjQt01KMd3WlFVL0Dg+Tk6TDAwKHLkxoLMhZdeoo0svT
	 44VDlOcE2WesfYRKhHRlMh7F6GenDaL6xtWy/qil6U21TCg71M0wbK2Kg/AF/OhuLXA==
ARC-Authentication-Results: i=1; smtp.kernel.org;
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest
 SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D984E1F00A07;
	Mon,  7 Dec 2026 03:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614121;
	bh=29x75DtNeW//G1bMHbliiSPGN4NEcPJUUclrHe/OJZY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Ag5ah2Fjdz3NgVYx6x3f/tm4vVvrEhY0AcO1IUfhKnzzRPsrNtT6ULucr9pX5qVTV
	 e3NLPA0BYnFvnrKEMHwljH7c9AIRX06B5GrUOcImxqj35l1aWmuVVQjtjt7ksTgHdD
	 CrbTu3S7IWslAx/gFK/omNQJQ0cAdU2fR0sDAdIoYfpyQwwVWrjn4/YrY7hgwk0TbS
	 uJjekftEfHa4MpzLUiYtHGOglC9AA7ts5pVNg8UxLqNZqtdbPKouGZuS3/pBMAFECq
	 JC03WzPhrahv8Rg/TPRuGl9tSn5hQqotil2yzywV2hkh9I8bi89g0gLoq5PV30Wd0F
	 +ZlvTPO+2aLOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 65B2A50AA1;
	Mon,  7 Dec 2026 03:28:40 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Subject: [PATCH 0/8] nouveau: prep and cleanup patches with no side effects
Date: Mon, 07 Dec 2026 13:28:30 +1000
Message-Id: <20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBBG4avErBPUxRhdJVqI/dZAWChGEN09a
 fkt3nuoIAsKjd1DGZcUOVKD6TsKm08rlCzNZLVlY7VT6agXfFVhh0/1LIrZuBjAAyxTy86MKPe
 /nOb3/QAf++XWYgAAAA==
X-Change-ID: 20261207-nouveau-cleanups-6617fce68e26
To: Lyude Paul <lyude.paul@maintainer.cc>,
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2088; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=3E628ZOASBL7fFmrKchLxIt3CbFJVd/QPI6dKusTMXo=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrFifhHjtyYr9qlQtjv11dnPHaoZgPDzVWObjME
 UV00D+AaAiJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCaxYn4QAKCRAMdPNZecSG
 vkXPEACGbxnF0pHvRyxuIsOeO3DFPUl9AUMWbWsz94ODagF9sP1JRt2SO31ibnaTML57ZHABQYz
 QCtFWfmJysYSBLLH+apQteX8KKN32Dllnzj/TqRJIdMqElLppJmWT83xNjA5sESxpb43QHRcPMc
 +aGD5DAWJNvwclD5AdZH/yBIzYJfw9vpCtFzpdhbiRY50VXuvqpPa8WlSrKM2kyLSL1VKJTsLkx
 wMnsYNnkETYlEZ+xEniaFFtiH4Q98gb1lLciOaXnuGPj6LaXEz58mCzjsQ8D772kHO/Tw7zgEWy
 YXt8TMXn7ldOU8TS/fxBKArzcGk/3l7f9SxgQF8Ppm1sgJCg4Qc1ERT0AkrZ6Ji/7PqzBuaElgE
 8BEdDQpSSOP2Qinx0txaFov+Q8D4vSPlGOd0SudwBVd0Nf8R37v4GI+S4koi30j6NFFHX//wSmJ
 BokfEJiL+YX6z+1hK3DGMniLQOkPO93zoqKSKtLCq075LYMubc9Zj0sJdgLPWXWVrKmaC+Y01v0
 GEg3WqpBvUPRyuFtJdXHecJuSyvYqqTRB1/3U1Yk1PlVSxG6q2e/S8Chsfs5hTLiQNxMTCIQ653
 uPFu5YD3kDjXd1DFiKfwBMc1z7E5T4ju436BK6BHnGEVjSwl0qPV37yUPjeragL3gu57hMW9Db3
 HqBmz7AYwEPviFQ==
X-Developer-Key: i=airlied@redhat.com; a=openpgp;
 fpr=10A6D91DA1B05BD29F6DEBAC0C74F35979C486BE
X-Endpoint-Received: by B4 Relay for airlied@redhat.com/default with
 auth_id=1321
X-Original-From: Dave Airlie <airlied@redhat.com>
Message-ID-Hash: RPP3UYKUA7WWTWYPEOTJ7ZMEDIDWNAPR
X-Message-ID-Hash: RPP3UYKUA7WWTWYPEOTJ7ZMEDIDWNAPR
X-MailFrom: devnull+airlied.redhat.com@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 Dave Airlie <airlied@redhat.com>
X-Mailman-Version: 3.3.10
Precedence: list
Reply-To: airlied@redhat.com
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/RPP3UYKUA7WWTWYPEOTJ7ZMEDIDWNAPR/>
Archived-At: 
 <https://lore.freedesktop.org/20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I'm not sure about upstreaming all of spark support, but I will
at least start to pave the way.

This is the first set of patches that shouldn't have any
behavioural changes on current systems that r535/r570 support.

It just cleans up a bit of the libos log entry code,
adds memory typing to a bunch of vmm/fifo/gr/disp code,
and cleans up some of mctp.

---
Dave Airlie (8):
      nouveau/gsp: refactor libos entry handling for r535.
      nouveau/gsp: make libos init per-gsp version.
      nouveau/gsp: refactor the chan allocation arguments into a struct
      nouveau/gsp: add non-vram support to the vmm/gr handling
      nouveau/gsp: fifo/gr: add memory targets to the fifo channel setup
      nouveau/gsp: disp: add non-vram memory target support
      nouveau/nvkm: move mctp definitions to a shared file.
      nouveau/fsp: set mctp version 1.

 drivers/gpu/drm/nouveau/include/nvkm/core/mctp.h   | 60 +++++++++++++++++++
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/chan.c    | 12 ++--
 drivers/gpu/drm/nouveau/nvkm/subdev/fsp/gh100.c    | 58 +-----------------
 .../gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c | 18 ++++--
 .../gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/fifo.c | 62 +++++++++++--------
 .../gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gr.c   | 26 ++++++--
 .../gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c  | 70 ++++++++++------------
 .../nouveau/nvkm/subdev/gsp/rm/r535/nvrm/disp.h    |  2 +
 .../gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/vmm.c  | 19 +++++-
 .../gpu/drm/nouveau/nvkm/subdev/gsp/rm/r570/fifo.c | 43 +++++++------
 .../gpu/drm/nouveau/nvkm/subdev/gsp/rm/r570/gr.c   | 20 +++++--
 .../gpu/drm/nouveau/nvkm/subdev/gsp/rm/r570/gsp.c  | 67 +++++++++++++++++++++
 .../drm/nouveau/nvkm/subdev/gsp/rm/r570/nvrm/gsp.h | 23 +++++++
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/rm.h    | 35 ++++++++++-
 14 files changed, 348 insertions(+), 167 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nouveau-cleanups-6617fce68e26

Best regards,
-- 
Dave Airlie <airlied@redhat.com>


