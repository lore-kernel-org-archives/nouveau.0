Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9BF606A31F
	for <nouveau@archiver.kernel.org>; Fri,  1 Jan 2027 16:00:50 +0000 (UTC)
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A46E010E8AD;
	Fri,  1 Jan 2027 16:00:45 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 9F2EB40753;
	Fri, 01 Jan 2027 16:00:40 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798819240;
 b=nmtZ6fBcPM/2w29Dn3cJ2UmPLZgHKZPwkSn8VTNP3UhFYGf3iObU2xNdEgZJ0tTMQjPrV
 PN3gdB93gZ65QeFaTHEycz4Gc/P6FJ7DMp3yGYGNMgGBfXdiHPd29rI87hr9CzzWZdXXI0c
 F6onB5rzE9KaoLBNlLLGBnlLtFyMdlD4FSK8Cxpx8rgj9qsB/ryfkZTMYXK/isxojGy69fG
 LqSbwe1lQil/7w2RQumxlsDKrNojmpeUl2UHW4mpT6DV6tMRSqJwbwuXly2wXOMjyj/+IsX
 QXYK1FE0sjSQYzRqlETpcuvAI3xWJpDNlkFu5wlv16EW3Z2fzUtxVaYjz//g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798819240; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=c6KPPsdu/51+tD6vzd8HwiiGJPEaBt4rtw+7G9k7/ZU=;
 b=v9X35uqqsR5jThm27kU9PD1RfIEaB9uFMZWtVyM5B5jSldcWbVvCqSNegdFW801zq/uvN
 LzZoyLFqGh9C3Npzy9F0cPaNG+hqJGj41005qDHr1m+vR5DWohhAqs4RS/ZiNouUllmeEX0
 OfkBBsK1rQoUcSQqRyHijPSZHPW1MC0HeoWCqShpEjMrN/jH14YR9Emtrld9tVEejpJNZTw
 DXmQ055F1BDqncUxnFAbQsBEpuJjljY17VPyP57F4vmbzRc3Fjk0Y2KAh/4Rl3GfALscYni
 whvgDAot6q5L8PX7ft8jYFYKJ6CROZZ+e5Wxtqxse+U3nPwK1Q4bgm1SeeAQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=benjamin.gaillard.name;
 arc=none;
 dmarc=pass header.from=benjamin.gaillard.name policy.dmarc=reject
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=benjamin.gaillard.name;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=benjamin.gaillard.name
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 7749040401
	for <nouveau@lists.freedesktop.org>; Mon, 28 Dec 2026 13:34:45 +0000 (UTC)
X-Greylist: delayed 493 seconds by postgrey-1.36 at gabe;
 Mon, 28 Dec 2026 13:34:40 UTC
Received: from avoton.xop.fr (avoton.xop.fr [51.159.23.171])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 40C0610E564;
	Mon, 28 Dec 2026 13:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=benjamin.gaillard.name; s=2017-08-15; t=1798464385;
	bh=ERC6kTZVzZ/j0nJmNJ9A3l+K04twguECw+p0Kxd7rGs=;
	h=From:To:Cc:Subject:Date:From;
	b=R352r4XJG+ZtBpKNGMKoMXsrLKveTNkMjvxb5F/quK+YWkB1LOQlqILu7WHTZlqZp
	 hYCFVpCOwIevNwrHQi3jdR2yPIipdIKDSOSB1zfl3IwuhJDfoKtrZUZENF3TvpZDTa
	 BwIV2VHptoftsCeLyuLd94wTNDg4p/empA9xx4bDq7Su01yMadh8Hpvkzcn0mY0MjX
	 NUpG3kBOxhwJbV/cJoCjOMeuh1ovd867bAW2gGPpn3gp2eHkdqDXLhvWgCjuqaDmJg
	 VX49pSVk+ALy6VhchS9wxcN7xkLNNR2KYwDKAtXHVaZP/aCZ7gwKBJ1Jv6ToD7Ar+4
	 mNWxHMJdJfNFA==
Received: by avoton.xop.fr (Postfix) id DA4F28D847;
	Mon, 28 Dec 2026 14:26:25 +0100 (CET)
From: Benjamin Gaillard <git@benjamin.gaillard.name>
To: lyude.paul@maintainer.cc,
	dakr@kernel.org
Subject: [PATCH v2 0/2] drm/nouveau: fix dual-mode DisplayPort connectors
 losing the output
Date: Mon, 28 Dec 2026 14:25:40 +0100
Message-ID: <20261228132542.13871-1-git@benjamin.gaillard.name>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 1.4.6 at avoton
X-Virus-Status: Clean
X-MailFrom: git@benjamin.gaillard.name
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: NXRK5WZCQT5CF4CXVQDEDZLNDLSXNRWI
X-Message-ID-Hash: NXRK5WZCQT5CF4CXVQDEDZLNDLSXNRWI
X-Mailman-Approved-At: Fri, 01 Jan 2027 16:00:38 +0000
CC: dparravicini@gmail.com, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org,
 Benjamin Gaillard <git@benjamin.gaillard.name>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/NXRK5WZCQT5CF4CXVQDEDZLNDLSXNRWI/>
Archived-At: 
 <https://lore.freedesktop.org/20261228132542.13871-1-git@benjamin.gaillard.name/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a respin of Daniele's series [1], which fixes external DisplayPort
outputs that disappeared after 6.1 on NVAC (GeForce 9400M), and possibly on
other GPUs where the VBIOS lists the TMDS output of a dual-mode connector
before the DP one. v1 had its whitespace mangled and didn't apply.
Daniele agreed to me sending this v2.

Patch 1 restores the connector itself (broken since 6.5), and patch 2 the
detection of native DisplayPort sinks (broken since 6.7).

Tested on a MacBook5,1 (NVAC), with a 1920x1080 display connected through a
passive HDMI adapter, on Debian's 6.12.122+deb13-amd64 kernel with nouveau
rebuilt with both patches:
- The display is detected when connected at boot
- The display is detected when plugged in while running, after booting with
  nothing connected
- The native 1920x1080 mode works

Not tested:
- Native DisplayPort sinks with this version. Daniele tested v1 with one, on
  the same GPU and Linux 7.2.5. The adapter only exercises the fallback to
  the TMDS output in patch 2.
- Running a current mainline kernel. The patches apply to it unchanged, and
  were build-tested on 7.3.8.
- GSP-RM GPUs, DMS-59 connectors, MST.

An LLM (Claude) was used to compare the logs of working and broken kernels,
to find the cause in the source and the commits to blame, to rework the
code from v1, and to write the commit messages and this cover letter. I
reviewed the result and tested it on the hardware above.

Changes in v2:
- Fix the whitespace, and send one patch per mail
- Patch 1: rework the lookup, no functional change intended on DP connectors
- Patch 2: probe the DP output only once, and drop the list of connector
  types, as looking for a DP output is enough
- Add Fixes and Cc: stable tags

[1] https://lore.freedesktop.org/CA+eWHqcvKvBoW=piGbbRLOMQi99Hsd_Qo3Ge+BGAMQ1ucOg03w@mail.gmail.com/

Daniele Parravicini (2):
  drm/nouveau/nvkm: pick an AUX-capable output for DP IRQ events
  drm/nouveau: probe the DP output first on DisplayPort connectors

 drivers/gpu/drm/nouveau/nouveau_connector.c   | 22 ++++++++++++------
 .../gpu/drm/nouveau/nvkm/engine/disp/uconn.c  | 23 +++++++++++++++----
 2 files changed, 34 insertions(+), 11 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.47.3

