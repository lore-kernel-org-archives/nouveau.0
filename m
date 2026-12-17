Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79122606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 08:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b=e+aJlO1H
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 61A58112DF0;
	Thu, 17 Dec 2026 08:25:02 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 35CEA40664;
	Thu, 17 Dec 2026 08:24:57 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797495896;
 b=qeR5SLCyMzFzOV88TZ8mi3Ake6n0xX68jsPVWF0WfhyQ8e/ppNDu3UC5mWTz+1L0m6F8K
 GNrOHbMjlwJNt4og4bRT9gwiDpCi9zcauWsZzq0Pl2gZwDcuSWwhLNLEn80igkeKVgbhLo7
 Wb2uoQJGL20C1GeeWeDAwYJJWquMuUx7JmdoeJ+/P5ieTsyO5jzusENL6I/leGF5owtVWow
 c+lkmndIJRWKWkzkok7nvRZGMSgBQczAaBhZEX4LkKajbeekLw0sB6v4Fl8L+HtqKiht6+a
 9pSoCMvh5lJgsANbnBoJ/h4D6mLroWEUqL01G0vk1PnvKhBNOUEqyq/SQA0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797495896; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=7Ewk1p/8COYhnaUYfBH66my3c0E0b7tICwnb6tABQSU=;
 b=JyEsffI8pxFSi1PPVlGEjbE1KLWn9eJqEmphaHc+GsY7rsTKNj29pm/DKW/zuETNa2rsv
 UCw3FriTwN+JseUKNa0CclqUdiqSC5jeNWMTlotNDhICPEWjksPfIZ1gAYf3u79B9X37Ryd
 xPlN83rBBolTT3Tmfy/NTweIBHrB3ctN3sandPck8zqywfcSyWyt4M/9h8bDsWKoFOjUhsn
 X9IEpTHGipX5qfmUqUhbA6iEjs/trwLwZAWD/sgwCeu/NSfhKvlGkFI/UW9jiIX22JNDAwm
 XVmyinhbjbwddgjVYvnnDnlnZTXJxZRaDI51eHzRe5E0Vb99qARc8ON3BgoQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=yandex.com;
 arc=none;
 dmarc=pass header.from=yandex.com policy.dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=yandex.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=yandex.com policy.dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id E8536403C3
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 08:24:53 +0000 (UTC)
Received: from forward104d.mail.yandex.net (forward104d.mail.yandex.net
 [51.250.60.164])
	by gabe.freedesktop.org (Postfix) with ESMTPS id AAC83112DD9;
	Thu, 17 Dec 2026 08:24:48 +0000 (UTC)
Received: from mail-nwsmtp-smtp-production-main-36
 (mail-nwsmtp-smtp-production-main-36.yp-c.yandex.net)
	by forward104d.mail.yandex.net (postfix) with ESMTPS id B63F1C00E0;
	Thu, 17 Dec 2026 11:24:45 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-36 with ESMTPSA id
 cOVo9MfavKo0-LR0iVRjn;
	Thu, 17 Dec 2026 11:24:45 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.com; s=mail;
	t=1797495885; bh=7Ewk1p/8COYhnaUYfBH66my3c0E0b7tICwnb6tABQSU=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=e+aJlO1HqqvjuK/mrddnaj+QqLM9r7GZhT43yYW6mKm0qSh7W9gui+T9td/A8+K34
	 b59UiIlUF7xNTcVMFeXD5D3LtZucu/9E2Yx4vXxj2AM1ahoFATy79WUh7y8g3lnrte
	 +9EgWSE5s7yUNTJj9XaAIxINpMABNRr3qOonZU0c=
From: Alex <xnderv@yandex.com>
To: dri-devel@lists.freedesktop.org
Subject: [RFC] drm/nouveau: Bringing automatic Fermi reclocking upstream
Date: Thu, 17 Dec 2026 11:24:37 +0300
Message-ID: <20261217082437.96609-1-xnderv@yandex.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID-Hash: PTMY7URI4QFOFSZHHAY2ZTNLYUBNLUT3
X-Message-ID-Hash: PTMY7URI4QFOFSZHHAY2ZTNLYUBNLUT3
X-MailFrom: xnderv@yandex.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: nouveau@lists.freedesktop.org, Lyude Paul <lyude.paul@maintainer.cc>,
 Danilo Krummrich <dakr@kernel.org>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/PTMY7URI4QFOFSZHHAY2ZTNLYUBNLUT3/>
Archived-At: 
 <https://lore.freedesktop.org/20261217082437.96609-1-xnderv@yandex.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	NEW_PRODUCTS,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

Over the past two months, we've developed an experimental implementation
of automatic reclocking for NVIDIA Fermi GPUs, including core clocks,
voltage management, DDR3 and GDDR5 memory reclocking, and workload-based
performance control.

Our memory generators have been tested on eight different board
configurations, alongside extensive validation against recorded NVIDIA
driver transitions.

An interesting aspect of this project is how it was developed.

I'm not a software engineer, and I can't write code myself. 100% of the
new code was generated by AI. I define research objectives, formulate
hypotheses, design experiments and make technical decisions.

AI has also been instrumental in analyzing hardware traces, investigating
register behavior, developing tests, validating results and diagnosing
failures.

The research is based entirely on hardware observations, VBIOS data and
publicly available sources, without disassembling NVIDIA's proprietary
software.

Throughout this project, we've met people who still actively use Fermi
GPUs in their laptops and desktops and are willing to contribute their
time and hardware to improve Linux support.

There are still challenges to address, including display behavior during
memory reclocking with multiple active monitors.

I'd like to explore how this work could benefit Nouveau and eventually
find its way upstream.

Would you be interested in collaborating on this? What would be the most
appropriate approach, considering both the technical challenges and the
AI-generated implementation?

We're happy to share our findings, experimental methods, test results
and implementation.

Project and research documentation:
https://github.com/xnderv/nouveau-fix

Hardware results:
https://github.com/xnderv/nouveau-fix/blob/main/docs/fermi-results.md

Thanks,
Alex
