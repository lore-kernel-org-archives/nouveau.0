Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA99606A31A
	for <nouveau@archiver.kernel.org>; Thu, 10 Dec 2026 19:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=q85MO9Am
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D9279112E49;
	Thu, 10 Dec 2026 19:36:43 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 6616740645;
	Thu, 10 Dec 2026 19:36:18 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796931377;
 b=0VMttUSOOvZgbSr8pUgyODcvyVm9xhegRdyBoqY9jsEUJsfum8aQdiTJybaBX6ZxeZeL3
 QS7GUT46oF2ae2JtZIqklY28sNPM4ogaHYB2gZiQkmvK+EPconZQGGuVnsaxtPyZlPa3gkJ
 ge1LcOC4WE9kGimS9WpJDVie4LWg0iqF8AwOwEwX9IaAxZpCni2j/RmbIV8f8gGGo+msefA
 //8jMA06qiolQSL2BdpldxqTmqsy+bhNUX0vtezSo3MiGWK52PhuLTp2iH/5uKs7RwM/6mM
 S/mnHk9jWXvfqlVbIjxq5MQeoy8oXOQkWUq6FtAkLjvQfojpkGH5Ol1pBmMA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796931377; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=fWOa34gZymNtIQCR9rS6Eu2KAKFOsaSutHFUKvDQ4a8=;
 b=s+05PuSolbC0fdDzr5FniKUhsbzrh/SmSKJRHDd3kzkAkVerWY6zIe+fZyw5zYjn/Sgvs
 EmxlLkb/i6flOcQ7dCAB2PMBM7k1tCdcIOpNCf2FGy4NOGpojyiZ1lxqIbRTZ7ljs5Hsgmb
 KgOeceCrjL23rJAC0SxPxmduiu+hvGDrCafu61UvaXI3tAotJzFF/CHNSE5f46LNAUbW2W3
 ySutvCxOqSQknVgFtnMmZiBBar5IIr9GLa8ap4dzMmXDLrcFTq36thmEaw1Xw1ccpFglwl8
 7h7ggRo6zHbMAs5ZgF9r9hclJBaRXVWplUntRJpd1sFMwzhNN8bGj0Y7jwIA==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=amd.com;
 arc=pass;
 dmarc=pass header.from=amd.com policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=amd.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=amd.com policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 4E04E40529
	for <nouveau@lists.freedesktop.org>; Thu, 10 Dec 2026 19:36:15 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010041.outbound.protection.outlook.com [52.101.46.41])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 229A0112DFD;
	Thu, 10 Dec 2026 19:36:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OXcO9sIxaILhBC/NJdN67YybzNUSKSdviJXRvvx2MJqNbIw08Gvgc8o/Vg6RIx4QvM2pbOpHCeoSJ2AcuU3Te7uTqUVxuP72IKG2LWAX1/KoHcHdivq0cqGt7ytEqbOK239/YRiH92XtYOL+8aE/DStzA8/RB7DFKeX2dJCNgfnUtAW2bbpbgMq8ynRlAeHHZqfFKC9W3CxJcI2F1B/yV1hERMqWQK9QYrSsXggmaugfIPyOmK5QVxd9ia/nMGGh5mf9Oo7XH6qQ81v4+YOEPwNyiAqxSJeldtwuaSlldg3/RpHT8RMlxkBfk63SFFzCvL8WZaYaMWwMc4Du9jnuiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fWOa34gZymNtIQCR9rS6Eu2KAKFOsaSutHFUKvDQ4a8=;
 b=wDbDBNPKj94bDJiaaW7QFox50RBTCoPbG6XcLT01hmkbx/sla3HOGtgdT55RDLUid606vvfb4mZmpEyWxbo90iSUqBVI+kehRe09r5V02VXfC7o5Iszi+bz4UNApL6mpf79z19uGfvVQzgmciriPCxcxNC2oPHxGpgWXbxdf8hYmxQUbgIeFv+i61i3G1GxI1mXLHWtqfDHuawgNMHrIeoOJDEgme8bOaNOaB30b+/qC31cPmyROZp4LVmjpOUwWvinPsD1owgy3sWVpctDBXZs87sEd1QWTRnqTBYv7b9JKqUZSi3GZwLCb2HosS6aC0mNm/M9qMNBFYun8fQKxBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fWOa34gZymNtIQCR9rS6Eu2KAKFOsaSutHFUKvDQ4a8=;
 b=q85MO9AmDd85t6GaiZVOsRxbDvqBRHeyr49KfnH/6wcyCWI9b057K7ozJS58D3a8ECYe6CwCgxDWMChj7R7otysGyVmFBdgJEIQcZ4TcFFBYRV4WKkUfZ/WrnNkHjEwH4O3yZxfCFkeyzSAML8YtZ/q9YkBYi6vkH0CAGySQZzk=
Received: from CH8P221CA0016.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:25c::17)
 by CY5PR12MB6203.namprd12.prod.outlook.com (2603:10b6:930:24::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 19:36:00 +0000
Received: from IA0PEPF00000045.namprd04.prod.outlook.com
 (2603:10b6:610:25c:cafe::3b) by CH8P221CA0016.outlook.office365.com
 (2603:10b6:610:25c::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 19:36:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 IA0PEPF00000045.mail.protection.outlook.com (10.167.249.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 19:36:00 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 13:35:58 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Thu, 10 Dec 2026 13:35:46 -0600
Subject: [PATCH v3 5/7] drm/radeon: report the device type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261210-amd-staging-drm-next-v3-5-455f9141ea0b@amd.com>
References: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
In-Reply-To: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
	<mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
	<airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Alex Deucher
	<alexander.deucher@amd.com>, =?utf-8?q?Christian_K=C3=B6nig?=
	<christian.koenig@amd.com>, Jani Nikula <jani.nikula@linux.intel.com>,
	"Joonas Lahtinen" <joonas.lahtinen@linux.intel.com>, Rodrigo Vivi
	<rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, "Matthew
 Brost" <matthew.brost@intel.com>, =?utf-8?q?Thomas_Hellstr=C3=B6m?=
	<thomas.hellstrom@linux.intel.com>, Lyude Paul <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>, Min Ma <mamin506@gmail.com>, Lizhi Hou
	<lizhi.hou@amd.com>, Oded Gabbay <ogabbay@kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000045:EE_|CY5PR12MB6203:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b8050aa-2290-4501-c8d5-08df56f4d1be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
 BCL:0;ARA:13230040|82310400026|7416014|36860700016|376014|1800799024|23010399003|56012099006|11063799006|261009223027099003|18002099003|22082099003|921020|261102123227099003|10067099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 
 6WFc57QfF3IeSBeIJcIj4o7vC1yTiB7aKyJL85OiIkR+NIDmjj8BM4+lBeyiBbblwWBnAVEPZSq4M49unTL9TlgVUbpb/qzm9dImXBhsvsviPfUfgaoJEYojIS6GbN/RdFAPl4z2XhoY5w/UjRhUrpCl05yeHg525CyJN/TYQ8voHuQ/GNFq39HGo1iiCt13k0IFWb8qEn5f9KTVjtMQaZ0iRgWM0+vFDrklHfwvDCCSofRI2EjcKOLon/z46WHrmNZJ+g6mshA3h2u0acWpK8RZ4oruzlWLQRAPY6qXcjJ4lwDg8+YXxslkWHHvm+Yg7woi9eS2pot10Kb8AWXqZrMW+JHtEzbFBsy8MJsAhh2vCVKWCDGcWTPfiL1dlkl7yLJMO5rKhDQwRgH618fa40oCvsOW6W/0gRWFRviJbOwIkI7eej2E39fhZoqW87ak+DRCOdTsjp9FSb9drZ6CUWYj+YkDZYCkTvI+4YyEv51xS/wzDfYoZ5XyO1c9taCO0SEpS9VgmyDHmmaGQ1d7vPp/MwzJUSx3eNfCbDV7wwYoSKQJnQBr4LGaV/XbWw11+bDA4Gy8HZwpZnflmOcO0epYWNTwJf/ANbLLgMc60LMlQd6GsGHwv+yHd+2ZQTKu8tkwsiRQ5g7j42Quz0bDanmmBQdeuKKSSwIaEE6WMYKCKauLGb4pnMZ1vtBNFl9JG7kMH/bxTGNtto1kOYsCLQ3Z8LISkWXGyyjAYNdOqSdFJlTYeyDdq37UBWq8movq
X-Forefront-Antispam-Report: 
 CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(36860700016)(376014)(1800799024)(23010399003)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(921020)(261102123227099003)(10067099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
 mzc42y9b9T4wNuOUx7Gf8PmqiEr0DUh/1Lgg4I2+uYSDsw42hO4UN12a9ZNDZe2SEznoIIzjQpNFjPFH72AzkKT0M2R46rxPyq9+6a+v8ZLa/O8EKesn9vX36Si4zXd3aylwH35tKJI2eOSACvOAkoSMoUlrLAVgcwR70Nqw1MACsznnTE9PGuaaU/hJ9JiSzSP6RQxMoqbBEisDtArTgqib5bk1uEUbvy+1BWfNdD4aH/J1bCD9BpID8E/wC8JdZlC+YlqzT4xSZmiFvz/w0D2ksPdnRKz0f51ZKfvyBiA2NhMgjKC3bbS90sm9duVA8qBDoaKfN14ANZ1MDKvEWzdv/f1oP8Vc9Rj9Y42woAXSUs5xG203GZDHccNS10zZ3dPgDqcXJvXVMDEaLiJnz2PTfQ5K5MLkBxpR946OydUqaeCuOrRCa/fYnXrHctmd
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:36:00.0395
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 5b8050aa-2290-4501-c8d5-08df56f4d1be
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: 
 TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: 
 IA0PEPF00000045.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6203
Message-ID-Hash: 56XFPR5SDDFRWVNFOPJ2ET277G7XORTR
X-Message-ID-Hash: 56XFPR5SDDFRWVNFOPJ2ET277G7XORTR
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/56XFPR5SDDFRWVNFOPJ2ET277G7XORTR/>
Archived-At: 
 <https://lore.freedesktop.org/20261210-amd-staging-drm-next-v3-5-455f9141ea0b@amd.com/>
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

Report whether the device is discrete or an IGP/APU through the generic
dev_type sysfs attribute, using drm_dev_set_dev_type().  The type comes
from the RADEON_IS_IGP flag.

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Reviewed-by: Christian König <christian.koenig@amd.com>

---
v3: renamed to dev_type and use drm_dev_set_dev_type().
---
 drivers/gpu/drm/radeon/radeon_drv.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/radeon/radeon_drv.c b/drivers/gpu/drm/radeon/radeon_drv.c
index 53d06053dec8a..2122d908ec79b 100644
--- a/drivers/gpu/drm/radeon/radeon_drv.c
+++ b/drivers/gpu/drm/radeon/radeon_drv.c
@@ -347,6 +347,10 @@ static int radeon_pci_probe(struct pci_dev *pdev,
 	if (ret)
 		goto err;
 
+	drm_dev_set_dev_type(ddev, (rdev->flags & RADEON_IS_IGP) ?
+				   DRM_DEV_TYPE_INTEGRATED :
+				   DRM_DEV_TYPE_DISCRETE);
+
 	ret = drm_dev_register(ddev, flags);
 	if (ret)
 		goto err;

-- 
2.43.0

