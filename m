Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CD9606A32E
	for <nouveau@archiver.kernel.org>; Fri, 18 Dec 2026 17:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTsRmJIT
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E86CA1138C0;
	Fri, 18 Dec 2026 17:38:08 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id CBBFD4065F;
	Fri, 18 Dec 2026 17:38:03 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797615483;
 b=zqFtLmQVoEp1DtSYVV+tk5GSTzoXpIRbPrfaNj9T2Cmm9Fjo+NLK8WF68aF/lFiRBxmmv
 mVP88+rGFXvw1giyjI6dQVPreJKSyw+su8ZDtxnYqJdGEM67vzIwSmneSCZiomxYCLeD0Bp
 3jQiLOm9f2eQ+hEyD4+sYTkNtWagUcWaw+5F7x7MnfQOIaHbR9C99aIJccAvpG4tzKXxKqk
 x4zCTy04mQqJSjgAtEa8BDTwhfX+sri1QRoi8kbZF28D3seGf4fMpBTL2uuTHj3g5SIKkFD
 3ONKQHMS6DJgXMkiTsG+4TTqo99ixk2nFjAvoihQpjp729CPmpTjFvBbQZcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797615483; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=Wxij8UoasxR1pPWG2IQ+aayDBsJ0tjizETEHYYHi6XM=;
 b=jTKi1g0K7PkrBvLclHW0oBQzDJnDNgdESDwfZyaoH5/CEMlkPLlQl2yi5Q3LunUDXltay
 riXbkATbUFKdrLs00686EYZCMW3jmsPUb2O+/vevycI/odCzUvFWPN9F66c3CYZ+WExv7s1
 gOBJnzlrwdyiiUL4laPvYu2a/a8Xb4JxGOXZUHWd1IuuSaj7+IDT0ZPMjMR9Tqnc39fNzAp
 ulpDAQrQlbHmuK9Dx93mbNLaloJhddxSKw4rlVrFFrf9qr3mtwqiiCnx3rjXO8L0lCX4VXP
 hoh00R2K/Bm0ZXpXNomulxvJfSRQ+c4tuedPQJ1yH6i8b55PuoQ6bKWzY0mw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id D4CEF40348
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 17:38:00 +0000 (UTC)
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com
 [74.125.231.138])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B32B410E67C
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 17:37:55 +0000 (UTC)
Received: by mail-oo2-f10.google.com with SMTP id
 006d021491bc7-6f9b24c99b6so696923eaf.1
        for <nouveau@lists.freedesktop.org>;
 Fri, 18 Dec 2026 09:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615475; x=1798220275;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wxij8UoasxR1pPWG2IQ+aayDBsJ0tjizETEHYYHi6XM=;
        b=fTsRmJITrQU9jzdA9rGR5dHKrHlpHNE6TiXWg6sObyVvv5G/ULrFL4wAC+eXLeVUQS
         J7R1iKZlAlh848OCh1uBHAXDM/tMdkPzh4D68tixSI4aLK0iNNGsDmc24DwhahVkQKrq
         kPqZ83fGfI4/5Bj0B14hunfbr+DQLxUgrTe3cdZ02HVTBeGGEE8rSUFHkUJxe1cWRp4L
         DFoVHJv6icTIO7HtdH1WlHaxtblcW0jKJVFtnJGQ//EeJsCYpmcPLj04krSPxKpoo/Fd
         ZSl1WPLw8oZdkqCJHYOeVFffNBp/66cFQI4C9JbCp8DWyVNekJHps3yUmO9nNsfbqEiI
         481w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615475; x=1798220275;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wxij8UoasxR1pPWG2IQ+aayDBsJ0tjizETEHYYHi6XM=;
        b=Hx0xg7yD8/H7f56+9cdbqufdXwlL8Dh3P/86b4HMmqcbB3sPNeno2ryp53ulOsp9v/
         kB29QSNWuL2FLAhMKCOjKkyA5SOLv3AqCD1mWjgTNed/ycUWl12TyV43BK0/OLZ5gpbe
         CUW+gttVsQZl3Wm9QpIOoOvBs8rKAvJAqYLRV24KjJLXAXbRluyb7OzsP10ODfpq6eNL
         +wkqFLlljzf8F6GDHEli62Al/wM+8VqNTEwqKJrSqyhh8e8AbCbKwt4+9owmGwa9VCpm
         aMgOfXSH0NYUAdGvCL5XuziHJxGd31Lxg9Zqdb7Xoa9nL+rO1/vHTKc0OpBPv6f1YxRH
         FKJQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHz7R+yoC0hSYdtyRTjiMWbOHKIMU8vP5xP6u0D/1DMHlj7a3FC72+mBPMzC6lRZj21WemjlvKD@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF/u98fU3tL7jAvehz6eDf8DdXD7BgQNd12J4LYfh2j3VZxCtYF
	CgT4aNBCS9r07xE6UpTySWn+mnp+Im5h3DkZgyKlIpHgy81JSzLpfuXR
X-Gm-Gg: AZFdTZdZYk8t5JtmWcLyfc3ENpMs+ZNmi2lxmuoTO5hKTTq6snxRqGqQsiKjknlUb3S
	4cipudE23pigA2T6vLg4jFMO2+ihqSbfEBU0i2EtlbpyzqaZc1zb8Olzoo7iYIipm/aQiB59Ytq
	Bj5RYx58a15It/ZL9pvEfA7oKYJrZW2P27HXvOy7FTnqStSpqmUtLgSLwZsjeBAKRpzNROGWGP4
	bH+7CDRmYvTNvLgcSeB4GeIH0hoRp0KQ5ZsikHmGxJaKCTN1/eaUmBnSQrqkOP9ui/nAPD/5+u2
	yMHj/RBAikcVr6FzXULqN6WJKcrqbfmOpQVDI1jUL1X1EPLSZ3uLqLki3GfSSWzE9r5yl5bdtGl
	TeKEdWeCb7Aa9HGA5VaQGFL4q9lgH+Vs1EBvlZOZ63nKqr1+Dhcx180jg9Zo9UuJVrC/XUf8gi+
	wrnUibQrrXrAbRMZmk5N1Z9WSU43YJ+JJvpPMp6H+6m6pmYmvq0zPYR+wH2Dy5Gf6JVNgzH4eLB
	NzBL0USKo0V+bbhjh1lgKQmPoTNlMPGCzMT4AtNDrKTXH9tHMJ4xhF8JZWfUrcITQZlvEfwM+B4
	drZMVYYYfThZw2zwoa7u5VwgjHJr7VXYxohVshyXEkLxbxZWaRr+sZvqM5mBspmVdnY=
X-Received: by 2002:a05:6820:150a:b0:700:52ae:7e4a with SMTP id
 006d021491bc7-725da69df0amr4084215eaf.71.1797615474709;
        Fri, 18 Dec 2026 09:37:54 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa147cfdsm11226863eaf.2.2026.12.18.09.37.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:37:54 -0800 (PST)
Message-ID: <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
Date: Fri, 18 Dec 2026 11:37:52 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Priyank Rathod <rathodpriyank@google.com>,
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Message-ID-Hash: XS66CEUORPI4EJMFQ6HT3BVIGEUZ2F67
X-Message-ID-Hash: XS66CEUORPI4EJMFQ6HT3BVIGEUZ2F67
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
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/XS66CEUORPI4EJMFQ6HT3BVIGEUZ2F67/>
Archived-At: 
 <https://lore.freedesktop.org/c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com/>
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

Hi Krishna and Priyank,

Thank you both for the reviews. Since you're suggesting different 
directions, I'm not sure which one to take. I'd like to hear the 
maintainers' preference before sending a v3.

I tried Krishna's suggestion, and added a DECLARE_PCI_FIXUP_RESUME quirk 
for the AMD Phoenix GPP Bridge [1022:14ed]. It clears PMEs that have the 
port's Requester ID, and waits while PME Pending is set (bounded), and 
leaves any other PME to the PME driver. On my 16APH8 this does fix the 
problem, the dGPU stays in D3cold, including across s2idle. When the 
fixup runs, Root Status already reads 00030009 (the stale PME plus 
another one pending), and it clears both.

Priyank's concerns about the quirk are fair. It would apply to every 
system with that Root Port, and it doesn't synchronize with data->lock. 
The port only uses its own Requester ID for its own PMEs, and it's 
resuming anyway. So on other systems, clearing one costs at most that 
wakeup's accounting. The race would have to have a real PME queued 
behind a stale one at the moment of resume, and that PME would only be 
delayed until the device sends it again.

The alternative is to fix it in the PME driver under data->lock and give 
anything other than the stale PME to the work item, as Priyank 
suggested. That's close to what v1 did, and covering the suspend 
interactions there (a runtime PM reference, flushing on system suspend) 
made it noticeably more complex.

The alternative is to fix it in the PME driver under data->lock

I'd like Bjorn and Rafael's input if possible. Would you prefer the 
quirk or a fix in the PME driver?

On the pme_poll: as Priyank said, it polls the PMCSR of the devices 
below the port, so it wouldn't clear Root Status.

Thanks for the probe() note Priyank, I'll fix it if the fix ends up in 
the PME driver.

Best Regards,
Ryan Brue
