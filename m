Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2230C606A333
	for <nouveau@archiver.kernel.org>; Thu,  3 Dec 2026 17:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IzzE18Cp
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0A618112ABB;
	Thu,  3 Dec 2026 17:28:20 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 21712404A4;
	Thu, 03 Dec 2026 17:28:18 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796318897;
 b=DE4wj9R4joVIhLcPSLznADJJzoMRBB3HBDyMSGDW+FlR+PYCcmNnPY53YnjErp54V6oAb
 WDftU14hK1XeDY9M9XacXY33/aWepskZBYpmVOI2q/CodV/on36Du001dKM4YWBNBDCV1H0
 QRaaGsnytyawVaC0ybH/yJeTiRpAnujE7UGAAqnJq9p3F9G/egcmnxqQ8wbv95GZNS7x0VG
 mwtoafIoHJS7xn46davE4Ios9q/sa5+v1NR95nlC7TiBKFzcB+8sXLTRru+WeYQRRgRJVIO
 /oHIUzDpWZiM9SpGYYXjaMuYZggOIC8V37SJR2Ush0PSf+UjKvt9BuT3arUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796318897; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=DhsKLmn7JIRmSZGErPbt64SdVu8HMEFq1iyVK7RR6wo=;
 b=oP3Zwa7CRACcJEy5c91tSk59rDpS6xkWNRHT4G+2KHoOJSyohlAziVTACzMK863yyJ0d+
 8WZi/tEsBrbdYBMHYvTDfqRymNJ1lcQ1u4WLTj+Zo6+yCauLMhQ4V4fFfycsDy2a1shrDKg
 zNty/ZY5LmLHFVEXhIrlQVnhILJ6ibwGa2e4zxNYp4Qqwsr91a0SR5KPQwVvWZKax6oBDj3
 bhu1z580SjA5gLlayttBg8daYd7t7DpsHS+OpDd1c04hviC0g3NpDg6c1oJZetPQrMOJyH0
 3GWS+0QB9AYFeQcjcMEDe790m3LKJfzZ8oaRV68oFaZfN2QVBr0BTCZs0u8Q==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=google.com;
 arc=none;
 dmarc=pass header.from=google.com policy.dmarc=reject
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=google.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=google.com
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id E64134039C
	for <nouveau@lists.freedesktop.org>; Thu, 03 Dec 2026 17:28:15 +0000 (UTC)
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E0AFD112AB0
	for <nouveau@lists.freedesktop.org>; Thu,  3 Dec 2026 17:28:10 +0000 (UTC)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38531c1a566so17968207eec.1
        for <nouveau@lists.freedesktop.org>;
 Thu, 03 Dec 2026 09:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318890; x=1796923690;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DhsKLmn7JIRmSZGErPbt64SdVu8HMEFq1iyVK7RR6wo=;
        b=IzzE18CplVyEs9xTqDCM6Ac2OTNC2BIp3vWGApojZXVj4TtGp7J8GftPYTSvYyi8Lm
         UggMP3y9FwS9kN+jD8D9te13i9MorhstanX87y3cJyLpOjZ/n19av1cEiznRCwb6kO7K
         llIoQBLLWDlrKcU6e48mBKtuNEfUE615rauYMDxY5fqtyhlzB3EeLWbgu35w0XKWFeCZ
         ISBbys13b4YkiKf2/b1cIZM2by5TQuoyPjHcFqUsiQ64MXy4ygJCSQerK5BA6cMOTb9A
         XHwLUX8OE/7zhifIh/j/cM6D3bbih29g3Ps3IKw6n9Yogysa2kTcBvjuwh6IKevP8iSb
         9j7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318890; x=1796923690;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DhsKLmn7JIRmSZGErPbt64SdVu8HMEFq1iyVK7RR6wo=;
        b=ARNJIKz0Nlyrg5nYa1RUdOYpjEKW8lmXpY6/CKgKmLFSOyDLhfiPLKfGUlUhtjpjfT
         RMbHcylr9cPBz84eShe2lNqtsdxrA3jCsumr/mJFpBcQJcFTL0nMmqhNmyF52G4LYUhj
         joF76q+zKZmTWX7+B6H18pfQYUj3XEVf2xoQvH0rulSWe/SxYFbMPrQcOWGRFwMnbyXa
         ZrGbXB66tB8gYPDZZBQitVbBdO2FgZJM9lDXJD/uwkZytW3f4Ks8IW3XqrlKvNYyUU9S
         G6M455GFxKGO6mGnFGzFypHTIrWb05rGQTSADFCTprGC8jBML51M17r0uV/Ekxl8IiFC
         VXVQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFBPa8zaYGFEHHX/dbIppYctkRnNBckpbbzR25cZlS6VBjGzumFfDwbEK0Lc2NUP4qKLOs5P9a4@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+kEgFPfz5UVx8qnQkJwkcAngJFq4HS4EJxUzsXyr3PU8YN8ml/
	Jurn5n96YRl8WU71xDB6Oe5Vnjik3g1k0IuzVj2CP1y0QK8pHUgXnxwZ9xz3CZIKua97Ibn5AdE
	imosvEzFReg==
X-Received: from dybme3.prod.google.com
 ([2002:a05:7301:1883:b0:381:fb4c:34e1])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:d941:b0:381:3a24:1be2
 with SMTP id 5a478bee46e88-3856fd5d566mr45504725eec.13.1796318875089; Thu, 03
 Dec 2026 09:27:55 -0800 (PST)
Date: Thu,  3 Dec 2026 09:27:41 -0800
In-Reply-To: <20261203172742.470932-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203172742.470932-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203172742.470932-3-irogers@google.com>
Subject: [PATCH v2 2/3] drm/nouveau: Fix error cleanup in
 nouveau_connector_create()
 default case
From: Ian Rogers <irogers@google.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Content-Type: text/plain; charset="UTF-8"
Message-ID-Hash: GH6PD7GOZZHO3IB62XSZ5DF67A6ZVXLE
X-Message-ID-Hash: GH6PD7GOZZHO3IB62XSZ5DF67A6ZVXLE
X-MailFrom: 
 3m6YRawcKB44096yw9Ay66y3w.u6456CDwsC30ABA.x9wwvwA2B67.69y@flex--irogers.bounces.google.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Lyude Paul <lyude.paul@maintainer.cc>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>,
 Ian Rogers <irogers@google.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/GH6PD7GOZZHO3IB62XSZ5DF67A6ZVXLE/>
Archived-At: 
 <https://lore.freedesktop.org/20261203172742.470932-3-irogers@google.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In nouveau_connector_create(), the default branch of the connector-type
switch returns NULL without destroying nv_connector->conn or freeing
nv_connector. Both callers (nv50_display_create() and
nv04_display_create()) only check IS_ERR(connector) and immediately
dereference connector on a NULL return.

Clean up nv_connector->conn and free nv_connector before returning
ERR_PTR(-EINVAL).

Found by code inspection while reviewing Clang's -Wswitch-enum warning
in nouveau_connector_create(); Gemini helped draft the patch and commit
message. Compile-tested on nouveau_connector.o with LLVM=1 W=1
(-Werror); not runtime-tested on NVIDIA GPU hardware.

Fixes: 8b7d92cad953 ("drm/nouveau/kms/nv50-: create connectors based on nvkm info")
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Split out from v1 patch 1/2 (Lyude Paul).
    
    v1: https://lore.kernel.org/r/f0db7ca640d19d1021b4031b08be426532425095.1795106937.git.irogers@google.com

 drivers/gpu/drm/nouveau/nouveau_connector.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c b/drivers/gpu/drm/nouveau/nouveau_connector.c
index d71a920f0a3d..1e2ce2b46ad4 100644
--- a/drivers/gpu/drm/nouveau/nouveau_connector.c
+++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
@@ -1404,7 +1404,9 @@ nouveau_connector_create(struct drm_device *dev, int index)
 		case NVIF_CONN_HDMI     : type = DCB_CONNECTOR_HDMI_0; break;
 		default:
 			WARN_ON(1);
-			return NULL;
+			nvif_conn_dtor(&nv_connector->conn);
+			kfree(nv_connector);
+			return ERR_PTR(-EINVAL);
 		}
 
 		nv_connector->type = type;
-- 
2.56.1.911.g883d8bcb20-goog

