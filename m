Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F43606A32A
	for <nouveau@archiver.kernel.org>; Wed,  9 Dec 2026 20:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DsuOD/km
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id DFFD411269B;
	Wed,  9 Dec 2026 20:46:00 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id D159840669;
	Wed, 09 Dec 2026 20:45:55 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796849155;
 b=Yvj8FTgou69srXEJG5ZKnI8594l4p84q215+vJ+YvXamQ889bph8hMVec9TF/wi1E6lNH
 DU856shD7m6SFRSu3+glWU+sAGB2O3t3GFzky+G8y12mN3fijjWnAXV26EiUZaf3ijufxme
 Kf3f77O6/45abuuUw4rMpTZs5fShnoAWGgqMjG+C4LwRTK67ct+2ONy+CacoP/y/SHMxUHv
 QiJWNEXbV6quR5Q7oyvtDDe4J8TuFF1S73OC77sKZ/m2B+IcbUIhrcv5mGmbQPK8lLs6N7l
 E6eHJWTHmaK/cdVwD689SLn9aHQ4eitDK2Yg7pzwaxmZ3/ROZi2ufH8n1KXw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796849155; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=iOq5Lf92UXjzluNrFtGl9FyCir57CtE680dU/9u9MlY=;
 b=JUTLfUNabWiLPfOkHaSzvcHtDeCz4nGv9GNOB/WHXaD93p2dd6YA6ooFoKS9v+hDzJ/bN
 fRFpr+GFdp9T9vOIhs/dFb86PTQZW1PNgl7uuu43jc92DGnqUfByUemEThC8rVHffuLFIde
 ixjLGn7G1A62YNbrNyQgqDMojJq6odpurWcTb5UpWuI58TVz+2UK+du4c+jeYfZ9WujrSyC
 /0T8+ku/Y4g4841W2lfV2Ho0NsG5XdaK7eV2zkckiusHWgAiaNq54ARb9u2lOcngPRI52rB
 G3H/aFQZm5IkBsT1vHmvDYcBo5yIjpVg2aF0VFYrQibQWvxQIt0Te8EZoJXg==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=amd.com;
 arc=pass;
 dmarc=pass header.from=amd.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=amd.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=amd.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 8C01D4009A
	for <nouveau@lists.freedesktop.org>; Wed, 09 Dec 2026 20:45:52 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010064.outbound.protection.outlook.com [52.101.61.64])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 62FCC10EC73;
	Wed,  9 Dec 2026 20:45:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hf0NhlP0gZiEI/UE2jgmGs1Z7I9jOPUymBjbn/gcdbBuiiGSQD1kX6Jo5JcNrXZkJT66bLFs+xJ9zniamCcHSnJ166Z9xhsxo0lmSEUxDVnqVVbErWpba8W+4KwiVzrj4ZGWwVms1dsPB3xSUvsYUmxsfNXrnLmuFM6OSnGZDFUzC5zKJId8uJQvGt69qmNLc95u6EDdrv0abDJIAbX0mRY3vkLk3p75EvUKvw8gENetii+xd+D8crHjU3PI0xiyt4u8CYPTHIiCU8WIRuwDmyCeigFA1KgrDhA8cAhLltfoGKrZc7FZ3657GpEwyqaEjSCkj/4mkS4zpJyAfJBzvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iOq5Lf92UXjzluNrFtGl9FyCir57CtE680dU/9u9MlY=;
 b=fxrEF+QQRekUhJgMryMwQoYTulh7ShaYRN2WctiwcdYqeizP8XlacgrM9GQk47ASOlbm+334/wWozOkDTxYMbGnW1HwwGjg+hdeSWL38diN6pu32T8909X1WVY5C8iQ7n9r3dtsTlpW477ycTOCGbR+ciTxPYTgkoh1OZiFPkKzU5yzujXk9usHkAbTKDxXz3hG0mEW6SuMU2pVXqSlUpbLm4PDKgS+1DLtTLBnjtuGLqSA92JuliDWMJlpEOZ3yovPS0rYvf0FgvrMTPRR+Zi0kHFBs9TBJZteq0X7QRsYH6wCfo0+BGCxwf9IXE8QufyRWmVJ3lVJ5O/YLnNB7zA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iOq5Lf92UXjzluNrFtGl9FyCir57CtE680dU/9u9MlY=;
 b=DsuOD/km+6pmDssCUyaYLm+MVQP6y7kh1cwuTl4cCEoEeCQcZIHsIMsdkCwwszb6aym0SDxYjLoj7AvbkCBNyh4SZrvlhWozSRVe+InQW5Zcc92F0D+wx9cOJhkQEmvI3PnDksxXUgeVhEI2LJn8XOspvcM94UM2qrMhVjv9d5A=
Received: from SJ0PR03CA0383.namprd03.prod.outlook.com (2603:10b6:a03:3a1::28)
 by AT6PR12MB484643.namprd12.prod.outlook.com (2603:10b6:170:111::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 20:45:42 +0000
Received: from PH1PEPF00062F2F.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1:cafe::1e) by SJ0PR03CA0383.outlook.office365.com
 (2603:10b6:a03:3a1::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 20:45:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH1PEPF00062F2F.mail.protection.outlook.com (10.167.243.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 20:45:41 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 14:45:40 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Subject: [PATCH v2 0/6] drm: add a generic gpu_type sysfs attribute
Date: Wed, 9 Dec 2026 14:45:15 -0600
Message-ID: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIANy9GWsC/4WNQQ6CMBBFr2Jm7RjaYlFX3sOwKO0AY0IxbSUYw
 t0teACXL3n//QUiBaYIt8MCgSaOPPoM8ngA2xvfEbLLDLKQWsjigmZwGJPp2HfowoCe5oS6EGe
 jtLJVqSBPX4Fanvfso/5xfDdPsmlrbUbPMY3hs/9OYvP+XEwCBVp9bSvTuKYU6p61kx0HqNd1/
 QJ7h25IyAAAAA==
X-Change-ID: 20261208-amd-staging-drm-next-6015a363c743
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
	<mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
	<airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Alex Deucher
	<alexander.deucher@amd.com>, =?utf-8?q?Christian_K=C3=B6nig?=
	<christian.koenig@amd.com>, Jani Nikula <jani.nikula@linux.intel.com>,
	"Joonas Lahtinen" <joonas.lahtinen@linux.intel.com>, Rodrigo Vivi
	<rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, "Matthew
 Brost" <matthew.brost@intel.com>, =?utf-8?q?Thomas_Hellstr=C3=B6m?=
	<thomas.hellstrom@linux.intel.com>, Lyude Paul <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2F:EE_|AT6PR12MB484643:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a6a8f15-eef4-4cdb-5a09-08df563563c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
 BCL:0;ARA:13230040|7416014|23010399003|376014|36860700016|1800799024|82310400026|921020|261022105027099003|261026140227099003|10067099003|260925021311599003|260925021911599003|261028144727099003|56012099006|260925022911599003|261102123227099003|261009221227099003|261009223027099003|261026121527099003|261021121427099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: 
 B7QW5xnZlHvT9o8X9ebTQzhatLaDcvX/BCpW/rlYy8NHFQikOdJU5chyK74MGpw3UCxtCTzFnrH92B9GSxw6ZqcJGpE4Tbd9f+5HDCqY04oTWh+R6Q7iaSnycpsZsNyi+yeicG8QUzSQ0W438fA9i5PYHe0i/h+Pvdc2YigfWxUUNZ2s2DpEJjqf9PVjx96hKjFU1djPUBVGpwQsLuoN0lkkXbmMR4cj/DVKhhRicK5WgPlj9hOCsO8vrh2hAetjykPWa7M6XBYy+lOZkmkEEZanBuzvmdumCnG5uPWdwnHu7jwWUyXWqsj2LKlFq/DIQi0mF0AioVEUfFbzPQNYZJlMy7TJVtbXVJcALEK4BlsjN7BM+Iivy17Nkh7NXcCAiSMWy3uJgzalc7th5IrKOg9cV5tFPxkJZlYz1KWX4BMEYbto52WrN35oyB9EPZBjVRmMMKGVu/eu/axRUIJCaTuQiMjrk/O3gMJYtRRDnCncIBHmQMdPHKuxV+zPAX0bJLJOXlAyHEvsi4cBTBaZCLW/QHGWPU9TBLzvWHI78T59kDfeaDVQiyaFF1LuuLAjckj0DCsXb9QAi3RcsYguJQV9c9LtQYji3mwgBpEcPuowHguGLo96NLdNgijJCmXk3OSsZERN2PySAKC33efnHz3RXllef/gkLbczaspbAfPBNTBTG0IjrmzvqJK5RkVbrTnut5RjCtwvJ33K/zx9Xw==
X-Forefront-Antispam-Report: 
 CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(36860700016)(1800799024)(82310400026)(921020)(261022105027099003)(261026140227099003)(10067099003)(260925021311599003)(260925021911599003)(261028144727099003)(56012099006)(260925022911599003)(261102123227099003)(261009221227099003)(261009223027099003)(261026121527099003)(261021121427099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
 OS8kLLp9f//EEsK1RvA4x5P3pVlHgcmHcDfHXeiCmoid6aOc+OdTJ78TVpB1cz+bqTkLRVjK3DOKHP4+dU2IRkT82KoJDfpAOHq58fsIxnuXmU7MJ42BI/+l/KuIMXxcq9/xfUTqGChXlSdTzKeO3+L0juVwMzfUyxxhOuymhhhTN9wGTff2q4KegvVQmu3UfgwIEdwPXtzTQi3rQir9OMu/4wfhUBhCzHpXF7VRaoI5Pq2mfGQkuh9xHa+DRhJukTf7FYLb8iP1iUHJDmwCrAnc8FfU171XyyPRG8qjxsjOorn6qyIq0169flDef6lDzn15qQ/YSpy2gkH4gi+EvJECmWzXSplcAB1E8d3gtTuRS+0wxoUZhL0zDmoLjnxc+YaCwker3bcG8PaWRce/M616GY3HlbEAAwzN/KWAO88hVNnBAUH7YHr2yK/V6XhG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:45:41.5556
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 8a6a8f15-eef4-4cdb-5a09-08df563563c0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: 
 TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: 
 PH1PEPF00062F2F.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR12MB484643
Message-ID-Hash: AWRBZ3PKH76PVTJZBZ6XRH3GR4X6CQN5
X-Message-ID-Hash: AWRBZ3PKH76PVTJZBZ6XRH3GR4X6CQN5
X-MailFrom: Mario.Limonciello@amd.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: amd-gfx@lists.freedesktop.org,
 Mario Limonciello <mario.limonciello@amd.com>, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/AWRBZ3PKH76PVTJZBZ6XRH3GR4X6CQN5/>
Archived-At: 
 <https://lore.freedesktop.org/20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Userspace has no generic way to tell whether a DRM device is a
discrete or an integrated GPU.  This series adds a gpu_type file on
the card and render nodes that reads "integrated" or "discrete", and
has amdgpu, i915, xe, radeon and nouveau report it.

The file is not present for drivers that don't set the type. 

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
Changes in v2:
- Replace the amdgpu-only apu file with a generic gpu_type file in the
  DRM core, as suggested by Alex.
- Report "integrated" or "discrete" from an enum, and hide the file
  when the driver does not set it.
- Convert i915, xe, radeon and nouveau as well as amdgpu.
- Link to v1: https://patch.msgid.link/20261208-amd-staging-drm-next-v1-1-c69f7abdb413@amd.com

To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Alex Deucher <alexander.deucher@amd.com>
To: Christian König <christian.koenig@amd.com>
To: Jani Nikula <jani.nikula@linux.intel.com>
To: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Tvrtko Ursulin <tursulin@ursulin.net>
To: Matthew Brost <matthew.brost@intel.com>
To: Thomas Hellström <thomas.hellstrom@linux.intel.com>
To: Lyude Paul <lyude@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: amd-gfx@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Cc: nouveau@lists.freedesktop.org

---
Mario Limonciello (6):
      drm/sysfs: add a gpu_type attribute
      drm/amdgpu: report the GPU type
      drm/i915: report the GPU type
      drm/xe: report the GPU type
      drm/radeon: report the GPU type
      drm/nouveau: report the GPU type

 Documentation/ABI/testing/sysfs-class-drm |  9 ++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c   |  5 ++++
 drivers/gpu/drm/drm_sysfs.c               | 38 +++++++++++++++++++++++++++++++
 drivers/gpu/drm/i915/i915_driver.c        |  5 ++++
 drivers/gpu/drm/nouveau/nouveau_drm.c     | 10 ++++++++
 drivers/gpu/drm/radeon/radeon_drv.c       |  5 ++++
 drivers/gpu/drm/xe/xe_device.c            |  2 ++
 include/drm/drm_device.h                  | 25 ++++++++++++++++++++
 8 files changed, 99 insertions(+)
---
base-commit: d2764084563d4523cf4d21ba1655656baba67e73
change-id: 20261208-amd-staging-drm-next-6015a363c743

Best regards,
--  
Mario Limonciello <mario.limonciello@amd.com>

