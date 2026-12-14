Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A13606A32C
	for <nouveau@archiver.kernel.org>; Mon, 14 Dec 2026 22:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kgbQ7bZs
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id CBCA010FB07;
	Mon, 14 Dec 2026 22:24:37 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id A43DF40669;
	Mon, 14 Dec 2026 22:24:37 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797287077;
 b=JnGfufGy3ueTKiro1vuvSUJnETMgG3NzQ7rHVKmiJSgWADthE9PrmV2IcDrB9tFJcx7sK
 3ITL9O+0Gxtvt7a8HA5I6UxmLM6lbBbj0MCtXony9tJrditEYTls5yUE32hibu6eNKmMJXZ
 /J6jKZAE8D/dHWgxcL8iOo+UoO9rUDr3zmdIrSJLTOhR8FKquhrC8XpCzsB+QZqZVPhRfUQ
 BjfNvLIZlP5XG3DvAaXNfE2zEY1aW4UT8uEIctlYGFlL3q1c/0Z0Jnfa0y+wV9DVDThY8kU
 k2DJ7V/INdk+iw4HVIS6/bNzvIeokk+CchRfB8y4Tc+x8tDM8cIOWza9arIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797287077; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=71HXQfUBdoUaYOkWv0igT/pUx29wV2LP++K3BlYZnDQ=;
 b=qCStqTt939mJDsn6WCtKU0u56aK+fNWdg6kZg5BMk7Lc+lz7AmqJkOODAP4WTZVPuqRRn
 2pvwV0Y7Ldj80fWJV8RAxSizq/TXjQkqeQ8vXxhsvC90EqdqdT2uoGhqdjCPZMVyuY9UXzU
 plBRzD49hyO2//eCgRO8mYikcYzblRh2/qwajo2MsBtSDkCmooqMCfMuSxu4dgic50PsnmM
 1k45xhNL+S5B3yO8coxWsPy5/G/8J1ofr0MOOZuXnLZx5tBnblK37qssv3d7uFRpWRq9O+c
 YtER0DIhHJAFVuq2CkDvGObxup/uzNQ58za26p2aW3bazNY7odJVzzh7q+kA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 0F09F401C9
	for <nouveau@lists.freedesktop.org>; Mon, 14 Dec 2026 22:24:35 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0890010FAF8
	for <nouveau@lists.freedesktop.org>; Mon, 14 Dec 2026 22:24:30 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bc3442ac14so993235e9.0
        for <nouveau@lists.freedesktop.org>;
 Mon, 14 Dec 2026 14:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797287068; x=1797891868;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=71HXQfUBdoUaYOkWv0igT/pUx29wV2LP++K3BlYZnDQ=;
        b=kgbQ7bZsp7go24YI90ZBa+u4HB+CmIGF/ruCMiJMOwK9KU7b/WKMrOPHuAEKuWyO9o
         1/3w3TzzwSQAD2Gql++pDqcYFGAfLK1bsTIYREfBm1BZmdF2mUHG0NdcgH95whyP2VhM
         1wryqO2zY+URb3C5NEMEZE8pg/im+Xi4mW8Lxbr1VIV2USvMwurQpn1mV8/rwGnTF1gy
         HNcUDoB+1OmVzpUxUpdVpz4OZxAY0zbmf2OK8arX6F37ZO1QZE1jltdQY55/HbdNEOHc
         PerzGZouS2HFXlRdnLQcd8Fw9+oXbapbFmLM+d4ejC8+ef0/d2aRyvOeQYLFAGUgwfL+
         OgrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287068; x=1797891868;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=71HXQfUBdoUaYOkWv0igT/pUx29wV2LP++K3BlYZnDQ=;
        b=R4URV9UtLdNPl5pYhw0E6ovIIqjhSBCDSYCcvvSdl+niZqQGCobVXRhbZ2zwDfWus8
         e3lKIx9Ft4uwYH0pLNB1K9+Y9YVzu09ZPKUxYoF6dH/NfEchNw78JDUb0oHnU1S0bCFe
         JSyWoqqjFznNN1DXzePF7ZI5wWluSh4Vffa7c4C+rC2pxYbq+mFc0UKT2JiAzvasNjfD
         Awtut6D7kkv3G180Nmw7U+PfEC3aYds9zzx4CJ6dN7D3bJuL8aNubMDcWjPYiIAGHfcW
         G44lpypsU9weSQ9eNqjX0WnPdqqc5LoaGjJqhtxaAg93n2w/AkyYHgGyJV8KO4I+Q9SG
         E9pQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEbVAAzJ2VyMobfJdc9LyGofMzPf9kEvanNKieh7/+dqF0RJsuyuZxLpwLVlYRUOBLFXlsINaBp@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9CpcWWidsMjEIfvaaBoj1Mh+8jNGbDkE/92aWd6hfUfJFaxrP5
	hYfwv8hzx2Gv3/DFO0N9n6QjCXCIR+3qMOGZap6/3qFe/1jD2bYluOOV
X-Gm-Gg: AZFdTZeaGDX6hxL5GbVczuyh71/y5n8V19VNOxbXoV7Pk7TZ2R4ZyzlIaf6Dt1tz7+B
	mPmB1FSVmhXC3DgjpS6XX51KduMUdItSzR6pNgXyqsr7JqPf89eSB32SZe7wL1eUdyadp858u/j
	0Uxg5ztIhjQu1YcROCzdw5xsrCfwMgxUX9e7RtbvQVsAKX27KmNmYn4Hi7WVCH0/ONh/Zbv/h4T
	zqt55iLKN8udoKOFxSe9b+gNaO7pJy1L1st0yCwj7rW2gWlcQapNlhb4cCdnjib0byGu9L3JX2i
	KS1eXNOAQaPXKKCcyLbTIh4F5fOWyKWzhaIFKBgYoJ8c4oiKKKTt72rexhxXya4HBI9vkeDYV5/
	BOik2RW+A7wqdi5Cd5nydPRHj9SCI+2Ru7xyB9TlCiOMlBtY+2E2zM+OYx3DSgKLHzRlHebOKXT
	buOTjkyubroRrrcI7ycAQeKKYnd6XLtQSA+D/NLOoc7hHj9Dx3FmhnRHMCCrcylZT2Bo9KJgArS
	3ImkYkEnBm8tol7pTFaDPL55p/lHwh8DnF1+JOD3EYVbtUvB/vMOUp2mWEC9MD3GKE2uhAa3La7
	ryj9jOLebmecBBXaAayjrm64TbZ+SQ9RvxAn99cWNeBcaFUI0CJFfN0qpxGaDZgsXdCQMRmvMMs
	rJNUAMg==
X-Received: by 2002:a05:600c:540e:b0:4bc:39f8:eaee with SMTP id
 5b1f17b1804b1-4bd8c100c77mr1572195e9.3.1797287068374;
        Mon, 14 Dec 2026 14:24:28 -0800 (PST)
Received: from alienfox ([2a00:f29:260:a91:a2ac:c1db:ffac:4])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897ce769sm38855475e9.15.2026.12.14.14.24.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:24:28 -0800 (PST)
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
Date: Tue, 15 Dec 2026 02:23:17 +0400
Message-ID: <20261214222318.17420-2-mohamedahmedegypt2001@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214222318.17420-1-mohamedahmedegypt2001@gmail.com>
References: <20261214222318.17420-1-mohamedahmedegypt2001@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: AZ7BSGR4JS4LYTNMM7NCBEQWQYRUL4NT
X-Message-ID-Hash: AZ7BSGR4JS4LYTNMM7NCBEQWQYRUL4NT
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/AZ7BSGR4JS4LYTNMM7NCBEQWQYRUL4NT/>
Archived-At: 
 <https://lore.freedesktop.org/20261214222318.17420-2-mohamedahmedegypt2001@gmail.com/>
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

Commit 4ffab70118f removed the overlapping UC- ioremap() on BAR2 page 0
so the BAR2 io_mapping is now write-combining.

WC memory allows speculative CPU reads such as hardware prefetching
across page boundaries, which can now happen during runtime suspend.
Because nvkm_vmm_boot() leaves unmapped BAR2 PTEs invalid and unmapping
restores them to invalid, reads into adjacent unmapped BAR2 pages trigger
fatal BAR2 PRI MMU faults on GSP-RM.

Match OpenRM's virtual BAR2 setup by initializing bootstrapped BAR2 PTEs
as sparse on MMUs supporting NVKM_VMM_PAGE_SPARSE (GM200+) and restoring
unmapped BAR2 PTEs to sparse instead of invalid.

Fixes: 4ffab70118f ("drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping")
Reported-by: Ramon Meireles da Silva <ramon.meireles32@gmail.com>
Closes: https://lore.kernel.org/nouveau/CAN-h+BK7BQqChriPBuq4dwcYq3wiSLLRTTcyuvnLZZT4LjT=Sw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
index 190c082b12c8..ac4625936ec7 100644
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
@@ -1948,7 +1954,13 @@ nvkm_vmm_boot(struct nvkm_vmm *vmm)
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
 
-- 
2.56.1

