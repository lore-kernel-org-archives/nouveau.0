Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A930E606A323
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 23:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IHuPjcSu
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 91F661134A6;
	Thu, 17 Dec 2026 23:22:57 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 903F54065F;
	Thu, 17 Dec 2026 23:22:52 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797549772;
 b=tx3W7zshTAqaKxD/+VivYjrhe2m24TjgYk6V/RDhBt4p5XsA6dUkgw62XRbeSGCLYa5ts
 OF6g00Q3y2Z9rS6nOhkzOmaB7IMJzOKkVR+8sREprMwdPwL3f+FMosarCrj1MiYT5UbWab9
 6ajM8Mf9V/KDBpHDT+VfpVP9QHpLf24/t3WjPu+elOJL/2n6i9I+YWBeWKklck6mDSOLx95
 hM64fxYwPtg1y0pcBCFp0vK2JQUbqxOBILN6HlrNgPkBAFU9m2JNckpJPt0/Mc0qRAs2H5w
 EN0GWNgmqbpZgGKyUvjsSbKQZ13cjefmwz2cuTk9GtnTu2jatCTr7iNyJwEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797549772; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=j+3urEVdIUE3X+LtNAkrhL06pjn/vvttUNT3NZMeyVY=;
 b=jBq7b8DzmEBwlfbivd0i3o0aBg4m4JADqswQo9z4+bNzs8E6LiQbU4j/i6oOHPLdK03zg
 L5S9H8lEuVezAFawPSlSR37DgGq1kyhmUUgqbDRr55I81y62ZVZOQGrG/eQf33yc+skH+Fe
 VTg2zGvDQ0FaCOOAOzYULvhx0sjgdWdjKKk6o5Z2tnSj3dQ8iIhssUjmv3zBfWSdThWQ5xh
 7nN/3ZhRnoamTLIJwG2L94NTxiVD0eGwW+T2V3Lc0jWu/D767lEKK7J+xz+2MotJsCghN/h
 hUW9wmUXFjhZnmU5gGsoIdhshv8gha3S4kCs7b6ogQ1JSrSZM0LJ5LndpcmA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id B4048403C3
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 23:22:48 +0000 (UTC)
Received: from mail-ot1-f68.google.com (mail-ot1-f68.google.com
 [209.85.210.68])
	by gabe.freedesktop.org (Postfix) with ESMTPS id AD1C210E6A9
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 23:22:43 +0000 (UTC)
Received: by mail-ot1-f68.google.com with SMTP id
 46e09a7af769-86288992de5so14333a34.1
        for <nouveau@lists.freedesktop.org>;
 Thu, 17 Dec 2026 15:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797549763; x=1798154563;
 darn=lists.freedesktop.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j+3urEVdIUE3X+LtNAkrhL06pjn/vvttUNT3NZMeyVY=;
        b=IHuPjcSucgiketDxUg5cIrNvxDRmD4jQDjMJO9wNnSjFGps9j0Bud8Dx6VzHkp/Wy9
         4QQWBf0bVDIeCTm0KVQxs7HXUv5ugaH6adfwmECkXZjPGSfhTAAwBEdHGq0XIC/K474k
         K8exzq4gmCeVBk7MHSJIYdAl8SibgWNIsVd1LTTJE3jJ7HUMLk/PaWjh7CIWm4CktwRP
         9golDC6fUNnOGp4XNjpRDgUkZO/VOg8Ug6ijfTNKMduDu1mPci7zre9YJ1qv50v+yllz
         6HYYx/Kr1BoKLHjpUgdgcZbiIwPmNYdCu/50rnqmyvodNBAE2/uZbd7yjqaEQnUE0ENi
         YJVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549763; x=1798154563;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=j+3urEVdIUE3X+LtNAkrhL06pjn/vvttUNT3NZMeyVY=;
        b=NUXXd+DF1a2hGP2rOFO5zo8QysSBJnoMBgU1G16Oh98KHACetkexi+QLXaFVmVdbUs
         BBRRYgP2ccNM2e8MDxdeaYeTOD6U2hNynQzNWXTfsSTFcAHBD9zDPDlY5RoPx+gTPajo
         VLcS2PuBGVf8ZPWBjyIvLTKFjLnXIrCxyKUkwd37OidKmtp33n/RgzUccKuI8ffwb0Xy
         PqgXvdIDLNlhKCT+mx7ad6xZXkRrCYFwMoyG1inMEfCeyUYEfvp7wV2gh9XaWb6+Ckbt
         XjZk3jYxQrLiluPH8aqUGHGXDLIMnpK5HugvwK5eHestuoWEFddzfJWDWRTfOfpsDYeV
         0XdA==
X-Forwarded-Encrypted: i=1;
 AL+hErH5q5Nsj8fZ+WOoCeU8lsN3hV4geklyz0yfCWUeofojBNc5vHk6UPYJiZtYejI/H7GAbVXBKUxy@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFmQKUzsakKpcrI3WX6RFQjR+Rtm9iQya2CpLpuXd8KorT9t7aU
	2XTmUCQ7Ym4CvCwQ+Hv8ny5ebit2Ie+zbqf67GcVvPr74uowtYR1Dd1V
X-Gm-Gg: AZFdTZfWurTklfudB4g0urGMf5npgWLRBPy0nfMihP1UKQ3eZvarfRncQj/xWNI3ROv
	C2CvH6rK65RVoysAEdo0bmPZBODq7rsIzxVBoJa0Z6ctEcX++dAsB2OSizaISE0P769yPqmxEcV
	WNcA/fd0H+PFUpSS5OPG4d4pweM73kTzneH3FSSbQWgsPdoIcE0SxJI+zJtHgExPz/N/BFDcRsl
	Dy+MLuz4f5owo6P2rEA5pXHvZ8sv3nP7LqkC4olGCaL0Jo5f8Utq8t7c9b3jVPOkJKgQHX9XbyB
	b0Efd4XM508GyDUNr6f1GBoS8CjlaKzRim5UHvKsghGhKmJgLx8zL1BavBPW2MoTGJlW4VOF9s6
	1lRo07pwviUWPiAyzFithPF6yh/A94Xh5MH7an3R9A1J/TK+Ausjz5ZkRFC+9ig+r8aGBsqDxHs
	qqYTEq0MuiMwE/4M5eu3EnCWVj5++NiIXykoyKQ37FXbTwaz0jZAcsPA24zvpmJU2NniUet77/m
	rs2RVDe6LdczX+zPBnF8DOn55kF7a/XVkX4gUss/y5UMKlhgSStUQOL8NhpOATQctz5glCsMo3U
	XBAG14eJob1u0OyOB2NHkodFbJWmO3coZ9AiO6/0oQy4zQpgA2VOL37rFwGgtH3hM/k=
X-Received: by 2002:a05:6830:230d:b0:862:af88:e9bb with SMTP id
 46e09a7af769-86627fdf5b8mr3213480a34.1.1797549762834;
        Thu, 17 Dec 2026 15:22:42 -0800 (PST)
Received: from [192.168.18.110] ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86596200ed8sm9898463a34.24.2026.12.17.15.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:22:42 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Thu, 17 Dec 2026 17:22:36 -0600
Subject: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XNQQqDMBBA0auEWTvFJGptVt6juNBx1AE1koi0i
 HcvFbrs9i/ePyByEI7g1AGBd4niF3DKJApobJaBUTpwCkxqCm10gTRxEzB4v+E6M3aW/NQh9eW
 jTSnnvLCQKFgD9/K63GedKBglbj68r82uv/Un3v+Iu0aNZPvSZG2Z2SythrmR6UZ+hvo8zw/Dd
 N/xugAAAA==
X-Change-ID: 20261216-clear-root-pme-d3cold-cf89b0c5e563
To: Bjorn Helgaas <bhelgaas@google.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797549761; l=5838;
 i=ryanbrue.dev@gmail.com; s=20261217; h=from:subject:message-id;
 bh=xrOC7nOcJjKQJOeNOLxsD1NguoRqevGZTLFdvhcAo3s=;
 b=ncHbQiGT6P3H/W+jHccvm5KmlMoMEYnpPxkwI2j6UJDC9F/qx2+wiFsLmxer7Z8IBYazQUDC/
 M4QHNelBEieBYIEhX5Bc8QdBAYIKxDfm7SRQY7igPN5dCzX/szPZP+G
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=lHwLMCz2WUWpOw8xFJojfw46M6Y4vlnANWryXC4RZFw=
Message-ID-Hash: RELG36LZHOIWNJOYC7ROMDFW734YLHPS
X-Message-ID-Hash: RELG36LZHOIWNJOYC7ROMDFW734YLHPS
X-MailFrom: ryanbrue.dev@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Priyank Rathod <rathodpriyank@google.com>,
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/RELG36LZHOIWNJOYC7ROMDFW734YLHPS/>
Archived-At: 
 <https://lore.freedesktop.org/20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com/>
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

Clear it on runtime resume. Repeat this if the status is set again, since
another PME may be pending. The port may also have reported a PME on behalf
of a conventional PCI device below it, so check those devices afterwards,
as pcie_pme_handle_request() does.

Link: https://github.com/NVIDIA/open-gpu-kernel-modules/issues/905
Cc: stable@vger.kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
This replaces the broken-GPE quirk I sent as v4 [1]. The GPE isn't really
broken: it fires because the GPU's Root Port still has PME Status set from
when it was powered up. Clearing that fixes the problem without a list of
laptop models.

I don't know why powering up the port sets PME Status.

Tested on a Legion 16APH8 (RTX 4060 Mobile, Nvidia's open driver), on
v7.4-rc7:
- The GPU stays in D3cold after being woken, including after suspending
  (s2idle) three times while it was in D3cold.
- Plugging in an HDMI monitor while the GPU is in D3cold wakes it, and it
  goes back to D3cold after unplugging. One unplug wasn't detected until I
  replugged the monitor, but I've also seen that without this patch.
- Skipping the new callback on the same kernel brings the problem back, and
  enabling it again stops it.
- Clearing PME Status only once isn't enough if another PME is pending. The
  status is set again without an interrupt, and the port keeps waking up.

The other models from v4 haven't been tested with this patch yet. It needs
native PME, which I've only confirmed on the 16APH8.

Only PMEs that the port reports as its own are cleared. In case one was
sent on behalf of a conventional PCI device, the devices below the port are
then checked, as the work item would have done. That takes pci_bus_sem
inside a runtime resume, which resuming from D3cold already does in
pci_bridge_wait_for_secondary_bus() and pci_resume_bus(). It only happens
when a PME was cleared.

The investigation and patch were done with the help of an LLM.

I would appreciate testing from anyone with a Legion laptop experiencing
this issue as well. Send me Tested-bys if working, otherwise let me know.

[1] https://patch.msgid.link/20261110-broken-gpe-legion-v4-1-c672bb1c4d91@gmail.com
---
Changes in v2:
- Clear PME Status directly instead of queueing the work item, which also
  avoids the suspend and pme_poll issues found by Sashiko (Priyank)
- Check conventional PCI devices below the port after clearing (Priyank)
- Link to v1: https://patch.msgid.link/20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com
---
 drivers/pci/pcie/pme.c | 54 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/drivers/pci/pcie/pme.c b/drivers/pci/pcie/pme.c
index 4996cc4789f3..0ddcfae2ecc6 100644
--- a/drivers/pci/pcie/pme.c
+++ b/drivers/pci/pcie/pme.c
@@ -10,6 +10,7 @@
 #define dev_fmt(fmt) "PME: " fmt
 
 #include <linux/bitfield.h>
+#include <linux/delay.h>
 #include <linux/pci.h>
 #include <linux/kernel.h>
 #include <linux/errno.h>
@@ -439,6 +440,52 @@ static int pcie_pme_resume(struct pcie_device *srv)
 	return 0;
 }
 
+/**
+ * pcie_pme_runtime_resume - Runtime resume PCIe PME service device.
+ * @srv: PCIe service device to resume.
+ *
+ * Some root ports report a PME from themselves when powered up from D3cold,
+ * without raising an interrupt.  Clear it, or it wakes the port again on the
+ * next runtime suspend.
+ */
+static int pcie_pme_runtime_resume(struct pcie_device *srv)
+{
+	struct pcie_pme_service_data *data = get_service_data(srv);
+	struct pci_dev *port = srv->port;
+	bool cleared = false;
+	u32 rtsta;
+	int i;
+
+	/* The service is being removed. */
+	if (!data)
+		return 0;
+
+	spin_lock_irq(&data->lock);
+
+	/* If there are other pending PMEs, the status will be set again. */
+	for (i = 0; i < 10; i++) {
+		pcie_capability_read_dword(port, PCI_EXP_RTSTA, &rtsta);
+		if (PCI_POSSIBLE_ERROR(rtsta) || !(rtsta & PCI_EXP_RTSTA_PME) ||
+		    FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) != pci_dev_id(port))
+			break;
+
+		pcie_clear_root_pme_status(port);
+		cleared = true;
+		udelay(1);
+	}
+
+	spin_unlock_irq(&data->lock);
+
+	/* It may have been on behalf of a conventional PCI device below. */
+	if (cleared && port->subordinate) {
+		down_read(&pci_bus_sem);
+		pcie_pme_walk_bus(port->subordinate);
+		up_read(&pci_bus_sem);
+	}
+
+	return 0;
+}
+
 /**
  * pcie_pme_remove - Prepare PCIe PME service device for removal.
  * @srv: PCIe service device to remove.
@@ -447,10 +494,16 @@ static void pcie_pme_remove(struct pcie_device *srv)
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
@@ -461,6 +514,7 @@ static struct pcie_port_service_driver pcie_pme_driver = {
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

