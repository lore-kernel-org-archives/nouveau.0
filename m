Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D30606A31A
	for <nouveau@archiver.kernel.org>; Fri, 25 Dec 2026 21:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHT2dF8+
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 4098810E7FB;
	Fri, 25 Dec 2026 21:55:14 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 220A74067F;
	Fri, 25 Dec 2026 21:55:09 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798235708;
 b=Y4il3WCrc8lBGz2UYi4TqsVVyHu7ExlUVFb3neuZivg6PS751Sc/UhXIvyiyVvcrsHCz4
 4o0jFMCnq1WDd57v/bhyiRo+/+Dd296/lr62aWLeSPUTx/+dH1RJ2A2MKGkc3RalNJfVFhE
 oisXFIAi8Uis1w82SqJ3n4kKmRe7Ca42Hno+2hje2hBVK80gUFZsGlIX/MatMO8POXfNR3/
 uiuJO8BXadifNLc1WXKBCPrJAU30qjqucmU2b237Ssi3enVTrUAhHaiocEGGayD0ToTSUmW
 dmGRHBMyaBa94+mWUp0D/kyyMOvqE8sw36OaTbFzcAiPNw1UxEGQXky+W4uA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798235708; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=I8WH/51d8VIHShYSm5KnA2E2OtSLQlSpK5Nv5n2nSXQ=;
 b=rqVNOpWjUesvAO+u8UxrY2WYOZEu6YQgmFx2zSSaei/vrpAjrJ/Xts8BTX9CP9EOSkFaR
 famFJ8wLbhR6CijC3ycl9FeLjxD2S96mtVY/3HBewcHPhCKL5By4eNXfTZWNG5BYGsYnxWU
 2K84Q8S/ZvGUmCmgno/IJRGdXA8uMhP2CERK0poZD05pEDhrniXFpoY36lQ93Cz1O0vVv09
 QqN7rx5+XMBbFjzDzJERlvkbZw3XJ3eNqC9AUCtEMqjbJxeV6AqBEPOu+XwHStHvRxyNco0
 QfNt3879S+lulfLPtw3jef8gs2GV5zxlH98dziCsQIY7FcaS/HvJzZvGPV/A==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 15F344005D
	for <nouveau@lists.freedesktop.org>; Fri, 25 Dec 2026 21:55:06 +0000 (UTC)
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com
 [209.85.167.53])
	by gabe.freedesktop.org (Postfix) with ESMTPS id E775B10E021
	for <nouveau@lists.freedesktop.org>; Fri, 25 Dec 2026 21:55:00 +0000 (UTC)
Received: by mail-lf1-f53.google.com with SMTP id
 2adb3069b0e04-5c5af9ba17bso2516733e87.0
        for <nouveau@lists.freedesktop.org>;
 Fri, 25 Dec 2026 13:55:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798235698; cv=none;
        d=google.com; s=arc-20260327;
        b=i0PSx2btmyXhK/DOyv4yei64zhENOrugvtW/fp08FeklFuetlP7Z+SoQqkSCsmW0Bx
         Tm8bwdiAvn+FwV3kGTMTpxlfTF/nR3Z9ElHppkNPhvRFNaXEkvMcJlsCvzcMYPFeZnH6
         PpokWJGferudarESk2YEp8NdRZTO+RbclLpWOWHA/Cz+MzeZh7/sATnLfvoM8Rb8AaVR
         BtKWaUZEcIrkuC0mR+APTWhZiF1jGi1jcLcaZ9oA/tVWOIGaFX+T+q+o4Eo5wrmVldUB
         LfBU1uX+mEpDF8Yl4NH3isKbDoO78Dq6fhISjNXzb5w6xqBDKz3gpGp/aOqWAR1IHZW6
         bxkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I8WH/51d8VIHShYSm5KnA2E2OtSLQlSpK5Nv5n2nSXQ=;
        fh=K2Qs8p7/sRdCk/S47VbK3ZCzV4BICWh26taGAJ61Eg0=;
        b=gZxInSJysDtqCk+BDb9zyqKf5mf9lE+1yDF7+VlkICfgRU7+xjWtvPOtNlUKAQi3By
         86DMWgmxphLsrNsq7Vllb9eyn3IJTbSu6DTKNGmrVUSw0QxF7EwCqr7WzvNvOWnYmuHf
         ekO2o4oP85UClowafJXqVavR+YTCENApwOZ2Pk+2XvWpRFP1NRXIlRlEyg//QdN8acra
         jvbwPHYLJw/pPeZdrR/oL0p9DRuvJMY+UtZfgRt8D+MzAXT4awf70Ebis82ZLd37N+H5
         uxdI9CghBnKanLsChru5z/f63i01h0hdNq01oNk00/JyVo51oXkAPz5/ovCr65NDIQj2
         R0vQ==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235698; x=1798840498;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I8WH/51d8VIHShYSm5KnA2E2OtSLQlSpK5Nv5n2nSXQ=;
        b=iHT2dF8+qfjoKHPaTbR1mc0tG4tVidoo9iFqTiJ9prglCzXR55VEYLs/wxiBZTX85b
         56/FeKDupoyoUGa6ygUDhzyTsAzvDEzbbOC2/DcTJwOpJKNd6OwUjeZoV7p+95rgRjX6
         v8+9qOW5J61fbiBno/xM1P7Pyvwpy52eR/VvbIufVsIVzmixVZanIpKD3/zs0YuamwB2
         qCDp3FL0joF+0Ou8tuy56n+XIKXHAmpxVgsGemyPh7Ii5vYPwbLOhHsQG+4JZc3tRJ3k
         mE4UGJf7SLGUb+XDCKBvuR7lJSoMVtdfGMioUdr3ZB/ufzYQx+VrjmJaxRuGFIuZ5HvI
         Eu5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235698; x=1798840498;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I8WH/51d8VIHShYSm5KnA2E2OtSLQlSpK5Nv5n2nSXQ=;
        b=owzUkdYD/5JPuI7HrdQLfAUQt5iuSIx+cPVX+t8QOMMRxmw5MvI2Jn0bQ6b8bzoIQA
         4sATKsvRfoiq5WCby2HTgTAYEM01RzIWIjBycbwiwduqsRvUbSFrxIFj6bPV7EBq1UGn
         Qq4TbG5jlVyzM5eHmmZvS0Qw5CWt/uOGixDm2/es21S8Nw/vzWuh9A9XqjoI5Cxif0KU
         wDxZHBrRLvGtFDphaIWOdVnfezZdt239/CxByEOl+l/0STVYy5XuSMSfsX+NwpnKyYWC
         WK/lBpj6qXhKDdaCl4O32nreKEliQKAmA7ujZlqtBuegIaAl7Yz6cLV721FZbC4P92uN
         nUow==
X-Gm-Message-State: AB4q+uGD3III93OTJZ+Cdm1nnrF5X2EPovyNVC7tvGxfeaoJ6EZw6aP0
	X1SblZzlPVvx91ba0VFjhgUpmQxh5LtDto1tqWUQEmGpT3yZUrQuvVEtezax6XZQgfoYadXIl1w
	BbY3KuNlApS38Gfl2ZA132ITRp4kUwqhELmxGguo=
X-Gm-Gg: AZFdTZfuS9lS3K4UdZH0egtcs7KQfzJ1oLZwv+JnDw/nTxUjOZcAImSADC6qnnOl3tH
	VjP+Yrpjg2MrCwoR36HH1P4/Wufbd1WENa0itxt7KHJa3ea6JY82/v/1AYMmaQvam+y7XtFCZTM
	YxV7OARSnaFy+OmYCqnNgf0oPGlWft3qkOv77CQGkOFc3IzhGKnRDM+hYMeiMmJCHf2Jp6H4+kA
	AykosEeNgHpS28e6HBkyAW3BVYflbCbh5Gdg14jhfcAIsIH8vJDaMxLuelzJKANpcqWxFwBNckS
	/VeKpSPYCU0sL91SvnoKIV5Let6HE7zQVp2gqwy5obwwkXRRqla1vC2/Mrnvtj48GubbTBOcAyl
	7yoxmNl9GAZCbZXzCxwduwlD/egF7ICm0aEbG8uzCfi/FqD6sbBXZteZhcNN2Uy9N9ZG4udZ8lh
	JoJ9d26Ey+bD596sBiYaBjV4DkIuYMFWZwjnhEytgqmk8=
X-Received: by 2002:a05:6512:3e16:b0:5c5:cfe1:37c9 with SMTP id
 2adb3069b0e04-5c5cfe13d4fmr1137578e87.20.1798235698182; Fri, 25 Dec 2026
 13:54:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: 
 <CALHNRZ8ngy6dqcjpA5v6=opDyisivGztE32uvNS+VRsOGhuY_g@mail.gmail.com>
In-Reply-To: 
 <CALHNRZ8ngy6dqcjpA5v6=opDyisivGztE32uvNS+VRsOGhuY_g@mail.gmail.com>
From: Aaron Kling <webgeek1234@gmail.com>
Date: Fri, 25 Dec 2026 15:54:46 -0600
X-Gm-Features: Aa3M54qtXNHahxO9H2nvGz97jI8Og8vCtuaGBBXBlXrpJt0UJdY-j9OlUes05uM
Message-ID: 
 <CALHNRZ_FVq2GV2ZosZiPN3vSVF-a=f_aAx9QAVu-Xoe=JBTpbw@mail.gmail.com>
Subject: Re: [BUG] drm/nouveau: Tegra186 Broken Rendering
To: nouveau@lists.freedesktop.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Message-ID-Hash: ZJ4ZDGBBHIXGDC67KWEEDI63LWDZOOFH
X-Message-ID-Hash: ZJ4ZDGBBHIXGDC67KWEEDI63LWDZOOFH
X-MailFrom: webgeek1234@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/ZJ4ZDGBBHIXGDC67KWEEDI63LWDZOOFH/>
Archived-At: 
 <https://lore.freedesktop.org/CALHNRZ_FVq2GV2ZosZiPN3vSVF-a=f_aAx9QAVu-Xoe=JBTpbw@mail.gmail.com/>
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

Thanks to Mikko, GV11B is now supported in nouveau. And using
zink+nvk, I am able to boot LineageOS roughly on par with GP10B,
though gallium is seems to be missing a several things needed for it.
Using such, I have confirmed that GV11B has the same broken rendering
issue that GP10B does. Mikko, did you see anything similar to this
during the bringup process? I have noticed that the issue does not
happen during heavy 3d rendering such a 3dmark benchmarks, but it is
very prevalent in the android ui.

A few weeks back, I tried several more things on t186 to narrow down
the cause. Trying to set the watermarks and similar dc registers to
match l4t under load. Setting the display mc latency allow to max.
Programming ptsa to max values. None of this made any difference
whatsoever. I still have no idea what's causing the problem.

Aaron

On Mon, May 18, 2026 at 3:31=E2=80=AFAM Aaron Kling <webgeek1234@gmail.com>=
 wrote:
>
> Tegra186 rendering with nouveau is broken. See the p2771 video
> attached to the related freedesktop issue [0] for an example. This
> recording is via a pikvm and starts from boot. The bootloader logos
> are fine, but around 33 seconds in when the kernel starts rendering
> the LineageOS boot animation, there is intermittent breakage.
>
> It has been suggested that this could be the display clocks being too
> low, but all the clocks with 'disp' in the name are set to max_rate
> except for nvdisplay_dsc and raising that to max via the bpmp debugfs
> nodes makes no difference. The rate of the gpc clock also appears to
> make no difference, if anything higher makes the problem worse. My
> understanding is that gpc is the only clock that the kernel needs to
> touch to scale the gpu clocks, and bpmp handles the rest. This issue
> also existed before I implemented gp10b pstate support in nouveau, and
> the subsequent devfreq support.
>
> Does anyone have ideas what could be causing this? Or anywhere further
> to look to debug this?
>
> Aaron
>
> [0] https://gitlab.freedesktop.org/drm/tegra/-/work_items/10
