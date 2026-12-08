Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74896606A31D
	for <nouveau@archiver.kernel.org>; Wed,  9 Dec 2026 15:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWzGqoKQ
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 576F51123FD;
	Wed,  9 Dec 2026 15:59:00 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 51BB740690;
	Wed, 09 Dec 2026 15:58:55 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796831935;
 b=hNVHg6W1dPq0a9e/DiPdExRRZ5BE/+Gy1mO7P3ENUVmUfE3itceETElKTE/fbdhvjRUTM
 e+GZ1kdrNHTSi1/21JEQZwJKqHDun8F0HEsBCWpZ99r75jehNYj/NDE3OQvgtjfM4ufAqCj
 SaQRRC+rOG0m1zwO9yQnXiiwT9VZY5CZy1DH5OlHpV2RAe02x+zEV/fwQj3fLLP3DzLK916
 qzbQE/R4GLds1738AN0zIzslIJbacg0NI9B/4S1w3CuwJtZ7BTRzZS/R0JwXjB4Ka1pFUeD
 iO6i26FEvM08xPPbCZ3UtRmG/KZri9SVSjzkotH6EwQk2Lvlk3V4usicL0Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796831935; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=x4Sk5LOt4/zqsS4qoymtmZP3twRLVfaBVB4hTUIUovw=;
 b=I4aOKr5zx55xKtwC7KIXWxGvpzQ5uboR/tbjRRvXsZZCpSR7AqMTmzFI/GDRZxtL9WfWx
 dtrKWi9ohSUBS7bBkSLLuPtydkaJ9jcWMN2MZ997q9zhSTA/pXQcHtS9JOfzBFnHQr8KRcQ
 +b70Qv+4PdKv5Hd6yiFIF9dguAPFOpzrWL5grKvmA4N6sb+skWZOyeVafNVSQLBIyYF2Wkn
 Ijv3fjjC9Ju+1cwxH7HwA8eXd03nrbAA5tRpAg+Kt3doA3mYhbLedw3IT98oSJJ25RZiH2Q
 qKNYoUBK7WtWqg4ObP3nbPJ3Bf9WTxmjxlsugA6D/N5TWk4+MUHpGBVzjC9g==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 9637840280
	for <nouveau@lists.freedesktop.org>; Tue, 08 Dec 2026 18:26:10 +0000 (UTC)
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com
 [209.85.214.176])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 837FA10E96C
	for <nouveau@lists.freedesktop.org>; Tue,  8 Dec 2026 18:26:05 +0000 (UTC)
Received: by mail-pl1-f176.google.com with SMTP id
 d9443c01a7336-2f02f04a426so1363845ad.1
        for <nouveau@lists.freedesktop.org>;
 Tue, 08 Dec 2026 10:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754365; x=1797359165;
 darn=lists.freedesktop.org;
        h=to:message-id:subject:date:mime-version:from
         :content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x4Sk5LOt4/zqsS4qoymtmZP3twRLVfaBVB4hTUIUovw=;
        b=cWzGqoKQs5I0mBmYrsVYVHyRmwcxUqGFSTuJnPCm2urVB2X6oHnxVGo1ZZmrNhL9SJ
         zC8U2VA0/8TbuLoz5BjsNwcry/C1S9RyC5OClMiZ0rgyAvj9b+R7PP2Nbon4pAaALasJ
         VL1DJ2Ng49kW5WhoWutjCBObPjx3OlC5hXqHuXVS17jkl+L83Ev1QsTgVSoQRzmy8Bxw
         KMFqtkY9Bp2ayrAWulv2pF/VOPFwDHOgs5JDAH3sqlsyZFccpXOffZlAetEwWmX6REon
         hQOabFcfFiUtrR3vh5aRl9WI6YZqUAHyPFGe9oGPyzQDRfFCOojREO3PeULTCGkohJ1W
         ny2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754365; x=1797359165;
        h=to:message-id:subject:date:mime-version:from
         :content-transfer-encoding:content-type:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x4Sk5LOt4/zqsS4qoymtmZP3twRLVfaBVB4hTUIUovw=;
        b=H5JPM7AxqzKaSPhpKqtoTRM2X5nnoicZAeXirhYFC7S81fKXDMaXSXdXlgfAUMNDh2
         d+biGJFkIgZ7eOjVJLVduslyVij+GCNdxRmWLiIyQAQnVJrDZy4uvRoEL1J8q/7+ufqd
         x36suckidXt19NIhUCvVtwh48W0+Rj8zw+i5lbgB+SrmihIxHtNd/GdYLfci9zuEAm2K
         VFK9SjLjRm6DTTrdgs+6ctjMFK5j1WJbgeIMakaC/YNAt0iJAtL8dx0+3vDmPjuc8FI9
         yo1l9SY0dSyrs+y2t5tWOtH2XEQJ/AwhCxplUHT0a/ocwJDPQZAryez/45HBO3GQ8tKU
         LwTA==
X-Gm-Message-State: AB4q+uGkMsope4i7PNIG9xZDpxBJNrqJEfFtGnjB8PdJTlrHlt2wIesr
	5RKHyg9Muxmn1RWJBY6Edp3vEtBExxU96KvTbgHJK1yyYWUHiNQ7cxNyWlRa5DxP
X-Gm-Gg: AZFdTZe4X871/5tRZWJATUdEuk63RC1U8Ny4GpqqIyrVL++MjtA1ym5yuuFuCFQb7WD
	2Z1FgwgEAyLchtPVDgJf4iwzqGP6lPPkRSEmp8i+G1+3KzrnS7rsGJZm8NQ2TLpRP6qmczAckd/
	JOSG4R7UtJW/k5uZtjmG8O5GtVjHaEQmAskLoW05RPmYxmkbGG4J+w1E4wg69eP6QyUh7YgW9pj
	rL8kTaqWaoUBDhcAJg50D4/nI9G+m2qIrCIz8A9Avzlu7rYT8/7xoM/NKrgDdRMOc9701uVTv7q
	9e1+3gLmKY3yLyvyHSeUNK1olALdx84v7kFFWK1mqyQsp/tYgTWPBcLQs5dIaam+Gkrx703l8/k
	98/OxBEZ7VCGqkiHTCJbpiO+pLeQFTZexyt565e4AD/LgZqFXAj5cduQYl1ObN4qRJ1tdL6v5n3
	Kww/XB/grqCqLKR/0XsqGFzrjLaZDfmp1X/hYQrW3C2c03N2xpLXi6Leu66MAki7xWT2ygaWbJC
	bdlNBWqg4VrlXPqNwyXvtB250m3CW44xNsJf60rpExQGF7pBfBORzIfjjVnEEyD8N/u1FmW9k2M
	XUEjVQcDmnsJQcAoPpoTf0Ucs/2qMLIONMx6fJq7D5XINhPev87Ho81B4FbnjBgHHSrW/E2PORY
	J5Fzh
X-Received: by 2002:a17:903:1986:b0:2f0:6cc3:74ec with SMTP id
 d9443c01a7336-2f42c42f48cmr370385ad.12.1796754364927;
        Tue, 08 Dec 2026 10:26:04 -0800 (PST)
Received: from smtpclient.apple (bb121-7-49-5.singnet.com.sg. [121.7.49.5])
        by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3f1057sm203855ad.56.2026.12.08.10.26.04
        for <nouveau@lists.freedesktop.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:26:04 -0800 (PST)
Content-Type: multipart/alternative;
 boundary=Apple-Mail-39BD1609-4397-430C-8D58-A64A790D031B
Content-Transfer-Encoding: 7bit
From: Vera Rave <fitnesscoachrave@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (1.0)
Date: Wed, 9 Dec 2026 02:25:52 +0800
Subject: =?utf-8?Q?MacBook6,1_with_NVIDIA_C79_=E2=80=93_question_about_pr?=
 =?utf-8?Q?oposed_Mini_DisplayPort_fix?=
Message-Id: <D85C18C7-6BE4-4CF2-B2BA-1CA3F22F416D@gmail.com>
To: nouveau@lists.freedesktop.org
X-Mailer: iPhone Mail (24B156)
X-MailFrom: fitnesscoachrave@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: WMAOIGYMC7VJKTBFKHC4Q5JBMGDC4PIS
X-Message-ID-Hash: WMAOIGYMC7VJKTBFKHC4Q5JBMGDC4PIS
X-Mailman-Approved-At: Wed, 09 Dec 2026 15:58:53 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/WMAOIGYMC7VJKTBFKHC4Q5JBMGDC4PIS/>
Archived-At: 
 <https://lore.freedesktop.org/D85C18C7-6BE4-4CF2-B2BA-1CA3F22F416D@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=2.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNWANTED_DEVICE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Level: **
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--Apple-Mail-39BD1609-4397-430C-8D58-A64A790D031B
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello Nouveau developers,

I am writing to ask for some guidance regarding a Mini DisplayPort problem o=
n my older Apple MacBook.

My computer is:

Model: MacBook6,1 (Late 2009, 13-inch)
Graphics: NVIDIA GeForce 9400M (C79)
PCI ID: 10de:0863
Operating system: Linux Mint 22.3 Xfce, based on Ubuntu 24.04
Nouveau driver
Kernel versions tested: 7.0.0-44-generic and 6.14.0-37-generic
My external Mini DisplayPort output does not appear in /sys/class/drm. The o=
nly display connector listed is LVDS-1, which is the built-in screen.

I have also checked xrandr and the DRM debug state. Both show only the inter=
nal display connector.

I previously used this MacBook with macOS High Sierra, and the same Belkin M=
ini DisplayPort-to-HDMI adapter and HDMI cable worked with my Panasonic tele=
vision.

I recently found the September 2026 patch series by Daniele Parravicini:

=E2=80=9C[PATCH 0/2] drm/nouveau: fix dual-mode DisplayPort connectors losin=
g the output=E2=80=9D

The reported MacBook5,1 has the same NVIDIA C79 / GeForce 9400M graphics chi=
p, and its symptoms appear remarkably similar to mine.

Could you please advise:

Is this patch series still being considered or reviewed?
Would the proposed changes potentially apply to my MacBook6,1?
Is there a safe test kernel or patch version available that I could try with=
out having to build a kernel myself?
I am not an experienced Linux user, so I would be very grateful for any guid=
ance or a straightforward testing procedure.

Thank you very much for your time and for your work on Nouveau.

Kind regards,

A Linux Mint user



--Apple-Mail-39BD1609-4397-430C-8D58-A64A790D031B
Content-Type: text/html;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html class=3D"apple-mail-supports-explicit-dark-mode"><head><meta http-equi=
v=3D"content-type" content=3D"text/html; charset=3Dutf-8"></head><body dir=3D=
"auto"><p style=3D"margin: 0px 0px 12px; font-style: normal; font-variant-ca=
ps: normal; font-width: normal; font-size: 20px; line-height: normal; font-f=
amily: Times New Roman; font-size-adjust: none; font-kerning: auto; font-var=
iant-alternates: normal; font-variant-ligatures: normal; font-variant-numeri=
c: normal; font-variant-east-asian: normal; font-variant-position: normal; f=
ont-variant-emoji: normal; font-feature-settings: normal; font-optical-sizin=
g: auto; font-variation-settings: normal; -webkit-text-stroke-width: 0px; -w=
ebkit-text-stroke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">=
Hello Nouveau developers,</span></p>
<p style=3D"margin: 0px 0px 12px; font-style: normal; font-variant-caps: nor=
mal; font-width: normal; font-size: 20px; line-height: normal; font-family: T=
imes New Roman; font-size-adjust: none; font-kerning: auto; font-variant-alt=
ernates: normal; font-variant-ligatures: normal; font-variant-numeric: norma=
l; font-variant-east-asian: normal; font-variant-position: normal; font-vari=
ant-emoji: normal; font-feature-settings: normal; font-optical-sizing: auto;=
 font-variation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-te=
xt-stroke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">I am wri=
ting to ask for some guidance regarding a Mini DisplayPort problem on my old=
er Apple MacBook.</span></p>
<p style=3D"margin: 0px 0px 12px; font-style: normal; font-variant-caps: nor=
mal; font-width: normal; font-size: 20px; line-height: normal; font-family: T=
imes New Roman; font-size-adjust: none; font-kerning: auto; font-variant-alt=
ernates: normal; font-variant-ligatures: normal; font-variant-numeric: norma=
l; font-variant-east-asian: normal; font-variant-position: normal; font-vari=
ant-emoji: normal; font-feature-settings: normal; font-optical-sizing: auto;=
 font-variation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-te=
xt-stroke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">My compu=
ter is:</span></p>
<ul class=3D"MailOutline">
<li style=3D"margin: 0px; font-style: normal; font-variant-caps: normal; fon=
t-width: normal; font-size: 20px; line-height: normal; font-family: Times Ne=
w Roman; font-size-adjust: none; font-kerning: auto; font-variant-alternates=
: normal; font-variant-ligatures: normal; font-variant-numeric: normal; font=
-variant-east-asian: normal; font-variant-position: normal; font-variant-emo=
ji: normal; font-feature-settings: normal; font-optical-sizing: auto; font-v=
ariation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-text-stro=
ke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">Model: MacBook6=
,1 (Late 2009, 13-inch)</span></li>
<li style=3D"margin: 0px; font-style: normal; font-variant-caps: normal; fon=
t-width: normal; font-size: 20px; line-height: normal; font-family: Times Ne=
w Roman; font-size-adjust: none; font-kerning: auto; font-variant-alternates=
: normal; font-variant-ligatures: normal; font-variant-numeric: normal; font=
-variant-east-asian: normal; font-variant-position: normal; font-variant-emo=
ji: normal; font-feature-settings: normal; font-optical-sizing: auto; font-v=
ariation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-text-stro=
ke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">Graphics: NVIDI=
A GeForce 9400M (C79)</span></li>
<li style=3D"margin: 0px; font-style: normal; font-variant-caps: normal; fon=
t-width: normal; font-size: 20px; line-height: normal; font-family: Times Ne=
w Roman; font-size-adjust: none; font-kerning: auto; font-variant-alternates=
: normal; font-variant-ligatures: normal; font-variant-numeric: normal; font=
-variant-east-asian: normal; font-variant-position: normal; font-variant-emo=
ji: normal; font-feature-settings: normal; font-optical-sizing: auto; font-v=
ariation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-text-stro=
ke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">PCI ID: 10de:08=
63</span></li>
<li style=3D"margin: 0px; font-style: normal; font-variant-caps: normal; fon=
t-width: normal; font-size: 20px; line-height: normal; font-family: Times Ne=
w Roman; font-size-adjust: none; font-kerning: auto; font-variant-alternates=
: normal; font-variant-ligatures: normal; font-variant-numeric: normal; font=
-variant-east-asian: normal; font-variant-position: normal; font-variant-emo=
ji: normal; font-feature-settings: normal; font-optical-sizing: auto; font-v=
ariation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-text-stro=
ke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">Operating syste=
m: Linux Mint 22.3 Xfce, based on Ubuntu 24.04</span></li>
<li style=3D"margin: 0px; font-style: normal; font-variant-caps: normal; fon=
t-width: normal; font-size: 20px; line-height: normal; font-family: Times Ne=
w Roman; font-size-adjust: none; font-kerning: auto; font-variant-alternates=
: normal; font-variant-ligatures: normal; font-variant-numeric: normal; font=
-variant-east-asian: normal; font-variant-position: normal; font-variant-emo=
ji: normal; font-feature-settings: normal; font-optical-sizing: auto; font-v=
ariation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-text-stro=
ke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">Nouveau driver<=
/span></li>
<li style=3D"margin: 0px; font-style: normal; font-variant-caps: normal; fon=
t-width: normal; font-size: 20px; line-height: normal; font-family: Times Ne=
w Roman; font-size-adjust: none; font-kerning: auto; font-variant-alternates=
: normal; font-variant-ligatures: normal; font-variant-numeric: normal; font=
-variant-east-asian: normal; font-variant-position: normal; font-variant-emo=
ji: normal; font-feature-settings: normal; font-optical-sizing: auto; font-v=
ariation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-text-stro=
ke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">Kernel versions=
 tested: 7.0.0-44-generic and 6.14.0-37-generic</span></li>
</ul>
<p style=3D"margin: 0px 0px 12px; font-style: normal; font-variant-caps: nor=
mal; font-width: normal; font-size: 20px; line-height: normal; font-family: T=
imes New Roman; font-size-adjust: none; font-kerning: auto; font-variant-alt=
ernates: normal; font-variant-ligatures: normal; font-variant-numeric: norma=
l; font-variant-east-asian: normal; font-variant-position: normal; font-vari=
ant-emoji: normal; font-feature-settings: normal; font-optical-sizing: auto;=
 font-variation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-te=
xt-stroke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">My exter=
nal Mini DisplayPort output does not appear in </span><span style=3D"font-fa=
mily: Courier; font-kerning: none;">/sys/class/drm</span><span style=3D"font=
-kerning: none;">. The only display connector listed is </span><span style=3D=
"font-family: Courier; font-kerning: none;">LVDS-1</span><span style=3D"font=
-kerning: none;">, which is the built-in screen.</span></p>
<p style=3D"margin: 0px 0px 12px; font-style: normal; font-variant-caps: nor=
mal; font-width: normal; font-size: 20px; line-height: normal; font-family: T=
imes New Roman; font-size-adjust: none; font-kerning: auto; font-variant-alt=
ernates: normal; font-variant-ligatures: normal; font-variant-numeric: norma=
l; font-variant-east-asian: normal; font-variant-position: normal; font-vari=
ant-emoji: normal; font-feature-settings: normal; font-optical-sizing: auto;=
 font-variation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-te=
xt-stroke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">I have a=
lso checked </span><span style=3D"font-family: Courier; font-kerning: none;"=
>xrandr</span><span style=3D"font-kerning: none;"> and the DRM debug state. B=
oth show only the internal display connector.</span></p>
<p style=3D"margin: 0px 0px 12px; font-style: normal; font-variant-caps: nor=
mal; font-width: normal; font-size: 20px; line-height: normal; font-family: T=
imes New Roman; font-size-adjust: none; font-kerning: auto; font-variant-alt=
ernates: normal; font-variant-ligatures: normal; font-variant-numeric: norma=
l; font-variant-east-asian: normal; font-variant-position: normal; font-vari=
ant-emoji: normal; font-feature-settings: normal; font-optical-sizing: auto;=
 font-variation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-te=
xt-stroke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">I previo=
usly used this MacBook with macOS High Sierra, and the same Belkin Mini Disp=
layPort-to-HDMI adapter and HDMI cable worked with my Panasonic television.<=
/span></p>
<p style=3D"margin: 0px 0px 12px; font-style: normal; font-variant-caps: nor=
mal; font-width: normal; font-size: 20px; line-height: normal; font-family: T=
imes New Roman; font-size-adjust: none; font-kerning: auto; font-variant-alt=
ernates: normal; font-variant-ligatures: normal; font-variant-numeric: norma=
l; font-variant-east-asian: normal; font-variant-position: normal; font-vari=
ant-emoji: normal; font-feature-settings: normal; font-optical-sizing: auto;=
 font-variation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-te=
xt-stroke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">I recent=
ly found the September 2026 patch series by Daniele Parravicini:</span></p>
<p style=3D"margin: 0px 0px 12px; font-style: normal; font-variant-caps: nor=
mal; font-width: normal; font-size: 20px; line-height: normal; font-family: T=
imes New Roman; font-size-adjust: none; font-kerning: auto; font-variant-alt=
ernates: normal; font-variant-ligatures: normal; font-variant-numeric: norma=
l; font-variant-east-asian: normal; font-variant-position: normal; font-vari=
ant-emoji: normal; font-feature-settings: normal; font-optical-sizing: auto;=
 font-variation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-te=
xt-stroke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">=E2=80=9C=
[PATCH 0/2] drm/nouveau: fix dual-mode DisplayPort connectors losing the out=
put=E2=80=9D</span></p>
<p style=3D"margin: 0px 0px 12px; font-style: normal; font-variant-caps: nor=
mal; font-width: normal; font-size: 20px; line-height: normal; font-family: T=
imes New Roman; font-size-adjust: none; font-kerning: auto; font-variant-alt=
ernates: normal; font-variant-ligatures: normal; font-variant-numeric: norma=
l; font-variant-east-asian: normal; font-variant-position: normal; font-vari=
ant-emoji: normal; font-feature-settings: normal; font-optical-sizing: auto;=
 font-variation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-te=
xt-stroke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">The repo=
rted MacBook5,1 has the same NVIDIA C79 / GeForce 9400M graphics chip, and i=
ts symptoms appear remarkably similar to mine.</span></p>
<p style=3D"margin: 0px 0px 12px; font-style: normal; font-variant-caps: nor=
mal; font-width: normal; font-size: 20px; line-height: normal; font-family: T=
imes New Roman; font-size-adjust: none; font-kerning: auto; font-variant-alt=
ernates: normal; font-variant-ligatures: normal; font-variant-numeric: norma=
l; font-variant-east-asian: normal; font-variant-position: normal; font-vari=
ant-emoji: normal; font-feature-settings: normal; font-optical-sizing: auto;=
 font-variation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-te=
xt-stroke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">Could yo=
u please advise:</span></p>
<ol class=3D"MailOutline">
<li style=3D"margin: 0px; font-style: normal; font-variant-caps: normal; fon=
t-width: normal; font-size: 20px; line-height: normal; font-family: Times Ne=
w Roman; font-size-adjust: none; font-kerning: auto; font-variant-alternates=
: normal; font-variant-ligatures: normal; font-variant-numeric: normal; font=
-variant-east-asian: normal; font-variant-position: normal; font-variant-emo=
ji: normal; font-feature-settings: normal; font-optical-sizing: auto; font-v=
ariation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-text-stro=
ke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">Is this patch s=
eries still being considered or reviewed?</span></li>
<li style=3D"margin: 0px; font-style: normal; font-variant-caps: normal; fon=
t-width: normal; font-size: 20px; line-height: normal; font-family: Times Ne=
w Roman; font-size-adjust: none; font-kerning: auto; font-variant-alternates=
: normal; font-variant-ligatures: normal; font-variant-numeric: normal; font=
-variant-east-asian: normal; font-variant-position: normal; font-variant-emo=
ji: normal; font-feature-settings: normal; font-optical-sizing: auto; font-v=
ariation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-text-stro=
ke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">Would the propo=
sed changes potentially apply to my MacBook6,1?</span></li>
<li style=3D"margin: 0px; font-style: normal; font-variant-caps: normal; fon=
t-width: normal; font-size: 20px; line-height: normal; font-family: Times Ne=
w Roman; font-size-adjust: none; font-kerning: auto; font-variant-alternates=
: normal; font-variant-ligatures: normal; font-variant-numeric: normal; font=
-variant-east-asian: normal; font-variant-position: normal; font-variant-emo=
ji: normal; font-feature-settings: normal; font-optical-sizing: auto; font-v=
ariation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-text-stro=
ke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">Is there a safe=
 test kernel or patch version available that I could try without having to b=
uild a kernel myself?</span></li>
</ol>
<p style=3D"margin: 0px 0px 12px; font-style: normal; font-variant-caps: nor=
mal; font-width: normal; font-size: 20px; line-height: normal; font-family: T=
imes New Roman; font-size-adjust: none; font-kerning: auto; font-variant-alt=
ernates: normal; font-variant-ligatures: normal; font-variant-numeric: norma=
l; font-variant-east-asian: normal; font-variant-position: normal; font-vari=
ant-emoji: normal; font-feature-settings: normal; font-optical-sizing: auto;=
 font-variation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-te=
xt-stroke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">I am not=
 an experienced Linux user, so I would be very grateful for any guidance or a=
 straightforward testing procedure.</span></p>
<p style=3D"margin: 0px 0px 12px; font-style: normal; font-variant-caps: nor=
mal; font-width: normal; font-size: 20px; line-height: normal; font-family: T=
imes New Roman; font-size-adjust: none; font-kerning: auto; font-variant-alt=
ernates: normal; font-variant-ligatures: normal; font-variant-numeric: norma=
l; font-variant-east-asian: normal; font-variant-position: normal; font-vari=
ant-emoji: normal; font-feature-settings: normal; font-optical-sizing: auto;=
 font-variation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-te=
xt-stroke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">Thank yo=
u very much for your time and for your work on Nouveau.</span></p>
<p style=3D"margin: 0px 0px 12px; font-style: normal; font-variant-caps: nor=
mal; font-width: normal; font-size: 20px; line-height: normal; font-family: T=
imes New Roman; font-size-adjust: none; font-kerning: auto; font-variant-alt=
ernates: normal; font-variant-ligatures: normal; font-variant-numeric: norma=
l; font-variant-east-asian: normal; font-variant-position: normal; font-vari=
ant-emoji: normal; font-feature-settings: normal; font-optical-sizing: auto;=
 font-variation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-te=
xt-stroke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">Kind reg=
ards,</span></p>
<p style=3D"margin: 0px 0px 12px; font-style: normal; font-variant-caps: nor=
mal; font-width: normal; font-size: 20px; line-height: normal; font-family: T=
imes New Roman; font-size-adjust: none; font-kerning: auto; font-variant-alt=
ernates: normal; font-variant-ligatures: normal; font-variant-numeric: norma=
l; font-variant-east-asian: normal; font-variant-position: normal; font-vari=
ant-emoji: normal; font-feature-settings: normal; font-optical-sizing: auto;=
 font-variation-settings: normal; -webkit-text-stroke-width: 0px; -webkit-te=
xt-stroke-color: rgb(0, 0, 0);"><span style=3D"font-kerning: none;">A Linux M=
int user</span></p><div><span style=3D"font-kerning: none;"><br></span></div=
><div dir=3D"ltr"></div></body></html>=

--Apple-Mail-39BD1609-4397-430C-8D58-A64A790D031B--
