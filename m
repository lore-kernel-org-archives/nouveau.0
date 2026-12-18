Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD074606A32F
	for <nouveau@archiver.kernel.org>; Fri, 18 Dec 2026 16:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=THFFPt+N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JRWs1hGA
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A46E91138E4;
	Fri, 18 Dec 2026 16:53:28 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id A76A64065F;
	Fri, 18 Dec 2026 16:53:18 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797612798;
 b=o6som24Nk7IqpITPinzktHRKVDj02hFAnh3KSlxODl5ar4drhk31dA5JrvBe9uLKBzEXt
 6qzn2ft/mszZXjzYtJRR0yUqOM5CN67XEoF2begKBCcNZjJGgaxoQw/Mj05GF2LRrDaRbjj
 WPPk8rldTLhv+UBrxArh4BtN+64v517RewV9pJ00mQKtkw2Cg97/pIMDvPw9HWA4zjpCug/
 tS9juRStgydxJplepB0lz+zuEwjMK3wjj55KsMhOELzEutkrXvTmbrOWNtz9ahUPHqzUd/Y
 lEfsY81pybz/7QINMUWS/5oZeyyQqjVwCaaOO16OV3xV41h6G362HrUzvy2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797612798; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=pm0pQ5SMDfcqV2MkFJuV4xlEmY9ODqC6ta0qNA/L9zE=;
 b=wzMQaaPWYjUYXJtEpKSVGCHI4cjTirWurwqYA2y5W+Ar9KIgIn7wMz7ejWvN7o5mopc/l
 uoMXFucd4eC+grov932UU9/GLUecMs8Aw0IOedk2JWy2POwK1kiDA7PgmfCIUGUCUUElxTv
 aJm1/I4OaWzRnVlG9xYlzM0RCYLVsfHnK2+WqB4HUVZxdvQNMQXwDkELdQ3KR6qJodHrIVU
 57IgDdco0ndPqXW54uHV5uQN7YZV3+ANj5rZxk4BWK0JwgukMZ4oeuX0KHTY98C1aq95x+8
 x/m5FSxkLufqz0xbOxDgFykHK7C+RGljifqBzKu+K/CN7qbe40SJMeZQDupA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=qualcomm.com;
 arc=none;
 dmarc=pass header.from=oss.qualcomm.com policy.dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=qualcomm.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=oss.qualcomm.com
 policy.dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 8924340348
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 05:51:49 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4F3E810E1AD
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 05:51:39 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI3cPR62107133
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 05:51:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pm0pQ5SMDfcqV2MkFJuV4xlEmY9ODqC6ta0qNA/L9zE=; b=THFFPt+N4kl5PUb9
	7SeAhvgtoffHFMQ9sJKX+eDYPajYm7T+FcxWYmUPJkb6KeZpeCUHMBrc0YcqcNX9
	FSUIPcyfOFW5Z81mR6HgzZSteP4xzn6bADvN4f33Gj3XuPpN66A3LRkcI2FiS/Iv
	MbWh9L1WVj3LR81aoVf5YAlK7Noc16rLz6h+fIdgVYQ70PKRWZpilNOZEU6IcMqT
	O9eVTwKYER6H7XWlQ7ezuJdyuyrGf+iU226UtrH8TWL5iVCDr/TK3i1lC8sLuPJz
	9gr13rFzJJRzGSyGNmz5TAHRkWcnupRrdBZZmcuOfg2/+1sBkDk9qpQj8Xiq7c5R
	VxRnxA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp8821x9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 05:51:38 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b60de2726bso2027005a91.3
        for <nouveau@lists.freedesktop.org>;
 Thu, 17 Dec 2026 21:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797573097; x=1798177897;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pm0pQ5SMDfcqV2MkFJuV4xlEmY9ODqC6ta0qNA/L9zE=;
        b=JRWs1hGAJEGhZeCu2XOZezkSVbwGd3+AhYXFpzl2YIiURZAEN1LdbfxOhGPsr35fOD
         reQaSbfWWqHruWenQkKU4KTva2nsugVmToeFpatDWKnnxhfr4P1k8iF2S+BM3YfsYDmh
         fcc9CftuxowoRUtfJyUkPQ7m+Sf9Uz3u3ywGhhQUvKwnChIcWe9D8P2bmYyVXyEb15B1
         dbuN6OtJkjpNkQGNe5dy3zszVB4/GnA7Mtl1fd/CLpIF8yFkI1ZY5AaFkuz7A8RQRS4w
         wKbk/1JKRIPgxa+nqmclCAwiFyH7fnQYf0CNL/KJTQlHUp9fW1qMhbNYbK2mTlROxGOg
         7B9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573097; x=1798177897;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pm0pQ5SMDfcqV2MkFJuV4xlEmY9ODqC6ta0qNA/L9zE=;
        b=Qj0SpiGeqocLm0jcJCgHsRGCCY+8EbKvmMf4E+G7m9kf/wr5DZfNothxXe2m/ah85j
         Cudv5Xge9fUIu9l3JFu635mOhVBVXPgsyNaPl7nC1xmLOYovkRGtM+Yp7rFL4Vb0t3Jy
         Ry1+l+pNvJ62YNbsregkXc4I+cS7nRrXIlHBtMZ2yRZbP6WLCfaPPMdXvZ80hdsJLA/L
         bsO9SMsCzKX/5FB/sL0V6gvs33Mbf4ByRutK/94hdUbLosFPfEHht7BOfbOkakIWF0dM
         l1Rvh/JYDes7MwnfiGYOeWIIXnhrPQI1kGXDWFnuO/96q1EEjgALk2q7em8MsHcZhCTM
         Jf6w==
X-Forwarded-Encrypted: i=1;
 AL+hErG9/rOaFhaqU1RCZiWQEJCAX1fkrxhOAhGHjFTavi6p2Q70hWHkl8W+Wyp1s64mLXXQJK4mTQrT@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGqCAbTWuHEuMze0Tb1e6MGQhCarLzwbWB2211Y+pE3Lqc9IE0d
	TveXHAPpAb18TEwY4SX0wX232dpF0nOmyLqTXNLN5sPPHLbliXlW7IV/nlsjhPbd4zCJEhYKngf
	Ca+8VkV4Tii3wvPtTORaJYRXRLkq471NdrJoBQUvYKHnWoL6VzSfS+FGmAdfMa/9Zf5FZ
X-Gm-Gg: AZFdTZeHUPEnrXqTO0u9URq2kKX2+jUKfUMWZ/7MXEyy2kfAUqvvJQcwjFVhdryEfAS
	IWJ76Zg4eVZcjTYQTknseg7geGAUFKM04RC0U2MwTh6dLcCQHb9gsYnEH1C9/EmnFHdB+r0AUOb
	1PROS4QHMA+ByOhwB+VdSWUgZrm+ByQyvvvDT8D9t8XnzyUXG9ynMlzyMx8dMkClr68y4FmYYII
	XsJI4RRuta22VyyIH0w3j8nEqX7ZzRsT56XLBpNmM58eqd502+ZEwoMWeevh0oZhE8WS8n41jUz
	uhJ7HiXwilj1N5yA8bMZoLBJGEpW+F8EedJooE2pvXjEPe+m/0R9MKVEgNhM/3W8IAc7T0EIKf8
	hVRrCyl7gMdp32wRH5GL3A2SivRM6rfVgVfO3h5i58MgECqX8aEbfXnuHoPshZNuP5gWvOQ/KjW
	6da/5RDhE0ocU8FUMH
X-Received: by 2002:a17:90b:540c:b0:3b3:adea:4b04 with SMTP id
 98e67ed59e1d1-3b97023e326mr3041311a91.36.1797573096970;
        Thu, 17 Dec 2026 21:51:36 -0800 (PST)
X-Received: by 2002:a17:90b:540c:b0:3b3:adea:4b04 with SMTP id
 98e67ed59e1d1-3b97023e326mr3041288a91.36.1797573096425;
        Thu, 17 Dec 2026 21:51:36 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b970a5a0dcsm6831820a91.3.2026.12.17.21.51.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:51:36 -0800 (PST)
Message-ID: <ba24ed04-1b7c-410a-b256-baf3e5707d53@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:21:29 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Ryan Brue <ryanbrue.dev@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: XJpD2UcZYJfIBsj2w_4p-ByVWUDW4eAr
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24c9ea cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=NEAV23lmAAAA:8 a=bC-a23v3AAAA:8 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=TBx1GJ9gzP7WOVstMhAA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfXzvYpathA9uij
 fqssKAj1Bdq0MAKS7Qp3XOKuWl+z6z1TdX2KDkWy+v3uCVlnsdzwhQJMMSWf9q5luEXpRQgIJ1I
 M9N8RSxE9jYEFIEyLPX7arw0QW2DtbclCTWA8A8JjXliMxwSe+MqGybwUD036E+1uQ9+eTP0zRL
 tVcGbLds8kSYvN3zDXq6oDhnEiTdWPfLbSzvePsj8aMbCT7B4U8MTcu84nLU0YTrnPcC2H8XwWd
 CzZ/Npa1K4HGlKkI9bnRH2w+qIPnWIliO7xIcqCMLwElJONNKClEnoLomwL5KXoACQaIPiF+LlI
 +pj+Xlw1FNUn5KpCH2V5TiYsohkpoxyHzXu4NQFrdXMYSQJEIeCue0ltO6E4weK+nUzhLH2wBPv
 uSVoRo60E9is0PRpAu7ZTOGlkJ1rlZ3NNlt/GCybRme4o139yovxCAhS6I1k1uAuNutlYKN5V4s
 p15AkpbJnvcwiOKvXjw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX2Ly+IdhF7bFz
 BU86ZX4rQPdVLSsv/2Tf0aN7x5yxAOAmarnf4X1SdvOEWFb7DARFTC7SkSDiWZ0atKm96PTFg2Y
 l3kJwntWj0AiKd8StJYIEEIHgbmFiBk=
X-Proofpoint-GUID: XJpD2UcZYJfIBsj2w_4p-ByVWUDW4eAr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1011
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180023
X-MailFrom: krishna.chundru@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: ZQMRGSKJHPP5J5XQV2NXAVK7PILIUZU6
X-Message-ID-Hash: ZQMRGSKJHPP5J5XQV2NXAVK7PILIUZU6
X-Mailman-Approved-At: Fri, 18 Dec 2026 16:53:16 +0000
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/ZQMRGSKJHPP5J5XQV2NXAVK7PILIUZU6/>
Archived-At: 
 <https://lore.freedesktop.org/ba24ed04-1b7c-410a-b256-baf3e5707d53@oss.qualcomm.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 4:52 AM, Ryan Brue wrote:
> On some Lenovo Legion and LOQ laptops, powering up the Nvidia GPU's Root
> Port from D3cold sets its PME Status, with the port itself as the
> requester. No interrupt is raised, so nothing clears it. The next runtime
> suspend then triggers a wakeup right away, and the GPU never stays in
> D3cold again.
>
> Clear it on runtime resume. Repeat this if the status is set again, since
> another PME may be pending. The port may also have reported a PME on behalf
> of a conventional PCI device below it, so check those devices afterwards,
> as pcie_pme_handle_request() does.
In this platform interrupt is never raised for PME if that is is case use
pme_poll.

I don't think this belongs in the PME service driver. This is a
platform-specific hardware/firmware bug, and putting a workaround in the
generic pcie_pme_runtime_resume() path means every Root Port with native PME
pays for it, including the 10x read/clear/udelay loop under spin_lock_irq(),
and the remove path has to change to deal with runtime resume racing with
teardown.

Could you instead make this a PCI quirk for the affected Root Port(s), using
DECLARE_PCI_FIXUP_RESUME() (or _RESUME_EARLY)? Both are called from
pci_pm_runtime_resume() as well as on system resume, so it covers your case.

- Krishna Chaitanya.
> Link: https://github.com/NVIDIA/open-gpu-kernel-modules/issues/905
> Cc: stable@vger.kernel.org
> Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
> ---
> This replaces the broken-GPE quirk I sent as v4 [1]. The GPE isn't really
> broken: it fires because the GPU's Root Port still has PME Status set from
> when it was powered up. Clearing that fixes the problem without a list of
> laptop models.
>
> I don't know why powering up the port sets PME Status.
>
> Tested on a Legion 16APH8 (RTX 4060 Mobile, Nvidia's open driver), on
> v7.4-rc7:
> - The GPU stays in D3cold after being woken, including after suspending
>   (s2idle) three times while it was in D3cold.
> - Plugging in an HDMI monitor while the GPU is in D3cold wakes it, and it
>   goes back to D3cold after unplugging. One unplug wasn't detected until I
>   replugged the monitor, but I've also seen that without this patch.
> - Skipping the new callback on the same kernel brings the problem back, and
>   enabling it again stops it.
> - Clearing PME Status only once isn't enough if another PME is pending. The
>   status is set again without an interrupt, and the port keeps waking up.
>
> The other models from v4 haven't been tested with this patch yet. It needs
> native PME, which I've only confirmed on the 16APH8.
>
> Only PMEs that the port reports as its own are cleared. In case one was
> sent on behalf of a conventional PCI device, the devices below the port are
> then checked, as the work item would have done. That takes pci_bus_sem
> inside a runtime resume, which resuming from D3cold already does in
> pci_bridge_wait_for_secondary_bus() and pci_resume_bus(). It only happens
> when a PME was cleared.
>
> The investigation and patch were done with the help of an LLM.
>
> I would appreciate testing from anyone with a Legion laptop experiencing
> this issue as well. Send me Tested-bys if working, otherwise let me know.
>
> [1] https://patch.msgid.link/20261110-broken-gpe-legion-v4-1-c672bb1c4d91@gmail.com
> ---
> Changes in v2:
> - Clear PME Status directly instead of queueing the work item, which also
>   avoids the suspend and pme_poll issues found by Sashiko (Priyank)
> - Check conventional PCI devices below the port after clearing (Priyank)
> - Link to v1: https://patch.msgid.link/20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com
> ---
>  drivers/pci/pcie/pme.c | 54 ++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 54 insertions(+)
>
> diff --git a/drivers/pci/pcie/pme.c b/drivers/pci/pcie/pme.c
> index 4996cc4789f3..0ddcfae2ecc6 100644
> --- a/drivers/pci/pcie/pme.c
> +++ b/drivers/pci/pcie/pme.c
> @@ -10,6 +10,7 @@
>  #define dev_fmt(fmt) "PME: " fmt
>  
>  #include <linux/bitfield.h>
> +#include <linux/delay.h>
>  #include <linux/pci.h>
>  #include <linux/kernel.h>
>  #include <linux/errno.h>
> @@ -439,6 +440,52 @@ static int pcie_pme_resume(struct pcie_device *srv)
>  	return 0;
>  }
>  
> +/**
> + * pcie_pme_runtime_resume - Runtime resume PCIe PME service device.
> + * @srv: PCIe service device to resume.
> + *
> + * Some root ports report a PME from themselves when powered up from D3cold,
> + * without raising an interrupt.  Clear it, or it wakes the port again on the
> + * next runtime suspend.
> + */
> +static int pcie_pme_runtime_resume(struct pcie_device *srv)
> +{
> +	struct pcie_pme_service_data *data = get_service_data(srv);
> +	struct pci_dev *port = srv->port;
> +	bool cleared = false;
> +	u32 rtsta;
> +	int i;
> +
> +	/* The service is being removed. */
> +	if (!data)
> +		return 0;
> +
> +	spin_lock_irq(&data->lock);
> +
> +	/* If there are other pending PMEs, the status will be set again. */
> +	for (i = 0; i < 10; i++) {
> +		pcie_capability_read_dword(port, PCI_EXP_RTSTA, &rtsta);
> +		if (PCI_POSSIBLE_ERROR(rtsta) || !(rtsta & PCI_EXP_RTSTA_PME) ||
> +		    FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) != pci_dev_id(port))
> +			break;
> +
> +		pcie_clear_root_pme_status(port);
> +		cleared = true;
> +		udelay(1);
> +	}
> +
> +	spin_unlock_irq(&data->lock);
> +
> +	/* It may have been on behalf of a conventional PCI device below. */
> +	if (cleared && port->subordinate) {
> +		down_read(&pci_bus_sem);
> +		pcie_pme_walk_bus(port->subordinate);
> +		up_read(&pci_bus_sem);
> +	}
> +
> +	return 0;
> +}
> +
>  /**
>   * pcie_pme_remove - Prepare PCIe PME service device for removal.
>   * @srv: PCIe service device to remove.
> @@ -447,10 +494,16 @@ static void pcie_pme_remove(struct pcie_device *srv)
>  {
>  	struct pcie_pme_service_data *data = get_service_data(srv);
>  
> +	/* Keep pcie_pme_runtime_resume() from running until data is cleared. */
> +	pm_runtime_get_sync(&srv->port->dev);
> +
>  	pcie_pme_disable_interrupt(srv->port, data);
>  	free_irq(srv->irq, srv);
>  	cancel_work_sync(&data->work);
> +	set_service_data(srv, NULL);
>  	kfree(data);
> +
> +	pm_runtime_put(&srv->port->dev);
>  }
>  
>  static struct pcie_port_service_driver pcie_pme_driver = {
> @@ -461,6 +514,7 @@ static struct pcie_port_service_driver pcie_pme_driver = {
>  	.probe		= pcie_pme_probe,
>  	.suspend	= pcie_pme_suspend,
>  	.resume		= pcie_pme_resume,
> +	.runtime_resume	= pcie_pme_runtime_resume,
>  	.remove		= pcie_pme_remove,
>  };
>  
>
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> change-id: 20261216-clear-root-pme-d3cold-cf89b0c5e563
>
> Best regards,

