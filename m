Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C97C606A31C
	for <nouveau@archiver.kernel.org>; Sun, 29 Nov 2026 16:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=MUmijpFj
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 19B0910EC4D;
	Sun, 29 Nov 2026 16:49:23 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 0A62140490;
	Sun, 29 Nov 2026 16:49:23 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1795970962;
 b=tSjzFciaLm6IOdDqob2IGURRxrkaU4vKTxEUXKCamtgGPpRs2cAEjsZDK/XzzRewTr6tu
 T2kJlY7ebRUVdfJspzxkfo8CzOJ6ludJQaxvXwXULybkVa2Gs7QYs5TibUipQFKpB55pH/p
 eWhpYhvogvabSmgiJOdBqAb1lMHk3WTBLruVur9ehLxjOzWSsDuAh7jiy+abUCZKn62ERnw
 8kDlBXR1K5JbUjdjN75n7i9D7kE5irYLeeVDbAyua7MfbR7nKpNr8KzGiXMmaljQgbQlXlE
 GUSigfbZYO/0S5JCVWX/fnuirmaEeeRYSwB1zX7fNUQZjQTNBF+EKdZRaJAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1795970962; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=OqsMwB7kwl4t8QFBXr4COeNN59UdqrSzlWgOciIisWg=;
 b=bfUuVk2QHf+J4+FAOWCU8NfzQWYVtQ52U03STHrac37/TYabP70ckD5xNN5HO5xpGnnpF
 9dpOff1RXYzAZexOyG5XvKI2yoeLU0ck/UPxyjGV0zwWfdD9cH+lJo5ESilqL9z1GtJ1lBf
 hmU94AG6bs9nqhliVQt9m/VjcgPbb2uJr4Li9BwTufIPGBzLaXWgPy+9hF6PbXD4I4rwPaM
 U2nCqbD5bbw6qTaZh/eGaYLeNun4C5ePqDjFaMW3sJ+BK/vxzoKQ8Cs4LbviFZtpZ81CxeW
 eTwtuznTPfy/qmyd2mjPfsiOPDyA3mz06xmKTb3AD7Ab5pyFtjqo7lIYnMfQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=jaeyeong.cc;
 arc=none;
 dmarc=pass header.from=jaeyeong.cc policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=jaeyeong.cc;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=jaeyeong.cc
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 9490F4015C
	for <nouveau@lists.freedesktop.org>; Sun, 29 Nov 2026 06:00:23 +0000 (UTC)
Received: from mail-244102.protonmail.ch (mail-244102.protonmail.ch
 [109.224.244.102])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5D92210E11F
	for <nouveau@lists.freedesktop.org>; Sun, 29 Nov 2026 06:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1795932010; x=1796191210;
	bh=OqsMwB7kwl4t8QFBXr4COeNN59UdqrSzlWgOciIisWg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=MUmijpFj/iKJ4Kdx+U6YpC5/Dl2qM/6l7PVggZ7qcTithpGafMMCeT3Enypjvf/iK
	 M25nEv8znC7TWAB+QEsGpmqNDYfY7AJUtnuYzLQ9SFJvU/EwQ5F843SL26W+9bDqBm
	 HDc44WoBoW0UAK0fndi+j3Tge0gIsIGcQL3aOJRFSPWDe/tuLeFfG25/RebAzzQsyp
	 Wii8khxmcq5d4bj2CSPB3LCCh5ug1B6peINyS4+iBEJhWpytlXDJkLfXI2jkEwFyiP
	 wAdJVwUvTg72ELPxcodqjLuUCgzi3SfwJTt4n/PIbVmZXfGQaQpRNWurb5UCi9X1K2
	 zQycOYTj2mDvA==
Date: Sun, 29 Nov 2026 06:00:04 +0000
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>
From: Jaeyeong Lee <lee@jaeyeong.cc>
Subject: [PATCH] drm/nouveau: fix PCI device reference leaks in dispnv04
Message-ID: <20261129060000.274231-1-lee@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: e205ae9f7b0ca0fa01aaf0632a7ba3bb03537934
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-MailFrom: lee@jaeyeong.cc
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: I3UOHPA7V55P5Y2GXLU3RN7GCY7ZBMPH
X-Message-ID-Hash: I3UOHPA7V55P5Y2GXLU3RN7GCY7ZBMPH
X-Mailman-Approved-At: Sun, 29 Nov 2026 16:49:19 +0000
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 Jaeyeong Lee <lee@jaeyeong.cc>, stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/I3UOHPA7V55P5Y2GXLU3RN7GCY7ZBMPH/>
Archived-At: 
 <https://lore.freedesktop.org/20261129060000.274231-1-lee@jaeyeong.cc/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pci_get_domain_bus_and_slot() returns a referenced PCI device. The
nForce arbitration and clock paths pass that device directly to
pci_read_config_dword(), losing the pointer and leaking one reference
on every invocation.

Keep the bridge pointer and drop the temporary reference after each
configuration-space read.

Fixes: 2fa6d6cdaf283c05 ("drm/nouveau: deprecate pci_get_bus_and_slot()")
Cc: stable@vger.kernel.org
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
 drivers/gpu/drm/nouveau/dispnv04/arb.c |  6 ++++--
 drivers/gpu/drm/nouveau/dispnv04/hw.c  | 13 +++++++++----
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv04/arb.c b/drivers/gpu/drm/nouve=
au/dispnv04/arb.c
index 1d3542d60..15859ec5a 100644
--- a/drivers/gpu/drm/nouveau/dispnv04/arb.c
+++ b/drivers/gpu/drm/nouveau/dispnv04/arb.c
@@ -209,11 +209,13 @@ nv04_update_arb(struct drm_device *dev, int VClk, int=
 bpp,
 =09sim_data.two_heads =3D nv_two_heads(dev);
 =09if ((pdev->device & 0xffff) =3D=3D 0x01a0 /*CHIPSET_NFORCE*/ ||
 =09    (pdev->device & 0xffff) =3D=3D 0x01f0 /*CHIPSET_NFORCE2*/) {
+=09=09struct pci_dev *bridge;
 =09=09uint32_t type;
 =09=09int domain =3D pci_domain_nr(pdev->bus);
=20
-=09=09pci_read_config_dword(pci_get_domain_bus_and_slot(domain, 0, 1),
-=09=09=09=09      0x7c, &type);
+=09=09bridge =3D pci_get_domain_bus_and_slot(domain, 0, 1);
+=09=09pci_read_config_dword(bridge, 0x7c, &type);
+=09=09pci_dev_put(bridge);
=20
 =09=09sim_data.memory_type =3D (type >> 12) & 1;
 =09=09sim_data.memory_width =3D 64;
diff --git a/drivers/gpu/drm/nouveau/dispnv04/hw.c b/drivers/gpu/drm/nouvea=
u/dispnv04/hw.c
index 8b376f9c8..4b29b77ba 100644
--- a/drivers/gpu/drm/nouveau/dispnv04/hw.c
+++ b/drivers/gpu/drm/nouveau/dispnv04/hw.c
@@ -223,9 +223,12 @@ nouveau_hw_get_clock(struct drm_device *dev, enum nvbi=
os_pll_type plltype)
=20
 =09if (plltype =3D=3D PLL_MEMORY &&
 =09    (pdev->device & 0x0ff0) =3D=3D CHIPSET_NFORCE) {
+=09=09struct pci_dev *bridge;
 =09=09uint32_t mpllP;
-=09=09pci_read_config_dword(pci_get_domain_bus_and_slot(domain, 0, 3),
-=09=09=09=09      0x6c, &mpllP);
+
+=09=09bridge =3D pci_get_domain_bus_and_slot(domain, 0, 3);
+=09=09pci_read_config_dword(bridge, 0x6c, &mpllP);
+=09=09pci_dev_put(bridge);
 =09=09mpllP =3D (mpllP >> 8) & 0xf;
 =09=09if (!mpllP)
 =09=09=09mpllP =3D 4;
@@ -234,10 +237,12 @@ nouveau_hw_get_clock(struct drm_device *dev, enum nvb=
ios_pll_type plltype)
 =09} else
 =09if (plltype =3D=3D PLL_MEMORY &&
 =09    (pdev->device & 0xff0) =3D=3D CHIPSET_NFORCE2) {
+=09=09struct pci_dev *bridge;
 =09=09uint32_t clock;
=20
-=09=09pci_read_config_dword(pci_get_domain_bus_and_slot(domain, 0, 5),
-=09=09=09=09      0x4c, &clock);
+=09=09bridge =3D pci_get_domain_bus_and_slot(domain, 0, 5);
+=09=09pci_read_config_dword(bridge, 0x4c, &clock);
+=09=09pci_dev_put(bridge);
 =09=09return clock / 1000;
 =09}
=20
--=20
2.43.0


