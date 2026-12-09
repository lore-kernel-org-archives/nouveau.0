Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83652606A33A
	for <nouveau@archiver.kernel.org>; Wed,  9 Dec 2026 16:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUJY+AOh
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 6EE51112402;
	Wed,  9 Dec 2026 16:00:02 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 51B8640680;
	Wed, 09 Dec 2026 15:59:57 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796831997;
 b=QkqRXdyaw0i4dyLs6XyD+ILW2bsQ2curc7Ptr8KultbAyi1Rtz6Ha36JW9GmHRIvp0CV6
 Thx/7PrUzN0isNWo02+Ymd1wu7oDBHLOTpMBGd7ysLmPJgWWlpuCEdynEhZKi0M4pXrj6VG
 zdfVc41xFLX5ic7kELUSdukdbDzInDyUjvdt1ynlCJwa8sMckBo1H7yze4e0JZVN3poDYph
 76eDzbsGEmWbGt448TgfySQr+g3dESzPVcrtcQws/UyLxbBKw6RvCcbNgoIZ1guBZFjj4vy
 BG38E07iRlMlo9knmwiBdXJQLuVMajsth921BI+mcZ03vLEoSkEkJIxakrfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796831997; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=322jMFElj17BXCy7NieBQtJKedkSk71wDmSMb6e3bow=;
 b=s3Xypztvej/Lm9aarGcShvyT3hCuojMe1VCJeNwE4Sz0dRo8S+GK5KySi2yZIHf5ADmR0
 Ro5npTn0lWoykhzVc7S1xqiKeAQLW5vh0crXGiZW5eMfP2u/eIGif6K25FEbUB958ygdq5q
 IMpKERthaxl8THxiopQLxTMiagZT0PU+I3OPONLWLlhcNSJ1EOfeLS1vnLPUXbog4BUT5Qg
 b5atgnH/zQcSnf6qO2dFlswgOGEgUPYX9omGwapUx3FOc5yW0B1FEjHr66W+OTY7vQLKuob
 ShbmjSZos/mZElUHpnc6mcCy0LSFDlKb9JM631ZpY3n+fWah1muW8sfSQ1hg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 163C3400AB
	for <wayland-devel@lists.freedesktop.org>;
 Wed, 09 Dec 2026 11:38:17 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 04AB8112239
	for <wayland-devel@lists.freedesktop.org>;
 Wed,  9 Dec 2026 11:38:12 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so4308935e9.3
        for <wayland-devel@lists.freedesktop.org>;
 Wed, 09 Dec 2026 03:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816290; x=1797421090;
 darn=lists.freedesktop.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=322jMFElj17BXCy7NieBQtJKedkSk71wDmSMb6e3bow=;
        b=fUJY+AOh5cs2V5Zecl38qFdemis6T+hEPi3ZiOoD2raivw/S8QqXBIeaqSiJqCLPd7
         gEULPLEtLLmsSxrqTrikkfwrLJWMW+pOrhYJgXruIOkFchZ9S981Q6Ikz0OTLeg6cllT
         xfbaGsLSnCWmOo0Awx5YOSmHTWYPGRCdqB5n2stPk5/PMYK3IoPXgicAixRg7AILHGGZ
         hy96pouusGgtfI3wvY9LYT0Bk97pPuPyKloWBzBhX6igRFApUnlMipJk1N52fsLDiLk1
         pIKDMwb1pVcsUART1Gj96cAGJAYjrJRzXFMqnU1OWCQeIT14rXgV7zqnZ15PTNM6SkuB
         hVOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816290; x=1797421090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=322jMFElj17BXCy7NieBQtJKedkSk71wDmSMb6e3bow=;
        b=Tm4cbaSaH96ANZxNaCT/dtnNci5GyOT/NNhYYmA2y033ENpRkNqWURSSCzbY+lK3FB
         rKgtjtGb271ny0Xhwy0UpUoeqg2WdHctv/T9XeF/jEbiCnEVvWUsEPXek0d/XcjNKqvO
         GaMPXzjitwVWlJw+/UtEDW+QWWF82nsPaOQFv3zDdSw+wTsXbrvtDQptotFgya7E9Rbg
         Yl4K9QnJVNzl80EoXJ8T3YEes2HQ/cmg9Y18pObN8g0UDy9CFi2EXkgpvUkCfsKw7DY7
         Nr17doHXqRv0yzQFLiw1GwGNaKNo8FcoK2nOdssY2CJEMRTQDlGRSMDj1s+yn6rZz3w2
         9gvA==
X-Forwarded-Encrypted: i=1;
 AL+hErFOsVZ87k/6wF52eGkDm8xWzEFIxq7qtskWd469CUyXVR+yUZ92EPL+8tYxWTgoEGnXcBTp9N6pJxQqUiQk@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/MVmCu0fQBbsMxIO24zE2fUeC/xdzesCTukMKHaiKZ8xUCxSm2
	vuEmAk+G2YMYS2umbjmz2ILF96+J2iEMAUm7GI5sTL6J09IABcn0L8nh
X-Gm-Gg: AZFdTZcy3a8jlrrl5Zqjo0p2/gaIVyU7pGYy1VoLTypR3p5bpswwcrSNjRhU6lZsYLp
	EPIxmU9KDqaidRy44lVQOz7NxUUE/ZIu6BoG3YezjikI8I3JvsG/DC0SOFXbDEwA1VyXQoax+8Z
	X0aS9BLiWFsfo6xUxcKEjf9RnSpnPuvDpl5Y2zTqwob2bJ2PiELTE/idQ99mBp1AgZ5ZRC4+i9d
	igoA5CG4Mcb9+sUB+Qy5iZQESB3lio/ptbP9SLMlUaR6P5vSDlz45VKT0fOx9EhZfMwkGkr2rHY
	Xw3yv7QPGgAZnQwOleHhIkm3IPhI6itkTZOQgk775nXFBN4RTM/CowOW7OvVvobs3GNa+faNlYc
	hAumsB9KmDsdHO68y/51K2KWn8rj9V8EnYGmMlQlexWIbf7WqDTN8GM1oZ1bD/rNFGltiTpgRox
	NWwSnK7QiUD+pTMywRUToontJ+x2EiSwMUU701uF+/A4vhAchPOnJ0z/7bLDIk0knvWIhPWgT40
	j3R4Q9qMvn57x1Vql/LeKq4IUBJ+Dcyffrj0v5Fpk1UGH01ZJc8pOwEY9bNasxRtbDa/aE8J6KG
	iUB7zMRA9O4f/vk6qqLNp2c3Sks=
X-Received: by 2002:a05:600c:3489:b0:4bb:680f:9a3 with SMTP id
 5b1f17b1804b1-4bc0ecc557dmr39210505e9.2.1796816290087;
        Wed, 09 Dec 2026 03:38:10 -0800 (PST)
Received: from Fedora ([2a03:32c0:f001:923d:922b:1921:2b81:8045])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11dad090sm25950545e9.14.2026.12.09.03.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:38:09 -0800 (PST)
From: Yuri <urad3010@gmail.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>
Subject: Re: [PATCH 00/12] drm/atomic: Try to make atomic+async usable,
 and clear up the "async update" helper confusion
Date: Wed,  9 Dec 2026 16:36:51 +0500
Message-ID: <20261209113651.30246-1-urad3010@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261116091130.13950-1-ville.syrjala@linux.intel.com>
References: <20261116091130.13950-1-ville.syrjala@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailFrom: urad3010@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: B2TLVWE2CW6BAYCVYGNB56KM4VNDKL3G
X-Message-ID-Hash: B2TLVWE2CW6BAYCVYGNB56KM4VNDKL3G
X-Mailman-Approved-At: Wed, 09 Dec 2026 15:59:55 +0000
CC: Arun R Murthy <arun.r.murthy@intel.com>, amd-gfx@lists.freedesktop.org,
 andrealmeid@igalia.com, aot.lerwin@gmail.com, bbrezillon@kernel.org,
 chenhuacai@kernel.org, chris@kode54.net, contact@emersion.fr,
 dharma.b@microchip.com, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, gustavo.padovan@collabora.com,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 jeffbai@aosc.io, kernel-list@raspberrypi.com, linux-arm-msm@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-tegra@vger.kernel.org, liviu.dudau@arm.com, lumag@kernel.org,
 lvjianmin@loongson.cn, manikandan.m@microchip.com, mcanal@igalia.com,
 mripard@kernel.org, nouveau@lists.freedesktop.org,
 wayland-devel@lists.freedesktop.org, wuqianhai@loongson.cn,
 xaver.hugl@kde.org, xry111@xry111.site, zhengxingda@iscas.ac.cn
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/B2TLVWE2CW6BAYCVYGNB56KM4VNDKL3G/>
Archived-At: 
 <https://lore.freedesktop.org/20261209113651.30246-1-urad3010@gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16, 2026 at 11:11:18AM +0200, Ville Syrjala wrote:
> The weird uapi semantics of the atomic async flip support make it
> really hard for drivers to implement. Try to fix that by filtering
> out the no-op junk from the commit that userspace likes to put there.

Tested the whole series on top of 7.3.8 (a linux-tkg build: Fedora config,
BORE scheduler and tkg's misc patches; in drm those only touch amdgpu and
add an eDP sink wake-up in intel_dp.c, nothing in the atomic/async paths)
with KWin 6.8.4 on Tiger Lake-H (i5-11400H), eDP 1920x1080@144. This is
the KWin case from
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13834 (KWin puts
already disabled overlay/cursor planes into the async commit, i915 rejected
it, KWin fell back to vsync). Arun pointed me to this series there.

Result: tearing works. Async flips from KWin are accepted (1809 async flips
in an 8 s fullscreen mpv test; 0 with the stock Fedora 7.3.7 kernel, where
every frame fell back to vsync). No problems in normal desktop use.

Backport notes, the series did not apply cleanly on 7.3.8 in 2 places:
- 02/12: the amdgpu_dm_plane.c/.h and tests/amdgpu_dm_plane_test.c hunks
  failed, in 7.3.8 amdgpu_dm_plane_atomic_async_update() is still static
  and has no KUnit test. Did the same rename by hand (no AMD hw here).
- 11/12: the hunk adding __drm_atomic_get_current_plane_state() to
  drm_atomic.c failed on context only, inserted it unchanged after
  drm_atomic_get_plane_state().
The rest applied cleanly, full build without warnings.

Not caused by this series, but noticed while testing: with VRR enabled
(KWin adaptive sync "Automatic") the panel drops to ~48 Hz during async
flips (vblank counter, panel VRR range 48-144 Hz), with VRR off it stays
at 143.7 Hz. Reported separately: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18051

Tested-by: Yuri <urad3010@gmail.com>
