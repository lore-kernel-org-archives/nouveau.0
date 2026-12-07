Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C938F606A31D
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 08:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SlIYfWgP
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B14E710F06F;
	Mon,  7 Dec 2026 08:26:18 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 99198405B0;
	Mon, 07 Dec 2026 08:26:13 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796631973;
 b=R+PnWyuJV6grKLrrZNY3iDkOtJWNCouGsxrtumPgM8/9ktPyr6djVSdLshNuiOlDKIUjN
 sgiFQ//2DR6LgtfNQ5+YAmELtZlCWN/HzPctQ6gkTThycOvevXoGRz+5KyDYLX5iKamH6a6
 VZW6eWMcw8YPoo6fCf4eACntd6mQ7fyC42EnWwQdjzljFg37o4BGgZgbtk37ZG0+Gw61O3C
 G7+JTZChQJirxbhMi57sKNz9k8d9YJAjOWRlQaZcgEcLVd8F5JM3jRmOsU6N1Nl3GAXmh2r
 1ovUzWnNX6/9FIUQ6PYQ7aW5hdxyHP20dSq4JRG6lnNMgjY4qysk2LA4m+1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796631973; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=p7ISa3OaASO6vJJTuEA9Q1zVyJ+5kDeaZNdvfXYT5eU=;
 b=x0QrclW3RfmjG/rdUBpkofsTXDT71WD/nant/nDW6TnOojOWt57peTdIXwx1i6CUgDLFW
 l+j4adri3GAC468RcZpRPkRWjOkMlg9Ls7iUjgpdBhLIhK3wgsabETUsOs9chZoYmUcoB2j
 dCnLs71TVozeeDWm5/P/+BP6HomMyB8QycBqKBIrtWEmyhz0KZixQsWk66MBjztpvI3wNRG
 95xn75qFyjX4VSFhHmlTvN9uAzRnZo/jT200fFdh5UILUZjS3SgT6tqATdPM4gD+bGQQ7Jd
 6MdhiS4LKqiYaZKTy5E+eaZWMlYVxlEZhzS+JVU5e2ihvrGJNV8/dmZxclKA==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=intel.com header.i=@intel.com;
 arc=none;
 dmarc=pass header.from=intel.com policy.dmarc=none
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=intel.com header.i=@intel.com;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=intel.com policy.dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id CD224400AB
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 08:26:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	by gabe.freedesktop.org (Postfix) with ESMTPS id A952010E32E;
	Mon,  7 Dec 2026 08:26:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796631965; x=1828167965;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9ZfgacnhN7EbEJDuAmph5fXpAzb0bq1suMFfIuyVcsY=;
  b=SlIYfWgP6mKe6xftXVFViTFQcqKX6ERj7kHAwRpVWSQKyLR5YGXwzfRR
   2Soi1zFmEVUkP19ln1pNAyIk/5dNfKEftBy7F2Jd9duZtKJMDTs6uKFGf
   DrK/UGh1t5F7x7g9Fjmc0rO2jPiZ3f78ElpjlXY2gsw/nsNGk7viFJ7en
   2dPNSQzBImNCal3WdtBUNzUSiFvwR2v4TF+ki6ZASlDzuItQvpWhSMfPt
   fD/oH+AaRGXNrs0RzEd3NxVr0uHE2G8hBs8jvkKPBr3Do7x2ntq2QyWJt
   LWyDhiyZJtBG9W0/9MbbPK4pdtZetIsNqpjDqPMgbr7hw9uLzyi/UIXuf
   A==;
X-CSE-ConnectionGUID: fztRMPGRTHm7B83j4jC8PA==
X-CSE-MsgGUID: d2mJKPbzQ9qq1Ie1YzldLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="165188"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400";
   d="scan'208";a="165188"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 00:26:05 -0800
X-CSE-ConnectionGUID: PFLaFbS+SN6zshNHeQ2DSg==
X-CSE-MsgGUID: PmCUSNSZQhavs0Vwg5prKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400";
   d="scan'208";a="14932943"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 07 Dec 2026 00:26:03 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaU2p-00000001pCV-3gJ1;
	Mon, 07 Dec 2026 08:25:59 +0000
Date: Mon, 7 Dec 2026 16:25:46 +0800
From: kernel test robot <lkp@intel.com>
To: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>,
	David Airlie <airlied@gmail.com>
Subject: Re: [PATCH 2/8] nouveau/gsp: make libos init per-gsp version.
Message-ID: <20261207162311.qIgpqEqT-lkp@intel.com>
References: <20261207-nouveau-cleanups-v1-2-8f214108993f@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-nouveau-cleanups-v1-2-8f214108993f@redhat.com>
Message-ID-Hash: LXKOZTUNCWNM4UQSQF5EIWUXD4MQT5NT
X-Message-ID-Hash: LXKOZTUNCWNM4UQSQF5EIWUXD4MQT5NT
X-MailFrom: lkp@intel.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: oe-kbuild-all@lists.linux.dev, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, Dave Airlie <airlied@redhat.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/LXKOZTUNCWNM4UQSQF5EIWUXD4MQT5NT/>
Archived-At: 
 <https://lore.freedesktop.org/20261207162311.qIgpqEqT-lkp@intel.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 292ac9b693fa0ccb541abb54c60a8507507ce364]

url:    https://github.com/intel-lab-lkp/linux/commits/Dave-Airlie-via-B4-Relay/nouveau-gsp-refactor-libos-entry-handling-for-r535/20261207-132831
base:   292ac9b693fa0ccb541abb54c60a8507507ce364
patch link:    https://lore.kernel.org/r/20261207-nouveau-cleanups-v1-2-8f214108993f%40redhat.com
patch subject: [PATCH 2/8] nouveau/gsp: make libos init per-gsp version.
config: parisc-defconfig (https://download.01.org/0day-ci/archive/20261207/20261207162311.qIgpqEqT-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207162311.qIgpqEqT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207162311.qIgpqEqT-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c:1456 expecting prototype for create_pte_array(). Prototype was for r535_gsp_create_pte_array() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
