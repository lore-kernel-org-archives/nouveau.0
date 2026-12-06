Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C7C606A322
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 08:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BhQtwoth
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 1C11E10E90A;
	Sun,  6 Dec 2026 08:31:55 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 039E64048C;
	Sun, 06 Dec 2026 08:31:50 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796545909;
 b=JmrdONwgc8gmMVchLKPEdaHN2O9CSitVriT1R9mZ/UTnwUY09MmHhwqhgfMiqLwU8vpco
 Npq7RgwLlTAK3UTwSI6wwQ8tQHnwyped0FaZf8LdVJdd7GH5qB80Cln6V1RCmbftz/m809a
 VexzBYzj708pZ1MDAQci5wlCivQ04LKzo1DZTpipPXME5Q4ipdFt7oybKTsZiUiQkneg359
 Gweq/gEree4Pbt60TSiWjEBJxEnzTZPvke+yLv5qwQBiZxUJ9cjsRQVxLgQt8eqSxs4FrCR
 Gsa/Q84+Ud4FuLDsKin34CNMIV6w/HCpsJIMgYYjjmderEkRbcP+PEVrAYhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796545909; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=Jcz01ibZ4/PPxBgIgynbDMQZlpbrDPnsP6Cez7K3Gec=;
 b=s8Q1d2e9yUNave0fOnE3iUeJizBxI8wByhKmMlcHnQmGvc76nMQ6Qb/KwKe/OUziBY/hQ
 5++bzoI0CQZZ9oNKHn7TuOzonbqjt/jTjKDyGorB/YvDMOhzkT8sl8zu2TuzBz8i+ZkXk9/
 PJrcmUFLCOlFgoqRyTg73Ej+JjNbmRH3rwA/33N7NRS44iToGYRplTjh6Ay2f7YcaYrPmaS
 FCy/w9UvKhwxKVGN31owHqLeG/FgHYAeBNW/Vo0hlFchS78mKggi+2tgYi0fRnHYOVaBBNz
 BIiI7fnlATVYSgzHu2RCsEZ1W5kuZ+wxVGpVFrXN0xszPW28ZELxoQDbSsEQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 9B18C4008E
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 08:31:47 +0000 (UTC)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com
 [74.125.82.174])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 732D510E8C5
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 08:31:42 +0000 (UTC)
Received: by mail-dy1-f174.google.com with SMTP id
 5a478bee46e88-38747f42472so3818364eec.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 00:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545902; x=1797150702;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jcz01ibZ4/PPxBgIgynbDMQZlpbrDPnsP6Cez7K3Gec=;
        b=BhQtwothOA9XvRs7QnwyVN7bPamDbIrS5URTwHl/Vdnx5BX2DzujPZLrWKeWDmdDKh
         LlTZ1ljA1/tKyUwMpuJxZdjRhrBsZL1blpJqedkn+LdempK4tmIJ2nBTTcUF+C0erfY6
         igWmWWantEI95EU+9yE0xL9f+dDyhdFntE3pFdXpZNtsJF6vITd1G7sl9On0bkr1bFx0
         TacH8qQ7vPMPAunr5ZueBQ3ji/7qOZXMWCTMyw+Yn4z5KtXGpLpvznJGCEPgRpjRIsYN
         A3bqECrfiJPmBa3fj4smhXglm0nIqiqXX67fGsv3Y947UXFN06n3b3Q6qXrcbMNcVdQ6
         xb+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545902; x=1797150702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jcz01ibZ4/PPxBgIgynbDMQZlpbrDPnsP6Cez7K3Gec=;
        b=1dDhwNo8bJzn+j8/DMXo7X0CslyoiDGyuqlq+sEQGXHCZAH50Zn+rymr2/Ou8Mx5iU
         MJbeT1lYehfId0kH7ZHYU19ymn/kYi9cDJLifg1KHvRSDZmft+NQyHNW2EvGGiufGGj3
         3/+zI2kcrPSJUXTbVJ1JwsVjMBZUbxmxjMrnRD4cbkXYU5sX3sN8rm3PmEd+SI/jJzr8
         z7bMuDF3hPNF1kUoLtfSFUbIMy/ntgm6b8KccebNDvyvj6SImmAUyHgrUnxXpWIQxBDL
         8cLX5XlKFJUOJifHIWSGdNj/sBN1rmERJh52ZdcmpkCLcDQgeKM/8F56RyVHTt6Y4/jX
         hKUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFxSVjaOQYyClks7HjLcV7bzGotJxTKtbZkEvsuvtoPX2RabYAcHQ3yhpNKtEiEVYMwtn54/MeE@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFYZgfLuFrY+u3fu39+PNUCrANy8O53sV7ss2MIaONZKOfn4kPL
	97FzMAhbkc/RYxSHj2EoU1k4bU8EZr4I034PcKgAmmbPwMXwmZWl4bl7
X-Gm-Gg: AZFdTZddMfZaUTY04rqY5oPa4F1ER7SvZV0F7yD9YGdkoFM/QJvg00lP2xY/hrxDn8u
	geNL7nv+tgAsL4AOf7ra0l9/ZG3dWX8XJd1S26MNvJo0/sB5Ox6MCPWDNkfrB4ryj9OOeTnr/ms
	oMAPhXY7/BDU4NgMGFUxqawB/Qq7dhFOKLuvpfNkzeDobm6xvSWKCK1ULL+RxAyvOvYx2QamGrm
	MH1RgQxyCAn96XfQ4MadQoZMOKhcXDP3Ld5saj/kmcJIktm2e4lGOiBW3HUN80DIVciIyM4RWPt
	+iRLefU5HV5efAJ9RvUqnoy0iiCsK8pEqrJzyGxEP9T9z5G2di0oaqczw7ZUyzAi3hWvG3TYrms
	zDBAabMjio5jgBmg8GcnltEnhZRpReGl+KEcdlH4RIU3LGgZZHfuhNQg60ujB+SI2wGxt9js3f1
	rtWWQWmR90HXw1ilq9JHun4wFzsUL3VLkrKCVsIW9V3dsN66ifOo4P15ovcZTuz30gl93eybwGJ
	J2qthPfr37i8h6LHP1iqNgNCZgdPqdq5s2Dt5IrSbz7QITmdMRY8VuQCZnSiYkRvXqF0iWXQbs0
	QItkMx46E1B/Q9NSq1WTziGf4yQYndnn0Aq6iUvNVC5kwdGhxpC0Z4sxI84=
X-Received: by 2002:a05:7300:ce8f:b0:384:df31:6a07 with SMTP id
 5a478bee46e88-387521d41a6mr7175685eec.30.1796545901514;
        Sun, 06 Dec 2026 00:31:41 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875226fa94sm26304932eec.29.2026.12.06.00.31.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:31:41 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v2 0/2] drm/nouveau/dispnv50: read back inherited firmware
 head mode timings
Date: Sun,  6 Dec 2026 05:31:32 -0300
Message-ID: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205172532.6461-1-muniquefeitoz4@gmail.com>
References: <20261205172532.6461-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 2CQ3LZOOBJ2WKV2HLVH33FQWAETJMHDO
X-Message-ID-Hash: 2CQ3LZOOBJ2WKV2HLVH33FQWAETJMHDO
X-MailFrom: muniquefeitoz4@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Munique Feitoza <muniquefeitoz4@gmail.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/2CQ3LZOOBJ2WKV2HLVH33FQWAETJMHDO/>
Archived-At: 
 <https://lore.freedesktop.org/20261206083134.6503-1-muniquefeitoz4@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Instead of guarding against crtc_clock == 0 in
nv50_disp_atomic_commit_tail() (v1), v2 reads back the actual hardware
head timings and pixel clock via a new NVIF_HEAD_V0_STATE method during
probe so inherited firmware heads start with valid mode and vblank
state (tested on GF108).

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 45 +++++++++++++++++++
 drivers/gpu/drm/nouveau/include/nvif/head.h   | 13 ++++++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h | 17 +++++++
 drivers/gpu/drm/nouveau/nvif/head.c           | 24 ++++++++++
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  | 25 +++++++++++
 5 files changed, 124 insertions(+)

-- 
2.56.1

