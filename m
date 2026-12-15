Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883AA606A31D
	for <nouveau@archiver.kernel.org>; Tue, 15 Dec 2026 13:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b=svUcmIap
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 74E8E10FEFE;
	Tue, 15 Dec 2026 13:25:29 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 85A5D406F5;
	Tue, 15 Dec 2026 13:25:20 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797341120;
 b=s1aYL67lgK5Rro2iWWfcbKrHjaTNb0jq7VuopBO1SyYQt21PfuDqopBZ2CPGnZCt4LtKJ
 QR2BVvh5vNnw3ysYLskeobMSVN1M4i/goCPEHIWKmzANS1jtXBz1A85zvWMAB8rO0ONKi0U
 eJJJgVBPmNmOQa9IulPKuXwzNJfylg37abBAKDPgY3Ah7403OafMFz9Wo7gswKh301T6yPq
 ITABOjefNw3ecVqvKc9Abkh22h4/duett7nPpFLohrCOpJynKO9vhtufJgjtYpNuBpLaH6w
 cJz4iEQve74ZRRAohJJ1f0lCObqgiEJOCDFw4iix/4ohRmBEpg+POaAsHjAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797341120; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=asPuktblQg2FN2HCSxthX04hA8uVEor75UPg8s0htIw=;
 b=uzWdWbgiaQ0CF+b/gE668y2r6uc2Njbvj+qSLn6/XQgzrrSgkZU4gfJ4RNGqQDxL/e0Tm
 EVEZTCtlJDw6gSJPzNUByfV9P7vF4U/9abHphwW/G+hu5a/cEiBzKDklhxxuK2vYE5kFq4a
 7Mj1uM6ywBlcWeaCT6g2MMgRTfSXZ2idY3uCNhBFiKqQcektnTYMrFtcvt8oEmEqmVtfLmZ
 GHtTY2m62z7AtWimvV+KuQTTNnDmL564XxNFaO4jpKYez2HC4v7UXgTes3EiShcRss3DIf8
 CtCEEs0pr0mfElHH9FxgYdYvDJRVB4YKDzPT7laOnTMkbriQzaSAZcTCEYhg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=yandex.com;
 arc=none;
 dmarc=pass header.from=yandex.com policy.dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=yandex.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=yandex.com policy.dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 6415F40192
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 13:25:17 +0000 (UTC)
Received: from forward204a.mail.yandex.net (forward204a.mail.yandex.net
 [178.154.239.89])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2F4BC10E8AD;
	Tue, 15 Dec 2026 13:25:12 +0000 (UTC)
Received: from forward105a.mail.yandex.net (forward105a.mail.yandex.net
 [IPv6:2a02:6b8:c0e:500:1:45:d181:d105])
	by forward204a.mail.yandex.net (postfix) with ESMTPS id C780782061;
	Tue, 15 Dec 2026 16:25:09 +0300 (MSK)
Received: from mail-nwsmtp-smtp-production-main-84 (unknown)
	by forward105a.mail.yandex.net (postfix) with ESMTPS id 75C13147E11;
	Tue, 15 Dec 2026 16:25:06 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-84 with ESMTPSA id
 tOYI4BGXK4Y0-wcXGaqu1;
	Tue, 15 Dec 2026 16:25:05 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.com; s=mail;
	t=1797341105; bh=asPuktblQg2FN2HCSxthX04hA8uVEor75UPg8s0htIw=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=svUcmIapXp2TrDNff6NXacCjgYolkr+yhlMbv4uSwjmkcSgcw3BzoN2aRF775Wkr2
	 M8iz9I7OMMuK6fvseVlkVpjRwp32pDVP+l3OicA6G22E+meJX7FcWQy51mbycT9iwN
	 WtVEDEvm+aniap/Qhdalbckp494MK817i/Fql2cI=
From: Alex <xnderv@yandex.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 1/2] drm/nouveau/pmu: propagate errors sending MEMX_MSG_EXEC
Date: Tue, 15 Dec 2026 16:24:54 +0300
Message-ID: <20261215132447.5f503a90-1-xnderv@yandex.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: NGP2PYC246M6MVONYOJQC62GOFZQE4HR
X-Message-ID-Hash: NGP2PYC246M6MVONYOJQC62GOFZQE4HR
X-MailFrom: xnderv@yandex.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Francesco Magazzu <postadelmaga@gmail.com>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, xnderv@yandex.com
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/NGP2PYC246M6MVONYOJQC62GOFZQE4HR/>
Archived-At: 
 <https://lore.freedesktop.org/20261215132447.5f503a90-1-xnderv@yandex.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the PMU command FIFO stays full, gt215_pmu_send() returns -EBUSY
without queuing the request or filling in the reply. nvkm_memx_fini()
ignores the error, may log uninitialized reply data and returns success.

Check the send result before using the reply. Free the script on all
paths and return the error to the caller. Discarding a script without
executing it still returns zero.

Fixes: ff4b42c7532e ("drm/nouveau/pwr: initial implementation")
Signed-off-by: Alex <xnderv@yandex.com>
---
OpenAI Codex helped trace the error and prepare the change and a
standalone C test. The test injected -EBUSY at the PMU send call
with hardware access stubbed out. No GPU fault was induced.

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/memx.c b/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/memx.c
index cdbadb5b71d7..f9a9a5954107 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/memx.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/memx.c
@@ -76,6 +76,7 @@ nvkm_memx_fini(struct nvkm_memx **pmemx, bool exec)
 	struct nvkm_subdev *subdev = &pmu->subdev;
 	struct nvkm_device *device = subdev->device;
 	u32 finish, reply[2];
+	int ret = 0;
 
 	/* flush the cache... */
 	memx_out(memx);
@@ -86,14 +87,18 @@ nvkm_memx_fini(struct nvkm_memx **pmemx, bool exec)
 
 	/* call MEMX process to execute the script, and wait for reply */
 	if (exec) {
-		nvkm_pmu_send(pmu, reply, PROC_MEMX, MEMX_MSG_EXEC,
-			      memx->base, finish);
+		ret = nvkm_pmu_send(pmu, reply, PROC_MEMX, MEMX_MSG_EXEC,
+				    memx->base, finish);
+		if (ret)
+			goto out_free;
+
 		nvkm_debug(subdev, "Exec took %uns, PMU_IN %08x\n",
 			   reply[0], reply[1]);
 	}
 
+out_free:
 	kfree(memx);
-	return 0;
+	return ret;
 }
 
 void
