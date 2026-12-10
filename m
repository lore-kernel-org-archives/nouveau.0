Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DAB606A32E
	for <nouveau@archiver.kernel.org>; Thu, 10 Dec 2026 20:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhRO/Kwx
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 91ED8112E94;
	Thu, 10 Dec 2026 20:13:19 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 7CCA74059D;
	Thu, 10 Dec 2026 20:13:14 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796933594;
 b=eD7RUqaeUcMV+GU/tfO7S7IvOIg28g4y049rEDPOvM6nFusIlDkzyIi4j0xnd6EyPtsLP
 8PfpmNiQa79fHlvbyUqDnTJWOhYJcu8dbO38mFuFRBKayT9NMBwsivIr2DebZenepYc6A4C
 oB2igGF0fixj9vClrk3+Qb/sovjvhsVsiGadRbeLjiB9S+ZS52E4DYzqQlVzIZQKGyk+V43
 1G1sO7opZ1cvUIqbs+MfXAnpXkOy9ybV3h5nR48Uh1tkpSxEvKWto5cVPu37vGE29YDwia1
 zrxT4ltIYCW5OfGN7PDiT5yBTv/sBXNniYLzUaSACmAayYW1v4vhZNhak2aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796933594; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=X4HBGU1z1F4c1gsWh/rDBXGwkn805OBS9XgGTPYH7QY=;
 b=nsyTUau7Wmd7ZjBEafVvSQ3VyLU4UcDcmqnpElclY2ytp9OmQiXSZ8/WY5Fk6nGYyVwTi
 c5W5XvN7zFVkFjHPN9HGAYaaniPU3Oe5t94NSo63WIHoTDsMYuQVvuiIvVj0bDgzv52oy36
 iNUn/lctfyJAw0SFPwwDOgLN+JOuRYDWyM9OCF70FWoPKCsMm8Znj/6bvqhPqi7+0+WMvWT
 0N8qYnVafqX8Gi5FhFcBGn39BHz/uIppxn8jxNcYAZ5jrXFdaHwpr8cUmrrop2CNHhpe+a2
 Jh90bACtk1mZMIjfrUIRhFMO8lH02Fb7uZ+wyTrBYkx8JqNo+0DV+fIxYEdg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id CD04040141
	for <nouveau@lists.freedesktop.org>; Thu, 10 Dec 2026 20:13:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B525E10E305;
	Thu, 10 Dec 2026 20:13:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6D56940918;
	Thu, 10 Dec 2026 20:13:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 254FE1F0092B;
	Thu, 10 Dec 2026 20:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933586;
	bh=X4HBGU1z1F4c1gsWh/rDBXGwkn805OBS9XgGTPYH7QY=;
	h=Date:From:Subject:Cc:To:References:In-Reply-To;
	b=BhRO/KwxNI/DFLZw8c9no7IhC85HhLiChTV4ExtNGQPDv7Y0abFPAtwXBehtVi91B
	 FpqPDyb4yX7Gk2rP7fte1CGa6hqklhnw4AkM+ZsPE39Tx2R8JarCr+nvLv60Z6A7je
	 u87H4FZkgqNvu9dnDvRKk5EKYptLdNj/Ng3RZjaimiw9ifW/G/VCAZbWAQ2TDyniU8
	 CUfugDOrZOXzO5BJz9ibJetD+RCuccHN8ImOJZdrYFSjuVLuSQZVzyeb6LyPE7Eajj
	 gtaLGNvFe54pBeyrAxU2coC5PyWfTQjjDTI4Gzv73NFD3rQ1OYf/Xy9cozc8fpLEtX
	 6D9HLRWUyEHPg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 21:13:00 +0100
Message-Id: <DNHBSITVX8NU.1KZXSFNL3X0DL@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v3 0/7] drm: add a generic dev_type sysfs attribute
To: "Mario Limonciello" <mario.limonciello@amd.com>
References: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
 <DNHBBXKBY6C3.3OQOKT6ETFN9O@kernel.org>
 <b5bf2eee-c4d4-4694-ae8b-3585e582eb1f@amd.com>
 <DNHBO7NG0AQW.YCMDRWO8BZXZ@kernel.org>
 <b51007a4-2003-4fc3-99b2-f17f4a051433@amd.com>
In-Reply-To: <b51007a4-2003-4fc3-99b2-f17f4a051433@amd.com>
Message-ID-Hash: P3NAUWWHZEWMDOM6SOUC3VH5UQDXUSFR
X-Message-ID-Hash: P3NAUWWHZEWMDOM6SOUC3VH5UQDXUSFR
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/P3NAUWWHZEWMDOM6SOUC3VH5UQDXUSFR/>
Archived-At: 
 <https://lore.freedesktop.org/DNHBSITVX8NU.1KZXSFNL3X0DL@kernel.org/>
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

On Thu Dec 10, 2026 at 9:09 PM CET, Mario Limonciello wrote:
>
>
> On 12/10/26 14:07, Danilo Krummrich wrote:
>> On Thu Dec 10, 2026 at 9:00 PM CET, Mario Limonciello wrote:
>>>
>>>
>>> On 12/10/26 13:51, Danilo Krummrich wrote:
>>>> On Thu Dec 10, 2026 at 8:35 PM CET, Mario Limonciello wrote:
>>>>> Userspace has no generic way to tell whether a DRM device is a
>>>>> discrete or an integrated one.  This series adds a dev_type file on
>>>>> the card, render and accel nodes that reads "integrated" or "discrete=
",
>>>>> and has amdgpu, i915, xe, radeon, nouveau and amdxdna report it.
>>>>
>>>> The series leaves the Rust DRM core code and drivers behind, do you mi=
nd adding
>>>> it? It should be an argument of drm::Registration::new().
>>>>
>>>> Thanks,
>>>> Danilo
>>>
>>> I don't mind putting in the DRM core rust changes, but I'm going to nee=
d
>>> some help.
>>=20
>> Of course, thanks!
>>=20
>>> I checked with an LLM and it thinks
>>> * all 'nova' supported GPUs are discrete
>>> * all 'tyr' GPUs integrated
>>>
>>> Is that true?  If so I'll add those in the next spin.  If it's not true=
,
>>> how do you tell?
>>=20
>> Yes, for now this is both correct; we can also just land this series as-=
is and
>> do it subsequently, i.e. no need to defer this series.
>>=20
>> Thanks,
>> Danilo
>
> Well it's no big deal to send out a v4 with 3 more patches.

Sure, up to you. :) But you may not want to keep carrying them in case you =
have
to respin for the Rust changes.

> As long as those are accurate right now, I'll wait a little for more=20
> feedback on other patches and send something out tomorrow or Monday.

Sounds good, thanks!
