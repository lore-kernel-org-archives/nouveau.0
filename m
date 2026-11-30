Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14D5606A31A
	for <nouveau@archiver.kernel.org>; Mon, 30 Nov 2026 22:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=ZH+FGAXZ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=mTiSU21e
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 6DC4010F535;
	Mon, 30 Nov 2026 22:51:38 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 54A2F4047D;
	Mon, 30 Nov 2026 22:51:28 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796079088;
 b=YF+uOCaL7APS2XKweKuCNfCMjTMojd/qpWpM7ypI9AM3s6332M3AACiBcQ8NmVzrsUbvb
 xVXpZXCWSWvQezl2CLNSB6naAvrzas+TsHehTQIyys+CL3tZkE4kvGxKaaDQ3tD/PWJHzQG
 XiWoyptIdpQdUgtD+M6gFUFsqgEn+jcB5gjkywXmNF/lVY2f6UFLyluJichRrqi9mn9CCKY
 mnuJPu8GMYVU7H4o0jl5uJ3VmAUay/inFnyTqQ6zYzvMAji1bK1COsWn9BdjJpCgSgHAnQ7
 AUtdlkemPxbui1Nn3nkbUZy+rJSAkOeztqGFo3rZL0ipGOxNIBeehM8zn8IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796079088; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=ZncpNSkEwrtoqDngN7M9hFanvzo9MoLGdJl99tddkBI=;
 b=c2FGnpY6LdDAan6WgmgaTq63dXq4g9i2u2GyFU1RSJgyyZ/zvMRGTkE08NT+XINjULKiY
 u39VfDCIHs6+ChyHSpBDsuF9ohR/+3X58ee2IMUEbWVmunxhI85QTMlIdmPspy4vkRt4ch7
 /+x5+q7KTXAmhE0RF85ib/dX8+7HRF8zQl9JnD/YKdo1OBoaHSt35lue/nQIoObDeOT0yk5
 XDXddd8IYgMM9DAIIAPqyerTomBpWpq1SAQSAou4p8WJc6Ou/7WwP6jgOrzsaAIGlMum5JC
 kYadJbgSwQeRkLztDVMua4aIbgGzxwxL9edZuT8mr0JzXbw4K7DWLyqQ21Ow==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc;
 arc=none;
 dmarc=pass header.from=maintainer.cc policy.dmarc=reject
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=maintainer.cc
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 9F6BC40382
	for <nouveau@lists.freedesktop.org>; Mon, 30 Nov 2026 22:51:24 +0000 (UTC)
X-Greylist: delayed 343 seconds by postgrey-1.36 at gabe;
 Mon, 30 Nov 2026 22:51:14 UTC
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 8978810F51E
	for <nouveau@lists.freedesktop.org>; Mon, 30 Nov 2026 22:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23;
 t=1796079073; bh=ZncpNSkEwrtoqDngN7M9hFanvzo9MoLGdJl99tddkBI=;
 b=ZH+FGAXZlXBLIu+fYcNhIrbQQ20HmyVbIXpr9B5QiMYCR+wMsKkD/q7YUeYYMT4HNXTcgoU9q
 921F74WJzBNCJ1QB13FvyLWUs2KXTSb9iVsLUV6zb9uR6VgigI+IYAKbsk7R1jAgkvSlKb9ikkf
 nE44EU4JRuH11bDv8qKRTFM=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1796079073; bh=ZncpNSkEwrtoqDngN7M9hFanvzo9MoLGdJl99tddkBI=;
 b=mTiSU21er2BeKYgx/bWY8XXaHA+kafWq1X6zokHNLKacbPRDxN5Bcl6efY52exGfqPoMUTnFx
 W9l9YM+hSvNftJ3Skt22XXwcYrIFse73dqH0gj/7xKfkecPDgcJ1oHmDkscmMcODsGa5WOmXqEy
 lBILaiyhuy0YapX8+7dM/6Q=
CFBL-Feedback-ID: 6b0dfc87c9c93dac61dc6fa8:9ed79c7a200fc3566075b4f0be77e0cc
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0dfc87c9c93dac61dc6fa8
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.40
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Lyude Paul <lyude.paul@maintainer.cc>
To: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/nouveau: Update my email in MAINTAINERS
Date: Mon, 30 Nov 2026 17:45:25 -0500
Message-ID: <20261130224525.188618-1-lyude.paul@maintainer.cc>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 254LX7QV2HR5LEAPC7CB5HBOALA7GLCK
X-Message-ID-Hash: 254LX7QV2HR5LEAPC7CB5HBOALA7GLCK
X-MailFrom: SRS0=fdf7=JU=maintainer.cc=lyude.paul@fe-bounces.maintainer.cc
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: nouveau@lists.freedesktop.org, Lyude Paul <lyude.paul@maintainer.cc>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/254LX7QV2HR5LEAPC7CB5HBOALA7GLCK/>
Archived-At: 
 <https://lore.freedesktop.org/20261130224525.188618-1-lyude.paul@maintainer.cc/>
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

I'm not using my Red Hat email for patch submission or review anymore, so
let's update this now that my maintainer.cc address is finally working.

Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0afa391498d0e..9965093264303 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8574,7 +8574,7 @@ F:	Documentation/devicetree/bindings/display/panel/novatek,nt51021.yaml
 F:	drivers/gpu/drm/panel/panel-novatek-nt51021.c
 
 DRM DRIVER FOR NVIDIA GEFORCE/QUADRO GPUS
-M:	Lyude Paul <lyude@redhat.com>
+M:	Lyude Paul <lyude.paul@maintainer.cc>
 M:	Danilo Krummrich <dakr@kernel.org>
 L:	dri-devel@lists.freedesktop.org
 L:	nouveau@lists.freedesktop.org

base-commit: 89e6c97edc99949b51aad91072caf61b07bfde66
-- 
2.56.1

