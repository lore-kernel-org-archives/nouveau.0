Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D793606A31F
	for <nouveau@archiver.kernel.org>; Sat,  5 Dec 2026 19:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEKy5k8V
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3FAFC10EDB2;
	Sat,  5 Dec 2026 19:13:45 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 27727404BD;
	Sat, 05 Dec 2026 19:13:40 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796498019;
 b=bJwg+Gl/kCK+k3I1/N/437zMMivrl2QvphIJE/CpZrebgstSst8pAPSD0Ju3KaziUwz7b
 BbuPyCoCAowhv/U3TZGD3O2CrczW4WNZ//RCYuLIL5WpFWayK8XJFIggZuu2+nycuKy9xmb
 cYy2TUNqtL5390VpF06IW1LZRfL7vo2SqHX/3LNmBJ5vZBaeZDpg23VljdMn9yarMyupj2s
 EYWkWckb8pro9tMqhRsh8C5uanIV67TQDdj0X7cJifDB0jZTDWoPZTg5xLqz8EwqWr2e3oR
 axEPRXntG6OFFpdGw/V9E7Kb0jgWMXzZpGdWCW2m31CVy9eMfFv1SxtX6DMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796498019; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=TahFpoHQQ8/2JgO7m4i8dnMuwf2g5ZQ1CIjnMb98zYc=;
 b=lCgJgtzkouZoBa7DkzVAoQOhVlzatF+rkmLIffguK7gX06vO4eajq2kH/tBa9wiwgASSP
 dr9Qt8mgrJzk67BMdxQILJTuLZ4C/7YGToIW3g0uQznY5FTLFIdk9amYZRC89094k4VNeva
 8cmGOiHrwAvzjSV/zKzPTG+zo/qtAvexq/W7XeAiSMQABPzjEgqRGbMpYo/z9LGQUNynmd0
 RgUbdgeP/C7KjAq7w1Jcv4/mx/9fEkDgxUYrNTgnMLGntFCFVjnNkL8W4qEkGpDaNroJNPH
 /2vnCN2dbqRqmSZL5z3hvf6G9YIFa71AM+FHsbHoOLFpTUTb0GZvk1bs6btA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id C4BEA40188
	for <nouveau@lists.freedesktop.org>; Sat, 05 Dec 2026 19:13:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B126B10E14A;
	Sat,  5 Dec 2026 19:13:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7817F4478C;
	Sat,  5 Dec 2026 19:13:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C956D1F0092B;
	Sat,  5 Dec 2026 19:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796498012;
	bh=TahFpoHQQ8/2JgO7m4i8dnMuwf2g5ZQ1CIjnMb98zYc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EEKy5k8VpAQ3i8BlT6c8PnwNMn3t45Sliq4OPJy8yH/L4t5yZl6uxUcCPmZTd793f
	 irifzKFML7r/a6NhcuvH2WMG6NmTibR5+Pn1/7s/6ZkFlS6Y8ABx1clsXZ5jaXy26i
	 KS4VNG9pngMB4PS9lPgwGHWAwRrj3VvZwwQa+drLp4JrJpQpKJ49reGnJdTTCmRPzw
	 52RIf+WKsYSfafGaOMCbCLT95fYIzylp2vnslxext6nhQmHLM5ntjr4U7V4hEH/HYR
	 ULq3s2BeX7MzaRIDC5g8WBdgnER3Y+46RGqpvjMFYnaN8A2vwTUunacCSHATD1fnli
	 pwPfrS0LXd0MA==
From: Danilo Krummrich <dakr@kernel.org>
To: Risto Pajula <or.pajula@gmail.com>
Subject: Re: (subset) [PATCH 0/2] drm/nouveau: fix GK107 VDPAU regressions
Date: Sat,  5 Dec 2026 20:13:25 +0100
Message-ID: <20261205191325.8062-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260913201225.5975-1-or.pajula@gmail.com>
References: <20260913201225.5975-1-or.pajula@gmail.com>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID-Hash: CRZ4S4RADVLKBRXBFNFMAVXT7AQD26VD
X-Message-ID-Hash: CRZ4S4RADVLKBRXBFNFMAVXT7AQD26VD
X-MailFrom: dakr@kernel.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Danilo Krummrich <dakr@kernel.org>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/CRZ4S4RADVLKBRXBFNFMAVXT7AQD26VD/>
Archived-At: 
 <https://lore.freedesktop.org/20261205191325.8062-1-dakr@kernel.org/>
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

On Sun, 13 Sep 2026 23:12:23 +0300, Risto Pajula wrote:
> [PATCH 0/2] drm/nouveau: fix GK107 VDPAU regressions

Applied, thanks!

  Branch: drm-misc-fixes
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[2/2] drm/nouveau/fifo: use global nonstall event on legacy FIFO
      commit: 45eaf328e2e7

      [ Fix code indentation. - Danilo ]

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.
