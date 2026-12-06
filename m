Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25B2606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 18:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=HNbsAOyl;
	dkim=pass (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=WNIjp5N3
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id DC4B910EED6;
	Sun,  6 Dec 2026 18:51:08 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id BA473404D6;
	Sun, 06 Dec 2026 18:50:58 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796583058;
 b=fUvhIn6nFBvny/ifkqfSjYb3CVVLxeDk9rB8yJD/5eEatw55DsePmistIEPIwas5SXOvH
 bstk/EdLhmUrHfGEzak/roaZbEQuDEOuvEqtmHUP9l3bdHmWqFeTRteoPQ09rvSa9QsqhRi
 la4HOp0caIbKugCW2r78JD1WUDNRYa4aiQ3QWLRyVH1SZ/DWk19rrjzQDkddtKtCEEVLYTm
 8i+dHlHqtSH89HgTwLzVjtxfttTKYAXZ2QjPszBm/DEm6H2g8g9zkpA2R2YVTh93tm2Qbrm
 bNCKey/7U4XNDhpziwqJwwGiGrfY0Ge3FMk4+wwczORig3azSjR4ygz9mq6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796583058; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=5fNskGVSJO4wFJvDX87oJRSCKtHmu6zrUY7l7EY31rs=;
 b=oYRhgOSo4p7nC21DSfxmfxJ4lrEGYT6aFqqxZC51WbfnBC8nNTIujjvsJg06iyMgG42V+
 ZKplwPPdiBfbcfcMpDqKk1B0w3vTIv3DafI+e95yFCAqSgJ4sUwQgv4rWUBG6oDHyvZhJbs
 NDNBR+2a5ocn+8OoxhDXlt0srT/70Ssz0UPmjvDcet8OkvP9WY6rMFwfyAiYCd49JD0NBGr
 zQi5U+q4+vCg54VM+b7RCUKk54FIyM9hewNg7S3IrTZwLaqLUXaf3UJ3WqQfpz1hkonPKGT
 zglfdz/Q9Y/GPpP+OkJI7EufZWT0okfj7CXwDbzxetBFzp8H20VdefX1erPg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=cirad.fr;
 arc=none;
 dmarc=pass header.from=cirad.fr policy.dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=cirad.fr;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=cirad.fr policy.dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id EB78F402ED
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 18:50:54 +0000 (UTC)
Received: from retz.cirad.fr (retz.cirad.fr [194.199.235.221])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B2E1F10EE9D;
	Sun,  6 Dec 2026 18:50:44 +0000 (UTC)
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id 6C67D20DD91E;
	Sun,  6 Dec 2026 19:50:42 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id 45D6C20DD90E;
	Sun,  6 Dec 2026 19:50:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr 45D6C20DD90E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796583042;
	bh=5fNskGVSJO4wFJvDX87oJRSCKtHmu6zrUY7l7EY31rs=;
	h=Message-ID:Date:MIME-Version:To:From;
	b=HNbsAOylV7hTt25kc8MPmQBPOSQqDF4mE1DKXhEEBnweImXxh9gcTeakjJu9l/6D5
	 3Jb6yP7uJcOrLt8ogzidi1RtbMMB5aYnSLw64BB1kFW9s3kCPWrP6hTWyIVayycOJW
	 huDja0Wlh4vsO/jlmjaJRNYjVHtiwbX/brxgWqEK/ju1QJZYBXYktpKkdP/9lw2wIZ
	 e7grxaJPAbf8nQzWZ1fXO/Poa0b2voS6AHZ5aiDU5luN7crN/Z7spsLvvFCTDIsi6X
	 N4fSmuC/EA/IdPIj170WkTSxo2anafyQRWMziPIM89ka3hDjVx0+lwhvvbNqg4ueyQ
	 oAc02kAGeWhGg==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id bWTnX70dzrmh; Sun,  6 Dec 2026 19:50:42 +0100 (CET)
Received: from pourlet.cirad.fr (pourlet.cirad.fr [195.221.175.82])
	by retz.cirad.fr (Postfix) with ESMTPS id C821320DD91E;
	Sun,  6 Dec 2026 19:50:41 +0100 (CET)
Received: from pourlet.cirad.fr (localhost [127.0.0.1])
	by pourlet.cirad.fr (Postfix) with ESMTPS id B6BB940E8442;
	Sun,  6 Dec 2026 19:50:41 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by pourlet.cirad.fr (Postfix) with ESMTP id 9424C40E846C;
	Sun,  6 Dec 2026 19:50:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 pourlet.cirad.fr 9424C40E846C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796583041;
	bh=5fNskGVSJO4wFJvDX87oJRSCKtHmu6zrUY7l7EY31rs=;
	h=Message-ID:Date:MIME-Version:To:From;
	b=WNIjp5N3ADmrBSXogeixPrApXMC0IqF8ofgNX5cSUv+dZTYM1E6UjMOFfoHmN15vx
	 8tDnM6XWsY7guyidQJK112SzEb49RqDlB3ZlEJDtUnXu2odHn2HbiitsNbPzJMFLWH
	 DKBQc7mf1mvpYKJMWjN+6ZTZKEDcGLM34tIX7WdM67/Ci77QCT83APkwmohUX0/Dcr
	 TOgH2rr7HYzXdznM+uP5sCQSfAA4AJGOlEBz8kksqcrV14cuU9oscJErYt62jp8Meu
	 YmXXD4RxaGHShMBjcvk+dYovhexQ+zW5sR9/87zznDhTr4dIG9jCM4EzOD16vicF7Q
	 i/ciEHYuSTEKQ==
X-Virus-Scanned: amavis at pourlet.cirad.fr
Received: from pourlet.cirad.fr ([127.0.0.1])
 by localhost (pourlet.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id 1o7-GMMLLMIo; Sun,  6 Dec 2026 19:50:41 +0100 (CET)
Received: from [0.0.0.0] (pcbatk-192.cirad.fr [194.254.138.192])
	by pourlet.cirad.fr (Postfix) with ESMTPSA id 420B940E8442;
	Sun,  6 Dec 2026 19:50:41 +0100 (CET)
Message-ID: <730145bf-b0d6-4cfe-8ab1-3eab4d71c2f8@cirad.fr>
Date: Sun, 6 Dec 2026 19:50:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/nouveau/fifo/gf100-: reset the faulting engine
 even if it switched channels
To: Danilo Krummrich <dakr@kernel.org>
References: <20261127113005.981725-1-frederic.mahe@cirad.fr>
 <DND62B27W9NO.1M2Q9ZJY393GP@kernel.org>
Content-Language: en-US, fr-FR
From: =?UTF-8?B?RnLDqWTDqXJpYyBNYWjDqQ==?= <frederic.mahe@cirad.fr>
In-Reply-To: <DND62B27W9NO.1M2Q9ZJY393GP@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
Message-ID-Hash: Z2Q2RL72PKLSXT3JL7WZSD24GCYGJFKN
X-Message-ID-Hash: Z2Q2RL72PKLSXT3JL7WZSD24GCYGJFKN
X-MailFrom: frederic.mahe@cirad.fr
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
CC: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/Z2Q2RL72PKLSXT3JL7WZSD24GCYGJFKN/>
Archived-At: 
 <https://lore.freedesktop.org/730145bf-b0d6-4cfe-8ab1-3eab4d71c2f8@cirad.fr/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le 05/12/2026 =C3=A0 23:53, Danilo Krummrich a =C3=A9crit=C2=A0:
> On Fri Nov 27, 2026 at 12:30 PM CET, Fr=C3=A9d=C3=A9ric Mah=C3=A9 wrote=
:
>> When an engine reports an MMU fault, recovery flags the faulting
>> channel group and nvkm_runl_rc() resets only the engines whose current
>> context (cxid) belongs to a flagged group.  On Fermi the fault can be
>> reported after GR has started switching to another channel: the engine
>> status then reads e.g. 0x01140003 (not busy, chid 3) while channel 4
>> faulted, so GR is not reset, stays stalled on the fault, and the
>> runlist update never completes:
>>
>>    fifo: fault 01 [WRITE] at 0 engine 00 [PGRAPH] client 0f [GPC0/PROP=
] reason 02 [PAGE_NOT_PRESENT] on channel 4
>>    object-namespac[1768]: channel 4 killed!
>>    fifo:000000:00[      gr]: 01140003: busy 0 save 1 unk0 0 unk1 0 chi=
d 3
>>    fifo:000000:00[      gr]: cxid not valid
>>    WARNING: drivers/gpu/drm/nouveau/nvkm/engine/fifo/nv50.c:228 at nv5=
0_runl_wait+0xe8/0x100 [nouveau]
>>    fifo: SCHED_ERROR 0d []
>>    WARNING: drivers/gpu/drm/nouveau/nvkm/engine/fifo/runl.c:251 at nvk=
m_runl_preempt_wait+0xf7/0x110 [nouveau]
>>
>> After that no channel makes progress: the whole GPU is dead until a
>> reboot, and processes using it hang in D state.
>>
>> Record in the channel group which engines reported a fault for it.  Th=
e
>> recovery pass that takes the group from pending to running collects
>> that mask, and resets those engines regardless of what their status
>> says.  Resetting GR may discard the context being switched in, but tha=
t
>> is far better than losing the GPU.
>=20
> I think this was already the case before commit 4d60100a23ec ("drm/nouv=
eau/fifo:
> add common channel recovery"), but now this would also affect Kepler GP=
Us,
> right?

You are right on both points. Checking against the code that=20
4d60100a23ec removed:

- Fermi: before that commit, gf100_fifo_recover() always reset the=20
engine that reported the fault, without checking its status.=20
4d60100a23ec replaced this with a check on the engine status, and that=20
is what broke Fermi. On Fermi, the patch brings the old behaviour back.

- Kepler and later: before 4d60100a23ec they already reset only the=20
engines whose status named the faulting channel, the same check as=20
today. So there the patch is *new behaviour*, and it has never been=20
tested on any Kepler-or-later card.

- Which chips it reaches: all pre-GSP chips from gf100 on (gk104/gk110=20
gk208/gk20a, gm107/gm200, gp100, gv100, tu102 and ga10x without GSP).=20
The changed function is shared by all of them, and so is the recovery=20
code in runl.c. The v2 notes below the --- said this ("also used by=20
gk104, gm107, gv100 and tu102 (non-GSP) ... feedback welcome").

- Exceptions: faults nouveau triggers itself to recover from a=20
CTXSW_TIMEOUT still take the old path. An engine on a different runlist=20
from the faulting channel is not added to the reset list.

I can run tests on a Pascal GPU (GP108) during the winter break, but=20
Kepler/Maxwell/Volta/Turing cards are untested.

Thanks for your feedback,


--=20
Fr=C3=A9d=C3=A9ric Mah=C3=A9
b=C3=A2timent K, bureau 122
=C3=A9quipe MicroQuar
UMR PHIM
CIRAD - TA A-120/K
Campus International de Baillarguet
34398 MONTPELLIER CEDEX 5
France

T=C3=A9l : +33 4 99 62 48 27
Fax : +33 4 99 62 48 48
https://umr-phim.cirad.fr/
