Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B660C606A322
	for <nouveau@archiver.kernel.org>; Thu,  3 Dec 2026 03:48:36 +0000 (UTC)
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9D44610F1D0;
	Thu,  3 Dec 2026 03:48:36 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 81F0C40490;
	Thu, 03 Dec 2026 03:48:36 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796269716;
 b=pvGuP+syHT8ZSP8qck5ogwFmGlwTCigHgxpZjnM+GGF/klzjzJC4s8zWCHwYj9iY4TgJy
 ydGGXmdZVL/N3e6h1OEK99GGW2QcK8DzcZHWiOHk1zqF81lVUHJDWT3LB3yp6jbYnuMXbk1
 ZedGN0F+hiUMH0MiciicVxANO9FU/gzgbHS6QDOLCm/9CQzWkEvI1IN4m6jS2VkiEsFH2d5
 y8/g8rK4KSKK9z/GzbtbaWAzJeyu+Kxfuh16CKlN0Beq+7a2veU5rxAvfRxp2grPFzCbeWP
 Z6p4EI9enrVL5CStYWP9WNz3LZTvmhWT9DA5lHPnYryA87qfQeSuYIESTofw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796269716; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=+yclgk4j215E1tgYJaw8ydk4fI+X/4B9mz9JG1eUDpA=;
 b=F61h5YxkrrHdMaq6ALJWobA3qRwr2B+CnpTZ7HK+XiJdKhiLF32FUgNMYt0vJ0r1UMTp/
 dOMCr5sXXzrSn70eQxLxiCC9xVqUyVvQ5dP87HzlQazi8Yna7ZvXVEpJoSaZnwlgE8fisM6
 POwUlYFNeMPXr25B0+hGsy3YppARcm1fXtDRB4EcV5Il9ohVtaliLUNZBVl72se4eyrXRxA
 AOF1N1l+3d1uu3zx7uoua7jHfzxUcbFu5NOVFC+7JBwAQ4szP557xeutfYDmTF6QzB1uH1O
 mAbFuV8Kq7N82x8yjQkuYXi9en0RMB7TSb+TvAJTU3zBvbLkqBH+EzWWpDxQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail;
 arc=none;
 dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=fail;
 arc=none (Message is not ARC signed); dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id BC4DD403A3
	for <nouveau@lists.freedesktop.org>; Thu, 03 Dec 2026 03:48:32 +0000 (UTC)
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0998C10E476;
	Thu,  3 Dec 2026 03:48:31 +0000 (UTC)
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAB3hJWJ5hBrO8RFAg--.18536S2;
	Thu, 03 Dec 2026 11:48:26 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Timur Tabi <ttabi@nvidia.com>,
	Lyude Paul <lyude@redhat.com>
Subject: Re: [PATCH] drm/nouveau/gsp: validate sequencer command span
Date: Thu,  3 Dec 2026 11:48:24 +0800
Message-ID: <20261203034824.64649-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ab66a9fa67984252c5b1562345313e4ae724bc49.camel@nvidia.com>
References: <20260722042123.39900-1-pengpeng@iscas.ac.cn>
 <ab66a9fa67984252c5b1562345313e4ae724bc49.camel@nvidia.com>
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: rQCowAB3hJWJ5hBrO8RFAg--.18536S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYH7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z2
	80aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
	zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUAVWUtwAv7VC2z280aVAFwI0_Gr0_Cr1lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIF
	xwACI402YVCY1x02628vn2kIc2xKxwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kKe7
	AKxVWUtVW8ZwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I
	3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIx
	AIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF
	0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87
	Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7VUbrOz3UUUUU==
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/
Message-ID-Hash: KIMFDPYI2HJ2DZDWCDMKGCTGV5BBS2UV
X-Message-ID-Hash: KIMFDPYI2HJ2DZDWCDMKGCTGV5BBS2UV
X-MailFrom: pengpeng@iscas.ac.cn
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Pengpeng Hou <pengpeng@iscas.ac.cn>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/KIMFDPYI2HJ2DZDWCDMKGCTGV5BBS2UV/>
Archived-At: 
 <https://lore.freedesktop.org/20261203034824.64649-1-pengpeng@iscas.ac.cn/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Timur,

This came from source review with Codex assistance, not a field
report. My change checked the sequencer data in the handler but
assumed the payload length supplied by the RPC layer was valid.
I haven't established a firmware event that violates that contract,
so I'll withdraw this version.

Thanks,
Pengpeng

