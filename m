Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F0B606A31A
	for <nouveau@archiver.kernel.org>; Mon, 21 Dec 2026 16:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lf1FEDj+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B4h0xN5H
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 569F310F785;
	Mon, 21 Dec 2026 16:03:34 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 59AB34067D;
	Mon, 21 Dec 2026 16:03:24 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797869004;
 b=PJf7iyTE2i/zzJGIiktJEXdpzGTjV92Lz+IdT5h6YS7KFwKDiRQS90pDxCSVuPyyUnosA
 EzvpW5Hxwecv1d1Qw0W2evgjqR95O8ViTc1YDmstpQIWWDQg22LfVDUawBRxFn655gSF+rA
 3JateL7Rgd5VYZsieM9bXhzi0hkCabNadBomwoFaxcp3C8wMNOB4/DQOp4o7t/B+0WwYaXD
 o3Cd5Rq79nP7k3ZjyKLk9hqKEd+vJZsXWFsfnan8HXG/EZbR3LdxcPZ71qHD6hKHRBFUMfc
 JrdlrIjckpirGZdiXyKg5mDpSO6zPRw21kkEIs+tvYcVC7JKxYKj9iVil0Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797869004; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=;
 b=objA9EqfpZnH55KzmUGBdE0XXUmTXiUnOAAxMpAwJbqVe5FwWAIE3dIkglDPahwn8dAJE
 ABRmkivtYhnOs1VyBXEV8uSuZVAz9ZFpVh+J4vZboWcnXm0MGUh/onVHkUNOayMy/vkNQoR
 gIkVQIwxMlk0h8bbFaf1GxVSAxVuDdNG4aDmmVyqXuUflEuz98bh25yyriuyeMWTopguxFx
 EpBYrJZ95LDXxgpzBBvFF8cQqYU0sotsEdnQjHIZG57YLBLmvzKHhawWaVhTWqbx3VQiP4b
 0RSS15QHIRfNQUELKleEx4uAxSfjF7d/CsnJ3SJincgiG3e80Qu2ZYeMI8mA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=qualcomm.com;
 arc=none;
 dmarc=pass header.from=oss.qualcomm.com policy.dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=qualcomm.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=oss.qualcomm.com
 policy.dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 098F040348
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 03:29:42 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	by gabe.freedesktop.org (Postfix) with ESMTPS id CB5EB10E382
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 03:29:31 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL0vCmJ2655432
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 03:29:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=; b=Lf1FEDj+2qclMp0K
	52KMLKXOCXR86swf+7ncyL+bts64ZYimfvAyd0NggIbB7HgC/36Ohci9RhhVmPU3
	YPB3XPh+lGMa8OAwg3rMUgC4Rn4EWpf0lSPFZkHY8gTFa2mhBxgEJjK/ABt4EEVH
	F7C4zab2kWHiw3CFbwJkh7dwSMlzmgHuB6h8Od+kf8/8+DbV5Ak/LieREztgtSd5
	QxKt8kzWUB8lMGbC9MkvpMKtJPEHYWr/nTwMiTTTdilMr0fYSqdOlDcaBwbnhrVV
	bX15vtshnCaHBQexjiBLyh7PjlpUD69eX2tfKRp0Sh5gX2vz5XQpRc4QPsS8Z2rf
	DaTg5g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgymhqe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <nouveau@lists.freedesktop.org>; Mon, 21 Dec 2026 03:29:30 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b9618804bdso3672740a91.3
        for <nouveau@lists.freedesktop.org>;
 Sun, 20 Dec 2026 19:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797823769; x=1798428569;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=;
        b=B4h0xN5HYVXbWTYy7m/4yNW0ioqisdwZugLq+FYj+zjwhXsD3vYjDM+UOyn/vKoKBA
         KmCfR1+lwNpRGGgkYl9HkijyxjdTisLQ5DoZwymqJ2BhAXFogoydcuoK1al9lcxe7bIc
         dolCavGO3Wzba1X6k11yYPskEkrCwWjBisjtFJ6B7zsZG2dlwq9tsQY+4V3+X7drjq/E
         dss6t4wH6+KHpVbRhYnpV+LE9wH5w4rH51IYVVdHvcv5K6YmlOyUafNWMLq0+wvQfkpl
         X3i01QEGjxzMkoKI+/0pdygKRm165eIUJdfwk7phdPv47+LXKL2/qaoosZ5lDKIskqTq
         aUPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823769; x=1798428569;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=;
        b=sYLDKewSkJdqVyI7PXnzrO+KQw+JUSAoFrKTjYer/aJ3o9bnBSvO6rSDLcMEmSOavR
         lQ2oQD8xHyR8j0YIgYAKHQjjG4UV2qRSCmNgF/tUzUVhR3sU4XyM0hSIy6nNrH3dEkro
         ga5dHmC4aD2Zch6YnRB6D1vlMHgU5GcPGbkaN6eTe2FenEMSs5+fHmqjYmSndApiT2Nf
         OxKF5uBeSdUVOLBTJhZMZKWbVFjbhXMn95nVcHNouPVzbyTXj1vpAFrnMwAgypf2PRoh
         TyMCSVfYoBKB8h6yH1PrF0HcU4SPCTlOO3W7LMLaKR4zVJ0gba2lXt/w2cbWX58jkOkq
         Uu3A==
X-Forwarded-Encrypted: i=1;
 AL+hErFW8ucedBmp8OWMvDyr7LD0q/UMnrLvDf7ZK6ZaKkDrbC0Kvy3IxSCAK1xS+xvS9zY56yYtSM2n@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHv85tXDCVuV8OD27xRBSvpnyrwI1/wwffRJMNbPwKBHyGn9VY0
	jq9foAglxJL8vUoeKZ4XAiE0sPjon/spJWQRZtLSFaGOEKiE6TuZVqh3Obcjn9Ez/+bQ1Hh7etb
	xWbkS4Nos627XU7Jey+FfMKogxu3jp/PQtBoCj9Gw5Ba4h6mHI00SZDn41X1pijUoo3K24KYVE6
	Sj
X-Gm-Gg: AZFdTZf19Qurmu20zIlsXCC5J2N+fLErDbhGpE0l0cmCeDqiKgGy94MHH60basXnBEH
	C1yHICm1+IsUj89P3fJVewYN/91FNuUx1aFY9YhC8jHxpRcz/d8M9eATTbuIAx8gA0gdjM92uQc
	z/TmDJAPxtFmeOoJ9+AWBohUfDg13tOYSeCubIzQk5QnaQdycjyu/DUS9vx37DcBxx1okqnwlb3
	X+yn526RURQwDq8N3Z8niBjMhmGRWFOTO/ZaG1cV3k5Gt1OZK1JaZO6DbIyWpCbpHKCsZWR9YgC
	Wx00fBEmZuY0WpsO54mZZwnnPZlxRTkYCAv/DazRBFQrkPvlrQ7+huTHx9r+KJSpVYZnThb30+c
	rY8KtCpgKPprwi7GsgCLsYtkSR/65UaSots2Q2eHBHBczJWbAwbxy5LloCj05G181ajKpVnWExI
	ZXUOWgzXuajBDEoSRLHg==
X-Received: by 2002:a17:90b:5107:b0:3b5:32db:12d with SMTP id
 98e67ed59e1d1-3b9b3a97c09mr4021508a91.16.1797823769344;
        Sun, 20 Dec 2026 19:29:29 -0800 (PST)
X-Received: by 2002:a17:90b:5107:b0:3b5:32db:12d with SMTP id
 98e67ed59e1d1-3b9b3a97c09mr4021496a91.16.1797823768884;
        Sun, 20 Dec 2026 19:29:28 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb8c08bab0sm1136009a91.3.2026.12.20.19.29.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 19:29:28 -0800 (PST)
Message-ID: <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 08:59:21 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Ryan Brue <ryanbrue.dev@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Priyank Rathod <rathodpriyank@google.com>
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
 <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwOSBTYWx0ZWRfXyiYa3cpHEBeA
 uBAlqd4qa36p+i4DNOQttPQr3nLmpp5Am+orD5Nc5EyBrA/BJTKul2cWD83FP1ueFS9MdqE1diK
 rLPTmvQJMw853jL4i4uYTODFjuiiQjM=
X-Proofpoint-GUID: ME_CX7-nW8-m5lzHahvMETanOvKkY6AK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwOSBTYWx0ZWRfX+X6Y/yRCjscZ
 +VnLC5JgTg+KJAc8p6mKwfQrgZ/mRnK19rBkAGAlv9iN2F6T9WRTMvBtGuNKQHi6YkkQeKhVMnN
 c7Umm9o0B0gRqqhX9JdiAsBIPMqLQ7DargGdexWCFREbfoLZbcsfxej1EP90ivTFY+WXeK7z5xd
 mr55haCwUTQsBoTHfYjRaf89USaJ2/rFndKGdwnI1oZTR8xZ5dJ/mJrnGCcEO0WTKZjlL+C7hOj
 K1FhBMog9IpUw4DqLDiruMdwomCqE81x05oNAV6/ZBcWFnIDNN1JJjKCQp2YUlKl3eI35uuw/Qu
 DEsmEp9vPBzcpe+Q6t6HeMMoMWOHgFrPEbO+5G3AAUNXStE+9QUfV+oqux/7P40evcDMsFRznd/
 gWunMrjubSwVdEaYO8DE13L7YiDFC6fFzM9qtE+Ke3xXrScC4ZvO5HwWwSc4r1A8unqIWjw79TU
 rxYfJ3CQnAxZ7Jy2opg==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b289d1a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=yoSAFr9Fk3RZ6z5cpnEA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: ME_CX7-nW8-m5lzHahvMETanOvKkY6AK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210009
X-MailFrom: krishna.chundru@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: UXF6QVZF5UP2E5VBSPGBRZTTW5SUREDU
X-Message-ID-Hash: UXF6QVZF5UP2E5VBSPGBRZTTW5SUREDU
X-Mailman-Approved-At: Mon, 21 Dec 2026 16:03:22 +0000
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/UXF6QVZF5UP2E5VBSPGBRZTTW5SUREDU/>
Archived-At: 
 <https://lore.freedesktop.org/35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 11:07 PM, Ryan Brue wrote:
> Hi Krishna and Priyank,
>
> Thank you both for the reviews. Since you're suggesting different
> directions, I'm not sure which one to take. I'd like to hear the
> maintainers' preference before sending a v3.
>
> I tried Krishna's suggestion, and added a DECLARE_PCI_FIXUP_RESUME quirk for
> the AMD Phoenix GPP Bridge [1022:14ed]. It clears PMEs that have the port's
> Requester ID, and waits while PME Pending is set (bounded), and leaves any
> other PME to the PME driver. On my 16APH8 this does fix the problem, the
> dGPU stays in D3cold, including across s2idle. When the fixup runs, Root
> Status already reads 00030009 (the stale PME plus another one pending), and
> it clears both.
>
> Priyank's concerns about the quirk are fair. It would apply to every system
> with that Root Port, and it doesn't synchronize with data->lock. The port
> only uses its own Requester ID for its own PMEs, and it's resuming anyway.
> So on other systems, clearing one costs at most that wakeup's accounting.
> The race would have to have a real PME queued behind a stale one at the
> moment of resume, and that PME would only be delayed until the device sends
> it again.
If we do it on the PME driver, then you are adding this code for all the PCIe
vendors, if you find some problem in quirks logic try to fix that.
>
> The alternative is to fix it in the PME driver under data->lock and give
> anything other than the stale PME to the work item, as Priyank suggested.
> That's close to what v1 did, and covering the suspend interactions there (a
> runtime PM reference, flushing on system suspend) made it noticeably more
> complex.
>
> The alternative is to fix it in the PME driver under data->lock
>
> I'd like Bjorn and Rafael's input if possible. Would you prefer the quirk or
> a fix in the PME driver?
If this is generic problem it should be in the PME driver, but it is a problem
to your specific platform, so it should go to quirks only.

- Krishna Chaitanya.
>
> On the pme_poll: as Priyank said, it polls the PMCSR of the devices below
> the port, so it wouldn't clear Root Status.
what is stopping us to clear root status with the help of quirk
>
> Thanks for the probe() note Priyank, I'll fix it if the fix ends up in the
> PME driver.
>
> Best Regards,
> Ryan Brue

