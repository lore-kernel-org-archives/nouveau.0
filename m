Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A547606A31F
	for <nouveau@archiver.kernel.org>; Thu, 31 Dec 2026 19:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZihOHVM
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 32C6910E820;
	Thu, 31 Dec 2026 19:46:18 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 1531540720;
	Thu, 31 Dec 2026 19:46:13 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798746372;
 b=lt2DYrG2PSplc6xRC1geTBuNMbOBCUrRHlMemjrE/8UD/vbXKrq0F1QdtsI+0u/0TI86Z
 IPg4O9WkFPdJGIfWZ9725/M99iOQIdHBq/9ajEtPNfDdQje9G95mKBp88DALSGfsy4ta+tR
 a1qqqPC5b/Nv9G75TFz+936yN9Lj/CG6n+NYXhIBXXzH51V9Vzddu/WUlugGcIBq1MY0AmJ
 olaeS4eUTZSBgVrlrGVsha8CTO1m8bwyQdYRybN0hKBBAvtEgkIGZ6v58IOcbQHJ3l1bxIL
 m4UpEDGgGrHGVMgzn0jnJh1k+jU+0a1gvXwvcHV0cJ7qnDQIMi8Es3lamJWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798746372; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=BRQCurC5SxO6DAiR7IIM5oPURcm3eZ6q1nLl+S4vBWY=;
 b=1CfnfZrQ6jCpz/4Ey0HXwGjPF7MtxfgYpI7pIvW3i7MmqQx0/qLyp+uLAEf/TEykRo4hr
 OiO+3lt/Uk3ZDZ9HycBMWFg5doMIRDAq9FQFQfP4J+fnAowZ7YDuE/qz22LORPAgpVZ7m4G
 rX6QTRAAj11n5gK7Tw289/7N9zU8NJuHMRC+lZzNrYh+e7jVhAZAxYTUlYCEZ9wyWdESPuw
 3nWZf6nqrYPRA1XRGqDrxXXG6Ns0JFcf9f72eJInNABvo85u59fyFYvcx0i/Oeftn0BdzWC
 u3fFYbMHUe2lsOX4aPUzhgGPr0E3E77vP0sL+tWuZ4MoaAg0iaEiMkHPcfhw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail header.d=kernel.org;
 arc=none;
 dmarc=fail header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=fail header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=fail (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 53DAE4067D
	for <nouveau@lists.freedesktop.org>; Thu, 31 Dec 2026 19:46:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 42C3110E6B7;
	Thu, 31 Dec 2026 19:46:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3044442F60;
	Thu, 31 Dec 2026 19:46:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E1511F000C4;
	Thu, 31 Dec 2026 19:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746365;
	bh=BRQCurC5SxO6DAiR7IIM5oPURcm3eZ6q1nLl+S4vBWY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VZihOHVMPJGtwjc40iKT9A3mnxWW1Ib9rp/X9i4f60JWGw+aHOnbFVgnZRt1gn1Av
	 m4x8BRZ07h5hxf9eu3RYbd2L1rNhqQ6rjJ9O6WuiI/FtnmPTLCkHY30Ljr/jrHlDK6
	 ZP8wUQuIgwkhZNbwQ8a073D3PAn+QkpBJGg3l8dPLc+G4eFdGJ63jRee85LomcpPh8
	 2JrS2sQE2dBToKu/Nk/zrHoavxGnB0boGzK77HjZ8PgL2qwr+pOIgFlnOgX7UJ+fEU
	 6zwNPtkW977C5wp0XxLy7ptmaWzFCy7qPFeqMYJusYSmNpxjXR6dvBgbsLFdba+5zB
	 yfDpuOPpfk3Qg==
From: Danilo Krummrich <dakr@kernel.org>
To: liupeng <liupeng01@kylinos.cn>
Subject: Re: (subset) [PATCH v4 1/2] drm/nouveau: Fix memory leak in debugfs
 init error path
Date: Thu, 31 Dec 2026 20:45:59 +0100
Message-ID: <20261231194559.2616530-1-dakr@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261010022006.28263-1-liupeng01@kylinos.cn>
References: <20261010022006.28263-1-liupeng01@kylinos.cn>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID-Hash: HKYFN4XG7PBUDFU5WXR46KKH5RFAPUHV
X-Message-ID-Hash: HKYFN4XG7PBUDFU5WXR46KKH5RFAPUHV
X-MailFrom: dakr@kernel.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: dakr@kernel.org, maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 simona@ffwll.ch, linux@roeck-us.net, nouveau@karolherbst.de,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org,
 stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/HKYFN4XG7PBUDFU5WXR46KKH5RFAPUHV/>
Archived-At: 
 <https://lore.freedesktop.org/20261231194559.2616530-1-dakr@kernel.org/>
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

On Sat, 10 Oct 2026 10:20:05 +0800, liupeng wrote:
> [PATCH v4 1/2] drm/nouveau: Fix memory leak in debugfs init error path

Applied, thanks!

  Branch: drm-misc-next
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[1/2] drm/nouveau: Fix NULL dereference on pstate access
      commit: 73e21dbb0e09

      [ Reword the subject and commit message. - Danilo ]

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for the upcoming merge window for the next major kernel
release.
