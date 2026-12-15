Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E50F606A33B
	for <nouveau@archiver.kernel.org>; Tue, 15 Dec 2026 19:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i/Ki0/Hq
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0DD4311226B;
	Tue, 15 Dec 2026 19:33:21 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 0C39F40658;
	Tue, 15 Dec 2026 19:33:16 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797363195;
 b=0cMBVdD8sUbS27H6iQqV1NFWDCH+RjzU+vQLjPXjIUd7FH41G1yy0ngwm7RqKIaXTkcR1
 MnZciEllYDYYPEzoDQV/K1nKsq7ZHsuOz1h+Ef2UTc/iZheAJiSx5jPxhJg1cYX4/T/R2zj
 WlKJUgLomPk9dm7uoX/VfUp6hc1BOS91ielKYkES8ZBpNdYL2izVdgaoK4CuCckukECyw2r
 be4mCZggExjzZpHyyR/vIn0CTnsI9+tTY5cXEhw7B5CocMizVMYIfRgues+faWhL4YH5yHq
 JUful7CDfaOfkQwLUM7kYkdI6+jhPloLmhub+Zi3vhpYj6uUvRjtZF3aN7+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797363195; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=DgXmSGb87yNAAPaW4sKwKwht6slHif57U36tSoHcDs4=;
 b=gYZ31kZLalxZ/xw9xmWP9YZ03kc89dQrLtbKuuaCnf2lVUEpUrsToXdWdP01N8qFKLctC
 SZbxNfHOpPLWv3ccipA0gnGO2JKYyjyVU4hZfCOKeVk9dbXp0YtYmLPmKST+34yWfie9SyA
 70Ku73cri9j958ZMl9FEUjFYIlA4+MWcToOJDmBCL7DyYtg5CeIEWYopXLKT5+LCL1XkuLV
 MTa6tw4bcmLpmyG1FtRRXMt19gWmbOl76IrZ54LkWaobVcGrGZiMzc8aROnkWODo9NMJgQb
 UaH1TfnuLXB4ZgOdWHSWnCXsIDMKN+Oqbd7KT9J96A8mPaOc01wQhD3mjTlA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 69F8B40192
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 19:33:13 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 63B4C11226A
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 19:33:08 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso912715f8f.0
        for <nouveau@lists.freedesktop.org>;
 Tue, 15 Dec 2026 11:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797363187; x=1797967987;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DgXmSGb87yNAAPaW4sKwKwht6slHif57U36tSoHcDs4=;
        b=i/Ki0/Hq8jBbha1CL43oRe8sxrxdP8EE890X/LIVbDNwZvMkI6pQb90W57/+bXa3T+
         hmPk/f1n5MqXJgKCEyGtp8is/QVHy46w+LNPrF80ZpA7RkENA22QqyQlsK1qkn04uAM2
         GlNAn8rL85nkHuogDjb4KkmkdZW2StcfmEN+1emBDoS0VpZHpV355zINFqUzno34chBL
         VTp3uuO1SUg8cGDGh1FXR5THjvdaX2ZntXWW1Cq5wrK6NBoITpVkbfcgeWz7Dca/WyAz
         Tmw0A4hagzwCKdnpLqKzxBkdVz2UxYa5yQjPwSUbHD+7zXx6kFRTKjKVE7BpB5VTrzB1
         JsbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363187; x=1797967987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DgXmSGb87yNAAPaW4sKwKwht6slHif57U36tSoHcDs4=;
        b=JxonISCiA93fEZDclB1fibKuox3MDtDj8YxO7iuWjwt1Ret/lEgwK+etFSzkhtD2+9
         jmR1n7PHo0yZIZKt1DeVrqLAerW+shXPGZW1fNqPV36FH1DjwA8sbxJc+k1ILbaxA7ig
         Y1JizAOcUuid+kG1wKdTLQtcbEuOkRBeZW7zNH6J+Pc3aDWaa8Ruxzgc87GLo3n18tfc
         79YvyZQd17GOtK8NoW3BZRtllZuh8PLlbfi+VxUwk+nZrC25Y/qkCpC+bNmZwPtX4g2z
         uiYGEdeTpEFThMJoHDRkmCtnZrer61QIGZ3+M6a1nSC2uVc2NNwKyiFUQ+b0mBzkilsz
         I+bw==
X-Forwarded-Encrypted: i=1;
 AL+hErEAe6+m56SVTbVY7Q/kZRXHBWoSw+FmVZWvJ6cwIUqJNjFafAfFRYpzUyK2xFJFbcicxW6LTnI4@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFO8wog/c+MWy0LufadVfvEhAjdzaWHqDCpn8/KeUHpQfwEGrws
	ZQNHmrzYV5BMXYRN99mTCXWPLJ6OQl3KtyJUv6X8AUetqKnpJ4Fd3Wba
X-Gm-Gg: AZFdTZeJP/t5mu2b4PbthsoGVwKtOooTm4lZILmAY/3Z0tfVknJumGhUBpDfAaBDlqn
	1HXjR5/NAU/nU/loE46rWFhn5DghAS0VR4JN6L1WGPXrHMwfk+IvSNt61w7GzNixaL6eHm9/9oC
	D29ambi+VAGvBURyTljKL0wh9z8POOdBusqELC5Z8pOHnBPaedhRQi0gKNjtd8VJx8aIbt+9Bc0
	8TfQD6xc+tJODhgGp3uGE81EVR1xgeOD9G45V9bXGjK8VsgaLudx4Q8WcdZf1T0FOY/YyW/rSnL
	U+aCPtP/vS5R2fG54ne8JkFKAH/7nmyyZD2OhCo9zoTFnY3zawhERkb5EyE0NTHZjxZ49HADLif
	aszS1RZUQoKCsEUThhi7qrronBOo3xnbSD+VMppomJ7QGZZKvE8T0uN2T5D40rUqcbZ0oZm9w++
	3BNxjPl3syqvzZURuy6NBD5qxaW288qdfo/pk1iEu5Tqn6hq2B2bp+jtHZPkbAYDcJ94OqsxY39
	InQe4jAl+/JKL55vv6ehiVBXcCeU16+42x7JG/M/AHhyM8Tf0dl6omv6N5OSBJJlLSPLPlphtCO
	0dJzD0Erx6jatOCopZAjIYR8ox0YnXsC68FeJ0PUW8HG3JWJNdb8ecfrkW/zRYIvWQ==
X-Received: by 2002:a05:6000:2086:b0:4bc:5a78:9d9 with SMTP id
 ffacd0b85a97d-4ea5ec77dd2mr440494f8f.55.1797363186732;
        Tue, 15 Dec 2026 11:33:06 -0800 (PST)
Received: from alienfox ([87.201.31.233])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5d4cdsm424652f8f.31.2026.12.15.11.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:33:06 -0800 (PST)
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
To: linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
Date: Tue, 15 Dec 2026 23:32:25 +0400
Message-ID: <20261215193227.60877-2-mohamedahmedegypt2001@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
References: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 74JHSV3LR3RH2NVG3SMXKYWFPNZM7QVH
X-Message-ID-Hash: 74JHSV3LR3RH2NVG3SMXKYWFPNZM7QVH
X-MailFrom: mohamedahmedegypt2001@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Mary Guillemard <mary@mary.zone>, nouveau@lists.freedesktop.org,
 Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>,
 Ramon Meireles da Silva <ramon.meireles32@gmail.com>, stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/74JHSV3LR3RH2NVG3SMXKYWFPNZM7QVH/>
Archived-At: 
 <https://lore.freedesktop.org/20261215193227.60877-2-mohamedahmedegypt2001@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer
from the BAR2 io_mapping") removed the overlapping UC- ioremap() on
BAR2 page 0 so the BAR2 io_mapping is now write-combining.

WC memory allows speculative CPU reads such as hardware prefetching
across page boundaries, which can now happen during runtime suspend.
Because nvkm_vmm_boot() leaves unmapped BAR2 PTEs invalid and unmapping
restores them to invalid, reads into adjacent unmapped BAR2 pages trigger
fatal BAR2 PRI MMU faults on GSP-RM.

Match OpenRM's virtual BAR2 setup by initializing bootstrapped BAR2 PTEs
as sparse on MMUs supporting NVKM_VMM_PAGE_SPARSE (GM200+) and restoring
unmapped BAR2 PTEs to sparse instead of invalid.

Fixes: 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping")
Reported-by: Ramon Meireles da Silva <ramon.meireles32@gmail.com>
Closes: https://lore.kernel.org/nouveau/CAN-h+BK7BQqChriPBuq4dwcYq3wiSLLRTTcyuvnLZZT4LjT=Sw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
index 190c082b12c8..ac1e612d1ae1 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
@@ -704,6 +704,9 @@ nvkm_vmm_ptes_unmap(struct nvkm_vmm *vmm, const struct nvkm_vmm_page *page,
 {
 	const struct nvkm_vmm_desc_func *func = page->desc->func;
 
+	if (vmm->bootstrapped && (page->type & NVKM_VMM_PAGE_SPARSE))
+		sparse = true;
+
 	mutex_lock(&vmm->mutex.map);
 	nvkm_vmm_iter(vmm, page, addr, size, "unmap", false, pfn,
 		      NULL, NULL, NULL,
@@ -765,6 +768,9 @@ __nvkm_vmm_ptes_unmap_put(struct nvkm_vmm *vmm, const struct nvkm_vmm_page *page
 {
 	const struct nvkm_vmm_desc_func *func = page->desc->func;
 
+	if (vmm->bootstrapped && (page->type & NVKM_VMM_PAGE_SPARSE))
+		sparse = true;
+
 	nvkm_vmm_iter(vmm, page, addr, size, "unmap + unref",
 		      false, pfn, nvkm_vmm_unref_ptes, NULL, NULL,
 		      sparse ? func->sparse : func->invalid ? func->invalid :
@@ -1948,13 +1954,19 @@ nvkm_vmm_boot(struct nvkm_vmm *vmm)
 	while (page[1].shift)
 		page++;
 
-	ret = nvkm_vmm_ptes_get(vmm, page, vmm->start, limit);
+	if (page->type & NVKM_VMM_PAGE_SPARSE) {
+		mutex_lock(&vmm->mutex.ref);
+		ret = nvkm_vmm_ptes_sparse_get(vmm, page, vmm->start, limit);
+		mutex_unlock(&vmm->mutex.ref);
+	} else {
+		ret = nvkm_vmm_ptes_get(vmm, page, vmm->start, limit);
+	}
 	if (ret)
 		return ret;
 
+	vmm->bootstrapped = true;
 	nvkm_vmm_iter(vmm, page, vmm->start, limit, "bootstrap", false, false,
 		      nvkm_vmm_boot_ptes, NULL, NULL, NULL);
-	vmm->bootstrapped = true;
 	return 0;
 }
 
-- 
2.56.1

