Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13100606A332
	for <nouveau@archiver.kernel.org>; Sat,  5 Dec 2026 22:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lorof88Z
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id F17E110EDF2;
	Sat,  5 Dec 2026 22:00:11 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id C7558404B9;
	Sat, 05 Dec 2026 22:00:06 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796508006;
 b=Po8Lin8pe3klUtKikPRh9gyqEde+DAtp1LRHbzM1LsY0/T+VP2MgTN4m9Lhww+stRG1ew
 MY88mnStAERVN9JJySp3c16VKRrt7XsAIccizdTab6S9eFmFFekixsn/zLt+Bz+Sm23hMHu
 nqrNO+uSDvX85B4GH8Ibsvt4j5REX9hDSusAnvlzlShnPp1QL4GEw7lwHYoBDL92q/mFG0I
 /KpUS+g7AD36xAgq2AxokMiQ6bTNlT2CIX8+SZ/xvMZPL+TNzIfqcdvpGQyQUQjYw4fFFxd
 +/bNkf4UCwV+kWXDbhP/IExMCBnsVGYI5rtlGNMy0V9ygJ/0fmN3WbBvaBZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796508006; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=uCx/kUneJSQeUjQx+Yn64O5s+N3I6MjuOPDEf1z9t4g=;
 b=rGawQ/xMXSV8Py3hgn5B/7cAFqJKA7XikuiubrnfRbKiW/UYdEr6jh2HbuEvDMolCb4BC
 WbVE9Dw0+mp3oS7vpGYjRV1EwD8gqCV4BTV2ml8Mro3oaiML2b41OfBwX+9VAncifUxhZC2
 4cuOyGeOtB5+R65NkHWbC7uRSMwCemcEQLyyIMmpachtaWzl8xlBsav6Eikj9oCOvnQdFrB
 LThfhguK8uYXoKOfkBQKq9scVkrY3MIY+HuJfxK1EhsbX9atBdnQTpn1sl5n/UHMFDnRBuQ
 EJcwHI6DbdoNiFVG2ftm65GHVUoQMmj+IYal6QGXhbcco7e6AKmqmPMQavMg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id E531640188
	for <nouveau@lists.freedesktop.org>; Sat, 05 Dec 2026 22:00:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id CE51110E1DF;
	Sat,  5 Dec 2026 21:59:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8667E437FF;
	Sat,  5 Dec 2026 21:59:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F9DA1F0092B;
	Sat,  5 Dec 2026 21:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507998;
	bh=uCx/kUneJSQeUjQx+Yn64O5s+N3I6MjuOPDEf1z9t4g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lorof88ZK7TmcPBBcH2ACu1uDlb02S+O5xg+LiN3EpfnspLhnAZ8+PJxTPHihh/EU
	 097ElM2Caxwus+5Smqvi11UAvyUY4l2tY+9eupDSUvu9qUxH6YBgLIp24Xr2PuVEhN
	 7fLy4pdpxtWAjaXsNUuXYkEuEl9PobHI/SKdMA+vHadNQVDk/0vyr5ksw0K/x4Mu6c
	 pIl8hc3WXSXdVmN+vZAcyOsUKDHjQvBTWlmxYVaC435OmEL6it0sc4SPQG/P0aHbjk
	 HUkcf76P2cWKmgLiAtUu9x7mkaWQjNe56xC2srxaNQ3UyXexnndI0e1A6eqLX4qfH+
	 2HRUp4Vl2tGsQ==
From: Danilo Krummrich <dakr@kernel.org>
To: Armin Wolf <W_Armin@gmx.de>
Subject: Re: [PATCH] drm/nouveau: Fix Kconfig issue with CONFIG_ACPI_WMI
Date: Sat,  5 Dec 2026 22:59:54 +0100
Message-ID: <20261205215954.23582-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107001330.403365-1-W_Armin@gmx.de>
References: <20261107001330.403365-1-W_Armin@gmx.de>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID-Hash: ZJTGWXEV453JQDSUFKS25BIAXE5R5PPW
X-Message-ID-Hash: ZJTGWXEV453JQDSUFKS25BIAXE5R5PPW
X-MailFrom: dakr@kernel.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: dakr@kernel.org, maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/ZJTGWXEV453JQDSUFKS25BIAXE5R5PPW/>
Archived-At: 
 <https://lore.freedesktop.org/20261205215954.23582-1-dakr@kernel.org/>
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

On Sat,  7 Nov 2026 01:13:05 +0100, Armin Wolf wrote:
> [PATCH] drm/nouveau: Fix Kconfig issue with CONFIG_ACPI_WMI

Applied, thanks!

  Branch: drm-misc-fixes
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[1/1] drm/nouveau: Fix Kconfig issue with CONFIG_ACPI_WMI
      commit: f3c74d724c1f

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.
