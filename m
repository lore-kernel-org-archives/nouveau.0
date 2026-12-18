Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DAF606A31D
	for <nouveau@archiver.kernel.org>; Fri, 18 Dec 2026 00:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZuQBgNH
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id F2B0210F176;
	Fri, 18 Dec 2026 00:38:32 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id F2EC740664;
	Fri, 18 Dec 2026 00:38:27 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797554307;
 b=CPoSVLA9QhXXSDqcErVVUvi+Geve5f7xV7nMCuJ3xT/f2E55+RbRjJioyUjo4B4PfO0R8
 WfhY3sKKVRK1HA3w4w+iVhejPfBWODqNEer+JEwiiaDc2Qdl6Zfb0+rB87Cm4p5ADwgSVR1
 R/1/FKoiZbDEGplLPyOkw1t/vs/lrKn2zEyHfCQ+cIctAinucah2tUBM77Obr2SB833Jc1E
 W7jjftdYb8B0+14vAOk5n9bJyRAdq4GsHe7aYHO13Xe3evN4rwRk516ETLfon5bU+TntgDC
 N0msG7aLMPTjxjgPqB3k2JYDqiH2VNdA8xXMg27rbEW3txbxjP0uSBhnrtpQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797554307; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=MqB71mlmFc2FpE4JdWbwIZoA6ZCSnHBON2E5dLBOM2Y=;
 b=v/xF5zLHIbL0kE4BJqDOi1DLsTfMkwvaZJrtJ8HdQAndf0mYPWfO78zdkFMpb6HN8QAW4
 Ai1Q7S8cEMoYqFtrOnbbJawLX4nuv5DPoEk9/n+bFqiRK0IX1H9FBmuMB7y5ipyDSzFyLjs
 XIctV6m+ykZ39kfd/rtaFZ49UIRLucrvnMbhfSFqwNejGSlBSsBu2eXV7pTQo5vrMZhfFRv
 u7wh2wrRj67ewBZGOQ/hpGaYkgHUxRLFGC1gVz21q3zPSyIMEYu81xHyJVwq91qJnrZxee6
 NusMv4qnATzfCEkdYetMu5ijKUQUWHintNLtQRY0LMozi8vHNPA+afChnnlA==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 337D140348
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 00:38:25 +0000 (UTC)
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com
 [209.85.160.182])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 210EB10F12F
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 00:38:20 +0000 (UTC)
Received: by mail-qt1-f182.google.com with SMTP id
 d75a77b69052e-5603d476bc8so15454991cf.1
        for <nouveau@lists.freedesktop.org>;
 Thu, 17 Dec 2026 16:38:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797554299; cv=none;
        d=google.com; s=arc-20260327;
        b=rGCk1CZeB6sVaL83Wayb7KSnQ0ccGXldr9bhzCrGUDnhpvgwtPFiuCpaQRZNNP9Hbs
         4amHigaCSEshBkLD/tucZzzdWbYgYBasrg24/nw7FUQHRaQ+PdaH2hL1FK3n04Yu9bHE
         Qu2GtZym1gaRu6Rlj+p3W7aFXBjIlc+J8JIS9FxFNVJ8PUqzVy029QGLipRC+BVQdGIl
         toKeJBSfm1QkH6sJxq8I/GlQlsgo7QCb545tdyTcMm9QIbXoaQ6tt/QrzSgcufSkU0xl
         Y0B8M2/rC1dvgzRKuuVm9FP+vbBJPAXByZteRmNr1CTfhqNPlkjP8uyTRSxDMF38mLIg
         WjxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MqB71mlmFc2FpE4JdWbwIZoA6ZCSnHBON2E5dLBOM2Y=;
        fh=5qMTwxJeR82Fe9T7BNA3TIkwXvv+7QH2PIKLckmB4z8=;
        b=qUVPQ6yIkhpd+qRjoQNrio+QWDwB6orR9Cm/Q2pMT1JygjGGDA+r+wfSZ6wS+V+fHx
         SlC5yBzA9DokQgeDzYUe9OOxC+tBRk2wD5TWbKP2pyAlIoX/IDHJ9PM63mLvW1SjA46s
         9xZtzpuRgxeLg8dvb92g9JA7D/vAs694NKo8RffFTx0WZfuRkkO8rogvjE+vn/KI5ZPB
         rrwlHq4COdXBmARPapkRJiul+pfcX53J3TigU6x9cTbO0Ict9PHwgNY8JceM5ke22141
         /qixN/5vnqks7D+FmU1FYQkN9EQrnhbIuz2hgYDEC0tN2vUVyEdfduxyxAFyxBT3KdhV
         OYng==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797554299; x=1798159099;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MqB71mlmFc2FpE4JdWbwIZoA6ZCSnHBON2E5dLBOM2Y=;
        b=VZuQBgNHfZG+a45Pa91HGK7TnmEYKZbmw+nbdyChA4wrITHs+r14USSOTQzh91Ulzb
         DvpcevB3QuCKMPHUgzTUMLLpoKKnbv5nwZaRr9sAIOvujFOqu6iUEC+gcfjy8XSTgCUC
         jNQh09H5w2lYSF/RS1QKINx0Bs+5ZU7DiqUzp4TvKXVN0OjmQAiOwTiXIr/wuEjjAR/O
         TUt2fxpv7oVdF8bv5JNAY8jGIh4XpxoYyTUyd0zalmGnsd1RGUqtEEJhiut8L478uevW
         7Gol9RaG4fIzmqfhraJYv+vgMHy+CFSMoj3OLf+TCGxMURAXBcQmV1SeYV+kdujVW0bh
         n9oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554299; x=1798159099;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MqB71mlmFc2FpE4JdWbwIZoA6ZCSnHBON2E5dLBOM2Y=;
        b=YrDsV5NfsgusUNzahbCNLG4Q0jHKChqzGteQ7lF77miDf56mYGe4RrsJRvS9vFc2Lj
         5+uAws71x794hGCgZquaXXRl/19/gTEUfNwgOyrRN0xPI+EH+poNdhg6UWm9FRyoBj3a
         5odXPKzimKSgvQPgsdacQUtlqEiygHCS3NFYGyg5g/E8BFUQTPYcftXhhZ6PnmzNp9qg
         c+X3ShSoXCjHdZG/MDNTMIWiEZ4lF0aBNKwWETUuDL5BvN59wK7EvgeuFPI5aZqdB6O+
         q68+A8vb0Ljgf95dULmmGQslwrM7dyR+Yqgx5Uchv5JeUQ5gRbmSd1wBeJw2qts+Cpis
         c+BQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEBcIl++GHHyXUDnDftA5L8Sa5PIskxUkBAe1pkbbouEw8XzEknDCqd+zBm++YA8YTu5Ac+8UsN@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFyuneEdlry1Tlr1AD3OkpNnMi6AXDd00ea7M2YfWDMEbjxlZXY
	8K2OZVD6peHcjsuA6s1ql8Q82LnYekjR3gqwcg55KOuKR7LrRMa3qF2BM7T0BNUQJn4puBAH78L
	U3048KRl8GTk57VO5wQZu2P5APX9pr1M=
X-Gm-Gg: AZFdTZe1nX+mit9fVsgznACDv5YFriJzHwTM1CjKIFbHxL1hHdQnLcSD/EyIbRKtMJ3
	cp9v9A6MtzchSC8UmJePIsSA4z944m4SgDQ2hi+ApH/HZ+ZuCpRNMCbReEUkDxabeTqYwChZIAA
	TXaVHy78inKhV9hvnmDleMZFupNOuLghfSp5063Vr9zYVKZ/JniECifMAnZicKreAroutTtsKER
	+fia6l4E5nQDRQQnHne5QEDCjO9C4u+dMdlA9GDEB6U25ZrYZcgisEgVRLe/u0cMRpWvnZV2KXv
	Q+XyTNQuU2rfCnrM73dgrxf8ooDNdXsNMJj2M0kd8HWhUmVtrF9lqpljKDmazLvVgYiyNNjGQlI
	zlUxCKIUdqwfd9Bv0TV2FVpKEAaukPeBvW/zC+/HwWt+FGbubTHVI4iKuC1aQiB9KdDidJBfDhg
	XBrOfD2YO2ObSBuR5BApJBVMY+9/MXgYz293oEcivo3OE=
X-Received: by 2002:ac8:5f54:0:b0:560:26b2:8719 with SMTP id
 d75a77b69052e-5605d06a0ecmr9397321cf.45.1797554298979; Thu, 17 Dec 2026
 16:38:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <179726111635.85809.18138761194638772466@gmail.com>
In-Reply-To: <179726111635.85809.18138761194638772466@gmail.com>
From: Dave Airlie <airlied@gmail.com>
Date: Fri, 18 Dec 2026 10:38:05 +1000
X-Gm-Features: Aa3M54qETWV-VSqOj8T7TsM5Nzo6DnAVXH-SJFh-R1VtHJ-Yg8vEtht_pA127YQ
Message-ID: 
 <CAPM=9tzJ5du1BOsCL0rMXJ5yR2G=QrLXUaPs1AbkiokcHM92fw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] drm/nouveau/gr: Try R580 firmware on GV100
To: jedace07 <jedacev07@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Message-ID-Hash: S4NEC53XZKIUOE6MCRHJIIH6F32ZFWCX
X-Message-ID-Hash: S4NEC53XZKIUOE6MCRHJIIH6F32ZFWCX
X-MailFrom: airlied@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>,
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/S4NEC53XZKIUOE6MCRHJIIH6F32ZFWCX/>
Archived-At: 
 <https://lore.freedesktop.org/CAPM=9tzJ5du1BOsCL0rMXJ5yR2G=QrLXUaPs1AbkiokcHM92fw@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 at 03:56, jedace07 <jedacev07@gmail.com> wrote:
>
> Hi Lyude and Danilo,
>
> Would you be open to shipping the GV100 graphics firmware from NVIDIA
> 580.196.11 alongside the current files? Is there a preferred naming
> scheme for a second set, and can NVIDIA publish it in linux-firmware?

Not unless some actual non-AI has tested and validated it on real
hardware and can show some use for it.

And gets proper redistribution rights from NVIDIA for it.

Dave.
