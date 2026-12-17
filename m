Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E94606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 21:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RC+JlAwA
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id CF97F11341A;
	Thu, 17 Dec 2026 21:46:05 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id B371B4065F;
	Thu, 17 Dec 2026 21:46:00 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797543960;
 b=A9hCM58Y9G8OFbwK3efcA6yws+3WcdGZQC4suntO2jKa9nrC9k0cMGTiCDYuf44AlkCja
 UuE/feetHmci3GxspuXk1fcTm+KU7xzpt51FOJLxhwIir1WwJmPY09E3PCaotvStP8SUcAJ
 xuBVdpyyBvgpSeeQ5J8IxFdASgFD8vE/3tLq7CBb8PkBbA6zozZer3uZ4xddq6KHqdCFmml
 GzvNKqdCcgmXFbgjpSeS6ncIyH88UVB2oNb2TtoLtnbdqfCwAYwfXqhD8OC8m4Kcqr1FGRv
 0yLGIwxioKJVGByTRoj6DIGLdGrAVwrCcDA59wCP5ojKfSdrgcbWSfMHMaOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797543960; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=aNSFuDUq869USr8M8ff0W+i0e4BzHm8jbklno3/4zMI=;
 b=ZN56Qeoo4FrYL0HLIzbBzuZnIgbGeKn2tLyWZuEQfvhnOee+sc9vxmYwjh5ij/oL05p8o
 ibfw1OWvGC+VzdDd0R7Oiz6KV0e7NL8uqdfAitJ65RObQRVL3MtxQ7xZiLHgzBaXUsfWa9L
 wFygzxDRvePRk7IHW9i7kxBRfmnpv1K4bBixqMwJ7QQLcck99Tq+ZPiTCqnAm5jL2b6U+ND
 YGbeRNPBUDFPrgxRmtgqM5q5WIUA+w7zNW/2ma0d1eX68M4fkbDYIgF1aIkbPnNBMXp1O7j
 OahP2n30SPJpOdzub8QbdbpQns0sKPrzCyrZfxE/3ljU0OXqsj3AUp+m1Wfw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=google.com;
 arc=none;
 dmarc=pass header.from=google.com policy.dmarc=reject
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=google.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=google.com
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 65194403C3
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 21:45:58 +0000 (UTC)
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com
 [209.85.161.69])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5370210F096
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 21:45:53 +0000 (UTC)
Received: by mail-oo1-f69.google.com with SMTP id
 006d021491bc7-72052d56fbbso1410861eaf.2
        for <nouveau@lists.freedesktop.org>;
 Thu, 17 Dec 2026 13:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797543952; x=1798148752;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aNSFuDUq869USr8M8ff0W+i0e4BzHm8jbklno3/4zMI=;
        b=RC+JlAwAD7mIXA3pxczkl0O1fADzo4phRIO3zZmM/2tz8UnODRYYoxTkhl6/5k5EmG
         P499IuXsiwfvJpL3trkFJl2KIhirQQnU/SndWLD5nhUkVHIr5N1QKmZocQoH0XPCrLIT
         p1T5lHcOX2FvpfQAaAa1SU6mxK/qpRusAilcWlK11uuLFD5qV0zH29VWfY2KqZEXoPkc
         faJcR7hkoFHcDb4UeafettNRhfi4vNkWW3/ouRF8UOal6/DSUbWZ1PhAxBYbLCKatnxT
         +ZVtHqkp29LKsybJ52l2rwdSN8nZeeUMQN/ckPDdjlsirPVuvSF/1U90UjOI1cR9J/Zp
         n3rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543952; x=1798148752;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aNSFuDUq869USr8M8ff0W+i0e4BzHm8jbklno3/4zMI=;
        b=wxDPgf7WtW2lNuZ/4WZEPzwrqukqYtOJOhRhQ+A4AkeztchnoKF/inY8GhcnmgHceu
         e9SZvVf5D8QwDVANRV2T7+erVzlxQAbWnoFCqixuVUXPGeXOSAjvLvjq0dCoUB09Sa8R
         L8Qo9uU8jLia6BxhvNAEmZoDr7MROc2JDZ3TdFTjFzzu08DxN/PC9hE34cgANqRoQ+mj
         DHo8m0YbGkbYQsiFEoIa9AoxWEIYzwrD1bl7RF6vqtR23zZQgUG1wqtS6gOwUV3KH0dt
         /ePVSKRGtsTMgWAWpd0Tj+i2nk+dX3cxy69NwunX86q6nFpp/50jkbWtKSUaSXCGS754
         QsBg==
X-Forwarded-Encrypted: i=1;
 AL+hErGAJLEogeGW6O8qRP86ErIgYjXEuiC3hHfbSggg06BOjD2oaLIPisxQyIUx9IsdLvGYXcA4FNV/@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFrskbFoEXqgJSvTjmNaXcSBk+HbIFgJSlSdyFhfZcQliH3roac
	jFckgFZi4qA888G53oK7l4igvOZy96KdaOHXlIFjxvqHQrIpqcPf2JKMACuKCboo9xdCin8E0Gf
	I3Tsh1gPBeWggtJsnbaJ+4jpYVGOMbztxLg==
X-Received: from ilb21-n1.prod.google.com
 ([2002:a05:6e02:5315:10b0:555:2fa0:8426])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c1fa:b0:582:4f94:d9ce with SMTP id
 5614622812f47-583c00d34a8mr105556b6e.35.1797543952146;
 Thu, 17 Dec 2026 13:45:52 -0800 (PST)
Date: Thu, 17 Dec 2026 21:45:51 +0000
In-Reply-To: <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org>
 <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
 <20261217180611.1137866-1-rathodpriyank@google.com>
 <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217214551.2086490-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
From: Priyank Rathod <rathodpriyank@google.com>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Message-ID-Hash: 4W444Z2D2W4WXBQTGSN7ZHHCCFORMSQN
X-Message-ID-Hash: 4W444Z2D2W4WXBQTGSN7ZHHCCFORMSQN
X-MailFrom: 
 3EFgkaw0KB7EiRkYfUgiZpRebXffXcV.TfdeflmVRlcZjkj.WiVVUVjbkfg.fiX@flex--rathodpriyank.bounces.google.com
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/4W444Z2D2W4WXBQTGSN7ZHHCCFORMSQN/>
Archived-At: 
 <https://lore.freedesktop.org/20261217214551.2086490-1-rathodpriyank@google.com/>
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

On Thu, 17 Dec 2026 13:57:49 -0600, Ryan Brue wrote:
> I did have to clear it in a small bounded loop, because the pending PME=
=20
> doesn't raise an interrupt here. If Root Status is 00030009 on resume,=20
> clearing it once gives 00010009, the port's interrupt count doesn't=20
> change, and the port keeps waking up. Clearing it again fixes that.
>
> One question though: pci_pm_bridge_power_up_actions() only runs when=20
> resuming from D3cold. From D3hot, could this lose a PME that the port=20
> reports on behalf of a conventional PCI device? If that matters, would=20
> you limit this to D3cold if it were you?

On 0x00030009: bit 17 is PME Pending (PCIe r7.0 7.5.3.14), so clearing
PME Status once lets hardware promote the queued PME into bit 16
immediately. Doing a small bounded loop under data->lock makes sense =E2=80=
=94
just re-check PCI_POSSIBLE_ERROR(rtsta) and
FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) =3D=3D pci_dev_id(port) on each
pass so a queued downstream PME isn't swallowed.

For D3hot vs D3cold: pci_pm_default_resume_early() already sets
port->current_state to PCI_D0 before pm->runtime_resume runs, so
pcie_pme_runtime_resume() can't see prev_state directly anyway. If you
want to preserve conventional PCI PMEs from D3hot too, you could call
pcie_pme_walk_bus(port->subordinate) under down_read(&pci_bus_sem) right
after dropping data->lock (guarded by `if (port->subordinate)` since
RCECs also bind pcie_pme). It only touches non-PCIe children with
PMCSR.PME_Status set, doesn't clear port->pme_poll, and avoids any
async workqueue races.

Thanks,
Priyank
