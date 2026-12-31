Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10126606A31F
	for <nouveau@archiver.kernel.org>; Thu, 31 Dec 2026 20:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoHCLlCY
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id EBC7410F52C;
	Thu, 31 Dec 2026 20:48:47 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id D3E7440720;
	Thu, 31 Dec 2026 20:48:42 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798750122;
 b=oNldB0mxgPLI2Xm1h4IHp80vCoc/E1m03siHfg4OaCl4oQc6k5QBRItXRldwGm27igN8v
 NlGPxPGkNTylqJdD9/PIBLhMkAk6GYiuNRIdB28mAizOmGSOW54AvSwWyBJpocRbUC1zwsD
 9H6JFHWJ5/5XKZ83sD7pEJIf3d/rwtb7UAIAtrGA5w50H7fW5Y2C4dGG36Xz0Tb6jXrwdnF
 2RqwJKp3OSrmziGJzTO/RiiL5AzX1nk5eP+D6sBj8kjZqtoflAxD4cervlTD48xpVZQDOpM
 GP+VMf7jQuJZMvHPh0aiFNv8e4P9XreKXJeA71sQ4SNW0HOgTGlbKHuf4l7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798750122; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=/4p+Hc74aFEn5NW5T3psJYMU/2sHRufLlHwsWZr9X9A=;
 b=Zrd3Ghu+VqXdAH5J92/VdyKslU5KjNCGlzkQufgvaAl7mnnxXhfjRnXZArtKvnH0Tals9
 Gigib9zRh4aO3wnn0t+ZonlZ7XfUfXk4nH3GuJ9TqzFxZ9s+pk5ZbY82KhzkZ9nzu+SwVPw
 clKMoUbtLNvuUuiiFzkbOxPr9wF6wnTlcUU+qAMySMVVHWqNEDRcqVN/c6Ot8Cd7/mOmtxL
 xn0JSD0SIZShzdSY6a3cQgAxPW8by72bbebJzTr3D5X10j9h0Le0k7vGhV6MUhtK/+qtmcp
 9TyZCCPa8YuOBKPBqgSOfkYZpc8cyqwsf2bBKTQxnwhqtuaF7bvtQTcWF5UA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id C88B54067D
	for <nouveau@lists.freedesktop.org>; Thu, 31 Dec 2026 20:48:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A7F9210E862;
	Thu, 31 Dec 2026 20:48:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E917E601EB;
	Thu, 31 Dec 2026 20:48:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDC541F000CA;
	Thu, 31 Dec 2026 20:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798750113;
	bh=/4p+Hc74aFEn5NW5T3psJYMU/2sHRufLlHwsWZr9X9A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VoHCLlCYsDturiwS/EJKN59R+ycT4mMNEMaaoBVvPx09ywgKekXO+X9N0MdkvGakL
	 De9jiCVhRbdbwoSX7sT0ftHlOGeRmgPRlW014XfonrOivoXCbf9W+PcaO3lPzEOnp5
	 4bgcXJDp47j8e6RxaJZ07iV8l14wa+YC5Ee+8PMg/j8PHASbM8SPu+si9BS1XYpxqj
	 xVmEc65jkQ1gDiyf+hJ07EBBA5/owQDo42mNHJw64DebV2DNEmygk/AYF+jA9hy0YZ
	 rMRwk2c4QTV+JAvAAlJW38os5p+gCTMbGF02Yt9AAGq0rnztrDdrPoL7EWNhaUkJ0G
	 AgkVOKgm/unVg==
From: Danilo Krummrich <dakr@kernel.org>
To: Marek Vasut <marex@nabladev.com>
Subject: Re: [PATCH] Revert "nouveau: pci: quiesce GPU on shutdown"
Date: Thu, 31 Dec 2026 21:48:28 +0100
Message-ID: <20261231204828.2678085-1-dakr@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261025213027.842978-1-marex@nabladev.com>
References: <20261025213027.842978-1-marex@nabladev.com>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID-Hash: TPGRB5J5DH6U73UXLLJFHHM67U4BZA7F
X-Message-ID-Hash: TPGRB5J5DH6U73UXLLJFHHM67U4BZA7F
X-MailFrom: dakr@kernel.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: dri-devel@lists.freedesktop.org, Danilo Krummrich <dakr@kernel.org>,
 Li Chen <me@linux.beauty>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Ole Carlsen <ole.carlsen@tutamail.com>,
 Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@debian.org>,
 linux-kernel@vger.kernel.org, nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/TPGRB5J5DH6U73UXLLJFHHM67U4BZA7F/>
Archived-At: 
 <https://lore.freedesktop.org/20261231204828.2678085-1-dakr@kernel.org/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 25 Oct 2026 22:30:06 +0100, Marek Vasut wrote:
> [PATCH] Revert "nouveau: pci: quiesce GPU on shutdown"

Applied, thanks!

  Branch: drm-misc-fixes
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[1/1] Revert "nouveau: pci: quiesce GPU on shutdown"
      commit: 4d4037e1b5ea

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.
