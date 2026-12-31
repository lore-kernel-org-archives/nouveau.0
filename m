Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8933B606A31F
	for <nouveau@archiver.kernel.org>; Thu, 31 Dec 2026 19:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=V6gUKAvT
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 72C1D10F1B5;
	Thu, 31 Dec 2026 19:17:00 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 521F94073A;
	Thu, 31 Dec 2026 19:16:55 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798744615;
 b=nSln81L1pYRG0JuEM15LLzrtG8qZbunQ+2NRy+yESwVQ3C25YGKP05mIvzP6m8gapqJAP
 TSYlCM4ncDLGVCNVvVktCZcT3rDIiYXupiS0szLt8ECwav49TqOCMDBAYAjS4G9C9zURbtD
 la7+Hdzjxjbm1mwFPowZSGfrLOD+MdYd4/X5c8NI0T7Yd4o5f2MrDDMsnNW1dgid7IEwLVR
 Hf6iHgjpTLC7CyclWBr83Aeiu8X+OkdxZaBfheYUyP6WNh475VkSJDB5mX4T+d2d71AaQx0
 eKF8DCpuWc+ueYZrda/T3aalQ+pFIj/d6+x1lKcrKYoeYp3UJrOD1nHijAOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798744615; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=Kc/yRkoWrGfFM85I7csMmoPothWh/lgAVvQGDig60/k=;
 b=dmy9S/jBq+cqfTDjPBgw39dBeSG+N1M62cg259OsgYx011MxUhU9mHrJJoUuuWcbLi2wZ
 bgmHWEdmPCtKfjKhxi71KWtKceH55un7JCJzsd+o3n0vAxNg15oU4wvv2RKc1FO842WyiIu
 CkZx7fiPrvZYRGqOeE1Wxi8P6zpT3fhgQLDwl0u30UIKyWnTomvUk1EALAGDEPGjHub68WJ
 GDcg59mvqRlJK7HU1qhMMFp1SC0mJ1dD37V4zM4UAfT3xcRUxx2vXq9bN3H4DqBg5lLUgM/
 GW7FDIXSp8Tmv0KGhQo+n+6iJ/Pjj6TLjzfzBjzF6Wr2wPNcO+6W49d4+6UA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=thelittleman.net;
 arc=none;
 dmarc=pass header.from=thelittleman.net policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=thelittleman.net; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=thelittleman.net
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 2C5D14067D
	for <nouveau@lists.freedesktop.org>; Thu, 31 Dec 2026 19:16:52 +0000 (UTC)
Received: from mail.thelittleman.net (mail.thelittleman.net [91.99.148.243])
	by gabe.freedesktop.org (Postfix) with ESMTPS id EB7F110E69E;
	Thu, 31 Dec 2026 19:16:46 +0000 (UTC)
Received: from mail.thelittleman.net (localhost [127.0.0.1])
	by mail.thelittleman.net (Postfix) with ESMTPSA id 858815F484;
	Thu, 31 Dec 2026 19:16:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thelittleman.net;
	s=20140415-thelittleman; t=1798744605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Kc/yRkoWrGfFM85I7csMmoPothWh/lgAVvQGDig60/k=;
	b=V6gUKAvTW5NJ+Aaq6Nz8t/r5abUEjorQpYLv9tNWO4vt//EhkYh6c9dtyJE1I++E/v57Jf
	h9ax6amCbEmgeJhdWqQ6zIxV6BxV5QdEG4GpkI1JdJxloCj0am95/X3YWaWZtprcuyOpb/
	jQaHptXgKsoEjbImlvvgX7MhkuIEPTc=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 13:16:45 -0600
From: "David R. Hedges" <linuxdev844@thelittleman.net>
To: sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 4/6] drm/nouveau/dp: restart lost links with a modeset
 on GSP-RM
In-Reply-To: <sashiko-outbox-292080@kernel.org>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
 <20261229-nouveau-dp-relink-v2-4-7dd29fe01bb8@thelittleman.net>
 <sashiko-outbox-292080@kernel.org>
Message-ID: <ca011f61ae4b4edb52f10d0aef47b6cb@thelittleman.net>
X-Sender: linuxdev844@thelittleman.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
Message-ID-Hash: 4BZTE3EMXWZSFMY6MEYMVTVOQGPB453U
X-Message-ID-Hash: 4BZTE3EMXWZSFMY6MEYMVTVOQGPB453U
X-MailFrom: linuxdev844@thelittleman.net
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/4BZTE3EMXWZSFMY6MEYMVTVOQGPB453U/>
Archived-At: 
 <https://lore.freedesktop.org/ca011f61ae4b4edb52f10d0aef47b6cb@thelittleman.net/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-29 08:47 +0000, sashiko-bot@kernel.org wrote:

> Does this recovery path silently drop DisplayPort MST link loss on 
> GSP-RM?

Yes. On GSP-RM a lost MST link is left as it was before this series,
when the link check didn't run at all: the root connector probes as
disconnected in MST mode, and the CRTCs are on the MST connectors.
Restarting it would take a single commit resetting every CRTC on
the topology, as you say. Without GSP-RM, MST links get the in-place
retrain back. I have no MST hub to test with, so v3 only says this
in the commit message.
