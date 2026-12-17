Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E077606A337
	for <nouveau@archiver.kernel.org>; Fri, 18 Dec 2026 16:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MqB8VN8B
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 534DC1138E7;
	Fri, 18 Dec 2026 16:53:11 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 516434065F;
	Fri, 18 Dec 2026 16:53:06 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797612786;
 b=RXpIZullo1NeIqZ+VKMA9Ejgrj/hKt8pTT7zKsEoilxh62BqD6TitiVCiRhoQ5GD5Fefl
 0G0ZxtrsYqQ7f/PreC4OaGzFNLES/sKy68FTtd2Np5p3U8x6ehkqNtb1tISYuGnoSxIMvmM
 oxcdfbdNsmJpqzwsyRi6D1ooegs7WEDg0k+eMw5PDoHEvcbsHkYTxz+M5q8r33ZUMEGqTKn
 Ttt0VnUKEPUsu71crWky1GoAQMt39Z+e4gMw7iN8hQY6m75oP9+GvfnbLJ2dTiHp1mTFryk
 8m0xUkDDMru+G0MDeeT+kdV9pGmbn1tnfnJ56LBGBIfX4qoz6zicBwVJZRBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797612786; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=iaPzFWnicNN+5sC4nkQDEW1unZsXqq4aoUaAlmZPzjY=;
 b=zPaswvgSnhtoQWq0rq76MVIEL2RBkD1/3TutWijgoem0m1zPk5JGZJfcoHwoqZH+UA317
 3rPn9J6ZcbryDWeloaqS7fHBut8N2F6L0u7qk+NQxE3/Ps6630VE0wLRHS+M48Ss0D8nBMk
 sOfHodaZzMPiV0664ARbSfMkeYcgqOj4swNxUSfAu1YICyqhMKRAjrOpJyTMSBgONfdvQUP
 OEoI9xL5to/bdEKOj51oSTTV/z6aaaIYNy3EjrdQXeXwoqAexLhtzmmCddbkU3U4uYVY7qv
 cUbwVUYPNRtlle76quLP7CYNSrMrOUL4vwlnK5RqLy+GRqcdd9SQobA1C7IA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 025B3403C3
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 21:37:15 +0000 (UTC)
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com
 [209.85.222.44])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D42B910E08D
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 21:37:09 +0000 (UTC)
Received: by mail-ua1-f44.google.com with SMTP id
 a1e0cc1a2514c-9828fee1b4bso322079241.3
        for <nouveau@lists.freedesktop.org>;
 Thu, 17 Dec 2026 13:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797543429; x=1798148229;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iaPzFWnicNN+5sC4nkQDEW1unZsXqq4aoUaAlmZPzjY=;
        b=MqB8VN8BOI4wrdVbZl/Ugo4VbDWA0l2Z1lkOmULCLtkJcpUOPuhqooUSgOPhCMtyb/
         ukKHp26sxS530LeqpSlMsJlY6mF149yxM0MmK158KoawNoCWTOR6sZHQgPSPIUwaB4UY
         PT34DmIV4oAuVROROBCNtSP4Cm/f3GAr5AX8k4QwxM+5Fzry6uzGnq0H/l0Hh/mWjdZ6
         ubjpkJRwEVixT70HnLZnS5fZX9z6+CF9+wn1ODIjnnkfDaF/tNKT/18tD9Vm8ubrtSSz
         ttxrXDHoOf+QQjZXm89LP+RtEgITcZHAk0QQcixsf0nQYgq5EHQKhsnXDR5k9iWc2s7M
         T0uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543429; x=1798148229;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iaPzFWnicNN+5sC4nkQDEW1unZsXqq4aoUaAlmZPzjY=;
        b=kzb4KqLGO0JnC6zD03gFPlXotAoXcS4QqqgfjQ2sPlG84oF/CHDnEaDWZy3LZ1CBUP
         H4F4GaeLVBPn+t5ykslk453ozDUg81EgpG12MK0UujTePIYdI+JZx3yZf5x7yK8lYXE5
         HNKFZEdSGbK+3GtvW+xUIStiXJujK18BSsgSHU2hgt0OSuhExG8lK/2UCv6tItQkMivJ
         8dBU+rSLClUOnJwDSe/n85/QKQNFDx2jyzS+cAiTNE02OZNK8H4TuiHIpbfuYdkVo8w7
         ILst3jTa6P1TWLAEXrTAqQwNIU4VyfIRsEMvkW5uQLTPlLKVHWpzTsyAI2j4UgzQS9X6
         vLhw==
X-Forwarded-Encrypted: i=1;
 AL+hErEj+Cw2tYZNYjpnQMtNiTPeAK4Q9cLEJRJVn/2oMSLi5+BryyKLO0RqOMpMr6lGFJEXysPxi60/@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHGa44tpMRARlSwHNgKN9oojAaW45TcJsmCYcQNxBmfkxiWIWUK
	clnvXGtBNSCKBXFmaw8TxCaX7U4JDUyJUTAtOPk6YtxAscZPJPrvCnsj8M6yVJeV2POy2A==
X-Gm-Gg: AZFdTZeZVDPWT7YgoJ8IgqsH/DncThpEavI9iOWB372hIb+lX9T1Mk+HyXsbUV0cp6V
	udyVAw16A8zg+FP/kfp2HTr9+uyyRwgZn8+y8fj/6fyO4Wd0kLmFePjZwa/ff3wE4j1az5R9lXe
	q3snA65vE4h/VOu2q1j51YHsR3VF0McW+xZhh/JxV1iFh7ojWS5aERiYpNoBENufRFk4SsMDmdl
	4kRuz61B4HeNNiXO2C7SrvBSrjYhPevZVpTEPf/eG4OWZIMGWQgqzjfaw7s0qAib37O7oMVrJpk
	6BOD9EU6XD1nldDbv488mDxZ7Jh2CjwfwPtC7CFOuqs9Y/QrhxxNw2bTwQcVNuGuwGqlJmLwjGZ
	MFw9pUh5LDYjvoQg1AcPlfYBWeHKxMe3TV+IAwdC5EfTJgH7D6b+3gszTjpKI2Km2rpS2+9I6tX
	lRyKjj9zsqwrrlptbPEJvfapuGzUeVJSyWFU656HSgkBbgSC16oINjLYuoyLQ00/Pd4LuHNPQ4O
	8ix0N/159o9ye+DgjE1dQtsz8ReCQxhvz/gAzP4PSOt10N9B5Rs0pQP11O/Pep6MosGuKEHq7l3
	tONryIELppnDR4E8TEbbkT1Q8zvxOqzdCu1vTt6+SALffLwPCUzHMv67q9qFlq/skGS+5unJ2dx
	GAemMDnJZ11V2jygn8xG23A==
X-Received: by 2002:a05:6102:149e:b0:7d2:d45e:5c9d with SMTP id
 ada2fe7eead31-7dd7cf58741mr70654137.13.1797543428695;
        Thu, 17 Dec 2026 13:37:08 -0800 (PST)
Received: from ?IPV6:2607:fb90:7605:cbc2:8297:551:6287:3547?
 ([2607:fb90:7605:cbc2:8297:551:6287:3547])
        by smtp.gmail.com with ESMTPSA id
 ada2fe7eead31-7dd76c44ee5sm513459137.2.2026.12.17.13.37.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 13:37:08 -0800 (PST)
Message-ID: <6880214c-02bf-432d-8a34-4495d08f2152@gmail.com>
Date: Thu, 17 Dec 2026 17:37:07 -0400
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [RFC PATCH 0/2] drm/nouveau/gr: Try R580 firmware on GV100
To: Timur Tabi <ttabi@nvidia.com>,
 "lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>,
 "dakr@kernel.org" <dakr@kernel.org>
References: <179726111635.85809.18138761194638772466@gmail.com>
 <7dabdca9f391926580a63ca7051897acafb255e8.camel@nvidia.com>
 <70cb2066-524e-404f-a08c-39e273b2a72e@gmail.com>
 <1a9e856de4e4334881e427d633b5b33d0d8528af.camel@nvidia.com>
Content-Language: en-US
From: jed <jedacev07@gmail.com>
In-Reply-To: <1a9e856de4e4334881e427d633b5b33d0d8528af.camel@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MailFrom: jedacev07@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: 6PBYK4JBOFHDV24AR65WII33LXCVGD4K
X-Message-ID-Hash: 6PBYK4JBOFHDV24AR65WII33LXCVGD4K
X-Mailman-Approved-At: Fri, 18 Dec 2026 16:53:04 +0000
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "nouveau@lists.freedesktop.org" <nouveau@lists.freedesktop.org>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/6PBYK4JBOFHDV24AR65WII33LXCVGD4K/>
Archived-At: 
 <https://lore.freedesktop.org/6880214c-02bf-432d-8a34-4495d08f2152@gmail.com/>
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

Thanks! I'll follow up after the New Year. Enjoy your vacation!

On 12/17/26 2:36 PM, Timur Tabi wrote:
> On Thu, 2026-12-17 at 14:18 -0400, jed wrote:
>> Hi Timur,
>>
>> Thanks for getting back to me. Just to clarify, I'm targeting the
>> standalone FECS and GPCCS firmware on GV100 here. Nouveau doesn't use
>> GSP-RM on Volta, which is why I went with R580, the last driver branch
>> supporting it.
> Ah, in that case, very little of what I said applies!
>
>> The twelve files would add about 83 KiB uncompressed. The images
>> currently in linux-firmware date back to August 2017, while the ones I
>> found in 580.196.11 date to January 2025.
>>
>> Would NVIDIA be willing to publish those images? I had a look at
>> extract-firmware-nouveau.py, but it appears to target GSP-RM. Is there a
>> separate tool for extracting firmware for pre-Turing GPUs?
> Ah, that's a big question to ask right before I go on vacation.
>
> There's no such tool to my knowledge.  For pre-GSP firmware, someone else in the company handled
> that in the past, and I believe the process was mostly manual and required legal approval in
> advance.
>
> You might be able to hack up the script to extract the images you do want, if you can find them
> in the openrm source code.  I'm currently not in a position to look that up.
>
> Remind me after the New Year, and I will help you out.
