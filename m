Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55281606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 15:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BhI19DmQ
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 400211131CA;
	Thu, 17 Dec 2026 15:30:46 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 4E4984065F;
	Thu, 17 Dec 2026 15:30:41 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797521440;
 b=fdqrS9nH7lwKNxsEpbBwxFnGh6vOkpXvPKOGX3qGAdB4UljN8sTZ3EIteytlZCnwGZhSG
 dqYkfuvzDzReAJX0dPcWsTvGPTg9B0AGCLhwDopw1yyKEYliY4Owe7udHVQcT9ivKb5w2eT
 RBjrmxzaIKRqECJlXx1xtoTXABXOEaF4MVTIzTxMAcH/90PfFgfB/IunPR7/losWyeyW6L9
 Tgbx17u5DQDS2+7r0Y7nB3L0YWPi310Fak1ffERnjj5L8E/iTl3ncPdmeFLUrJVijS5OtMt
 OPkkDp1vnWyHo8OJSn6XQZIXN7p5r6M760Sh3AYUU3YVCZsV1WyWVW2AWR3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797521440; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=id3aI4t7wO8Osqp5h2JDIv1dTFDem++gai6i4AbdRzo=;
 b=KducSbToTlOue/ZyKZjT7zup4ooqTVaIE0WqLXIY2pW6SKV2W+EhcSlolCnplNmNZfbL4
 imjPvYzZ1JbvESyUsT4zWNig8V8LJLiR3wMSb5t4tWE/ctnpQDraAwd6KmqDl7XnMKCkZgA
 ovAdy0PEuoxKL1tWlIejIR6BBGHtE/G4D2vlsleRLgxlxR5t2JwUdHIjorTHujzHCFuW5eL
 4/Bo7mUweW3n27ej6eLRpaov1BAxAoae7MMvo1WffWOT7H4I7uBfSy2LLKAV/DwhgyTI3Sk
 Eg92UR9Z1wLQZz1fuv1wkdPmCTToe4wg618UA8squLV7+AJKC1V4hYHuHIqA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail header.d=broadcom.com;
 arc=none;
 dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=fail header.d=broadcom.com;
 arc=none (Message is not ARC signed); dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 216BF40384
	for <nouveau@lists.freedesktop.org>; Wed, 16 Dec 2026 17:12:40 +0000 (UTC)
Received: from mail-dl1-f97.google.com (mail-dl1-f97.google.com
 [74.125.82.97])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0F93110EE2C
	for <nouveau@lists.freedesktop.org>; Wed, 16 Dec 2026 17:12:35 +0000 (UTC)
Received: by mail-dl1-f97.google.com with SMTP id
 a92af1059eb24-1a2761c69fbso4075804c88.0
        for <nouveau@lists.freedesktop.org>;
 Wed, 16 Dec 2026 09:12:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441154; x=1798045954;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=id3aI4t7wO8Osqp5h2JDIv1dTFDem++gai6i4AbdRzo=;
        b=ZE+mcbyiRu/C9xQloVEF+nNDSgRu+w6+uHFBUR+cfznlrdZJtzcTix0HSxQ997RXJ1
         qDZZEuF1w8pDP4PQLWRpfoDKORBnhe9LsMTNJgEvj6g/z2RdfNgIHd8cmVH9hsWzNXK3
         U0DPO9Qr2gVG7LqOoidbI1IAjsqhesv6r2XmzdHu53S021mdR5xQT5eqb013uCt29v0p
         uTMFDSFZlkDx3kG5jzJvgKz79PM24fouTi6ULCbPrI9n0UCGwBOY+AHv2jNUiD8Zzgzs
         tfzcQW9B0mcxhUxfcFUrwHkwFITKv1JY5pXvvFnvjXIKhj2geYG1ao+8yiyIoT644+IJ
         T/BQ==
X-Forwarded-Encrypted: i=1;
 AL+hErErEvIV+38O9JR+xQZNWNzqClz+ukLi/i+h7gopvcy767DM5HY0jkGkwG1wVSU5/++8Me9U4+if@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFQUDdLBdFGzCvFIJFWAX3Gx58fwmJoqPFcSnALQ78YqhIoA8C1
	Lt5SRSnJP+mandiQHvz7sgsgbnJ0ndQfmUemkRGQ5hOUH0npDch43hA+ipc/GYIbBWkuG+5ZQjE
	182F7B8c0hhyW/hgaSk0ertmCZju7BdRJyydZdPNcrPSW6Hls0f/IE9avr0i87RUDXN5+btQQ5T
	0ZVsxIPDikUjhaZTp/aeZxrokRM81hLFxMErasIH8vmHhWbaZrmcjMK5inJIdNpNewVZMKKUqUE
	g2j8mgZPkxD2MVdlg==
X-Gm-Gg: AZFdTZc3sWLbmEwD1ViyBBvBl9AVYgR5RXA9kClPHzaC4VP0L+XZ5Z9soYdIu46053y
	RsBgEYYBWT0MFzJRPxIZMemy00vGf75+hJcsRsM7gcBpKBlgiIISqMk3b+Jhr0Ypyam7n+mmbYD
	XUHYM+HAUdVXqoj8dOFcTfJgbtljPkoGSDA/5vs1RP9JEWw/eDzkgoMAYCQ5IrE+d66yUUdndau
	OuA4yEid1AQZ7mLzT67cUM/x8h+WRwFIY1neRqZYXFy83fmzR3xtX8crCmgbMR+giukbiu3XVHT
	SZ9E5mDgc40ccFFqn5A7y+w/fnYBcoOWOgspvqEbH5ff7B2OAWqWRSmsj6dBVXU22/MjJMXEIFq
	WO/jEAWDBXJZ3fUwYDeGU7HO9uDsFzTCmmLN4hkGeb6jejT+AwCzjOd0tTOHQ82kSWe9lEGWuyr
	iTXu/NesuwGpCiwb9oMHBgrnWeBbVA40cNe57cCVU9
X-Received: by 2002:a05:701a:cb87:10b0:1ba:faef:d7a8 with SMTP id
 a92af1059eb24-1bafaefe154mr379475c88.23.1797441153928;
        Wed, 16 Dec 2026 09:12:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id
 a92af1059eb24-1b78421b0f9sm72065c88.4.2026.12.16.09.12.33
        for <nouveau@lists.freedesktop.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 09:12:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4925ef75fc4so1420627f8f.1
        for <nouveau@lists.freedesktop.org>;
 Wed, 16 Dec 2026 09:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797441151; x=1798045951;
 darn=lists.freedesktop.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=id3aI4t7wO8Osqp5h2JDIv1dTFDem++gai6i4AbdRzo=;
        b=BhI19DmQMJ/c4KIFzIVO42lDHV30rWfaLPn0S8aavBukt2hNfjkSVKkAkoCQ0m3/Hq
         6uFhBJ7dVRJrLTAYDl5+DOf/I9TNqRJ8Cvg4SgHXSI4Gnw+5dbFa1s6zCviom/lZ8+5k
         6i6G8sI15dYSvlA+EssOZFGNeYrhxlfkBelYg=
X-Forwarded-Encrypted: i=1;
 AL+hErGjJBty21CimmuFR5M0VL1q+BMPS3J1SPlVgiSBGxDFtjo23W/4RgVacKhZsuy2GmUgUMdPzI+x@lists.freedesktop.org
X-Received: by 2002:a05:6000:4301:b0:4a6:b87:d77f with SMTP id
 ffacd0b85a97d-4ea5b993d20mr6426183f8f.12.1797441151289;
        Wed, 16 Dec 2026 09:12:31 -0800 (PST)
X-Received: by 2002:a05:6000:4301:b0:4a6:b87:d77f with SMTP id
 ffacd0b85a97d-4ea5b993d20mr6426121f8f.12.1797441150826; Wed, 16 Dec 2026
 09:12:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
 <20261209-amd-staging-drm-next-v2-1-8d301401c16b@amd.com>
In-Reply-To: <20261209-amd-staging-drm-next-v2-1-8d301401c16b@amd.com>
From: Ian Forbes <ian.forbes@broadcom.com>
Date: Wed, 16 Dec 2026 11:12:18 -0600
X-Gm-Features: Aa3M54rY2RGNnRE_BYFFp_tT9ZsNftYpDAh6d5l_aperJZGEDE17rjii3vZO-2g
Message-ID: 
 <CAO6MGtgcS8aNEevqG-uVv8r7zjDkEDV=T-5fTA0bPtKhu=Hu0w@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] drm/sysfs: add a gpu_type attribute
To: Mario Limonciello <mario.limonciello@amd.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature";
 micalg=sha-256;
	boundary="0000000000005c3cb00662c36178"
X-MailFrom: ian.forbes@broadcom.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: 6A5JQWU65PZGEZDXZRAZAJY56S7BY5H2
X-Message-ID-Hash: 6A5JQWU65PZGEZDXZRAZAJY56S7BY5H2
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:30:39 +0000
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Danilo Krummrich <dakr@kernel.org>, amd-gfx@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/6A5JQWU65PZGEZDXZRAZAJY56S7BY5H2/>
Archived-At: 
 <https://lore.freedesktop.org/CAO6MGtgcS8aNEevqG-uVv8r7zjDkEDV=T-5fTA0bPtKhu=Hu0w@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000005c3cb00662c36178
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:46=E2=80=AFPM Mario Limonciello
<mario.limonciello@amd.com> wrote:

> +/**
> + * enum drm_gpu_type - kind of GPU a &drm_device drives
> + */
> +enum drm_gpu_type {
> +       /** @DRM_GPU_UNKNOWN: The driver does not report the GPU type. */
> +       DRM_GPU_UNKNOWN =3D 0,
> +       /**
> +        * @DRM_GPU_INTEGRATED: An integrated GPU, for example an APU or =
SoC
> +        * GPU sharing system memory.
> +        */
> +       DRM_GPU_INTEGRATED,
> +       /** @DRM_GPU_DISCRETE: A discrete GPU. */
> +       DRM_GPU_DISCRETE,
> +};

Please add a VIRTUAL type.

--0000000000005c3cb00662c36178
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

MIIVUQYJKoZIhvcNAQcCoIIVQjCCFT4CAQExDzANBglghkgBZQMEAgEFADALBgkqhkiG9w0BBwGg
ghK+MIIGqDCCBJCgAwIBAgIQfofDCS7XZu8vIeKo0KeY9DANBgkqhkiG9w0BAQwFADBMMSAwHgYD
VQQLExdHbG9iYWxTaWduIFJvb3QgQ0EgLSBSNjETMBEGA1UEChMKR2xvYmFsU2lnbjETMBEGA1UE
AxMKR2xvYmFsU2lnbjAeFw0yMzA0MTkwMzUzNTNaFw0yOTA0MTkwMDAwMDBaMFIxCzAJBgNVBAYT
AkJFMRkwFwYDVQQKExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBS
NiBTTUlNRSBDQSAyMDIzMIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEAwjAEbSkPcSyn
26Zn9VtoE/xBvzYmNW29bW1pJZ7jrzKwPJm/GakCvy0IIgObMsx9bpFaq30X1kEJZnLUzuE1/hlc
hatYqyORVBeHlv5V0QRSXY4faR0dCkIhXhoGknZ2O0bUJithcN1IsEADNizZ1AJIaWsWbQ4tYEYj
ytEdvfkxz1WtX3SjtecZR+9wLJLt6HNa4sC//QKdjyfr/NhDCzYrdIzAssoXFnp4t+HcMyQTrj0r
pD8KkPj96sy9axzegLbzte7wgTHbWBeJGp0sKg7BAu+G0Rk6teO1yPd75arbCvfY/NaRRQHk6tmG
71gpLdB1ZhP9IcNYyeTKXIgfMh2tVK9DnXGaksYCyi6WisJa1Oa+poUroX2ESXO6o03lVxiA1xyf
G8lUzpUNZonGVrUjhG5+MdY16/6b0uKejZCLbgu6HLPvIyqdTb9XqF4XWWKu+OMDs/rWyQ64v3mv
Sa0te5Q5tchm4m9K0Pe9LlIKBk/gsgfaOHJDp4hYx4wocDr8DeCZe5d5wCFkxoGc1ckM8ZoMgpUc
4pgkQE5ShxYMmKbPvNRPa5YFzbFtcFn5RMr1Mju8gt8J0c+dxYco2hi7dEW391KKxGhv7MJBcc+0
x3FFTnmhU+5t6+CnkKMlrmzyaoeVryRTvOiH4FnTNHtVKUYDsCM0CLDdMNgoxgkCAwEAAaOCAX4w
ggF6MA4GA1UdDwEB/wQEAwIBhjBMBgNVHSUERTBDBggrBgEFBQcDAgYIKwYBBQUHAwQGCisGAQQB
gjcUAgIGCisGAQQBgjcKAwwGCisGAQQBgjcKAwQGCSsGAQQBgjcVBjASBgNVHRMBAf8ECDAGAQH/
AgEAMB0GA1UdDgQWBBQAKTaeXHq6D68tUC3boCOFGLCgkjAfBgNVHSMEGDAWgBSubAWjkxPioufi
1xzWx/B/yGdToDB7BggrBgEFBQcBAQRvMG0wLgYIKwYBBQUHMAGGImh0dHA6Ly9vY3NwMi5nbG9i
YWxzaWduLmNvbS9yb290cjYwOwYIKwYBBQUHMAKGL2h0dHA6Ly9zZWN1cmUuZ2xvYmFsc2lnbi5j
b20vY2FjZXJ0L3Jvb3QtcjYuY3J0MDYGA1UdHwQvMC0wK6ApoCeGJWh0dHA6Ly9jcmwuZ2xvYmFs
c2lnbi5jb20vcm9vdC1yNi5jcmwwEQYDVR0gBAowCDAGBgRVHSAAMA0GCSqGSIb3DQEBDAUAA4IC
AQCRkUdr1aIDRmkNI5jx5ggapGUThq0KcM2dzpMu314mJne8yKVXwzfKBtqbBjbUNMODnBkhvZcn
bHUStur2/nt1tP3ee8KyNhYxzv4DkI0NbV93JChXipfsan7YjdfEk5vI2Fq+wpbGALyyWBgfy79Y
IgbYWATB158tvEh5UO8kpGpjY95xv+070X3FYuGyeZyIvao26mN872FuxRxYhNLwGHIy38N9ASa1
Q3BTNKSrHrZngadofHglG5W3TMFR11JOEOAUHhUgpbVVvgCYgGA6dSX0y5z7k3rXVyjFOs7KBSXr
dJPKadpl4vqYphH7+P40nzBRcxJHrv5FeXlTrb+drjyXNjZSCmzfkOuCqPspBuJ7vab0/9oeNERg
nz6SLCjLKcDXbMbKcRXgNhFBlzN4OUBqieSBXk80w2Nzx12KvNj758WavxOsXIbX0Zxwo1h3uw75
AI2v8qwFWXNclO8qW2VXoq6kihWpeiuvDmFfSAwRLxwwIjgUuzG9SaQ+pOomuaC7QTKWMI0hL0b4
mEPq9GsPPQq1UmwkcYFJ/Z4I93DZuKcXmKMmuANTS6wxwIEw8Q5MQ6y9fbJxGEOgOgYL4QIqNULb
5CYPnt2LeiIiEnh8Uuh8tawqSjnR0h7Bv5q4mgo3L1Z9QQuexUntWD96t4o0q1jXWLyrpgP7Zcnu
CzCCBYMwggNroAMCAQICDkXmuwODM8OFZUjm/0VRMA0GCSqGSIb3DQEBDAUAMEwxIDAeBgNVBAsT
F0dsb2JhbFNpZ24gUm9vdCBDQSAtIFI2MRMwEQYDVQQKEwpHbG9iYWxTaWduMRMwEQYDVQQDEwpH
bG9iYWxTaWduMB4XDTE0MTIxMDAwMDAwMFoXDTM0MTIxMDAwMDAwMFowTDEgMB4GA1UECxMXR2xv
YmFsU2lnbiBSb290IENBIC0gUjYxEzARBgNVBAoTCkdsb2JhbFNpZ24xEzARBgNVBAMTCkdsb2Jh
bFNpZ24wggIiMA0GCSqGSIb3DQEBAQUAA4ICDwAwggIKAoICAQCVB+hzymb57BTKezz3DQjxtEUL
LIK0SMbrWzyug7hBkjMUpG9/6SrMxrCIa8W2idHGsv8UzlEUIexK3RtaxtaH7k06FQbtZGYLkoDK
RN5zlE7zp4l/T3hjCMgSUG1CZi9NuXkoTVIaihqAtxmBDn7EirxkTCEcQ2jXPTyKxbJm1ZCatzEG
xb7ibTIGph75ueuqo7i/voJjUNDwGInf5A959eqiHyrScC5757yTu21T4kh8jBAHOP9msndhfuDq
jDyqtKT285VKEgdt/Yyyic/QoGF3yFh0sNQjOvddOsqi250J3l1ELZDxgc1Xkvp+vFAEYzTfa5MY
vms2sjnkrCQ2t/DvthwTV5O23rL44oW3c6K4NapF8uCdNqFvVIrxclZuLojFUUJEFZTuo8U4lptO
TloLR/MGNkl3MLxxN+Wm7CEIdfzmYRY/d9XZkZeECmzUAk10wBTt/Tn7g/JeFKEEsAvp/u6P4W4L
sgizYWYJarEGOmWWWcDwNf3J2iiNGhGHcIEKqJp1HZ46hgUAntuA1iX53AWeJ1lMdjlb6vmlodiD
D9H/3zAR+YXPM0j1ym1kFCx6WE/TSwhJxZVkGmMOeT31s4zKWK2cQkV5bg6HGVxUsWW2v4yb3BPp
DW+4LtxnbsmLEbWEFIoAGXCDeZGXkdQaJ783HjIH2BRjPChMrwIDAQABo2MwYTAOBgNVHQ8BAf8E
BAMCAQYwDwYDVR0TAQH/BAUwAwEB/zAdBgNVHQ4EFgQUrmwFo5MT4qLn4tcc1sfwf8hnU6AwHwYD
VR0jBBgwFoAUrmwFo5MT4qLn4tcc1sfwf8hnU6AwDQYJKoZIhvcNAQEMBQADggIBAIMl7ejR/ZVS
zZ7ABKCRaeZc0ITe3K2iT+hHeNZlmKlbqDyHfAKK0W63FnPmX8BUmNV0vsHN4hGRrSMYPd3hckSW
tJVewHuOmXgWQxNWV7Oiszu1d9xAcqyj65s1PrEIIaHnxEM3eTK+teecLEy8QymZjjDTrCHg4x36
2AczdlQAIiq5TSAucGja5VP8g1zTnfL/RAxEZvLS471GABptArolXY2hMVHdVEYcTduZlu8aHARc
phXveOB5/l3bPqpMVf2aFalv4ab733Aw6cPuQkbtwpMFifp9Y3s/0HGBfADomK4OeDTDJfuvCp8g
a907E48SjOJBGkh6c6B3ace2XH+CyB7+WBsoK6hsrV5twAXSe7frgP4lN/4Cm2isQl3D7vXM3PBQ
ddI2aZzmewTfbgZptt4KCUhZh+t7FGB6ZKppQ++Rx0zsGN1s71MtjJnhXvJyPs9UyL1n7KQPTEX/
07kwIwdMjxC/hpbZmVq0mVccpMy7FYlTuiwFD+TEnhmxGDTVTJ267fcfrySVBHioA7vugeXaX3yL
SqGQdCWnsz5LyCxWvcfI7zjiXJLwefechLp0LWEBIH5+0fJPB1lfiy1DUutGDJTh9WZHeXfVVFsf
rSQ3y0VaTqBESMjYsJnFFYQJ9tZJScBluOYacW6gqPGC6EU+bNYC1wpngwVayaQQMIIGhzCCBG+g
AwIBAgIMfpvP/YtJzu+bw4JyMA0GCSqGSIb3DQEBCwUAMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQK
ExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAy
MDIzMB4XDTI1MDcyOTE1MDIwMVoXDTI3MDczMDE1MDIwMVowgdExCzAJBgNVBAYTAlVTMRMwEQYD
VQQIEwpDYWxpZm9ybmlhMREwDwYDVQQHEwhTYW4gSm9zZTEZMBcGA1UEYRMQTlRSVVMrREUtNjYx
MDExNzEPMA0GA1UEBBMGRm9yYmVzMQwwCgYDVQQqEwNJYW4xFjAUBgNVBAoTDUJST0FEQ09NIElO
Qy4xIDAeBgNVBAMMF2lhbi5mb3JiZXNAYnJvYWRjb20uY29tMSYwJAYJKoZIhvcNAQkBFhdpYW4u
Zm9yYmVzQGJyb2FkY29tLmNvbTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBANQLhG/A
Dxj2qJIL0FV6wLIBSKkSv9hB5C4L3pX1PhHrua/SdnjvEvpATFze+VI3T7DVA4EtZIREKS4QNlnK
z9qD+M/gv501voVOIxK6HaEYo9dCABF+gUEPKF1Gja+YG5bi2jJPrAnf/rFQvxUATGThRhPP89SQ
3K9hxA/hT3rl+RKCYMBG6+AiQOnoTPax1XfuQ7hi0eor9SK9N8NsrAVnxMFAmPKwrlin5iCk5PUF
5o5rWrBUQ3Avrp3sukBN0MZC7jtZCVc/fXCKKA9H5cLMt8GdzA9I5dCWGN+gHQgc0SQbwiBmghfg
ZHC5AU+WJyXT+//xHh3WQg8bW089P0ECAwEAAaOCAdswggHXMA4GA1UdDwEB/wQEAwIFoDAMBgNV
HRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3VyZS5n
bG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcwAYYt
aHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIAReMFww
CQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRw
czovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBodHRw
Oi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIgYDVR0RBBswGYEX
aWFuLmZvcmJlc0Bicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQwHwYDVR0jBBgwFoAU
ACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFH5y7QAO/OZBgPYFjPopkSxR2gZRMA0GCSqG
SIb3DQEBCwUAA4ICAQBTw/KmOQ/2VmNvavL6nwXI9Gv2IfJz9qpkYC1UU7e+RGl17b5LQSTBJtk6
QzOTFeywdk321lYnbqFSpPVlJC0bSeP+7kEgzQ51u607VSHVDZxOQDg9FlspgnMZ4zofmkhvYtra
wj0aWXky6Pici6HotIScFryAW3juTqiTeF/WQLb83lrXHJgVwuQpPsGydeWAMg7HF77IGhPGeXCe
vN5+FkaNa5p9swxfIpgkmNA6xuqeNreQEhPe6XerDVEVsib7HYfF4WAHJbhwRe80cpVCcUZF3ucx
TaAFPWhoDq7O82yGkxzKmDPYYO3gjRhQ/2Zxvdgkw+p4eM9pfsS7P3GEwj9t2iIM4YDc/vWhp/bQ
ObsmleizfNYET812PkzpQVgt9HAUrG8lGAkTEzPS4Wm0rXMrg4RtEDuACNRyoJZS2VboUQ4KYbR5
2Oxepjnpu6r3dqO+PJstVzNabpJGvEG+xl9TxP2CVvtejo9dG5nHeNZrIfFJ67+sUSRUMOg3zEas
D7FWsI36eJ8LkZkXqkIjdEEw0+1/e9NUup8hh9j/XpSY9sOEL6fm18OsOADZDreGAYIBGNbwUuC6
BVwlmuGr+YFVHTHgRcFitfPlbZBaFAEZpJACgLMby7iTo7/sTguR6w9/pZ0IZfRHvom39Uo0HoPh
W87VZcIXkwF/UXk+DjGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAXBgNVBAoTEEdsb2Jh
bFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1FIENBIDIwMjMCDH6b
z/2LSc7vm8OCcjANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgY7mRm+I5RVyVJcCc
I0Q8XqS6cIZCMIWEAxOQwQ6f4BEwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMjE2MTcxMjMxWjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAIx+4bsLk0WRe3HMQXSU0E5/xFieio/ftfO5yeVGTy/Tbq0GubjLC
7pIwZDNL7s+0EixeixTqbvJLp1YCAVDMVRyVGTctcaodvnmQo6ECgUavt8rzl9dEm4uHOp1+KzGm
O/hk6/FZfOh/YMIBNVCQJLy/lg6s9o0nY5oDjt2Fv+Vi3SStX9olzQK9bShENHrHE7meUpGDAZC+
E2iDlX4ozPQKA3pKrdWF/2y58nXNqYgwS6jF88ZRkRrkH97VbOy4bAUYnFM+zmlXhBQWPAugVkxj
KiypcyvgsziKccAk7XC6CrWT2BFJo5Lxz2e0VRMFEXBOfgFNoqE9+unIY3TkTA==
--0000000000005c3cb00662c36178--
