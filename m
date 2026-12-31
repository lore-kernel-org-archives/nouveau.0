Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66547606A685
	for <nouveau@archiver.kernel.org>; Thu, 31 Dec 2026 18:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=TzckgRbn
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5105710E6AB;
	Thu, 31 Dec 2026 18:14:19 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 20EB94073A;
	Thu, 31 Dec 2026 18:14:14 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798740853;
 b=ia9Rg/RV35pgpf8Ga67ULlAZS2zYJeinILAmq4M0BAxVQNXwvMDSa8ta4T3+wx/l47sdH
 5qpKiw3Cj9ioPaVVxh3onnacoXZGRn2zP7b/01wXqTlymyga/lFU+0liZQw5nd5rIk39Xku
 j6ozjxHnqT3N+fhfk1EqOMFDjQbv6CKei9yR/SSJ4PNw/Ic51/ovSudMTB3R0r5bHkv/4tW
 tr8WHoFdMDY+B8DIpIFKsbdbWZ6Jcu6HtFCfuLF0YYp4c9m54kRtw1mqenBx03WhhqTXbnF
 llJ8bAAyzgR0xY+ZAsQQ0+AIUz+QygetU5mdd6Rm9pY1ruewgGo7/xRl3Zww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798740853; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=qT1NmHXEK9VET2m49Op9WsChOdb6ZN876vlDMSi0hYc=;
 b=xK64J/AL6sfBinbp+tsfmUkKbBa0xATVjdfyTUhbvc35CA1YIjLRW8hv/6KoZdHAZ5TJt
 zTa+49vhTn7U0aSPLVF1uohwzJO4EyXdwVQczPYqRolIpXgBPbelqsvE/BrSFOtIP4CyF18
 D5ZZXU1rAwpWM4JhxJIC7jlT0N/RNHu53ltrqw6a1OX9xuIWDjuFMz4bTbw3AxYUdwAfnGr
 DF/GABoc+x16nqXCnPg/fq872aoPhQFqULn5Mun/qgoebVeK7/DTpFCqu5N882pC3PTriM3
 Dp+wYrH91pZjMDuzBWkfR9mHYUSFuRorBrph+868HK+pZHwWdiVWY/H1eoTw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=thelittleman.net;
 arc=none;
 dmarc=pass header.from=thelittleman.net policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=thelittleman.net; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=thelittleman.net
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 0B8964067D
	for <nouveau@lists.freedesktop.org>; Thu, 31 Dec 2026 18:14:12 +0000 (UTC)
Received: from mail.thelittleman.net (mail.thelittleman.net [91.99.148.243])
	by gabe.freedesktop.org (Postfix) with ESMTPS id CB25110E533;
	Thu, 31 Dec 2026 18:14:06 +0000 (UTC)
Received: from mail.thelittleman.net (localhost [127.0.0.1])
	by mail.thelittleman.net (Postfix) with ESMTPSA id 47D395F541;
	Thu, 31 Dec 2026 18:05:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thelittleman.net;
	s=20140415-thelittleman; t=1798740311;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qT1NmHXEK9VET2m49Op9WsChOdb6ZN876vlDMSi0hYc=;
	b=TzckgRbnhd8pGsx1kolEg71gYUnRp7IZGMKIhWHr7bbqyiOyyNPImhBnqWPVyN/q3koZ43
	ryPeyKjQtT/p/SI3w7D7TBlTv/L/oIixcumeiwf83P1C9H/3HkQzquuo53L56pU1iI2ImS
	NyLDfC0AZxnb4TwLaVGil/9bd3KZi6Y=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 12:05:11 -0600
From: "David R. Hedges" <linuxdev844@thelittleman.net>
To: sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 5/6] drm/nouveau: don't drop HPD events while the HPD
 worker is pending
In-Reply-To: <sashiko-outbox-292057@kernel.org>
References: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
 <20261229-nouveau-dp-fixes-v2-5-bd8c7074ad9e@thelittleman.net>
 <sashiko-outbox-292057@kernel.org>
Message-ID: <c8caacc0871bc7680aab20d213a2279d@thelittleman.net>
X-Sender: linuxdev844@thelittleman.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
Message-ID-Hash: HIO7UKAJTVSJTRUE5WXRRRVX5KLXFSDM
X-Message-ID-Hash: HIO7UKAJTVSJTRUE5WXRRRVX5KLXFSDM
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/HIO7UKAJTVSJTRUE5WXRRRVX5KLXFSDM/>
Archived-At: 
 <https://lore.freedesktop.org/c8caacc0871bc7680aab20d213a2279d@thelittleman.net/>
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

On 2026-12-29 08:31 +0000, sashiko-bot@kernel.org wrote:

> Can an IRQ_HPD arriving behind a pending plug or unplug event now drop
> hotplug detection at this commit?

Yes. At this commit, a plug followed by an IRQ_HPD leaves both bits
pending and the worker takes the link check shortcut, where before the
IRQ_HPD was dropped and the plug detected. Patch 6 doesn't depend on
this one, as nouveau_dp_irq() already reports a sink count change as
IRQ plus PLUG, so I'll swap the two in v3.

> Can an IRQ_HPD after resume now cancel the full connector reprobe
> requested by nouveau_display_hpd_resume()?

Yes, and part of it is older than this patch. The connector events
are allowed again in nouveau_display_init(), before
drm_atomic_helper_resume() trains the links, so an IRQ_HPD raised
during the resume modeset already turned the reprobe into a link
check. This patch extends that to anything that arrives before the
worker runs.

I'm adding a patch in v3, ahead of this one, in which
nouveau_display_hpd_resume() sets a flag that the worker takes along
with drm->hpd_pending. On that run, the worker runs connector
detection for every connector, after the link check, if an IRQ_HPD is
pending. I didn't use the plug or unplug bits for this: the
follow-up series [1] restarts an active DP link on those, which would
add a restart to every resume.

[1] 
https://lore.kernel.org/r/20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net
