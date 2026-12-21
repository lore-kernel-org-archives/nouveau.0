Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C9C606A333
	for <nouveau@archiver.kernel.org>; Tue, 22 Dec 2026 15:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4AuIS6N
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id DEDF310FBAC;
	Tue, 22 Dec 2026 15:56:00 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 7E1AF41183;
	Tue, 22 Dec 2026 15:55:31 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797954931;
 b=Lruyd78PuP457H4GAgvxpylcZoBiYhjrAqz7KvNaxat6KpQHj2UUnU7ocH3FYkPT/savJ
 RBsapf0IYDBjZOA8f0R4ofWUp0UYVXrrhVNodHVepmv7pMaVo4LELbHL46CkyPM+xPw1KCH
 7VY9XAW2+fOr8CssuGLB6mgbVEKyeBIbA3PxXY34v82fZHE2tGhdKmWo1LxyMdXgDA0p0Za
 V9Qv0HnOPxPOs3O6J7WJcp3NPkBE9YlmB0KHB9opDDLr3Cifa8q4yXGAQ1sMfe8EjezbSGo
 5lHlwiOXXepBtK8VttCCKFuTICUgEWxJ1GVBsMtTgZ/pXQZ31ttG8gosCHzw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797954931; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=SPriFnD0EaJGOcfAZq2Ar05l6Rx9dIxw3vAlYjii/04=;
 b=RRrmJWvNnzxZHZVL2ShRFP5oS9p/T7otnHD+jUf4wGEBoDTckmMIV77Kb7TZ0Xa2rd5ZD
 aQ1zBEDMobCzELISKFv9S5dXLcDl0ETy4EyHqmnElzRptvmoQmopmKHOQoy2tthNGkYsg+B
 qtU499hysSS5KMWSkm00AY/H2r1wk166CLAnYL3qwI9mPIOA2F1KAAkedxJ3fk5vB8YAzBg
 HieDuccn4qlGzc/L5Mtr9vOqz4vLwSflGSaSonBncVC332tOrxQ/tfYyci3yNiKb3tDKZz0
 k6Pp2hEuBprQe9HJVBFR/uFrX6setZsrtUk6E1KwgS41JUwK2JOfFrViCD+w==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 3B49640348
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:31 +0000 (UTC)
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com
 [209.85.208.53])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 34C3610E3E9
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:26 +0000 (UTC)
Received: by mail-ed1-f53.google.com with SMTP id
 4fb4d7f45d1cf-6b87a1a2babso932725a12.0
        for <nouveau@lists.freedesktop.org>;
 Mon, 21 Dec 2026 15:52:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897144; cv=none;
        d=google.com; s=arc-20260327;
        b=AitiaK6bKsA/n3fm664cD0s7gdryuIVbPQ9YnsQgaOkLEWdNlnYuwN+EioLXBYJPUH
         YgfhdtcxdPtfSXwCCDyWdIhPwmxaTWmzVC2N6A+0icgjCT7ChMC59U8zRMNoIXvGV53J
         9lOzMR0RPbByDjv4AyVUe5jTiv46N6OHkFw6Ae+gG7MWTAkZ1w9LVNrcBVpM3kyzd8XY
         LTKMI0vjjS40Z3IT+JquUfgmypqOUe6zotc7Vix5MVnOLlaUfdvHsL0wOGberkR3TGhO
         4bcOSmuHmuHcc0IDxqchNspE0oi/Y0VCWCD4zQhmE+dnk8JoEzhPpujpoL/Fjy0uRtmO
         FZNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=SPriFnD0EaJGOcfAZq2Ar05l6Rx9dIxw3vAlYjii/04=;
        fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
        b=Am7gcWSE6y3c+PLveppv7vmJUzWQa9mBpxPDca6PDi/PXp2OZim0XoANCFdwks+OK+
         JxfqaQRppHz/TJXl0tmHsk7hLDDTBTXyix9BCqGe75Iz+ZF2VCWOvJZNt3HV5Q3b4mkf
         14HvaLWSR8s/CE2ONHU25/iv0ybnHBUUpAGYIN0UAxfZ1IQ3yiX5gUtnPNd85Er35BPf
         qPAiiCp3Z8cePHQ9WXK/d6dEqvSQQdmJihPNgKkLfYOsBFmkYI9XKwXZni+dGj27TJqC
         Y6jpHKtDBlwVMX74gPu7rz+C3DPUr12i0crIYB/Q7+1mL9fa9EocRJAxt/wJjm1qQAfU
         1TXg==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897144; x=1798501944;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SPriFnD0EaJGOcfAZq2Ar05l6Rx9dIxw3vAlYjii/04=;
        b=J4AuIS6N6MoLmeL6tNEZ2sPivSxCTnulmiwBKTLUNDbgd3ss7uwnpaV4kCIpK1UW9M
         jisCulC6D3dr7O61WZ4U4tcVSruqYESdIY4PxfHCS4/LWB8erSoeNP2m/DBdlcJcxJzg
         ZR2QDvvgUfDBuMExJTIIcG2qmbTipJ1g6ZKEssbtxRv/GiERAVgwWCt8RXIY5jZJEuYC
         eWitCFPHHwQLLRYCjTXORp2aO4i6FL8g6UZt/j0PKP0K/un0OchXpF1DMxSAImySpFHo
         IakZVxk7hwvNyLVCdQSXdUu3umgpGuNF5pnYmvUM5tuTqeIKoJCDUBCNwVda1Ra0z77R
         b5PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897144; x=1798501944;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SPriFnD0EaJGOcfAZq2Ar05l6Rx9dIxw3vAlYjii/04=;
        b=Ey94oseUJ+C6lisltwmQRwgZcmf3DYZBBr0JLnr0NJ4DmsExz1YFc9CKj6DITjD/fM
         66VsKjROtnSS5iDxijuMzGVHHid/o5ug+hg7cSOfvCjBreL5BIkHakufuXmweVDYpNvo
         6I+2dGAQ7rNFNUskzAtEm6KDPMZQIkpHCvqd4L91tfzH7Ne9tTOgVHXbs3wPNwNFW+EJ
         NE82+XxSOON0FkLPK/IG0Fkbeke2bKFYGABmzUe0Fks+92qDsP0fWJttZ6bGma14QW+o
         DhwcBjuPVFG2L+IfNf5qZZOZTJg+ubMJcusAR5cXIa6FUUpO1h5EgP80W1dnG2mFxTTi
         E1cA==
X-Gm-Message-State: AB4q+uEcsFCEw7yOhzmdEsICvoN+vy0q45yfoLgeEnyB707B8xkgQd5P
	l1xv/9biogM/sLxD44qb0AKPuSkrtRG8vLfomSEaxVQfGyyhxGIrJehXKrvawRI26RMYy/e5TrK
	zAfdjBQmRNn9SiqMGq+HsXZmT0OBA+mVfAg==
X-Gm-Gg: AZFdTZeJaEt/EIMDXQTY/3B9EJkGE8y5sDsPvQbFHysCQM39uV1aWJGfMXvz6h23vSt
	K/1ArR3uw6AmH3BE4WLAMew8+ndfJM3v/UTCaIUaLIIcbvsUYsEP5aPsD+0an/55YJi3qIZ40Eq
	pbBKDf/cu/0zLwVz0rX3xBhPijDCbUpPW0+AsSwUTCoj+EN3fGw/ebWAbJgE/Hht1GWxz1dX+1b
	1Q9OvwOsK1MM2/A5F4wiLIf6x0odOSiGpxHJRqccL1MSp1GV8r9kqVL8fhziSIC686Y/UFAPI+i
	uv9Pt/WGRWd9+F6bvX/KWV7Ni3P1cWV34BclBMJyWdWMAA5Sv6pZDQOv5dJ0m9vsAZlAw+Oba+O
	JYM3lUkxy9LurGPXjRXLa9CG3YDKXiPy9VzdjOJQpk+SnSJuF6YRz4JrywP4=
X-Received: by 2002:a17:907:d0b:b0:c50:8612:d441 with SMTP id
 a640c23a62f3a-c59ea8266bdmr5845266b.21.1797897144597; Mon, 21 Dec 2026
 15:52:24 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 15:52:23 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:52:23 -0800
X-Gm-Features: Aa3M54qRE4Vtdk5UTBkJV6aq_wMIEFUu_iVN6tY-KjpmIBO-ojSCwojl7XxDTPY
Message-ID: 
 <CAG_2M58yx7fZFMX2onpRhGNuhji_tZ5=APMrCKv8dvjzQiuRrg@mail.gmail.com>
Subject: [RFC PATCH 10/13] drm/nouveau/ltc: invalidate GK107 L2 cache during
 system resume
To: nouveau@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-MailFrom: john3909@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: HNILACYIHNY57MBYOYZZRLOGQW4OXSAU
X-Message-ID-Hash: HNILACYIHNY57MBYOYZZRLOGQW4OXSAU
X-Mailman-Approved-At: Tue, 22 Dec 2026 15:55:29 +0000
CC: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/HNILACYIHNY57MBYOYZZRLOGQW4OXSAU/>
Archived-At: 
 <https://lore.freedesktop.org/CAG_2M58yx7fZFMX2onpRhGNuhji_tZ5=APMrCKv8dvjzQiuRrg@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Perform an early L2 invalidate when restoring GK107 after a system
sleep operation.

Signed-off-by: John Syne <john3909@gmail.com>
---
 .../gpu/drm/nouveau/include/nvkm/subdev/ltc.h  |  1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c | 18 ++++++++++++++++++
 .../gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c    |  6 ++++++
 3 files changed, 25 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/ltc.h
b/drivers/gpu/drm/nouveau/include/nvkm/subdev/ltc.h
index 6429404..370672f 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/ltc.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/ltc.h
@@ -10,6 +10,7 @@
 struct nvkm_ltc {
 	const struct nvkm_ltc_func *func;
 	struct nvkm_subdev subdev;
+	bool resume_invalidate;

 	u32 ltc_nr;
 	u32 lts_nr;
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c
b/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c
index 371892c..74d6014 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c
@@ -107,6 +107,23 @@ nvkm_ltc_init(struct nvkm_subdev *subdev)
 	}

 	ltc->func->init(ltc);
+
+	/* Restore cache coherency before the graphics and copy engines start. */
+	if (ltc->resume_invalidate) {
+		nvkm_ltc_invalidate(ltc);
+		ltc->resume_invalidate = false;
+	}
+	return 0;
+}
+
+static int
+nvkm_ltc_fini(struct nvkm_subdev *subdev, enum nvkm_suspend_state suspend)
+{
+	struct nvkm_ltc *ltc = nvkm_ltc(subdev);
+
+	if (subdev->device->chipset == 0xe7 && suspend == NVKM_SUSPEND &&
+	    subdev->use.enabled)
+		ltc->resume_invalidate = true;
 	return 0;
 }

@@ -124,6 +141,7 @@ nvkm_ltc = {
 	.dtor = nvkm_ltc_dtor,
 	.oneinit = nvkm_ltc_oneinit,
 	.init = nvkm_ltc_init,
+	.fini = nvkm_ltc_fini,
 	.intr = nvkm_ltc_intr,
 };

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c
b/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c
index de71ba3..c824fb3 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c
@@ -131,6 +131,12 @@ gf100_ltc_invalidate(struct nvkm_ltc *ltc)
 	nvkm_wr32(device, 0x70004, 0x00000001);
 	taken = nvkm_wait_msec(device, 2000, 0x70004, 0x00000003, 0x00000000);

+	if (ltc->resume_invalidate) {
+		if (taken < 0)
+			nvkm_error(&ltc->subdev, "GK107 resume L2 invalidate failed:
%lld\n", taken);
+		else
+			nvkm_info(&ltc->subdev, "GK107 resume L2 invalidate completed in
%lld ns\n", taken);
+	}
 	if (taken > 0)
 		nvkm_debug(&ltc->subdev, "LTC invalidate took %lld ns\n", taken);
 }
-- 
2.55.0
