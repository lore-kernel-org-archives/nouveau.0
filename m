Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610E9606A31F
	for <nouveau@archiver.kernel.org>; Mon, 28 Dec 2026 17:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpO4nr5N
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5A3C110F093;
	Mon, 28 Dec 2026 17:16:40 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 7BF2240ADD;
	Mon, 28 Dec 2026 17:16:26 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798478186;
 b=ye4Eqr44uUVw/IDyH7ruIUEWA2IsGs3dOGU4c4v2Ghz58zXALc+PNykAo3O8xgTc23wrG
 QA6TlaO4NYX8XelABcGevQ7xmHNpcq1crLoEuCagReZH3bbIAUtQ46jDtJXdQx5U+jc7Qru
 9if1lT6Oynr1yuQiFBA+dO512nllHlOFIJs4jqfgr//OoftKMs5xP+imVSbZYlY23Ugkl9K
 e6qA/Zno9C/p8vjhYkGLdRol2El2G5kWeI6Gu5sHL4gulvujh7OAuN+mmgh+ynRUskvnog/
 sSQmatg14b8kw978U5FyD0Y/FsVra3UURMYn5ThxCnXna7L5adS6pcKneqWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798478186; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=0sdOH+ree5IgSPVQKTOIGghF0UA7yYGr+BoCWpeeYkw=;
 b=Fg80MhmTRwm6f9wlNg2D0I8YvwmCYILCqs0FOFKK4DMtyoQL+PAYSCm5586BrN1BwJ2/H
 UpfdGX1BxBBRDhiBtnrFXAcGJy/5FjJ2gWr3BpOO34P7DSmQe9qhRx0Ls6P/T/QAtgLKudj
 BA6NmBqj13cnvjvXVD/ZeO5fCyuwt+wiV5jow5SldZW3YjSG7Z+DDK76ihBrHdJNtqJeENE
 ylrt0Hmui39zAoU0m0k57d56VYati8fohfn1nApBrvnsi0FHlpwK3sBk13nSRWJGT0O4gy6
 4cGOu3T9tUf+pJ4y/fJRGjcQgZv9CgOZn5o7WnGg0KbgE9BL+JUwv96huesQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 8D46C408D6
	for <nouveau@lists.freedesktop.org>; Mon, 28 Dec 2026 17:16:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 81D2D10F002;
	Mon, 28 Dec 2026 17:16:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6B6D841158;
	Mon, 28 Dec 2026 17:16:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D80261F000DC;
	Mon, 28 Dec 2026 17:16:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478177;
	bh=0sdOH+ree5IgSPVQKTOIGghF0UA7yYGr+BoCWpeeYkw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UpO4nr5NtOKbQPujpkE5O/G6p/vwTF7WCiEWx/6lSLknB6QO2PynmX/8bNchjlx3+
	 q7PvG1MUQP9A+GRvGJgLacMco9ZMJN6e037Je9PiFbzHqPVMd3JviP/92aGWj8HqPg
	 bXGnbMBRCn0ksu3E+Yjvb4ziBmA4eh7FFO7+56SdBAXCRxpuyibkV+fjADIy7faGkX
	 7+4k9P7/5Cc/Riw1sUJDrYtcCKmMhWo+KbvUktiVdn+PIAnlHiGIXraQD3dF51Wc9I
	 ZZwNMsJwzYDxsk9PUNgYrYU/lwwgfwPHoEDP3FuzYBq2LkBthpbIEMFsAHK9g6HdOB
	 iOKfs4blSUiEA==
From: "Mario Limonciello (AMD)" <superm1@kernel.org>
Date: Mon, 28 Dec 2026 11:15:59 -0600
Subject: [PATCH v13 04/13] drm/amdgpu: Check bios_scratch_reg_offset in
 backlight level helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261228-superm1-backlight-property-v13-4-ad85c77ae277@kernel.org>
References: 
 <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
In-Reply-To: 
 <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
To: Maxime Ripard <mripard@kernel.org>,
 Alex Deucher <alexander.deucher@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Harry Wentland <harry.wentland@amd.com>,
 Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>
X-Mailer: b4 0.16.0
Message-ID-Hash: 7KSAQSY6KRQQH43VF3JL5S3ETRW6SUPG
X-Message-ID-Hash: 7KSAQSY6KRQQH43VF3JL5S3ETRW6SUPG
X-MailFrom: superm1@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Mario Limonciello <superm1@kernel.org>, Xaver Hugl <xaver.hugl@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/7KSAQSY6KRQQH43VF3JL5S3ETRW6SUPG/>
Archived-At: 
 <https://lore.freedesktop.org/20261228-superm1-backlight-property-v13-4-ad85c77ae277@kernel.org/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ensure adev->bios_scratch_reg_offset is non-zero before accessing
scratch registers in amdgpu_atombios_scratch_regs_set_backlight_level(),
so they are not accessed when they were never set up, such as in KUnit
tests.

Signed-off-by: Mario Limonciello (AMD) <superm1@kernel.org>
---
v11:
 * Clarify the commit message
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c
index 27c0dc8f6137a..2d8c2ba04e670 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c
@@ -1622,7 +1622,12 @@ void amdgpu_atombios_scratch_regs_engine_hung(struct amdgpu_device *adev,
 void amdgpu_atombios_scratch_regs_set_backlight_level(struct amdgpu_device *adev,
 						      u32 backlight_level)
 {
-	u32 tmp = RREG32(adev->bios_scratch_reg_offset + 2);
+	u32 tmp;
+
+	if (!adev->bios_scratch_reg_offset)
+		return;
+
+	tmp = RREG32(adev->bios_scratch_reg_offset + 2);
 
 	tmp &= ~ATOM_S2_CURRENT_BL_LEVEL_MASK;
 	tmp |= (backlight_level << ATOM_S2_CURRENT_BL_LEVEL_SHIFT) &

-- 
2.53.0

