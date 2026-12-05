Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4CA3606A31F
	for <nouveau@archiver.kernel.org>; Sat,  5 Dec 2026 23:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvMYx9Ic
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9105710E35B;
	Sat,  5 Dec 2026 23:01:07 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 5F587404BB;
	Sat, 05 Dec 2026 23:01:02 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796511662;
 b=frK1WhQUcYprl5e7bQekCEDQ8V716+ZO3WcE1+IgUMwIfsUJGCX1T5wfRRCBy14tneCiY
 wcdd+nooLE7EDvQonz62hNLNlC7XSX3/dMdmzGMhf1WBz79NLznwXFChmALNlw3DxbXYtU9
 2mhKyp7CaqefTPtoAuiKIDKFiaWZxQxY3ErsHmTCSm/Yz+fL2PqfGPja1tCOr0blmIatR2Q
 dgZa95Bkw+lL71j5LSvHsM7Qy3FDt6Jk17+NjljYubrniwa/qUYXwFLcna9JmbQ1G+EAxch
 nUsuM9an99hhCxn8R28dE/9KbT3L+Puy/kXixyLS23DV+4JpHZ0KjlUSZfOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796511662; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=V73Wd8AgxAhIU13up9c7Xmfq3i75X824IPMtdlWxenU=;
 b=PVaOHF+D5JPd2ATj3k5LXJ8OZHyqLvgZm6cliy+Yb3F+xdPrYVplnJBkax8Eh3kvznKxG
 DLypwg3d3yztz5pC7iGja/vcGesznsOKpNesnxMymEkrHURVjF6fb08/5iXQWOUkeBhJqKD
 BgzPzKMt+ABQXFqRxGg+WLwKdRpR+e0IEhwFr/bjVFaW5tw6ZsIOGzqdMks6WbAVyGa8TpD
 cG1aJdfIKALoyAOQtjo1lR+/GE+wiHpwAoe511zCUuTQF949EipCBZZafkZFYf/k3fjehL1
 2HVRsymMp2i9AsTBshtJz9oxaJVfPDwLeikxYFqGxez4d9NfLCVENm/5292g==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 1A86B40188
	for <nouveau@lists.freedesktop.org>; Sat, 05 Dec 2026 23:01:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id EAB6510E144;
	Sat,  5 Dec 2026 23:00:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EF1B86025A;
	Sat,  5 Dec 2026 23:00:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 201021F00A07;
	Sat,  5 Dec 2026 23:00:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796511653;
	bh=V73Wd8AgxAhIU13up9c7Xmfq3i75X824IPMtdlWxenU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OvMYx9Icd8sFW77IANzwHBbX5wMfEQ+yxzQ8WqUEJknsItqDlePQvUIQ8LnMker4B
	 6Uh2PidM7Ah1zMOlafBaA/tz0fJiL5gkrgkF9PZtjUBX6ociWfetL9xJ4cPwFvnmI1
	 o+lf2CHkFobY4OgO+7678HxmrXbOEvQR2kL9GfLidum/JNRwwjOYpYmsCK53eZcBnO
	 kIX3mhdP9LRvETJZq240t2v5PTlPH3+XwyDbG7xwqX0yvfjIVCm0gIbG6Z5HRZb0ax
	 XAtrkk5Ef1IhJqMs4Fbat2tmXRoVwtMpY5mnCUD0REg7C2mLJT23AI9KNdZSYedG8c
	 iiepIyTPBC0Jw==
From: Danilo Krummrich <dakr@kernel.org>
To: =?UTF-8?q?Lud=C4=9Bk=20Habarta?= <habarta.ludek@gmail.com>
Subject: Re: [PATCH] drm/nouveau: fix 64-bit divisor truncation in DP SST
 calculation
Date: Sun,  6 Dec 2026 00:00:49 +0100
Message-ID: <20261205230049.46732-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127234126.4539-1-habarta.ludek@gmail.com>
References: <20261127234126.4539-1-habarta.ludek@gmail.com>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID-Hash: WSZ7LSKXEDR6FLCTQ6CXVWDF7BYHCHHE
X-Message-ID-Hash: WSZ7LSKXEDR6FLCTQ6CXVWDF7BYHCHHE
X-MailFrom: dakr@kernel.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: dakr@kernel.org, airlied@redhat.com, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/WSZ7LSKXEDR6FLCTQ6CXVWDF7BYHCHHE/>
Archived-At: 
 <https://lore.freedesktop.org/20261205230049.46732-1-dakr@kernel.org/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 00:41:26 +0100, Luděk Habarta wrote:
> [PATCH] drm/nouveau: fix 64-bit divisor truncation in DP SST calculation

Applied, thanks!

  Branch: drm-misc-fixes
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[1/1] drm/nouveau: fix 64-bit divisor truncation in DP SST calculation
      commit: 55a36ac33a2c

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.
