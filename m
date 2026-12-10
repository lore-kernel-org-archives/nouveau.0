Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7EC606A331
	for <nouveau@archiver.kernel.org>; Thu, 10 Dec 2026 19:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ef0xhUvK
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 46F1B112E45;
	Thu, 10 Dec 2026 19:51:40 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 303D04059B;
	Thu, 10 Dec 2026 19:51:35 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796932294;
 b=0S9nlqXbB/M7GGUwaK3bfzxL04bJSx9596/7S1TABRN3Na6UNR8JD8V71CKjz7yS1SbjW
 N4PaJVa4gg+oXiuAnmQ9I/oPUZ8b8HRr9LTUEdya53d4BPiUI3jKSenpgufUFOseOOxwtxv
 QWyqCVfPrwydwGo1oEoN4PIywfvZ7Ft3lmSMOWamrQNXuQzEz9erMchuwwId9orilxQ6B73
 QrJHnWdCppYOmB1J6wcMzUyU1pCMhlPw4UKlXI0RQdLJolB1mFfoY1xDgYrUfbuOfY9PVq8
 /YQi5zO/rTayN0kSc5KTsWSeP3hH4u4813gSeq7ip7kiq2+McdLufeBAbyvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796932294; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=LLUs5U6cNA0yp1iWOQC6sg+yKNSNXimBenN+L7hbs7o=;
 b=D2KUrefI4QDLykFCXVrJ9OFuI++b93mD0CePFZjj2WjPKQcQBSXelJuJdoteDiU+s3FDJ
 Ub+ZVBVTO178xTrJyVbGuWKzTKCSxzJdWW2DMbKmQr6ZwQkdo8ZV1k+TMNjZ7mtREOHIms7
 dH7tO0tFJ6Nd8wti46bgLDbAjnU3Do+eSz0TIiJjpKEfX/Dg+aNVUBPrkn72eqFr+ZIiAop
 Cp35BAAy39pf7Hd9MsjfpHa1OAQvN7Z2P0Tmzf4I0M+1FD/tsq9ifpVDjeBocQnVAhR49PC
 B2Si9RcTQt+yNkbH7vqkNrF73fgCfCPOCfI/Yoc63sjVP0kof2ONIh+VGpSA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 4110940141
	for <nouveau@lists.freedesktop.org>; Thu, 10 Dec 2026 19:51:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 1DD6E112E19;
	Thu, 10 Dec 2026 19:51:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7090360F8B;
	Thu, 10 Dec 2026 19:51:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA80C1F0092B;
	Thu, 10 Dec 2026 19:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932286;
	bh=LLUs5U6cNA0yp1iWOQC6sg+yKNSNXimBenN+L7hbs7o=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=ef0xhUvKpHk6jaqs4XP0CxpxZoSjTgHCrVjPRs2JGcZ02/OH0NO4l7gc+ZqeLPlpb
	 uCUivX/vLaLpv4RT5ihAiuDfYMkjy35KsqWjM3BlOpy5drqy7ZLRp7ID78dVoUm4Ft
	 vLhQF46UgPoGbBLGA3mvjaJkNhMLTAkRBS3n9GXd0tnVKn+E5R3H0sp2VsRgFEhpWW
	 LjfraLJ7p+wLtphGeodp69sm80toQLXdV7aa3uX+/VJ4Qe5YtT3vZa2k+HI8sDOvKI
	 2U5ZF3JqaL4GjRWy0f0z6K/ISitoEI7RDXBplVcbRLrfFOP0HtMNQ4ZAfkg0aH4Cni
	 S5imCll/f1TMg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 20:51:20 +0100
Message-Id: <DNHBBXKBY6C3.3OQOKT6ETFN9O@kernel.org>
Subject: Re: [PATCH v3 0/7] drm: add a generic dev_type sysfs attribute
To: "Mario Limonciello" <mario.limonciello@amd.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
In-Reply-To: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
Message-ID-Hash: P5PYYXKPKGMFPZVDWZO3JC7TSGLAJZVV
X-Message-ID-Hash: P5PYYXKPKGMFPZVDWZO3JC7TSGLAJZVV
X-MailFrom: dakr@kernel.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>,
 Matthew Brost <matthew.brost@intel.com>,
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Min Ma <mamin506@gmail.com>, Lizhi Hou <lizhi.hou@amd.com>,
 Oded Gabbay <ogabbay@kernel.org>, amd-gfx@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/P5PYYXKPKGMFPZVDWZO3JC7TSGLAJZVV/>
Archived-At: 
 <https://lore.freedesktop.org/DNHBBXKBY6C3.3OQOKT6ETFN9O@kernel.org/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 8:35 PM CET, Mario Limonciello wrote:
> Userspace has no generic way to tell whether a DRM device is a
> discrete or an integrated one.  This series adds a dev_type file on
> the card, render and accel nodes that reads "integrated" or "discrete",
> and has amdgpu, i915, xe, radeon, nouveau and amdxdna report it.

The series leaves the Rust DRM core code and drivers behind, do you mind ad=
ding
it? It should be an argument of drm::Registration::new().

Thanks,
Danilo
