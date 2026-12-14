Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 447CB606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 15:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=christoph.thielecke@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=XPU+7te/
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 2E3B51131CB;
	Thu, 17 Dec 2026 15:33:41 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 3023740664;
	Thu, 17 Dec 2026 15:33:36 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797521615;
 b=YKnaWTGBPxoxBETPcdfNWatfWVZxEayoe02g37P6r883xE+HCN1dqh/JF9k17pHYUbLWQ
 J20FAl4YqFL+py/y/xe/yA/GUMfMCJwMD/O9K0vCdrnLG5/se6n494211RNjbxMWghX6mqx
 ba6eV05q9Q0ZO19oK1ylIHTL2v4AIsUY6akdWCgVApZbYF/DS7huhXiJlQPKKVXG1Os+Qxk
 5WNoFMV2zNyR/6vekLHNplUFxDbM8mrkLjhDaPUp9Ce5TCwDbhuyOFAv8IihhmM01alXNmz
 AGkBlZ3jMu8nuPTzCc3jsw49PQ2NjcoBZ55B3sestGL3m6mA7+zs+lOdSj+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797521615; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=oAOnRhUyTf7S8nCy4uQ292ppZwHwZMP1QTLcPnWHOcs=;
 b=LIBP0+ZGAYoE+3v1AWGCpQgikizSOGlby1k6HI12mk5FDx/jwCBNiT40Ivw3lYrKvxVs5
 2CzUg1EzAPvQsFqOBHgWmWrrU8JAPwVyvv+3Y6e6QcOpOBcF+Zfl3bXbIAU4AMweinFOaTg
 xuXk6tbWiyC6O5IuY/69IVVPWmtV/+8839IOpXW5shZdqUj/EP4hPspDhKbjqMR1ax3L7Q3
 1Oz9qLK1aqFp1axGykTjQxa7S8PYxTH61qt61CNKq7r5VkLOAQ3XO3HwYQCtk+bTaYzw2Vf
 fNGyg17mwkHTRsxkX5vckMAqb5/nmkhIBmXlpCNgBFQ880Eg4cdsYqNApxnA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail header.d=gmx.de header.i=christoph.thielecke@gmx.de;
 arc=none;
 dmarc=fail header.from=gmx.de policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org;
 dkim=fail header.d=gmx.de header.i=christoph.thielecke@gmx.de;
 arc=none (Message is not ARC signed);
 dmarc=fail (Used From Domain Record) header.from=gmx.de
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 8AE0C401D5
	for <nouveau@lists.freedesktop.org>; Mon, 14 Dec 2026 09:39:50 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 13E1F10F3F5
	for <nouveau@lists.freedesktop.org>; Mon, 14 Dec 2026 09:39:44 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797241183;
 mf=PGNocmlzdG9waC50aGllbGVja2VAZ214LmRlPg==;
 rt=PG5vdXZlYXVAbGlzdHMuZnJlZWRlc2t0b3Aub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:sP15TqrRch8m3/rICvNH+6IKFIV2
   Bi2V6ZjW1fjWSoJk2Ai/DqMmvFsKE0AMGpUZ9Vle9i7CJNZxiD+8Gg3yOOaBFCJs00Peas5+76a
   Tzzi4ZqARVNnqyrOAUTJglBXAQH18r59WnzUVw8sG1i07GndMyviXWTpLcoFjnZcAFTQZKf6V09
   MIG/Euac3B4W9oe4J1ERlw0XFW80lnNueL7VmFhr7xuYIy75xbuvksMiPM1dWUpaNXkcgoqJevP
   27muR//kbaiw7BCx2uWc0oIzm4G6/Pqgrqcg2kE5Z6X5P+Hf8T8N/DEI7TUv+UzGruXOW6yIjHl
   AkGm8CcFrgrziQ==;
Message-Instance: m=1;
 h=sha256:
   a9Ntmz6wcmDF6/eWWPpCHVyAcKNv2+qKRCVT6j41ixI=:
   mcC877xrlZ/pdA/MpHNHpFc3ObmDg+aGi22vgWOI/p8=,
  sha512:
   zy/SoINUZ2jd8MaK9J/5ak6U/C+yKHn9IOcN8jz5hxcttcuoJ4HpVShL6ry9vM1FiFKsyHcrbs95l4GXk24lhw==:
   ITFr105cYC22UYesTemwuCDC01qp+7zWKO0MwdT9iQQu98dEv8nNb7AjE3lTx3t3RJvskP98rLPSmuEdH0H3UA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797241182; x=1797845982;
	i=christoph.thielecke@gmx.de;
	bh=oAOnRhUyTf7S8nCy4uQ292ppZwHwZMP1QTLcPnWHOcs=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=XPU+7te/u3gb6jv0lVPrt2kzx8XVmJuN8fxO4Q+xUNkE/Xhq7urPHWFsO/pLh+q6
	 7EIzvJNLAaYthDpAB4cfMcOCNatqJfjJmoJECzn/ZXqWnbiP1fPXyBID4OxzNfLyj
	 JSn2H62AbTwwUjNvsQRV2LlYJsuF4JwY1V239krdPLdTGYZt2oRfEnTn4FyqGkyeC
	 4LH3z9kESLkiu/0L3NfIr2/p8tFR5u7TuYLXJfNQa+sSe0prLSLjIHTbhosQLe37N
	 9nU0QaXn6zN+6kSWSR5RFN67KUpf35LWf6s4KeU66FZYXwmqP7gKIwdWgCV+sRVoB
	 YSHu/3bmfEnZpN1jQw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MF3DW-1xfBCA0k24-00FSMB; Mon, 14
 Dec 2026 10:39:42 +0100
From: Christoph Thielecke <christoph.thielecke@gmx.de>
To: Dave Airlied <airlied@linux.ie>, Joe Finzel <joe@sudmix.de>
Subject: nouveau/Quadro FX 2800M: Freezes on normal operation (7.3.8)
Date: Mon, 14 Dec 2026 10:39:10 +0100
Message-ID: <3651694.QJadu78ljV@precision>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1983337.CQOukoFCf9";
 micalg="pgp-sha1"; protocol="application/pgp-signature"
X-Provags-ID: V03:K1:/C43uO1cWikY6sBaOj5SuX4WVXT9Wd9vK4CTLd5JatIZUnBmTRA
 gtj12EH2nntcjEo9LZG+lz4LTqcoHPcThqkvm3t1nk0hmKbiyoB4tdI3yLVngrq/h2yIo3O
 aWmFMlS5NoNeakjd2Pj6P1332x7791YvJWu3FZs62zyDXnSZdzHl4HvKzui/aKsKD1pGTi2
 HRMNvyKfPQE+eq4fTDXpQ==
UI-OutboundReport: notjunk:1;M01:P0:VI0fMLSyrc0=;V32jCiUqmgwQXAg86vHb+xmM9FQ
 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
 1M0JisTdZk59lQXmvjsD2wzhUXTigo=
X-MailFrom: christoph.thielecke@gmx.de
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: BRUHSMN3WCAAAWX4MKGSLIVQWEUISBQQ
X-Message-ID-Hash: BRUHSMN3WCAAAWX4MKGSLIVQWEUISBQQ
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:33:34 +0000
CC: nouveau@lists.freedesktop.org,
 Linus Torvalds <torvalds@linux-foundation.org>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/BRUHSMN3WCAAAWX4MKGSLIVQWEUISBQQ/>
Archived-At: <https://lore.freedesktop.org/3651694.QJadu78ljV@precision/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--nextPart1983337.CQOukoFCf9
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Christoph Thielecke <christoph.thielecke@gmx.de>
To: Dave Airlied <airlied@linux.ie>, Joe Finzel <joe@sudmix.de>
Subject: nouveau/Quadro FX 2800M: Freezes on normal operation (7.3.8)
Date: Mon, 14 Dec 2026 10:39:10 +0100
Message-ID: <3651694.QJadu78ljV@precision>
MIME-Version: 1.0

Hello,

I noticed several freezes last few days on my NVIDIA Corporation G92GLM=20
[Quadro FX 2800M] (rev a2) build into a Dell Precisison M6500 running Kubun=
tu=20
26.04.1 LTS using Wayland session.
The screen stays as it is (full graphics, but no movement of mouse or keybo=
ard=20
action possible). The system is alive, ssh works fine.

Today I installed last released mainline kernel (7.3.8-070308-generic) from=
=20
mainline kernels and I got a more interesting entry as it happens in syslog:

[  596.282260] workqueue: nouveau_cli_work [nouveau] hogged CPU for >13333u=
s 4=20
times, consider switching to WQ_UNBOUND
[  597.095920] workqueue: nouveau_cli_work [nouveau] hogged CPU for >13333u=
s 5=20
times, consider switching to WQ_UNBOUND
[  597.858456] workqueue: nouveau_cli_work [nouveau] hogged CPU for >13333u=
s 7=20
times, consider switching to WQ_UNBOUND
[  690.090349] workqueue: nouveau_cli_work [nouveau] hogged CPU for >13333u=
s=20
11 times, consider switching to WQ_UNBOUND
[  753.946459] nouveau 0000:01:00.0: gr: DATA_ERROR 00000004 [INVALID_VALUE]
[  753.946511] nouveau 0000:01:00.0: gr: 00100000 [] ch 3 [003f919000=20
Xwayland[6431]] subc 3 class 8297 mthd 0204 data 20358367

=2E..

[ 2581.807713] nouveau 0000:01:00.0: gr: DATA_ERROR 00000004 [INVALID_VALUE]
[ 2581.807728] nouveau 0000:01:00.0: gr: 00100000 [] ch 3 [003f919000=20
Xwayland[6431]] subc 3 class 8297 mthd 0204 data 21c08367
[ 2826.955528] INFO: task kworker/u32:9:1007 blocked for more than 122=20
seconds.
[ 2826.955543]       Tainted: G           OE       7.3.8-070308-generic=20
#202612060115
[ 2826.955549] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables=
=20
this message.
[ 2826.955553] task:kworker/u32:9   state:D stack:0     pid:1007  tgid:1007=
 =20
ppid:2      task_flags:0x4208060 flags:0x00080000
[ 2826.955565] Workqueue: events_unbound nv50_disp_atomic_commit_work=20
[nouveau]
[ 2826.955736] Call Trace:
[ 2826.955738]  <TASK>
[ 2826.955742]  __schedule+0x2b8/0x700
[ 2826.955749]  schedule+0x28/0xb0
[ 2826.955752]  schedule_timeout+0xcf/0x110
[ 2826.955756]  dma_fence_default_wait+0x181/0x2d0
[ 2826.955760]  ? __pfx_dma_fence_default_wait_cb+0x10/0x10
[ 2826.955764]  dma_fence_wait_timeout+0xd8/0x1b0
[ 2826.955767]  drm_atomic_helper_wait_for_fences+0x12f/0x200
[ 2826.955772]  ? psi_group_change+0x195/0x460
[ 2826.955777]  nv50_disp_atomic_commit_tail+0x85/0x860 [nouveau]
[ 2826.955896]  ? psi_task_switch+0x12a/0x390
[ 2826.955902]  nv50_disp_atomic_commit_work+0x12/0x20 [nouveau]
[ 2826.956021]  process_one_work+0x1dc/0x3f0
[ 2826.956026]  worker_thread+0x1b8/0x360
[ 2826.956029]  ? __pfx_worker_thread+0x10/0x10
[ 2826.956032]  kthread+0xf9/0x130
[ 2826.956036]  ? __pfx_kthread+0x10/0x10
[ 2826.956039]  ret_from_fork+0x197/0x2a0
[ 2826.956043]  ? __pfx_kthread+0x10/0x10
[ 2826.956046]  ? __pfx_kthread+0x10/0x10
[ 2826.956049]  ret_from_fork_asm+0x1a/0x30
[ 2826.956054]  </TASK>
[ 2826.956155] INFO: task kworker/u33:4:11361 blocked for more than 122=20
seconds.
[ 2826.956159]       Tainted: G           OE       7.3.8-070308-generic=20
#202612060115
[ 2826.956161] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables=
=20
this message.
[ 2826.956162] task:kworker/u33:4   state:D stack:0     pid:11361 tgid:1136=
1=20
ppid:2      task_flags:0x4208060 flags:0x00080000
[ 2826.956166] Workqueue: ttm ttm_bo_delayed_delete [ttm]
[ 2826.956180] Call Trace:
[ 2826.956181]  <TASK>
[ 2826.956183]  __schedule+0x2b8/0x700
[ 2826.956187]  schedule+0x28/0xb0
[ 2826.956204]  schedule_timeout+0xcf/0x110
[ 2826.956208]  dma_fence_default_wait+0x181/0x2d0
[ 2826.956211]  ? __pfx_dma_fence_default_wait_cb+0x10/0x10
[ 2826.956218]  dma_fence_wait_timeout+0xd8/0x1b0
[ 2826.956222]  ? dma_resv_iter_walk_unlocked.part.0+0xd9/0x1a0
[ 2826.956227]  dma_resv_wait_timeout+0xc8/0x1d0
[ 2826.956233]  ttm_bo_delayed_delete+0x2c/0xc0 [ttm]
[ 2826.956248]  process_one_work+0x1dc/0x3f0
[ 2826.956253]  worker_thread+0x1b8/0x360
[ 2826.956258]  ? __pfx_worker_thread+0x10/0x10
[ 2826.956262]  kthread+0xf9/0x130
[ 2826.956267]  ? __pfx_kthread+0x10/0x10
[ 2826.956272]  ret_from_fork+0x197/0x2a0
[ 2826.956277]  ? __pfx_kthread+0x10/0x10
[ 2826.956281]  ? __pfx_kthread+0x10/0x10
[ 2826.956286]  ret_from_fork_asm+0x1a/0x30
[ 2826.956293]  </TASK>

Can someone have a look on this please?
It happend on vendors kernel too (7.0.0-1022-oem).

I can do testing if needed, compiling a kernel or runing command line tools=
=20
isn=E2=80=99t a problem (I=E2=80=99m a sw developer using Linux since 1997).

Let me know if you need more information.


Kind regards,

Christoph Thielecke

--nextPart1983337.CQOukoFCf9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQSZRLqiuvBteRMc3u930lFMPlKNGAUCax+5PgAKCRB30lFMPlKN
GDXWAJwONmysrOEEJPPC690/qx3mKgp4twCbBRAHStMVuy9Ej8bD+nHQb3sRUiE=
=3z6c
-----END PGP SIGNATURE-----

--nextPart1983337.CQOukoFCf9--



