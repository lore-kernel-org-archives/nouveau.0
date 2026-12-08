Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E85606A31D
	for <nouveau@archiver.kernel.org>; Tue,  8 Dec 2026 01:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgNIeLEh
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id CF82110F79D;
	Tue,  8 Dec 2026 01:20:33 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id C298140625;
	Tue, 08 Dec 2026 01:20:28 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796692828;
 b=VjGReBpi2zWJFYCj1wIpE8lcVgVqx9JXntGoThcozdNL9SpNL/gVyLfWwHRxklx0FZD6a
 zRpk6CzvIu+gePPO7gtb1jfAZu5b16tWBg7YWd0hFL1hYIIZpvEhlmwf9vQSwklURxBIn61
 hHZkcscjBRKIL0+4Od9bx8VeEJu9jYcaEa0fROXqL/jp/v0mlluRLXbj076YUsBfAQy5yKH
 Qlkp8GEGKlZxNwY7PWjxaRYxKZQjxpiirbAqt0ysHERDCfb3L3S1dben+eSCLB3FXZLxC4s
 tuU9aBJvRAvc3NXEyTBa8A8nFj0yprF4p2t+2d0oM2q6joyGtV5nyEtGbK0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796692828; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=yqjfGz7nRZo3505wvqdj1q+/YClXCksyHVlXn2mmBJQ=;
 b=eFBSBTzTbmjuSULjid6E5VzKhu8Yvg+Dq6lDVNaH+HPFFebwGgRa+NDu8n2yr+Pr1adkx
 T/p/M8Mwza2VqNT3g3q3z89zfYH2K6A0uzlglBsPoeoAmsPN798TnUaMLViI40EFVHFnCv8
 RXXSQElJiHq5Dju5j0B+OvJQXvcUUi9D9KLJNVD+wcKx7cwlKNoKEChaN8PRAsU3Z40wM82
 eLD3im3ocV/IYSRgZCmOeFt1pXObK5cWo60RvGmcwWfz1oiH9NcD4ZJxqykR8cO1rzm8c1Q
 m9Xh02f3BB358JT8TGn1c8R2iCPIkZzGMFurNzIfEHMAcJGjBH7smjbJdDhg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 1882D40152
	for <nouveau@lists.freedesktop.org>; Tue, 08 Dec 2026 01:20:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0FB9910EB11;
	Tue,  8 Dec 2026 01:20:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A880A406DD;
	Tue,  8 Dec 2026 01:20:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13EB11F00936;
	Tue,  8 Dec 2026 01:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692820;
	bh=yqjfGz7nRZo3505wvqdj1q+/YClXCksyHVlXn2mmBJQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YgNIeLEhxGUZx6mq+4J2ylOu15DngPlnMirvuVGU1LHtOPCo0kY5YKNh2KkAKH9Ri
	 MIJTU8Fw43i1cVqZwxrJuTeDFHNsmMFBZ9oxKw9rqZk+8RG2PWsujxGuwZhH+ASRP8
	 Ba75VdV7PC8k7Yj2HUSOl+3xicQysvQ9FgURii6k9Z1FtguG78SBtXaTjVyqLWfbz6
	 oWynD6rscRFvB4voXvKHdiOfwU3UOA5+8KIXqAPcAUdGi15Z+NymxVJvtfhec97+dq
	 V8nNRo/R6AcDf+1KYx9x4RnQDdw00wzNdVtpIrA8rbAKtPyzKmAgi3yaRavM2vhPq6
	 fBidfbOuISvZA==
From: Danilo Krummrich <dakr@kernel.org>
To: Dave Airlie <airlied@redhat.com>
Subject: Re: (subset) [PATCH v5 0/3] nova/nouveau: add configs/module options
 to control binding behaviour
Date: Tue,  8 Dec 2026 02:20:15 +0100
Message-ID: <20261208012015.581790-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
References: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 6TJKRVXVJE6DBNXOIXDA3E5GVDKZ26PY
X-Message-ID-Hash: 6TJKRVXVJE6DBNXOIXDA3E5GVDKZ26PY
X-MailFrom: dakr@kernel.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Danilo Krummrich <dakr@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, nova-gpu@lists.linux.dev
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/6TJKRVXVJE6DBNXOIXDA3E5GVDKZ26PY/>
Archived-At: 
 <https://lore.freedesktop.org/20261208012015.581790-1-dakr@kernel.org/>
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

On Mon, 07 Dec 2026 10:56:16 +1000, Dave Airlie wrote:
> [PATCH v5 0/3] nova/nouveau: add configs/module options to control binding behaviour

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[2/3] drm/nouveau: leave GSP-capable GPUs to nova-core when requested
      commit: 8a855474bcd3

      [ Clarify that overriding the default driver at boot requires setting
        both nouveau.bind_gsp and nova-core.bind_gsp. - Danilo ]

[3/3] nova-core: only bind to GPUs when explicitly requested
      commit: a4c8dd96fdb1

      [ Clarify that nova-core.bind_gsp does not override Nouveau's binding
        policy and document both parameters needed to switch drivers.
        - Danilo ]

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are queued up for the upcoming merge window for the next major
kernel release.
