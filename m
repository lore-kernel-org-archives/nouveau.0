Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60734606A325
	for <nouveau@archiver.kernel.org>; Sun, 29 Nov 2026 07:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izT5zK/F
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4BAD210E4EF;
	Sun, 29 Nov 2026 07:28:00 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 3660C4046B;
	Sun, 29 Nov 2026 07:27:55 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1795937274;
 b=hvaL9fnPBKVjsO0NcdEUzcyeiEfge1i3F6x+gbW/Ei/61a1KjV91WJiyhX4wtSdpWvncM
 XtJaeqjCm7Dpry1hiplVNs/p+6cF+eiFVCYI4bgGmz498M+uZVKKQ2qUSdV6b4sRL6k7gSG
 uKFmdNcNDchreDyaP9vGzWZzpynH9AhrV6SKE5gnAXe5f/4W+jqEmLnl0i+rJNUs4h0Mvqy
 vw1QlOSs3rjHO3qpJucOvZXa/hrEa9Ng2Cqis6V9EdL/yAtqBFZ9518SFaaTgj5adqfmbFN
 HQB06tzYqqG9yhuakU7LPLTfrUkUEIhgbP92+PKDJnCsw+9X4m62ZpJlWQsg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1795937274; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=0CDrCn9tzwVDry50m3nvlT1nRd1EibMUOWlkwZaBkFI=;
 b=bFQssWWexIztUdMl9r04FiMEhr+C1XPew0um1Hje0iUXe70vGq5EXm0zwvERvIBbuKCAl
 jTIUUJ9VTJZ/5k+ELDLunlFjXBHYZTG064lyKuh3+ijLYGRxqby/T9omS99hv4MYBTaPl/0
 VI6YX7CKTSG9svk307KRpYWVVESv3xvctIyC++tEBBBh2FnL63pAPrzKHz0maDtNgc/EGSt
 130J4x6kKQlUZFAdbPUiJI+4HNEBAzbBhqbFbNXnE+yF36EGKO6X/Rklty8rs9YmueSAhrs
 guSdyj0f1ys2zNhvFkC92zZX8eC/EgVcfjqdsRuiFL8Fx8pLmdIKj+gqSrPw==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 08F1D4015C
	for <nouveau@lists.freedesktop.org>; Sun, 29 Nov 2026 07:27:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D165A10E337;
	Sun, 29 Nov 2026 07:27:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A793F60DF2;
	Sun, 29 Nov 2026 07:27:45 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937265;
	b=gre+0fzEbiYTE9vIuKt0TyUlda0V/Ns501SxRtYBt9aLydT9W4K905vDPctP1ZpA2/aM
	 tJoi8wW+7F+gBNLhdG+iXjSatNPCpuuWZ8W1DjJa+55SxFnArE7Fbad69b3YRb8ianuJi
	 qLx1XVnu1o6FHc7tcpg2mIrNd0aDBHMjn+7Ml0PXPhoJdmGIFXmcFaM5YRhGQtgy1SxHm
	 TA9Ua5xRsLucdaHoxatsn3HdCKYCOcd7gB8aMf1u0xvrSWip/IDWIjbvw+cbrwdwvoHWp
	 LGy7u0ujM74aA9GHa3ktUoCEOQZLIKmGcCdYW5uw22FjT+/I7wl0SEiSL8jqP0s6KRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937265;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0CDrCn9tzwVDry50m3nvlT1nRd1EibMUOWlkwZaBkFI=;
	b=2M0CmWskL0LQOum8hldxQm2Z7FCWYm3lA8g6EHk/+L8H1NLhNGf1RaQxNv3TFG/aXJ/d
	 k+w5nkDQ/R+mD8rUfuedFDbSCQUxFaNNkj7iZbTmVEUxrJ/sobn9OuI5/aLVMiJkRPY2h
	 SHXJzGesZrGneEPFJHVGFV+qZ016c3VzUKz2LAIBAMi0h7WR0Bm5aRdxAqvfxLy3iChIL
	 g847AyPGPSRPBcn5aTLZ3MKu3HPRlqhPtlhIMXasrS711JK1yzZvzUt8VqSkyjHtTl07u
	 vwqSknMzgVNsld6ioIZ4ghoGY4Y9Di1ciJcvGi/ErxpJDI16rRmByxJzD63doaBBuDw==
ARC-Authentication-Results: i=1; smtp.kernel.org;
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest
 SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C97311F000C1;
	Sun, 29 Nov 2026 07:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937265;
	bh=0CDrCn9tzwVDry50m3nvlT1nRd1EibMUOWlkwZaBkFI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=izT5zK/FsHqNc99uq73IW0kTWeqZryphnTXnv9sGjsRTqTa6hO96WEzg+6S7wIIKs
	 IH4q0HDqoyaC/oPRZa1kIyqhMIDAj5JVZ8cPNOnuQtAJhpfa0TS0COUD/7FNyPRbr8
	 xoisuntw4pNJAefgtVzHSDygHi14satHEH3nvlObRqNmOmjarI0zjsy2Ar+LmXQGuz
	 UKnDlOBORE4I5kyHiQSYMi+DGiBbQaZu+QqIqZMn3W4YPWDnuUXd2NNec7aC790XWC
	 R0VOBeyQQDWybLBoVsm140BGwElb3JqTfq5vMGOSzJbOpfwlqiEM16CPJBggI56ni0
	 5B2W3pY4fubqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 563194E390;
	Sun, 29 Nov 2026 07:27:40 +0000 (UTC)
From: Arina Kharlamova via B4 Relay
 <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:27:38 +0400
Subject: [PATCH] drm/nouveau/gsp: Set the registry value length before
 copying it
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-s2p-c18-v1-1-d4809e8f064b@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyNL3WKjAt1kQwtdAwtzk+SUFBMLoyRDJaDqgqLUtMwKsEnRsRB+cWl
 SVmpyCUi7Um0tAAf7PUlrAAAA
X-Change-ID: 20261129-s2p-c18-0874cdd482b1
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Timur Tabi <ttabi@nvidia.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937259; l=1822;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=/k/dzkmKH4NdLUIuNOjoZmUvIQ1syx6naLnCc7IJT0U=;
 b=HpcGkLV23lGMgJNGkcKXJnW3XPv1bFiJDeFDzE5husXzgyoHRRXdgU01S6IDqbHzmipyDkSRL
 hfL3lMzmawLBOFqksQ3BddCI95dskbkaYjMW6nBUnVNnxmLe8An7t/y
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Content-Transfer-Encoding: 7bit
Message-ID-Hash: CSQIZPJXYA5AO5MM332V5ZEACPH77K6T
X-Message-ID-Hash: CSQIZPJXYA5AO5MM332V5ZEACPH77K6T
X-MailFrom: devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-hardening@vger.kernel.org, stable@vger.kernel.org,
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailman-Version: 3.3.10
Precedence: list
Reply-To: arina.kharlamova@mbzuai.ac.ae
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/CSQIZPJXYA5AO5MM332V5ZEACPH77K6T/>
Archived-At: 
 <https://lore.freedesktop.org/20261129-s2p-c18-v1-1-d4809e8f064b@mbzuai.ac.ae/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

binary[] in struct registry_list_entry is annotated __counted_by(vlen),
but add_registry() copies the value into it before vlen is set, and the
entry comes from kmalloc(). With FORTIFY_SOURCE and a compiler that
supports counted_by, the memcpy() is checked against an uninitialized
length and can trigger a fortify panic for string entries given with
NVreg_RegistryDwords.

Set vlen right after the allocation.

Fixes: b58a0bc904ff ("nouveau: add command-line GSP-RM registry support")
Cc: stable@vger.kernel.org
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c
index fe590a045d70..e10e41879639 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c
@@ -426,6 +426,8 @@ static int add_registry(struct nvkm_gsp *gsp, const char *key,
 	if (!reg)
 		return -ENOMEM;
 
+	reg->vlen = length;
+
 	switch (type) {
 	case REGISTRY_TABLE_ENTRY_TYPE_DWORD:
 		reg->dword = *(const u32 *)(data);
@@ -443,7 +445,6 @@ static int add_registry(struct nvkm_gsp *gsp, const char *key,
 
 	memcpy(reg->key, key, nlen);
 	reg->klen = nlen;
-	reg->vlen = length;
 	reg->type = type;
 
 	list_add_tail(&reg->head, &gsp->registry_list);

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-c18-0874cdd482b1

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


