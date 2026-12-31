Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BE8606A683
	for <nouveau@archiver.kernel.org>; Thu, 31 Dec 2026 18:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=oue4LQxN
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D0A4310F4EE;
	Thu, 31 Dec 2026 18:28:38 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id B73614073A;
	Thu, 31 Dec 2026 18:28:33 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798741713;
 b=zgodwYVqKSj0NoTBnbrTIJKRfQ9YFKkZT1h1e7TR6G8p8KZsTOt08BwdVEbVGe4pLxU3p
 VV2rJwsh87HDWbsmyICoCxfHYHOgWndRPaXznlgp/p2ClMxtJTmTSWLGygx2EZSi/nKW0b0
 NDzyIhLlKn3fR7QyqKfLMObqmgNl1iLK5qEyYn+qAKy2A4mSgu36QXgAF6kn5bKeys/EqU2
 EZAZeXOZJQeW0gnnZjQHyBaBfwk3OwhNaG8+JdC8LVGPhmOAPwJYDs1cS7RUa28Q98LH9Qv
 VSqSefzeBPKmST+/SBHlSP0QMgc6jigfD1/qfWLUrthks/Ux7uBt3LlDfLxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798741713; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=4fZdBv1XTvyD5wkrzhGRhjT+b7fcytDicR33Z/i4rIA=;
 b=W51hhMJN2xKpRfj5/edkGCXKc+laM5wPTjCL/ziHZ4lpBdP+mLsaTA1mk5opbgaer/xqx
 TS4GCMBuun0Tr5AWRD7wGkRrkSTSLY6JZMNqXpbSyGIaqgrGtKnprfi/pq0YUj1hK7pD0+H
 HdiHbD1CWkLFfUPgpTj0xSJ5JVHN9uVhyMvDEnDiyRZMNhMhaBqGDVr0nP1ZoPVg4l4Yc7d
 WEvCBuEXMRRcUDA7//YlPf8MOxSwivP7YPDH+sgMGwaqHTBUFMybTrWR9jR126z9LYfV29y
 7pz/DY60DUam5u3944pda673/okCBY5DLJuoMiv2N+eAV3fGxkvzzjJOtLEA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=thelittleman.net;
 arc=none;
 dmarc=pass header.from=thelittleman.net policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=thelittleman.net; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=thelittleman.net
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 876DC4067D
	for <nouveau@lists.freedesktop.org>; Thu, 31 Dec 2026 18:28:30 +0000 (UTC)
Received: from mail.thelittleman.net (mail.thelittleman.net [91.99.148.243])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5041E10E663;
	Thu, 31 Dec 2026 18:28:25 +0000 (UTC)
Received: from mail.thelittleman.net (localhost [127.0.0.1])
	by mail.thelittleman.net (Postfix) with ESMTPSA id B07085F484;
	Thu, 31 Dec 2026 18:28:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thelittleman.net;
	s=20140415-thelittleman; t=1798741703;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4fZdBv1XTvyD5wkrzhGRhjT+b7fcytDicR33Z/i4rIA=;
	b=oue4LQxN4wsxEbRTdu7MJVO0Gy9m6VjMN5xE57NE+KkwbMDVsNdDovY3hmHZYAJhZGldHv
	aaR3vPPrCrGJ38k2UZTubCnJRFNSYDd7d0CVwPgkbv+PGYsNutUu0p5i1Q3Beb7E4cXk8t
	eJ6fQIjr3F9Cq4iCa/9Duid15QhjAL0=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 12:28:23 -0600
From: "David R. Hedges" <linuxdev844@thelittleman.net>
To: sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 2/6] drm/nouveau/kms/nv50-: reject DP modesets the link
 can't carry
In-Reply-To: <sashiko-outbox-292085@kernel.org>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
 <20261229-nouveau-dp-relink-v2-2-7dd29fe01bb8@thelittleman.net>
 <sashiko-outbox-292085@kernel.org>
Message-ID: <02d7a70da3d3924d7afda4afd295d6f2@thelittleman.net>
X-Sender: linuxdev844@thelittleman.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
Message-ID-Hash: HVTN36K7OQVG7LT6Q7YQU4744X35MPHK
X-Message-ID-Hash: HVTN36K7OQVG7LT6Q7YQU4744X35MPHK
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/HVTN36K7OQVG7LT6Q7YQU4744X35MPHK/>
Archived-At: 
 <https://lore.freedesktop.org/02d7a70da3d3924d7afda4afd295d6f2@thelittleman.net/>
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

On 2026-12-29 08:52 +0000, sashiko-bot@kernel.org wrote:

> Can mode->clock * asyh->or.bpc * 3 overflow 32-bit int and bypass this
> check?

It looks like it can -- for a mode clock above about 70 GHz -- but that
isn't new: the loop this patch changes did the same multiplication,
and nouveau_dp_train(), nv50_sor_dp_watermark_sst() and the head
code have the same 32-bit arithmetic. nouveau has no encoder or CRTC
mode_valid that would bound the clock of a mode userspace supplies,
which seems the better thing to fix, in a patch of its own rather
than in this series.

> Can this reject plain DPMS commits on PIOR DP outputs?

Yes. nv50_outp_atomic_check_view() compares the adjusted mode, whose
clock nv50_pior_atomic_check() doubled, with the mode, and so flags a
mode change on every commit through a PIOR. In v3, I'll set it to decide
whether the commit is a modeset before nv50_outp_atomic_check_view()
runs. That every DPMS on through a PIOR ends up as a full modeset
is older, and I'm leaving it alone.
