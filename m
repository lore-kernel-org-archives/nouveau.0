Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B411D606A31F
	for <nouveau@archiver.kernel.org>; Sun,  6 Dec 2026 01:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgkGSyBd
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 9BAE610EE0D;
	Sun,  6 Dec 2026 01:45:29 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 95C68404E3;
	Sun, 06 Dec 2026 01:45:24 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796521524;
 b=vEYph5KQrUNlXdUYBa6M5rR5FwEjgT8Gsyt6joJkepMUnGnqxrY3JmTC5xespKExUOKMM
 WbHhiW2Qq4b+Zdfhh/6CICtUhHPydEHTB1Nz4vhRsintMAAQOzyLrSEtCpVclIUU7lqyHwO
 XJXKpKC0PJSsIziz/UlApXVVav8HCnEplNFneLstPxGFoGBfVYBAxG+/VJ40kYFLeqhPJde
 phRYszBfs5oKZGBGVckA0h+2yDkwrvFeiWP3fH13kPNPpV8p6OVWm+X69Pi8OJrTQUJR4hq
 5b0RwoD7np+GdgTCGcsuTzG2+8btSiXsLwDYwi+8+iqNjvy/Rn4UQQ1o5gyw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796521524; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=z/Wi82nXn1AM/PYfF3n0qCHQ+CJN+71vGK78lAi/yZg=;
 b=ljDpizi7tT2DuMiuMMQqMYsg858JStMvqX0Z5U+RJt6NavcPchns7W/iQHKjbr/At4cEd
 lVDNjyqqDIZCyySz9d2ASeBbDhL/tejUh7KyXffHIdejsRCAygXbnSV29IcyESa+CNTDBOx
 g/SeRVTC3poX82ID6C0jmIkYK/lfqkanF8qmzWnXSo7oPnDVXVGs4WEj/K7olKnIdWE6eLg
 Ot+3mlSSZZF1yKqOoZS6PgAYBPccbdbfDLDnlLbqQj7hCSpMBWNImoga+pZo9tPLfRrdVyW
 cCLJz+/3nUD36k5m7ycTusJI//vcwONFSjgiDnB78AIfQ3GG3Gc6ZDO6gsKA==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id A156A40188
	for <nouveau@lists.freedesktop.org>; Sat, 05 Dec 2026 22:27:10 +0000 (UTC)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com
 [209.85.218.45])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 8EC2310E11D
	for <nouveau@lists.freedesktop.org>; Sat,  5 Dec 2026 22:27:05 +0000 (UTC)
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c54f99933e8so79094066b.0
        for <nouveau@lists.freedesktop.org>;
 Sat, 05 Dec 2026 14:27:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796509624; cv=none;
        d=google.com; s=arc-20260327;
        b=n5xXVeT4u7CyMjkMRRqKxQwFURicWgQvaOwM60vs3eWyOvcnb5SCrERaAoqj8TqcBO
         v4b2g8QieBC7IlcF98bXaVoi5zftx9bs4qxnobYraafAcyFMLK24OZSd5rJPI8+O4s70
         LF84GF/mDc4Ce/SEJBZtnJHvLYoe64zzK9x4wBDxIrobi9FyeJD01y9dY/fqA+uuLOMc
         Oj6oEKoHo2l9D/5Njfzelk/MN+1B4hf9PFowvCjeuvGsqMzpEO95nctJxOuGnZELT2J8
         cIXZA7IP7BhVeXBv2rED/9QU4zsmGV19W2f3nHBIVfCNAC8mjP4qvbcb19m5QT4XDMFZ
         gskg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=z/Wi82nXn1AM/PYfF3n0qCHQ+CJN+71vGK78lAi/yZg=;
        fh=TvPdpj9s51L+q6iVdWnIf8JRPWtyzFvsSrNX/1hFbzc=;
        b=bD0GzjjwQoOO9Pp3zZsxlOETW0g3wxDiaJ19MGWFQTtzIpDurd0hNE+drNT3tUjnZP
         Fvy06RW5Em7wWgSQfnqBtqrdC+VLtQGy65Uv/+qHnrYcY7G3epk9yUVb/k4EUKkwAN7r
         /0y4EZ019nDSkLfU+Bq/0tiaPxn3lUwepbcqyx3M0yM3A1/ZBmRiT0+ZunjjsxpX6i2V
         v/oN+s7Rf53IU0lxDI2aOH3a0U6FeUHs4lIoTT9S3uWLI9xLhmEZNXrL9NpDk0m5/6ny
         BmXIiLLxX8kKGXdxJrx6SEKJ7NGm0s5icMA7px89R0+TXie+D1Be9DFenkkseRKnXzb0
         sj2g==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796509624; x=1797114424;
 darn=lists.freedesktop.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z/Wi82nXn1AM/PYfF3n0qCHQ+CJN+71vGK78lAi/yZg=;
        b=OgkGSyBd9hi/4ZnfKQwGWRtK+XiGm5Srn4XP/rPbL4enB2snlnmohchS1Sklw71hs7
         yfXDvugu7Usu/rni9AV3JEki7pv3uPGvz1SFrof/dkcnOpQeqT9mlR+csDJZoCAtZGnm
         oC4X4rLrNJ6eFIApPlc3QGHmEQY4NHr48jPs+ImWUjjxGh/etSp+9pa8FGeGpS7yLWRb
         cdR9nOyEtWkf2afsbc6iOYfDEJ5fEcnsDSfKTDGaZKRtI3Q8EBjAa4mdHvcuYjtjP4r3
         IkwP8ecl55gy51m+q1aRXrAmOi8Q6VzCrOMV77tdMeM78BbJQD0aUl7FRHWUxBzDktzk
         Kirg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796509624; x=1797114424;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z/Wi82nXn1AM/PYfF3n0qCHQ+CJN+71vGK78lAi/yZg=;
        b=02sVI7e32/ZfQzqpe5Wk6ILKVj175DPgjfvKYF5HD3FBLo8ArtVN+8fFJC71eyNp5H
         yTRdVDYHLI5CBQBrkFUnBWiHqHlguOqNT5iQXj2UM8EmLdLz+lNdutNdOzgQ2XTR60cU
         ZkUFVmPw32WWdI3FL3Z06ux2PbES1o8iSebV6E6c6xDm/aDxWPtKAE9nY9wTBqqNX2Z4
         h8JeY3JvriRmjbx9vbRTGoP78qaUG2CawmrHO7Lmc1Upa8Aakhc1QZnW1FNxv9oT1JUm
         YkF73HxE0Co6EvO7qGdQiZgXVnbmGU3sKmC+0BBMlD+dt8H8gzFTb/K1yNiNjdwON2wt
         j/sQ==
X-Gm-Message-State: AB4q+uHsD1GcjOx8y3uidHQx/81EUsnlJ3J86zWXEUIPM4kgJ2hNo57G
	lT6tBnPSkAemq3TsewX++sEGylJr/+nGr5c5FZMrw+eupNikInteDViSgyCoZnRwURHddaU8xTA
	LJZPKKEbSiVEccrmKpB8ITU5a/2TDcHwTnFUo3eM=
X-Gm-Gg: AZFdTZfjJwGpldUzIErWISdRtkg3CaB6DnystcCj84aAlg4Uadkd6udLW+Ix8WVgoyP
	HfACJVjzN5wdSrcJmDDnbPVyV020H3cUkd/VcflTgQ0cNelgXFDNdBr7SxbNJqjLl06LxRY9eqf
	UyLEin4qV5RVYbkqcm44LwiEMFwmLuj9Qita/e6DufLP1y1QeeTw10UpnNFM2wsSReLsAvjCsTY
	rloKVnl0H7jtkWWz94Zed9LWdAnt7Zm+OwOtsczvAdDoBp3S1O4OFQXeFwEKl+80FvEG4EHUePc
	3RnUAM+t+8DaM7NeFeQnO7C7zwDUNdtti3EeSAtD9rOQQDEQkKN6WytnhYL8vjuoq7AZOayDh/P
	AoOAnn2ASz7KMfHDCAWVzzjTURWssyEikNXnuZ2DjhbtROfS4jcNNqwg2jZxxVnn3oxqNLydxXK
	eFlmlzihyYiOA=
X-Received: by 2002:a05:6402:1f0f:b0:6ba:857e:ae65 with SMTP id
 4fb4d7f45d1cf-6bcc11608b0mr4074661a12.24.1796509623668; Sat, 05 Dec 2026
 14:27:03 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 17:27:03 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: SirMrCow <sirmrcow@gmail.com>
Date: Sat, 5 Dec 2026 17:27:03 -0500
X-Gm-Features: Aa3M54qsk0ZMj17t_TFmVm7_6yk-Nyc0oMbFMggOvyPpxidRcbcGT00VeIWU7HY
Message-ID: 
 <CAFt4h00GvrXQzu=HnebntN-F+tfe=_E1cbOspLfkzJyDA-bKOw@mail.gmail.com>
Subject: GB206 + GSP-RM 570.144: any pixel clock change hits GFW_BOOT_PROGRESS
 assert, output dies
To: nouveau@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="000000000000f4545a0661ea7d48"
X-MailFrom: sirmrcow@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: JPVG5X5PDTWEIRP7YLAEFOTYE6FFXF3T
X-Message-ID-Hash: JPVG5X5PDTWEIRP7YLAEFOTYE6FFXF3T
X-Mailman-Approved-At: Sun, 06 Dec 2026 01:45:22 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/JPVG5X5PDTWEIRP7YLAEFOTYE6FFXF3T/>
Archived-At: 
 <https://lore.freedesktop.org/CAFt4h00GvrXQzu=HnebntN-F+tfe=_E1cbOspLfkzJyDA-bKOw@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000f4545a0661ea7d48
Content-Type: text/plain; charset="UTF-8"

Hi,

I'm writing my own driver for an RTX 5060 (GB206, 10de:2d05) on a hobby OS,
following nouveau's GB20x recipe with GSP-RM 570.144 (FSP chain of trust,
then GSP-RM INIT_DONE). Booting GSP-RM, the copy engine, and taking over the
display with our own core and window channels all work; the firmware's
1920x1080@60 mode keeps showing our picture.

What fails is any mode change that alters the head's pixel clock. The
monitor
is on DisplayPort (SOR 1, link B, head 0), 4 lanes at RBR from the firmware.

Every core update that reprograms the clock produces a POST_NOCAT_RECORD
whose text is:

"ASSERT" "NV_PGC6_AON_SECURE_SCRATCH_GROUP_05_0_GFW_BOOT_PROGRESS_N"

and afterwards the sink reports lanes locked and aligned (0x77 0x77, align
1)
but SINK_STATUS 0 - no video. This happens:

- with a full nouveau-style mode set (DP_SET_MANUAL_DISPLAYPORT, SOR off,
link off, DFP_ASSIGN_SOR, DP_CTRL training, DP_CONFIG_STREAM, raster and
pixel clock in one core update with the SOR on), at 200 and 144 Hz;
- with only the raster and pixel clock changed (no training, SOR left
attached, still on the firmware's link), at 73 Hz;
- and when the firmware's original 60 Hz raster and clock are then put back.
The armed core state afterwards matches the firmware's word for word
(only the notifier and interlock words differ), yet there is still no video.

Register reads:

- 0x118234 (GROUP_05_0, GFW boot progress) = 0x00000000 before GSP-RM runs,
after INIT_DONE, and after the mode set
- 0x118128 (GROUP_05 priv level mask) = 0x00008b8f
- 0xad00bc (THERM_I2CS_SCRATCH, FSP boot status) = 0xff

Things I already tried: RPC-level sequence numbers as in "nouveau/gsp: use
rpc sequence numbers properly" (no change), GSP-RM's own stream values
(bEnableOverride 0), rewriting the sink's DPCD link registers (they were
already correct).

Questions:

1. Is GFW_BOOT_PROGRESS expected to read 0 on GB20x after an FSP boot, or
should something have set it to COMPLETED (0xff) before GSP-RM starts?
2. Does GSP-RM 570.144 need anything from the host driver before it can
program a new pixel clock on GB20x (an RPC, registry key, or system info
field that nouveau sends and I might be missing)?
3. Has anyone had nouveau change modes (not just keep the boot mode) on a
GB20x board with 570.144?

Happy to share the full boot log or the saved NOCAT records.

Thanks!

--000000000000f4545a0661ea7d48
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi,<br><br>I&#39;m writing my own driver for =
an RTX 5060 (GB206, 10de:2d05) on a hobby OS,<br>following nouveau&#39;s GB=
20x recipe with GSP-RM 570.144 (FSP chain of trust,<br>then GSP-RM INIT_DON=
E). Booting GSP-RM, the copy engine, and taking over the<br>display with ou=
r own core and window channels all work; the firmware&#39;s<br>1920x1080@60=
 mode keeps showing our picture.<br><br>What fails is any mode change that =
alters the head&#39;s pixel clock. The monitor<br>is on DisplayPort (SOR 1,=
 link B, head 0), 4 lanes at RBR from the firmware.<br><br>Every core updat=
e that reprograms the clock produces a POST_NOCAT_RECORD<br>whose text is:<=
br><br>    &quot;ASSERT&quot; &quot;NV_PGC6_AON_SECURE_SCRATCH_GROUP_05_0_G=
FW_BOOT_PROGRESS_N&quot;<br><br>and afterwards the sink reports lanes locke=
d and aligned (0x77 0x77, align 1)<br>but SINK_STATUS 0 - no video. This ha=
ppens:<br><br>- with a full nouveau-style mode set (DP_SET_MANUAL_DISPLAYPO=
RT, SOR off,<br>  link off, DFP_ASSIGN_SOR, DP_CTRL training, DP_CONFIG_STR=
EAM, raster and<br>  pixel clock in one core update with the SOR on), at 20=
0 and 144 Hz;<br>- with only the raster and pixel clock changed (no trainin=
g, SOR left<br>  attached, still on the firmware&#39;s link), at 73 Hz;<br>=
- and when the firmware&#39;s original 60 Hz raster and clock are then put =
back.<br>  The armed core state afterwards matches the firmware&#39;s word =
for word<br>  (only the notifier and interlock words differ), yet there is =
still no video.<br><br>Register reads:<br><br>- 0x118234 (GROUP_05_0, GFW b=
oot progress) =3D 0x00000000 before GSP-RM runs,<br>  after INIT_DONE, and =
after the mode set<br>- 0x118128 (GROUP_05 priv level mask) =3D 0x00008b8f<=
br>- 0xad00bc (THERM_I2CS_SCRATCH, FSP boot status) =3D 0xff<br><br>Things =
I already tried: RPC-level sequence numbers as in &quot;nouveau/gsp: use<br=
>rpc sequence numbers properly&quot; (no change), GSP-RM&#39;s own stream v=
alues<br>(bEnableOverride 0), rewriting the sink&#39;s DPCD link registers =
(they were<br>already correct).<br><br>Questions:<br><br>1. Is GFW_BOOT_PRO=
GRESS expected to read 0 on GB20x after an FSP boot, or<br>   should someth=
ing have set it to COMPLETED (0xff) before GSP-RM starts?<br>2. Does GSP-RM=
 570.144 need anything from the host driver before it can<br>   program a n=
ew pixel clock on GB20x (an RPC, registry key, or system info<br>   field t=
hat nouveau sends and I might be missing)?<br>3. Has anyone had nouveau cha=
nge modes (not just keep the boot mode) on a<br>   GB20x board with 570.144=
?<br><br>Happy to share the full boot log or the saved NOCAT records.<br><b=
r>Thanks!<br></div></body></html>

--000000000000f4545a0661ea7d48--
