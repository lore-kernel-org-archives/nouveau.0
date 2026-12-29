Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876FA606A682
	for <nouveau@archiver.kernel.org>; Tue, 29 Dec 2026 20:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+8t0vle
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 69EF310F8C7;
	Tue, 29 Dec 2026 20:21:24 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id B4D0E4077C;
	Tue, 29 Dec 2026 20:21:14 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798575674;
 b=iRFERxbKhmqYDNXjxBDvha5146VjuTg1ZXiui34Cz7AmPBc+YbNyvzPlWUR+L1KA+tDS9
 9w5BS+6OlH0OHwGyzHywg0IsCjZpKVXjPwnwsjfP8dA/c99GHqGHTwH09NSNy4TQ39yC5n3
 yk9Mca75604IXy7Dh+ZXwwtI0yIu7Tx4q/881QPI61WlFe87MxubIWi3aiMzVLnQTI8HuNK
 4LgOaXB3/Rin5IS70IRuzKBvFuA/uOwlqc4qqgUjqLPNL/tKr+dI3/nx87emXLv5Zw8Ghfd
 G1ijUXP1EPGQx9nU5wOXEBnnv4mrVcOpBFTexNqWwtExfFBY1wj+hSTd6x0g==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798575674; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=PHSZjVMYt+hTODoGn23i0CH/oPUQ8fERrM2ROMt2QxQ=;
 b=qCE2rdeJf4sxw8mcoC/RfGiR6r06OFFOnl7dhU3/IKDd8gc4TLtJwcRX3+14wah2eHuc+
 BeZNEgBcXO/wFyjYGPiJKNQweDJO6wZ351SlPRkxKLkeXD2RRpPZ3OYdYWAa2/5/T7XAt5Z
 b0OevWZvFleOhjG99Ap42YtOoV2f37J4II5+PZfxYtf80AK7c1u32rHJ8+WmgNmrBHa0sX9
 EVaCs1ZQhSIbNlbuIGojDIZK/9vXfBF4X0ouOfEklAsEIdseBmCKz6zpMyy0ft4GgJSP+Pm
 kLnHDplCBZso4m6wCiY263SCgYb2XK/mrgAb9/szFSEYL3naNjn3J2Oh5Qtg==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 5D2274045E
	for <nouveau@lists.freedesktop.org>; Tue, 29 Dec 2026 20:21:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 535FC10F8A0;
	Tue, 29 Dec 2026 20:21:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3C9BF442E6;
	Tue, 29 Dec 2026 20:21:06 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798575666;
	b=I3xXt8Uq+ZEW0AvnleUqXubR8Jn3MNcEKT+qM4CYDD1wvdBtItuyAHfNbiI0yaDcWj6t
	 OAcAogfxeCsTnXgIp/IMoZEIqsGVlC+VJAO7xE5cEiP2Sd2r5PN9eEpNNiSm/CajR3OUN
	 14JzZD/0xkFtVQD3MPALcrBFiodKTVxywxjGQw4rlOlZXFMfGeu0cHiOTwsq/ToOUc2PB
	 eFo2AB5ufbXtCc5V1zS6whMdaPbg0GyVLMOYbWlQdWmXyYh6yS1ek07225tZiJXJf8Y4i
	 QAN+HKxTl+UJqGo0GFEdQEVaKwXWkU6SzfYhRqnM6yipmY7SJh0rkxA1j7ONQtf2B3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575666;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PHSZjVMYt+hTODoGn23i0CH/oPUQ8fERrM2ROMt2QxQ=;
	b=0xC2O1LN9ITyUtAuaS/PniJT7hiNvvgzVl5QYS7nNI339FgZcwrU2f1Lrb1x0NfRJxHF
	 JgFjoFi+/8txkN80GH7rQECoWijgrofp6UftnpQb9yN93iX9pifzTCPwvySg1SuWBJ/BP
	 0/DBkGmdr1qLEeqoa48VfF2h4vuxpi4w4kSPMzg183qkpbqqX3G/R32wAxk8dCcTSePWt
	 4CewbxcPOlakLe1gMjRpg5hVEBZ8nCR/P1kzhcPHsHmJO7TZSt0FbJh4JWs6WA3NxvYb0
	 3Sk+Z6/d77irM+/62Cx1xyrlVERMr4Mo9TB5TnIhsuVOUmVzIctLie9ryF2DEpCYZVg==
ARC-Authentication-Results: i=1; smtp.kernel.org;
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest
 SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 757051F000DD;
	Tue, 29 Dec 2026 20:21:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798575666;
	bh=PHSZjVMYt+hTODoGn23i0CH/oPUQ8fERrM2ROMt2QxQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=P+8t0vle0rxGUdQ1qK+QIbd26ktZCuGshnhK3h4o4yqddg3SlVE4X8B6bEVdAZDB/
	 6kyjCx2P0ZBHpgT2P3wt35mAke6njk8MTWFaJtIbYzLuEZ+UN3MiG7BhDA4D1sUuw0
	 6gl7yQEYG9d5y7u7qn4dJNujNUdi7hY6mOVsXpdkoDruhw1YC5LlxASGxB8hlxK9Q3
	 LombMOTTehtP+O5QkC0WO90zX8Oe9Ze5Ttxt2pITyuCpgweCycizjoHgEeAj4JOyNA
	 i/DNTwgKxdbMX/J0x5IsgejmBYyNGqxwMIhi4tKxLyDzxalHtNRv6OFcPFYJpDvEEh
	 3FHJt/8hoUOZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F019D5889C;
	Tue, 29 Dec 2026 20:21:04 +0000 (UTC)
From: "David R. Hedges via B4 Relay"
 <devnull+linuxdev844.thelittleman.net@kernel.org>
Date: Tue, 29 Dec 2026 14:20:12 -0600
Subject: [PATCH v2 3/6] drm/nouveau/gsp: don't dereference a failed DP_CTRL
 reply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-nouveau-dp-fixes-v2-3-bd8c7074ad9e@thelittleman.net>
References: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
In-Reply-To: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dave Airlie <airlied@redhat.com>, Ben Skeggs <bskeggs@nvidia.com>,
 Lyude Paul <lyude.paul@maintainer.cc>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798575663; l=2102;
 i=linuxdev844@thelittleman.net; s=20261103; h=from:subject:message-id;
 bh=76YjLe0j9LfmeP/bsRhAYiwgHd2u7UQHWHR0dyrZOS8=;
 b=m8Fcu/OqBkLNrddX1FqXLSj6dG/+p6S1eFLwFNcxro5NYqwZ/ImqQgx2eDrEZuTFU795jHY0m
 nyY+NFO2TyzBMQwDhqofTQbEaaI57TJo8bcKc2vGv2GTqh0/WvZ+aSB
X-Developer-Key: i=linuxdev844@thelittleman.net; a=ed25519;
 pk=Cynzuei/w0GLdh3LuNJdvH7aaszLrHSxY5UyujS7l+g=
X-Endpoint-Received: by B4 Relay for linuxdev844@thelittleman.net/20261103
 with auth_id=1397
X-Original-From: "David R. Hedges" <linuxdev844@thelittleman.net>
Content-Transfer-Encoding: 7bit
Message-ID-Hash: J5XTG3ETD3YV2OYYNYYOW6RXOQKMKP6H
X-Message-ID-Hash: J5XTG3ETD3YV2OYYNYYOW6RXOQKMKP6H
X-MailFrom: devnull+linuxdev844.thelittleman.net@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 "David R. Hedges" <linuxdev844@thelittleman.net>
X-Mailman-Version: 3.3.10
Precedence: list
Reply-To: linuxdev844@thelittleman.net
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/J5XTG3ETD3YV2OYYNYYOW6RXOQKMKP6H/>
Archived-At: 
 <https://lore.freedesktop.org/20261229-nouveau-dp-fixes-v2-3-bd8c7074ad9e@thelittleman.net/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David R. Hedges" <linuxdev844@thelittleman.net>

Commit eb284f4b3781 ("drm/nouveau/dp: Honor GSP link training retry
timeouts") put the NV0073_CTRL_CMD_DP_CTRL call in
r535_dp_train_target() in a retry loop and dropped the check for the
call failing.  The reply's err field is now read whatever
nvkm_gsp_rm_ctrl_push() returned, but when the GSP RPC itself fails,
a timeout for instance, the reply is NULL.

On a GA102 with GSP-RM 570.144 this turned a display hang into an
oops.  A modeset hit "core notifier timeout", and releasing the output
afterwards timed out waiting for GSP:

  WARNING: nvkm/subdev/gsp/rm/r535/rpc.c:164 at r535_gsp_msgq_wait+0xb1/0xc0 [nouveau]
  ...
  BUG: kernel NULL pointer dereference, address: 0000000000000010
  RIP: 0010:r535_dp_train_target+0x1db/0x220 [nouveau]
  Call Trace:
   r535_dp_release+0x73/0xe0 [nouveau]
   nvkm_uoutp_mthd+0xaf0/0xc70 [nouveau]
   ...
   nvif_outp_release+0x1b/0xb0 [nouveau]
   nv50_disp_atomic_commit_core+0x5ba/0x6b0 [nouveau]

0x10 is the offset of err in NV0073_CTRL_DP_CTRL_PARAMS.  Only look at
err if the control call succeeded.

Fixes: eb284f4b3781 ("drm/nouveau/dp: Honor GSP link training retry timeouts")
Cc: stable@vger.kernel.org
Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/515
Signed-off-by: David R. Hedges <linuxdev844@thelittleman.net>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
index 953392504413..028f342e020b 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
@@ -1006,7 +1006,7 @@ r535_dp_train_target(struct nvkm_outp *outp, u8 target, bool mst, u8 link_nr, u8
 			nvkm_gsp_rm_ctrl_done(&disp->rm.objcom, ctrl);
 		} else {
 			/* GSP didn't say to retry, or we were successful */
-			if (ctrl->err)
+			if (ret == 0 && ctrl->err)
 				ret = -EIO;
 			nvkm_gsp_rm_ctrl_done(&disp->rm.objcom, ctrl);
 			break;

-- 
2.55.0


