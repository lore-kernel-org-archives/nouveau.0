Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5557606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 06:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FyD2mw1J
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 900C0112D1C;
	Thu, 17 Dec 2026 06:09:48 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 787084065F;
	Thu, 17 Dec 2026 06:09:43 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797487783;
 b=Ean5jooQCuvaD6t8D5EYpRJLq33LeFOYn52xcxcAoB/JI47YuR1eAz9OqfGJCnk28nVw4
 Ju2nFsKkMQZx85pWR1BYZYTZO9clistxxE4SNcrLJR0Ci+futk5KAIBcAH/oJXtO1MgqMJd
 HVQpU2xsdcZbAaJMFNPdp+5i729KsYKpKyvmjobhn7VCpcR3gd4Sj3ZMOn86WxN7AeJpA2c
 f3AoHM1fBhWvE30/cj/A/NB4ZPQVuRAT1rFMf8/eJCYzkt3nh219cmGOHYI4Yq8wUelEZGc
 OphVyiCbV3+dqHPMVn5ugfsThVvNcYy2IFFuPizlQdBWHoRMQf0Yzmc9NpRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797487783; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=e/KPdKTWD7gvaXxQ3Qu7KRvR48ZwJnapUNxKUdyoVCI=;
 b=XVCsP8OntpixVpDPK2OVs/Xed1Luc0wHK2eLAsc64IaasQRKn1xG+xwQDjTwwXoO3B+nI
 9B3Q3THWJb3OiR0WSCHESBwTZ1iKveK/oqQBsiJQF8Czqv6BoF7ayqrtpB4gyBq7QayugIH
 cRa/5RdzeNldsO/u0K9BsPiE3RnBtZTZD9S/7/IoUXDdQSI5yiBoadhlIGojo5zM/WMB2lH
 nyjFGG0WZh0Ni/6VTNG17SCUbVz7cRiw6WzSq6usjvFsgOmVZZfs6VXlys5QwMExexNT695
 uZ2dnIzDEYC/kEPzPVc6bnd0eb6sXb49aJ+eWiedfyvHPxQs49DIKtjCS1vA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id EE518403C3
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 06:09:40 +0000 (UTC)
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com
 [74.125.231.139])
	by gabe.freedesktop.org (Postfix) with ESMTPS id DAFF7112827
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 06:09:35 +0000 (UTC)
Received: by mail-oo2-f11.google.com with SMTP id
 46e09a7af769-863208c7496so98800a34.0
        for <nouveau@lists.freedesktop.org>;
 Wed, 16 Dec 2026 22:09:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797487775; x=1798092575;
 darn=lists.freedesktop.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e/KPdKTWD7gvaXxQ3Qu7KRvR48ZwJnapUNxKUdyoVCI=;
        b=FyD2mw1JEe3G4qUO1L39L04RMHDpP3wok8KmVvJidyMkTg8RL7aLS58Rmuvd5O6Ikj
         Sz1Zp9D/F2FI0Li84BmQd/D9cd20pZnkVynWsnzyVz8lIFuhV40lJ2nhgs2MBlZmh40T
         bLf/Wx/6BU4FajbMjQQN/r7WTP5VjdXQF9+Ole8fXfbB3qd8g47aOKBrgMRtA6f1IGDl
         BolppO6imxKnSfO/lBGB2i6Tj/Do7+20D2HYv5HuxXVta8L6XDFF7KAi9gxG9HCwCZQ/
         mO5nIiBnEDyCyxCgrnsf+pY/2XmeiI78Zdvf5va8WpErJJAnNt2As5/1NAbIk/5SbcKF
         IxDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487775; x=1798092575;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e/KPdKTWD7gvaXxQ3Qu7KRvR48ZwJnapUNxKUdyoVCI=;
        b=bMTa8+5pWokcpxMn+NMZHT0YLzeaXGcDvi6H+yhnZZnI+9DwrGfxpaj3kY30/bS4ZG
         fccCiND+UuJ16z4hbMSi+fAMTQCtfDhWu+quVlhT23EJv9RVHGiK3fhBUAlnqUesE1zc
         p/BvAygUyuUIw+Wh4kO5ogtWzUYP1zAUb1lkoujUe1h/8DgVIvMj3QuilzPZ1tjdWqdQ
         ayMPNgadX8OBoXaTj3SiIQnfTAZ1JHYZA6L3Hdfpxii/q4u0k3Ie0YDrgOqapTh4qsmH
         8Yq9ohoDbmgc+jXq04q9/KNGYmC73LRn02V+v2B98x284BFJLN6Yx8yQXWXLFsZ72hVz
         N5vA==
X-Forwarded-Encrypted: i=1;
 AL+hErE/1ulxMaqJrt5Swiz3pmQWuRDlwzMWI3w8Qpjc1JkA/DdgVP7CuGe+08t/sUlhvC523JmuZOS6@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHfHHDnlugzMO2f63eDpxkNQGdtlzKrSDXLIP/nFfQsqrG0LoVi
	WwamyH2e7AeIYzoLNMXDo6BZfjOgsY6ymBqtjDgXlV6jIYvoRSQ2PgRF
X-Gm-Gg: AZFdTZcl5qKgZ9LSR5G9tqXaVtklJTG7XwVsLbw7iAh8k9gdSpH19dJlC8G/V6IruCN
	KNkP3WcHfUlkS1/W7BRiQ8Q8uOQ1O1jKGz8GeF+6wlA4bkM5vdVmH846MIY7kyWOcIgTHMtTNFp
	PFtwnvfUAEHRUBmKbAk5oPUzOnC923H1OT41tZN1zDUmEJGGiDtFyiPOm10xiefgCv6AklQ9WYz
	e6xW+MBuY4ETbKY7MXmeVwV9u2mVWyuW5WfYfC1q2yrL+wWu5X2XwZLweYPuMp/nuK7/OxYyZ81
	Mm06PbVwrmPDOnzKGxp8DqlP88Czyt7XoCy66Mx8x/VHBFCpAiESfqKY9RuWo912KuqXNSLVcdD
	FWI54dqaAqOfftG00NPf6N/RMnVQZy8IsgVWiJS+OAjGUigXcMzrhr0fmyzDBYMjL7GBtaSiwyv
	o/zDvPMnBjeLbZfjQyWxi9EvGG5eT+qMv2V3+82AcX3RRZRvYH/atVcOBV309K05IFvpe7R1QjL
	7OrQNkXaBKgSbFyGFOfuWSl726OKniQZ12nZW+uHGcZfN2pUn5ziKapTkeyriya/Kjb/ngbGE1A
	OWuwQGhlLfGK2OvsAHis8Z4hxmiGKmFwudzT6yw/G42ZhA==
X-Received: by 2002:a05:6820:2015:b0:70d:d3a7:24bd with SMTP id
 006d021491bc7-725d7d63ab3mr556821eaf.49.1797487774938;
        Wed, 16 Dec 2026 22:09:34 -0800 (PST)
Received: from [192.168.18.110] ([2600:8804:5716:d800::236f])
        by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71e01122e7bsm6303123eaf.7.2026.12.16.22.09.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:09:33 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Thu, 17 Dec 2026 00:09:27 -0600
Subject: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwG4KuE/9mArVi2XmXswaVxCzgrqYyBe
 PfBvgN8B5q6aUOmA64fa1ZXZAodQV7T+lS2gkyIfUwhhsSy6OTste68vZXLIHUpLPPl+uhl1DE
 N6Aib62zf/3u7n+cPK1K18mcAAAA=
X-Change-ID: 20261216-clear-root-pme-d3cold-cf89b0c5e563
To: Bjorn Helgaas <bhelgaas@google.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797487772; l=4530;
 i=ryanbrue.dev@gmail.com; s=20261217; h=from:subject:message-id;
 bh=apNJZ/vosM1qlkVsZzhbml6uvrRGRv9xgfaCuur4KSg=;
 b=NlLXCdaTlD0MAdmXKct7KF14yVzfxL1hVYLWQh4hvC2p6/HXQvQUyRjMJSaiukgKtshHGvwuH
 cTJqB2sLlF/A69OT8Qlc7YNyLD18o4XCVK8lnLK3blHvSVKebMA4Kro
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=lHwLMCz2WUWpOw8xFJojfw46M6Y4vlnANWryXC4RZFw=
Message-ID-Hash: LLCUMHBMLK7EBSFOZSM6TCD7IMMCXYJ7
X-Message-ID-Hash: LLCUMHBMLK7EBSFOZSM6TCD7IMMCXYJ7
X-MailFrom: ryanbrue.dev@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Mika Westerberg <westeri@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>,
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/LLCUMHBMLK7EBSFOZSM6TCD7IMMCXYJ7/>
Archived-At: 
 <https://lore.freedesktop.org/20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com/>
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
Port from D3cold sets its PME Status, with the port itself as the
requester. No interrupt is raised, so nothing clears it. The next runtime
suspend then triggers a wakeup right away, and the GPU never stays in
D3cold again.

Check for this on runtime resume, and let the existing work item handle it.
Since this can happen on every resume, make the message about spurious PMEs
a debug message.

Link: https://github.com/NVIDIA/open-gpu-kernel-modules/issues/905
Cc: stable@vger.kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
This replaces the broken-GPE quirk I sent as v4 [1]. The GPE isn't really
broken: it fires because the GPU's Root Port still has PME Status set from
when it was powered up. Handling that fixes the problem without a list of
laptop models.

I don't know why powering up the port sets PME Status.

Tested on a Legion 16APH8 (RTX 4060 Mobile, Nvidia's open driver), on
v7.4-rc7:
- The GPU stays in D3cold after being woken, including after
  suspend/resume (s2idle).
- Skipping the new callback on the same kernel brings the problem back, and
  enabling it again stops it.

The other models from v4 haven't been tested with this patch yet. It needs
native PME, which I've only confirmed on the 16APH8.

Two limitations:
- Nothing stops the port from suspending again before the work item runs.
  In practice the autosuspend delay prevents it, and otherwise the next
  resume tries again.
- The work item clears pme_poll for the port, even though there was no
  interrupt. pci_acpi_wake_dev() already does the same.

The investigation and patch were done with the help of an LLM, and the
patch was reviewed locally with Sashiko until only low items were
remaining.

I would appreciate testing from anyone with a Legion laptop experiencing
this issue as well. Send me Tested-bys if working, otherwise let me know.

[1] https://patch.msgid.link/20261110-broken-gpe-legion-v4-1-c672bb1c4d91@gmail.com
---
 drivers/pci/pcie/pme.c | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/pcie/pme.c b/drivers/pci/pcie/pme.c
index 4996cc4789f3..b6a26b692b52 100644
--- a/drivers/pci/pcie/pme.c
+++ b/drivers/pci/pcie/pme.c
@@ -204,7 +204,7 @@ static void pcie_pme_handle_request(struct pci_dev *port, u16 req_id)
 
  out:
 	if (!found)
-		pci_info(port, "Spurious native interrupt!\n");
+		pci_dbg(port, "Spurious PME!\n");
 }
 
 /**
@@ -439,6 +439,31 @@ static int pcie_pme_resume(struct pcie_device *srv)
 	return 0;
 }
 
+/**
+ * pcie_pme_runtime_resume - Runtime resume PCIe PME service device.
+ * @srv: PCIe service device to resume.
+ *
+ * Some root ports report a PME from themselves when powered up from D3cold,
+ * without raising an interrupt.  Handle it, or it wakes the port again on the
+ * next runtime suspend.
+ */
+static int pcie_pme_runtime_resume(struct pcie_device *srv)
+{
+	struct pcie_pme_service_data *data = get_service_data(srv);
+	u32 rtsta;
+
+	/* The service is being removed. */
+	if (!data)
+		return 0;
+
+	pcie_capability_read_dword(srv->port, PCI_EXP_RTSTA, &rtsta);
+	if (!PCI_POSSIBLE_ERROR(rtsta) && (rtsta & PCI_EXP_RTSTA_PME) &&
+	    FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) == pci_dev_id(srv->port))
+		schedule_work(&data->work);
+
+	return 0;
+}
+
 /**
  * pcie_pme_remove - Prepare PCIe PME service device for removal.
  * @srv: PCIe service device to remove.
@@ -447,10 +472,16 @@ static void pcie_pme_remove(struct pcie_device *srv)
 {
 	struct pcie_pme_service_data *data = get_service_data(srv);
 
+	/* Keep pcie_pme_runtime_resume() from running until data is cleared. */
+	pm_runtime_get_sync(&srv->port->dev);
+
 	pcie_pme_disable_interrupt(srv->port, data);
 	free_irq(srv->irq, srv);
 	cancel_work_sync(&data->work);
+	set_service_data(srv, NULL);
 	kfree(data);
+
+	pm_runtime_put(&srv->port->dev);
 }
 
 static struct pcie_port_service_driver pcie_pme_driver = {
@@ -461,6 +492,7 @@ static struct pcie_port_service_driver pcie_pme_driver = {
 	.probe		= pcie_pme_probe,
 	.suspend	= pcie_pme_suspend,
 	.resume		= pcie_pme_resume,
+	.runtime_resume	= pcie_pme_runtime_resume,
 	.remove		= pcie_pme_remove,
 };
 

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261216-clear-root-pme-d3cold-cf89b0c5e563

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

