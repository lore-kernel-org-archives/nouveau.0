Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B7D606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 23:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sESvlgZM
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4C3071134BF;
	Thu, 17 Dec 2026 23:21:52 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 305434065F;
	Thu, 17 Dec 2026 23:21:47 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797549706;
 b=XA0fLSReF+t0k8A2QY52wEjylgFERsKh2Lo4lqVSdyDox4IS1Opo0UlXXN7c54Bq0MEM6
 h4nKfasf4aGNSEkICxE0RICrRZdI1/KRrYDVcSellYUNHxELJm1osnIHczNofiwiQKG9iNV
 XC8esccNi08+CSoEhFd9lvOLbjZoM6WDhYHbVEN2FiCWJYAGMCzOnGbxlB5fH3aUp92fg4F
 WV90JnNPyMtMkUnbPUPQ3T3oBXEqt1AGtS1qkEsRQqyhj9175/aO9gorVSpH4FW98g9JD4Q
 QOVSYp/ZSa/XuMC91sm/a3tLyaYUh+L0+Z4thhhzK9svQDZ/ZYCBUY6gHwfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797549706; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=H9RHuiaI7mP7iM2mOyseCVPoqQCbYgj3832BFVjesik=;
 b=Tl+CO0nuj6T28eD0jqQH0/YdFAb4iBwLeN9gJZ6K76iv7DD2HT1vAMYAqE8k/DEm9DLAy
 IUaH2dwgumNb9GLuvrpoTglAOOOYvgdjwdxYiNdmiVbkmYe2BcI5i5/zB+/oYMW+QgiHHCz
 yzRoJMnmG2mI6pf84ikip3Nqd6s0JyyFZYEBbqANEQ60xKMz6kfpw8AEURxjU3yxPiItPSU
 3KgEZC6jnNvUe6lhR9CyoAtTSKA9Hj5YSH3PIfKcFjHcEuXM2HAV92h/qbQdJ3722uGJlYI
 ++5qX06iYVQMThrh4NEL8L3GXpL0QMtn5vz7YFRW5B53UubutFwXAgBogB5A==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 701E2403C3
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 23:21:44 +0000 (UTC)
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com
 [74.125.231.139])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5AFB410F103
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 23:21:39 +0000 (UTC)
Received: by mail-oo2-f11.google.com with SMTP id
 006d021491bc7-71b9fb2b4beso458852eaf.1
        for <nouveau@lists.freedesktop.org>;
 Thu, 17 Dec 2026 15:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797549698; x=1798154498;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H9RHuiaI7mP7iM2mOyseCVPoqQCbYgj3832BFVjesik=;
        b=sESvlgZM5Nj4/WNs8d3KzbgXia7XF1oGAeefl5FF0jToMaV1COIAxk4MIliRMMjw59
         BKDZNs1LkWHZV8iQwWIZtvmKro94ZhbP+p+6mosIjeWYo9jmafehVT6G0/GaTW7TIp6u
         SVUrm4r4GfABYx+Cgmha6em8W3uqvEf31fRixpMuiRZJVsuBgtFwzFmq6DI0Ep8iaT6/
         Nh+yIQXqdoml2qRP3ozPiRRtifql9ViYweGgm9jauO6IARrZWy3igEsAJEOdFz5yV4VF
         NEC8LP9MxcUjcIolMnQxROvbtWYYQl6FqqAyp4pNGEGyBaW8CRj7twH31f65kbK1ncw6
         CySg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549698; x=1798154498;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H9RHuiaI7mP7iM2mOyseCVPoqQCbYgj3832BFVjesik=;
        b=eZ+TLdwMY++oPJRbwxHUWONTOIPR1TTc1tp3L1GTzfgxu67hn8y/mcxErLmD8oKD+M
         In23M1otJ4L9Fk34VyoK59sL4SW8/ATgwvRyw+Ahg17ndJViNCYrEJ2QYh3KNOXY0OBs
         goB32MFe9qpv6PcVaj23V6iIakMZKejmOh9nQKAPzx3V5tx3lV2T5P673vVYRYTMkjCI
         s2Bi5QsmmeC+mQL8zolutqBuIvB2CaJ6jqYpHlKq5/spQwUaZT9BcrGZPCVxhZ2l9UXc
         P2/WJBSMubz9GU2W8fbGgdHviCJYp9ajx1uVekBpOEBjEo/EeQt4MONzlRvrpzvOETUJ
         yd+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEEHo9MGeialrXVQhCwa4ZTdAhRYjuAKq6BEyOEb/10TUSPHnsTgpqLnOD/ma+8l0qtKwXOkDnB@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFrYWZ9lnSY+iA1cc1W2vtIGpDIg8nrStxAKSBOhkJwQWaWtFn7
	c2fDFtMRcKEG1nvXz5MTWALLJlFQjtqLXyN5TUCaxp+Gouyl6OfvdlPb
X-Gm-Gg: AZFdTZeOqMTZje52DZmQXl1UvH0pseMMNfUnAILxHHewbUcUDVVb0S/Ul9aJroHdzQ5
	GfdFoxhLY/7kyMzczOVRYQ8rO6YuG0umKJSWQIEPLd0uKKVarbhmGC3KXuIvUNGx2FNdOPIAL37
	8mmY30gIxSQ9yEpwYXzOUuYHv9/WHAvB41LF0xFo4ZdYLzeK/uDUwMl/8xShsJuKNasH71nAkZP
	yJA/PD1Dod9xxC5LvM0tqI/MJCAnOAXfQCS2LP2Ik/EauOizHbL6KNjNJpdvfDu7W7bYCyVpSz6
	ar8Wt6jMUqiWIRYf+4DIZw4tmIntFKZttnN3Ex25TYhCEvCOprG4sl7PdMUxqbpBpfBXBbAAb+2
	TaXvhjQnaDMnv0oM0vFBFVfLmqyhXpCOFl8SQz9vE5TK9XTGCuLIp8uM6xq68wlIRrMcRvPsZCB
	GcaY6NrYZI/QYu7XnogNyxOS3UTWrHu+SpyfodY0MzZqIlyIGxKts5fFuzY3WhsjDsQwXspgIn+
	N5h5yNIpMlG7H6x/d5FGIPm3JZf+APtd2EvZ6jQDnTSTLMRQ1Kroc4FqxQ1QhEpe+cuObz+DFLl
	/cv0+NoiKqcKCVheS2yxzsWECGPLiktfwGvvoRZRVs1KlgXpFDJB6Yvj3k6hgpP5QVE=
X-Received: by 2002:a05:6820:5284:b0:720:ab02:c5c2 with SMTP id
 006d021491bc7-725dde2b1d8mr2144745eaf.31.1797549698457;
        Thu, 17 Dec 2026 15:21:38 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8659617e1b6sm10035223a34.13.2026.12.17.15.21.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 15:21:37 -0800 (PST)
Message-ID: <a207123a-197e-4dd3-af21-2097080c6f11@gmail.com>
Date: Thu, 17 Dec 2026 17:21:33 -0600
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
 <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
 <20261217214551.2086490-1-rathodpriyank@google.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261217214551.2086490-1-rathodpriyank@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 4AYHZDFQ3XTCG5IDODW56UGGOVCK7MJJ
X-Message-ID-Hash: 4AYHZDFQ3XTCG5IDODW56UGGOVCK7MJJ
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/4AYHZDFQ3XTCG5IDODW56UGGOVCK7MJJ/>
Archived-At: 
 <https://lore.freedesktop.org/a207123a-197e-4dd3-af21-2097080c6f11@gmail.com/>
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

On 12/17/26 3:45 PM, Priyank Rathod wrote:
> Hey Ryan,
>
> On Thu, 17 Dec 2026 13:57:49 -0600, Ryan Brue wrote:
>> I did have to clear it in a small bounded loop, because the pending PME
>> doesn't raise an interrupt here. If Root Status is 00030009 on resume,
>> clearing it once gives 00010009, the port's interrupt count doesn't
>> change, and the port keeps waking up. Clearing it again fixes that.
>>
>> One question though: pci_pm_bridge_power_up_actions() only runs when
>> resuming from D3cold. From D3hot, could this lose a PME that the port
>> reports on behalf of a conventional PCI device? If that matters, would
>> you limit this to D3cold if it were you?
> On 0x00030009: bit 17 is PME Pending (PCIe r7.0 7.5.3.14), so clearing
> PME Status once lets hardware promote the queued PME into bit 16
> immediately. Doing a small bounded loop under data->lock makes sense —
> just re-check PCI_POSSIBLE_ERROR(rtsta) and
> FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) == pci_dev_id(port) on each
> pass so a queued downstream PME isn't swallowed.
>
> For D3hot vs D3cold: pci_pm_default_resume_early() already sets
> port->current_state to PCI_D0 before pm->runtime_resume runs, so
> pcie_pme_runtime_resume() can't see prev_state directly anyway. If you
> want to preserve conventional PCI PMEs from D3hot too, you could call
> pcie_pme_walk_bus(port->subordinate) under down_read(&pci_bus_sem) right
> after dropping data->lock (guarded by `if (port->subordinate)` since
> RCECs also bind pcie_pme). It only touches non-PCIe children with
> PMCSR.PME_Status set, doesn't clear port->pme_poll, and avoids any
> async workqueue races.
>
> Thanks,
> Priyank


Thanks, that makes sense. v2 clears it in a bounded loop and then walks 
the bus as you suggested, only when a PME was cleared. Resuming from 
D3cold already takes pci_bus_sem in pci_bridge_wait_for_secondary_bus() 
and pci_resume_bus() so this doesn't add a new kind of nesting. I'll 
send it shortly, now that I've tested it fully.

Best regards,
Ryan Brue

