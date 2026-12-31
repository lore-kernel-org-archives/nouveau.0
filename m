Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC61606A31F
	for <nouveau@archiver.kernel.org>; Thu, 31 Dec 2026 19:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=K0LFlbMQ
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B52F810EF3A;
	Thu, 31 Dec 2026 19:18:36 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id AE8684073A;
	Thu, 31 Dec 2026 19:18:31 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798744711;
 b=GcNTTDoWPr29/Zyuk2pHtVosbOT5y/F4yw5QtWrptLSbtn+uVIBb0JqKxSGajBf21pTTO
 yOlZ++liAxL1/5fvJ0RZYhw1TKK1rbjQTPr8/vl7H2jCMNEBpy7eLkRtKzsH27YheXOSjnU
 9Jc53R0ohBwJ9uc1RZzP8INC8V+h7ELpqI2P1jQ1cp+AzGCma7B9PrrnT6T4EYaC9KdnmAT
 btxLhSjl5amUH/JWYW5Xt7qktXLGcjpf7Z/nxxinGKIBwFEUHiNU1GAA0YQGVWH1tROFrRZ
 QBIGussyAPh4ue4+u76L+91deiZ6vZvWyQVhC2oNvLhEuibXGuKlAWZItRKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798744711; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=tQE8Lth+klFQ60B94Kx6nZy+im3Q2kcsZ3t1SQO3kwA=;
 b=yNyeQtvoOV6S67qiS0USS8vPo0qJWkO5ObE2kIx38GB8QWNtkU/ZQ3AJXeXEf1XDWOvim
 I1dPnMdnUwxXwCOLSTu6uQOcpCP9htNghlF9XmUHQOdFihLg7Jo2D5JPeL+57HSouoa98Wa
 n//o9zJqOkElyoolnaNJWDRRiGKNiUCbtlZgtIkH6aVAaF4L+ZT+kh7r9dGs/PIoeE7hhEI
 eCvHiW014xVl5cZUyhSsCIuqDsoTJjtgRHOwd27a54hWxBm7sKo100Axlo//a5ZYM0K6Wn5
 OxYNo0NWgoJRoByhjFnR/2l4muqqvxF+EOpg+WUA27KppFIIoZkd6ZrcHTXA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=thelittleman.net;
 arc=none;
 dmarc=pass header.from=thelittleman.net policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=thelittleman.net; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=thelittleman.net
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id ADEBF4067D
	for <nouveau@lists.freedesktop.org>; Thu, 31 Dec 2026 19:18:28 +0000 (UTC)
Received: from mail.thelittleman.net (mail.thelittleman.net [91.99.148.243])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 8268F10E5F1;
	Thu, 31 Dec 2026 19:18:23 +0000 (UTC)
Received: from mail.thelittleman.net (localhost [127.0.0.1])
	by mail.thelittleman.net (Postfix) with ESMTPSA id B940C5F484;
	Thu, 31 Dec 2026 19:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thelittleman.net;
	s=20140415-thelittleman; t=1798744701;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tQE8Lth+klFQ60B94Kx6nZy+im3Q2kcsZ3t1SQO3kwA=;
	b=K0LFlbMQRN6mYhK3p1qS/oqLMN//fBWg/mWipA+pBbOLmX5VVW86RbEmUT9KaBHqTtUrIY
	eqnGDTxTj2uJNVwTjdrpWk1a506OXDcBdXezOTL7IsC/xUDeABr21QY/mV4VaZ0JS5BmAk
	rsqQ6d+0SxbSvZ+0hD5LOilNN4bzE2Q=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 13:18:21 -0600
From: "David R. Hedges" <linuxdev844@thelittleman.net>
To: sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 5/6] drm/nouveau/kms: cache the DP encoder after it has
 been attached
In-Reply-To: <sashiko-outbox-292083@kernel.org>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
 <20261229-nouveau-dp-relink-v2-5-7dd29fe01bb8@thelittleman.net>
 <sashiko-outbox-292083@kernel.org>
Message-ID: <7c8203cafafdcb0b21f4fe8399f89bc9@thelittleman.net>
X-Sender: linuxdev844@thelittleman.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
Message-ID-Hash: ERR7DSYYA7TCF4U5WYI4OZYPJPCIWTMY
X-Message-ID-Hash: ERR7DSYYA7TCF4U5WYI4OZYPJPCIWTMY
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/ERR7DSYYA7TCF4U5WYI4OZYPJPCIWTMY/>
Archived-At: 
 <https://lore.freedesktop.org/7c8203cafafdcb0b21f4fe8399f89bc9@thelittleman.net/>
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

On 2026-12-29 08:51 +0000, sashiko-bot@kernel.org wrote:

> Can setting nv_connector->dp_encoder before the error returns in
> nv50_sor_create() expose a partially initialized encoder?

Both failures leave a half set-up encoder attached to the connector,
where find_encoder() and the detected encoder reach it whatever
dp_encoder says, and the mstm one is older than this series. Still,
in v3 I'm setting dp_encoder at the end of the DP block, after
those checks.

> Can a lost DP MST link on GSP-RM ever be restarted once dp_encoder is 
> set?

As in your review of patch 4: no, it's left as it was, and v3 says so
in patch 4's commit message.
