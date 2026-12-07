Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A83606A321
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 03:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gon6JHzi
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0E07E10EAC8;
	Mon,  7 Dec 2026 03:29:27 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 06B1140618;
	Mon, 07 Dec 2026 03:28:57 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796614136;
 b=tYlI6wP4qiF2dCWpJbL/bCGdaRwBddEVzO0iFG3iv1S2GQiSRaNJKQcur054vxVEs5BHn
 zasosKL4NHyRXiUvsrB3kRqZ76RCeDQuMkmE9DV9p5HlQK8LpXEeW3QJmjqU6gDLOjylgw3
 MaRwUjF+ImKjRKqsxE/gR+FFT1ycUYj77FVZ0npW8oVl+GDcPRJ/oMx1mZAdfngJ/827szp
 L78DkM9/s58wD9h9ekRPxgJObr2ybTZaCCmOs20CbphJfPsoi9r7Da1AHJmLBQUSgZpf6vM
 nj4hZi+QyahWzR+nA8oGEt8GWsVZM6hITIPO3yaDVI4dXAmD0Vm+o6s6RFMQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796614136; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=rh/sLPCjMUIHX7hAeilnruEhFluS//gnY+b/C5oVZs4=;
 b=oena9YOsCBkI8AYq84svHZDJgaGKb8M0CzG3EanxQFHFNT7G5mXQglSbc9mmpZWbwO7mn
 3Eqt2BfgZRtcYIcIjOAxvo2xIlrKkgKt+8k7tU3VjAKgikgFY2PpWBWxS6r5sIiUdjHVDJV
 y+AxoUOajPlaXRL20WRGsxr5CxovO486d8KSPgOQneUixrkr9qY/veEZhKGH3Azw4EyN1yZ
 529KVFDjMOK33Yc6LcIsDxQVUbG/xPnFzqG/RKIvSh+++uDj9UyrrSdL3YTfWoVgJ+ZapQi
 JQpx8pa6topKb6QKmXnKVimTLXWJPpmvkxb1YX5yBarTt2awazNVprowfGJw==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 5F1E240600
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 03:28:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3DBF410E004;
	Mon,  7 Dec 2026 03:28:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D8A7161B39;
	Mon,  7 Dec 2026 03:28:46 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796614126;
	b=ckjkiARzIaA0NbWLiWr4sZM0G7XFm1wMkBG/a3G/JMLIdU/xS9GuunBCpMRf6zyE1izn
	 nXkfPF2IEB62H690TXoFvbK2JUW47X4Hv9jg2sHqcKV6L7sZkUCzB3B2kdFozZlDIfSH+
	 sakT08RW/F+mi5qYVyEChsPohFCsjFq+99zvAiUYvlNREosBfGwIkyzlW9JYYnSbWo2TF
	 eM7K8OydMTChITCgChJ/0o4e8F/zOGWuxIFGy25Hz8djcmZ59KEwe6Y+WlgPKJqOkWuff
	 lHaP6AhxgZdAG8d+qV4JHUlXNuIwMlEJA9TtcbSie+0NEH2tJn3Lt/xOXpS30G7dkQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796614126;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rh/sLPCjMUIHX7hAeilnruEhFluS//gnY+b/C5oVZs4=;
	b=gxS7Zv1v6q0III222u/r97L/fzC6xGC2xeRDAh5NvKMKvP5KTqxIYruyN0dRDh7NQ6xK
	 F0vn4n7cGMnC28C+ibaaB/n79WMv+HFitfuC03e763mJoAZMsEYXfIH33uYjxp4j6nYzu
	 sSFICZgMc5ImxYiLvcK6Zzo7dQN+TQxbWYiKaikdm8wDUjiIpWmNpx8hBtbSWPejwoJYq
	 8Y/AljKq/WydmhYVbBcCqM9UsFZkkzr+6cUuqULIOMkaE0C2XgIM8ytu2pM1LfTWXSWjd
	 LHt1g2uPI636BFLlogo4dgVeMupecnfY40WUdnFmkGs/0VEEHO77Ak3mbnepF7uFCAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org;
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest
 SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5DB741F00A15;
	Mon,  7 Dec 2026 03:28:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614126;
	bh=rh/sLPCjMUIHX7hAeilnruEhFluS//gnY+b/C5oVZs4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gon6JHziKKk60i5lsMEpWBUYx60pBA1QX7XkiOF7IoFa6ToYWTVlLAL/LowTf7JcK
	 Q7QjoBnR4jpdZEnumMrXgdz/4UbP2LjmpvAMgXU9pE9SXPXtvEoZez6MImQPJiG9az
	 oyjI6b23N0piLOAWwml4qLH3/+9lpag9lH0k0FpSL5bgHwnQ9xoVAp0+FppOU/0Wzr
	 V83Ev0c85SKoqzHySQjkJO1/YCxVEddnF7SxtCOsbln0HrsAE24nRdwvNJE0tqvx/g
	 KqljyZyciMLGXCNWdGIuql/pXgcMTy8aGCIlj3Z10/Fq25kvZpY1cIxVo97knRzPmW
	 QzITB0ef64RKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E866650ACC;
	Mon,  7 Dec 2026 03:28:42 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Mon, 07 Dec 2026 13:28:38 +1000
Subject: [PATCH 8/8] nouveau/fsp: set mctp version 1.
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-nouveau-cleanups-v1-8-8f214108993f@redhat.com>
References: <20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com>
In-Reply-To: <20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=876; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=KfuE1jYUh34aokftqIW3tF3NehGEN4ypoc/JxTJLWLs=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrFifmbTpi0AUtq69u/QTt+9YFw+M8QMYPTOOJD
 8ufKgvrnBmJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCaxYn5gAKCRAMdPNZecSG
 vnIrD/wIiBW3gLZhXLxqkW9dqRDmOjPWyLKkcGqusYMeJFQQXe6O90RFH9bZ66qwsZM/4b2mC/3
 NpBdoGlHp+alpN3z7+hjX+XvFeC6xpze9t7lD19seecM0jJItAvc+6th5PQVZPbyybEt4bouKEL
 MgQHQNICsRb6YpYLD0YaS26roLsLcSTyXxLQqjBUR+9U73zbt23QHyqOPL78G9QuYtMZiKkoH4i
 YAE8yeqrD2ppQ/OSD33EgL0qS5ysatA3qxomEPxI/Y5ytW/YIflid1u/RiIllPApF0CtnxH3yiS
 OAZWa6COeoRw5z4cZ9NAub5+/qDKUp6Z7NvGxj6g5mF/qwvE9NlLILUZ8ZnP/xaA1dD2byS3GQf
 MWWEASFjdAtfdrpt3fiEn72rXGlGeILEo5lmbvCyUY0lRm6Reo497kUt/uAbCfkd37xKHQG88b/
 hPuNPHGivQ/tqeleBmKipTkF3PgBqxMP8327ePttFEihJj+y4YUM+UGRJzCetS9zj3I77gHpvzM
 Wjp5jhvKX2ePUnkLtbsk+XY3yrsC7qHOazfXcmbCRWU9RY1bEPIqZtWAx7PrPyg3KxuLmJgwWQa
 SM89t3GZ3bXALBOJEICTlNXdS+wMwKu897o98fb2eGfDWuRqLp94gxJp5732gSfmDR2+ZrpfYns
 nLKfCwqojwDcuNQ==
X-Developer-Key: i=airlied@redhat.com; a=openpgp;
 fpr=10A6D91DA1B05BD29F6DEBAC0C74F35979C486BE
X-Endpoint-Received: by B4 Relay for airlied@redhat.com/default with
 auth_id=1321
X-Original-From: Dave Airlie <airlied@redhat.com>
Content-Transfer-Encoding: 7bit
Message-ID-Hash: ITMMJNTW2VNOGBNOBMLARBQM5YZFN7AQ
X-Message-ID-Hash: ITMMJNTW2VNOGBNOBMLARBQM5YZFN7AQ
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/ITMMJNTW2VNOGBNOBMLARBQM5YZFN7AQ/>
Archived-At: 
 <https://lore.freedesktop.org/20261207-nouveau-cleanups-v1-8-8f214108993f@redhat.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dave Airlie <airlied@redhat.com>

this follows what open gpu does.

Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/fsp/gh100.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/fsp/gh100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/fsp/gh100.c
index 11c50f31375f..f336f63cf2d4 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/fsp/gh100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/fsp/gh100.c
@@ -158,7 +158,8 @@ gh100_fsp_boot_gsp_fmc(struct nvkm_fsp *fsp, u64 args_addr, u32 rsvd_size, bool
 		NVDM_PAYLOAD_COT cot;
 	} msg = {};
 
-	msg.mctp_header = NVVAL(MCTP, HEADER, SOM, 1) |
+	msg.mctp_header = NVVAL(MCTP, HEADER, VERSION, 1) |
+			  NVVAL(MCTP, HEADER, SOM, 1) |
 			  NVVAL(MCTP, HEADER, EOM, 1) |
 			  NVVAL(MCTP, HEADER, SEID, 0) |
 			  NVVAL(MCTP, HEADER, SEQ, 0);

-- 
2.56.1


