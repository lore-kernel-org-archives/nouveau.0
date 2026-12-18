Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5055B606A33F
	for <nouveau@archiver.kernel.org>; Fri, 18 Dec 2026 16:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3qokQNr
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 36AB611390E;
	Fri, 18 Dec 2026 16:53:38 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 2D7FA406A7;
	Fri, 18 Dec 2026 16:53:33 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797612812;
 b=JfkLfobM5MKG6KHuWaW7Yzt3tEyUkWxwVlwIDBa1QRgYxsMLZ+lHiBwgqY22pyOEGII7M
 dpECd5ApBXwWOBKbGdCP3HJ8BKmNCGqpbOxjnciQMhtAWThV99eCuzoEBT3nJ9LemkaacFv
 19Cc4ZY0hWC3+7/jSSzfHDpnB3CWOCAWvCkEVRqd1DySJSaGDlgAzB2krBswoQI5fVtpT1j
 lfTAu8P3PoHtnp2xuN1jnsp4/ijygscwTYb+Hs/ilqtRYLty4zw/P+uD/zFQoicQwb7HsCQ
 hmjqjrOD1bGPbD/24/swxQ2+tAkXAXLNOlNtGRaUeVdQ5pIPfzubsO0alULA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797612812; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=02myziHWcoOaDA5wBK6/2mviVG9jThIy8QyXvgxzwZE=;
 b=qZeYfAnL2jyhPH+b5r349jzAD1dKKUEiZ6/OuU/Ue/b6k+4aa52Rc4l9TdTCAP6/nlH6t
 AdIrxzUryPVi8LW2ZEHhd5XncteKvZIFLM9VknNWG/DdHUYWKCN/V22gKemld8oaHN6tjMq
 63gx4Z7w4UXF8vQclC0ldiWCt+NH2Q0Sqo63/ApG+Ib8XEov6HoR4+A9RiIh+XzIG4qNDzh
 0rpuLizgwfx09s2KtqU7OMrD/Peo7cVOV0JJR+Uo7V2D2SMOagzeOLpJKj9g9bIeRLwGVuy
 2Yn3FKq1WqRGsXDoI+1hhOE7vaeR4vD9dj4CHCFtKb4kKxjzGGo7BtChk/MA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 309F940348
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 08:23:16 +0000 (UTC)
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com
 [209.85.160.176])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 1E103112950
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 08:23:11 +0000 (UTC)
Received: by mail-qt1-f176.google.com with SMTP id
 d75a77b69052e-5604006459aso13927881cf.0
        for <nouveau@lists.freedesktop.org>;
 Fri, 18 Dec 2026 00:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582190; x=1798186990;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=02myziHWcoOaDA5wBK6/2mviVG9jThIy8QyXvgxzwZE=;
        b=T3qokQNr2U+yFxiRNccQsjYlJRqDgyPhgTx10y7Ck0nt+ewjDiptblv7HEJgGvbC4o
         ZwSB5amXltVk5Zqxe05UNNqlENguDV63FPDGhM33jC5OPnPYY06BrxKm8iKEnKjRlKVc
         A56C01lZiZ2V9SsZSKybtMhG6ZmxF8xEUhaxcXV10OzcK9TqRPWB9AtBB9PXK6naAAaj
         0JVA0SnGi+8zUUmAG+VqG4P+DY4PYdCk4UvtlLY5go2LlnEyMczvGcmSFiR0iJB11sKT
         U0W9D2yUYkupM3m9XDG5F3ufZDx2kUop5tDkfJ3VhJ/5COMP6nwia0cmuxu/VNWkj9mo
         bKDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582190; x=1798186990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02myziHWcoOaDA5wBK6/2mviVG9jThIy8QyXvgxzwZE=;
        b=ruakPCdnBTLBMkHIK1WlMPXiYmwSytrkIAWYbvk1nKotAo5HL5UQgaIAD+ee5mqf8m
         6xY8SJY2gWVA327KFV/TtbRQuoghzu8eAztDJrG6tOOmnOxQbEYjbLPDMrMXMceLDQaQ
         /m+yQSSy6X86PW4raI8VW/vVbXBeN+vgSfFs8BJD4JvHzVSBA1yqnSJK1pNERbPqvk23
         kxtFrF+Llws77czvpbHrR21Gy1xfuI5nIp7m8vgSxQDkyDCqmmoil5frMd18WADNUSlN
         sd1W0/h+0rpsz25yZhcd+bG9/uC9VYL+PbPy6RmMluWfibv/iW6K8QXlA/Jj7KQlBLTy
         Igag==
X-Forwarded-Encrypted: i=1;
 AL+hErHxIIeD1eHKV7KfzXrHX1donX9EcTHvx7pIEcEc3e3oTjYwFjRO9B7NgLfLAsqCdn4L9+mKra3h@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEDpeSRln4RE5xnJpLP/sE2DW+bTGBySONQmbFrPpYw7Wjy051J
	fEIjU1Bg48GmPKI7eFRsG7fKbPVJPIy2FcpC9czvvp9gAX7I86F9uE5w
X-Gm-Gg: AZFdTZeTwatn0lQWYsfUR8lhXHMUQ9EozIYCewpWmYWpNVFN/ugixflMMfOOsj5jz/7
	p1xa/ghEU+UFhMxY++Tl6bUbExdtTPW7EP+2ndCN/d6yXuaU31rrBQ9mf5MZJx0jiQ5FSfba6j4
	5L6Q9pVMlBBTgO6AcSWlCV6/Yf/aEDbAqWGsg12MqO6GuZEviRFLZlH2M5fcnJkKidXP/dcygkb
	9l1mTyZYlaOc48bDxJfB7/CHc9AS9BI7FjaCCch4uFZmnKcRaSm1YNr/ZYmQOt5sQv8Eg06F6Ue
	SXgpwLwrM9FZCs1764jeIolEGyhRO8y/xwyaBnmJo/823SOEHOpBsdW2rkT9+LmIdptyN/Vul+5
	RAXoDvHpOguKlC5T3KuieK6VKkYGrffSRmlYmfAVY3KHCpOd719LlWY9W5AiAozObKwKjkPA/QB
	5QIjJxoGsDkuY3SUhvbebiXVn1aoC/CPaxtXWTN0l3IgGCwHANR/koaEv52qEzcTLJeu9TY8XXH
	gWMZHgTUBMA0Yl4HYNXJuP11H0AkYziTxfpy9toVwVb4jXU7ohcnesBSj6qs0cUySYTtH+la8Q1
	pxSfxMPmTzy3AMro4CzCthHBBoFZ9m/fwSxjRKC6B/Sm2tNpmiKPN4o/v4PlTQMYC27F56uQonC
	/rbxMvpJVObtsRwHgR6JCiM2MEOwVcMIET6/DP1aQw/0LyY1ecQyXPfvNIlBrNQoU9JEkIEQRNb
	kyBE+R5A==
X-Received: by 2002:a05:622a:342:b0:534:e675:4712 with SMTP id
 d75a77b69052e-56050af01e0mr81396521cf.52.1797582189746;
        Fri, 18 Dec 2026 00:23:09 -0800 (PST)
Received: from PuterVIIII.. ([2607:fb91:2679:c0a0:9e1b:a4a9:912f:6c11])
        by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09d06bsm65434561cf.15.2026.12.18.00.23.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:23:09 -0800 (PST)
From: "zelon88 (HonestRepair Software)" <zelon88@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [RFC PATCH] drm/nouveau/kms/nv50-: leave the output LUT off for an
 identity ramp
Date: Fri, 18 Dec 2026 03:22:19 -0500
Message-ID: <20261218082219.85184-1-zelon88@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailFrom: zelon88@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: IN6LDSB2VP4KDUAWO4L2JEZZWBKNEVGY
X-Message-ID-Hash: IN6LDSB2VP4KDUAWO4L2JEZZWBKNEVGY
X-Mailman-Approved-At: Fri, 18 Dec 2026 16:53:31 +0000
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/IN6LDSB2VP4KDUAWO4L2JEZZWBKNEVGY/>
Archived-At: 
 <https://lore.freedesktop.org/20261218082219.85184-1-zelon88@gmail.com/>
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

On a GK104 (GeForce GTX 670) driving three monitors, two of them keep
switching to washed-out colours: blacks turn blue-grey and dark
gradients get a purple ring.  The third monitor never does.  Screenshots,
X's gamma ramps and the GAMMA_LUT blobs are all correct; only the picture
the head scans out is wrong.

nv50_head_atomic_check_lut() runs whenever colour management changes or
the head's window state changes, the cursor entering or leaving the head
included, and each run loads the gamma ramp into the other of the head's
two output LUT buffers.  On the two affected heads, one of the two
buffers shows wrong colours although both hold the same identity ramp:

 - with the pointer parked away from both monitors, each run of
   "xrandr --output HDMI-1-1 --brightness 1 --output DVI-D-1-1
   --brightness 1", which loads the same identity ramp every time,
   flips which of the two monitors shows the wrong colours;
 - moving the pointer onto or off an affected monitor does the same.

Why one buffer shows wrong colours is not known.  Both are allocated and
written the same way, and neither allocation is split in VRAM.

An identity ramp changes nothing, so neither buffer needs to be read.
On heads that can scan out without an output LUT (no olut_identity),
leave the LUT off when every entry of the ramp is within one 8-bit step
(0x101) of the identity line.  The check runs after the size check, so
a ramp of unsupported size is still rejected.  The tolerance is needed
for X: it builds its 1024-entry ramp from a 256-entry colormap, so its
identity ramp is a staircase up to 213 (0.83 of an 8-bit step) off the
line.  amdgpu_dm treats a linear LUT as a bypass in the same way
(__is_lut_linear()), within +/-1, which X's ramp does not meet.

Any other ramp is loaded as before, so the wrong colours can still show
while, for example, a night-light tool sets a non-identity ramp: this
works around the problem rather than fixing its cause.

The problem was traced, and this patch and message drafted, with the
help of an AI coding assistant (Claude Opus 5.5); details below the ---.

Closes: https://gitlab.freedesktop.org/drm/nouveau/-/issues/531
Signed-off-by: zelon88 (HonestRepair Software) <zelon88@gmail.com>
---
RFC because the cause is unknown and this only works around it.  Hints
on why one of a head's two LUT buffers would show wrong colours, or on
how to read back what the head actually fetches, are welcome; I can run
tests on this machine.

Hardware: Gigabyte GeForce GTX 670 (GK104, 10de:1189, VBIOS
80.04.31.00.58) with three monitors: Dell U2211H on DVI-I (never
affected), Dell P2213 on HDMI through an HDMI-to-DVI cable (affected)
and Dell 1908FP on DVI-D (affected).  X.Org 21.1.12 runs modesetting on
the GTX 670 as a reverse-PRIME output sink for a GTX 1660 Ti on NVIDIA's
proprietary driver.

Testing: this change, applied to Ubuntu's 6.8.0-155 kernel (whose
nv50_head_atomic_check_lut() is the same as in v7.4-rc7), stops the
wrong colours on both affected monitors: neither the xrandr runs above
nor moving the pointer brings them back.  On v7.4-rc7 it is build-tested
only (x86_64 defconfig with nouveau as a module, W=1 and KCFLAGS=-W, no
new warnings), and checkpatch.pl --strict is clean.  I can't boot a
newer kernel on this machine, because the NVIDIA driver the other GPU
needs doesn't build for it.  Not done: sparse, other architectures,
other GPUs.

No Fixes: tag, as the commit that introduced the problem is not known.

AI assistance (Documentation/process/generated-content.rst): I worked
with Claude Opus 5.5 (Anthropic) in Claude Code over several sessions.
I reported the symptom, filmed it, noticed that a brightness tool moved
the wrong colours, and ran every test on my machine.  Claude read the
nouveau source and my logs, traced the problem to the LUT buffer flip,
wrote the code and this message, and build-tested it on v7.4-rc7.  I
have reviewed the patch and tested it as described above.

 drivers/gpu/drm/nouveau/dispnv50/head.c | 41 +++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/head.c b/drivers/gpu/drm/nouveau/dispnv50/head.c
index 6a3a93de0..8611cdfbf 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head.c
@@ -30,6 +30,8 @@
 #include <nvif/event.h>
 #include <nvif/cl0046.h>
 
+#include <linux/math.h>
+
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_edid.h>
@@ -221,6 +223,33 @@ nv50_head_atomic_check_view(struct nv50_head_atom *armh,
 	asyh->set.view = true;
 }
 
+/*
+ * Whether every entry of a gamma ramp is within one 8-bit step of the
+ * identity line.  X builds its ramp from a 256-entry colormap, so even its
+ * identity ramp reaches us as a staircase, up to 0.83 of a step off.
+ */
+static bool
+nv50_head_lut_is_identity(const struct drm_property_blob *blob)
+{
+	const struct drm_color_lut *lut = blob->data;
+	int size = drm_color_lut_size(blob);
+	int i;
+
+	if (size < 2)
+		return false;
+
+	for (i = 0; i < size; i++) {
+		int want = DIV_ROUND_CLOSEST(i * 0xffff, size - 1);
+
+		if (abs(lut[i].red - want) > 0x101 ||
+		    abs(lut[i].green - want) > 0x101 ||
+		    abs(lut[i].blue - want) > 0x101)
+			return false;
+	}
+
+	return true;
+}
+
 static int
 nv50_head_atomic_check_lut(struct nv50_head *head,
 			   struct nv50_head_atom *asyh)
@@ -273,6 +302,18 @@ nv50_head_atomic_check_lut(struct nv50_head *head,
 			  size, crtc->base.id, crtc->name);
 		return -EINVAL;
 	}
+
+	/*
+	 * An identity ramp changes nothing: where the head can scan out
+	 * without an output LUT, leave it off rather than load the ramp into
+	 * the next of the head's two LUT buffers.
+	 */
+	if (olut && !head->func->olut_identity &&
+	    nv50_head_lut_is_identity(olut)) {
+		asyh->olut.handle = 0;
+		return 0;
+	}
+
 	asyh->olut.handle = disp->core->chan.vram.handle;
 	asyh->olut.buffer = !asyh->olut.buffer;
 

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.43.0

