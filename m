Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C9FA606A335
	for <nouveau@archiver.kernel.org>; Sat,  5 Dec 2026 21:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rpf51wvz
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 8117710EDEE;
	Sat,  5 Dec 2026 21:39:50 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 60C2F404BE;
	Sat, 05 Dec 2026 21:39:45 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796506785;
 b=h/9ZKlLBBREoqcNUMqhQ80WNkskfH5r9fmM1ZBLAH6SWy4YH7QPEAah9ZISRRrktDJmgv
 dld4YbsR48o6vrYEw8YtMiPmtYeTNflAzC0pqq4bdlxNQB5DxA3zsQkh2Gu3eUDlsA87LlQ
 f7sY+b2KlB/gZ00j4yCSK4v41fLMKlG1SIKWVeiYEMgbDp/uroqRQ0fRxOGf3Sc5OaHg5uc
 kXjAr2fr6zqmT/rWEOwYloTe6cFhv5qnyCIBPSgHNSvjI5Pc5oi/Dj/WwbNmqVDlrRwbr5z
 DMusCUVwMWA0PleEoSwKFNWX+r8LPqs2rlR5Zt5iTUCEjKkUJig4JD9xk64A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796506785; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=JNJ7LUYv/rx1BWHTw2HuRq2g/N0V+FHG+i1+cDBPjaE=;
 b=0KugDHe2ttyp0FeJYzC4S9Gp0TUJojlu3DS6qR9SjGHUWl96JotR7POMyIfdKjULbquXW
 sPgoY48vXNkIpntIt6cVQuECXBPuGKbDQTtGxP5drKgX0bQIKaZ0D2LV2prfTe5v3ru6+Pp
 z2cpHIGMdj1O+hmErVVl9BiEvrE8w7ZnszlvZTEwcVYsZzLpfw6aufiIx7ErSLriRS/5XLB
 vY4Tg97wlZNRP51/PaGB45wsWwUAmC/s7VYmhWgFaqezbN+PuJAlUzghkYGrnHZN18Jdrr7
 UYdaEennidY2zlNEqBL3cfm9YBl9QPJZYNQ0Xc5V8hksbOtFKRe63ggoa2/g==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 2678B40188
	for <nouveau@lists.freedesktop.org>; Sat, 05 Dec 2026 21:39:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0EDDA10E1A7;
	Sat,  5 Dec 2026 21:39:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B676D4187E;
	Sat,  5 Dec 2026 21:39:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2464A1F0092B;
	Sat,  5 Dec 2026 21:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796506777;
	bh=JNJ7LUYv/rx1BWHTw2HuRq2g/N0V+FHG+i1+cDBPjaE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rpf51wvzCGvQOXbK0+A/iwV/yoheP0YMuf2J/DJTGPIvu/Xb1VO05kzFEZ9D1V4H7
	 V8Y893btve7Przf1h66GUErR8JwKHebIChk8w5Nb+WPsJsvhd/lGKL5wymqrAOkkXT
	 gMt+Hx4iypD5jFxwXiGNFo+YFb3bVwBdZjCFJJaHJzdyaGxnkiBXH7yjfXFTKRj6WO
	 srmmniifvFP/kZruVBOfFzb0bP7iIBo/omARGA0IxbyWKvhoG5MgR8fUMFbOJ9b+aO
	 oJYhhd0qPPUo1qJviRyKrSuCTa70Q/qRmXzOwLJUmf3Qqwnch6ILyGQjZF1sCmxcXd
	 rSzdP+Os+DI0w==
From: Danilo Krummrich <dakr@kernel.org>
To: Beomseok Kim <dilddream31@gmail.com>
Subject: Re: [PATCH] drm/nouveau: Clear fence channel in no-signaling path
Date: Sat,  5 Dec 2026 22:39:31 +0100
Message-ID: <20261205213931.7581-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260928081450.19340-1-dilddream31@gmail.com>
References: <20260928081450.19340-1-dilddream31@gmail.com>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID-Hash: GSTK3SDBZMOBI6HTM3J4FU44WJB2UR7V
X-Message-ID-Hash: GSTK3SDBZMOBI6HTM3J4FU44WJB2UR7V
X-MailFrom: dakr@kernel.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: nouveau@lists.freedesktop.org, dakr@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, simona@ffwll.ch,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/GSTK3SDBZMOBI6HTM3J4FU44WJB2UR7V/>
Archived-At: 
 <https://lore.freedesktop.org/20261205213931.7581-1-dakr@kernel.org/>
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

On Mon, 28 Sep 2026 17:14:50 +0900, Beomseok Kim wrote:
> [PATCH] drm/nouveau: Clear fence channel in no-signaling path

Applied, thanks!

  Branch: drm-misc-fixes
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[1/1] drm/nouveau: Clear fence channel in no-signaling path
      commit: 91b0c2dc7d3b

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.
