Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06B3606A31A
	for <nouveau@archiver.kernel.org>; Mon, 21 Dec 2026 05:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwbTvmHF
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id AB39010E8AD;
	Mon, 21 Dec 2026 05:45:43 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 94FA44067D;
	Mon, 21 Dec 2026 05:45:38 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797831938;
 b=lmUGlVuEvKUCduze77AK6U76kBnLx6n99Z3uk00dEOati8kLhmbmrEiIuAR8SejIhlcuv
 ZEE90Ou8RupPRMY2BoLkNq7ZI01YULZKsE4BoLnx82xKvzIoYvcUd5f04VmHoPXc2QxkYrP
 /Y65IGuHOw+kYx4avheb1rUU59jdV9U2zniMUsCje7Mknd+5i/rWg3zMdVcfRQE4FTonvRt
 3/RoOZXwcM0iTUv3q/RPqs0MPXJGqjCwDW0kwyHBrtFv5vo3Y3HWPZ0t/nc2HfylTNOJ7Uq
 KEc5NMOM/428H4IenEHW6OxPYZOA5psjUV+wBcWBPI9CZRTxyPf49Gp+hwdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797831938; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=Jf42gm3tb38Lg5bsigCBtLWCD4/9Cw99mZti5gvnDsc=;
 b=h0z0z72axYMGelxRbblIRCByNi6EuyDyV4zeQAjDNq6NGdojNJifGmdZRIglV/LLox15a
 expMD5vZXN/So9S9IjzWXWQl5WFmxshyPCSNZcoe/skZlm+ddhgxNUpE/ScKxtn7TwOEzg0
 ZWdR25dDx6DkCWg8VKZVwRj9ysweHwgL4HR2SCqeracz6JMU4HWlP3DDqlRpXYCcO3wen0K
 hwkMvXzP47GXaNf6wJXMb3B5IaIA1JLlLcHWhCaYG7LxYeH5hjDEdehgw+H/2uY07MoHA90
 GDKxJWrZjriqMER2KMlIylNMZIUwfzGaveJH9Ds6S7hhiEXi/WGJcwd93Abw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id E37F540348
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 05:45:36 +0000 (UTC)
Received: from mail-oo2-f7.google.com (mail-oo2-f7.google.com
 [74.125.231.135])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D1B9C10E726
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 05:45:31 +0000 (UTC)
Received: by mail-oo2-f7.google.com with SMTP id
 46e09a7af769-86667e950fcso133160a34.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 20 Dec 2026 21:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797831931; x=1798436731;
 darn=lists.freedesktop.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Jf42gm3tb38Lg5bsigCBtLWCD4/9Cw99mZti5gvnDsc=;
        b=VwbTvmHFchHQC56J/Gk1YgYlgollyS4w4k4ppfbQi+3ICSpUtDVf3jg8I9AUYo5Tih
         9g8hlMaIbUzFDiGlrghClAuDCF7dj0Ksi0n6F7WrqpGdyxyNY0xbfIjfr4WuyVqGSsio
         uGZVcgomv47rT6womerC1IiH2BHPk7o7rq0uVvrKQxDVhpP0HaaZJ3jDX4+QceiQZjpC
         3sNm3q3hI6Kte6lzk763/61vbcjFsKRvHvXOnB71/zeKjtJ5Pwe91djiqUJv4CFHHzxQ
         jrm2/ZBzRYRhA1GyXIkJtn3OqWsxQBW0zdzCUl22u6rP1o6BCTxZN7Ihe5gjYlBeSKAB
         tK6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797831931; x=1798436731;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Jf42gm3tb38Lg5bsigCBtLWCD4/9Cw99mZti5gvnDsc=;
        b=baBK18N1wLud/tb7c0MD1HRFclqyTrb/nktzTvZkTyyUE55FrDU9xIIuDUOSq104Qx
         JalynxBGCt0HqjV7/ecTL0oeejxvUGcsfGSy9mVFl7G+R4dvFAyrEkSBUhCAELPHJGx7
         y++QMkma8bvjOGp8FaNsdgWi/8zaTXp9xYJljyziVq7zxtLc5g4NBNOOdwzyMZfhRuDq
         KSv25wYkywqYt5GDCIsiSzTwqYytE8ktWV+0/ezRFNCRVHJnMu/YsQhq4WBuXixGksxD
         txrZHGF6bTORLPHGEQg77cpWfKck/KEXSI79n/XeuzeusudtK9p4i6bqVx2buc1NxOX8
         InbQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG+76bhTy/T24JMo92XMRpV/YpZQ33aidmabmPshVjzKNawSs6Y+EhwQ7/aV0hCo6g2MFW1ImIp@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGGoBuDRawyoYQZAaDbiiMoJvb+QYEAJLjmjbtI6IMjIv3Dra9A
	SINCiLTiay0BKJgceILgwD56G/1eFCgCPigSpPEzPFcp2dxsi7gUMeg4
X-Gm-Gg: AZFdTZeN4SuEm9jsqoDTCIuOiOhCb2fnlat+52OBXPeFGPT+xzzdYKTYDUq7rR6NaFr
	lhNCrz4FwAMB7/pnZwJbBZCeQ4Xxwkj8PyTm3Uy5UYJc2pcWJiVJYh8+XfLjIM9jtXpcXWqD2g7
	CcF3Zuex6u7EAZQvkgFb9aO+6Dnv0AiQ5N1oLMR8ydp1QxiEu3Fm+L2FxqIsB9GjdUV3Vx8gnI4
	SEZJjkkEVmgd4h6ZOQ3Q3cw736Ls2YRbp57UiMG7163ZnRRXwZrrenrahKeaXMEig2XZUS8BErR
	Vf+UtcFYEWzueGpbb1ckAf2vXuGGfSAq/ch4TiEhCcYFLKgyAMLRhkpVv/GP9GS0uwCkPn/OlJ2
	ZdVPyRdvT6GE1dWFNJ3QA985YsULYHcOGeqHD9V9ZV5w1EbO+rSn6Z0BgW5PKPjsij7e99MX5sR
	pjptxoB4DGLLxfuVGQA7H97LJWHIXTcL9ZbccfVJxU+/uqn4oNQ6J2t+mc99cuKDPzh7YArG5An
	mRxPdbFNtCvruDLM9KLZYUvdoXeJJKCmubULsBaxXEigAY0B4YH5HdeMwdTQ5kL/MPW5BdtmoAu
	AHOp6t9B2teuqSwVvPRtI9G/51duc+HAO91cxTewPAP32aDQLeF8bKT/uQ==
X-Received: by 2002:a05:6830:230f:b0:862:c6cb:2e09 with SMTP id
 46e09a7af769-8664e8c5286mr4442397a34.13.1797831930882;
        Sun, 20 Dec 2026 21:45:30 -0800 (PST)
Received: from [192.168.0.118] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id
 46e09a7af769-866537172e9sm5729664a34.2.2026.12.20.21.45.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:45:29 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Sun, 20 Dec 2026 23:45:24 -0600
Subject: [PATCH v3] PCI: Clear stale PME Status on AMD Phoenix Root Ports
 on resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-clear-root-pme-d3cold-v3-1-33c1e56f44af@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NQQqDMBBA0auEWTslk0Sbuuo9SheajBrQRqJIi
 3j3olDoptDtX7y/wsQp8ASlWCHxEqYQH1AKnQlwXfVoGYOHUoCSqiBFBbqeq4QpxhnHgdFrF3u
 PrrGXWrqc80JDJmBM3ITn4d7umYAuTHNMr2Oz0F4/4vmHuBASOt1YZWprtJHXdqhCf3JxgF1c1
 F+KQkJJVpKhmjyrb2Xbtjdbwp39AAEAAA==
X-Change-ID: 20261216-clear-root-pme-d3cold-cf89b0c5e563
To: Bjorn Helgaas <bhelgaas@google.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797831927; l=4467;
 i=ryanbrue.dev@gmail.com; s=20261217; h=from:subject:message-id;
 bh=rpsvDLXtvCHiREMEd0ERhNzZogt+xCymVMmqpm2gK94=;
 b=wptK0eBZySVXSLfLAvV70m5Rx62ilCQyIfSkRmHHzXmpYN0GUAYjizG40ZTOe8KJQ7wo5o897
 iFYg+U9gPRjDlX0J+fodBa9RLMrbW6aebnjPoCBrWQUoj2Zv/kAp4dc
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=lHwLMCz2WUWpOw8xFJojfw46M6Y4vlnANWryXC4RZFw=
Message-ID-Hash: 3XEAQ5VNOWJ35YFNI3YC3ICGFBJXHNW7
X-Message-ID-Hash: 3XEAQ5VNOWJ35YFNI3YC3ICGFBJXHNW7
X-MailFrom: ryanbrue.dev@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Priyank Rathod <rathodpriyank@google.com>,
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
 Mika Westerberg <westeri@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org,
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/3XEAQ5VNOWJ35YFNI3YC3ICGFBJXHNW7/>
Archived-At: 
 <https://lore.freedesktop.org/20261220-clear-root-pme-d3cold-v3-1-33c1e56f44af@gmail.com/>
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On some Lenovo Legion and LOQ laptops, powering up the Nvidia GPU's Root
Port (AMD Phoenix GPP Bridge) from D3cold sets its PME Status, with the
port itself as the requester, and sometimes another such PME pending
behind it. No interrupt is raised, so nothing clears it. The next runtime
suspend then triggers a wakeup right away, and the GPU never stays in
D3cold again.

Add a resume quirk that clears these PMEs, waiting for pending ones, up to
a bound. PMEs from other devices are left to the PME driver.

Link: https://github.com/NVIDIA/open-gpu-kernel-modules/issues/905
Cc: stable@vger.kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
This replaces the broken-GPE quirk I sent as v4 [1]. The GPE isn't really
broken: it fires because the GPU's Root Port still has PME Status set from
powering up. I don't know why the port does this.

Tested on a Legion 16APH8 (RTX 4060 Mobile, Nvidia's open driver), on
v7.4-rc7:
- The GPU stays in D3cold after being woken, including across three
  s2idle suspends.
- Disabling the quirk brings the problem back.
- Clearing PME Status only once isn't enough when another PME is pending.
- HDMI hotplug wakes the GPU and it returns to D3cold (tested with v2).

The other models from v4 are untested and may use a different Root Port.
If yours is affected, please send "lspci -nn".

The quirk only clears PMEs the port signals for itself, and leaves others
to the PME driver. It doesn't take the PME driver's lock; at worst, a real
PME arriving during resume is delayed until the device resends it.

The investigation and patch were done with the help of an LLM. Tested-bys
from other Legion/LOQ owners are welcome.

[1] https://patch.msgid.link/20261110-broken-gpe-legion-v4-1-3668ce0c2efd@gmail.com
---
Changes in v3:
- Resume quirk for the AMD Phoenix Root Port instead of a PME driver
  change (Krishna)
- Clear only the port's own PMEs, waiting for pending ones, and leave the
  rest to the PME driver (Priyank, Sashiko)
- Link to v2: https://lore.kernel.org/r/20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com

Changes in v2:
- Clear PME Status directly instead of queueing the work item, which also
  avoids the suspend and pme_poll issues found by Sashiko (Priyank)
- Check conventional PCI devices below the port after clearing (Priyank)
- Link to v1: https://patch.msgid.link/20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com
---
 drivers/pci/quirks.c | 40 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 4a02fc80755d..909570597f74 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -6370,6 +6370,46 @@ static void pci_fixup_no_msi_no_pme(struct pci_dev *dev)
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_PERICOM, 0x400e, pci_fixup_no_msi_no_pme);
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_PERICOM, 0x400f, pci_fixup_no_msi_no_pme);
 
+/*
+ * Device [1022:14ed]
+ * When powered up from D3cold, the Root Port sets PME Status with its own
+ * Requester ID, sometimes with another such PME pending, and without an
+ * interrupt.  Nothing clears it, so the next runtime suspend wakes the port
+ * right away.  Clear those PMEs on resume, and leave others to the PME driver.
+ */
+#define STALE_ROOT_PME_TRIES	16
+
+static void pci_fixup_stale_root_pme(struct pci_dev *dev)
+{
+	u32 rtsta;
+	int i;
+
+	if (pci_pcie_type(dev) != PCI_EXP_TYPE_ROOT_PORT)
+		return;
+
+	for (i = 0; ; i++) {
+		pcie_capability_read_dword(dev, PCI_EXP_RTSTA, &rtsta);
+		if (PCI_POSSIBLE_ERROR(rtsta) ||
+		    !(rtsta & (PCI_EXP_RTSTA_PME | PCI_EXP_RTSTA_PENDING)))
+			return;
+
+		if ((rtsta & PCI_EXP_RTSTA_PME) &&
+		    FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) != pci_dev_id(dev))
+			return;
+
+		if (i == STALE_ROOT_PME_TRIES)
+			break;
+
+		if (rtsta & PCI_EXP_RTSTA_PME)
+			pcie_clear_root_pme_status(dev);
+		else
+			usleep_range(10, 20);
+	}
+
+	pci_dbg(dev, "Gave up clearing stale PMEs (%#010x)\n", rtsta);
+}
+DECLARE_PCI_FIXUP_RESUME(PCI_VENDOR_ID_AMD, 0x14ed, pci_fixup_stale_root_pme);
+
 static void apex_pci_fixup_class(struct pci_dev *pdev)
 {
 	pdev->class = (PCI_CLASS_SYSTEM_OTHER << 8) | pdev->class;

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261216-clear-root-pme-d3cold-cf89b0c5e563

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

