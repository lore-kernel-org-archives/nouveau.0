Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BB8606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 19:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X8MWdfhz
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 1ECE010F086;
	Thu, 17 Dec 2026 19:58:05 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 0A21E4065F;
	Thu, 17 Dec 2026 19:58:00 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797537479;
 b=HPE/k3qsiDa8Ag0U4JiDlcWFGlIyHaga0W+/1DiBtQlAKziJWJs+Ye3dP7+iHqoXvdRlf
 jFssp15Gb5NQwvvbl1EvJ1iGUQfuHambFXDm1K8B9fKKFqES2dl80/2z6Xc/CnuKqX5eSUN
 xpxc7lZwlXiEB3k61HVGINaq5hX/j2CUVWW55DzmuQz1IZQO/B29yES+4K+joUZrY7phlcz
 3ImDiMHDogeq1PpqbLBC25JV9+DAM1X+6wGdevJA3UFIEWs72SAObRLP/ewb0G7sMt+bORO
 c5ou6cilB2dCMAHPHgPCMMWigL5hvc6STowwowbyUrw6jPOuDNPDyJ3YyUKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797537479; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
 b=vZ88SxGK3UFIoQtSV4KxHr0Hv2WTNvm6pihmZmlaAztNNaEFkGN22+WxIrc22uTUNXuFo
 3sMkuJJ8FeKelAOouJK6FhES1yWV0YLNIedEAibIbCy2f9x77T/ipZDpMUBW7lkHeQJe6FO
 6pV2TNZUi/P7RsIKR2wFO+G+HRRvqzcWR30Ff0QIEbVHyZ1dGu/pH0xqWQ4kqz4shQQLuA8
 J69FJwq7nZY/FPR9kMAS3AmUoclzCE+xWQXTZFd/9BQwIBzq0wI5/Bf8EO47RdGrh31+EBc
 hsv2IfVWr4s3Rwv4pTS7MuDvecGftxx74zKRACjxsroR+40sowV/oAfO0Kmg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 1D817403C3
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 19:57:58 +0000 (UTC)
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com
 [74.125.231.138])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0B26B10E635
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 19:57:52 +0000 (UTC)
Received: by mail-oo2-f10.google.com with SMTP id
 46e09a7af769-8654beabcaaso400257a34.1
        for <nouveau@lists.freedesktop.org>;
 Thu, 17 Dec 2026 11:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797537472; x=1798142272;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
        b=X8MWdfhzvXr1xi8PzgaU1V/QnBb92suYXgomBzNcMTPs7XtYnGEyaEOArFSI+M9NIj
         DmUo4goq80bZKU6iN07L+oyEey5I+oqJKhF610bR5MKjEEh4z/HRpX841Cpn+1RigMTy
         DDmSElw7HDHD3oF6C215KTJ7GoMFYvvcigANBFNzBdvOVTlz045YOhSSSqACeM0MRrCJ
         VGQGbzA9kyvu4aEGD7Fl/G4NqgoIViyqE7GZwhkw+4tgCmVIcbGsagizbcAKHjgTQ7eD
         RgpojeOh1jliIxhpmQam1mR743Prr0sib/808sNdgwEas81QcJ7rKeeA46cskQ3bbo6V
         QISA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537472; x=1798142272;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
        b=2rNV9EfjKVftpn502/Rac/plxJBVPMQmsGlL3R7U9A0s9C5d0CvviCSShJx2C3UMPP
         egBVlJ5pEtcLJC79EzYUo/tQvwiUL5bhAkG1CF6hiNTuROTatpgW2imqFOa+5p3fi+UJ
         kyoJfpIsbxE13yJmCVBbxlIJ7u0SjeSAtm8pA3TiB3xTOwD0tSTCk+EhDbQVx2t1tGr1
         83J/1aF/aNBP+eMB4aWD3L8qvVPxflDxPDYOAkQNW9tsE9ZFHyCgxvq04fZZmq+gYFFR
         A8yvzGh0OyY5MM3JmYOoscrCY6AFqdotEsZ0ao/n/byb4W8k8pRvS18HbgIr27bwuVLu
         5suQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGvYWaa/Ub77NRM+XWwxwqTwzgkU7jSf110E50tPqACfC64VMfWFzcWUhAkCYn6oWpDUa0oqHXf@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFM9ucUg1dJ3hu3dprsFHrM5B2s4vk229zIf6QBy5MwpfoujYtc
	9BGzaCeqdsXAmlvNT9uEiMk53Z5WW05fRpq6Vbw4r1LYw4M1b8fVIeAv
X-Gm-Gg: AZFdTZd3EWCH5zbDs+EYY4ZB811RptICaFFKndmQxIMFTU7WhqNTk0bW8yL++7IEr9D
	0uD5naxNkFBXQMYrpIZYA907QnSnj9ZJvnP/KCfY4Azar5An5bXmtgCz3F0SUpPqhPr1xreGMhX
	9feiiFK16974YkylJyiDzu/rvSqYwkyiqMErkdGmh12pPS67f/3ZwJ2hp2PptOpQEJgg2GSVHHT
	avC0/BlTHmF7WICaWwrjyr9UR16eCpWY1DNBMJu/W1w8RTM8xH3F+XMsjCho224hgAZkt19E5je
	GEIEYCalRU0SXb8rSH8EphwCHCSKrT5X+e3poiSRo/sgVhjj6zQP/jJMyQMXb+5G8AP7kVbEpoq
	fyvAVTh5vJ1Yd9oEPnKVy8h26j/mK0LTpmOYAvh9dvzvA7DH7xZ0nMLNYE91WZAK0mW0T7r/4zP
	tDXUgtgwK199u2BKR4W/opblD6aaYGUX54qo4K8o/fwtAFQ3seEyFKW8sTC6DLI6XY3jvnZ4vsN
	s9TMk10AL2IQCbzyztTnfEntNdN4A1RyfA339Or6KisUWUCM/5TXgstuo5XRGGdkUWGVOSRrMrq
	Ia6wbnzkbktqaYwLnDN6ralTBYMDwcdD32B8iwtDmgLeIvnMDufPIj/pTRm9wJq5TTc=
X-Received: by 2002:a05:6830:4127:b0:866:fc1:58ae with SMTP id
 46e09a7af769-866304aa5dfmr2407678a34.12.1797537472066;
        Thu, 17 Dec 2026 11:57:52 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865920d896esm9555012a34.1.2026.12.17.11.57.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:57:51 -0800 (PST)
Message-ID: <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
Date: Thu, 17 Dec 2026 13:57:49 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
To: Priyank Rathod <rathodpriyank@google.com>
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org>
 <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
 <20261217180611.1137866-1-rathodpriyank@google.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261217180611.1137866-1-rathodpriyank@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Message-ID-Hash: 2FBEFCNBUFMUSXJXICIMD5CIAKEKAVRM
X-Message-ID-Hash: 2FBEFCNBUFMUSXJXICIMD5CIAKEKAVRM
X-MailFrom: ryanbrue.dev@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/2FBEFCNBUFMUSXJXICIMD5CIAKEKAVRM/>
Archived-At: 
 <https://lore.freedesktop.org/b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-2.3 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Priyank, thanks for looking.

On 12/17/26 12:06 PM, Priyank Rathod wrote:
> Instead of scheduling data->work and downgrading the spurious-interrupt
> pci_info() globally, clearing PCI_EXP_RTSTA_PME synchronously in
> pcie_pme_runtime_resume() under data->lock (with spin_lock_irq) might
> be cleaner.
>
> pci_pm_default_resume() has already cleared the port's PMCSR.PME_Status
> and pci_pm_bridge_power_up_actions() has already resumed subordinate, so
> pcie_pme_handle_request() ends up walking an active bus for nothing and
> still shouldn't clear port->pme_poll when no IRQ fired. Clearing
> RTSTA_PME directly avoids the pcie_pme_suspend()/D3cold races, keeps
> pme_poll intact, and lets hardware raise any PME Pending event via a
> normal IRQ.
>
> Thanks,
> Priyank


That's a lot simpler, and after testing that approach it indeed works on 
my 16APH8 :) I will change v2 to use that approach.

I did have to clear it in a small bounded loop, because the pending PME 
doesn't raise an interrupt here. If Root Status is 00030009 on resume, 
clearing it once gives 00010009, the port's interrupt count doesn't 
change, and the port keeps waking up. Clearing it again fixes that.


One question though: pci_pm_bridge_power_up_actions() only runs when 
resuming from D3cold. From D3hot, could this lose a PME that the port 
reports on behalf of a conventional PCI device? If that matters, would 
you limit this to D3cold if it were you?

Best regards,

Ryan Brue

