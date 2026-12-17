Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3001E606A32D
	for <nouveau@archiver.kernel.org>; Fri, 18 Dec 2026 16:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sA2UgsJY
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 17FEA1138E6;
	Fri, 18 Dec 2026 16:52:54 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id F35154065F;
	Fri, 18 Dec 2026 16:52:48 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797612768;
 b=o7wlDqZtDSfSGgYTgxx20OGXMNISPngShROuICUXlRy/U0GsgZkUP+5UBmysyOjHDmNHy
 Fqsl/cMq73uxUtXNSKN2Wk6pVPiqXYY32DlKUKRCuZiETbbmV/Yb/hfXR6sKOA5GNwsTdeu
 q34+lqOZgn3LPf2KWHUDhNO6rtyFMwc+X0nQdZ5DkkwZRD8S2uoLzZpfOkb7QKtBO4jvJOx
 KRtn+Pjq+ynFCOnfJhCGEPxWN65SIXwaXGiPhhB9rvvPzzTj0QBrNw0KgvnuiE6RfI/IJPK
 7/ehS25HBx+8gaNhguSSCqxFzN8CR3GHwsYWdUsOTsl4rb56px4u9yeRLLpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797612768; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=aH2Lbc57884xlIuYcf2y8ZmbIgPTiD9BGLoAH2GKxWs=;
 b=wzPXdOmH4bRenqUGoyCdFudpv4VuIxinN+OJHBPaUC7pZZw3lr4Q+iTpbrHoVOw5eGGJv
 ciCl55/BHhu9T71mx9GzbJ0hfdM6Z/M0wpAEYIicCBNCgqXIq/riEHvW2wNBA4r51XICHP4
 ASoSFGqi9MT4MgU68ezgtb7omy6PS6hlkIP+OpeDLL2O5p5ZLNFpDrzpMUJOdPPr5I7vhWQ
 15sv+ZnKqG6MPpZLJtYeW+EMiFLyuIth7g642mZXeQ8eXRLY1YyqutqzErdavUZfMtripuV
 B7lEOC13jta6pNoEb7e+q54hHloqoUS30IWBaeSKRnIev3YFH1F0ir84ZAAg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id ECC69403C3
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 18:18:50 +0000 (UTC)
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com
 [209.85.221.169])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D68C210EC2D
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 18:18:45 +0000 (UTC)
Received: by mail-vk1-f169.google.com with SMTP id
 71dfb90a1353d-5f0230648f1so371106e0c.2
        for <nouveau@lists.freedesktop.org>;
 Thu, 17 Dec 2026 10:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531525; x=1798136325;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aH2Lbc57884xlIuYcf2y8ZmbIgPTiD9BGLoAH2GKxWs=;
        b=sA2UgsJYvlmVafha6i5DBJa6gIB1XJhKvPhzCxY6S5xfV8Wd0u/dG3kTmOdnwd2Qyw
         w/XAgqEdRjWe8XhhwTuDxhqg/Vu9Vmvsg+tgbQ2W0wjMN9iIWcauSqFupZ0p0karkzIC
         CX+CldbGEqy4UFW7kQ4cWBge3QmUDL2rCANnjs4acr111Uj+vOIc5pkUlk65mgWMTvLn
         3IbP+FW5UHUQn7qqKWI05tIb7/gnoVsZB6vAgCd7IwUdIi2TMk5vbU4I8oKDNHdXZE5O
         0FdD0YIMVL7wk9B0Iq270HByeGfKHKDrGJQElX4akX9fEqWXdBuQShAZx5cXmtlwBXvu
         ZqXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531525; x=1798136325;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aH2Lbc57884xlIuYcf2y8ZmbIgPTiD9BGLoAH2GKxWs=;
        b=CJQrQR9LnZitAhv4/sdyWxGGNAWAntereRmFPtnqiRZAGMkHh87r4BOrCKnJzyIS+E
         r0u6+6+0OswLCDVo6V/pwUFVad2WlxaW4JYerxnLkIHFKJ7sZOB0eb/rTpsTjkokgYh3
         Lq7Rwqb4agQZWxfi+oM7D4oFytqLovMu/fCmzc8iwAdYE5qNXMdjzghdTbVTkDY64ue+
         8QhT9RON5a/oPvCGkro10T6xfAF/weWSV/njb6gdELn5BLbeyObLOjwuyIm0yZmq6bEg
         fsx/x+T44FM+gAtCeMkbSwSkOwnO2giiZmxztXjLGItAimNBNqnjGkx81pmYp2duDiUF
         dVEA==
X-Forwarded-Encrypted: i=1;
 AL+hErHz4gfTn4FXEhWCIrTmlzK0/mX3Yw6dBza9ogf7Oq0tDXdExYlQFRfTpGZvNftj3Lge3+wxzwY7@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF9IpQYiaqJBX7XlaL23S/Gi+W/Bo/nfP+PbEj61YwTnhq/eCXO
	g8C8YinJ+78R13DI1Ut6qrT3X9AFoPgNaGR6UEhf8V8MdID2LSbpCnb7
X-Gm-Gg: AZFdTZe0VIhGC7UJTaXARpEIOZ/Bbr3rRKQgOxCNPMKV0QKfkmlIgjM5lYfmsnLbxbJ
	gppiNOyYESrfc32kfdGeT3oTtDY9yXINAaB03yMhq5S2RZtS+Yg0eIQKnn+6SupOd+jeEqSYqhZ
	K4WGaB1hMEM/O8k5spePdbyIQ4zFGVgAbvyAeviUk+Rk/+h5v+EDo7OTep6DK8/0yyCMWO0NXBr
	7yagZk/R4KmND2a2Q3Y0VuVOQbd/+BfmPesOkzi2kNSdZHyFg728mBY0OoCUuQs4mYdM7Y3PChK
	Ra+cFWqlD0vCVgm8R7NFMaV+Je9y1yNnZ+x2j04WFnH1AtcG6L8WndSqWkGZURqfXEzAvmfykhV
	cWwgyY6F/uJc6geRBTkclP8nEbKYvp+Lwzwyow3nxk8bDnvhwx0bqYWwr+run+fCiy1PGTn+v40
	+FtsZpM+oACMM73zK26UwIChdvw2ilhZXvElfKQfzZlrFLtGhlBmxnJYDoIxhKCxOMCwjnPKeOg
	7y4Io3qRdC0eyE48KWJrX5FSJlB7rvsipnWCFNl5LVcJQMQzp2hiLW0yEQJPuLJA8Ns5NHlhI5X
	xkKBwiviAPXuhmgLq190triysPOO9uXsFoh56LdKYy6DK9N+sK34r8KWc7r6d1KiMDPHbtTTwAd
	VY0vWD2izt+6RYPLxZdlbm6Bw1aBrNEyG6ZLb0dfThWU=
X-Received: by 2002:a05:6122:e213:b0:5e9:731b:84f3 with SMTP id
 71dfb90a1353d-5f1bfb81623mr1484625e0c.12.1797531524572;
        Thu, 17 Dec 2026 10:18:44 -0800 (PST)
Received: from ?IPV6:2607:fb90:7605:cbc2:8297:551:6287:3547?
 ([2607:fb90:7605:cbc2:8297:551:6287:3547])
        by smtp.gmail.com with ESMTPSA id
 71dfb90a1353d-5f1a1b1ae66sm2640681e0c.13.2026.12.17.10.18.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:18:44 -0800 (PST)
Message-ID: <70cb2066-524e-404f-a08c-39e273b2a72e@gmail.com>
Date: Thu, 17 Dec 2026 14:18:40 -0400
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [RFC PATCH 0/2] drm/nouveau/gr: Try R580 firmware on GV100
To: Timur Tabi <ttabi@nvidia.com>,
 "lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>,
 "dakr@kernel.org" <dakr@kernel.org>
References: <179726111635.85809.18138761194638772466@gmail.com>
 <7dabdca9f391926580a63ca7051897acafb255e8.camel@nvidia.com>
Content-Language: en-US
From: jed <jedacev07@gmail.com>
In-Reply-To: <7dabdca9f391926580a63ca7051897acafb255e8.camel@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MailFrom: jedacev07@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: MV73F2FYSWTJTRAZYFXHTQYZZXFYM6ZD
X-Message-ID-Hash: MV73F2FYSWTJTRAZYFXHTQYZZXFYM6ZD
X-Mailman-Approved-At: Fri, 18 Dec 2026 16:52:46 +0000
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "nouveau@lists.freedesktop.org" <nouveau@lists.freedesktop.org>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/MV73F2FYSWTJTRAZYFXHTQYZZXFYM6ZD/>
Archived-At: 
 <https://lore.freedesktop.org/70cb2066-524e-404f-a08c-39e273b2a72e@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Timur,

Thanks for getting back to me. Just to clarify, I'm targeting the 
standalone FECS and GPCCS firmware on GV100 here. Nouveau doesn't use 
GSP-RM on Volta, which is why I went with R580, the last driver branch 
supporting it.

The twelve files would add about 83 KiB uncompressed. The images 
currently in linux-firmware date back to August 2017, while the ones I 
found in 580.196.11 date to January 2025.

Would NVIDIA be willing to publish those images? I had a look at 
extract-firmware-nouveau.py, but it appears to target GSP-RM. Is there a 
separate tool for extracting firmware for pre-Turing GPUs?

Thanks, jedace07

On 12/17/26 1:49 PM, Timur Tabi wrote:
> On Mon, 2026-12-14 at 11:11 -0400, jedace07 wrote:
>> Hi Lyude and Danilo,
>>
>> Would you be open to shipping the GV100 graphics firmware from NVIDIA
>> 580.196.11 alongside the current files? Is there a preferred naming
>> scheme for a second set, and can NVIDIA publish it in linux-firmware?
> So I'm the person responsible for submitting firmware images to linux-firmware, although
> technically I've made all the tools available for anyone to do that.  It would be up to the
> linux-firmware maintainers if they want to accept images from someone outside Nvidia.
>
> These images are about 90MB combined, so we are very hesitant to upload newer images unless
> there is a really compelling reason.  The way Linux currently handles firmware would mean that
> these images would also need to be on the initrd, which is already gotten too big.
>
> Keep in mind that updating Nouveau to use something newer than r570.144 is a lot more work than
> you think.  Yes, you can use AI to automate most of it, but there are all sorts of hidden
> gotchas in the GSP-RM firmware itself that need to be rooted out via extensive testing.
>
> Having said that, I would recommend that you jump to r610 if possible.  This is the last version
> of GSP-RM that doesn't use the new GMCAPI.
>
> Dave Airlie has told me that he has a hacked-up version of Nouveau that supports r610.  I
> haven't tried it, but if the community wants to move Nouveau to a newer version than r570, my
> opinion is that it really should be r610, not r580.
