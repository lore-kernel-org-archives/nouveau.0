Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26634606A31D
	for <nouveau@archiver.kernel.org>; Wed,  9 Dec 2026 15:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNNYXoV1
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 1025E112403;
	Wed,  9 Dec 2026 15:58:31 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id E9DFE40670;
	Wed, 09 Dec 2026 15:58:25 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796831905;
 b=pVx/EKUrUisXHaME4Y5xYYvTD/ec70xyyW/6Rwb9VY26TkZG/j7q0mdqXa2q5vUov/5Vf
 kScgOIVrweaN/FnqbQ+22thpHF+Y2oS+4cDqekKN7D7+pQutYZD/ks2QiHSycrnMXM/66Fv
 hDhd+hut4kBbm3UaHwCW7nANfTO7zxbzoiv+WAGtDuJW2iqxKL3O54MRQLdWXZrMrTC0Dzn
 XkydrjDrx956LtZ3xWUCkPgZRcMc/PGnHUSYKXyhKnn/7qOczqzcvL3Mhv2+SyTZMsPizWE
 KTFmvMN6JocuQoCDJbep1d9OMzkovcxeCsiEgqSY5KD+8fhs9hnKi9CGoRkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796831905; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=LAB6X2Xqc+K+rIWYu3QRXnQ4czN+zPV/dxpDRPAau1c=;
 b=078/awaRjuJ7QP45JPYcgiV0HeqYZy8W8FCopsK+8FFrGFhrHy04pFyEtIsXa7l7mJoFM
 YA8RtnN810JHkYwsNKNolFGtKCqF0TJbqb8PLXSecTHpJE8SgfdIS7EOBuOgKb90tuPU+cc
 8pt6CaN+VNbjh00qKR+WcOWY+zBTBYLgd5x3JZO/JLkXGCefP2ZOaOYWxBoekGrLkdwQ1cI
 3ULQoi/+XhrXV76LTETRYAbF1IdQ5AKUxjasC2xFnXeOsRwslFFAQSoN0NWlMEox0yyMJXR
 Ep+wHFqyWLc2QQmQZjBsgx/Q8hDvWYW6nx/HwS9RyetGP4K6LRgcRFlZvKgQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 9ED1A4009A
	for <nouveau@lists.freedesktop.org>; Tue, 08 Dec 2026 10:46:56 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 8E0E510E5DF
	for <nouveau@lists.freedesktop.org>; Tue,  8 Dec 2026 10:46:51 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so8045205e9.1
        for <nouveau@lists.freedesktop.org>;
 Tue, 08 Dec 2026 02:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726810; x=1797331610;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LAB6X2Xqc+K+rIWYu3QRXnQ4czN+zPV/dxpDRPAau1c=;
        b=SNNYXoV1hkiIidDEpQIQzsZLK+oDcojdQdC7/cI654uM3dQA1BW1Z9Xq2hWTmMbNgR
         1624J/XMFSTIp45K9g5FOCWgT1ywaUNOAbrbPg4xKpIntIsCp5Ix8LlmQ0auJTbGWzX0
         4mOrW03ptaQeeYtY4+YprPpJXUOQlaB7Po8AwYEL37gI0j8v3ip4ZcqfRPcbVyAMV+2K
         VR+l10CSsN6O/N6Vc1Ovc5/02Kx8sRRazXqaDkh2ArpZQ8YXpIt1gRmUSQQ4KExzDhsh
         oWAKk7WUsCQXmMcZn0LFTD0tUMDlJfFMclTpI739RBZ6r6k+powCXs+F3DpMI1KaC2uv
         8HPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726810; x=1797331610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAB6X2Xqc+K+rIWYu3QRXnQ4czN+zPV/dxpDRPAau1c=;
        b=wWNCL+ongctQzdLy3sW6YYVeXi0qH07hdTuQa41bRuVO1+gvlpDGh0x+oyDhw+e/yU
         YBh31yzzM4yCpj/EqySQNH6wVNmCAto1H1I/s7TjDoOd7CnMGGiIACcSRivx+jr9eCcQ
         diaCVgxtID5HXFOYnzo9jnI0rHWIglaerGTDw1H0kb5Y5zrBNWroJ2pf8mKQPPm5X0rX
         d98uvWJC+97jGbdP8MVcq+X10HXp/GK4bjL9ny5bFbfxov82b+uRWV6ewCUWsT2qks9N
         zKdOABk5ur0EXIxGsXNTWSIpf1O9guazzyEMTa1raCGlC4jTqoV3NXb69an5Kf/sxeJA
         grXg==
X-Forwarded-Encrypted: i=1;
 AL+hErGnWHw/OtPds/IzydbA4Tjm7f563H61i2kXmbeEOjHVLY8zENatIAx7ItKJQWUNqxaQQ4gsGxt6@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8nzw1a0ZYiZk2GlTv++hUycrG0JBUqzc30rihrE0KHzcjtuN/Y
	v0o2H0iUd73WxMuX6SZ2Zw2X3RuIp7ZO5ltwNLBjUtNrCeoBr6kf2dei
X-Gm-Gg: AZFdTZcvl/38wfd43HTWfAQAu0FV57P2AN8YoCwmKMmRY3ZeV5Uk8mfrTo5TWuW31IH
	dx0d4eSkz2bqJZF/jXHkJk1m+vLiY4HX41kfNkB6PC2xwxw4wKD0rp6wM8+PW6NXoRXEPdhbr2j
	SmN2/EHpFj2Bc3+XQCKunTzjruXD7OdQAQlkc84W184iBaLExr5pL77xw6STz+DdEzg1FkqRN+c
	zZ20f4H4RsmgJfbeSGlHFw/mkLyynEIdzTfhtnb0mJr8TjR4DU8XLgK6nIPjiw7XflR65HnN6ab
	HoCD5LVD29oMVNkXuddqQvb1msWxSS4ruwP81nzWgQlvde+yhZMhD5s6KERJwBds7VfgzI8rOYx
	lnO3xABWyfT2EKVHHFEKUZMr55O+Pt5kOe6HO3T0kg6ATfaMD2bJ74hJQFjYTd5mRoDsuFrMuyN
	1PpwV+SgYHzlvBgZ8U3MNUZ+xjROtR+vVOUKdpzqJ5WAyuPJyW6Lm8qijqFsGtAu7YE/11mLTto
	G1zIgiJlXMaXeR+u93fzU78Je0cizCKSYtnd04TQANC0qWwJBJ1cyHcSXVEoIqcDJ7o0WAaJazX
	yUtzTCc6TxAFry/ojup6dMJw3w==
X-Received: by 2002:a05:600c:4688:b0:49e:65f2:db64 with SMTP id
 5b1f17b1804b1-4bc06bae1cdmr46091305e9.5.1796726809844;
        Tue, 08 Dec 2026 02:46:49 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07c55014sm44269725e9.2.2026.12.08.02.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:46:49 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH] drm/nouveau: fix a memory leak in r535_gsp_rpc_push()
Date: Tue,  8 Dec 2026 11:46:37 +0100
Message-ID: <20261208104637.792243-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailFrom: andrey.misyrov@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: AXITU57FFFXVXLTUHKESF2X4I2TEPYIM
X-Message-ID-Hash: AXITU57FFFXVXLTUHKESF2X4I2TEPYIM
X-Mailman-Approved-At: Wed, 09 Dec 2026 15:58:24 +0000
CC: Zhi Wang <zhiw@nvidia.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Andrey Misiurov <andrey.misyrov@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/AXITU57FFFXVXLTUHKESF2X4I2TEPYIM/>
Archived-At: 
 <https://lore.freedesktop.org/20261208104637.792243-1-andrey.misyrov@gmail.com/>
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

Since commit 9802f0a63b64 ("drm/nouveau: fix a use-after-free in
r535_gsp_rpc_push()") every fragment of a large RPC is sent as a copy,
and the caller's message is freed only if the reply is not an error.

The message is leaked if a fragment cannot be allocated or sent, or if
the reply is an error. No caller frees it: r535_gsp_cmdq_push() frees
the message it is given on both success and error, so callers treat a
pushed RPC as consumed.

kmemleak reports it when the first fragment cannot be allocated:

  unreferenced object 0xffff888141940000 (size 163840):
    comm "insmod", pid 4806, jiffies 4294989688
    backtrace (crc f2232866):
      kmemleak_alloc+0x61/0xd0
      ___kmalloc_large_node+0xc0/0x130
      __kmalloc_large_node_noprof+0x25/0x90
      ...
      __kvmalloc_node_noprof+0x54/0x210
      r535_gsp_rpc_get+0x4b/0x260 [nouveau]
      0xffffffffa78de195
      do_one_initcall+0x116/0x6b0
      do_init_module+0x266/0x810

Free the caller's message on every exit of the large RPC path.

Fixes: 9802f0a63b64 ("drm/nouveau: fix a use-after-free in r535_gsp_rpc_push()")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Found while reviewing a 6.12.y backport of 9802f0a63b64.

I do not have an NVIDIA GPU with GSP, so I tested it with a small test
module that calls r535_gsp_rpc_push() of the loaded nouveau on a fake
GSP in memory (the unnamed frame above is its init function). Tested
on a 6.12.88 debug kernel with KASAN and kmemleak. Without this patch
the message leaks in all five error cases; with it, the message is
freed once in every case and KASAN reports nothing.

 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c
index 3ca3de8..733e382 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c
@@ -685,13 +685,13 @@ r535_gsp_rpc_push(struct nvkm_gsp *gsp, void *payload,
 		/* Wait for reply. */
 		repv = r535_gsp_rpc_handle_reply(gsp, fn, policy, payload_size +
 						 sizeof(*rpc));
-		if (!IS_ERR(repv))
-			kvfree(msg);
 	} else {
 		repv = r535_gsp_rpc_send(gsp, payload, policy, gsp_rpc_len);
 	}
 
 done:
+	if (payload_size > max_payload_size)
+		kvfree(msg);
 	mutex_unlock(&gsp->cmdq.mutex);
 	return repv;
 }
-- 
2.43.7

