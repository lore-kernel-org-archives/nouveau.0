Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CD2606A31F
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 00:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQxRNBk0
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 20B7810EFAD;
	Mon,  7 Dec 2026 00:56:44 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 0CC2A404ED;
	Mon, 07 Dec 2026 00:56:39 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796604998;
 b=b0dAwrshfwZVssNlp8yZl8dXsr9Dge4g3hqcKcnPVvtaLcxw1wRHR219FlLktXJ8CVhQM
 3eQdC1sYrxf+bOvwcmc6ILSA+2MbBdKG9qw0VuH2oNe36IRAYapeJ4gOGflVg4XJrR2uK01
 haKqTnAjWAv2emxuJX+L2G3ZK+rNetT7Bjj7BSEFpiM4msCQTcRiiAbj50qDgGzTxCxfW9G
 elX9WIdF27eV/8JoE8GnF8CmZcJOd6Ij0zZO0t0OqtHUE1gK8Q6+1wNKhikStu0jOdEsEZ9
 vQ+jPr5Jmv6SprNrYoD1Y0RZUp61C3oZzulKAtgDcLVV/hl3GK6fntQrYf4A==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796604998; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=OPf7EdViF9EDHwBRjNuYfv6SJ/VwqRh6NLvXuASWqf4=;
 b=MWSfdzfXZN0WFK3rKuQoXyA+MrXgzLrueQVObfoEFvtBVVMvMkbPhd6ZjUu5uhGa2bEaG
 0t3O+AVw5hvV7ia5w6Ot6+f/xR9JRQRziwoHf3yMi+HsxJzJU8TSpOKG8NGELkj1wbMlei2
 3fbPoBXr8ChkGdNV3uFKezLStDvEiwlx0lEJ9zqcKjHeIGsVxF/vrGFLId+r18KDa3MiwbF
 jkmFpu5XiNDN9E2Pw/V0pgh3TmoAUUZZU035i5mOY6+qKkfNQ3Mp7Is56sSuk0cTkhkF6yq
 +8z9BmOZZZUMG64fx5bOhRjScHnSjmLbrC3HnH5Pj9lhN9sjHUf9ahn3gXTQ==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id A99644035E
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 00:56:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 79D8A10E463;
	Mon,  7 Dec 2026 00:56:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CA84460628;
	Mon,  7 Dec 2026 00:56:29 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796604989;
	b=IozS2jPH9dIC7j1JRT4jink4QJZVOB7W8/jHt7CSoPg4DsvFk/fDqJP41ZUkzIJZntAx
	 q2rLUdt2xOTh5EiY2R29DENQ15x4pEWb4L5g1ZNohDdewLHLPPWS8N5hVg4sBkAY0tTiz
	 zN/Y5M12OM76ytKmLrDqRePoxRqCshbcn3GIOEpQEL6MfVAncEgB/hCkX/VzhD/tvCvod
	 SaUr9vCNQ8D18V1YX2UrQ7NkA7qyjrDh0uoJe3iEe6CoNruXXstkij8Ep6Vkb9VXYGj1+
	 rLRwIaNN31xcqtly3EnoFEDof+UI1EOY6ddhh2D6TDUSw5rSftebjQsQSfMoqJ+3JjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796604989;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=OPf7EdViF9EDHwBRjNuYfv6SJ/VwqRh6NLvXuASWqf4=;
	b=EO7njLMw/wSK60EwzEcPNpqR9+MFCa4VISY5cpV/eQAv2LFHLv9pn0vr75p42MoHVFLl
	 o1tRsaUMnigRaJEQqfwH5haHG/QQ3P/i9Ka8YzcEWbyiVVoJx+xEJ/iW5dlUZz3fC7/7Y
	 MLVSXXQ0dUeGhFelRj9pegV2zp8PitO9HUzYoP9gmxvRWSLsLRHA+JGztDFeLp3Q9c4pY
	 cTYt10Y1B1ND3Hl477ytAu+8CLpyBbBY9Gk4M5jD2C32xEurXRjyMKuWFUwCji8hvY09J
	 x3dpMinReks4veY4LyUPxDysOpGl9iMfAm2YP2qvqUPgn5G/98wq8l2QlJqxsmexm0g==
ARC-Authentication-Results: i=1; smtp.kernel.org;
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest
 SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 05AF41F00936;
	Mon,  7 Dec 2026 00:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796604989;
	bh=OPf7EdViF9EDHwBRjNuYfv6SJ/VwqRh6NLvXuASWqf4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=EQxRNBk05K/n7RkEUGCywGLEWkri9ZdoePMv6R9AFkha7TnIAn/tp+smqFCYsGZOY
	 noxqR3zB/6hKnP9ihpUyOx8JW+igVluPG9xNEUIOmgT36zfnXN466k/uvAahE4nK1g
	 0hazbZimync3b0h9ieLcw2643aVXJTtKmh0Zu6G6AzgH6QWhWaRo26zlQMIdnlXLfU
	 C01tk3nLRvO5fDTtKqiOP+CNXeqYFa3Rtiq12jmDlVXC0EqbKFGffYt79oG5sWqeCF
	 dZ4rCYfHeACFmEwmQcWz9OqeHemx5TbEGSiLPvOk/jwYcJp2K1DtR3vWrwZIa/dnEg
	 3FR4aqMrgM+dg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B8B150A16;
	Mon,  7 Dec 2026 00:56:28 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Subject: [PATCH v5 0/3] nova/nouveau: add configs/module options to control
 binding behaviour
Date: Mon, 07 Dec 2026 10:56:16 +1000
Message-Id: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33PwW7CMAwG4FdBOS9T7DhtymnvMXFIE0NzWIsSi
 ECo707ay5iodrH0W/Jn+yEyp8hZ7HcPkbjEHKexBvOxE35w44llDDULVNgAQCfHqbharoXdVZ7
 yWYI62tYidZZJ1LFz4mO8reT3oeYh5suU7uuGAkv3H6yAVJJ8YOw9AWj8ShwGd/n0049YtIIvA
 uoNAatg2HpsnbPGmDdBvwq0IegqMBAparvAoXkT6FdAtXUDLUKv2fDyZmP/CPM8PwFq8y04dwE
 AAA==
X-Change-ID: 20261119-nova-nouveau-gsp-10f8782498e4
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2396; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=bG+uMCF47qnbJrSR4++m8iDKrGPCbp1eryK843py4B0=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrFgQ2w9lBkJ9breT3XgPJa8QkgLxsDbKNP9mFt
 NXFKG4olB+JAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCaxYENgAKCRAMdPNZecSG
 vpnxD/4wV7ArsC/moSl9ug2MZG9k/wXKez4iJ531Z2hMDL+1qkvK8iCA0cHGTFoJ4QFqcYhNfrl
 FwTm60/Hq3EDsnqh+19DYrL8xxUGU5H+qvT1sByu+8yDSN24ymSni+4KNvkByTlCgp58ZUSXCA4
 TYrAxkuiCl3fQohv25iBe8MoARyqkD6FIppYSnKbi0h79K2hoCXIJF8aCWh7X6jAlq+UHQvRyJX
 DRTolmzK6t06Ur9plS9J253uwzlqlsWg0737TDTzPlcuKc0ID7MBGIgyzyTi6neaYYmARsiBytd
 yXqFt/2pTRBPUm7BtQsRzNsUzIZj7fzmBPWJecboyEVxv8EZnF65qFTciwd28w6dDk5fiFffENW
 +iL2ZEsbxwX16zSTlphXBcgwc2v1Df8MIXXthcJFSOM9wZLeUWlfnKlHiXHc7ww2ozm9rXqcrlK
 EwGu2Eghf1Z+4KH1w/sEIoOmROiMHRP7Pvv9qao7mrkLHxEeQHnpYmhEvXqLmJpb8Y/ZUEuqQ2X
 jglea2OcU3jMJM/X/rNqwC0Oi6+kYKhHBKDcngvjZ+lSW+gRDQqVqo/hpSHjYycCw4fSAAfmpAp
 IY6Qa2LpNfx+/w8hhP9+8X88MpS2ehFVQJKIVbvH/ZXu9nFjiV+wOioNK7GHZDTyg2+ruB2+Rag
 DQnNtLaKrebrxoQ==
X-Developer-Key: i=airlied@redhat.com; a=openpgp;
 fpr=10A6D91DA1B05BD29F6DEBAC0C74F35979C486BE
X-Endpoint-Received: by B4 Relay for airlied@redhat.com/default with
 auth_id=1321
X-Original-From: Dave Airlie <airlied@redhat.com>
Message-ID-Hash: TR7SVMDRW7UFRWZG6KNXHKLPW76YS7XI
X-Message-ID-Hash: TR7SVMDRW7UFRWZG6KNXHKLPW76YS7XI
X-MailFrom: devnull+airlied.redhat.com@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 nova-gpu@lists.linux.dev, Dave Airlie <airlied@redhat.com>
X-Mailman-Version: 3.3.10
Precedence: list
Reply-To: airlied@redhat.com
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/TR7SVMDRW7UFRWZG6KNXHKLPW76YS7XI/>
Archived-At: 
 <https://lore.freedesktop.org/20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We want to be able to build both nova and nouveau and maintain the
status quo for now of nouveau binding to all GSP enabled GPUs.

In the future we may suggest switching the default to nova, but
for now the default is to let users use command line options for testing
and developers building their own kernel can set the kconfig.

This version isn't exactly what Danilo asked for, but I think it does
the same thing, a single option that is NOVA only, and nouveau still respects
it.

Signed-off-by: Dave Airlie <airlied@redhat.com>
---
Changes in v5:
- change nova msg (John)
- handle ACPI binding for nouveau properly (Sashiko)
- Link to v4: https://lore.kernel.org/r/20261203-nova-nouveau-gsp-v4-0-eb3e5e111968@redhat.com

Changes in v4:
- use a single Kconfig option (Danilo)
- Link to v3: https://lore.kernel.org/r/20261124-nova-nouveau-gsp-v3-0-e1440479ded6@redhat.com

Changes in v3:
- back to single nouveau patch
  - fixes ctor teardown path (Danilo)
  - fixes passing bind_gsp flag (John)
- nova
  - move to using a function (Danilo)
- Link to v2: https://lore.kernel.org/r/20261123-nova-nouveau-gsp-v2-0-5e8c27aa8555@redhat.com

Changes in v2:
- nouveau dtor path is broken, so fix that before adding the new code. (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261119-nova-nouveau-gsp-v1-0-4cde2bc41132@redhat.com

---
Dave Airlie (3):
      drm/nouveau: only apply DSM side effects to bound devices
      drm/nouveau: leave GSP-capable GPUs to nova-core when requested
      nova-core: only bind to GPUs when explicitly requested

 drivers/gpu/drm/nouveau/Kconfig                   | 20 +++++++
 drivers/gpu/drm/nouveau/include/nvkm/core/pci.h   |  6 +-
 drivers/gpu/drm/nouveau/nouveau_acpi.c            | 31 +++++------
 drivers/gpu/drm/nouveau/nouveau_acpi.h            |  2 +
 drivers/gpu/drm/nouveau/nouveau_drm.c             | 21 ++++++-
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c | 67 ++++++++++++++++++-----
 drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c  | 11 +++-
 drivers/gpu/nova-core/driver.rs                   |  4 ++
 drivers/gpu/nova-core/nova_core.rs                | 22 ++++++++
 9 files changed, 147 insertions(+), 37 deletions(-)
---
base-commit: 113a13cae8c3e8edc0af77df39aa473aef936cf8
change-id: 20261119-nova-nouveau-gsp-10f8782498e4

Best regards,
-- 
Dave Airlie <airlied@redhat.com>


