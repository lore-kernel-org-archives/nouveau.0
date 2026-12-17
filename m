Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAF5606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 18:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PPVOjLdo
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id BF3091132EB;
	Thu, 17 Dec 2026 18:06:26 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id A809F4065F;
	Thu, 17 Dec 2026 18:06:21 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797530781;
 b=keMlR0n5ZlLiUg7BEM2c6r63FGk/1RNyLuDLh3sptGS8N6jpJsSTnd1ujdUy5EE5BcdCQ
 OR7KZHvrFMxAh0MXNrbp4mDOczZ/3wVkTirsIG4uwL4XLkvmWeTjScQvbMthLiFwAqqhS4f
 NPzypqpw6mTOwwkRkml5jD0ghDfS8NGoSYp/g0IqYvghBhCIToGkIDCKlp17kmSrIvNclNF
 2hKA/ZxTtkrdWTgm0QFWkySKAjtwvQ3bfHZL6FNstN5NC+6Yq2oDJ5TVpHKrJjSU7lGrnLf
 Nluu7UyRmw1zQl4BHtWXhbICWKjSgU1ooLH//tXEdCuyPtRKSTK5ZEYw4G/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797530781; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=kln0q9PUxjL5rFj/10mw+8JBvE21nQLhmeWb0Q2FffY=;
 b=QPjgM5vo+UEnW6Z2gUKaYwwFzgzkv7uyRbwtXInoaJn34Y0GKwtgplpBZK1oqjydzwr+L
 VlT2Pf4AV06qe2Gs0jBQDsRDYujQBkUI0mazpPTksfrVqz75d2yJywwbJNnfDeipES11Mml
 +b8UTg2oqCLtNXaFhrvrSqPnj0U3XG8MxW3w0Zu4P+YPvpDKoQ7vjiwqTiE3l1C3GEhtEBb
 YFuuNm63I4wrx+CyKVbXu4ooxO2+YC+S/jF8AvBRwuCFKtDC0pV9/psk7oHA4D2bgkDksA9
 zCAtiPDrRPHBFE5DEmzpuW2MpzefLcv3UB9heHXk62Fv22GKrbyL9L+c195Q==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=google.com;
 arc=none;
 dmarc=pass header.from=google.com policy.dmarc=reject
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=google.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=google.com
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 07085403C3
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 18:06:18 +0000 (UTC)
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com
 [209.85.215.199])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E92ED10F020
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 18:06:12 +0000 (UTC)
Received: by mail-pg1-f199.google.com with SMTP id
 41be03b00d2f7-cd5ca3840c5so1382989a12.2
        for <nouveau@lists.freedesktop.org>;
 Thu, 17 Dec 2026 10:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530772; x=1798135572;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kln0q9PUxjL5rFj/10mw+8JBvE21nQLhmeWb0Q2FffY=;
        b=PPVOjLdoLaq1A0JjGvWEDvk4/P6mpQk2Wh4F719GEqoi56Yp93KChDu3FTKwRGFdV1
         Nj4CX+nOKAQ/qkLPgkjDnnrfYGRXePxfl385yYnIiUvzm1ul5eMsHiAOZH4ApwJdE2yi
         gESVwtbC6T0VPGoTNJuOYKIGv5+kD8RUSpe5mq6xrdRq5ibZnz4A56Rs12KDI1C9szKX
         F08zXPhtogL/gQ8gjWM9KnUj86PymlYJi2TJXGaoCEAX8q20Q5kZvynwHwLtgre0dN9P
         +/LHrTdNiWq+/kiA2NizugDcNG6amchmPDjq0BaGRHZFJ1TaGxMD1vIgZje4nIjv5NfV
         byzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530772; x=1798135572;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kln0q9PUxjL5rFj/10mw+8JBvE21nQLhmeWb0Q2FffY=;
        b=g+LTPuxnvL8m4fHzwDGsDSOwD7ATniL/zMop1ecvPc3/G1VTqIM+RlTtS6a4U1ALfx
         siWyypiKB/2URnbtqrszmC/KHyvS2f+IpK5TeAGydc3aMRa88iSS+VqmvPf3nImt8plb
         rT1qOwnRgt9egUv3Dm5iG4FNbRZ8LqMYprxPFlRPG0WOYiVQy+dgPTS3jt7SozdnrryN
         lRJ/z/BVRBNhDlIBH0RId8vazhEibRW5+6WJEz9d4tGpwkGNxkzI/rmW6gsSody8X3zz
         aADzj9UFJtIxAfJikzUycOsT90euKjjJiY+tAeD4XrIyKv26BqfQ4mL/5tqYN6sbDmlB
         0b5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHTFVmjqWfjiM8IObvhiI28ZTjuzEHrG4xdEP5rjHE9lKswP1mnJJ1ChQVZXaZH+9ZDxrAyil1t@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGcsGQXGoSE+1o50jI+QiED12ut71sU6zXySNUgGqSF2ocylAAG
	3sgU5UeDWgl5VdEg11+eV9gYK0acUvpZt+Xkuzn6UI7g6RqOGoiwKzfN3LdsypumkilKzy4iHb8
	eP7WhKrNiELIaFhaPWkdnCfw92lHd+48sug==
X-Received: from pgcle14-n1.prod.google.com
 ([2002:a05:6a02:8b8e:10b0:ce1:47f7:7b69])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:10d1:b0:42a:1e17:e659 with SMTP id
 adf61e73a8af0-42a1e17e71amr2814917637.44.1797530772229;
 Thu, 17 Dec 2026 10:06:12 -0800 (PST)
Date: Thu, 17 Dec 2026 18:06:11 +0000
In-Reply-To: <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org>
 <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217180611.1137866-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
From: Priyank Rathod <rathodpriyank@google.com>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Message-ID-Hash: B3ZTODBKFS54ROJZBLTZDZRMPPMY6GKA
X-Message-ID-Hash: B3ZTODBKFS54ROJZBLTZDZRMPPMY6GKA
X-MailFrom: 
 3lCQkaw0KB80AtC07w8A1Ht63z77z4x.v7567DExtD41BCB.yAxxwxB3C78.7Az@flex--rathodpriyank.bounces.google.com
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/B3ZTODBKFS54ROJZBLTZDZRMPPMY6GKA/>
Archived-At: 
 <https://lore.freedesktop.org/20261217180611.1137866-1-rathodpriyank@google.com/>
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

On Thu, 17 Dec 2026 09:01:55 -0600, Ryan Brue wrote:
> Both are valid, thanks. v2 will hold a runtime PM reference until the=20
> work item has run, flush it in pcie_pme_suspend(), and only clear=20
> port->pme_poll if the port=E2=80=99s own PME Status was set.

Instead of scheduling data->work and downgrading the spurious-interrupt
pci_info() globally, clearing PCI_EXP_RTSTA_PME synchronously in
pcie_pme_runtime_resume() under data->lock (with spin_lock_irq) might
be cleaner.

pci_pm_default_resume() has already cleared the port's PMCSR.PME_Status
and pci_pm_bridge_power_up_actions() has already resumed subordinate, so
pcie_pme_handle_request() ends up walking an active bus for nothing and
still shouldn't clear port->pme_poll when no IRQ fired. Clearing
RTSTA_PME directly avoids the pcie_pme_suspend()/D3cold races, keeps
pme_poll intact, and lets hardware raise any PME Pending event via a
normal IRQ.

Thanks,
Priyank
