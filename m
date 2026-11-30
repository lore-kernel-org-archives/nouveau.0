Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C88FE606A31C
	for <nouveau@archiver.kernel.org>; Mon, 30 Nov 2026 12:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=mary.zone header.i=@mary.zone header.a=rsa-sha256 header.s=key1 header.b=jgNkRUqT
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id AE3F610EFBD;
	Mon, 30 Nov 2026 12:32:42 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 2693E40513;
	Mon, 30 Nov 2026 12:32:28 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796041947;
 b=rXGWy6SgyY4LHW0hAf0LbdGlo/bCyIhzEcnC+jeGIMT8AjxROva06rqAtkKGkcKU82iB7
 kSy3cnJQhBIOiGW+8+2ADnsSMND/SjOhuJkKrYXjH/IylxZpj/vRd3lvxLox80TCuB2By5h
 C/yAu6EqE9Ivw1VmoI9LrFNTBOQcQfVDSgd+3knrT5My2VKCvE+JzJEMBoVjeoqHQHaIU55
 Drydn1BXgTfz+MrFC6Lomt3ChCYykLgFizqxBbdNcr3qQtFX8A2fc4/AhGIE2Z094b1cdA4
 mBg7VxNr8h9NnAIFnM/aIprxHv4gMV+KxGBOP/N6Kxlcmv531mOipoj0BPPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796041947; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=HRHBBGckELnDSRneAKS4d999/Jnhc1hx9UgzR2Z84Cs=;
 b=AWbFQKxFcLNMiXKiMeEhvavey4ECk/gP0Hdek0PP9O59ky5fhKwqW0hsanIHREoRV0Eqx
 kgpv4EgEs+VZRrwiD94QJ00cM0NHXEK2YKGEmnoF/kNL9L/P8GQ2O32w8K2EkwXN3auWac1
 CvLDrnjZILZFWPYFngjWZXMPBsyoPXH2b8/kITRhxM0ZzKs+uVgKsOijuGhIQdlL+QWRXZo
 iYuQ+iErxjgpGiW97bkHicsnFsiFTP26aX9JEf+mGXbBhVxSARkpcc8wKyOvVzmwHdZqpJs
 zm70B0MAMs2g4mt1b7TejnRjoDzZwVILewr/g8UsS3Ji5kNThW8gb5s3Gltg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail header.d=mary.zone;
 arc=none;
 dmarc=fail header.from=mary.zone policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=fail header.d=mary.zone;
 arc=none (Message is not ARC signed);
 dmarc=fail (Used From Domain Record) header.from=mary.zone
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 1518540382
	for <nouveau@lists.freedesktop.org>; Mon, 30 Nov 2026 12:32:25 +0000 (UTC)
Received: from mta0.migadu.com (out-1.mta0.migadu.com [91.218.175.1])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B88B110EF7C
	for <nouveau@lists.freedesktop.org>; Mon, 30 Nov 2026 12:32:19 +0000 (UTC)
X-Envelope-To: nouveau@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=Fh4YkUgloKBF0lA7LdWR6HfwI8SXbldPfo3J6DdcvNM=;
 c=simple/simple; d=mary.zone;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796041936; v=1; x=1796646736;
 b=jgNkRUqTgKei+o6DQpdW7Fq2l5lKJpbkDKA43gOYWs9zT1Fvq96ebxHMDQR/5l46iTqwKyOS
 8GxTRdzECijxD1z2ntXSMtgzwGAhc1EW8q7moRmzMVL9pydobtUHZHsD5gJRjv9iCK329LHO1fy
 rU+j8HZdIbrnGGVGzyAY3zlz7KDQDQ4O9SPurSE+344ILWAvBNyuJ4H55+9dIDIovCMoIC+AioV
 EKErolpbdQh0YvYZZQaPkmL2yK48QMGRRxUhKzU6zgq3HPVeOJZZaSWupguOogpS4X5cTjZCBDo
 no68i3wJj88As63gd7PfXgf/maOi3iVpzBIO9FrHZAf3Q==
X-Envelope-To: nouveau@lists.freedesktop.org
Received: by mta12.migadu.com with ESMTPS id 03dba98bf0d43601;
	Mon, 30 Nov 2026 12:26:10 +0000
X-Mizu-Trace-ID: 03dba98bf0d43601
X-Migadu-Flow: FLOW_OUT
From: Mary Guillemard <mary@mary.zone>
Subject: [PATCH 0/3] drm/nouveau: Support larger GPFIFO ring buffer size on
 Maxwell+
Date: Mon, 30 Nov 2026 13:26:09 +0100
Message-Id: <20261130-nouveau-gpfifo-increase-v1-0-80aa3e2db253@mary.zone>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AtLTUXKV0MZgfO5tEEpSCe
 PdC3wHeic7m7IhyovHw7rUgyjgIlo+VleoJUTCF6RHGMGup+0Hbdd2y56pelkbr1GQ3zva8M6e
 EQbA1Zv/+59f7un6kw0PraQAAAA==
X-Change-ID: 20260109-nouveau-gpfifo-increase-da3e9a85efdd
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
X-Mailer: b4 0.14.3
Message-ID-Hash: 75ITUTUPEAP5V7RM3ZDL6BA3QXU5NEPU
X-Message-ID-Hash: 75ITUTUPEAP5V7RM3ZDL6BA3QXU5NEPU
X-MailFrom: mary@mary.zone
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Mary Guillemard <mary@mary.zone>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/75ITUTUPEAP5V7RM3ZDL6BA3QXU5NEPU/>
Archived-At: 
 <https://lore.freedesktop.org/20261130-nouveau-gpfifo-increase-v1-0-80aa3e2db253@mary.zone/>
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series increases the limit of the GPFIFO ring buffer to 32768
entries on Maxwell and later.

This allows up to 16382 entries to be used by userspace instead of
the previously 510 entries and should help having more pushbuffers in
flight.

Signed-off-by: Mary Guillemard <mary@mary.zone>
---
Mary Guillemard (3):
      drm/nouveau/chan: Store channel allocation details in nouveau_channel
      drm/nouveau: Unify GPFIFO ring buffer max count query
      drm/nouveau: Increase GPFIFO ring buffer size on Maxwell+

 drivers/gpu/drm/nouveau/nouveau_abi16.c | 37 +++++++++++++++++++++++++++------
 drivers/gpu/drm/nouveau/nouveau_chan.c  | 23 ++++++++++++--------
 drivers/gpu/drm/nouveau/nouveau_chan.h  | 19 +++++++++++++++++
 drivers/gpu/drm/nouveau/nouveau_dma.h   |  3 ---
 4 files changed, 64 insertions(+), 18 deletions(-)
---
base-commit: a3146757147e62a0385ec22d3b9006a46f9d888a
change-id: 20260109-nouveau-gpfifo-increase-da3e9a85efdd

Best regards,
-- 
Mary Guillemard <mary@mary.zone>

