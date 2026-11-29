Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E376D606A31C
	for <nouveau@archiver.kernel.org>; Sun, 29 Nov 2026 16:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o1NvU1gW
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id CEEE410EC43;
	Sun, 29 Nov 2026 16:50:22 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id C49C24047C;
	Sun, 29 Nov 2026 16:50:17 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1795971017;
 b=SAG6zWm/fJyaPcXFAYvrcGcJOaZjA9pxdpRofDko4rWyNbp81XTNpuxKq8YyFJLEAJ3Wc
 siuCZZyNcEdCM2rufYPqkk3Ef9ZyAGxpxkqUZkZiw/IOwVDPP3Tpt5RowsbPbHRt9xQVdln
 Ddj6/2POjbKamCEVe0jhB7p63jRM8GNTJfeCVIKGUpFdc9+pOcaQr/vJ5VhX3WSFfZU7TlT
 YcwkmZ4J+BtEMitKY6Lnc0e7wtrKiKW1jTJavEHDR9kmVBHW5/QYPvII4OmfJ2BK5/LYN29
 hj00nArNLPnkWe7A8dpapCTCjpT77biH2OQcQLUlSoDWmqc6qKxErAAUE36A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1795971017; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=e3vqGzVoTMFJdXL2/Lpg+sGLjdaUvUH0KYu/fFOHmAc=;
 b=H0obdql2Xfo8OKXqcPmz9G9PgaXTFvs7tSnEVOfteLVx1qpfpaB0Vh9GHKQSEgnmjiJQH
 WLDeK/RAE+zbCccmt7vypiOT+3pU6AtFXE9V9Hhp7evUn+qOaENbPu6DPrIJdIKK/JLy+mE
 EnOILn1sYqzu0xFAqLzkBvYm6ybcovK1qYJQ1X0H95U8cX06JkJgUjWKBlyN/o+ORBqLgcu
 KL/uLiSYWMkRVGA3WF90ErgWaogz6iKEU6dRevhZrVNn8g7L9whjUvxsORusH9Z6diMyUM3
 gE3Csr6hoHR5P1ul4kkpn7tQgcfPOKwYdRJDbO6uj/QQwq/u1XN6Z/Jrr3SQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 87A1F4015C
	for <nouveau@lists.freedesktop.org>; Sun, 29 Nov 2026 16:32:33 +0000 (UTC)
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com
 [74.125.224.49])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 81BC410E772
	for <nouveau@lists.freedesktop.org>; Sun, 29 Nov 2026 16:32:28 +0000 (UTC)
Received: by mail-yx1-f49.google.com with SMTP id
 956f58d0204a3-67db1f6f50eso9875458d50.0
        for <nouveau@lists.freedesktop.org>;
 Sun, 29 Nov 2026 08:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795969947; x=1796574747;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e3vqGzVoTMFJdXL2/Lpg+sGLjdaUvUH0KYu/fFOHmAc=;
        b=o1NvU1gW4h4xbvJads1gBR7zys3vsD7xKySPngMXNsxuMc2zjUuCvAe5tFjD7qdKJ8
         ZzZRn/aVsh9u+SUvdAZwACt4ebfHrLCommCXzVmMaMBdzbLAPzBj0iWrCVgeL3aitTr6
         keRRjftIxR+QoW3SgPQpTIw0QxZ0IISJV/q7CpwzHe7UXwz6+y2fNwE9qeBKi6gluW4v
         Vd6ep+WLbraCCLOEQA7Kw7AFqRSbKIymAujbp2AZfs5NFvPKjzFgJ/HI6ZsZG1QJojkY
         5/wgq4jStkHDPwGDbXgZDmbgTssMWPjgINHtXX+o8O1IIXDu9Vk+JSxeE/LOif0lTdZ1
         yGrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969947; x=1796574747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e3vqGzVoTMFJdXL2/Lpg+sGLjdaUvUH0KYu/fFOHmAc=;
        b=kL43VoET5JjWfL85dkawB6AF4yF5pZJOwKdRbk4nQtsyjpUskkMz1k10+Bsxkvip4W
         H0KIjScd1QHUqp5qUMP2oJHTLBA4UwXbXH616OrSC8M68qCgl0EZKf/H1ALnAES+YfiH
         LjLq6+HsGnx6/fvj5aMHASDC16lRffPHKc6RgMdtnUJ4EcjtUF41zl9+642lT1uk9B7K
         9JyR5U0o4cETDGzpJUncJFCouxhJSD4Sb08uUnoxHxUi3X9tQsXck76prkAP2uteJk0F
         C06ZSyibcB1Zqk1rX3AoQM974HqulUgJIpDQUJ85hqPt+oqYD7XoUQoDAjKk8te7bfXK
         mMBg==
X-Gm-Message-State: APuU4Z8pusGz3E3GlKjB/Cf3pPNtxMj4I1lB8QFaFRsFaT9r5TLNGV0I
	GPBnJa7PmwVr9Vnzc7tthIubxJSNF0iw58ZIaRE/Z6ExaSRi0Ny10SW0
X-Gm-Gg: AZFdTZeiFXDt4khxTXqa0IYxQbwGB1SFmaTQVbReylpaH8VaiDkrVUh5L1n1L3TpjKt
	0gX78pAXNsvZjNAr3LzWvUXESwmb+RsxL3VlQI6Jm20amxLwmln1+L/wpZyDoC21Op2suInGbEF
	uYzDTT6zEtiHPGKNp4ChDQj1GxOCkA3/lsoFOP4+YjWx8oxP6yyBytAyE6OElOO3yKZ6wzOTRdB
	nOL1m+VkdmlOd0qNkd/KsH/YG8LX8ghh/Uqb7dGmCRczog5N+WJPjjGp9vxKA2LZ0u9a61J+5dK
	H3eYvEfKLsCwHLNhxVTmRrcBTpOJeaflz7Mm1ArmrqQS7p6kJ49J81s6AVIlSP0n2s0/BJyiLua
	zo336ycd5qOWH4mMf/LijJLMTsSJIS3NMIbcn1L5HM0z7kHFFi/92i/HtkSDSbe2OUuIfCqZOyc
	LzRR3RPtYhiQ692VQKXGG19WX6EEYfC6pYrKGWRMH4bw/bP1OyM6KwwuEV7VvWYCN/CrgNpyvSd
	QHxlNTTcVrq6WkqiL30vHeY72HFpg8zdN9vUnZEuPO4LgP8fuw7hd8O1+IFQfzsdejDcdID4P1T
	vIeHLyUcuiJ8rx55sYZUq2ezQj+HbH+UeXohL3d8Dxf576DlU3QDmmXc6/J9DQf884HIu8boYEe
	IuOTsU4/PVddE6kOELQOK8HPSyqWPLogj/aD61b2FYXt5Nz+m
X-Received: by 2002:a05:690e:4849:b0:67d:bd5a:cf4a with SMTP id
 956f58d0204a3-67df42d0aa2mr8072196d50.5.1795969947108;
        Sun, 29 Nov 2026 08:32:27 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net.
 [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df33b8352sm13719654d50.21.2026.11.29.08.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:32:26 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Subject: Re: [BUG] drm/nouveau: headless un-POSTed GP104 skips DEVINIT
 (nvkm_devinit_disable returns 0) and wraps VRAM heap in gp102_ram_new()
Date: Sun, 29 Nov 2026 11:32:23 -0500
Message-ID: <20261129163223.328088-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179594955210.39675.16344785212874947048@gmail.com>
References: <179594955210.39675.16344785212874947048@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailFrom: felipe.infante.de.castro@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: QKWZSUQOEKL4KDKFH6W23OOAGVHMLNBL
X-Message-ID-Hash: QKWZSUQOEKL4KDKFH6W23OOAGVHMLNBL
X-Mailman-Approved-At: Sun, 29 Nov 2026 16:50:16 +0000
CC: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/QKWZSUQOEKL4KDKFH6W23OOAGVHMLNBL/>
Archived-At: 
 <https://lore.freedesktop.org/20261129163223.328088-1-felipe.infante.de.castro@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A correction to my own report, before anyone spends time on it.

Point 1 is already changed in mainline. I read Linux 7.3.6, where
gf100_devinit_preinit() tests the return value of
nvkm_devinit_disable(). Today's mainline (4f069ab1e) tests
device->disp there instead, so the guard no longer depends on that
return value. I have not tested the mainline version on this card.
7.3.y does not have the change.

Point 2 stands as far as I can see: gp102_ram_new() in mainline still
computes (size - rsvd_head - rsvd_tail) with a size that read 0 on
this card.

Sorry for the noise on point 1. I can send a patch for point 2, and
can test a 7.3.y backport of the gf100_devinit_preinit() change on the
card if that is useful.

Felipe
