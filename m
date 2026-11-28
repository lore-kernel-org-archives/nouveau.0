Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7136A606A31C
	for <nouveau@archiver.kernel.org>; Sun, 29 Nov 2026 16:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQUpp5ur
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0840D10EC2B;
	Sun, 29 Nov 2026 16:48:41 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id D57714046A;
	Sun, 29 Nov 2026 16:48:35 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1795970915;
 b=GrsHxArnO5wxzVwQv0/4ATu6yYkGZTXQW1UNEnqAmgbmPzrYrmqqAdkIKouBsDpAi/7ai
 Tj/rpw2UqRhtgps2/oApMzuoO4bPSwsfsByyfa5nR3a3cFLqI4Z1/dhZyj/uUGACIVZoHuD
 VOxUDR8RB9DN5CLIs3O68zZP6HNns9NCmWVlz4SMjhgc/Exov5Y/wWc+1ePurlO/YtU9d8d
 mAAm7WW1xVUbffUdjJHgpRkW5uoi5ihmVaSu5w7dq0APoD9JdHEMUP8keMYAtoqknFtZP21
 rb4N0bfJq02DSE2whg4VRC7bQSmqA92ufSTG+tkfT3lUq0ps1Iof6JefCPow==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1795970915; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=xPGD8CGOsMh/jTIOkvJhUCYfTJKM2SQTeM8NEfdaiiA=;
 b=Qd+E7DMTC7XCGoI4M9N98c3FZq8c6SRX0TRfC2hK6piQENpzucGYxw+qAyT7+8OzmmW8Y
 D3La/9UqoWmNj34n/yd03PdzChNGDqb89OPlx9PThIOhZ9PrWwPM1yNtWvbHVi+V1kICFus
 WSZYVgLuJBeR0P8Tyq9ffie7Khx9wLWwYxX7x9osPwnqfRum/PNSDO6kuukwQYO7SfBvOVy
 w+XPXprHRvJaGMx8YPcoSf8lJrgzgC9Sqs1heWsU06uIqrhcfkKltLjlN+1Ex6dRVGHSgio
 6A64oqrXYsx2akXVi2+v46UYYZBLjJ1NWNYDeMsv6JgC+lEYzdnhHY3O+dUg==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 8135240382
	for <nouveau@lists.freedesktop.org>; Sat, 28 Nov 2026 17:59:25 +0000 (UTC)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 7542610EA3E
	for <nouveau@lists.freedesktop.org>; Sat, 28 Nov 2026 17:59:20 +0000 (UTC)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b402824d07so5881266a91.1
        for <nouveau@lists.freedesktop.org>;
 Sat, 28 Nov 2026 09:59:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795888760; cv=none;
        d=google.com; s=arc-20260327;
        b=gscX7ZBGEZH7mcXFgXQg02iXpsMMtN6K3seIbxJiH5ySp2MB9YV+Me5KGsgMHE2Xxm
         fg6keXfCfXCiufZXjBQXrr3CNce6PtqNS+waniG8FZSD8ZugYPyMljcOUVx7dVnZmJsA
         0r0iVY9/JeCtjNIeuKkNvtKRBgETRke6b2/Mq/29rI4qnkPE+TRtCHWwsfd0bFEt5W/J
         UoTX2UcXqQFEk7dZXDpr2uW0NAMW4GTAqwkte+mk6Zzxdyv0sBvzaiz/ajpdICIxfdKO
         QwW6Qvlj3CfY9lEpNoqFi+qw/OMgO1uMiqqNgQDwzP3PlBtVq9QWstSGHhH/8VwdT/R/
         2cPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=xPGD8CGOsMh/jTIOkvJhUCYfTJKM2SQTeM8NEfdaiiA=;
        fh=wl5XVU2v04mSS4rsz1QGrj8Qcah9f8eft/AHN53rcJY=;
        b=W6/mI7VdXYA1gwQT0rjOJuZtJrs/hUjK+de6XduBG2RGvHX3xDdGF2Gqe3Q2fWK0AW
         qEGm1a0VBJDf67Vv4fQN4OnjfzfW2yzf5uwchl9f8GG4ek6USqHm0EAjtBfP8Yh48U0T
         O94B8aaeebBzqJmOMSjkROyILY+OqkZu358jSdNRo4gnSxqcFFMHpi1Ppq8rLrRUXAPw
         CHIGscijtNj8qRAziotuJ/7tuoiD/YMTQUS7gJ7i32fx7NkAJU2RH5QQo0jC4oFvP+UP
         8p9CNE/wi6tYe1mFQjZNLS0oqZ06rDaiwhngTGR5fGTeOUbhZ0LLmQ1Z0T3g6llHrXU6
         OQPA==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795888760; x=1796493560;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xPGD8CGOsMh/jTIOkvJhUCYfTJKM2SQTeM8NEfdaiiA=;
        b=ZQUpp5ur8xKO1/Qrbsr6URaNBqx3TTf9FTBqX8Y5Nqxz+wwnKDVZGJeAF/N5ViOhFq
         6V15hZPZYciY60yg022lh5YBsGtCVKci5iY4/ewy2gCfqLTjiDpaFA0BmpW62wxZqQXv
         yUEQeW2cEdZINDEm2izcWCQl2iH55Tw/pt0h1Y3ZRXtXIfrfR8WM6jptYgVHGdF71mg5
         VhBY9484vQhn1DpGXEDxRqtT4W7WTOW1H51/wgkS+8LzZxyZaGi4IbdGM9YFq6yDKCKK
         HNOzYPzmbSxKBsatAHocxenIC5j6Anq03djVIC8tLQU2lmcBG+Uei+l63QOLVjLFczU/
         Pd3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795888760; x=1796493560;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xPGD8CGOsMh/jTIOkvJhUCYfTJKM2SQTeM8NEfdaiiA=;
        b=QrFEXK/Thz7VXg8Ml4wCho8hEFUXBsbhEka7UvbFRvOpZtQFshG7l+FNSqhMJ8/XXx
         +XyfGFK+0bZwQy9ijp6g7GgYIVEl3FZSH+H5QfS2rNlNq2SOHMfXdV6YnBfAyuO9kGLa
         D6My/rvED38fPk/EXKGgH13FS0WL6Sh7Xd7/rt7nbW5jt27vLWtxHnt3oytX76CmZca9
         kcaWIK+63vli3A/v/+9xysZgn4ZjUXB2LW9wxVny6PFEx2zKXiKl8lRZBdnQTlRC9y71
         1tfeTiPHW2oxKzQHCBdas0N78umYx5Lfn7zuTf8IbbipdhNat1sny3vTuiZ083Uwbp1R
         mEEA==
X-Gm-Message-State: APuU4Z/2es0bwXBJkMJt+ne29kBxcBsTFLp0EL/rAHUME42XY3mP8ApX
	ilkgAhbv+HnjN4NwWPlxGp63AF2rGXhO1C1rx3Kwr0CpRpKR8wwPK/nmhyKC58kWeSCdepW05bH
	ijQYOD6CqVBGlE/pJHKRo9U48DVgdD9PWBWj7Sg==
X-Gm-Gg: AZFdTZdopLfpWPCkmek8XadTN3n/5cua8TG2T+DLoR3hAH4cu4HqZ7+X1jyHlvFXXCD
	J95XkbvSbekIorKyyANv8PZmKiCVSvKKfSQqIXWmdIY/dbtzwvseeWPrFZ7bC9bLdFJAz9+WMsS
	CY6hyOCE+dbongLtqN5sCCU1txbrYujv/D66cqI7tbGlO9nnWH8If6kB98FhTi5nJ+IT/kJDSWl
	ORog3GcTtCCqMbF6GML1LnRg9z4FYuhbXIqhNWF+pZxswTLQ62LPle+srOCrm1A508xY4KI70OJ
	8nXAuMcM0n5r6W7KyAP4nQQjuL3I2iBAQLLGpjlu5YhKX+lbNFEUeaBxfSrGKokpyLcrVCmKScJ
	DizFkZ4bK0M+4X5AOpA93PCvsz2jYh99Mb0s=
X-Received: by 2002:a17:90b:3c06:b0:3b3:c9d1:9b65 with SMTP id
 98e67ed59e1d1-3b41c94d32emr28188985a91.51.1795888759940; Sat, 28 Nov 2026
 09:59:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?Q?Niccol=C3=B2_Viale?= <xnklp0x@gmail.com>
Date: Sat, 28 Nov 2026 18:59:07 +0100
X-Gm-Features: Aa3M54qJVTcDgWIQxJMGwmOIQJtJBg_6XYzE6WLyXoStYG4vW4IrqRpp_4kSWOI
Message-ID: 
 <CAO7JX3mskTrStdbiLGAoCAfvTEYiuGF-1_nFvvGhZ4WyG8nHyA@mail.gmail.com>
Subject: [REGRESSION] 6.12.118: nouveau skips devinit on GM108 (MX110) and
 hangs the boot since "drm/nouveau/devinit/gf100-: try to avoid double-running
 vbios scripts"
To: lyude@redhat.com, dakr@kernel.org
Content-Type: multipart/alternative; boundary="00000000000097ad1d066159ef64"
X-MailFrom: xnklp0x@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: 2O5TCP6GV3L6BV3XHADKPKX3YT7RQSEH
X-Message-ID-Hash: 2O5TCP6GV3L6BV3XHADKPKX3YT7RQSEH
X-Mailman-Approved-At: Sun, 29 Nov 2026 16:48:34 +0000
CC: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org, regressions@lists.linux.dev,
 Sasha Levin <sashal@kernel.org>, Dave Airlie <airlied@redhat.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/2O5TCP6GV3L6BV3XHADKPKX3YT7RQSEH/>
Archived-At: 
 <https://lore.freedesktop.org/CAO7JX3mskTrStdbiLGAoCAfvTEYiuGF-1_nFvvGhZ4WyG8nHyA@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=1.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000097ad1d066159ef64
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 DISCLOSURE: this report is AI-written and the investigation was done with
the help of AI, I understand some aspects of this but I'm not an expert in
the field, I only have a CS degree. Sorry if this comes out as slop, I'm
trying to help.

Hi,

after a Debian 13 (LMDE 7) laptop updated from kernel 6.12.117 to
6.12.118, it no longer boots: black screen, recovery mode included.
Booting with modprobe.blacklist=3Dnouveau works, and 6.12.117 works.

Hardware:
- Lenovo laptop (PCI subsystem 3f19)
- Intel UHD 620 (WhiskeyLake-U, i915), which drives the panel
- NVIDIA GeForce MX110 at 01:00.0, PCI class "3D controller"
  (no outputs, no legacy VGA)
- nouveau: NVIDIA GM108 (1180e0a2), VBIOS 82.08.77.00.c0, 2048 MiB GDDR5

Kernels (Debian builds of upstream stable):
- good: 6.12.117+deb13-amd64
- bad:  6.12.118+deb13-amd64
- v6.12.119 has the same devinit code (not tested)

Suspected commit:
  3bc8829ce429 ("drm/nouveau/devinit/gf100-: try to avoid double-running
vbios scripts")
  upstream commit 2139cb633d48ebbbaec88d2e5a8ebe8e774df4fb

Reproduction on 6.12.118, booted with nouveau blacklisted, then
loading nouveau by hand:

1) sudo modprobe nouveau modeset=3D1 runpm=3D0 config=3DNvForcePost=3D1
debug=3Ddevinit=3Ddebug
   Loads fine:

    nouveau 0000:01:00.0: NVIDIA GM108 (1180e0a2)
    nouveau 0000:01:00.0: bios: version 82.08.77.00.c0
    nouveau 0000:01:00.0: devinit: running init tables
    nouveau 0000:01:00.0: fb: 2048 MiB GDDR5
    nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 6013d4 [
PRIVRING ]
    nouveau 0000:01:00.0: drm: VRAM: 2048 MiB
    [drm] Initialized nouveau 1.4.0 for 0000:01:00.0 on minor 1
    nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 619444 [
PRIVRING ]

2) After a reboot:
   sudo modprobe nouveau modeset=3D1 runpm=3D0 debug=3Ddevinit=3Ddebug
   No "running init tables", then the whole machine freezes:

    nouveau 0000:01:00.0: NVIDIA GM108 (1180e0a2)
    nouveau 0000:01:00.0: bios: version 82.08.77.00.c0
    nouveau 0000:01:00.0: fb: -1159778304 MiB GDDR5
    nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 6013d4 [
PRIVRING ]
    nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 10f65c [
PRIVRING ]
    nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 17e280 [
PRIVRING ]
    nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 17e338 [
PRIVRING ]

   (-1159778304 MiB is 0xbadf3000 as a 32-bit value.)

On 6.12.117 and older kernels, "MMIO read of 00000000 FAULT at 6013d4
[ PRIVRING ]" was already logged regularly, so the VGA CRTC registers
(PRMCIO, e.g. the read in nvkm_lockvgac()) are not accessible on this
GPU.

Analysis (from reading the code, please double-check):
- The GPU is not POSTed at boot, so gf100_devinit_preinit() finds bit 1
  of 0x2240c clear and sets post =3D true.
- The new fallback then reads VGA CRTC 0x00 and 0x1a through
  nvkm_rdvgac(). On this headless GPU those accesses fault (0x6013d4)
  and return a non-zero error value, so the code concludes the VBIOS
  has already run and sets post =3D false.
- The VBIOS init tables are therefore skipped, the memory controller
  is left uninitialized (the VRAM size reads back as 0xbadf3000), and
  the machine hangs.
- In the 6.12.y backport, the "only works if there's a display engine"
  guard is dead code: it tests the return value of
  nvkm_devinit_disable(), which always returns 0 in this tree. Mainline
  uses "if (device->disp)" instead. That probably would not save this
  machine either: the display engine does not seem to be disabled here
  (with NvForcePost, nouveau accessed PDISP and faulted at 0x619444),
  so mainline is very likely affected too. I have not tested mainline.

Possible directions: revert the commit from 6.12.y (and possibly
mainline), or only trust the VGA CRTC check when the GPU actually
decodes legacy VGA (VGA-class PCI device) and the reads do not fault.

Workarounds: blacklisting nouveau, or nouveau.config=3DNvForcePost=3D1.
NvForcePost only covers the first init; we also used runpm=3D0 because
the same decision is presumably made again on runtime resume.

I'm happy to test patches.

#regzbot introduced: 3bc8829ce429

Thanks,
Niccol=C3=B2

--00000000000097ad1d066159ef64
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>
DISCLOSURE: this report=C2=A0is AI-written and the investigation was done w=
ith the help of AI, I understand some aspects of this but I&#39;m not an ex=
pert in the field, I only have a CS degree. Sorry if this comes out as slop=
, I&#39;m trying to help.

<br><br>Hi,<br><br>after a Debian 13 (LMDE 7) laptop updated from kernel 6.=
12.117 to<br>6.12.118, it no longer boots: black screen, recovery mode incl=
uded.<br>Booting with modprobe.blacklist=3Dnouveau works, and 6.12.117 work=
s.</div><div><br>Hardware:<br>- Lenovo laptop (PCI subsystem 3f19)<br>- Int=
el UHD 620 (WhiskeyLake-U, i915), which drives the panel<br>- NVIDIA GeForc=
e MX110 at 01:00.0, PCI class &quot;3D controller&quot;<br>=C2=A0 (no outpu=
ts, no legacy VGA)<br>- nouveau: NVIDIA GM108 (1180e0a2), VBIOS 82.08.77.00=
.c0, 2048 MiB GDDR5<br><br>Kernels (Debian builds of upstream stable):<br>-=
 good: 6.12.117+deb13-amd64<br>- bad: =C2=A06.12.118+deb13-amd64<br>- v6.12=
.119 has the same devinit code (not tested)<br><br>Suspected commit:<br>=C2=
=A0 3bc8829ce429 (&quot;drm/nouveau/devinit/gf100-: try to avoid double-run=
ning vbios scripts&quot;)<br>=C2=A0 upstream commit 2139cb633d48ebbbaec88d2=
e5a8ebe8e774df4fb<br><br>Reproduction on 6.12.118, booted with nouveau blac=
klisted, then<br>loading nouveau by hand:<br><br>1) sudo modprobe nouveau m=
odeset=3D1 runpm=3D0 config=3DNvForcePost=3D1 debug=3Ddevinit=3Ddebug<br>=
=C2=A0 =C2=A0Loads fine:<br><br>=C2=A0 =C2=A0 nouveau 0000:01:00.0: NVIDIA =
GM108 (1180e0a2)<br>=C2=A0 =C2=A0 nouveau 0000:01:00.0: bios: version 82.08=
.77.00.c0<br>=C2=A0 =C2=A0 nouveau 0000:01:00.0: devinit: running init tabl=
es<br>=C2=A0 =C2=A0 nouveau 0000:01:00.0: fb: 2048 MiB GDDR5<br>=C2=A0 =C2=
=A0 nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 6013d4 [ PRIV=
RING ]<br>=C2=A0 =C2=A0 nouveau 0000:01:00.0: drm: VRAM: 2048 MiB<br>=C2=A0=
 =C2=A0 [drm] Initialized nouveau 1.4.0 for 0000:01:00.0 on minor 1<br>=C2=
=A0 =C2=A0 nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 619444=
 [ PRIVRING ]<br><br>2) After a reboot:<br>=C2=A0 =C2=A0sudo modprobe nouve=
au modeset=3D1 runpm=3D0 debug=3Ddevinit=3Ddebug<br>=C2=A0 =C2=A0No &quot;r=
unning init tables&quot;, then the whole machine freezes:<br><br>=C2=A0 =C2=
=A0 nouveau 0000:01:00.0: NVIDIA GM108 (1180e0a2)<br>=C2=A0 =C2=A0 nouveau =
0000:01:00.0: bios: version 82.08.77.00.c0<br>=C2=A0 =C2=A0 nouveau 0000:01=
:00.0: fb: -1159778304 MiB GDDR5<br>=C2=A0 =C2=A0 nouveau 0000:01:00.0: bus=
: MMIO read of 00000000 FAULT at 6013d4 [ PRIVRING ]<br>=C2=A0 =C2=A0 nouve=
au 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 10f65c [ PRIVRING ]<br=
>=C2=A0 =C2=A0 nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 17=
e280 [ PRIVRING ]<br>=C2=A0 =C2=A0 nouveau 0000:01:00.0: bus: MMIO read of =
00000000 FAULT at 17e338 [ PRIVRING ]<br><br>=C2=A0 =C2=A0(-1159778304 MiB =
is 0xbadf3000 as a 32-bit value.)<br><br>On 6.12.117 and older kernels, &qu=
ot;MMIO read of 00000000 FAULT at 6013d4<br>[ PRIVRING ]&quot; was already =
logged regularly, so the VGA CRTC registers<br>(PRMCIO, e.g. the read in nv=
km_lockvgac()) are not accessible on this<br>GPU.<br><br>Analysis (from rea=
ding the code, please double-check):<br>- The GPU is not POSTed at boot, so=
 gf100_devinit_preinit() finds bit 1<br>=C2=A0 of 0x2240c clear and sets po=
st =3D true.<br>- The new fallback then reads VGA CRTC 0x00 and 0x1a throug=
h<br>=C2=A0 nvkm_rdvgac(). On this headless GPU those accesses fault (0x601=
3d4)<br>=C2=A0 and return a non-zero error value, so the code concludes the=
 VBIOS<br>=C2=A0 has already run and sets post =3D false.<br>- The VBIOS in=
it tables are therefore skipped, the memory controller<br>=C2=A0 is left un=
initialized (the VRAM size reads back as 0xbadf3000), and<br>=C2=A0 the mac=
hine hangs.<br>- In the 6.12.y backport, the &quot;only works if there&#39;=
s a display engine&quot;<br>=C2=A0 guard is dead code: it tests the return =
value of<br>=C2=A0 nvkm_devinit_disable(), which always returns 0 in this t=
ree. Mainline<br>=C2=A0 uses &quot;if (device-&gt;disp)&quot; instead. That=
 probably would not save this<br>=C2=A0 machine either: the display engine =
does not seem to be disabled here<br>=C2=A0 (with NvForcePost, nouveau acce=
ssed PDISP and faulted at 0x619444),<br>=C2=A0 so mainline is very likely a=
ffected too. I have not tested mainline.<br><br>Possible directions: revert=
 the commit from 6.12.y (and possibly<br>mainline), or only trust the VGA C=
RTC check when the GPU actually<br>decodes legacy VGA (VGA-class PCI device=
) and the reads do not fault.<br><br>Workarounds: blacklisting nouveau, or =
nouveau.config=3DNvForcePost=3D1.<br>NvForcePost only covers the first init=
; we also used runpm=3D0 because<br>the same decision is presumably made ag=
ain on runtime resume.<br><br>I&#39;m happy to test patches.<br><br>#regzbo=
t introduced: 3bc8829ce429<br><br>Thanks,</div><div>Niccol=C3=B2</div></div=
>

--00000000000097ad1d066159ef64--
