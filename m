Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4627A606A31A
	for <nouveau@archiver.kernel.org>; Thu, 24 Dec 2026 01:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hF46j8R3
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2569E10F2CB;
	Thu, 24 Dec 2026 01:42:45 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 058234067F;
	Thu, 24 Dec 2026 01:42:40 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798076559;
 b=N0cO9X+S/XDO8T6UCWQOqtybwC8pQ/yVb1fKjzI8zZRrv6T19ngRylK/owPHkrT2yYqSB
 lA9DtTAwDZjIy5o/E4d4DJBeTm/IbIRAZxtWosVYvdbKI7gMsMfm36qlxggoxijKgNZ5uZe
 4sR5u/TYj3J0JTISsNP2zLMmVAyI8KurO2Zb2DSKyJOJRntvsOY/iaVH6JLdA0J8nGWBqYE
 BTtuMsDdOeyATnJZ58u75RoRZfOC9cAlttj93v0LnpTr5sUMfTI72ETV5llyf3d9W6vt8J4
 +RhWMG/N5+LHV6m+eaAtObrVvgPf5Hdy8LQvdYjyHN3FE9FiEn9nVsa4yxBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798076559; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=wvwdWW2sN7XgZ7P6Xz5TnufMyj1EDGZ79gObLifo1hQ=;
 b=fiyffQRL81CV05klIdPkNOXE07zp96DEUbB3COKY/bmsacfs+HYmcksH/Iln2Eu4DlCYX
 Mg5HOw/K0TPlQQqD69hoo0OecIwCN3YMju6AgvPmxg0lwrn3oTkoVGuyShEpLslUHEqKkDy
 N5eWJpRZmJ/UP5R/fdRjeOA027MIjSEOKmj+xD8tXxxJDTaCX2XLzEsm2dmRYWkXEMGDzRB
 DNMIh70jeBwC5UHCImd0XuFAUqwMk78pfs7SVPH8iIcYUl5jvpv3rSKd+R02Z3RrRbtq2Mq
 qh0y6K3U9rceS6kugNZcN1t63XRu7DGJ6td3z7Y4Lzc9H5nJI+9LA398hcoA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 501FA4034F
	for <nouveau@lists.freedesktop.org>; Thu, 24 Dec 2026 01:42:37 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3C5E710E8D0
	for <nouveau@lists.freedesktop.org>; Thu, 24 Dec 2026 01:42:32 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4f13c94e364so1020459f8f.0
        for <nouveau@lists.freedesktop.org>;
 Wed, 23 Dec 2026 17:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076550; x=1798681350;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wvwdWW2sN7XgZ7P6Xz5TnufMyj1EDGZ79gObLifo1hQ=;
        b=hF46j8R3p/L05n9Mdv5LXJti1Yagm1WBmo32JKPm7utXQfpqf6PcGkja/I2c2/D//2
         UN6egNsk82mdF50Azoq4aRitbErLDEszdVoBILBnLjXmW+9VYJaDcIhJLC843XtPCJVU
         yXW4K/X5GlHaF4+zTH8yDxynI0SPlBUl8Pop1bHo1+96wXLdqmMK5MzSSt9LIdc94toF
         lAsoygXFy4lr1tsLuifDF4iSAs7bupRZqf/WLCG6GIFpOaYPRGnG43eGnXGxqeLV6Rra
         hx7e53OB0CWDJ+C7Hdc+3gno3qKinFjc8ruNkkHBbB45UPVFs06Z4rnC6w8m3UVoTmwK
         ZPkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076550; x=1798681350;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wvwdWW2sN7XgZ7P6Xz5TnufMyj1EDGZ79gObLifo1hQ=;
        b=ep/k2xcJznoR8zUMxPbBvveF8XDFfD13mHz1ARl9IShQnKVAzz+CJaPYf0wf185NsW
         y+WmyyaMnuvpNeQVtgwVATdYTjk/n6ggtLBEHTudo7lEQUuc28TJh1VMYQviyFj7dQif
         8cbcMKTNIHJwiVCh4rLjhrk63CQangF9PZHjTrfG/K9/i/O8TmunnthZwMUuWrmOk982
         lKNQ/vm443lyAlaBnJwRSf5RiM7NJbodlx3YZaRxH8hjBjjs7/DBod7HWiCoHBU7Xaj7
         m0Hf3iwh4+t18ailU8aext4gFztvJ6j431DR/Bq4ZpgUFsZf7rcmvchatp6c9xCVDm9/
         v7Fg==
X-Forwarded-Encrypted: i=1;
 AL+hErGMHVj4IX1fTGhbWfqeJXvz0uXMQAOGqhEl78FO9Z/38T/3BtJGjpw4WHBT6o9q1JLg3CH6hXC+@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFZScnyUDsWaize3Yx/L62FQqXhYuIXw6TLAYJ2gW0m+Tb/T0yN
	5yQoNqvLxVrTe8t1M0057oWwLm8Dq7x6pMimoFzSime9VYmtOAIgKlE=
X-Gm-Gg: AZFdTZdajBQ+kJKv7YD5229qaYlDDymWVUatjRxQeLhtWyUU472qoWh0PrmAc+fkMdY
	BjrHYXLP7vTfNHX2Qc6bTFuXd3KBTk/u/XRdGW+xF7+Q0fwFTqfuhqNc8IUTTQXfjhEKszR7fg5
	V+c2Jv4qhIDjX/LMgDVOwPGj1Fo5mDK3xfPYnPqEXATCOCIfKnqIyU+Ld3XNmOU7czSL81PZHBZ
	/CrCJI/OOXyGO3fcGnQYdFW9OqqU25bYxOz67G63VncknaXTDRi6enFhtDV80EWYnaI+1t3AU0r
	YDMmXeErVvNzZtfU5PaD88v5P0KBuoTME+kMHeKWoMgCOlEaHohkC5zeu8Eo5+WZpyVpfiRy65/
	1RKbjdHd7RxjbYWcD8mvIKOfF8QO/c1+qnKjHdqamuehI4S9Xr674IyfP+TXeRtHPVp0ea2D1Qd
	IPpxW/M75ljX1r4LbZM3lCQSzmbMfIXZFpYt+CcBQeknylv63+AFTXliMPV47E2iwijx9s4VQx1
	6DqUDQ5jefG1I9U86FYilp/kcRXrBnTiTNlosLwhc2RGsTROwWh3HI5rT/F/tE2lpyG4Ghva31p
	UiXgVvEMoA8DKGPK4mh71KCfEfxi4ae5lCmL+NHzlu0+nuF3n62ieT1+6Q==
X-Received: by 2002:a05:6000:41c4:b0:4a8:2fb7:e610 with SMTP id
 ffacd0b85a97d-4effb77152bmr13963398f8f.2.1798076550577;
        Wed, 23 Dec 2026 17:42:30 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0a61d2a20sm12787217f8f.7.2026.12.23.17.42.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:42:30 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>,
	Ben Skeggs <bskeggs@redhat.com>
Subject: [PATCH v2] drm/nouveau/gsp/r535: validate ACPI backlight DSM return
 type and bounds
Date: Thu, 24 Dec 2026 01:42:21 +0000
Message-ID: <20261224014221.2569290-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261024205749.4045480-1-tristmd@gmail.com>
References: <20261024205749.4045480-1-tristmd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 45CZSL3LRFPNTN7EIWXXKBW7EAJI26OB
X-Message-ID-Hash: 45CZSL3LRFPNTN7EIWXXKBW7EAJI26OB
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/45CZSL3LRFPNTN7EIWXXKBW7EAJI26OB/>
Archived-At: 
 <https://lore.freedesktop.org/20261224014221.2569290-1-tristmd@gmail.com/>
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
does not exceed the buffer before each memcpy.

Fixes: 9e9944449023 ("drm/nouveau/disp/r535: initial support")
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v2:
  - Rebased to new file path after r535 restructure (c472d828348c)
  - Added buffer overflow check on backLightDataSize
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
index f5f22173fc2c1..1dec4aaebbb69 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
@@ -1556,22 +1556,30 @@ r535_disp_oneinit(struct nvkm_disp *disp)
 								0x00000102, 0x14, &argv4);
 					if (!obj) {
 						acpi_handle_info(handle, "failed to evaluate _DSM\n");
-					} else {
+					} else if (obj->type == ACPI_TYPE_PACKAGE) {
 						for (int i = 0; i < obj->package.count; i++) {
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
 
 						ctrl->status = 0;
 						ACPI_FREE(obj);
+					} else {
+						ACPI_FREE(obj);
 					}
 
 					kfree(argv4.buffer.pointer);
-- 
2.47.3

