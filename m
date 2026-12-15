Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F41606A31D
	for <nouveau@archiver.kernel.org>; Tue, 15 Dec 2026 19:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzZWuKk8
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3DD9611228D;
	Tue, 15 Dec 2026 19:33:31 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 202A240705;
	Tue, 15 Dec 2026 19:33:29 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797363208;
 b=Q4Pet99mjM8CoryQJKJRRhC9XFZiG5j/wKvRM2QKMgvbiLTvJ1wmazSU5Yma5dlQuhOMC
 qDLzm1K0e7N7idhCDua6UGu+Ogj630yBhTUw71gk1Sq1bCRl+HZG2J/E2srgfzcEechNr13
 QHP9ktspGRkFxF0oo9Hc5qE0n/M4+/qwLFzhlaj1KT+v5cGGf6Jo1pZ3L0DLSvH7Gi+bO+P
 9scSU4ZAAUoyJiu+Gw5lLebUt6NMRu3opPU0oSI/Ur+YR0ceI15HC9FqFBovepYhIjrTN5X
 657WRGxspMd8QQ1xVvkJW3KPHCDs6LfX579aSsetfqdLPzcCTtiOg2AEfwFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797363208; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=7btF7Sf8tL104kRENo1QsupqMbXf2Cy6ofYU7AjBpmY=;
 b=DVLtY0o8rvUL4nt2S3KBGveNhHu6XDYqDhpv7SrNkb/jbJGn8C2lCEPhT99AMJZyqMy1m
 J+9P0XtkE3I35sx7t7BAwJ5W9JZumMCCX44u2oRW3W6q52iyKOowQX3IizVMUskXR1pq+H8
 mClxMF0PKQCP6CanPKttNo0Azf83ZHZb7+cXJtn+OWQWLDg+P6BFL4ONCENgfmRa8iSsC1X
 lJx1GkDYLOW8NfHYvNtcW4LWTyyWHK0ZvczassXxXJBk/6M0ugNCbB+nmBLZz4WajN//HJP
 RPSozYyVWUTg2FeKh+eXGerMmh1iS+nDYqOOdmbtptg8AnW4M26cHOejC+2Q==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id DB1D1402E9
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 19:33:26 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D20D011226E
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 19:33:21 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so11437035e9.3
        for <nouveau@lists.freedesktop.org>;
 Tue, 15 Dec 2026 11:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797363200; x=1797968000;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7btF7Sf8tL104kRENo1QsupqMbXf2Cy6ofYU7AjBpmY=;
        b=uzZWuKk8epdqOWySpWmhnt/U2qg6B2gaIhyy6P170ccgRXhv7LVI1Uo5OhI5JCShnw
         EWgUw8loNUHBlzoS8hwch/sig3LLSUNV0UiKccxCd0C0+J5BW63dNoEVzkM6tSdW7ytn
         aavmOHBqencktinaLi5lekbakgrN9LTZ2Wa8nd+i1/qBuWLNF20dnbAXqU2M53AZi350
         bZ8tu2JUuKAeR8J8W/e8qlt6PR/R36/ISiFCjDECXjFUOItkLG3FsE7shvRFFnha/Umd
         Cxd76Ryl5UMzXHM+NTsucJCdCOFaRkgtoY3PPVh3pmlm5NxCm2G9QFBTwENwEFjDisDm
         oB2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363200; x=1797968000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7btF7Sf8tL104kRENo1QsupqMbXf2Cy6ofYU7AjBpmY=;
        b=C+aLouB2+pLxqdYplpBsdWR6Afab39koAfvfnm8Za6I7raljhbWfgNSfPiXBponcAE
         V0lMi2+8TQS7Ea7WwGmLkfUaJjUvb0y0mWuSR0ZTIrD1PznaX2PjTTlFGCVfcs+AAMdB
         BBqDM+Jn5TFvgBXbIlXWzMi3bU59Ha7DwoiSvY4bj8umSSKu8IrvWkNfp2ycwQrOc5Ws
         yBHQv7yvq210RKJ4NTDBZiVSYbMSgtWeSGJ75kcRjNFGnVx4zScEz7eMGATtynGMVHXD
         vYFCHYoQWlXhBR8ZlFhgne9pMlaKAWYW+glVIIq/FtpAgAmuQHo7vVGh2J8AdCaip3X1
         RYIA==
X-Forwarded-Encrypted: i=1;
 AL+hErGJTvaxjhOsdf9oXM5yCfKlb5TAz4NbJ1f5+PGppanzqTgSb+ibx9CcluTKxO+Rnmd7gW0ifQ6k@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFVQu21z5h5AFLXIE8sWi1/XOwGRl33410uiRMsKAZwUn/wMGrJ
	OSepZmgy/5ReKMN7bi4pTYgQAAQI3dNXVtYfXUsaYHLoVaDUTP17fb7o
X-Gm-Gg: AZFdTZdadH0LlXl7DHdD2of3GfcKryeMnZz1rlpj7s/hzKOfArq+f2wfUGJtZoUr5IB
	YiMzcFjmweHr5tR3Bp7xUIINjNbldkihGMrLBwAk1+plH0iLMehmo1nKud51C0D0qb8Pv7K6kVM
	BSzpaSmsyncoOh6mziB5hYCPBk8nVY9/ttads4C6OxkbxniPteRaCftQfPmdDxOP6/Sk6KCypAB
	cCGJwXO4pv4d/p0g6S8b3RCuwW0NfpjwJLU1GOoyGqiNqMGJ5tSIiLCIYRs4CpuuoqofDU2O2DF
	v9cphX2GWYEN5DjBH4/n9Vhqf7IKHRO9awVOAvG0Ozy5icY3PMTmbvymHoCdHek6fBRGdNEl9+7
	qkETiPzV5hDL0W+TfJ+CkQTGJkQSmhp66AnJm3f2TVdJxdcbA+/l+ObcA/W5YVoyEMkAtHQ1moR
	uXIU+EIRTQXZInMejRnGpmkSvbPirCYsMUjqhRGq6yMO8D6QIG+FXStZ9kFJ/OrfYuysqRPzP9k
	QO6hZ0f3opCPyWfYEaAnjV8KBQZI7d4WxkK2c62zWbx6odQI0EmwQJYFnrO7+M8gRThNh1alm+H
	SZzn2GzUZpGlFnGF+W/xFIvuEbJ+e7Vuw4CJNZ0MXm+kCz97upf1bfq47O1LDW9I2Q==
X-Received: by 2002:a05:600c:4f0b:b0:4bc:67b9:d1f2 with SMTP id
 5b1f17b1804b1-4bd92cb3458mr5934465e9.1.1797363200186;
        Tue, 15 Dec 2026 11:33:20 -0800 (PST)
Received: from alienfox ([87.201.31.233])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5d4cdsm424652f8f.31.2026.12.15.11.33.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:33:20 -0800 (PST)
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
To: linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] drm/nouveau/bar: order BAR2 WC writes before the
 GSP-RM flush read
Date: Tue, 15 Dec 2026 23:32:27 +0400
Message-ID: <20261215193227.60877-4-mohamedahmedegypt2001@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
References: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: NC42JC3ZJHL4YZOXEAIKRZ2AOB25L2UG
X-Message-ID-Hash: NC42JC3ZJHL4YZOXEAIKRZ2AOB25L2UG
X-MailFrom: mohamedahmedegypt2001@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Mary Guillemard <mary@mary.zone>, nouveau@lists.freedesktop.org,
 Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>, stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/NC42JC3ZJHL4YZOXEAIKRZ2AOB25L2UG/>
Archived-At: 
 <https://lore.freedesktop.org/20261215193227.60877-4-mohamedahmedegypt2001@gmail.com/>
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

With BAR2 mapped write-combining, both BAR2 data writes and the
bar->flushBAR2 read in r535_bar_flush() target WC memory. Callers such
as nv50_instobj_release() only issue wmb() before nvkm_bar_flush(),
which orders stores against stores and does not prevent the WC flush
read from issuing ahead of prior WC writes.

Issue mb() before the flush read in r535_bar_flush() so prior BAR2
writes drain before the read is issued.

Fixes: 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
index 4aa347da9b88..a2ade31f055d 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
@@ -44,6 +44,10 @@ r535_bar_flush(struct nvkm_bar *bar)
 		return;
 	}
 
+	/* Ensure prior WC BAR2 writes leave the CPU write-combining buffers
+	 * before the WC flush read is issued. wmb() only orders stores.
+	 */
+	mb();
 	ioread32_native(bar->flushBAR2);
 }
 
-- 
2.56.1

