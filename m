Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EE3606B9AB
	for <nouveau@archiver.kernel.org>; Mon, 21 Dec 2026 17:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7Cg2f6i
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 70CC310F8FF;
	Mon, 21 Dec 2026 17:39:21 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 5AEA84067D;
	Mon, 21 Dec 2026 17:39:16 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797874755;
 b=iZYXYvYiNuilhtRJt4M4rf7zL4RPumH8HIDeX7JFCA0oJLcfVPtklIIq4eldXqdOHHl4S
 9e8VGnII6+LwKfNOlXsrq1n9Jhe+3jV0pbMR6b5Ju/SfHo9+EVr+Lsj0UigYRzQAuXHR5nn
 RjlxRjOnIfW2wAmBgkceoTERveo6pz3Ue9DYNwuKb0VvVb49ew1tSQCAlxJJKuBxDtJpl0c
 Gnx5d+FwjUmhU69PcFAKrbZs0usy/FbtgPn3vlv0Ao70DayhgmOFojsJ8iFdJrOVp4xDmhs
 ceLjfS448UxrnGiIPEnxwUC9Uc8N1NRiE9QEW7RJ5aGqCZOwZ0UKLP15rLig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797874755; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=9RTbR/PizksTzEO/CLhIs3+V+ATJ0VzCyeeL1SfSCsg=;
 b=0+8cD4hC46lD1gCv6jeGsNsKlGqqT47sZB9Rv3xc0u3XCNsVeCPbSt6B1ApGCT0JuQKcW
 90W/sWPs4Am0+pCldIsaOTK26h8Zu8AZa9bjmlW3eWfi6quTSEw/NrWuP4NmLi4T+RyS/ba
 NJeDvBk2Rec7JHAaGh44toQgNcMWFGBXAoIGR86RGdvzbhXWJjWcAtr6SlH3ZhOcEBmi4pT
 8u/FLRG9kg2tv46eed4Ow5/MadhJOZ4TKuMJ+k8WYrJbZxXzUYRovIm4ck7s6cj7pLBtUyf
 aBHEaHxsBReiWoJ4YgKZZWf4oPOQH0hpecqmplEjwOpVux/0iSmZa4cOuFFQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id C1F2040348
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 17:39:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B8ABA10F8ED;
	Mon, 21 Dec 2026 17:39:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 87C04456D0;
	Mon, 21 Dec 2026 17:39:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FF701F00ACA;
	Mon, 21 Dec 2026 17:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874747;
	bh=9RTbR/PizksTzEO/CLhIs3+V+ATJ0VzCyeeL1SfSCsg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E7Cg2f6i2Fb0IB19WPtw3wUVYk6ta7jqXNm/QUo3lp6PK4lIyKo71aelJoYiVYq5V
	 j7N+oubcI6BDuIYOg+6EX61QdIjr54WERuWokffn0dUhEMD6/pUIvm6eIzy5/1WP+G
	 Lr9djwiJB5iEcoRSPOBlR5rb01RjXhJHaSo3EygLp7+j6Tn9+lWpmbm3EefIlVW05I
	 B19ibyoht0B4is9WErweUoF3TSIasfsf9WvKITLWyt4mMtS8xPtveTMiX+SWreCvUo
	 JRL8dv8zePSqF5gaBoGDKA77xIce+hkWj0hngA84PbbMP/wGRv/CjsoWrFNJgfIyw8
	 Z6IY07yy3mb0w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] drm/nouveau: prevent NULL deref of gr in
 GETPARAM_GRAPH_UNITS
Date: Mon, 21 Dec 2026 12:02:33 -0500
Message-ID: <20261221171316.1184659-838-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID-Hash: AM3VCP2VBXO24N5UZXPZNDL5H4ENOXVD
X-Message-ID-Hash: AM3VCP2VBXO24N5UZXPZNDL5H4ENOXVD
X-MailFrom: sashal@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Zhenhao Wan <whi4ed0g@gmail.com>, Yuhao Jiang <danisjiang@gmail.com>,
 Sasha Levin <sashal@kernel.org>, bskeggs@redhat.com, kherbst@redhat.com,
 daniel@ffwll.ch, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/AM3VCP2VBXO24N5UZXPZNDL5H4ENOXVD/>
Archived-At: 
 <https://lore.freedesktop.org/20261221171316.1184659-838-sashal@kernel.org/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zhenhao Wan <whi4ed0g@gmail.com>

[ Upstream commit f569473c1393c0a0f2d9061a4c34cb3f7cefc8fe ]

nouveau_abi16_ioctl_getparam() fetches the graphics engine with
gr = nvxx_gr(drm) (i.e. drm->nvkm->gr) and, for the
NOUVEAU_GETPARAM_GRAPH_UNITS parameter, passes it straight to
nvkm_gr_units(), which dereferences gr->func with no NULL check.

When graphics-engine construction returns -ENODEV, NVKM treats it as an
optional absent engine: the NVKM_LAYOUT_ONCE device constructor deletes
the subdevice, leaves device->gr == NULL and continues probing, and
Nouveau still registers a render node. An unprivileged client holding a
/dev/dri/renderD* fd can then issue DRM_IOCTL_NOUVEAU_GETPARAM with
NOUVEAU_GETPARAM_GRAPH_UNITS and oops the kernel on the NULL gr.

Report 0 units when gr is absent. This matches nvkm_gr_units() itself,
which already returns 0 when the engine exposes no units callback.

Reported-by: Yuhao Jiang <danisjiang@gmail.com>
Assisted-by: LLM
Signed-off-by: Zhenhao Wan <whi4ed0g@gmail.com>
Reviewed-by: Lyude Paul <lyude@redhat.com>
Signed-off-by: Lyude Paul <lyude@redhat.com>
Link: https://patch.msgid.link/20260812-nouveau-nvkm-absent-subdev-null-deref-v1-2-7e057f6aeba0@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Backport analysis: drm/nouveau GETPARAM_GRAPH_UNITS NULL gr
dereference (tree: v7.3.6)

**Verdict: YES.** An unprivileged process with a render-node fd can oops
the kernel with one ioctl. This happens on a common configuration
(Maxwell2 or newer GPU without signed firmware installed). The fix is a
one-line NULL guard and the buggy code exists in this tree.

### Phase 1: Commit message
- **1.1** Subject: `drm/nouveau`, verb "prevent". It prevents a NULL
  dereference of `gr` in the `GETPARAM_GRAPH_UNITS` ioctl.
- **1.2** Tags:
  - Reported-by: Yuhao Jiang
  - Reviewed-by and Signed-off-by: Lyude Paul (nouveau maintainer)
  - Assisted-by: LLM
  - Link: patch.msgid (v1, patch 2 of a series on absent nvkm subdevs)
  - No Fixes: or Cc: stable tag, which is expected for this review.
- **1.3** The message describes the bug:
  - When the gr constructor returns -ENODEV, the `NVKM_LAYOUT_ONCE`
    device constructor deletes the subdev and leaves `device->gr` NULL.
    The render node is still registered.
  - `DRM_IOCTL_NOUVEAU_GETPARAM` with `GRAPH_UNITS` then calls
    `nvkm_gr_units(NULL)`, which oopses.
- **1.4** This is an explicit bug fix, not a hidden one.

### Phase 2: Diff
- **2.1** One line changed in `nouveau_abi16_ioctl_getparam()`.
- **2.2** Before: `nvkm_gr_units(gr)` is called unconditionally. After:
  it returns 0 when `gr` is NULL.
- **2.3** Category: NULL-pointer dereference. Verified that
  `nvkm_gr_units()` in `nvkm/engine/gr/base.c:73-77` dereferences
  `gr->func` with no check.
- **2.4** The fix is obviously correct. Returning 0 matches what
  `nvkm_gr_units()` already returns when there is no `units` callback.
  Regression risk is essentially zero.

### Phase 3: Git history
- **3.1** Buggy code is present in this tree: `gr = nvxx_gr(drm)` at
  `nouveau_abi16.c:253` and the unguarded call at `nouveau_abi16.c:309`.
  This is long-standing ABI16 code.
- **3.2** No Fixes: tag to follow.
- **3.3** Recent file history (f1ef16495b494, 6ccf996a0dec1,
  15dcf7609fc04) touches nothing that conflicts with this line.
- **3.4** The author is not a regular contributor. The maintainer
  reviewed and applied the patch.
- **3.5** No prerequisites. The other patches in the series address
  other absent subdevs; this one stands alone.

### Phase 4: Mailing list
Not fetched in this run (b4/lore not consulted). The patch is v1 with a
maintainer Reviewed-by. I did not check for review objections or stable
discussion; this is listed under unverified below.

### Phase 5: Reachability
The path is `DRM_IOCTL_NOUVEAU_GETPARAM` →
`nouveau_abi16_ioctl_getparam`. The ioctl is available on render nodes,
so an unprivileged user can reach it. Verified ways for `gr` to end up
NULL in this tree:
- **Missing firmware:** `gm200_gr_nofw()` returns -ENODEV with "firmware
  unavailable". It is the fallback for gm200, gm20b, gp100, gp102,
  gp104, gp107, gp108, gp10b and gv100. Any Maxwell2/Pascal/Volta system
  without NVIDIA signed firmware installed gets a NULL `gr` and an oops
  from one ioctl.
- **GSP-RM:** `tu102_gr_new()` and `ga102_gr_new()` return -ENODEV when
  `nvkm_gsp_rm()` is true.
- **Constructor handling:** the `NVKM_LAYOUT_ONCE` macro calls
  `nvkm_subdev_del()` and tolerates -ENODEV.

### Phase 6: This tree
- The code exists and the context matches upstream exactly, so it should
  apply cleanly.
- No earlier fix for this is present.

### Phase 7: Subsystem
- nouveau DRM driver, IMPORTANT tier (widely used on distro desktops).
- Actively developed.

### Phase 8: Impact
- **Affected users:** nouveau users on GPUs where gr fails to load,
  which is common without linux-firmware's nvidia blobs.
- **Trigger:** a single ioctl from an unprivileged local user.
- **Failure mode:** kernel oops, i.e. a local DoS. Severity HIGH.
- **Risk vs benefit:** benefit high, risk negligible (one line).

### Phase 9: Synthesis
Against: nothing material.

Stable rules checklist:

| Criterion | Result |
|---|---|
| Obviously correct | PASS |
| Fixes a real bug | PASS |
| Important (user-triggerable oops) | PASS |
| Small and contained (1 line) | PASS |
| No new features or APIs | PASS |
| Applies to this tree | PASS |

No exception category applies; it qualifies on its own merits.

### Verification
- [Phase 3] `git describe HEAD` gives v7.3.6.
- [Phase 3] Grepped `nouveau_abi16.c`: `gr = nvxx_gr(drm)` at line 253,
  unguarded `nvkm_gr_units(gr)` at line 309.
- [Phase 3] `git log` on the file: last three commits don't touch the
  GETPARAM path.
- [Phase 2] Read `nvkm_gr_units()` in `gr/base.c`: dereferences
  `gr->func` without a NULL check.
- [Phase 5] Read `gm200_gr_nofw()`: returns -ENODEV; grep shows it is
  used as the fallback by the gm200 through gv100 gr variants.
- [Phase 5] Read `tu102_gr_new()` and `ga102_gr_new()`: return -ENODEV
  under GSP-RM.
- [Phase 5] `device/base.c` `NVKM_LAYOUT_ONCE`: calls
  `nvkm_subdev_del()` and tolerates -ENODEV.
- UNVERIFIED: lore review thread and stable-list discussion (b4 dig not
  run).
- UNVERIFIED: whether GSP mode recreates `gr` through another path. This
  doesn't affect the verdict; the missing-firmware path is enough on its
  own.

**YES**

 drivers/gpu/drm/nouveau/nouveau_abi16.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_abi16.c b/drivers/gpu/drm/nouveau/nouveau_abi16.c
index e876f154963d0..edf867c1fdcb0 100644
--- a/drivers/gpu/drm/nouveau/nouveau_abi16.c
+++ b/drivers/gpu/drm/nouveau/nouveau_abi16.c
@@ -306,7 +306,7 @@ nouveau_abi16_ioctl_getparam(ABI16_IOCTL_ARGS)
 		getparam->value = 1;
 		break;
 	case NOUVEAU_GETPARAM_GRAPH_UNITS:
-		getparam->value = nvkm_gr_units(gr);
+		getparam->value = gr ? nvkm_gr_units(gr) : 0;
 		break;
 	case NOUVEAU_GETPARAM_EXEC_PUSH_MAX: {
 		int ib_max = getparam_dma_ib_max(device);
-- 
2.53.0

