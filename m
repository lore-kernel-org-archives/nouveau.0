Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44497606A32E
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 15:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEV25zeL
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2A7811131CA;
	Thu, 17 Dec 2026 15:32:14 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 2683C4065F;
	Thu, 17 Dec 2026 15:32:09 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797521528;
 b=Ute85fcKig+pjXkf52CmgXe+mXjAcR+PpNvWLiia+g9DeFsLFPTdk7z+I+iCUpND83+wv
 ERd9ttWlTcgx2i2q50HRnIJxoPh0pGZX1NH3gI1tKKFMU6S31e2F4iugg4X2MnI7lCjPeGK
 v1DbyiDGqe5SbhQ58to7zhY+m2/CAIEibzL1qqv28wxD1mZL4mwNx6L6H2oEuniDjDqLzPv
 2cPgTnmgBEqrbSBrs53YjJe/3KvsaEER6Zv6TIoqjXSFtri8f2x7MvYSIGT28qZaZKe5sKh
 9FvI6e75YFCQrBnDIzIygnc0vUKQq7QlyRN6WBNSMOhHLcbWIWN3t/50IwaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797521528; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=v+TIC7hJXHboTszh3GtN1TxWKvZDDiQ0sPpJnnRcggU=;
 b=rrWs3ZBhsXYvTnxi3yWRzQcl7yZev3Ke4LgyN0vGdw+OdhBGUzNG4EJqGA6bF+XTZVaaS
 d7PEL2n0WYtWYSobcZOa2dTOwUeCa4DJ8xThQNfgIzEv0etBGWYGTMRounJdfp+ubGUyI38
 E5lo7+aOdnfPJHlfDb1zmIZ2lXqzcIiHb/CT6GX7T465X+xT7wJWCZf6iC6raJ3nCzYFria
 7PelOGzNr/lzPIfxejj1anK3nkUHK3MqcL16k83Xvi/EKQmuotMLvnCodf2eff4g7KpK64C
 6Yo3oy3R3UpNSgx5ERaFmDbFfBm7eyXRgJXxvTvdzet92kZGqo+X63EmEXMw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 5803B40384
	for <nouveau@lists.freedesktop.org>; Wed, 16 Dec 2026 11:29:45 +0000 (UTC)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com
 [74.125.82.178])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 44AEA10E2F5
	for <nouveau@lists.freedesktop.org>; Wed, 16 Dec 2026 11:29:40 +0000 (UTC)
Received: by mail-dy1-f178.google.com with SMTP id
 5a478bee46e88-33fb4680717so4583608eec.1
        for <nouveau@lists.freedesktop.org>;
 Wed, 16 Dec 2026 03:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420579; x=1798025379;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+TIC7hJXHboTszh3GtN1TxWKvZDDiQ0sPpJnnRcggU=;
        b=qEV25zeL9/zVChU9PtSYdv3QTSsBSr6OvLnkxkYkPQnqdiaMmHXkeQPHsXwMWgRpUc
         MPx6eW4TBaAdE/9Z3iaQ1Mp33dDlyI/dm4gPlnuihaGNryHFAhRXqlgWp2el3JzBRcH2
         iSZQ2jhKcpX6dy+kXofkqjhp52U1Ymd34KncDNGSwYUgicGrH4OYl/ifo5ac5hGsBuSX
         OrWOFLX2DaEeA6tn0bz5Ue6V8zST6yEnsrGY77+zbDyrZlZqzQ2MBjUf2cAng8dXRowk
         PACllwPV4sPo1Yz9Vm9bJMADvLvPYseeagFJPmtUpMjwha7sIYJPXMKTiUS69x6WRS9J
         ImBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420579; x=1798025379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+TIC7hJXHboTszh3GtN1TxWKvZDDiQ0sPpJnnRcggU=;
        b=bLnra+wWwSZsHVK6nBS9BaYrqdCoq6+P+SNDu0bLiY/R1UPgq7K+Ey170/IgBUKNkX
         bftXEhiNk1qKi7u2nmzOVIwK/f+fOX15fInIuHkMXxFArUAKqgBBj0iwyTAfhsaxYJCa
         3r8MohRjGg2rbzFjugFX5/JOW5geUEtyww/sLNCjGIXDaT93aKzsuRaJsutHwxmK7ca7
         K5GHAs1EHLWZmDaGeERvjf0dPtCv2PVoeyNSXuOqCNaRhcmhOHwIww62aEZDttD5nfFS
         WJmdfcq6g6bRsxmh5+ZoirbDomeyQ8vFNOQjAbnyTqEm1PIqmx2fSpvzRwg1smn5dH1J
         z3jw==
X-Forwarded-Encrypted: i=1;
 AL+hErGnQP6UFN7mwELO+R+W03w1R4L7imA1plCgUSN3KV3V5qZqymZyQXMxwO7ciBCUgQCadgo3h/3k@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHWeMAoHRQWHNCfXUbagAWiq1GPdC5VEADGQUUDzZB2KdnGuszi
	n4S1DVrpZK0soxfAsN0XpNkdK/LVIlNiNxx9dvTj5TSA9YCIOEjc71+qVTwwdTHa
X-Gm-Gg: AZFdTZdgmrHqQOH6LLMO1nUtc4572dL/3WQNwDJj/Dk8ZBN/PBrweV/HIoBgytgEbiP
	YXyJiW3Y+uaHAVC/ToBPxtoIAU1URVwty+U5sNcIMKrnzhtD9AZOt+Y9d+7O3qHJApLIy/KUFzl
	6Jsw5mDq885o36nHabBiqOip5V0YxSaFqPewVpAXlTydZZu3Krb7sLjrXZHUkTR2srSuJw8bDC+
	5zwj0pPHB42C6K5suFj15N9eUXiNJBHgZYqBZ6CAqHf3vtgqrBvHAjXYGNkai/m8ZIeAKPItN2b
	3Dp/7KUzwHhgIYGEkpoHLmiMxwp6asVUJRXVYXjnXsZHq/Ltj0kmM18HvH83mBUSQjnyF51RMXf
	5cMFLGHC+XyH1Oj6HiDpqBA1auXJXq+faW5JkrZyxqwE1QFkcE6/fmmNEWG35LDIIjtCEKfDNQA
	fgotQm8G5+UvjBXomkHlYARHpC3lRWhvbVvTbd7Ms5+fgM42rK0icQTlFuhZuRH6hE7Z0C0jCyx
	0gYkQ6adzKC4+Z4X7wMx+pXjXKyF0I4zheQGirgeQxHXtjxyJfXxoaeTfrckaISmcqfZhV38e2K
	Z+txRM05yMERrvk32zPX597q6EdKGBNguJ2DlhD0ZsX8E/9Pw2EYFzzBNqHBixtTNByo
X-Received: by 2002:a05:7300:72cc:b0:386:cf0c:8482 with SMTP id
 5a478bee46e88-38a577d22c0mr2315801eec.24.1797420579323;
        Wed, 16 Dec 2026 03:29:39 -0800 (PST)
Received: from fedora.taila337d.ts.net ([191.253.4.28])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a682d0sm12456865eec.27.2026.12.16.03.29.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:29:39 -0800 (PST)
From: Mateus Seiboth <mateusseiboth@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v2] drm/nouveau/kms/nv50-: Reject unaligned linear framebuffer
 pitches
Date: Wed, 16 Dec 2026 07:29:30 -0400
Message-ID: <20261216112930.2740206-1-mateusseiboth@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152402.1115225-1-mateusseiboth@gmail.com>
References: <20261215152402.1115225-1-mateusseiboth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailFrom: mateusseiboth@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: 4CSJRFNRYSUYOTQZGJAVV4WMJKNAOFSF
X-Message-ID-Hash: 4CSJRFNRYSUYOTQZGJAVV4WMJKNAOFSF
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:32:07 +0000
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/4CSJRFNRYSUYOTQZGJAVV4WMJKNAOFSF/>
Archived-At: 
 <https://lore.freedesktop.org/20261216112930.2740206-1-mateusseiboth@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The display takes the pitch of a linear surface in units of 256 bytes
on the base and overlay channels before GV100, and in units of 64 bytes
on the window channels of GV100 and later. Neither
nouveau_framebuffer_new() nor nv50_wndw_atomic_check_acquire() checks
this on NV50 and later, so an unaligned pitch is silently truncated.

On a GTX 660 (GK106) at 1680x1050, a 6784 byte XRGB8888 pitch was
programmed as 6656 bytes, shorter than the 6720 byte line. The base
channel stopped with

  nouveau 0000:01:00.0: disp: chid 1 stat 00005080 reason 5 [INVALID_STATE] mthd 0080 data 00000000 code 00000012

and every later commit failed with -EBUSY, freezing the display.

Reject such framebuffers in the atomic check of the non-cursor planes,
so that a test-only commit fails with -EINVAL and userspace can fall
back. The cursor already checks its pitch in curs507a_acquire().

Cc: stable@vger.kernel.org
Reported-by: DarkForceFREEFIRE <77143384+DarkForceFREEFIRE@users.noreply.github.com>
Link: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/340
Tested-by: DarkForceFREEFIRE <77143384+DarkForceFREEFIRE@users.noreply.github.com>
Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>
---
Changes in v2:
- Also check the 64-byte pitch of the window channels on GV100 and
  later, as pointed out by the Sashiko review.
- Shorten the commit message.

The Tested-by is from v1 on GK106; the GV100 path is not tested on
hardware.

v1: https://lore.kernel.org/all/20261215152402.1115225-1-mateusseiboth@gmail.com/

 drivers/gpu/drm/nouveau/dispnv50/wndw.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/wndw.c b/drivers/gpu/drm/nouveau/dispnv50/wndw.c
index 74eb1dfcc..42feafa27 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/wndw.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/wndw.c
@@ -309,6 +309,23 @@ nv50_wndw_atomic_check_acquire(struct nv50_wndw *wndw, bool modeset,
 			asyw->image.blocks[0] = fb->pitches[0] / 64;
 			asyw->image.pitch[0] = 0;
 		} else {
+			u32 align = 256;
+
+			/* The pitch of a linear surface is programmed in units
+			 * of 256 bytes on the base and overlay channels before
+			 * GV100 and of 64 bytes on the window channels of GV100
+			 * and later, so any other pitch would be truncated. The
+			 * cursor has its own pitch rule, see curs507a_acquire().
+			 */
+			if (nv50_disp(wndw->plane.dev)->disp->object.oclass >= GV100_DISP)
+				align = 64;
+
+			if (wndw->plane.type != DRM_PLANE_TYPE_CURSOR &&
+			    fb->pitches[0] % align) {
+				NV_ATOMIC(drm, "%s: linear pitch %u is not a multiple of %u\n",
+					  wndw->plane.name, fb->pitches[0], align);
+				return -EINVAL;
+			}
 			asyw->image.layout = NV507C_SURFACE_SET_STORAGE_MEMORY_LAYOUT_PITCH;
 			asyw->image.blockh = NV507C_SURFACE_SET_STORAGE_BLOCK_HEIGHT_ONE_GOB;
 			asyw->image.blocks[0] = 0;
-- 
2.56.1

