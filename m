Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C954B606A32D
	for <nouveau@archiver.kernel.org>; Fri, 18 Dec 2026 13:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xcfK4bXW
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B538B11370B;
	Fri, 18 Dec 2026 13:53:56 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id A05194065F;
	Fri, 18 Dec 2026 13:53:51 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797602031;
 b=TPU/QRxsJIzXM3ALEogQHaYrb2mgWwcp5r05f7Q0MQuJls//EJYru0F+qiNZ978/wK0wC
 9jAQr6sWsXb/z7HHKrXeKt3e5SQiKKBb9PiNMxtS2MAr4HkNXZIICjFuX4s41bs+zdy2R4Q
 LfhOi0biPutU1VPfj63dnNUmmDgMVcomBF6XxtVuuNnosN27pj3qlIG1EIteYjGhgU+qGEh
 hPzvR/nKT6GaOR8OxmHggMX5avDz4gnp+6mLlaV5KWM28taxrTdAg6XqjAr9ooJ1fEVNguc
 lzGqyjGITTEg/aO24L+UdeQWdhHrquqprwZXyZI40PmjHNUJ3Fc0a0Ul2wTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797602031; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=bL1I/hKzB8/NvrEXURvjhv1GKN7aR6dSdW8QMuP/8sY=;
 b=SDLtAa3hDE4488ow/xeyTWN92GkLaU6XwQxuetkI4VZ/jkhjgHekh3ouUIgBYPIFVh+yk
 oSTxvW2E92lSSgpjO3iVf9Lwbd2kJjda3bVI4rPzx2hFwauyk+ryUSv2h7T1pip6oiqU0UG
 RLPUmDtUGXmKTj4/Mp8n022AZzIUKc6lWq7BqR23OxaZJa0xO007rIrgruH23yGTxsbKVsT
 bDwkA3GuuCK8Rp0y22BDbXsxXRnVVBmqS4v1dn9ie9BUpdUznBO1U0/++lUm5hjF3e5Dr6S
 r+IlHfsR4dmPZhrOsCbBkU1x5lK9mU2rhpnK5zxgYTN0TELBXn7v45Xaftig==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=gmail.com;
 arc=none;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=gmail.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 2049640348
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 13:53:48 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 0BBF410E652
	for <nouveau@lists.freedesktop.org>; Fri, 18 Dec 2026 13:53:43 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so15707285e9.0
        for <nouveau@lists.freedesktop.org>;
 Fri, 18 Dec 2026 05:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602021; x=1798206821;
 darn=lists.freedesktop.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bL1I/hKzB8/NvrEXURvjhv1GKN7aR6dSdW8QMuP/8sY=;
        b=xcfK4bXWOx+Tv/dlWvvsByV1V9rnHQJ9mhgRB/aq3axiJtsualwMJjiDqsDJITLn1M
         ZU4S1495MnxfRKper3O5QkRkRhuHk7dRHwTGRN51vFfMxJZu3Vxg9L4vG3eJLiH4/+DI
         DatiQEsuanyMvtixfBO2mCYrrcY6hEMWsPa6keRHm7Qlpyv0fmIKU4OEs1OlxOQxaXOM
         oSP522xut0hLtMpg7H5tPI0hBpigT9Pvuu9VbJ8S1El/pIMq0RnJLz40fs8hg35dzn5s
         iOXBSg1hPnWCJDz/3lx6TW5g08N+tXWaX0kwk9Jo++wSV7hf5Y44xG9jkRx3F1NefGcC
         3Nyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602021; x=1798206821;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bL1I/hKzB8/NvrEXURvjhv1GKN7aR6dSdW8QMuP/8sY=;
        b=KOtq8NFnqU+kPeK6m5jvJpQeckFUqrlip+oLwiqCczF3+eOFxmW2W3mYM9CCBI+MVD
         NJvWyemRSHll4v94SfU0haclRLElYkaGJNrwWKWSpuJHzXqgMEdnekY2Xa0U6YHhF8Wn
         v2iRHZAPKFFE6KUoeoeSNpotQAp4hmSgnA0C2uQySF/FV3CwngIyqeM+yBqV12F0joLE
         h2GCiuKAszNqJJebg4LrvlMs38S9cb8vYRr+7uda1Q0tAqiqQc0LGMqnb5ft0b1hnMyx
         bp1E6TtFkwq7DFaARKXto3KKvmkyPVpf6TDdPqW1kshTW7aw5RK6cpNAAxnLto6Cuz06
         ulDA==
X-Forwarded-Encrypted: i=1;
 AL+hErFutNb7t4tyH/lQjPa2xTWDR10qxbpLeyVWrY359FnInCuD+1me0WVeaTRR3DYAcNiVwzFkRJlU@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGyT70xo20kKhDBZiLOFhamEJU87hfzWFARzn07wf7NfhXkCVlI
	h53KjS9wqrLJUIuxekHTrqE03SshAhx8XIvGky61tWipTVD3bxSWggqa
X-Gm-Gg: AZFdTZcltcWC+gJ1j0hVDyOazwAFPhxLdcU4Mv0pg+40Tc3UBBzE6O7pMt/G8/ZJgrA
	/4V52tpPRxk+QpZfPsMGbW+XxY3p2+3pV+24IfNtLdPgZFDNDzckB3MqMIcbAQKojvxVZA/S+c6
	YwR7GwQJLaGcTnAKbyqbOxX3+gwHhK682czdvvBb35/MRilPlACcgLoBrI9yi3y6Y3/ktr5Us5J
	64I0uCI4h7MiXB2ky98R54awG8pvhBwhRc3niULoZg1XQMjuAk1eUNvTkTK+/ODsuXSSQcdCjF4
	rkJ0S7EtNK9ovHHuyEKb5vxvAluv//WvkF+uvczMd+sHPOXear/grOmfqsj2uKO+IMmZLv1SLIu
	RZ4kKg2mMvLGi9CxEjUkBhQm12lI0fdy/LYJk39truzZzYi61Ml2labboW1QRQb8QfUk7wEmud7
	ZNl25MjCMihzdWg5WoAbOh/UbIR5367xZHwlrJqcB0U5UIqpIANmCLOGd59kejtHNsD5IbLhejs
	2I2/UJlmnKNMb0W+odRmxEYtIVLOcCJ0JwkVG9Kn0VY1N+oFP6Pwgaukpci4NJSTxH1IpbNWWHf
	KUrrfwtvc9Mg2Et4VamHVtjnU7knztUAwZNWnzEwx1LkZ5xfAqiwwuoYrMGdrIknYg/4E87d/cB
	P6K5vRjznbK0b7IedPsSBOrfXsvQggvi1JXFaikl0hLJpFx8W6YtCCz6krgV0MfJNzCkWXi0Pq7
	gtyqc96x2dxp3HVQ==
X-Received: by 2002:a05:600c:46cc:b0:4bc:3ac9:31f1 with SMTP id
 5b1f17b1804b1-4bd9e139c9amr102549555e9.33.1797602021241;
        Fri, 18 Dec 2026 05:53:41 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea58396485sm20089114f8f.8.2026.12.18.05.53.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:53:40 -0800 (PST)
Date: Fri, 18 Dec 2026 16:53:36 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev,
	Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>,
	David Airlie <airlied@gmail.com>
Subject: Re: [PATCH 4/4] drm/nouveau: make open/ioctl not always wake card up.
Message-ID: <20261218142141.agMDx3i9-lkp@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-nouveau-no-wake-v1-4-f498cc90a688@redhat.com>
Message-ID-Hash: KJPIVB6VTOTUH64OMA3X63SJXQK6YBRN
X-Message-ID-Hash: KJPIVB6VTOTUH64OMA3X63SJXQK6YBRN
X-MailFrom: error27@gmail.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: lkp@intel.com, oe-kbuild-all@lists.linux.dev,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 Dave Airlie <airlied@redhat.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/KJPIVB6VTOTUH64OMA3X63SJXQK6YBRN/>
Archived-At: 
 <https://lore.freedesktop.org/20261218142141.agMDx3i9-lkp@intel.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave,

kernel test robot noticed the following build warnings:

url:    https://github.com/intel-lab-lkp/linux/commits/Dave-Airlie-via-B4-Relay/drm-nouveau-fifo-add-nvkm_fifo_engine_sclass_get/20261215-161356
base:   0c2bc7e77f8a46125d6da37a048612fe7dd4be24
patch link:    https://lore.kernel.org/r/20261215-nouveau-no-wake-v1-4-f498cc90a688%40redhat.com
patch subject: [PATCH 4/4] drm/nouveau: make open/ioctl not always wake card up.
config: arm64-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218142141.agMDx3i9-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261218142141.agMDx3i9-lkp@intel.com/

smatch warnings:
drivers/gpu/drm/nouveau/nouveau_abi16.c:392 nouveau_abi16_ioctl_channel_alloc() warn: variable dereferenced before check 'abi16' (see line 386)
drivers/gpu/drm/nouveau/nouveau_exec.c:362 nouveau_exec_ioctl_exec() warn: variable dereferenced before check 'abi16' (see line 355)
drivers/gpu/drm/nouveau/nouveau_gem.c:772 nouveau_gem_ioctl_pushbuf() warn: variable dereferenced before check 'abi16' (see line 759)

vim +/abi16 +392 drivers/gpu/drm/nouveau/nouveau_abi16.c

2a259a3d84c440 Ben Skeggs       2012-05-08  380  int
2a259a3d84c440 Ben Skeggs       2012-05-08  381  nouveau_abi16_ioctl_channel_alloc(ABI16_IOCTL_ARGS)
2a259a3d84c440 Ben Skeggs       2012-05-08  382  {
2a259a3d84c440 Ben Skeggs       2012-05-08  383  	struct drm_nouveau_channel_alloc *init = data;
ebb945a94bba2c Ben Skeggs       2012-07-20  384  	struct nouveau_drm *drm = nouveau_drm(dev);
09433f24e6e16e Ben Skeggs       2015-11-03  385  	struct nouveau_abi16 *abi16 = nouveau_abi16_get(file_priv);
20e35759c5c223 Dave Airlie      2026-12-15 @386  	struct nouveau_cli *cli = abi16->cli;
                                                                                  ^^^^^^^^^^^
Patch adds a dereference

ebb945a94bba2c Ben Skeggs       2012-07-20  387  	struct nouveau_abi16_chan *chan;
d075d99ef73bbe Ben Skeggs       2024-07-26  388  	struct nvif_device *device = &cli->device;
6de125383a5cce Ben Skeggs       2022-06-01  389  	u64 engine, runm;
2a259a3d84c440 Ben Skeggs       2012-05-08  390  	int ret;
2a259a3d84c440 Ben Skeggs       2012-05-08  391  
ebb945a94bba2c Ben Skeggs       2012-07-20 @392  	if (unlikely(!abi16))

The ancient code checked for NULL.

ebb945a94bba2c Ben Skeggs       2012-07-20  393  		return -ENOMEM;
bf7e438bcaff4b Marcin Slusarz   2012-11-11  394  
bf7e438bcaff4b Marcin Slusarz   2012-11-11  395  	if (!drm->channel)
bf7e438bcaff4b Marcin Slusarz   2012-11-11  396  		return nouveau_abi16_put(abi16, -ENODEV);
bf7e438bcaff4b Marcin Slusarz   2012-11-11  397  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

