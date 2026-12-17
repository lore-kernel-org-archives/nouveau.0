Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90D6606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 06:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b=FWqoSR8R
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C1903112D0F;
	Thu, 17 Dec 2026 06:46:15 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 97CC640664;
	Thu, 17 Dec 2026 06:46:10 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797489970;
 b=SDdOUiuuK85owVWCvfZQ4nFCK5ZaIl2paEL443X2gBbK3ylaY+IUW/TaQpFfEvUETQS7W
 STtoxUYR/2ATlKuYYIM1mKVbRM7idTfwHAfcf/0ne2OZzEbe6XQ5WVW1b17X4aDv4LvOhSV
 gu0gc6il3vYfGyRT1IIm0BZpWVl8JpVAsT/dGTNDjg21zr5gt2QpKiN+k/8XOBxeiQuKv2G
 aC5+6H84g/T9pkL30XQ3aZFANWu0I8gP2nGbR1weWlI1WOiV9NUKtVs6T7Vme8HbANvQEJn
 8B/2wOnp6KLIU1JJOsceEKt8cT3gSQUD22bvrlaajK0o68eydLtGO2yLP7kA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797489970; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=0+p2tf2zppm4UWxMg214kAwkqgJSzrju3+ESDhyiY5M=;
 b=ZLJOxYT+8etPZzm1s/gK0cRehHSP4FOujJT0ZPlulPO/wsAE4OJtHCvffZVAQ7oLG/5BO
 GpDk28XIt/ZBVdfEbbhWvKfaxtrRxvHmr9DZ/wfn3wMIo/lkIYUcgcQalZW3EmnMIZyzvhR
 m7NLs1hM/TctHLpeysINjWdKwpoTwl4+XEd/Zo6TJV+HYkSgDg4So1TNvZvtPDf2ZbVpwPe
 gkFqFbRYdtdii12dvkb6Jt2+fgcmJ94tIUCi3XvfWBjXg3/3HB2+rl+yexRGEgQDTxedHyR
 3q8DnElN53bx7zAHjcQSGrm2ZB0LYMb2OdgzLzcJykzV9KZHZBQ6j/BC0tGQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=yandex.com;
 arc=none;
 dmarc=pass header.from=yandex.com policy.dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=yandex.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=yandex.com policy.dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id D39A9403C3
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 06:46:07 +0000 (UTC)
Received: from forward204d.mail.yandex.net (forward204d.mail.yandex.net
 [178.154.239.217])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9872510E1A6
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 06:46:02 +0000 (UTC)
Received: from forward501d.mail.yandex.net (forward501d.mail.yandex.net
 [IPv6:2a02:6b8:c41:1300:1:45:d181:d501])
	by forward204d.mail.yandex.net (postfix) with ESMTPS id 693E580FE5
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 09:46:00 +0300 (MSK)
Received: from mail-nwsmtp-smtp-production-main-94
 (mail-nwsmtp-smtp-production-main-94.yp-c.yandex.net)
	by forward501d.mail.yandex.net (postfix) with ESMTPS id 4440780D05
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 09:45:57 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-94 with ESMTPSA id
 ojTuFe9gDW20-OYTTKUwW;
	Thu, 17 Dec 2026 09:45:56 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.com; s=mail;
	t=1797489956; bh=0+p2tf2zppm4UWxMg214kAwkqgJSzrju3+ESDhyiY5M=;
	h=In-Reply-To:Message-ID:Date:Subject:References:To:From;
	b=FWqoSR8RJwgJ+zS9Hqxot7RlOItTcsbER/FJTEMqdsB8cFPOVlbFhO7uj2p8jjk2I
	 +BkADiijJs1E5/3Tc7ICSVuFKjQnTK5FQMtYh16/e8/ZDDiKgC61NiLIVbe8SFwU7I
	 aLpwgp5vAybkqOUJBevS5cwt3lLiVJwan+/G5W7w=
From: Alex <xnderv@yandex.com>
To: nouveau@lists.freedesktop.org
Subject: Re: [RFC] Fermi (GF11x) reclocking: a model of the NVIDIA driver's
 clock management, a lab nouveau module,
 and a call for NVIDIA 390 traces from GDDR5 cards
Date: Thu, 17 Dec 2026 09:45:49 +0300
Message-ID: <20261217064550.70440-1-xnderv@yandex.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261028185052.54427-1-xnderv@yandex.com>
References: <20261028185052.54427-1-xnderv@yandex.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID-Hash: KIDNVBUP7LBAWSDMGCVZOEEAQXIUF5IG
X-Message-ID-Hash: KIDNVBUP7LBAWSDMGCVZOEEAQXIUF5IG
X-MailFrom: xnderv@yandex.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/KIDNVBUP7LBAWSDMGCVZOEEAQXIUF5IG/>
Archived-At: 
 <https://lore.freedesktop.org/20261217064550.70440-1-xnderv@yandex.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

A quick update on our Fermi reclocking project.

Thanks to Martin, Ilia, Frédéric and everyone who contributed traces and
hardware testing, we now have automatic core and memory reclocking for
Fermi, with DDR3 and GDDR5 script generation directly from the VBIOS.

Generated memory transitions have been successfully tested on eight
different board configurations. We also validated our generators against
hundreds of recorded NVIDIA transitions, with very encouraging results.

The driver is still experimental, but you're welcome to try it. No prior
NVIDIA recording is required.

We'd particularly appreciate additional hardware tests and NVIDIA traces
from GF100 owners.

Results, source code and testing instructions:
https://github.com/xnderv/nouveau-fix

Thanks again for making this possible!

Alex
