Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9C0606A31A
	for <nouveau@archiver.kernel.org>; Mon, 21 Dec 2026 05:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZSrv55x
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2796410E862;
	Mon, 21 Dec 2026 05:39:28 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 19A384067D;
	Mon, 21 Dec 2026 05:39:23 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797831562;
 b=K8Q+jqNU5PSAqOAr5/W0mkoYgG86W7goFau2xnivfs9x5CVLF3J/UeK1461pkLX+FyUE/
 jOTo8sGDkAoUYPwuso2Y5jUVP5WxFHzaRo1KT9OKiuH2JpNUY3V68PaCo+L7Heym8LsGCYK
 /62rJwqn2JpCUUNR9Blxg6Y3ZKLXg6ZoSC5BeMpFfvKlmF+tj/ExA9aqjWjo+PY5Mcn5AGI
 5mHTkjPt8QkX1QUJTtDmhoz0nDVnx68v9kTsmIbCHpRIokRrlWBWIzkqpFPaEF+aSsgZ9V8
 6gGZIkbKhaPLVLzxJXkt/sI9/llBYWMSjNdvVmh1JHHbEhZT/ivDVoCQzdHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797831562; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
 b=0dYNhAqB4l/RFchhNUe5wKjtCN0ILTn7gkbp5tIRbbpAxMhMrJsJT+ZeN9xFS3bInSw71
 0WBUnIZK8SCnpJl5+PpzUsLxClFs6MLwG1HSBPh3ssOmK5eYuY+XklcCmDehMeP7Buv8brU
 vTCFzou2iaCXnd0jYYN9JoPHquOmMTeGcj9AaE5MaAyRRSwcY/FVJpwXTx6wyvzUkjKHAx1
 adix0jjChxPPOur0mdPto0KMm77dF7yoKBQ+OnLeh18htm+mtPweqmnxVBZeW9ywC0N7RiI
 3PY6B0NPZKzGHP4QvMB32eVIlJONNkZqspcdxPv776SbssIawlAZhU4a0Puw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 7105940348
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 05:39:20 +0000 (UTC)
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com
 [74.125.231.136])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5C4CD10E362
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 05:39:15 +0000 (UTC)
Received: by mail-oo2-f8.google.com with SMTP id
 006d021491bc7-730cf8b59ecso18719eaf.1
        for <nouveau@lists.freedesktop.org>;
 Sun, 20 Dec 2026 21:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797831554; x=1798436354;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
        b=yZSrv55xcaBEUuSy0BqKHmNFVTDkNaouuAU30qV/cSCwfR5kDcozq8RGKw9sJXXEE5
         N14RK9yEnoAA/6rCgkQWvGhIlG9tnldFVwuJ+77jU0VZ27iNKADtGCfTdKq6OlC5Zb88
         voJOTP+90z5C3HbDRozCRRFVdQRngyOU8WTJZO02i5nBU15b+8Voc7kzOFsya3TgrIr/
         ejApSzKllYVrP5m4X3GEoMujSe+q+C1ZYyjSOXbhQlofUWXJ2Rh3puM7jialFfFZHSBB
         f358/otS9Nz4zTgVhN7h98fKevWNbbXTFX425EnTKjOlvuPv3G1o6u946xiZwCWNuY6N
         +kYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797831554; x=1798436354;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
        b=fdOGKoDsWu/s1gT+GY+4pr8hRmEp4kkfcSrqVHcwYPBe0mEsGbCu3Z2eniF9Lsujo7
         XCBisAgGqO+mTfuXvK3+UaNvW+T+lD2coYYVDvuvU4vEu1UX367upywSV2npImGHc1hO
         oGXGwUcbJ11caNMVX81OerX2yBLe6Vy3aSCCj/qs32yysNimIMTlBQdzWa8CUi4h3py6
         +ATaeAusjzLZ3+//fzRGfhgVbEYS+e9numQtE2DHdpO4Fx8bogbaRU81KWXsfZ91lSNJ
         8DUeyTeFbDWiUnafJ75AKfE/DQStCW5HYt46KGVlt4gTpf+hU//Q+E4oloIbGfq7W5Vs
         lLzA==
X-Forwarded-Encrypted: i=1;
 AL+hErFEdrji6rVi7VB7tXLKlLDCMkd6ihvvAnoBRgSzJjqHWH2Cg2sHEo6Q1pkxLdVc5UkmlpyucmFM@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE0dQWPdPGigFRcWMThWJ3PAYYWP9W+sbfn6D7w4LUmcG8cTZmx
	GGFetB1tJ+G7yOy/OAzLqxJe/5ZNQ9tUDtl3DGZcBsKo8ZFDmPReoJ0A
X-Gm-Gg: AZFdTZeBOVDAMQSMfdkQrYhiLhJ17ET+RSgs0IXw0XmsUs5OMsutoeH7lVj0AgkyKYl
	+lyyCWrgjsz/W4gcjO8AJhLBeB5Xs6qkRLVt2lxhXBWT8ZX7U/fKXSDiKwbrRan7t6nc/7ulHTf
	NJpBoBipPD9k3l1QBm9xsYS+29LxSqaa9Z98UoyvkecAJDs28Y7e61My0sRBddsU7Mds+gvDxFm
	FBEJw9GIvjoAONU7PNBjSkQdzTM+HKGhSnkk5Z390bLjt1AIrHZ1HJ4kJ0KK4l07MvX2CZ68ntt
	iiNtgPCibAT9zYafzwShyT6h7LR8XEiAanMCOT1I3c0VWruJEHaqHAIFgP2oGh0P8Rub0P82o0z
	D54Y+Dwya2HobkjIvTdmwPx5utUWZJ2YwoAqks8zTnBKavlFntp5SrsjbyFQCmB+ktZbjEb+04S
	n/MF1YeAySbIgVG9uchu/2K3LbzyZz4BTgXGSOz+6Gj/RtcSwsG3K8ddXmMPvZcRW/LVIfEOwxB
	zZf2PNqgccpzY8TZxAkLS8u4NyiZyq1J2iajVQ7bcgDDaVxNfS39nFesW5bOkWnlNMH1S9s6EvI
	/X+acLO2QWgvFDfHn75IAW1KbzptVnn2uE4LB+QVM6JBumvqnBz8f4aijwJOo9ZXkbypdfC+JMs
	6SOg=
X-Received: by 2002:a05:6820:81ce:b0:715:21d1:b87 with SMTP id
 006d021491bc7-72eb458058dmr3480930eaf.0.1797831554445;
        Sun, 20 Dec 2026 21:39:14 -0800 (PST)
Received: from [192.168.0.118] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id
 006d021491bc7-732d3ee8ac4sm2263833eaf.8.2026.12.20.21.39.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 21:39:13 -0800 (PST)
Message-ID: <6e4fede9-c1a3-4159-83e7-9af130457e29@gmail.com>
Date: Sun, 20 Dec 2026 23:39:10 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
 Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Priyank Rathod <rathodpriyank@google.com>
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
 <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
 <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Message-ID-Hash: TCWQXTVNAW7EMLT5YMROQH4BMQDW7SEZ
X-Message-ID-Hash: TCWQXTVNAW7EMLT5YMROQH4BMQDW7SEZ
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
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/TCWQXTVNAW7EMLT5YMROQH4BMQDW7SEZ/>
Archived-At: 
 <https://lore.freedesktop.org/6e4fede9-c1a3-4159-83e7-9af130457e29@gmail.com/>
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

Hi Krishna,

On 12/20/26 9:29 PM, Krishna Chaitanya Chundru wrote:
> what is stopping us to clear root status with the help of quirk


Nothing -- that's what the quirk does. It clears Root Status from a 
DECLARE_PCI_FIXUP_RESUME for [1022:14ed]. pme_poll only came up because 
it was asked whether pme_poll would already clear it, and it doesn't. 
Since this only happens on this Root Port, I can send v3 as the quirk. 
Thanks for bearing with me :)

Best Regards,
Ryan Brue

