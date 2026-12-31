Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4351B606A68A
	for <nouveau@archiver.kernel.org>; Thu, 31 Dec 2026 03:31:24 +0000 (UTC)
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id CEB9D10E874;
	Thu, 31 Dec 2026 03:31:21 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 9393E40707;
	Thu, 31 Dec 2026 03:31:21 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798687881;
 b=urlopAbZu7zYPN91zYwPTy5DBJbDenG6jbcrouyGjYDtFdZQSpt2nr+r33EVfFoCHPJvP
 mnbmVX8V55JZtQuPLjWinEgZcPPvqmYwa6BoPEVzBtGdCDdgR5eum5z98awL2xgZx56iPmn
 m+1QOvUjU0UQCKCQWXxMSqEUqPxKYfYSm3CPjIdK6srPJGBo+yTHUt/pRt3Ko02CsdClTGi
 9bczkd76BGnEPpY4w/D7T0zhiRY1l8GjjoRvys+ii8w6DMzURjkXoI/GSseHKQyIhj69BGN
 ZgZm4sBZKtzCzWk9117Ar50WU+hhbefKZ1FYozMNwZMQvhMACCOGVPCumQDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798687881; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=rkiQc/z9MYllmmG7LkSfSGvzH3h/nk6xiP/ZZH0DsaI=;
 b=hlEERNNXyL/lTiBRWBPhY3Uc5ZTvCl7rn5a/jrFU28moaqOKmPcLYw6R/x3hyNQ8vJHgV
 jrGoSoL126cGv9p/cQ+SW8HKKBEHxFpNW978HPBzTkdoUnKqgtlso7g3aIP3IEo/2XJCfD+
 TIwsjD7BVfonQZ1Dnw4Ohfr91Z1iG4jBvVbKKU0VCrK9Kk9Deo1OaXEOZOhZmn5ZFh6YpBy
 QwxdNzaKASnvCvoBh3aJbIu9b9pVjjMiruve6rwx5iSMCwrvWqgHmFCK/u25vu9FPL/ufSR
 d10thD2G4jUyUsQUa4HzQ+C7xZzWKImtFKNoFMxbOiMDxXq2grza0aZPDf3Q==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail;
 arc=none;
 dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=fail;
 arc=none (Message is not ARC signed); dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 989544038B
	for <nouveau@lists.freedesktop.org>; Thu, 31 Dec 2026 03:31:18 +0000 (UTC)
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by gabe.freedesktop.org (Postfix) with ESMTPS id CE71E10E0D2;
	Thu, 31 Dec 2026 03:31:17 +0000 (UTC)
X-UUID: a0b77a9204ca11f29a56ed5b684f684d-20261231
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:f056e0a0-8387-4ce4-bfc7-dee9889d7d0d,IP:0,U
	RL:0,TC:0,Content:-5,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:2c61657e752bc29aa88dec9faa9809ff,BulkI
	D:nil,BulkQuantity:0,SF:81|82|83|102|136|865|898,TC:nil,Content:0|15|50|99
	,EDM:5|-100,IP:nil,URL:99|1,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,
	OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a0b77a9204ca11f29a56ed5b684f684d-20261231
X-User: liupeng01@kylinos.cn
Received: from t14 [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <liupeng01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 222198913; Thu, 31 Dec 2026 11:31:12 +0800
From: liupeng <liupeng01@kylinos.cn>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: Re: [PATCH v4 0/2] drm/nouveau: Fix memory leaks in debugfs and hwmon
 init error paths
Date: Thu, 31 Dec 2026 11:30:52 +0800
Message-ID: <20261231033052.20929-1-liupeng01@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261009115151.13877-1-liupeng01@kylinos.cn>
References: <20261009115151.13877-1-liupeng01@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 2OKT4JGEG76MCWFLXJ6NIB43UC2LM5VI
X-Message-ID-Hash: 2OKT4JGEG76MCWFLXJ6NIB43UC2LM5VI
X-MailFrom: liupeng01@kylinos.cn
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Guenter Roeck <linux@roeck-us.net>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org, liupeng <liupeng01@kylinos.cn>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/2OKT4JGEG76MCWFLXJ6NIB43UC2LM5VI/>
Archived-At: 
 <https://lore.freedesktop.org/20261231033052.20929-1-liupeng01@kylinos.cn/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lyude, Danilo,

Gentle ping on this series. Both patches carry Lyude's Reviewed-by from
October, but they don't seem to have made it into drm-misc yet. Is there
anything else you need from me to get them queued, or did this fall
through the cracks?

No changes since v4; the patches are unchanged.

Link: https://lore.kernel.org/all/20261009115151.13877-1-liupeng01@kylinos.cn/

Thanks,
liupeng
