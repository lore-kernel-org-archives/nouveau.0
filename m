Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3CD606A31A
	for <nouveau@archiver.kernel.org>; Tue,  1 Dec 2026 21:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=aypKG7Qg;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=EMBLVRMg
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 12E5410FDAA;
	Tue,  1 Dec 2026 21:59:02 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id EEE2040482;
	Tue, 01 Dec 2026 21:58:51 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796162331;
 b=mFXcZ6g8esk+Q9EyR4wuUH0Mi7Iaoy6bynAmCtBKobZLy6oXYbcySrLyIEmgBqZAOj/th
 ta/AVPJiSi7HuVbcvgn8TFe/fenKVsolXymfLAQXImhJhFSQKrEx8Hffla6KLmN8ZD0mp7/
 Go0EITKs9bV/gcxj8/0t0sZyTap+H5R42dQSoyLI/KtFMUnWafsIa/mJW1iKnESaCgwAkhL
 HO+WQluyeq0NfvfFOQKVgIjsMKzSXY+JZfijCqzpFSLDbqyWgDoPxHICk/dba4ZkhfuGS0c
 KnMMCM3TU3DjYFDQS/Iy+G3h+Stmxl09+F6+rB8wDCsWcrpaJkezyTVp0sag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796162331; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=l0nyL4eTxUEHX1nhXbFQ6muOgvCcZAFr2KK3iKjtDU0=;
 b=Lbblvxr8I5eMod63kmexV6bU7j3TqxGBuxBd8fWET1obBwGzuHYM/vFNSYioMVO+cR1IM
 7I4RgR50KQ8xPm/GWymWeJG4EtqFRsHsEnJ8qQzLvkB3GAF5HzUtSumw4/2bT0rk8K1TwWB
 0zEQP6vjLox9g4cGp295BfMZr5GhscTJaaxSc5Qn3w4fPgLq5Ml1g2kGaRqytwid3BoQjJX
 6F7G+OLsz4KnPVMfRffsibthksFGpAA9gFh48z6RUyxWw4ul9qKwfwQ7WcynoAVExJQVQH/
 WIHTGOGqw49qhQAPQXd5O0O1VCVREAGpv9nQ/73ybD1Ye2rCA6/0K7dQC9Zw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail header.d=maintainer.cc;
 arc=none;
 dmarc=fail header.from=maintainer.cc policy.dmarc=reject
Authentication-Results: mail.freedesktop.org;
 dkim=fail header.d=maintainer.cc; arc=none (Message is not ARC signed);
 dmarc=fail (Used From Domain Record) header.from=maintainer.cc
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 3010340397
	for <nouveau@lists.freedesktop.org>; Tue, 01 Dec 2026 21:58:49 +0000 (UTC)
X-Greylist: delayed 338 seconds by postgrey-1.36 at gabe;
 Tue, 01 Dec 2026 21:58:39 UTC
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 10D4E10FD94
	for <nouveau@lists.freedesktop.org>; Tue,  1 Dec 2026 21:58:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=fe-54a0ea1b23; t=1796162318;
 bh=l0nyL4eTxUEHX1nhXbFQ6muOgvCcZAFr2KK3iKjtDU0=;
 b=aypKG7Qg2wX87ifDkF3sE5QmWpLYmXdjdaGpKgrBdpkytuxy7gCPmsKSCk5Epovt3T81RxhGT
 wpxnh16MNTaLhzVk45dbUgBO1DYV+PVIFMvvstfaC3XJaD1xruGBJPXYgFLTdJchfuKGBn3ihgW
 g71s8NattAjHUMXB5entOxc=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=default; t=1796162318;
 bh=l0nyL4eTxUEHX1nhXbFQ6muOgvCcZAFr2KK3iKjtDU0=;
 b=EMBLVRMgVLAf27qYvtmfYZAJSnVN/Et9yoEKj+r9ah3EdI5xP4qy9bp2nK5nP8F3cXKIJpWtH
 lQRgADif0263NkfIgsEt1qiPKKF+fUbuB3uGrGs18aVvDIZQFgTjejLuHDOOk4G74LgPPG2Osfs
 rYP6Fl8NpQW9IjtPOiCJpEQ=
CFBL-Feedback-ID: 6b0f4184cd02cb9900ce9f92:8666a0e1fe3efc14276f31be547aa16e
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0f4184cd02cb9900ce9f92
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 121.127.44.66
X-Forward-Email-Version: 2.19.42
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Lyude Paul <lyude.paul@maintainer.cc>
To: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] .mailmap: Add aliases for my many identities over the
 ages
Date: Tue,  1 Dec 2026 16:51:40 -0500
Message-ID: <20261201215148.535215-2-lyude.paul@maintainer.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201215148.535215-1-lyude.paul@maintainer.cc>
References: <20261201215148.535215-1-lyude.paul@maintainer.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: CSR6A4LNDQNPMAVNUSAQYQBZQINQZ6L5
X-Message-ID-Hash: CSR6A4LNDQNPMAVNUSAQYQBZQINQZ6L5
X-MailFrom: SRS0=072c=JV=maintainer.cc=lyude.paul@fe-bounces.maintainer.cc
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: nouveau@lists.freedesktop.org, Eugen Hristev <ehristev@kernel.org>,
 =?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
 Jakub Kicinski <kuba@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 Alice Mikityanska <alice.kernel@fastmail.im>,
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
 Lyude Paul <lyude.paul@maintainer.cc>, Chuck Lever <cel@kernel.org>,
 Michael Grzeschik <mgr@kernel.org>, Alexander Sverdlin <alex@sverdlin.org>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/CSR6A4LNDQNPMAVNUSAQYQBZQINQZ6L5/>
Archived-At: 
 <https://lore.freedesktop.org/20261201215148.535215-2-lyude.paul@maintainer.cc/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Somehow in over a decade of working on the kernel, I never noticed there
was such thing as a .mailmap file! Since this got pointed out to me after
updating my name in the MAINTAINERS file, let's update .mailmap with all of
the aliases/deadnames I've used over the ages.

Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>
---
 .mailmap | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/.mailmap b/.mailmap
index 32fd712cc8997..8a100814f598f 100644
--- a/.mailmap
+++ b/.mailmap
@@ -591,6 +591,12 @@ Lucas De Marchi <demarchi@kernel.org> <lucas.demarchi@intel.com>
 Lukasz Luba <lukasz.luba@arm.com> <l.luba@partner.samsung.com>
 Luo Jie <jie.luo@oss.qualcomm.com> <luoj@codeaurora.org>
 Luo Jie <jie.luo@oss.qualcomm.com> <quic_luoj@quicinc.com>
+Lyude Paul <lyude.paul@maintainer.cc> Lyude <cpaul@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> <lyude@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> Lyude <lyude@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> Lyude Paul <thatslyude@gmail.com>
+Lyude Paul <lyude.paul@maintainer.cc> Stephen Chandler Paul <cpaul@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> Stephen Chandler Paul <thatslyude@gmail.com>
 Maciej W. Rozycki <macro@mips.com> <macro@imgtec.com>
 Maciej W. Rozycki <macro@orcam.me.uk> <macro@linux-mips.org>
 Maharaja Kennadyrajan <quic_mkenna@quicinc.com> <mkenna@codeaurora.org>
-- 
2.56.1

