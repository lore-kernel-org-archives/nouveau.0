Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290F3606A33D
	for <nouveau@archiver.kernel.org>; Mon, 21 Dec 2026 16:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=sfx/jd6v
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 136F010F767;
	Mon, 21 Dec 2026 16:03:04 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id EFD034067D;
	Mon, 21 Dec 2026 16:02:58 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797868978;
 b=Xrq2KQPw51FxNgifyZmbWFKzV7S+EjiJI0qpvR8L436GYMVM+P6f5mxwlqOfiQx085Tu9
 L2N2SkeFJ8iMwViCqNtm3FeRXVojmo5YcCbFpItq5W7csjvEn/pkLlIlBthJyPA5SD+GJ7S
 ggdHEqdyI6ztlqfNtuY83VyFA+CkfnB7rt9bZfRxCpJL2sRIO1VAbRahFpKDaSYP1FpNiQc
 ND+GHPkeSd+7kd4dqyC7HG86yDMb7rqGizFOpc8dy1XYooHXA0GwXDmkrwMuy1vOBBide87
 wA/w+0VzI/22zTBvV9B5p14BKbmGX91EqotFY1Z3BCtiHws41sL50F03fWyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797868978; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=cdRjuQoK860GEkmQFid52L7FWdN5HeDJizkvhwr5n1s=;
 b=A2yr2VAw9tmK9Kw8yzgMsSd1rb9imE/qqXG9FvwqbToKRYMx1DQjcZcuXcEBWPWnLYWCW
 Ui5ReDZg89W5n6f0pOUptDcKg0tFcaBgof9vcAltmLJWcQmLYBcwfLOl2cncjAL/xz7+PFV
 bg0nUF6nay5GNOGybhigROmiqaAgFCUsLsavUJRlsYc4WZJafXE+kRFjiIzw9lOWJi3REJU
 S5Elf/kkn8UPm/7c/ouQMmzE/K5Oyz/HHvYaVG+DsSk+PFssPGFXwc+sHOlJSkWYnvGFcmL
 VpUsOT5tGsR920yWA1sYLq0oNG5X1LmRxPFG26LK/qrEyfY8p9rsWrWJfE8w==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=protonmail.com;
 arc=none;
 dmarc=pass header.from=protonmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=protonmail.com; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=protonmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id DB24740348
	for <nouveau@lists.freedesktop.org>; Sun, 20 Dec 2026 18:51:54 +0000 (UTC)
Received: from mail-4321.protonmail.ch (mail-4321.protonmail.ch
 [185.70.43.21])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A251010E2F7;
	Sun, 20 Dec 2026 18:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797792683; x=1798051883;
	bh=cdRjuQoK860GEkmQFid52L7FWdN5HeDJizkvhwr5n1s=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=sfx/jd6vAwDvsKNVtGqas21LMk4R0qlqer8o2Lo1ioQhOPPenH1JCHztjTf5ZMy3q
	 UJt7YowLhLC98Hmq5krxp2wkcVprEBX93ciRdJi5MIk4YHMZtB9tDoWtm4RHV69dDf
	 gH9lEGEXaYQiDwK8Tm0HFzew6+p5fWqsdI5SCTOv0VMRCttMhI9axYaH+sWXsB+fV/
	 VYzPufh5dHMXDo2U/sxIUSSn7cjPCH7yRAkLvZ0zbB/UqVVwJEvO/bWdJVSt08ylqk
	 ze9PsCbNeE2N1s54w4JrHuVaGhT06PO06WM1DHTuI22XcFwpP82PYZjOk4ssTEB8rx
	 Rqh2uwJdA2VHQ==
Date: Sun, 20 Dec 2026 18:51:13 +0000
To: Kai Vehmanen <kai.vehmanen@linux.intel.com>
From: Gary Dotzler <geldot@protonmail.com>
Subject: Re: [PATCH v2 0/2] drm: Populate ELD Port_ID to identify audio
 endpoints
Message-ID: 
 <-c80uTEawK6UzQyBhCMaPWKy10DWqdVcEueF6rcf0GRAIBq4ZkewWBX7Fl1-oYXJQrfm3iIqYDz4mS5eQVSs3tNTxa7-8gPvurmpBI5Ql_U=@protonmail.com>
In-Reply-To: <289a66c1-af26-a8ba-b826-703da36c30ce@linux.intel.com>
References: <20261130142352.635531-1-kai.vehmanen@linux.intel.com>
 <289a66c1-af26-a8ba-b826-703da36c30ce@linux.intel.com>
Feedback-ID: 219410145:user:proton
X-Pm-Message-ID: 81b63b7af2e7c5c5c5f911b19a09acf58f92a30f
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-MailFrom: geldot@protonmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: 23UDVBSDULDFU4SYLQWHZVGVYRXDAH6H
X-Message-ID-Hash: 23UDVBSDULDFU4SYLQWHZVGVYRXDAH6H
X-Mailman-Approved-At: Mon, 21 Dec 2026 16:02:56 +0000
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 Jani Nikula <jani.nikula@linux.intel.com>,
 =?utf-8?Q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, Simona Vetter <simona@ffwll.ch>,
 Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>,
 linux-sound@vger.kernel.org, Harry Wentland <harry.wentland@amd.com>,
 Leo Li <sunpeng.li@amd.com>, Alex Deucher <alexander.deucher@amd.com>,
 amd-gfx@lists.freedesktop.org, Danilo Krummrich <dakr@kernel.org>,
 =?utf-8?Q?Tom=C3=A1=C5=A1_Hnyk?= <tomashnyk@gmail.com>,
 Wim Taymans <wtaymans@redhat.com>, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/23UDVBSDULDFU4SYLQWHZVGVYRXDAH6H/>
Archived-At: 
 <https://lore.freedesktop.org/-c80uTEawK6UzQyBhCMaPWKy10DWqdVcEueF6rcf0GRAIBq4ZkewWBX7Fl1-oYXJQrfm3iIqYDz4mS5eQVSs3tNTxa7-8gPvurmpBI5Ql_U=@protonmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thursday, 17 December 2026 at 16:03, Kai Vehmanen <kai.vehmanen@linux.in=
tel.com> wrote:
>=20
> > Pipewire added support for "Port_ID" in merge request:
> > https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_requests/3025
>=20
> a friendly ping on this series. Patches 1-2 have reviews from=20
> sound and xe/i915 maintainers. No comments from other GPU drivers.
>=20
> Is the common bit ok for drm-misc?
>=20
> To clarify the merge path: would drm-misc maintainers be okay with acking=
=20
> patch 1 so the whole series can go through drm-intel-next (or should I=20
> split patch 1 out for drm-misc-next)?
>=20

Hi Kai,

I've been running your patchset successfully on a Minisforum AI X1 Pro (Ryz=
en AI 9 HX 370, Radeon 890M) under Fedora 45.

This is a single-iGPU multiseat multiuser setup. Users in other rooms now e=
ach have their HDMI and DP audio routed to their respective seats via their=
 display cables, which allowed us to decommission ageing workstations with =
a cheap mini PC (in conjunction with the DRM lease device-node RFC series).

Please feel free to fold this into your series. Codex/GPT-6.3-Astra helped =
with the initial patch.


-- >8 --
From: Gary Dotzler <geldot@protonmail.com>
Subject: [PATCH] drm/amd/display: Populate ELD Port_ID for HDA

Populate ELD Port_ID to allow userspace to associate audio endpoints
with their DRM connectors. Handle partial reads without modifying the
cached ELD.

Signed-off-by: Gary Dotzler <geldot@protonmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_audio.c | 14 ++++++++++++-=
-
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_audio.c b/driv=
ers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_audio.c
index 199f339839b2..c495b8182c49 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_audio.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_audio.c
@@ -47,7 +47,7 @@ static int amdgpu_dm_audio_component_get_eld(struct devic=
e *kdev, int port,
 =09struct drm_connector *connector;
 =09struct drm_connector_list_iter conn_iter;
 =09struct amdgpu_dm_connector *aconnector;
-=09int ret =3D 0;
+=09int len, ret =3D 0;
=20
 =09*enabled =3D false;
=20
@@ -66,7 +66,17 @@ static int amdgpu_dm_audio_component_get_eld(struct devi=
ce *kdev, int port,
 =09=09*enabled =3D true;
 =09=09mutex_lock(&connector->eld_mutex);
 =09=09ret =3D drm_eld_size(connector->eld);
-=09=09memcpy(buf, connector->eld, min(max_bytes, ret));
+=09=09len =3D min(max_bytes, ret);
+=09=09memcpy(buf, connector->eld, len);
+=09=09if (ret >=3D DRM_ELD_PORT_ID + DRM_ELD_PORT_ID_LEN &&
+=09=09    len > DRM_ELD_PORT_ID) {
+=09=09=09u8 eld[DRM_ELD_PORT_ID + DRM_ELD_PORT_ID_LEN];
+
+=09=09=09/* A short read may end in the middle of Port_ID. */
+=09=09=09drm_eld_set_port_id(eld, connector);
+=09=09=09memcpy(buf + DRM_ELD_PORT_ID, eld + DRM_ELD_PORT_ID,
+=09=09=09       min(len - DRM_ELD_PORT_ID, DRM_ELD_PORT_ID_LEN));
+=09=09}
 =09=09mutex_unlock(&connector->eld_mutex);
=20
 =09=09break;

