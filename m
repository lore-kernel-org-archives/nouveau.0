Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42EC8606A31A
	for <nouveau@archiver.kernel.org>; Sun, 27 Dec 2026 10:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oj+MB9AS
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A382F10E881;
	Sun, 27 Dec 2026 10:28:34 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 8848E40682;
	Sun, 27 Dec 2026 10:28:29 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798367309;
 b=sSd8o/8uPCZfPJxGe2CYZTDAcNQjWGZy5F7DbxIRNkuDSDcD6dxaxs2WOQ/ExnlnpK28S
 N8flEAC0sF9nwo9NUTWoGNC4NvEMy84P4oNHZn+Qgx2kXW0NIybfbFPG7sLTgcejgsU8DC1
 Jh8CtDdtTDYdn/AWNihQbzA6aiq9cWvTequwlVx1Pb6yQRLuJRtSb1VEDLUeC+AQ44dzCg/
 eBDcCJetBs7okfax3l2d5tIyrmVZT3LfkXqFAPXDVUWVLgSVOLvn7KfTH4IE5GWOPcfKyb6
 SUjWarexPfE7rk1DYBOtaE/Ryd6K070P4icKLoGsIzCGLDzNWQzRNapVE7fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798367309; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=ltU3xWVfw/bu9TflfjIwX1uKMXtmDnEbYB6UItBikYI=;
 b=hbXyVeZL4h7kwMOPJrCv78yMF6Y5kIWZaFIULmUqI5T6URmvmLcxkTEMntuXYUkKZ5TBe
 v8c4ju3iS94E5C/JYB7fQhmyvX0fzmDWQlwgdLlhydriOE1FjhumSB+JKs4GTT0sHy3mA21
 nQPiYdSlbu0ZgYEXc5NMjOkvsXR79gPB6KqOX9i9tPWYN+HglPvcxgryHQJz6zKpflMQo0P
 AvBYV+vpJXRixNxQGATti81uLCx80K2eUNYL8pz933DVGRii2mxrHWO6tAnkj0MpJm33zjP
 9Vmq3hzM2LJu25A2AmfWPDA9CJfso/ZPlJwmeXCSsh6uOBAHpzuLN4oxJX5Q==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id CEF68401C5
	for <nouveau@lists.freedesktop.org>; Sun, 27 Dec 2026 10:28:27 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
	by gabe.freedesktop.org (Postfix) with ESMTPS id BE95810E813
	for <nouveau@lists.freedesktop.org>; Sun, 27 Dec 2026 10:28:22 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso2061667f8f.2
        for <nouveau@lists.freedesktop.org>;
 Sun, 27 Dec 2026 02:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367301; x=1798972101;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ltU3xWVfw/bu9TflfjIwX1uKMXtmDnEbYB6UItBikYI=;
        b=Oj+MB9ASA1pv20+y07GVIUsRVifcIctWQO0vrJFhAAwBJ96oz9zMczjibl6D7+KRz/
         lPgne9bTHXp9Vc4rPo/hfWjbNrs/Wc7wSj1GZFLfJnFEWi9Lczun/bVuXtHNXDf/Dt6G
         +nFPQYBkcxp9XdzSpExXgsulS0O7+VUmi+30uw48y4prxoA8oOQnZak3dHsREEjNEfhG
         Hl7O75vSmZ3dHBuILRrbi79y9g5kSOMmMR5Ni+F9t+Wr1DeHqBP9bu91uJXVu1gptwaC
         AmJUuBNBRgnRvJDPdTYJZzZP6HElRdDsDmRpowLvwO+NobHII69R/HAjGiFtNE4I9T9D
         THkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367301; x=1798972101;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ltU3xWVfw/bu9TflfjIwX1uKMXtmDnEbYB6UItBikYI=;
        b=VLxJ7BiaGKCOCU4PiSOVGBK3M/urLsCOs5Tb31CrxrZ2+J+zLdrDBFUk0fpTcu/sHb
         ac7TiLirI/IGLcFZ6Fy8BoWnZqL1fIDd6n7sYBhyMbQDVe4hZ3sOaFn32K8wThgnYxc8
         4lrfBgNcaPdzLaKkh7IcD87v+iLTugxvGsRRApuzDXooDuygIm3wD0JPZxgCVaurXna1
         pV4UmAhK1n1MYdouDNKChN5YGegQWUJRwoqqgno6ls+GNxa/GuYGW6IkHUeXNeQYDP6y
         pW1oxT18OMwPSGS17CT1YdDgydBrudpRucN1QJzGvoT4zcfBvJyMD06tJcNJ3t4okCSr
         Ho3A==
X-Gm-Message-State: AB4q+uEXmbgt1MmGwBM9wBTIOmSnIcYQnURjI1HFfKsz/yjkLU9/w6OB
	c8Ln7Ig3tUPN+t/MYz/ruW8UpCJw0kIhvVRhqm+iU5QdgvYAJ16kzoCp
X-Gm-Gg: AZFdTZd6elWXWJy0bhXSsczVAzglWvzqyF/4V28l5j50QaZ178FSW/b+ChBgVzuIDD2
	PUKy/yoUnbbQyrpeBFOJ96LYSyaHQefTkgw7IivivlFS/infNArAn4V1eSoP9kZoISDBjgDGiKO
	O92GMoCi+bYkFWmYfy7Xb6qQj61tcp1bWgA0ZyP34vBfwmMpl6yBBIol4+GouSceeQSWlspj8pT
	g9UTwpevrXwLqPj3rspmHiNI7pCqjGp3JrRzIJoTe1dU15iyLJ4uRRxp0RfsHW+7dAZEquz+w8Q
	MSLNnpgzgw1lc/mKUOkcHCOPeJzh/gMBpTUeodoCdowpoBmlLOp1piY3S1qkFwVY1WEstJ3faDi
	BF+wL8fsTDTQkK+FgIYBEkyB9+kNhxeBZJg32o3z4W867V/JBR3lz5WHRT/9HI+xA4Blb0AaYPU
	bX0TjaUbL7bHVDe4mXViF90RiloCXMgvEo/3SImsLhsXbyI5UkpFDzlCJu9z11U0DtBPjCusFZ6
	GGX1Vk72lt1hsDg6Q2fHPDR21w81+NMVYeEBiEU6e+fsrJ173I/oFTKWzeH+eRWxXLtG9XxnvfW
	hPwZrMZK/UumrdHgX7ZkSAtkIx7gLATBjfnGYQ==
X-Received: by 2002:a05:6000:24ca:b0:4a8:647c:f965 with SMTP id
 ffacd0b85a97d-4effe7bd1edmr25283252f8f.41.1798367301100;
        Sun, 27 Dec 2026 02:28:21 -0800 (PST)
Received: from fedora ([2a02:587:201e:ce00:efa8:cae3:b27d:ee5])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d3asm54379273f8f.40.2026.12.27.02.28.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:28:20 -0800 (PST)
From: George Karagounis <taterraster@gmail.com>
X-Google-Original-From: George Karagounis <mail@taterr.org>
To: dri-devel@lists.freedesktop.org,
	Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>,
	Inki Dae <inki.dae@samsung.com>
Subject: [PATCH v2 0/2] drm: Replace deprecated create_singlethread_workqueue
Date: Sun, 27 Dec 2026 12:28:05 +0200
Message-ID: <20261227102805.8134-1-mail@taterr.org>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 7GQH7Q5GP3N55U4GHSUWXNQ7XECSCVAF
X-Message-ID-Hash: 7GQH7Q5GP3N55U4GHSUWXNQ7XECSCVAF
X-MailFrom: taterraster@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: nouveau@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org,
 Simona Vetter <simona@ffwll.ch>, mail@taterr.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/7GQH7Q5GP3N55U4GHSUWXNQ7XECSCVAF/>
Archived-At: 
 <https://lore.freedesktop.org/20261227102805.8134-1-mail@taterr.org/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v2:
- Preserve WQ_MEM_RECLAIM in both drivers. create_singlethread_workqueue()
  passes it, so dropping it was a behavioural change, not a conversion.
  Sashiko review flagged the nouveau case: disp->super.wq is on the modeset
  fence path and removing the rescuer risks deadlock under memory pressure.
- Correct the nouveau commit message: disp->super.wq runs modeset supervisor
  handlers, not hotplug (hotplug uses drm->hpd_work).

No functional change intended in either patch.

George Karagounis (2):
  drm/nouveau: Replace create_singlethread_workqueue with
    alloc_ordered_workqueue
  drm/exynos: g2d: Replace create_singlethread_workqueue with
    alloc_ordered_workqueue

 drivers/gpu/drm/exynos/exynos_drm_g2d.c         | 2 +-
 drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

-- 
2.98.0

