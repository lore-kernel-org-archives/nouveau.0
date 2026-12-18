Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7D9606A32D
	for <nouveau@archiver.kernel.org>; Fri, 18 Dec 2026 17:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KYwlk0rZ
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C59E5113903;
	Fri, 18 Dec 2026 17:00:49 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id A05E54065F;
	Fri, 18 Dec 2026 17:00:44 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797613244;
 b=JY5s6kBa/R0ih5996NhEXfVCuaYyqXRTpxd8JRyf73+goTULxl3b6jQOJlRhX0wJ1ON+J
 27uFRFhui/0mm1LMDRZYhIaFn/HFzwCeWFt5omZ+wmz6PTYDPm1YbLTlQ55LZr7MtCrJZmO
 8iQsrll0KUDP/mNPCRdUuI80UWCRmpMvevSmwngJhU5+yDW7dpJmqZ5pkKAYQIND3b3W1Wj
 vReWFe/7CrtPgL9/+brzIMAb1WPo+CRGJVydAa34wPimuqL0ErqE92O73f566fvqclWKHWf
 O3H1mXCq/ReMQBriPO2NqQrX4GlWuAKhTuE1kp34179olwWANIBB4VumxDcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797613244; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=cvOUrzggAj8hHsfEf5xy2ISK7UQmc6G05R5FlI6vNjg=;
 b=paaQ1OTKIkGZkGjSB5/MYyarKY52grIOfVyMmnATx6wmqDsoI1yEL9L6bqx8XMeEzhhto
 P9YqXfS9hqX/xzzsyJSrMuSeswdKP6lpxHi/6ZvCXGSjiJ/T4XteWXa/+SzPtLL8H7l0PF7
 +MSjLF8nW64Pb8A4rk8e0Yh9ZEEKsSTCo+D80wii8lculZBLsH0hoAlX3dCQYrMDqi9VA/A
 UwnGsky4jhz1LDKmBKzJrAOAzBt9zdJqPX/9L7GGFbsb6elMpDwt4PW5Wb7bE7UgOWs5F2R
 w4HLl+r2GsT6CEOWriVPGXL4k0SNoOKX6Bkf0qu67psPktWZKjcPFSh7FJCg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=google.com;
 arc=none;
 dmarc=pass header.from=google.com policy.dmarc=reject
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=google.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=google.com
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 95FDB40348
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 17:00:42 +0000 (UTC)
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 851F61138EA
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 17:00:37 +0000 (UTC)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f02c63901aso21131375ad.3
        for <nouveau@lists.freedesktop.org>;
 Fri, 18 Dec 2026 09:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797613237; x=1798218037;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvOUrzggAj8hHsfEf5xy2ISK7UQmc6G05R5FlI6vNjg=;
        b=KYwlk0rZXkfNWICQiTM/3FuBTvcB3hiAdfemil1oqhj8LknuQMGskyt4VALbq3PXuc
         O6rllbaasBrwfZZdNplkcEVwocETXrRlfbK+Mj3CUZUyGBlKgHanvJ8L+Pkk24bWYC/A
         6msmj2gdvkIR0FI+layZ3bycBgVxkaiD0X95xEF/H4gS5lkWW8Gl36BKCf2pCv/J4wfY
         BzVVuQM5RXrY2qpJESidrV6g4jx9dlyBiQoinZFyG/Z8F0eQpr5W4iX8iptGa758bVqO
         pbAD28ihdg6IBTWGyyFF4WFyUfFC2UYHDW+EDwpXHnYwb/uZjXNRtAoOsmohBvsNJoWD
         Lskw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613237; x=1798218037;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvOUrzggAj8hHsfEf5xy2ISK7UQmc6G05R5FlI6vNjg=;
        b=Jju2drs7zMNZEBVWHmBVgKWxLpNntBRT63Ly39vZ7ED0/R6bFUIx78OjVortDsvv70
         hLA0T3ndMvfk0oCo7ZnhJhqZ2NHMfO6jHSrLSMVRJrQKhYDEzib+mI/cmSiFlFWlK+b7
         x4bzK8RLAT8uCBbjeFcOd+8UkpMxAtAcgR7FdR0nN5As83HJ0lsuu72yUcAhHFrkofvB
         X+2UH8tiiHEa1QLVT5HYW4dkRQjqN0ME8OoReDKAz3xBtTyF6Ogv73MClOz0v8PAC9qu
         mHkiVyx65FtVJKlzeA2RnuOXHxyF6HYr1VBSbki0n6NDk0o8SQofLYHa967rpNDOftkm
         795Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFtCW8bIIRjnKx1pHqaS6ytGZfUY9SffbfR73XfVtpWSxThR7f3qZN+TOgBK0lbtyten11IeD4O@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF8nY5xr216hVvCC1mKmcUN/V8YbTY/0z6vYxVhsZksuwkPFenJ
	20SJCfKCOt9zow1P1vg1zDjXenVieoWQVuqtXAEFZNnnaNzq5nPqZjt3BV9vs5p/O/vhPePeCWp
	byNsrmLU4kmYXCR5/hIUjC9DHhFyLZdiTaA==
X-Received: from plrx20.prod.google.com ([2002:a17:902:b414:b0:2f4:1500:9ada])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:e88b:b0:2f5:6ea3:162b with SMTP id
 d9443c01a7336-2f56ea316dcmr25980745ad.10.1797613236749;
 Fri, 18 Dec 2026 09:00:36 -0800 (PST)
Date: Fri, 18 Dec 2026 17:00:36 +0000
In-Reply-To: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218170036.1261217-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
From: Priyank Rathod <rathodpriyank@google.com>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Message-ID-Hash: IILXNOT5GCY7236UZX6M2JN3NUGFZD3T
X-Message-ID-Hash: IILXNOT5GCY7236UZX6M2JN3NUGFZD3T
X-MailFrom: 
 3tGYlaw0KB3cmVocjYkmdtVifbjjbgZ.XjhijpqZVpgdnon.amZZYZnfojk.jmb@flex--rathodpriyank.bounces.google.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Bjorn Helgaas <bhelgaas@google.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Mika Westerberg <westeri@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/IILXNOT5GCY7236UZX6M2JN3NUGFZD3T/>
Archived-At: 
 <https://lore.freedesktop.org/20261218170036.1261217-1-rathodpriyank@google.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey Ryan,

Thanks for v2. I'm holding off on a Reviewed-by for now since Sashiko
flagged a few real issues in `pcie_pme_runtime_resume()` that need fixing:

- Taking `down_read(&pci_bus_sem)` inside `runtime_resume` can deadlock
  with `pcie_do_recovery()`, which already holds `pci_bus_sem` across
  `pci_walk_bridge(..., pci_pm_runtime_get_sync, ...)` (and unlike
  `pci_pm_bridge_power_up_actions()`, this runs on D3hot resumes too).
- During D3cold resume, downstream bridges haven't restored config space
  yet (and failed link-ups mark children disconnected), so
  `pcie_pme_walk_bus()` -> `pci_check_pme_status()` can read 0xffff and
  treat it as an active PME since `pci_check_pme_status()` doesn't check
  `PCI_POSSIBLE_ERROR()`.
- If clearing the stale PME promotes a queued downstream PCIe PME
  (non-port Requester ID), or if `PCI_EXP_RTSTA_PME` stays set after 10
  passes, the loop breaks out and leaves `PCI_EXP_RTSTA_PME` asserted.
  Checking `PCI_EXP_RTSTA_PENDING` instead of unconditionally doing
  `udelay(1)` under `spin_lock_irq()`, and queuing `data->work` (with
  PMEIE disabled) when a non-port PME / pending bit remains or a bus
  walk is needed, would cover both the spec timing and the `pci_bus_sem`
  / downstream PME gaps.

On Krishna's points: `pme_poll` only polls `PCI_PM_CTRL_PME_STATUS` on
suspended devices not in D3cold so it wouldn't clear `PCI_EXP_RTSTA_PME`
on the Root Port, and a `DECLARE_PCI_FIXUP_RESUME` quirk would affect all
systems using that Root Port VID/DID (or bring back a DMI list) without
synchronizing against `data->lock`.

Note also a small pre-existing edge case now exposed in
`pcie_pme_probe()`: if `request_irq()` fails, `data` is freed without
calling `set_service_data(srv, NULL)`.

Thanks,
Priyank
