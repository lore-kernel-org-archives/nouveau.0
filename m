Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA12606A31A
	for <nouveau@archiver.kernel.org>; Sun, 27 Dec 2026 15:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrsLCSA4
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9882010E9CB;
	Sun, 27 Dec 2026 15:13:47 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 7D6FB40682;
	Sun, 27 Dec 2026 15:13:42 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798384422;
 b=ob+7vHvEAmK/x/wnr/EJVaxWIdla3AOXdeEsVBkEUMIbfmZJSKWbcysnSv/kFtrEiQ0gn
 twK954vZFiwezlic/cWTgW3Eda8I01jxioztm+jNUK420h9BZYdhEfGdAUpvk3aPRbNkAGF
 MiNFKll3if8W9VtxVlozLaSHoW33jovGIQcJxfLrGyjlzWwD5atEhNqNFmhvqmVxf6XHl9t
 F05wiRZdgmK2bjTZc1X6nkAFuHhz4lolL+HadagIIxQin6lFfSNSkKprYsdLWqWlsOaml51
 BEWj7On0ledVAtmbFrYXe3PKfyrUn1NiIFXq+WRou8a/zprVrQaTqwew3NFQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798384422; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=1o+7OxbchS9XFIaWrx+Iwn5i/6Y66Itn0evrGP24YG8=;
 b=UVESbO/jvuK6j3NuoFe2PSUaAQSqqRZVtuohSDdXtg0bSQ0e2INxfiklijGJlrMa/3ueb
 JoBAAJGk7bk2EkgAGbsdLMfzc2VVfM/gfqj0KWOyDw5k3YuXOS3u0JdXdV+lqwe7PmN1BXq
 hhm24bNdYUas0rjTYTn7IwqeC85Tsgi+MKOz8LiJhnyrS0hcb8OvMXA2lTAT1uAMZGA6vkt
 bMkmCucPQPOm9cFKJQ51cwiugPgBw/sY392XFAKMSjZE9/IXrCMo1hv09rBnRdbqhqfasH+
 8YdXWl9vJ8CRaazmqonFvbZdtzoaaTdgUc5NiqQZFdUMSFg70gemdT/t/hvw==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 2E15A401C5
	for <nouveau@lists.freedesktop.org>; Sun, 27 Dec 2026 15:13:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 00B6610E587;
	Sun, 27 Dec 2026 15:13:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0519360CDD;
	Sun, 27 Dec 2026 15:13:33 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798384412;
	b=WMkFNrE9+rDAQ9BdWOtJB8QdGvqZ/r3Um0ZhJTGUAC/t0qIhzPdScaSUzuKYvoLV5Mjm
	 eRQkvvQrPwGmjNi5khCJgIMKX2qiIB/HY4HwnHX0gg0mp6F4VC0QR91bNqh8T3+tvapyq
	 bs4ffFVeIhash5zlSar1YGHJuqINZsiQQ0nqvi4u/lUOEGW4zUMFnPcC8k1EEKN3s+7yc
	 Bm7KUOKn/pA/ynGqJhMKXLj90IAohTH3A6pX/Yj4exuBAZWWjOjGNiNPgbhIHgms31xpl
	 XGDvb9EPvs1D/ajjIS80qrbzZpfDECeTlxIjJSBsKUF0Zbja4k2AGhGv/f5wnr/ogZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798384412;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1o+7OxbchS9XFIaWrx+Iwn5i/6Y66Itn0evrGP24YG8=;
	b=DbmpzYudDLzZ9TgkG/CY2UktIMj3qcL3S7XQC6G9a/AWKzM6cfOPvarjykTpQWU1DqbB
	 jtaZ/BmJz5JfHYpO1/wBQgf/bLRjWjz7FqrkePasz9L0sxtIEnUluBEEyabfUa1h9yWC+
	 XSHp+ZSeWti3qJwg1fDNlLu3y7qkftnY15qu//GLI7r3BRICPUP3XffE/qWqfrusUnBsP
	 PkqiDgPdXclDaL8ld4oi09Y0bvXyb49yGR/mgAaqZfCzTm/JF2WLjRijxbvhCL69iJYaU
	 yHA/2uUPQSWrcU8o4rma4eY9pFm43rGs9Y3IltzhaDpJB1mcYp5E4tdlcA2dMyDt7Rg==
ARC-Authentication-Results: i=1; smtp.kernel.org;
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest
 SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2FC4D1F000D9;
	Sun, 27 Dec 2026 15:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798384412;
	bh=1o+7OxbchS9XFIaWrx+Iwn5i/6Y66Itn0evrGP24YG8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=LrsLCSA4MsMN7lyLE9kRu4JeHPxl/xJLusOTlxZhcQivPtiQGh5MKvPcS/Mkfd1mc
	 8vDrKA6dq3+DqW13bWQ5U+1viLZiIhiD/jzW/sKsyzGtYLK3LaDM+TQKuHBfE3+ybb
	 9vTwwMBZHlJIlj2nJrLP2J6s+YCUeHF61X61oKDEDtsGCNyYG1LaKtPjrb87f43zc4
	 rT0C4vSUBgvu5BOGe3DFKYWk75c/XWA+iN+td7/cUNFNIUJ0QthIoYT+XlgJDGxlnQ
	 OfdIw3MaI24pFmN+8kkxByKdllVps5WcumfCyWJLzP9I93vpPdy72102WIWMXJe8sn
	 iSv4lwefWq6VQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A0A23580D4;
	Sun, 27 Dec 2026 15:13:31 +0000 (UTC)
From: Egor Demkin via B4 Relay <devnull+proshkapro25.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 18:13:29 +0300
Subject: [PATCH] drm/nouveau/dispnv50: Check return value of primary plane
 creation in nv50_head_create()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: 
 <20261227-fix-nouveau-head-base-error-check-v1-1-c32cf369a87a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNwQrCMBCE4Vcpe3bBDdhSX0U8JOnURCGRjSlC6
 bsb2+N3mH9WKtCIQtduJcUSS8ypQU4d+WDTAxynZjJn04sxA8/xyynXBbZygJ3Y2QKGalb2Af7
 F4mSYZTRjLxdqnbeijfaP2/1wqe4J//mHadt+w6kK+oUAAAA=
X-Change-ID: 20261227-fix-nouveau-head-base-error-check-1b17f1929615
To: Lyude Paul <lyude.paul@maintainer.cc>,
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798384410; l=2499;
 i=proshkapro25@gmail.com; s=default; h=from:subject:message-id;
 bh=h4HL35eEmhA2JHQNCSbXCXhNtcOWIG6bhyUkRjcVWOo=;
 b=21AY9NwD9uCBDGVSStqABbJ+8tbElg7f5x7n3qTStbs+TWVKO5WX/psIWH2L+8VnBnbzSbzEt
 CJNAZvqst9gCDp97A7O/qYFuoUx7aP+ueT6C90Mc7wvHPfNmXAWTVzz
X-Developer-Key: i=proshkapro25@gmail.com; a=ed25519;
 pk=lPvmeHvlHeXJlyelj/bUyf9EGXhEGGv1OIf1eEnVyME=
X-Endpoint-Received: by B4 Relay for proshkapro25@gmail.com/default with
 auth_id=2012
X-Original-From: Egor Demkin <proshkapro25@gmail.com>
Content-Transfer-Encoding: 7bit
Message-ID-Hash: L42G444SAIPRDDI7HKMXBAFNU6A7CN3R
X-Message-ID-Hash: L42G444SAIPRDDI7HKMXBAFNU6A7CN3R
X-MailFrom: devnull+proshkapro25.gmail.com@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 Egor Demkin <proshkapro25@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
Reply-To: proshkapro25@gmail.com
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/L42G444SAIPRDDI7HKMXBAFNU6A7CN3R/>
Archived-At: 
 <https://lore.freedesktop.org/20261227-fix-nouveau-head-base-error-check-v1-1-c32cf369a87a@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Egor Demkin <proshkapro25@gmail.com>

In nv50_head_create(), the return value of nv50_base_new() (for
pre-GV100 displays) and the first nv50_wndw_new() call (for GV100+
primary planes) is immediately overwritten by the subsequent overlay
plane creation call without checking for failure.

If primary plane creation fails, `base` is left uninitialized on the
stack. When overlay and cursor creation subsequently succeed, `ret` is
0 and execution proceeds to dereference the uninitialized `base`
pointer in drm_crtc_init_with_planes() and
drm_crtc_enable_color_mgmt().

Guard both overlay creation calls with `if (ret == 0)`, matching the
existing check before nv50_curs_new().

Fixes: 6f78991fbcfe ("drm/nouveau/kms/nv50-: create primary plane before overlay planes")
Signed-off-by: Egor Demkin <proshkapro25@gmail.com>
---
Testing & Tooling Disclosure (Documentation/process/generated-content.rst):
- Detected via a Python static pattern scan for overwritten return
  values, followed by AI-assisted code review and patch drafting
  (Gemini), against commit a79543c10b20.
- Compile-tested on x86_64 with `make W=1 drivers/gpu/drm/nouveau/dispnv50/head.o`
  (0 warnings) and checked with `scripts/checkpatch.pl --strict` (0 issues).
- Not runtime-tested on Nouveau hardware.
---
 drivers/gpu/drm/nouveau/dispnv50/head.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/head.c b/drivers/gpu/drm/nouveau/dispnv50/head.c
index 6a3a93de0..73bd3ccc3 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head.c
@@ -590,12 +590,14 @@ nv50_head_create(struct drm_device *dev, int index)
 
 	if (disp->disp->object.oclass < GV100_DISP) {
 		ret = nv50_base_new(drm, head->base.index, &base);
-		ret = nv50_ovly_new(drm, head->base.index, &ovly);
+		if (ret == 0)
+			ret = nv50_ovly_new(drm, head->base.index, &ovly);
 	} else {
 		ret = nv50_wndw_new(drm, DRM_PLANE_TYPE_PRIMARY,
 				    head->base.index * 2 + 0, &base);
-		ret = nv50_wndw_new(drm, DRM_PLANE_TYPE_OVERLAY,
-				    head->base.index * 2 + 1, &ovly);
+		if (ret == 0)
+			ret = nv50_wndw_new(drm, DRM_PLANE_TYPE_OVERLAY,
+					    head->base.index * 2 + 1, &ovly);
 	}
 	if (ret == 0)
 		ret = nv50_curs_new(drm, head->base.index, &curs);

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-fix-nouveau-head-base-error-check-1b17f1929615

Best regards,
--  
Egor Demkin <proshkapro25@gmail.com>


