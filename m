Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82C7606A31F
	for <nouveau@archiver.kernel.org>; Sat,  5 Dec 2026 22:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NdhUSYy5
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B407E10E31F;
	Sat,  5 Dec 2026 22:16:41 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 8DE43404B9;
	Sat, 05 Dec 2026 22:16:36 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796508996;
 b=qKhxyJzditP0yGqhniODl7/BVAgqLl14kmw7j7qFwQzcCXyz2QE/Iw/KdFt9rka/yd1vx
 /Egmc+vwg32HZAlNsraKr8qT4iVdUDcMVp6kNMIipJzWN5KmZFOwpC88lJxCSbDu5cYjaOM
 yFBUhQlBlyN66Jg6jmUER+YdWwwGBIoN8m0rNSuO9s/+b6O2f9TGeyoIxPa8OhnW5d6XNPh
 ppMeYbhQ3h6SSjZWkK+hZkNbo/iZu/4qu/uobUVoW5iD6hEzSECWOAO98Ec9+d2GUCSqr0C
 VVFp3l3V3GR4ap2FZAwMDJERenLL/EiTEpWXMKS8zhxk38dY/1dh1gZSuKyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796508996; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=Zk8+lo6OBqeQAkLnRrQ6Bi+FuLPixApf4/q2h1MCQQc=;
 b=JW5jjdfnEFiUxO1c82Tj6gVfincyJrr1znv3kFKzhuguGIYHuWLFHGkUxJaG+Yj1hMn78
 drQlja07bX3rSFiLtDDGpLcoFWCKTPEoCzBcHW06ACvYkdOyxR94o7fQH4Bg+c8OBN7tLV6
 fsZdMb10M+zqAskYAlzscLUZhkfInKvHFKEh9ilBC32S+sdRl+Dn1vJR+1sPGXsyO/RtiuL
 YJOiGLtRwadfwHcKxMOMWE8NDjH1UL2mCIefX4Uy5XYeyM6WxCCHUVT964jd/YJwTO3mkQb
 lDb5R+to2ULX4jX136Aa7lo+IAP1vp6RcDS9nhhJx6WpUEn3Xq7S1pL/Hozg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 9FA4540188
	for <nouveau@lists.freedesktop.org>; Sat, 05 Dec 2026 22:16:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 878C110E043;
	Sat,  5 Dec 2026 22:16:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 550BA446AF;
	Sat,  5 Dec 2026 22:16:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23AE31F0092B;
	Sat,  5 Dec 2026 22:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508988;
	bh=Zk8+lo6OBqeQAkLnRrQ6Bi+FuLPixApf4/q2h1MCQQc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NdhUSYy578jgs51DwyiV/wuEzaxHn4siFjKoxp+TOJlm1aev0ct/E6Jzb1C2Pc9G/
	 W3A4gwWIIJ3VwwqXtNbgs0GDxVkn7gplhCXBGr5HEKndGvVC2TTma3cdB78V+b6e3G
	 dqCYV1mbk8oxD1sal/jkGIjQTtZsUkL0b68zfosuM6682lZdFRMuAmvo6YSsTZoo9x
	 w9bKyq8XA0g6VgEoBgOKiWuzG7wZBdps3jaCSFfpE4DMVA+5x1KDkbMyhAtJ+ZkiG1
	 8XUFxD9m+f5NKql0LCf3XkFllAk+Nkrcm8uddkcHy2bKQuTg6aF4V6jHTPTdz4kvij
	 ERPx12sVeEEIQ==
From: Danilo Krummrich <dakr@kernel.org>
To: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
Subject: Re: (subset) [PATCH 0/2] drm/nouveau: fix crash when DP link training
 fails
Date: Sat,  5 Dec 2026 23:16:20 +0100
Message-ID: <20261205221620.35564-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123101659.600247-1-frederic.mahe@cirad.fr>
References: <20261123101659.600247-1-frederic.mahe@cirad.fr>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID-Hash: AIBF3ND7434SS7T36NH6RJQ2SCDIL2UE
X-Message-ID-Hash: AIBF3ND7434SS7T36NH6RJQ2SCDIL2UE
X-MailFrom: dakr@kernel.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Danilo Krummrich <dakr@kernel.org>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/AIBF3ND7434SS7T36NH6RJQ2SCDIL2UE/>
Archived-At: 
 <https://lore.freedesktop.org/20261205221620.35564-1-dakr@kernel.org/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 11:16:57 +0100, Frédéric Mahé wrote:
> [PATCH 0/2] drm/nouveau: fix crash when DP link training fails

Applied, thanks!

  Branch: drm-misc-fixes
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[1/2] drm/nouveau/disp/nv50-: don't divide by zero when the DP link is not trained
      commit: 449c2357bad7

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.
