Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D0C5606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 15:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PsA+lTE0
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 41E231131DE;
	Thu, 17 Dec 2026 15:32:19 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id A4CA0406A7;
	Thu, 17 Dec 2026 15:32:15 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797521535;
 b=SVxFrstEJbKc1o1sQbAUJcOdyirhGUOdta09wMtXLGyFssqvVgDBOiwFbypGCf4M9S87p
 Anf30aFFXDHwU54zZ79l85g42JJBBFVmlgHbvQn9zSOKs+0EVxihLLveWCTrHXWD/CWIFmA
 OIQUwe3f9+xuC1VF2i3izgZeNQ8o67sJ5RhBTPHl/50YKBY+AX4oNr927/Yvsr+Jyi6DTJp
 y9RfcUn9WqCIu5bEOXV+SHkoVx1jgpwspDp5JrwTTv85z3sv3PaJP/3P8uE/oCPnYL4HXry
 3KSYb8ioWzD+iS94ho3K4Fa7C/neUmFvAyvv4XmOmPs9UNxm8quDK4kktV+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797521535; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=9TGktQrgyg9XKYgmYxgTbeysaDLKKjtEMG3zJ76WKz4=;
 b=ifPHFa566+ZTXmUMfSqYmCdhD6hlbQ8Ous11hVTC8gKz/hQUHyfwcZ0KbDPZt+atXOcDF
 jION49CxSKMTddS7uNyH7cRszACRpM2CY759Iw50VrjXRpt5o/diGZ2GP6gtcl0AdSq5GiU
 wTxD2QLu5BP+B0vwLbWsvyFLE4vC5vv5qFJxekN/rQjPzlzAKC4wer8MwEUpiPsTDRTjn0d
 lD5PPKwyzRzkLb95xGpPMHpaH46mfhTaUuMojW1a3DfUe10yFC1zTG9rNNDEAmYsWgnxpi/
 +A+3VyN93ENofCCkQQn2fdgTB/2W6qmNWSgXTVygAhLA6FnI3DeS+U2biG7Q==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 950FF40192
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 15:24:13 +0000 (UTC)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com
 [74.125.82.180])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 82C6F11203D
	for <nouveau@lists.freedesktop.org>; Tue, 15 Dec 2026 15:24:08 +0000 (UTC)
Received: by mail-dy1-f180.google.com with SMTP id
 5a478bee46e88-38a1c3c51bfso1266483eec.1
        for <nouveau@lists.freedesktop.org>;
 Tue, 15 Dec 2026 07:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348248; x=1797953048;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9TGktQrgyg9XKYgmYxgTbeysaDLKKjtEMG3zJ76WKz4=;
        b=PsA+lTE0P+3meudEtS6I8LtqwntgKw5EsQIeAj5OlEbAPMU7Q4YGy7X1H1HjTfoNki
         JNuqEzGzJvkPhoDa8STU4eLZo2ccR5IV6RzL343LO/59uUlVKTrtjukhrAyH1ORWCn7x
         GmNxS5iyAWYWlNxtX+Zj+ljDXcEvmQHl8pp2vHsHitF6abzL6FYac2kH31FjcOtWNAZl
         1rBCXHakIbl8vdoFc+H6CqBshxYKNlu2tUqA1xZ0OzW6T09tEtqlEDW0hAme04ilkAV3
         +ow66GJYiDkLi1MR5CPyWg7IyjqZ//YLL5aJXYiJU6aYtna5WM1+BZ5kZxi5qgEBzNKx
         pB7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348248; x=1797953048;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9TGktQrgyg9XKYgmYxgTbeysaDLKKjtEMG3zJ76WKz4=;
        b=1PI+2Yw8GgmqMqSbY1UTdH0hLucSeNj5O8b3xc8ofEYMDE98tGPvlGcmVbHnbWNmk+
         hN/J5U9RDOyRFOOEB6R++ooeQnBJe3kzXsbwN4j1J/Mhv1CShujKbHVD+VLeWQ42CkZd
         qY6b+J9K8A0KCH+Zjwi0tjpU3f3c10b/p42153FIiTHhdwAUhHd/8XAKVKs0C9oTruX9
         Y+xAIF4wr7KEqqll5mzf+vD8llQl6jx6IaGJDTA6Te65Mfcny6AN+VqFNvasxzfXYjrX
         Eooan15NXBlBJc3vS9yp59uK0bQc0cMrzP8e2iDv1ld83u5lgw/lR+GDr5R+zwmcfBWo
         0nkg==
X-Forwarded-Encrypted: i=1;
 AL+hErHWd8WxxWpJ6naNtaj/FSJRToesyay8v0Xf7U1U0W1yocvAT2ZAp3Od7JR5V+A2bJWyHn7V1jmj@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEn9kk5WerWL9STCs+aQVUfky7680A3kevYA9hrbnwSWXMTg5dF
	O+aHtBuZzkfiR5+fl4B+PUlM8vY6TDgd/lYGbF2ScBJ8+XAtPQTmbAiP
X-Gm-Gg: AZFdTZeeXTp33C3D0NYLZJP/FyhuH8VXSDo0n8s/AxbilBZIovLpvjbbz2zgqMRGzPe
	r0t3YmKNjSM0MDVGoVYn1wIPu/6x5n02nZfIdU8YySCygXgRAaOLdTEgCRrZYmRPe0JQAJ9cfdW
	aGzvsiMBlisCLtvFm67AI6dPesPdMSLzYO1b/pqWTk06/nAjkBiQTLfe5J/zDwKhrsyRvhnQ2nb
	3ZWN6tpKP9R1odPlw5sfPkqMdm1EWaE5mQBH3Idyvw3GMLWbM+STmGHHZadmWUEl12HIeojDQG+
	h+vHkrpM71ItY/NG289l5SQCcIfyc3bwFTc+r0gO8WC9caDb9SdkNOltvzDDpLwDZCZxZV+lvkM
	aPqjMBzLvf1VR6r9SuqzUVDszXIRYq6VOyuFTxZXW3b5uKI13xWx8/mg7DvptT1LaDuy0S7oND3
	yUezo14v4cYJCMFzL4XtMiIusvQ92wcwbqfXdpQiLVVM/rdJPOu4IWuFlqsYGzQYgaZD+KLdn7O
	rl7r29vym39WY5KkgT9byWnCMAJqHJ+R9cnq+lRB0El3L1lvr/cyEsTjO3uddwfAsNwx6szy0jX
	/4MhNOBiaWmj1TGAjoQvbZtNUvY9RaJoMs2ssSVECAl8aXWI
X-Received: by 2002:a05:7301:380b:b0:386:b0ea:327d with SMTP id
 5a478bee46e88-389fc8044bbmr11302068eec.5.1797348247633;
        Tue, 15 Dec 2026 07:24:07 -0800 (PST)
Received: from fedora.taila337d.ts.net ([191.253.4.28])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a4bf343b5sm1811580eec.15.2026.12.15.07.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:24:07 -0800 (PST)
From: Mateus Seiboth <mateusseiboth@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH] drm/nouveau/kms/nv50-: Reject linear framebuffers with a
 pitch not aligned to 256 bytes
Date: Tue, 15 Dec 2026 11:24:02 -0400
Message-ID: <20261215152402.1115225-1-mateusseiboth@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailFrom: mateusseiboth@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: ATXXAZ7YRLCZ6UCWDYGJLUYJ7ZIXPRBE
X-Message-ID-Hash: ATXXAZ7YRLCZ6UCWDYGJLUYJ7ZIXPRBE
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:32:13 +0000
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/ATXXAZ7YRLCZ6UCWDYGJLUYJ7ZIXPRBE/>
Archived-At: 
 <https://lore.freedesktop.org/20261215152402.1115225-1-mateusseiboth@gmail.com/>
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

On a GeForce GTX 660 (GK106) driving a 1680x1050 monitor the display
froze for good a few seconds after the compositor started. The kernel
log shows the base channel stopping on an exception:

  nouveau 0000:01:00.0: disp: chid 1 stat 00005080 reason 5 [INVALID_STATE] mthd 0080 data 00000000 code 00000012

after which the channel never completes another update and every
following atomic commit fails with -EBUSY.

The compositor scanned out a linear XRGB8888 framebuffer whose pitch is
6784 bytes, aligned to 128 bytes. nouveau_framebuffer_new() only asks
for 64 byte alignment, and nv50_wndw_atomic_check_acquire() accepts any
pitch for a linear surface. The base and overlay channels before GV100
however take the pitch of a pitch-linear surface in units of 256 bytes
(base507c, base827c, base907c, ovly507e, ovly827e and ovly907e all
program SURFACE_SET_STORAGE_PITCH with pitch >> 8). The 6784 byte pitch
is therefore programmed as 6656 bytes, less than the 6720 bytes of a
line, and the channel raises INVALID_STATE.

Reject such framebuffers in the atomic check of the base and overlay
planes on display classes before GV100, so that userspace gets -EINVAL
from a test-only commit and can fall back to another configuration
instead of wedging the display. The cursor already has its own pitch
check in curs507a_acquire(), and the window channels of GV100 and later
take the pitch in units of 64 bytes, so neither is affected.

Cc: stable@vger.kernel.org
Reported-by: DarkForceFREEFIRE <77143384+DarkForceFREEFIRE@users.noreply.github.com>
Link: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/340
Tested-by: DarkForceFREEFIRE <77143384+DarkForceFREEFIRE@users.noreply.github.com>
Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/wndw.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/wndw.c b/drivers/gpu/drm/nouveau/dispnv50/wndw.c
index 74eb1dfcc..f0e4bb2d2 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/wndw.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/wndw.c
@@ -309,6 +309,19 @@ nv50_wndw_atomic_check_acquire(struct nv50_wndw *wndw, bool modeset,
 			asyw->image.blocks[0] = fb->pitches[0] / 64;
 			asyw->image.pitch[0] = 0;
 		} else {
+			/* Base and overlay channels before GV100 take the pitch
+			 * of a linear surface in units of 256 bytes, any other
+			 * pitch is cut short and the channel stops with an
+			 * INVALID_STATE error. The cursor has its own pitch
+			 * rule, see curs507a_acquire().
+			 */
+			if (wndw->plane.type != DRM_PLANE_TYPE_CURSOR &&
+			    nv50_disp(wndw->plane.dev)->disp->object.oclass < GV100_DISP &&
+			    fb->pitches[0] % 256) {
+				NV_ATOMIC(drm, "%s: linear pitch %u is not a multiple of 256\n",
+					  wndw->plane.name, fb->pitches[0]);
+				return -EINVAL;
+			}
 			asyw->image.layout = NV507C_SURFACE_SET_STORAGE_MEMORY_LAYOUT_PITCH;
 			asyw->image.blockh = NV507C_SURFACE_SET_STORAGE_BLOCK_HEIGHT_ONE_GOB;
 			asyw->image.blocks[0] = 0;
-- 
2.56.1

