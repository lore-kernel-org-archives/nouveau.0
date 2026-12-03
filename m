Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27248606A32C
	for <nouveau@archiver.kernel.org>; Thu,  3 Dec 2026 17:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SWer5xfm
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 11FBB112ADE;
	Thu,  3 Dec 2026 17:28:15 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id C19F740545;
	Thu, 03 Dec 2026 17:28:08 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796318888;
 b=I/qoljqCdfZaKmxxkur5zX+heAd5d6DZnl6O87Cb5ew+McTpTTTTGwIU1/NcYglKJ2eXf
 1g6QjB+eNnsyUqD3KATuoS8gZFfyalB1lN4fqU2Cb53Rf6a6XtTuOCLr981fkMofK2mK1p7
 7pyv5NrPHzEkLK/XOz3w/0DQshuw65ATTNeXyAloTnZU2m024Qi8xRs8DG8rCNrGHYZfctX
 ONXU/71YOfkaZkBgXQB91i9ZPxf1mJzxVyZtyXmEkH+K9wMYGR5eOgZ4TtOeJWgXkbB2R66
 VsJB5mx5y2x5YoJkj8C2imLEiZ5YOGPLGCJk92pXlHHqFVlZqQTE1WqPpEhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796318888; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=7wDp5SxykF4UpOJsyXuIG7LSPBqX5HHuvN3tmX1cEcw=;
 b=UHFoMjzdh4WqubI1vGZe0rRWlfvegnV9usR/PFvJpxcClbJ6MfCGQal3woK7qWNaSzusL
 FLHTrroB1DFjPGjaYNotqJt4c+oqsU/5Py4nuA/7LzSGhXPCW/qZ97x3m9QLM3hbNbhVDvw
 ej6TntqpEf4VSwkR6lsw06HO2MdXfHOSj5M8v7JB8hXGrdYbFtRWc2Chbe2AZfG/6NCHjFm
 8/CKFkxHQt3bR0xUBPFB1/+aqoWA7MxXmTy4YnXojgdsmbKhuKq8Cmk7twJpjRZUlaKWwg2
 DjIGfqTRiK2VHnMAVqExznM4kFqG8Av4wC+501+Q1ciIJwrXlxpM8HuhPNCQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=google.com;
 arc=none;
 dmarc=pass header.from=google.com policy.dmarc=reject
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=google.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=google.com
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 059D74039C
	for <nouveau@lists.freedesktop.org>; Thu, 03 Dec 2026 17:28:06 +0000 (UTC)
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com
 [209.85.161.71])
	by gabe.freedesktop.org (Postfix) with ESMTPS id F1CB3112A6F
	for <nouveau@lists.freedesktop.org>; Thu,  3 Dec 2026 17:28:00 +0000 (UTC)
Received: by mail-oo1-f71.google.com with SMTP id
 006d021491bc7-71b270fa756so14608946eaf.1
        for <nouveau@lists.freedesktop.org>;
 Thu, 03 Dec 2026 09:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318880; x=1796923680;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wDp5SxykF4UpOJsyXuIG7LSPBqX5HHuvN3tmX1cEcw=;
        b=SWer5xfmBo0hpDdM10OglvE1ngUl4wb6ay8Ah2VCawkTG1dYNuBRd+d6c4ygYLuS35
         +UVXhowb634I6mThkUiU9GvUd5FV96AuYBFLreK6KsowJq9Bp0fP+BfsYxEHI/Zj9nqs
         8l45UbJ33LMakBQRI56kv0fuMq3PEWPsNmK7JnNAM2oL16MPuq4aIOXO6kGnFQKegiVr
         BMi1gqie6ELwt7i7jHUK9BDvS1t4yTUhkg+qO3kT6enfQyuqhi//LuwQnDPqreNVdHU2
         v+LMesY/7jFA5+Zikdg8pfPh7+CBZak7TJPpOiQPpZ4/uh6RFcq21chXQoVCu7/HFcqB
         UETA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318880; x=1796923680;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wDp5SxykF4UpOJsyXuIG7LSPBqX5HHuvN3tmX1cEcw=;
        b=y4wFzv6tJ0jlCOHB1BmG6CdbOTG+ZthI/+yITZm4aNRnCplvdPMfWox3kSAjM1XF2U
         5+TC7cOJ8H1ljXlAQwqE3miSVm45E+XI2mcaqP+fdLW9BGGMwYhbJAJUAevSavzbmCGo
         0+35Y0zuEKsfIIkw511rblWln6uof5s1KfzL+lggpf7KkLJdSUo9CpBl+jtl3lRf9bjS
         vqERKjyy9oK9ueSkFmL1eItfrW4SsX4YR5PoUUSPWm57CrUiHE4uTypWQdoZo+3ueq+A
         Kjr8g9PQUAPK4wymD81C7ItgZSfAMfscM5nINqhPBEtMhKT9RJY3X3Vk8HeNAgVGbCoJ
         seFw==
X-Forwarded-Encrypted: i=1;
 AL+hErHSAYJ+5Z9QcC/jooQJ1UwrEkctZ6GUl4K433+HMPuLzljBFL4qMyP+Vh4Rs5rbDN2SgsE6kBJw@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+dl6dHY9o1xnzp/KyCIWUT1vtUaJ2f9V5qeCsi1N5mTRrhFvTk
	kHplLd2UoRdAm49o5SIbz/eYN4NxCuweQEi+8H8+cjz6va6y6V7Q+aqeiYDUM0ujfB3LD95V4V7
	hCB1R+uW0LA==
X-Received: from oabms27.prod.google.com
 ([2002:a05:6870:6b9b:b0:49d:e3f5:f8fa])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c2cf:10b0:71a:f0cc:94e1
 with SMTP id 006d021491bc7-71b3960c59emr26502429eaf.83.1796318879885; Thu, 03
 Dec 2026 09:27:59 -0800 (PST)
Date: Thu,  3 Dec 2026 09:27:42 -0800
In-Reply-To: <20261203172742.470932-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203172742.470932-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203172742.470932-4-irogers@google.com>
Subject: [PATCH v2 3/3] drm/nouveau/kms: Initialize primary_crc for RG CRC
 capture on GB20x
From: Ian Rogers <irogers@google.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Content-Type: text/plain; charset="UTF-8"
Message-ID-Hash: CLGZVFBHE5A3G25ZJSRW2A54DQ6YH4KB
X-Message-ID-Hash: CLGZVFBHE5A3G25ZJSRW2A54DQ6YH4KB
X-MailFrom: 
 3n6YRawcKB5I4DA20DE2AA270.yA89AGH0wG74EFE.1D00z0E6FAB.AD2@flex--irogers.bounces.google.com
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/CLGZVFBHE5A3G25ZJSRW2A54DQ6YH4KB/>
Archived-At: 
 <https://lore.freedesktop.org/20261203172742.470932-4-irogers@google.com/>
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

In crcca7d_set_src(), selecting the "rg" CRC source passes
NV50_CRC_SOURCE_TYPE_RG, hitting the default case without initializing
primary_crc before packing it into HEAD_SET_CRC_CONTROL's PRIMARY_CRC
field.

Initialize primary_crc to NVCA7D_HEAD_SET_CRC_CONTROL_PRIMARY_CRC_NONE
in the default branch, matching crcc37d_set_src() where RG CRC capture
leaves PRIMARY_CRC set to NONE.

Found via Clang -Wconditional-uninitialized on an x86_64 allyesconfig
build; Gemini helped verify the crcc37d_set_src() counterpart and draft
the patch and commit message. Verified by building
drivers/gpu/drm/nouveau/dispnv50/crcca7d.o with LLVM=1 W=1 (-Werror) and
-Wconditional-uninitialized; not runtime-tested on NVIDIA Blackwell
(GB20x) hardware.

Fixes: 6cc6e08d4542 ("drm/nouveau/kms: add support for GB20x")
Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Unchanged from v1 patch 2/2; carried Reviewed-by from Lyude Paul.
    
    v1: https://lore.kernel.org/r/8b8db80fa775d701fc94bf9e4aa4b0cc577febf3.1795106937.git.irogers@google.com

 drivers/gpu/drm/nouveau/dispnv50/crcca7d.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c b/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
index 912f59aebe87..02db81e5c8a3 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
@@ -65,6 +65,7 @@ crcca7d_set_src(struct nv50_head *head, int or, enum nv50_crc_source_type source
 		primary_crc = NVCA7D_HEAD_SET_CRC_CONTROL_PRIMARY_CRC_SF;
 		break;
 	default:
+		primary_crc = NVCA7D_HEAD_SET_CRC_CONTROL_PRIMARY_CRC_NONE;
 		break;
 	}
 
-- 
2.56.1.911.g883d8bcb20-goog

