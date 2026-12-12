Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7191606A31D
	for <nouveau@archiver.kernel.org>; Mon, 14 Dec 2026 04:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNq+iU3X
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A206810E554;
	Mon, 14 Dec 2026 04:48:21 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id A538F4065F;
	Mon, 14 Dec 2026 04:48:15 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797223695;
 b=xFdbaWfWQt/GBIWvPjjMu7pPBg1g3dUx93lqhJOcWlfKsDyauaYqLgy2LDybLbrxr7XHj
 3eQDwdff5qAcuIeEk7vo5z22HGKheqoJOFCdEjpKXPWbI2sC9T6tEyLlJRPQscRxemTKYeE
 DgPxd9auZzWs+2b2iLr42Vc0Vf9MtU8WtUp94xqyZptlf6y7dXVCSfo0lEX0pvNK1Gfc0Ny
 ernGjRhx/Nerj4lJztafZdgjQ6RYI2njrlI7YFEE4TnMgUxWHvbEMJfZ+y1c8pY+4vrP8dh
 d42tYZnrXj+smSttQ8AB6aw0aK9HuipQ9SjeKw00P2JChfqslpftXiMS6LKA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797223695; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=QLVT/3SevjdZmSutSxMjIbNoZXJm9yxeODZvo6Pah6g=;
 b=g/wtKCU/kuKR7B8e7DE0Hy4DXhNMsGKIhrtF2Y959QWMHytNIwyHh6I9HTA2CTVe/NXtx
 5RGCCtiUe1moNLDyauzSdBASlWJBwdMIDWyxQ3VihY7MbmEDp40PN/SaMYc2GYU4pYUZejY
 +wsbgbm/NuuLF+zDDSPdW5zgFVVKfD7BjmJOrDJx2t8POChEJgluzAKrqFZGB4O2ZTBkNog
 +7kKh+ek6ax5kE1IiZjkhQST5UDe9T57wwwZvcH7BEoQpksvzOnpnnf5c/11/pu++kJb7BJ
 BWZBxLtgupvc51yxnlpD+wvALy2mcuFjtRrukIv9uNi7LNiKARI57L56JQcw==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id C9DF44021F
	for <nouveau@lists.freedesktop.org>; Sat, 12 Dec 2026 16:52:33 +0000 (UTC)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com
 [209.85.218.45])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B7E1D10E1E0
	for <nouveau@lists.freedesktop.org>; Sat, 12 Dec 2026 16:52:28 +0000 (UTC)
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c55410acdb0so279271166b.1
        for <nouveau@lists.freedesktop.org>;
 Sat, 12 Dec 2026 08:52:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797094347; cv=none;
        d=google.com; s=arc-20260327;
        b=ckuCTVQvBTHCPfj8YAvX7718Cn6jFLVkWGoWTd/kJIst4cHXQuu0s54C/MwsFbUhag
         eKXKT/QRcDoEXXl1nskoSd98qUBu1oESnTHMR2eHSAOmw8hXxzCsgqE4oEFTKEimvdcA
         jjVZLtqlgOV4RPe6jA8NHp6gy3UdPKk/O2NqB9IqNIEpeIrFNT+rnjeIxjtyBBqwE+XA
         EILho/zasSMfjm48/dc+C3Fkj/nkN1mgvOYP/WpY6luNYKJIJf9l0TGY/oM/10kxR5/z
         KSDChUi2EUFSuU+8cd5pPMsyzhaZCcS+duWGyRYbTOQ2jevY+tb0B1Er5c6AayRblaom
         8bcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=QLVT/3SevjdZmSutSxMjIbNoZXJm9yxeODZvo6Pah6g=;
        fh=TvPdpj9s51L+q6iVdWnIf8JRPWtyzFvsSrNX/1hFbzc=;
        b=n0Sdlj06x3n4+pjTvV+3fLc5QgNGyCXAbeN2lXmnILnki/27DWmb2PyhMB4nu9YwVM
         Vb0+8oBkxZKOILaC8Nzx6fUAl3k7bhKXH1V53ejAzBnV2zB6InW9mjNTKhicW8ZM3kSY
         KTT/6ynZkixdrFeN865ZOnU1OPChCucZbqy7YY+SuljxbkDZWCfldYKSoMoSgpWNJelf
         K88ygn51xS2nuflPPmzd0o/7xz06od51/zxB09e+QtxH6eD6BpvsMDR1KObR1VejIvAZ
         OpCmlj82SHW9DgWUWG5+S39h8XiPWo0f+K0+RX7PnJejswR5l7HHa0Wu8PFEbiJ7ydrC
         JTRw==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797094347; x=1797699147;
 darn=lists.freedesktop.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QLVT/3SevjdZmSutSxMjIbNoZXJm9yxeODZvo6Pah6g=;
        b=kNq+iU3Xn7NM7U22+r+mmZ2E+lfJr2/JXsvouCFkAwjzh3Kap+iRSug9J7+qstnQSi
         nyt63qB6H1css9Tnpnlsxw0o7zDcyio7OBKrPZIwBw8oiVm1O/0kjjPlki3XwuDdNdo+
         AEUs9i45VmhSpITvdOUTbPH+UArpk3uoe0JHGVtvTl1ui9HHrPz/MqdmXmJMCtV6pPI2
         cqm6sQoHJzeviMcgk2wBUwQZRWgN2OQL0psoFnbnq0Kwu4oHpQ4Norbb/eI0vikd0g8s
         o/qiEZr2PbxCh0CNF01T78LhTtYhBu/vOkU0Dq3qXuc2xjn07pOD+tSKUsOalol7dXe0
         VaEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797094347; x=1797699147;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QLVT/3SevjdZmSutSxMjIbNoZXJm9yxeODZvo6Pah6g=;
        b=qbZ4YXhf0Qs25gCn+rKoXk05xWAinPQQbiat1GIX3upcniqGhOUpjCQ+gjlbAryONP
         QT1X2i90DYYI04MM+HzfB8dNX3VM5pKKtDuT6Csz6RQ2IQvHvt/gA4sPuylubfmOCN7b
         Cqg6cRfvQji+p4oj1OKXS18JX08kdZBIJ0+TC6nQ4Yd8Z984Hp0YvCIJtvoQlvQj/wGU
         9mzg2lWKgOMFEcJpDTQgOajK7VGKGWBKgHhur+Yo+cPtwKFyXpzzCGoSVjOyxlHE07Mg
         0fh+aX/7Tycb7Lf+ORxXY4Y+F6afech8pj7qpXdFmY09csWhdzNvNHrmp9kdXyWKnRn1
         OpdQ==
X-Gm-Message-State: APuU4Z86zC05I/uThPEewYnizDadN4qCOP2PQtXsZjsY8cpvgTcW0gP7
	RoFf251HCkzhGMQkaXWpL795TRYVVNVxe0XvYdimP9oK6NQb/K0mh3TdFTmLiBXnx+cVjodNklM
	bpde5tx+EUzvX/EfawgZdzQ6TggeI+/OgIZGg26k=
X-Gm-Gg: AZFdTZcsaTPAdFSib2g+89FtPMdB1N13j4Vjvu1Ik/ENILOlxszHwytZd9iRgXQzbqm
	mSE3UVFJcCaqL3Ip8dpMHROxRYSmRK3q37EtFP4qPFiUx4ztyn1IdNINd8W/2pmh3zy34sXL24I
	vhAwsmCNDYf7etlxds0GpZdlkBxJDLaYdOMcL9MqSla4p8reDkVEG8N6Ow4BrWbeMvO40wCwV+i
	Nu66/uaNjA59nRM7+9RMP3c78BiRQFfAh9bB2twzmhPEM6b0K/ZrOL40BdSYOpN837CYW4HiUob
	+BkPchvq40FxqZq4+/PCGgCXYIMk6vRm7TSJkWrG1jRB4g2DyiMveoxDNlpyjloEUQltb/+vRrm
	mwoCrLEalZUlQIAkJ9AieXlLqkB8oa+cIpcMbMbpw0oMBqQOtHde7TyrQbaiUWjeTefVq9zI=
X-Received: by 2002:a17:907:9283:b0:c55:8852:5272 with SMTP id
 a640c23a62f3a-c55f3c1e250mr88177766b.47.1797094346563; Sat, 12 Dec 2026
 08:52:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Ramon Meireles da Silva <ramon.meireles32@gmail.com>
Date: Sat, 12 Dec 2026 13:52:15 -0300
X-Gm-Features: Aa3M54qnXikrXaB9LWY_4Pb9HIAkn2_CZJVWT0NrKYiwXGpg5OFgZhQwn4gMDtQ
Message-ID: 
 <CAN-h+BK7BQqChriPBuq4dwcYq3wiSLLRTTcyuvnLZZT4LjT=Sw@mail.gmail.com>
Subject: [BUG] nouveau: GSP runtime failed (-22) / disp init failed on runtime
 suspend (kernel 7.3.8)
To: nouveau@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-MailFrom: ramon.meireles.silva98@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: HTY44DT4HF4Z3XUU7NLX2O4YMLKE4C5R
X-Message-ID-Hash: HTY44DT4HF4Z3XUU7NLX2O4YMLKE4C5R
X-Mailman-Approved-At: Mon, 14 Dec 2026 04:48:12 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/HTY44DT4HF4Z3XUU7NLX2O4YMLKE4C5R/>
Archived-At: 
 <https://lore.freedesktop.org/CAN-h+BK7BQqChriPBuq4dwcYq3wiSLLRTTcyuvnLZZT4LjT=Sw@mail.gmail.com/>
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

Hi,

On kernel 7.3.8, nouveau fails during runtime suspend on 0000:01:00.0 with
GSP RC errors, disp init failure (-22), and nouveau_pmops_runtime_suspend
returning -22.

Hardware / software:
- Kernel: Linux 7.3.8-300.fc45.x86_64 #1 SMP PREEMPT_DYNAMIC Sun Dec
6 18:01:07 UTC 2026 x86_64 GNU/Linux
- Distro: Fedora Linux 45
- GPU: 01:00.0 VGA compatible controller [0300]: NVIDIA Corporation
GA107BM / GN20-P0-R-K2 [GeForce RTX 3050 6GB Laptop GPU] [10de:25ec]
(rev a1)
Subsystem: Dell Device [1028:0bf8]
Kernel driver in use: nouveau
Kernel modules: nouveau

- Firmware: linux-firmware-20261124-1.fc45.noarch
- Last working kernel: 7.3.7-300.fc45.x86_64

Reproduction / impact:
Not able to use gpu again after this error occurs, needing to reboot completely.

journalctl logs:
dez 12 13:27:22 fedora kernel: nouveau: detected PR support, will not use DSM
dez 12 13:27:22 fedora kernel: nouveau 0000:01:00.0: enabling device
(0006 -> 0007)
dez 12 13:27:22 fedora kernel: nouveau 0000:01:00.0: NVIDIA GA107 (b77000a1)
dez 12 13:27:22 fedora kernel: nouveau 0000:01:00.0: gsp: RM version: 570.144
dez 12 13:27:22 fedora kernel: nouveau 0000:01:00.0: bios: version
94.07.82.40.96
dez 12 13:27:24 fedora kernel: nouveau 0000:01:00.0: drm: VRAM: 6144 MiB
dez 12 13:27:24 fedora kernel: nouveau 0000:01:00.0: drm: GART: 536870912 MiB
dez 12 13:27:24 fedora kernel: nouveau 0000:01:00.0: drm: MM: using
COPY for buffer copies
dez 12 13:27:24 fedora kernel: nouveau 0000:01:00.0: [drm] Registered
4 planes with drm panic
dez 12 13:27:24 fedora kernel: [drm] Initialized nouveau 1.4.3 for
0000:01:00.0 on minor 0
dez 12 13:27:24 fedora kernel: nouveau 0000:01:00.0: [drm] Cannot find
any crtc or sizes
dez 12 13:27:24 fedora kernel: nouveau 0000:01:00.0: [drm] Cannot find
any crtc or sizes
dez 12 13:27:51 RMS98LLP001 kernel: snd_hda_intel 0000:01:00.1: bound
0000:01:00.0 (ops nv50_audio_component_bind_ops [nouveau])
dez 12 13:27:53 RMS98LLP001 gnome-shell[3663]: Added device
'/dev/dri/card0' (nouveau) using atomic mode setting.
dez 12 13:29:13 RMS98LLP001 gnome-shell[6156]: Added device
'/dev/dri/card0' (nouveau) using atomic mode setting.
dez 12 13:29:15 RMS98LLP001 com.bitwarden.desktop.desktop[7751]: libva
error: /usr/lib/x86_64-linux-gnu/GL/lib/dri/nouveau_drv_video.so init
failed
dez 12 13:29:23 RMS98LLP001 com.heroicgameslauncher.hgl.desktop[9371]:
    Driver: nouveau
dez 12 13:43:15 RMS98LLP001 kernel: nouveau 0000:01:00.0: gsp: rc
engn:00000001 chid:0 gfid:0 level:2 type:45 scope:1 part:233
fault_addr:0000000000000000 fault_type:00000000
dez 12 13:43:15 RMS98LLP001 kernel: nouveau 0000:01:00.0: fifo: rc:
chid 0 not found!
dez 12 13:43:15 RMS98LLP001 kernel: nouveau 0000:01:00.0: gsp: rc
engn:00000001 chid:1 gfid:0 level:2 type:45 scope:1 part:233
fault_addr:0000000000000000 fault_type:00000000
dez 12 13:43:15 RMS98LLP001 kernel: nouveau 0000:01:00.0:
fifo:c00000:0001:0001:[(udev-worker)[559]] errored - disabling channel
dez 12 13:43:15 RMS98LLP001 kernel: nouveau 0000:01:00.0: gsp: rc
engn:00000001 chid:2 gfid:0 level:2 type:45 scope:1 part:233
fault_addr:0000000000000000 fault_type:00000000
dez 12 13:43:15 RMS98LLP001 kernel: nouveau 0000:01:00.0:
fifo:c00400:0002:0002:[(udev-worker)[559]] errored - disabling channel
dez 12 13:43:15 RMS98LLP001 kernel: nouveau 0000:01:00.0: gsp:msg fn:4
len:0x20/0x0 res:0x62 resp:0x62
dez 12 13:43:15 RMS98LLP001 kernel: nouveau 0000:01:00.0: gsp: runtime
failed, -22
dez 12 13:43:15 RMS98LLP001 kernel: nouveau 0000:01:00.0: gsp:msg
fn:103 len:0x40/0x20 res:0x62 resp:0x62
dez 12 13:43:15 RMS98LLP001 kernel: nouveau 0000:01:00.0: disp: init failed, -22
dez 12 13:43:15 RMS98LLP001 kernel: nouveau 0000:01:00.0: disp: failed
restart, -22
dez 12 13:43:15 RMS98LLP001 kernel: nouveau: drm:00000000:00000080:
runtime failed with -22
dez 12 13:43:15 RMS98LLP001 kernel: nouveau 0000:01:00.0: can't
suspend (nouveau_pmops_runtime_suspend [nouveau] returned -22)
