Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6321D606A31F
	for <nouveau@archiver.kernel.org>; Thu, 24 Dec 2026 16:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aPbaUKgz
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 20EA210EBEE;
	Thu, 24 Dec 2026 16:28:59 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 0A3724067F;
	Thu, 24 Dec 2026 16:28:54 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798129733;
 b=Ew7/FXAGJ7lQ1Q2eUhl46+MPI/nssxTwONjsRVrIyKEWluEziOwQH+M9QjP6IyLnw9mRp
 MB6u/d9VTr/y1wHbyt+1sTK6bxu1z2+9OxDzg5a/pZYgDvC+8Kpxz/BG0gBlszM2FRK8DXb
 gM+U4Zol8nQ3rEqYfTc3+x8nNgtLskxi15GTvNrcsxJ3etEIv1oMdiLJ0U4MPJVCZAQj4HL
 sXhCE4DK+tdziF7DduSwn7+mhoiZF+J06X5YId+dRKoFGU3S4LIC6xUfLYRx16eAGziLsUR
 /rJtsdMgT2d0rk4spVT1BLR0FEwfpeD0ODxfOWyp9Suj2mTSJ8+sBkmBa1hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798129733; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=85K14vP3QkFjSwzAbRmEs7atDoujgVkgKf+ZlSEZgbA=;
 b=FGG3i/xOJF8K2BQDK57GgRx6FmPI+Pu7/ukRo5LX1KALrivtT7HgUM0Gl2ctrc+XVYMFm
 bfrhtT53eR8YTR9jXc7/WbePcT935BvtbbtbtEWMd5ZnVwb+ZxoW6AtCgf1kwxXTnKpZqat
 jJ+liXU7BTw0Nz3bGEn8T9LigXapUBMfwsYds3JL/TW4d1NzLLpbYqMqBrd1EQDAzWixdOS
 TBOEEibYHg7aS3kt0kdzat7ldYBoAh2XQy0tFu5uRSdubO7YbZ20zdzjHLeCqQPc+ynbv79
 vCjepaLO4r6g7yORxx8oLTqSnK+SCoU9ve3DvXiu/R4u2qtHxBowMGfYxi3g==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id A87F34001C
	for <nouveau@lists.freedesktop.org>; Thu, 24 Dec 2026 16:28:50 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 938F210E7CC
	for <nouveau@lists.freedesktop.org>; Thu, 24 Dec 2026 16:28:45 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bdc46187d0so20454735e9.3
        for <nouveau@lists.freedesktop.org>;
 Thu, 24 Dec 2026 08:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798129724; x=1798734524;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=85K14vP3QkFjSwzAbRmEs7atDoujgVkgKf+ZlSEZgbA=;
        b=aPbaUKgz4MSVM2xg+N6c5GyoJ57TcKMQdx1yQOARNvfJODuTmkHFN3Oji7F04OeGFV
         KFzesOhDh3lNVrD3kol0lJajLRzh5Cjfbbv1rRNfCcyY0v2boHAacbfWq1ExRp38/SdO
         OoSYYVsak+9eP1U/Zr+zKBByaZASf2+Vd3ESlFEtz+oV/xUqfQtgJBRUvZpsX5Nq2Lj+
         vZ92aKhCNf2SzR3NIrOd41H4LCrLX71WF0Wy3R2JIaZEJM+sfG3ghMUsZX7ugfppbqTI
         KRwZs42XKaws4jPY4YJ4zm9LKb6kiwj4AqA+HAxGcdZaX4o1fZNCgbW38SQdDyJOr22H
         oqnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798129724; x=1798734524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=85K14vP3QkFjSwzAbRmEs7atDoujgVkgKf+ZlSEZgbA=;
        b=2KCjUw9kWusuIwmsPHPJAO4qYEKeUhuvu3ljvYLo2Mt6UWyf3KGvC3oCnp9rDEwOGg
         x498lbQVudHj8OCzalLZ3adwcB2ehZESLRNyLLGseA9iQz+8Con5yGV0maQpT4nTsF1W
         nWDfZhajD5/08Inpc/dDwi/3kXldoRWx/hsf4Q4KoA7TKzTufzquiXET1GWmDGhuDeFc
         qGCvmXT6oPJSdGpwSqDQoLDVLZJYa130R9azhEcFWpNNIqlqDfAnbKTz086sPhE56+Xg
         cl8rJUwSV3XRW151uWU+MmUxL1CNHKiL/5v4VAm1GBuA82YVc23yr1gTxKxgpRDhk6Ce
         hl4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEA9lqUneiDPp5d6wnsNo1Mi9p3rbjW+u0SHajWE4N2a/E5uWjLQ2AnXL6rM/BH2N7QKuMS7hGk@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEOVBsjNWU+LuK4KoNA1yG3tb25WCsOcpZV+miQdXnF0CnKZXiq
	pFe20aHvE3yzseuvdG9yLfWFplKnBHGWc1UTHo2+ufB75y0zxoK2DaQ=
X-Gm-Gg: AZFdTZchaChiuD4UogQ5hiPqtWMpu44B02qnASGcRv3e8N23+NPkZL18BH+sPrmKZ81
	x4Y+1KVtsZcCYdf+pEZ+WAyNbuxRv/0lqngL/zxfYZ5zPJp1xhRAStD6UUsxaxueB/MKkSieAR9
	KnupNbHWawvMYK0Ujp7O+A2f6639TM6Ah2kFNe/29rRaLZDJ2DP5BWsejBaw8yQshMas+btGOCi
	Ahcpnc5ULGdTooIIk16Kmtnhpdebfmg4UIe5HEzarYlGw+tgvsvBhejQTV0K0VeFc7b3aTjpWb5
	G3appKmveaG2mvQ+BKYl2heH2ysGj7XxPDQpmSIVq3DCjnmdYoMP34b46synOnXLDCUQTSjtBzY
	DZdarUfWNPKngbVRPLpFLhRUnXdKPhbQLbVE5DaoXrQdoOLh2+dDb9X81sl24S5++cz3cCh6JAj
	6zjNTdYNeLsZgFtjh44LdGLnRc28ZwnqxMkLDsjKHKagX6qABJr0MmkcGvOW4KFgAWuKoKmbG5i
	tJ81hhx6++bVv7RvZ4teAMvzdNC0Yin9vp3MBj/Un2KWGkD21dM+q/X4DV7sAGeD1WisAw5gtTx
	SB+xjM7mfXgJVKhE64zJJc5jeTYZG6CAyxr5
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id
 5b1f17b1804b1-4bdcf8bff47mr169198865e9.34.1798129723691;
        Thu, 24 Dec 2026 08:28:43 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa786d8b7sm34868942f8f.12.2026.12.24.08.28.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:28:43 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>,
	Ben Skeggs <bskeggs@redhat.com>
Subject: [PATCH v3] drm/nouveau/gsp/r535: validate ACPI backlight DSM return
 type and bounds
Date: Thu, 24 Dec 2026 16:28:34 +0000
Message-ID: <20261224162834.1785655-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: XRXKIFHHS2727NWDN3OFFFERL2UDDUNH
X-Message-ID-Hash: XRXKIFHHS2727NWDN3OFFFERL2UDDUNH
X-MailFrom: tristmd@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Dave Airlie <airlied@redhat.com>, Simona Vetter <simona@ffwll.ch>,
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org, Tristan Madani <tristan@talencesecurity.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/XRXKIFHHS2727NWDN3OFFFERL2UDDUNH/>
Archived-At: 
 <https://lore.freedesktop.org/20261224162834.1785655-1-tristmd@gmail.com/>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tristan Madani <tristan@talencesecurity.com>

The ACPI backlight DSM handler does not validate the return object type
before accessing package fields, nor does it check individual element
types or buffer bounds.  A non-package return causes a type-confused
access, non-integer elements cause garbage reads, and a large package
can overflow the fixed-size backLightData buffer.

Add type checks for the return object (ACPI_TYPE_PACKAGE) and each
element (ACPI_TYPE_INTEGER), and verify that the accumulated data size
does not exceed the buffer before each memcpy.  On validation failure,
reset backLightDataSize and leave ctrl->status at NV_ERR_NOT_SUPPORTED
to avoid sending partial data to GSP RM.

Fixes: 9e9944449023 ("drm/nouveau/disp/r535: initial support")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 .../nouveau/nvkm/subdev/gsp/rm/r535/disp.c    | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
index f5f22173fc2c1..fc13f67737e99 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
@@ -1556,21 +1556,35 @@ r535_disp_oneinit(struct nvkm_disp *disp)
 								0x00000102, 0x14, &argv4);
 					if (!obj) {
 						acpi_handle_info(handle, "failed to evaluate _DSM\n");
-					} else {
-						for (int i = 0; i < obj->package.count; i++) {
+					} else if (obj->type == ACPI_TYPE_PACKAGE) {
+						int i;
+
+						for (i = 0; i < obj->package.count; i++) {
 							union acpi_object *elt = &obj->package.elements[i];
 							u32 size;
 
+							if (elt->type != ACPI_TYPE_INTEGER)
+								break;
+
 							if (elt->integer.value & ~0xffffffffULL)
 								size = 8;
 							else
 								size = 4;
 
+							if (ctrl->backLightDataSize + size > sizeof(ctrl->backLightData))
+								break;
+
 							memcpy(&ctrl->backLightData[ctrl->backLightDataSize], &elt->integer.value, size);
 							ctrl->backLightDataSize += size;
 						}
 
-						ctrl->status = 0;
+						if (i == obj->package.count)
+							ctrl->status = 0;
+						else
+							ctrl->backLightDataSize = 0;
+
+						ACPI_FREE(obj);
+					} else {
 						ACPI_FREE(obj);
 					}
 
-- 
2.47.3

