Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C4B606A683
	for <nouveau@archiver.kernel.org>; Thu, 31 Dec 2026 18:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=xrATJKzx
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D543410E625;
	Thu, 31 Dec 2026 18:09:19 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id B0C8C4073A;
	Thu, 31 Dec 2026 18:09:14 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798740554;
 b=W7mEkfX7ETBBbJ/OZmQNDKBWGH1sNOJcZBB7LB+hwS8epAP9T659A1oo/j0JSH5pIQlEO
 +XjZ+UhceY/tbC1lUa075Q8E9Ien5cOmHiKh15Il1RbERErI5/z/sfSygB5ZrNo+yDyycpi
 7sMdLX3NT8KcHgzXvo6EZD5lr0mvQzTiBLvz1W39b+CaHU/E1CCrGv7yiAwZVF3d0fuFHYp
 HRrH3rM7dIxG5HPxuhsaKsxjHE7SasSLMuIhg+HCl2e/2fm4PIGZ20UGj1zST9DtLF+7OnC
 m1XGt2uH61OiCPAYJu3hlN8DiVWY1vZM7bEqJJoQo0vlXATQA4E2uX9bxjEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798740554; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=QqLWNmFlMJ6MNDD5IUOYvGAoSUqLOHxudD9uvavj1GQ=;
 b=xHXaxpknfRhbftsMt432mJhNnyrAyrb6xq+aJDXVbJxLaVPZxmyLQAi8CIJ0WGd7+VaeO
 B7iobTIarqL43cMOaHyHxB4BWERCP+izKsuLvs31a9j7vrhDedb80Y8hr63N+4qkCprWuHO
 JpLULD8iyWqYaOUXsRbtCsiieT7ZA4zn+3NYIf8AenuFVVEgbySqy+9uq0Jqscf9Ot7h9Vc
 vR9reZkrG3Mg/0XfJ9lyvJQUpX8eLowokY1o2m/8OSDZR04M9nCjgayGLH7c4Xol/5HKRhF
 Ly7tOYX9uOT6q3x6Dkmd3UeoFUtu2voDEyaYu0FZnas8CwzwjJ8YOjvZDoMw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=thelittleman.net;
 arc=none;
 dmarc=pass header.from=thelittleman.net policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=thelittleman.net; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=thelittleman.net
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 0F9764067D
	for <nouveau@lists.freedesktop.org>; Thu, 31 Dec 2026 18:09:12 +0000 (UTC)
X-Greylist: delayed 438 seconds by postgrey-1.36 at gabe;
 Thu, 31 Dec 2026 18:09:06 UTC
Received: from mail.thelittleman.net (mail.thelittleman.net [91.99.148.243])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D174210E412;
	Thu, 31 Dec 2026 18:09:06 +0000 (UTC)
Received: from mail.thelittleman.net (localhost [127.0.0.1])
	by mail.thelittleman.net (Postfix) with ESMTPSA id 1BD9F5F484;
	Thu, 31 Dec 2026 18:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thelittleman.net;
	s=20140415-thelittleman; t=1798740106;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QqLWNmFlMJ6MNDD5IUOYvGAoSUqLOHxudD9uvavj1GQ=;
	b=xrATJKzxCW+qAO0EzIEzrXDxpE0NqDmUWhX8/IwqleIbtilB1emOmdg42mmMn05um208aZ
	muteVgCaWruh6t31I547YVjCcnZk2Fl9vb1b5v1NLsxKC0wjCPAUP0xN4r1zibDzFOlu/c
	n25yeW/So3QdKgLzy2cRYNT74B9/NhI=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 12:01:45 -0600
From: "David R. Hedges" <linuxdev844@thelittleman.net>
To: sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 1/6] drm/nouveau/gsp: fail control calls whose reply
 went missing
In-Reply-To: <sashiko-outbox-292056@kernel.org>
References: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
 <20261229-nouveau-dp-fixes-v2-1-bd8c7074ad9e@thelittleman.net>
 <sashiko-outbox-292056@kernel.org>
Message-ID: <de17937660084ce854eb8616e752985e@thelittleman.net>
X-Sender: linuxdev844@thelittleman.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
Message-ID-Hash: FDCVWUEHDDNELWN27VOLVW3Y5YHWWES2
X-Message-ID-Hash: FDCVWUEHDDNELWN27VOLVW3Y5YHWWES2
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/FDCVWUEHDDNELWN27VOLVW3Y5YHWWES2/>
Archived-At: 
 <https://lore.freedesktop.org/de17937660084ce854eb8616e752985e@thelittleman.net/>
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
> Should the Fixes tag cite 50f290053d79 ("drm/nouveau: support handling 
> the
> return of large GSP message") instead?

Sure. At 4ae3a20102b2, r535_gsp_msgq_recv() couldn't return NULL, so a
control call that asked for a reply got either one or an error.

> Should this be fixed in r535_gsp_msgq_recv() instead of special-casing 
> NULL
> here?

Yeah, that seems better. r535_gsp_msg_recv() is its only caller and
passes an ERR_PTR up, so returning ERR_PTR(-EIO) for the oversized
message also covers the static info queries, which would dereference
the NULL at probe, and the control calls and allocations that would
report success. v3 will do that instead of the check in
r535_gsp_rpc_rm_ctrl_push(), with Fixes: 50f290053d79.
