Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C1E606A326
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 01:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O6p76la0
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 8A64F10EFAD;
	Mon,  7 Dec 2026 01:59:43 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 6D935404D5;
	Mon, 07 Dec 2026 01:59:38 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796608778;
 b=ejLTdrlxM/tO7qSEMzO0VCT4iJtxKoIcnvR+rJUxonHTeTcmu95yyEbiQKKVT6FMtWsgL
 sxI2Pp4Ux5N1y0wJ4Kh55jqGwpPg7jqc/4YzPrMAbLvjm4wZNDFnWZqP564ICKr5OwswJ6Z
 mRBoG8OXJ+G5l1OyzFENTifhyNqAOrYBZCl3QY47DmcKTjBxv9yiZBnTS8aI7tq7+8YuNCU
 LsGXecL2TH0RQ4rbQvh04iDbmy+4wqWtfMyGRE9TA1TgkOsaK5lUf7J3ZubzdgtcpRIJ7/R
 JHpFfRTU4sdnCJabssewKESeew9u6XzIH6tFP4QBHUWz8fsafgcKTuBOtytw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796608778; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=wpxCAOydmmAp2dpRRZ3llDRVvSKdk7iZwmlWK4mx8qg=;
 b=kzwAhiBRbdXCyeic+q32gTcuhWapP6zuBLDxvEmrzoxl2z1Xvk5AoPKQa0aHU23oxeEwT
 v8X/7eaybCB2P+LdQ6vwo60NZB/yN8hvJtwKdz5SeSOhtOy7t32Svbsd7a4PNGP9oSX36Ps
 uHA6agiZD244I8UW3mITZYPqP4CCCK08IF/XZlxmdlt//O+RpBvWQlppRxMdO1egfFzkzrS
 ECQMrKA+6Fm0rBn5b7UrCYogd5CwDztfbnvJSwhRiIS0v6xKxlhjl8rz9V1GfwonrVyJluZ
 PFFyBvUrNcH2udT8v5ymIe3fvo8MNiWj0HFEX6H7aNhWgpLOqqVc2Uu8nZ6A==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=redhat.com;
 arc=none;
 dmarc=pass header.from=redhat.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=redhat.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=redhat.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 35DFA4035E
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 01:59:35 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by gabe.freedesktop.org (Postfix) with ESMTPS id EDA9410E489
	for <nouveau@lists.freedesktop.org>; Mon,  7 Dec 2026 01:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608768;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wpxCAOydmmAp2dpRRZ3llDRVvSKdk7iZwmlWK4mx8qg=;
	b=O6p76la0fqABwxxWujOZVC+SISHstSvmMZaV8OHRMpUuFY9CnpGGEJyWQnSc8g66MwpoFA
	cx5curxbJy5L33a9ffoows4J5Yi2R1bsj4mCjNPFSzbyzV1tbQJNpz5nOBtA8JJri+B7W2
	owJuKWufXcOno8xB2fEUhxkfRn09tRM=
X-MC-Rep: binary re single
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com
 [74.125.82.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-367-JltoVc_IMzKfftXAjcI_Hg-1; Mon, 7 Dec 2026 01:59:27 +0000
X-MC-Unique: JltoVc_IMzKfftXAjcI_Hg-1
X-Mimecast-MFC-AGG-ID: JltoVc_IMzKfftXAjcI_Hg_1796608766
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b5d5fa8e99so8788643c88.1
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 17:59:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608766; x=1797213566;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wpxCAOydmmAp2dpRRZ3llDRVvSKdk7iZwmlWK4mx8qg=;
        b=URU4hdx3KSm885hsW/uZYUFLMdo8OpK4afJDtfZxU/tmUjXOoC+/RQystyNbc/SrAA
         H9kBYHoZgOhSbiTY89g23BlN7Ix4nvCC2mpT9U4T0Qle7MsQ3IAkN1mcOpfNmchKvKOf
         2D7YiX7t4b1HqfaARIbrXPOj8UxyUL0TlqLqS6k0sMszklcNNQpP3IqA8NUpWVZiZqwZ
         vc+BI49PXvH82sKQNYrK/QK5YR4shIpqwATFVo9qVmaBUQcA6NydLqtptuJK9JCnaJ7f
         a5S4SAgoYDD3W5rrMc1H8bM/s7F5730pgC0d1fdaYcCtN7TsUVaylXBj6lnTp0Sufaud
         Gf0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErG4cmV/vk4uw7HEfMUNmxZ5EXAkfxRD0aTIYjj9o2dM5rt+e3yvCTV8G6NXeEW0Nu23i1hgFDQl@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/B7aLC43pnQ2eJW4S09MnXgg4k0o1pohewal0ftYszRL3q/tzt
	uqJNS7lIk0LhDoIhOvurjChBYKOg2lVOExCzF0jv6KNjM6NdpAuO4MFi3mAgyH8Zkw2pwzVIr4Y
	lPvySi5xxNOn7/r37pTSBi7JlnAW2B6N3Ydcl+HKu3+pJ6jsPkJm0oRKgaoUzSjm/O6aRRoDmVI
	hIajQbGv6bNE9VZb0yBqW3j1C/sSVQcrJ1hg91hMsQwA==
X-Gm-Gg: AZFdTZdfSHz4ipgPTr+zV95Wy7DUGWUzfRyTFKlwuOwBj/V8a8H5UBlPOfHaM8ivb6U
	Zm6pLIQYV87mNFsacHL/WAFqM6b1iZf9W2EjvH+dW2FFurX4zTs/Mn3oZEsTwQkW9nk84JzBk2e
	I8TCH1RLjfwOqL+ryqpESQ2QMdK9jmGTa4/PkByC+Ygf/A9rWQ7eK2mAenbJC+U4bX8lr80+L22
	acl16KaMGcKUjxw
X-Received: by 2002:a05:7022:b150:10b0:1b5:c3a5:3e6 with SMTP id
 a92af1059eb24-1b5d6fd1b65mr9465264c88.0.1796608765855;
        Sun, 06 Dec 2026 17:59:25 -0800 (PST)
X-Received: by 2002:a05:7022:b150:10b0:1b5:c3a5:3e6 with SMTP id
 a92af1059eb24-1b5d6fd1b65mr9465235c88.0.1796608765422; Sun, 06 Dec 2026
 17:59:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261021-nouveau-edid-segment-v1-1-101dd5aa3ecd@sudmix.de>
 <c6120042-0982-4a19-a90b-6459e3ae4ad9@sudmix.de>
In-Reply-To: <c6120042-0982-4a19-a90b-6459e3ae4ad9@sudmix.de>
From: David Airlie <airlied@redhat.com>
Date: Mon, 7 Dec 2026 11:59:14 +1000
X-Gm-Features: Aa3M54rtSfiB1htb0IvxJaB4vZsAfGIMG8JVtxFW6WWAo8DTXp1BaCT67UJ22gY
Message-ID: 
 <CAMwc25pJqDz5fn=zumNfFCzYfGRAKHK7JRMU_+Gfep4w6xmc7w@mail.gmail.com>
Subject: Re: [PATCH] drm/nouveau/gsp: skip address-only I2C starts with MOT on
 GSP-RM
To: Joe Finzel <joe@sudmix.de>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Yh2k7RRf9jlqQ07Bo4z7zbCBgt96Mui_U7NBg8Vw254_1796608766
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Message-ID-Hash: FQ65V6DJ4V2JO26CH2WC2YWDK2O7SZCE
X-Message-ID-Hash: FQ65V6DJ4V2JO26CH2WC2YWDK2O7SZCE
X-MailFrom: airlied@redhat.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Ben Skeggs <bskeggs@nvidia.com>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/FQ65V6DJ4V2JO26CH2WC2YWDK2O7SZCE/>
Archived-At: 
 <https://lore.freedesktop.org/CAMwc25pJqDz5fn=zumNfFCzYfGRAKHK7JRMU_+Gfep4w6xmc7w@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 5, 2026 at 9:43=E2=80=AFPM Joe Finzel <joe@sudmix.de> wrote:
>
> Hi,
>
> gentle ping on this one. It still applies to drm-misc-next and mainline,
> and it has been running on my machine (RTX 3070 Ti, Dell AW2723DF) for
> the past month without problems. Happy to change or test anything if
> needed.

I applied this, does it affect needing this?

commit 06bb2e5c71e9983519929a8482bea89da6d80ad8
Author: Finn Zeruhn <fzeruhn@icloud.com>
Date:   Fri Oct 2 17:28:33 2026 -0400

    drm/dp: keep MOT set between messages when no_zero_sized is set

Dave.
