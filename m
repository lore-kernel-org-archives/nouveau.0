Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E134606A6A5
	for <nouveau@archiver.kernel.org>; Tue, 29 Dec 2026 20:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WGy7X0eC
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 78D1310F8B1;
	Tue, 29 Dec 2026 20:21:30 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 81B4240A6F;
	Tue, 29 Dec 2026 20:21:15 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798575675;
 b=CCx+ioblYqpMvNmARIVa8aYNqMhdvHVDt96UabgRRykX2mx8VqDE1jcpko8CLdX7ash+0
 bntxj9F3I9ARMfEpkCzNEj+oyeURDA60WaHlDKon0Ml+1lN/QmdIGmtfFmUn4RiHg0zwk50
 KEwXERCRdka4THFmBgSq/uRjkl/i9Gq2q1yFXY3S7Jebwa+sloGjX8qPWNCb3VNXHn4YG7Q
 wTpJwt2lRYhEjVykmtZL92nyVlkUMpiWXEJIIEDEWhhWp8RlxjH7TfxDc3Puz2DNqNV5Cv6
 QVVwyQM57sTbF9Aky3So+TDW+1X0O7IS+wVtKC4ygk7ruP6RWBXmlyGxiJ5g==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798575675; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=lZhw9FMr+y6SY5d7gOKkgrXTArdU/t6lXH7BKSMulDg=;
 b=UWEZnHJ3dBBbHv/5qkoJSnU4jg+Oia1UbPwj1x8FlyQdoVT98vxVMhlV88/g+dXZ0fbu8
 gNtCOFWBbgfx9g98/C4adKJ++nOXBVXN2nCIO9XIld39nczwEVjoyY4lCoCmbsnECQHvvfh
 R9kuoTg4YhZ//eI61t553Eo6h5rICpgdtP317gvBfUzpTbmsJuNTNyEI8NIFlYahu4GQ7Nl
 jnrKW6qx2qkN46kMleJJR/MTMHlqNc+OjaEr60unoIDhkxSblrGnZJamWgniv/puCyj+UvU
 XfYakjao5Sx4uhLfskwvrJU6+ciUTsX57DOBKU3m6hp6qENU6xzf6wOXs10w==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id EAD774045E
	for <nouveau@lists.freedesktop.org>; Tue, 29 Dec 2026 20:21:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C826210F8A9;
	Tue, 29 Dec 2026 20:21:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BADF06175A;
	Tue, 29 Dec 2026 20:21:05 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798575665;
	b=Ll3MuDGcJQ8TMTxAFb5dQtej6mlCn/SqrFsTZTyyK4SkxO65Q5bTeVZqhDXzDlbhqJon
	 8rSlgB0/LyGSsHK1bypmoBJBeWUbi77SF968738X8nPbgNjvWx362NbVM2+WvwPg1IYHS
	 dt/rdK5EtlmRlNZyE2H0ifkl5jWTBMKKXC/FqEZr0GfBFrkQjhvnLXv+S3VXWQ5q/mcGn
	 3wZ/WjRRDRiWxI7hgMYj6NVdPG79BGRBrID/hAfDn8JsLaqkNaLcWYFc5JJUc8QfwIknV
	 CotIWNwZfRl5kDHZDwsJK0VMdTOkvfRlYZHcG+HlL7aPh6aua54Itz6XFxT/Jh3RFCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575665;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lZhw9FMr+y6SY5d7gOKkgrXTArdU/t6lXH7BKSMulDg=;
	b=eem1YTnaNQqVhbyWMGXVNcJ70TpG/RVuXHtZMoeGq0RhLBOziyX6iA5e3jCvAMh4v2Ap
	 ESwKxD1Z8HwB5vrFAjrlvOYx8SshGPeoeXzuQp26zM5gyRsVsUoE8c5ixsZ952cGiYvdP
	 lsd7tab0Q/JECI1K133Qt1AOs1vxrOcuVebfjWpcN92QT+f4GPNZ49sPb3S7euDyS3CW0
	 fJ81FEfZtSIkRVoYD6zB2/eNGAAvzPuWMOIYuo+FmsG+eBo4VUZQtcC7F174PUOWbvOMS
	 hobkhc3ybzqtudlX4Jukt1YgFPQvgHj863FsbHP0McUcgjIK9YZ2DYSw7yVtbOcOHZA==
ARC-Authentication-Results: i=1; smtp.kernel.org;
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest
 SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E75351F000DB;
	Tue, 29 Dec 2026 20:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798575665;
	bh=lZhw9FMr+y6SY5d7gOKkgrXTArdU/t6lXH7BKSMulDg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WGy7X0eCJgr7ta4j/xtk9hdxrQq4w/E9AjxoqzhnhQt76ZQeOWjPms+1xWGbmPWR6
	 yAGl/ReHRI7ztNfAT7nrYrb2dWMLgmUmocdoMxuqOtcv06eNEIctEa12K6pYjGveN8
	 xwuhBopjgAYIFdQWJfdymYqF6pfyeu3jG2iIglnG7erEC3/RiexuZUequyajXgN/os
	 +1yv/d5gcbuE036ecTIWXNjYMDVnMNLIiUa97E+pSEHbOvKuiCX8g+FxaGwTUNVg2R
	 OcQFjYk4rtVXwyLT7YXvNeB2tQVwWm0uuZ0eRPZYTdWHUVhZDDHdJSzcq1C0nL7/OA
	 WUxuH2QdyS6jw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7109558880;
	Tue, 29 Dec 2026 20:21:04 +0000 (UTC)
From: "David R. Hedges via B4 Relay"
 <devnull+linuxdev844.thelittleman.net@kernel.org>
Date: Tue, 29 Dec 2026 14:20:10 -0600
Subject: [PATCH v2 1/6] drm/nouveau/gsp: fail control calls whose reply
 went missing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-nouveau-dp-fixes-v2-1-bd8c7074ad9e@thelittleman.net>
References: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
In-Reply-To: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dave Airlie <airlied@redhat.com>, Ben Skeggs <bskeggs@nvidia.com>,
 Lyude Paul <lyude.paul@maintainer.cc>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798575663; l=1526;
 i=linuxdev844@thelittleman.net; s=20261103; h=from:subject:message-id;
 bh=i1+US7zv72AvtcX0q74KaTmGJcf7Lf5ITjUby8w6qio=;
 b=4bhG2yn+rp7I/YVhzDWrYvLzxw0Stodgw22R5tf/XwQx4iuHKXdY+EgI5linGdJKkrsVmZcgT
 Wh0E3QLoBskArQGlCTTiGpek33SkZjyAoppWFmZYx6hiBRqXXPfWHdl
X-Developer-Key: i=linuxdev844@thelittleman.net; a=ed25519;
 pk=Cynzuei/w0GLdh3LuNJdvH7aaszLrHSxY5UyujS7l+g=
X-Endpoint-Received: by B4 Relay for linuxdev844@thelittleman.net/20261103
 with auth_id=1397
X-Original-From: "David R. Hedges" <linuxdev844@thelittleman.net>
Content-Transfer-Encoding: 7bit
Message-ID-Hash: AM32MBJLBSIDB73NKFRUSHTLB6A5H4I5
X-Message-ID-Hash: AM32MBJLBSIDB73NKFRUSHTLB6A5H4I5
X-MailFrom: devnull+linuxdev844.thelittleman.net@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 "David R. Hedges" <linuxdev844@thelittleman.net>
X-Mailman-Version: 3.3.10
Precedence: list
Reply-To: linuxdev844@thelittleman.net
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/AM32MBJLBSIDB73NKFRUSHTLB6A5H4I5/>
Archived-At: 
 <https://lore.freedesktop.org/20261229-nouveau-dp-fixes-v2-1-bd8c7074ad9e@thelittleman.net/>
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

r535_gsp_rpc_rm_ctrl_push() sets *params to NULL and returns
PTR_ERR(rpc) when nvkm_gsp_rpc_push() returns an error or NULL.  NULL
is the normal result when no reply was asked for (repc == 0), but
r535_gsp_msgq_recv() also returns NULL, after a WARN, when the message
at the head of the queue claims to be longer than a message can be.
PTR_ERR(NULL) is 0, so the caller sees success with a NULL reply:
nvkm_gsp_rm_ctrl_rd() hands the NULL back as if it were valid, and
r535_dp_aux_xfer() and r535_dp_train_target() go on to read their
reply fields.

Return -EIO when a reply was expected and none came back.

Fixes: 4ae3a20102b2 ("nouveau/gsp: don't free ctrl messages on errors")
Signed-off-by: David R. Hedges <linuxdev844@thelittleman.net>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/ctrl.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/ctrl.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/ctrl.c
index 70b9ee911c5e..ea925a9d0531 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/ctrl.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/ctrl.c
@@ -44,6 +44,9 @@ r535_gsp_rpc_rm_ctrl_push(struct nvkm_gsp_object *object, void **params, u32 rep
 	rpc = nvkm_gsp_rpc_push(gsp, rpc, NVKM_GSP_RPC_REPLY_RECV, repc);
 	if (IS_ERR_OR_NULL(rpc)) {
 		*params = NULL;
+		/* NULL is only a successful reply if none was asked for. */
+		if (!rpc && repc)
+			return -EIO;
 		return PTR_ERR(rpc);
 	}
 

-- 
2.55.0


