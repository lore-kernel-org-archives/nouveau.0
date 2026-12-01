Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9BD606A325
	for <nouveau@archiver.kernel.org>; Tue,  1 Dec 2026 22:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=Yfgl87cg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=ND57cAA3
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A8E9310FDC7;
	Tue,  1 Dec 2026 22:00:13 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 871B3404BB;
	Tue, 01 Dec 2026 22:00:03 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796162403;
 b=NQ4GfdkGz2vNkmSeAqIcC7sIukjieMJPyhaJJl56UFgK5GZtGbgI+4/BlYVGeFQUQcxyP
 KBpe8VlDe/A1gph9hZiQCw0LR2kzEx/0veA4smUST9SfMF5u98imOLghxM4lp3wmDi+VlM1
 c1bMXJCa9stiOaeH5SrEIPQGCrW/BBVFIdrNuba7lHU/xa+r/jvJ1fg3GMiCCputGGJEcOa
 HauTXNjj7zG4HDK5nXypvVaQCRvdZ6/ml2SVRrRRe/PF1ftiPXyMbCmTIvfVWbLbYSxdpD4
 edTWKocLpuKUgW6W72AOBwn+QFjBcrAvR8wlLWkq2BpaXhIYO4VVtGYTZ3gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796162403; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=dZZzi8iAsxAGGd4w9I/tGm1nbqYcEPwg4wEAUWONY0I=;
 b=cY/YWwhdPd3m2U2mgiAJS9q/WSdkqvvtft7auKJUrE0GIBLcmET8DphtB6du8KIbyUU6u
 8h/gr0foRDMPuoP7Y3XuwIixXjUJTngSUU8hkO1LnL59DK9JqcUcxB1m4Os0qDhaEpLtKmN
 hcm10tssKAsSzHF3QjJIwqn2oCPUe++TO3Z40iQxSTtQGQeLzzrWZUIE8C1oByVyLTIZHcE
 y0okhyx/0OLHm8qDd6uRD1Ba0DWfI2Pt9u09bzyTPTwNuQNKzLDv6ETInlBMcVuuWIJmCCx
 7ouRjuuwQsxIKzfLTY4IcKvx7cUk/OzPnDJpFbspOJpni18cK6zIuDzd6fOA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc;
 arc=none;
 dmarc=pass header.from=maintainer.cc policy.dmarc=reject
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=maintainer.cc; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=maintainer.cc
 policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 7136540397
	for <nouveau@lists.freedesktop.org>; Tue, 01 Dec 2026 21:59:59 +0000 (UTC)
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.73])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5E50D10E3FA
	for <nouveau@lists.freedesktop.org>; Tue,  1 Dec 2026 21:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23;
 t=1796162388; bh=dZZzi8iAsxAGGd4w9I/tGm1nbqYcEPwg4wEAUWONY0I=;
 b=Yfgl87cgOAVAa22Gztt+cB24PzbOSEFInWe+5hlrATmfwNB2VIHQBhSXvC/ezXj9w4zUyMT2q
 UYZiVI4igGep5EaeV+XtcquGA6FAYvkPpr8YFpvLic9c337kwALrzxo7YW2ib9THQ6SGQhZz7EE
 5IvQ4LBa+kNKcSdSYSoHbpY=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1796162388; bh=dZZzi8iAsxAGGd4w9I/tGm1nbqYcEPwg4wEAUWONY0I=;
 b=ND57cAA3RNhquSBM3fvgYv7mT2jvkmY8anstAYDsc/42C9miMIgH+WhhYjjC+Lcjc2lQdTHme
 3jWZ+D8P55/hoIxSgV4TLR2ZcMJ6AmuS5iiPR6B0hzbQNJHfgQPNDTFVxu2Zvp8WTF96uxqEFjL
 tnhQsFxRsNcjGc7T1TF+07k=
CFBL-Feedback-ID: 6b0f4180cd02cb9900ce9f53:cf61055c73d05bdc07f5f4987177b3a1
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0f4180cd02cb9900ce9f53
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 121.127.44.73
X-Forward-Email-Version: 2.19.42
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Lyude Paul <lyude.paul@maintainer.cc>
To: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] .mailmap: Fix alphabetic sorting of Lance Yang
Date: Tue,  1 Dec 2026 16:51:39 -0500
Message-ID: <20261201215148.535215-1-lyude.paul@maintainer.cc>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: G4JJXL4NHQZBB7J3PQNDFAIKG2BNZ3CG
X-Message-ID-Hash: G4JJXL4NHQZBB7J3PQNDFAIKG2BNZ3CG
X-MailFrom: SRS0=072c=JV=maintainer.cc=lyude.paul@fe-bounces.maintainer.cc
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: nouveau@lists.freedesktop.org, Eugen Hristev <ehristev@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 Alice Mikityanska <alice.kernel@fastmail.im>,
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
 Lyude Paul <lyude.paul@maintainer.cc>, Chuck Lever <cel@kernel.org>,
 Michael Grzeschik <mgr@kernel.org>, Alexander Sverdlin <alex@sverdlin.org>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/G4JJXL4NHQZBB7J3PQNDFAIKG2BNZ3CG/>
Archived-At: 
 <https://lore.freedesktop.org/20261201215148.535215-1-lyude.paul@maintainer.cc/>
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

I went to go update .mailmap to add some aliases for my new email address,
and made the discovery that this name in particular doesn't actually seem
to be alphabetically sorted. Since I'm modifying this file anyway, let's
fix it while I'm here.

Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>
---
 .mailmap | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/.mailmap b/.mailmap
index 7fb33babc9312..32fd712cc8997 100644
--- a/.mailmap
+++ b/.mailmap
@@ -544,6 +544,8 @@ Kuniyuki Iwashima <kuniyu@google.com> <kuniyu@amazon.com>
 Kuniyuki Iwashima <kuniyu@google.com> <kuniyu@amazon.co.jp>
 Kuniyuki Iwashima <kuniyu@google.com> <kuni1840@gmail.com>
 Kuogee Hsieh <quic_khsieh@quicinc.com> <khsieh@codeaurora.org>
+Lance Yang <lance.yang@linux.dev> <ioworker0@gmail.com>
+Lance Yang <lance.yang@linux.dev> <mingzhe.yang@ly.com>
 Lee Jones <lee@kernel.org> <joneslee@google.com>
 Lee Jones <lee@kernel.org> <lee.jones@canonical.com>
 Lee Jones <lee@kernel.org> <lee.jones@linaro.org>
@@ -589,8 +591,6 @@ Lucas De Marchi <demarchi@kernel.org> <lucas.demarchi@intel.com>
 Lukasz Luba <lukasz.luba@arm.com> <l.luba@partner.samsung.com>
 Luo Jie <jie.luo@oss.qualcomm.com> <luoj@codeaurora.org>
 Luo Jie <jie.luo@oss.qualcomm.com> <quic_luoj@quicinc.com>
-Lance Yang <lance.yang@linux.dev> <ioworker0@gmail.com>
-Lance Yang <lance.yang@linux.dev> <mingzhe.yang@ly.com>
 Maciej W. Rozycki <macro@mips.com> <macro@imgtec.com>
 Maciej W. Rozycki <macro@orcam.me.uk> <macro@linux-mips.org>
 Maharaja Kennadyrajan <quic_mkenna@quicinc.com> <mkenna@codeaurora.org>

base-commit: 28f286b0dfa9610d4ee2447415e964e8bc603056
-- 
2.56.1

