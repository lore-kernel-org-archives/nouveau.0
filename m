Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756E3606A31D
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 16:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yN5xwuUb
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 5E46010F4D8;
	Mon,  7 Dec 2026 16:50:44 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 48353405B0;
	Mon, 07 Dec 2026 16:50:39 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796662239;
 b=f88eGPMaRubLNuNjPKjzn31Pm3DTAlsjal1tJ2Tk91usbpcipXw1xr99fNqmmJgOwBVqJ
 /YpAds8MEIs7+j0DOGXf4zF3gIiTgvIGVKelXdh+S9CIgWwMf+avvGdFe8VMrof5bOs8xuO
 WYFlrTjF6UmAkB2usqwQsomkCf/yn7hIAVuUExxTmxYXYLMoQWTYIqDvC9ephGEBl6Qg0s0
 u6aRhmcdcGUdwFJtLQSNvpqlbn+6Nr6+jAx9/lcKK1+KaMhlo6AtS/Qa4hNCK7+14uF+7Np
 POz369pGisWPxBxe/DL/+mxCQdGmG6XVpGxDmhjL0/rxR5Bpd8h2hwxBXavQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796662239; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=arudqdc1Eqgtv1JrL+03ZHD65i04rKZIqQgnM0Op80Y=;
 b=v4R+78dl0fWY1TG+eGi4rcim82ub2hkkQrkKGQcxc2Q7liEp2wchGavA9PrMogmY2IBTi
 kfK+tNjbslqGPWMyFCkNbYIvx4MPXYZls3J8yHue4Z9MsZWouCb7GXIjQQ+e/MuMF1Uj5y4
 n+8ykVVhX7LHei7BARRmxbyxHdLSrVJ6IENJIh1K9W/4/Ex1+wIqYTQjMEgDsEbwy2cVo8v
 3LsUTYG8LSHRtW28zOR9olxxwjnU2JpDnk2Yx1+M5w888OzElgKMqOzG3tFypHB3IRxNiD7
 4lRZdIyY43YcEgyWPz2b8odEl72TRM2WotvKnhhciln1CrMFJ3sxQoc7dt1w==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id A866E4044C
	for <nouveau@lists.freedesktop.org>; Sun, 06 Dec 2026 12:32:23 +0000 (UTC)
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com
 [209.85.208.45])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 97D7310E3E6
	for <nouveau@lists.freedesktop.org>; Sun,  6 Dec 2026 12:32:18 +0000 (UTC)
Received: by mail-ed1-f45.google.com with SMTP id
 4fb4d7f45d1cf-6bb06dc1fd5so3409176a12.1
        for <nouveau@lists.freedesktop.org>;
 Sun, 06 Dec 2026 04:32:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796560337; cv=none;
        d=google.com; s=arc-20260327;
        b=Wlc6ck0kTksIMRcbzIwi0IG0VbNC16Rsd8kXfpTxECOf3bzwvPSXABEBX79d+U8WrW
         W/K23gqfH5RA6d52VftyhRJ/8kWJm9GhqgooPMcF7Elb6NZAdtnzg6BZ/00+//Bd8DBX
         MrDW3mA+GJHdwsJoxR/s0ExNhQhgn1Hlu2S/N4tD6haC5xpLumeIU5mkfpPh5ClaRFFD
         XkQP4qGZvsxzfDkvnumcnVmRUKi03ORQ9xt9BCDz1xDYuHs0XrBZOK3oBXBPIvIVL0u+
         Dt5LvCZgsn9+UnMv+u0eATDB07v5INJYFFI0Xmzu1x0Fah0EBNR0DSTU7V1O0UGcVwr0
         ddPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=arudqdc1Eqgtv1JrL+03ZHD65i04rKZIqQgnM0Op80Y=;
        fh=TvPdpj9s51L+q6iVdWnIf8JRPWtyzFvsSrNX/1hFbzc=;
        b=lk2/OEDmy81Hf+ekuMskD7JIfcE2RTu7noHGh5cci5wJlqCYm5oYRDVVyoLw5WFI7G
         0oy1zc+0gwNut+s2ZoPW8aXhxhMTl5RBx8Frjmr8uf6+g65ltxdDz+oymrMiznQF5Gda
         IheoT79WsOgUwcCgRfBcHsYauZoCE86a9AZUdW6uzyuvpSDYcSsFdTCeldKNIqe+keBn
         XVpw8xsZ89+H3qYJJhCxuTqgRDSfXrKQkQCdn/yC/V0xa32QaIFiiOMu5aO8HZbE6nhI
         Labb6KECTxyBkNPkPGziKsAMiE+C9bRK7bI693YILh5a4IRmDGoutPF+mDulicEaILNb
         puGQ==;
        darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796560337; x=1797165137;
 darn=lists.freedesktop.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=arudqdc1Eqgtv1JrL+03ZHD65i04rKZIqQgnM0Op80Y=;
        b=yN5xwuUbMfF5bjfMIbPxjit9N4/Z9TPIWB+chX19ZoZaW6WNHfQMW1tfVKPOeYpuyh
         klxOAcsn0EKIio11k7ob8xr7tzAFaxwQ1Q+iewF0iuzSOp7Kfzpd+pfE16rhzTGNCyTY
         V7x6spUwKwd7WAT8X3NIQDviDrUBoOy5QJEhwgMxXg4dCnC4sk7Lmn1pXtxfhX4f7/+m
         6QOeOouvKF53Uj7Q2RF/qccosnoCQr1nN0cMrDSyqZAZA170wUO6fBfI9rZJmhu+j9If
         9JONdaj8mwD/zLGsEpZQuGebz+rAQxvh/IaNPXjDMuhFywZeG0ctDlhYNRcToG3MJVqP
         okgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796560337; x=1797165137;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=arudqdc1Eqgtv1JrL+03ZHD65i04rKZIqQgnM0Op80Y=;
        b=twSMocHt3jNrRY+b9y9QPeip17i9kEb1lJCe/nkCvsBcKYpeu8MUK4jgQ3yGES92yv
         YzVXfEgdLsxFFw9ad86mSKKMuHEL/srncPx3S80r45tpTNZpgd0v3VzMwDgktRDUJywv
         CMkazd7YmFF6QNNHxB0VRp3Sfs08TCM4OheRemrpsUSDa2Sr9/wpYoa0Kb4yqWAt4azk
         g57HCzM7rGoggEtyPVtt9BQMLGj+VXdGmvJXHgM7bLmavXdHdAjHrmmrlxIge3EjqHkN
         g3Mf0cJ8HoQ/Xv64L/OL50Mmj0vhCRvBBWfG1kNAzGs44QztH6OeSbMvTcCpPVedMbyE
         jN/A==
X-Gm-Message-State: AB4q+uENG/u4I8RKqz7lS3sTbvK/WvfHEsyCJK1HgqcMrkJ5+oYbbivb
	09j4wIm3sbif75j2V66jFwAYJwjsA4YZwbUQAhVq8tFAYEfJ+b5HEfeqQvdKP96HGHowBfanKMm
	9ysjrhDIPYFeQk8F431NYqmukaToSiuOA+PrC
X-Gm-Gg: AZFdTZeC+zem1KU/PLslBBzCWflSbtnzlXiMsiHrPmqt2BcDvu/R1EA2VB0BkpxsQc7
	MK3GkbJEL/bu4Gb6IP/ODspqROEPET9ScfQIW2EWPCLDCTEYn/EGbKqgZn7Ncv9QRTHaBhwI79S
	n+6aYJPizrBeszIc3TFkAjbpgNvWoCjDdNhSdps+66HzXnX+rCjFpcomw1lxXkDdgki+02Xvdsv
	ArLm2qmSLtFNuRUMEGiNy0uoVdz30DB99LImTLajeLkUX98Pu6R2ogsn3P6fmPMBQqAD1/WCP5R
	dynpxlzOQXZaj/VGpZHYPAWkvn7/KsWW+wHaWauJOO1CfrReQ1JUa/bjhrzIvGQdeHybxguvCDm
	UzcRBo30xyrREwXcUQafn+RN9eNlw+F7C0XfJkYgfy31/73YJeIutE3DyPYTDC3OvEQ==
X-Received: by 2002:a05:6402:51d2:b0:6ba:7b46:78c3 with SMTP id
 4fb4d7f45d1cf-6bcc0c63ca7mr3951279a12.22.1796560335841; Sun, 06 Dec 2026
 04:32:15 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 07:32:14 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: SirMrCow <sirmrcow@gmail.com>
Date: Sun, 6 Dec 2026 07:32:14 -0500
X-Gm-Features: Aa3M54r7glfd1QXhzh23VM-LRHRGvqPl0SOvou7CLG1oNKgrKQCmmoWYuj140Z0
Message-ID: 
 <CAFt4h01j9O8nQbOCZKoKzu9Y2g3P_+zHEFvXdmYY-Fz_QpnRWw@mail.gmail.com>
Subject: Re: GB206 + GSP-RM 570.144: any pixel clock change hits
 GFW_BOOT_PROGRESS assert, output dies
To: nouveau@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="000000000000a2cdfe0661f64c1e"
X-MailFrom: sirmrcow@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: 2C226EW467BY4WUEO7VICDC2DQNE2GDF
X-Message-ID-Hash: 2C226EW467BY4WUEO7VICDC2DQNE2GDF
X-Mailman-Approved-At: Mon, 07 Dec 2026 16:50:37 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/2C226EW467BY4WUEO7VICDC2DQNE2GDF/>
Archived-At: 
 <https://lore.freedesktop.org/CAFt4h01j9O8nQbOCZKoKzu9Y2g3P_+zHEFvXdmYY-Fz_QpnRWw@mail.gmail.com/>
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

--000000000000a2cdfe0661f64c1e
Content-Type: text/plain; charset="UTF-8"

Hi again,

A follow-up that may change the question: the same NOCAT record
("ASSERT" "NV_PGC6_AON_SECURE_SCRATCH_GROUP_05_0_GFW_BOOT_PROGRESS_N")
also appears when I schedule a compute channel on the graphics engine,
and compute then works fine (two test shaders return correct results).
So the assert looks unrelated to the lost picture, and the real question
is what else GSP-RM 570.144 needs around a pixel clock change on GB20x:
after the update the sink stays locked and aligned but SINK_STATUS is 0,
even when the original mode and clock are put back.

Is there an event or RPC the host driver must handle or send during a
mode set on r570 (supervisor/modeset events, display bandwidth, a
minimum dispclk) that nouveau does and a driver that only pushes core
channel methods would miss?

Thanks!

--000000000000a2cdfe0661f64c1e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi again,<br><br>A follow-up that may change =
the question: the same NOCAT record<br>(&quot;ASSERT&quot; &quot;NV_PGC6_AO=
N_SECURE_SCRATCH_GROUP_05_0_GFW_BOOT_PROGRESS_N&quot;)<br>also appears when=
 I schedule a compute channel on the graphics engine,<br>and compute then w=
orks fine (two test shaders return correct results).<br>So the assert looks=
 unrelated to the lost picture, and the real question<br>is what else GSP-R=
M 570.144 needs around a pixel clock change on GB20x:<br>after the update t=
he sink stays locked and aligned but SINK_STATUS is 0,<br>even when the ori=
ginal mode and clock are put back.<br><br>Is there an event or RPC the host=
 driver must handle or send during a<br>mode set on r570 (supervisor/modese=
t events, display bandwidth, a<br>minimum dispclk) that nouveau does and a =
driver that only pushes core<br>channel methods would miss?<br><br>Thanks!<=
/div></body></html>

--000000000000a2cdfe0661f64c1e--
