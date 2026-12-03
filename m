Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92CE7606A322
	for <nouveau@archiver.kernel.org>; Thu,  3 Dec 2026 12:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G1+9j2RY
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 7A8AC112881;
	Thu,  3 Dec 2026 12:39:12 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 5E0FC404A4;
	Thu, 03 Dec 2026 12:39:07 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796301547;
 b=aDl8FLoHeX6GKpbLqrUp6hfwq+AWR8fmx9HmxNOyLvHmws/SHiVUg03ITF64VzYjWTPAY
 eBu1z4SEMqYZbiAAvfEzA96I8auOZ1jPTciYZFgKsEBY/hHvNFjUXucW2qd7bYEQzRYpwF0
 zKCoDDgonoL7rRFnF0FJSkv7NvHnHonxAP6OgkXhkQ9Q9Xvx5nVpLVV06DqYMCIEn74uINd
 25HXfqSycuag6HYPgLSUxEgtl450bvfiAl5kEWZwHKIp0GdlSkUMRh1WY02b3Tv42936VYC
 z7fRB2/op1uxhXTeDPNRqGEd+xOaw/ZDdeGGuWJYuf6gN9StfGK1+TJdHWbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796301547; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=hvLjUIQ88BakjHy37oqah6+M5dRrIceLBExbv7pXeuM=;
 b=0vV3hPnlPVMvIWBNeB6B+sgqhNpsA1qGU4koTpYfZOe7ZhLaN0oNNpgMH0/iq+dOzZvhT
 7WdflWaGJMCh3ULutVRezZ+0tWKz08daFU4xGqkvXp9VlqP8o36XIjYHqojpVuINLnHuKC5
 WWJtJTwuxBT/zkgIi7cE8CJM9orEZ5Zmi68iAgJw8Ios+naUh+siv/3CHwBKSqKqxBJhSq6
 Vt5P458rJ9tj3JEhAw4v9HGTTOk4jxqTzgWmDiXDqhln9pEELBN2v3xxZpkJPnYrd1mzI1y
 KA+3QkVimfTb5/R3Uq4vDcNJznLSDV3XifJCJaQX5WoafIZLZo5V3J6h6GTA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id D1ABB40382
	for <nouveau@lists.freedesktop.org>; Thu, 03 Dec 2026 12:39:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id BF6EF10E711
	for <nouveau@lists.freedesktop.org>; Thu,  3 Dec 2026 12:38:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 40B9A40B6A;
	Thu,  3 Dec 2026 12:38:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8121E1F000C1;
	Thu,  3 Dec 2026 12:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796301539;
	bh=hvLjUIQ88BakjHy37oqah6+M5dRrIceLBExbv7pXeuM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=G1+9j2RYepBzFDPQUO1DmzAYjpJtbiwGjg0UmKFKCqNuaJO0lX2CwiEL5V759zuau
	 Dl3mJZOn3UPOYKTMvfhWKCrHMEmvwIhzy0/+FqQCTQrrD12ZoyJWF340Y0L5mUFxnZ
	 dpbzcBaQpZ3it5DvNAryPUCZjw1tRa9Ua4orNCiKdh3ftPeqoyVBIqUSp0fg8ZMS3d
	 LRBjGPsE6otZj47PXO9TLA3kHgq/c928g+AYR6aUUVfiCn6vcrIqOA65GYVI/VCnF3
	 GQJ5WIJZM5V6ht1LOU+jmE/Mn3sQ+LwPfIH3/1aeXqsdZ/m5bAY7PAzwWKywDTO5qa
	 JU9FP+RiAxOuQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 124041980052;
	Thu,  3 Dec 2026 07:38:57 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
  by ams-compute-02.internal (MEProxy); Thu, 03 Dec 2026 07:38:57 -0500
X-ME-Sender: <xms:4GIRa8ushBmNg2Z8blW8HZKT_1RmXb0Qv5uO6XkHJAYXQGOgFoTAbg>
    <xme:4GIRa1fyl0YIwjG8Uyg--p98XCZr4IgzBoj9eOPXu6eXLXPdHp0_fYOIc-UvTd8Dc
    r6RCz6yEPtN_fr3NEEUfAuWbqsPZsBNelKoMqc9iH15hyKp4RN0S1wcCQ>
X-ME-Received: 
 <xmr:4GIRa5-pY-8a_SlEgdFQCYN6nIgrT2RhFxZrlZPxxEbQgteEgEDpTV2txZnn7LMXsyPMfg>
X-ME-Proxy-Cause: 
 dmFkZTEzUP7oUndvTVMuvLhEgdiLNlNQW/qlIlruNAdXbOBZp356j+WG09uPcVzVAaOgUR
    6CfP6TqqJO1hw7KTbNG96+u+i5WbuT8fQRcPPehXuftxUKj88G1XB+QgM6eYf05hSNkPSB
    bHb/9sC3kfvyFd9yD7LuxLjD2QTzoldv9eKgbMrlZGyxK/AlR5emntRwrxJkLB3OifhfE3
    wVl2NunSqqQzLmY16kycqLHaw3UDFFfG1xd4EvFzUU+CutO/4Z5RHarVGfGLZvVpWr1fnJ
    IY0R6UZhDvon1o4JbHZPn0O/spnNhCEXxnWXqLnbMVoKUKV9WXyiNqJ9AHbuSUhKjkxoV1
    NM67Pzh7+NIepve3KeJpDpmSTjRBmaWs3rvdYwi3WLC1HG4yLe+cb0q7cOhmE5ZE1sDZ1b
    ZfkPCFScp95hvI0FiZUmKUKiDUHgu1kWs+bDwVU2mgxi9UeE62HOY4Agb4knCPYE4bdOxc
    zQrsYWqJ9QyDB0O9exJzZsEtlb5YNNRNFRDzjucj+g44odxGXei45MnwMlSS2AH8f+21BA
    +yy6Bgxjpf51CKfDpUfXjBPb7THL57G95Y/JD2MHOBmpmhgWI/Q7zgTBGGRJbe6/qhzjBQ
    i3hgEJ3O13/LHoynFMUkJxK3WHy0G0bNoEEltQbbB9p5NW4pkU64QrOCsrYQ
X-ME-Proxy: <xmx:4WIRawTzG-vkBCPr0M4sT9HispsJc2v5WUGJCClodMlZPmGUV9RR6Q>
    <xmx:4WIRa6rlCT6wf7gz8bgrvuuBevlp5hcODjWPemPBXD5oaOdyqoL1gA>
    <xmx:4WIRa9k60oAtnDPAf_Uh6hjApUL9swzn7cl8TxuXQApn_0zXnX7fHg>
    <xmx:4WIRazc07qkHfx4oZSnx8KfJGJbNTdecJH6yxIecb8poeQaKX-xAVA>
    <xmx:4WIRa5pbq0MO9NrPWo1kGBhVpyc5cwReCVlHM5Jk5nRPeLQrA5crhHaf>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 07:38:54 -0500 (EST)
Message-ID: <0bccb0cd-891a-4667-a509-5536cf789242@kernel.org>
Date: Thu, 3 Dec 2026 13:38:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] nova-core: only bind to GPUs when explicitly
 requested
To: Gary Guo <gary@garyguo.net>
References: <20261124-nova-nouveau-gsp-v3-0-e1440479ded6@redhat.com>
 <20261124-nova-nouveau-gsp-v3-2-e1440479ded6@redhat.com>
 <DN3IDZ94G4NN.1FUTSE7B4G1ZK@garyguo.net>
 <CAPM=9ty4D=Puo4C5-B9fDtGNSu52h-ZUQgaiNBcw0LeXxfh6Dg@mail.gmail.com>
 <DNB3LISLMKHJ.1ZTBLQHMGS28O@garyguo.net>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <DNB3LISLMKHJ.1ZTBLQHMGS28O@garyguo.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Message-ID-Hash: 7JXHRALQWJQXNTM6IOPN5TCIEFYXPK7Q
X-Message-ID-Hash: 7JXHRALQWJQXNTM6IOPN5TCIEFYXPK7Q
X-MailFrom: dakr@kernel.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: airlied@redhat.com, Alexandre Courbot <acourbot@nvidia.com>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 nova-gpu@lists.linux.dev
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/7JXHRALQWJQXNTM6IOPN5TCIEFYXPK7Q/>
Archived-At: 
 <https://lore.freedesktop.org/0bccb0cd-891a-4667-a509-5536cf789242@kernel.org/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 1:31 PM, Gary Guo wrote:
> On Thu Dec 3, 2026 at 3:51 AM GMT, Dave Airlie wrote:
>> On Wed, 25 Nov 2026 at 00:26, Gary Guo <gary@garyguo.net> wrote:
>>>
>>> On Tue Nov 24, 2026 at 5:50 AM GMT, Dave Airlie via B4 Relay wrote:
>>>> From: Dave Airlie <airlied@redhat.com>
>>>>
>>>> nova-core currently binds to every NVIDIA GPU it supports
>>>> (GSP-capable, Turing and later GPUs), competing with nouveau for the
>>>> same devices.
>>>>
>>>> Add the NOVA_CORE_BIND_GSP Kconfig option (default n) and a bind_gsp
>>>> module parameter, defaulting to the Kconfig value and able to override
>>>> it in both directions. Unless one of them requests binding, probe()
>>>> rejects the GPU with -ENODEV and leaves the device to other drivers,
>>>> such as nouveau. The PCI driver still registers, so module autoloading
>>>> via modalias keeps working when binding is disabled.
>>>>
>>>> Signed-off-by: Dave Airlie <airlied@redhat.com>
>>>> ---
>>>>  drivers/gpu/nova-core/Kconfig      | 21 +++++++++++++++++++++
>>>>  drivers/gpu/nova-core/driver.rs    |  4 ++++
>>>>  drivers/gpu/nova-core/nova_core.rs | 23 +++++++++++++++++++++++
>>>>  3 files changed, 48 insertions(+)
>>>>
>>>> diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/nova_core.rs
>>>> index 84f777844592..483e5c1d427b 100644
>>>> --- a/drivers/gpu/nova-core/nova_core.rs
>>>> +++ b/drivers/gpu/nova-core/nova_core.rs
>>>> @@ -68,6 +68,25 @@ pub(crate) fn debugfs_data<'a>(_dev: &'a device::Device<device::Bound>) -> &'a D
>>>>      }
>>>>  }
>>>>
>>>> +impl NovaCoreModule {
>>>> +    /// Check whether nova-core is allowed to bind to GPUs.
>>>> +    ///
>>>> +    /// Binding needs to be requested explicitly, either through the
>>>> +    /// NOVA_CORE_BIND_GSP Kconfig option or the `bind_gsp` module parameter.
>>>> +    /// Otherwise, NVIDIA GPUs are left to other drivers, such as nouveau.
>>>> +    pub(crate) fn check_bind_allowed(pdev: &pci::Device<device::Core<'_>>) -> Result {
>>>> +        if crate::module_parameters::bind_gsp.value() {
>>>> +            return Ok(());
>>>> +        }
>>>
>>> This will reject binding via sysfs, which I think should still be allowed
>>> despite CONFIG_NOVA_CORE_BIND_GSP. I wonder if we can support such cases just by
>>> setting ID table to override_only if the config option is set?
>>>
>>> If module parameter is set, then we can pci_add_dynid to add a match without
>>> override_only being set.
>>>
>>
>> While I think it "should" be allowed, it's not a simple case to just make work,
>>
>> the current override stuff is vfio only so we'd need to extend the PCI
>> override, which I think if this is something we want people can do it
>> later, it's over complicating this series, whose main goal is stop
>> distros doing stupid things, not enable users to do more stupid
>> things.
>>
> 
> Fair. I mostly think this as a useful thing for testing. Danilo suggested to me
> in testing environment it could simply be achieved by rmmod + modprobe again but
> with bind_gsp set, so no objection from me.

Of course that still has limitations if you have multiple cards, but it should be
good enough for our needs.

Having "competing" in-tree drivers is rare enough to not consider it in (driver)
core infrastructure.


