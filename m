Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113AE606A322
	for <nouveau@archiver.kernel.org>; Wed,  2 Dec 2026 05:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=j7NNe1K1
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id F089810EA87;
	Wed,  2 Dec 2026 05:28:29 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 20B2A4059C;
	Wed, 02 Dec 2026 05:28:11 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796189290;
 b=h7tH2FXZibIC1L1qtZiXKQ53430LH4o4FG+6np/E0o992Z9zosqaM8Z9G0azcJf57HEV2
 W4FrNvoiIm5fHmx4nuUalVzP5Vvdk+6z4oZQZyT6H7gwGmxFSvVvC3MzkHIsHeL0S1vW9nW
 d2I2edn3QXX8xZZ/Z0CDc32U40yWNvRpOkQuNCCw275ENlKRY2B9ipta4cuBCIU8WhnSOqy
 X76d2uiXyLbDmU450BqyV7ai6EZuJq+qe5QRySl6xKpt596PS0WE1orMj5VTCbve9xCtX3z
 QWeMHCWNJA4J379+ujfYQii7+LtYpf/iXFg1rnKnRaK8V7XkTXGH7FW1qO6g==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796189290; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=cDEtsiu3DszrqJcjDAjcSIoRboZ4Th1YcDqdnUDa2KQ=;
 b=J7KDVl9w/sdtXr652hWc05nn7lULVnRztmGxpVOSJGoMUQciC4JhXh/f4loDvzRGcCWXW
 d+xZuhFQijtAOyWcgu+rAGeYjuPMagaAtJfQ7Vt3x6r6kg5Pj0V+32DHplU1/XJ25YlDfdl
 k/utX4v92QeIt1LFS/23TZZH42zcH3G2MScHOfHYQmWKELk9ec1s2RceGdYglfaipFBjsxR
 vM4hDpyMtJZo/G2aeI3mbhpp76ycpUZEmcwFCHVmlK3yya6yCgzS4CEElfD8qu18w3hVPZU
 XcUCWHpKVu+0/KSgh0HUYrWfVRQfqHRMfdh1kHXCPs6P1N8FHNTAJ+BnZNkw==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=Nvidia.com;
 arc=pass;
 dmarc=pass header.from=nvidia.com policy.dmarc=reject
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=Nvidia.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=nvidia.com policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 8FE514049D
	for <nouveau@lists.freedesktop.org>; Wed, 02 Dec 2026 05:28:08 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011035.outbound.protection.outlook.com [52.101.52.35])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 6EF5B10E93D;
	Wed,  2 Dec 2026 05:28:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BJc0DESQcfw7xZ7bRO/xR15UQ3HZ54OSBLGL0FNWNe8U+wi2Pi81Otvc9kGqGvZvGEdY/Ea7BPveK8oPzNfxXBa5Q2us6NWfMChqRZzrfCnNzgJINqRnSg6P62y08ecl8MHymwOzzYOtWpeu78U+h5k+wWu0VLDi5PkWJJkMc/4+9yiqc2X+EAegm0Rdc1+n34NwZFHoWkcXQ1jZwFVludbOJdGylqYjWl/n9iH+QauafYek8aXVFFW2YhUod7G/peYdogjVaPngtcsEc5+DrzqOiXTDWQUS5rJU53U7o55yoC5cpQbtHwIEw+709xa92NE3FWKkAMbK3F+2i+BTaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cDEtsiu3DszrqJcjDAjcSIoRboZ4Th1YcDqdnUDa2KQ=;
 b=a3AYLD1ST8Ok10Ap8BJyBPbRABMm9lG5k7/1wLKad20StBJS1szhnL82vz+sUwftNEj6WEJYbrmlnEAIECpZ1kjOauyf/Npgud827rPCKzvBQFtmWb/7SelPQJiDtGnc9cTWYZJmvTssORnaR1dnNA7+2JNaMBWHNkK90KNDPJ3oWFzr1ZxZZ0wu5pXBr11fwL//+lHj/p+WdzWwRX6w2M9vdmikK9xL3JQOqZcb2OglHBad7kUW/LXxxeYEQ6eiTrY2USLdoDnjjDRLvkR5LJR9NUP0GKNOJscK79oxGLoPM2tir0hexNbH60ZDuCXQpe0QV+XSwkPZs+4G+OpHVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cDEtsiu3DszrqJcjDAjcSIoRboZ4Th1YcDqdnUDa2KQ=;
 b=j7NNe1K1u2jTmYyyxrqfuH2Dm62Je9E6p4SL5L1wzXYfFvkCEXwuwS2h+62owtUnkB3VaOf891HkLvQvP46CeifFcZSPV7ES4Qs6rqkc84AuTUKl4Rfd9NFOer/+TbGkq6R0juDhC1B1ybuoMUku4JuDtqmhvOnsi36DdXc3E58f3QXWY/cV0tJBx0ju+p9gMLZTh81XYT0m15qwamWaGiVlnyYufrb3u0RD8UA71u3qhA9gAFx+hRBQrHJwtXEHOirTo1x8zKB4IG7ySsyZLxbuNFTLIvVklKNTcxHN22RtHtyPzlHFkWnySHiGXO+WnDijnPaV69a7EO66xSgSBg==
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by DM4PR12MB5819.namprd12.prod.outlook.com (2603:10b6:8:63::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:27:50 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:27:49 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:36 +0900
Subject: [PATCH 18/19] drm/nouveau/tegra: Separate DMA mask width from the
 IOMMU address bit
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-18-758af3553ef6@nvidia.com>
References: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
In-Reply-To: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>
X-Mailer: b4 0.16-dev
X-ClientProxiedBy: TYCP286CA0041.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29d::16) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|DM4PR12MB5819:EE_
X-MS-Office365-Filtering-Correlation-Id: beb3b6e5-4528-4431-21ac-08df503500f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
 BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|10070799003|22082099003|10067099003|56012099006|260925022911599003|260925021911599003|260925021311599003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261009223327099003|261009221227099003|261009220027099003|261009223027099003|261009221727099003|11063799006|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: 
 ZPX9+QW0zVYC/g3npwCfg9jhqncTbTJw3+0Cyz8UEwEnp57/u1AgCp/PiIgfDJHCn4FnKBULAb5XeoC43XF8J8RAzcNNYQv4s2xNbWHG1JRQEgD68gfsEOiPv3Xgx3mYuzmq3Y+ZqQ8klZ9+jsMzz/FaLQjff7RXcx1xoNNGpKCF5muw7dAfOJKwlJtazC74GCkE+RzPbrSKrA2G6IYd4FwqEkELAB4nA9yWZEa18wRVA8B1B7cxeMy1aQ+hG39GlKbXpgui8dEi3D07DYCP7QdIDn4RQU/AaK2tQHkNMv2a24i78BsrbmtRB+XrjtlBzudkOu/Qvq4bz/7x/V5zXhXwdQ6elryoM2bFrJ6AXbtsnxV9PQK2DxaDVt726eaDQOM6h2m1LHvw3w2olIOdmELXr7p5znSop4+o0lWMfI0zVinvLIyxl7NUmkP1hEf1/1Oieya3HjCJT6ADpo0ZWjw0HP0956lQkcvCA8snt4SfwuKwd/B1W/ONfxpc2+ML2kwXt/764wb4W4QjNyfHxh1C3FEmWZajqRpmBmsS7nQ7qHfD0TzMOUemM2rwSQSp1/0ba4U2yvIqLU3DzzNN7vPzpLRyjcBJEUwXYIch+Q6fzep10jw//fy8VX+l/mbD5q/sjMtYz8YEal1/VdowxAnk3iD09vzKB2qgyCnTwXM=
X-Forefront-Antispam-Report: 
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR12MB9161.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(10070799003)(22082099003)(10067099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261009223327099003)(261009221227099003)(261009220027099003)(261009223027099003)(261009221727099003)(11063799006)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: 
 =?utf-8?B?QW5BRWtueUdpQTlXaTZTRElrcGpJRDVRRWZYOVY4cWtlNHFWZUMxM2NnOXlq?=
 =?utf-8?B?RmNQVE44MEZ4UDN5NjFCQUhwZUR2cXh1eWpnc21qYVJJTTlKbFVoT0djSVpo?=
 =?utf-8?B?eEkwczg0cXJXaWp4SlV6WmhxT005aTIrN1huMEtjdUtwbktoVWt4T1VqQkpa?=
 =?utf-8?B?Qk00d0ttKzBNOU1PSHFQTDMvcHFXS1M3SmJhZUNsMXMzVDNiZTl2RHRjWHBQ?=
 =?utf-8?B?SWxpU2xrZTJScGszVGR2Slh5STBHZ0p2R1B4eW5BQ2QvTXlzT3RnM29LdTl1?=
 =?utf-8?B?Y200NVZiLzFzMVBqcFlncWxJaTIvV2R4c1ZPU2xRU2I3NXVudnNxV0M0WVRB?=
 =?utf-8?B?Wm9MY2F1NTZ3Vmx4ZUdUL0wvaWlwZlpZOVpoK0krdUQ1Y05PMEU2UHJjcFQ0?=
 =?utf-8?B?SkxkYmFIaTVCUDAxSXdSdUpobmpyWit3cDlBaGlGSjBLZEI3R2hYMTVpWmRv?=
 =?utf-8?B?ZWFHSTgrSjNKVFRYemNDZWdoNFBJWkNqYmxLTEMrdzZpMWl3ZXNGdVZLdWRF?=
 =?utf-8?B?VzhsWm1hcy9mN3V2RW93Nk91VlVyeDVUT1dpa0VPU2p5Qi8xTEFQanpzVTBU?=
 =?utf-8?B?b2tBbHBDc0JGMlYrUldqL0Y2bmJHOVpMbHl0Mlp5UlZFeEJNSkRrWjFQeUYy?=
 =?utf-8?B?VlhZTElIZUFZVFptQVRJTmU2Z1lTdU1qUUI2OE14aTN1ZGtESnhHaHdBOE5o?=
 =?utf-8?B?WTBZamlsTlJuRXRHNEdRZmlNNkw4WnF5N1ZPQWVHRzNYYVJSQ29yWnkzZG81?=
 =?utf-8?B?cXUvcnlyRTdKOFpEcFZYOFdDTWd5V29TeEk0VHRCSTlpdWp2cDhyR1JBRiti?=
 =?utf-8?B?RUNXSUk0cVNBaUZETDBueDA2bHZScUx5VURMQ0Z4c2hDQ3ZkWXJtYmZsRmlL?=
 =?utf-8?B?UEw0a3ZCdWpQZHFxWEJvWmFsUEhMVVR3aDlzN1lxS2FLR3J6S0dJMDdYdHpp?=
 =?utf-8?B?SVhhWmRLY2IxcEZxeGdzWTR2SGRYd2xZNkZGeEd0aHNlQ1VHcHB0RU5aWTFz?=
 =?utf-8?B?TmRrMDVIdThBTUQvUVEyM0huQTZQWXk1MXBFQXNIbCtWdjNGclVCOWxPY0VB?=
 =?utf-8?B?RzM3M2JDNTJsVlV3RFY4L2xzL053Y0wzaWxLamFnbXU2TjZxcjk5L3dvMHZ3?=
 =?utf-8?B?SkFDNVZpK1FFNXlPYk45Y3hqL3hUQVRBNmQyUG0rOHlhSUJ6cVFBRmpMQXl4?=
 =?utf-8?B?czArQlRGTG9vdzZuajdhNDUyZ1lUTFJQSWoyS3FaY3Fja0NpWUVFbnRWUDNR?=
 =?utf-8?B?bDVhNTF3b0tyNHBZSkV1d0J4cWlqR1BONS8vZDU4MmNFS1RkZjUydWlwU2Vu?=
 =?utf-8?B?QXZhVnNnREsxdkxNL3pFWXBFNGNzTVlZQS84UUtGZ1U4RWpVejJwa045UTVp?=
 =?utf-8?B?bnAzTGdLcWxvR1ZybjBzWVJxbUJpLzViVXFTR2tFenZXZDNjZ3dQZUJQNEFr?=
 =?utf-8?B?TU1iRkpFcjB3a2NJVnpDTGYrV0F6NGNWSW43MEllUzg0NXpzZ2JGd0JQV1Ar?=
 =?utf-8?B?SjZ6Vnc4T3RkMWlReGJEL1E1aXJQdm1BUVFBK2xZczR6MG5jZWFTU0RmeW5w?=
 =?utf-8?B?RnI0MEZYMEdHSGpWS2xVQUJzUWwxb2NSQXBjUkVReUxKYko0Vm1valhPTWxI?=
 =?utf-8?B?U3ZQdDlCWkoxSEdualkzNmo3L3ViMmRObDFSTitBVVRVYmhhYTlmelA0VVN6?=
 =?utf-8?B?cFBkS3dYNm1pZllWVHdPM0g3czJTMHZURkZrNEZLeUtlY0JnRzRlVVg1SWxZ?=
 =?utf-8?B?YVVUYWxNU3Qwc29idXZVREM1bGhJSkRNMlpFK0pjdFRYVVFsTjBqRzFybVBu?=
 =?utf-8?B?UWFNVHh0LzZvME9ZYzNxMkY4RTFOYTZ5MjZWQ0dtM3Ftc2NrOE1yMHZaU01x?=
 =?utf-8?B?eGJBQUovQkU2YW1PalpHcnRxNHQrWHBrRnR2dFNGbStNazVNVGZZM1JOTnBu?=
 =?utf-8?B?VE1Yb05kYitUL1VvZGh0TFlZSTlYUDFSSEtnUU5JbWpQVE5ScjhyZWxZaUhC?=
 =?utf-8?B?KzVlQ2Exb1dQR3hDT1FSNVRJZHNzZzkveGZRZHlzOUFxTG9HRWxMVTZUaE9k?=
 =?utf-8?B?ZVIrWHVhUVk1TjV5aWVPVDVkdU1ub05FSjBQMmRSeWkvK1k1Z05QWnF4TmNJ?=
 =?utf-8?B?elpQWU12QzlDZzFQRXZlUklySjBBcUV6T3VkVnhZeWZXVUpuOEs2RnpQazBX?=
 =?utf-8?B?K0FBUEI3QkN5TGsxQUFkaWhuU2FwbkUzak5WcGpqbTFWTGxPcjZoMzY1M3Z4?=
 =?utf-8?B?Y0Y0Vzk2Q2thL2RkTThoWGF3MXcrVk9YYStZb0p6b1ZGdndzK3pFYUxUNStF?=
 =?utf-8?B?VHFGTG9aUmJSNHhWT2J4NTFjUy94eFBXUlUzc1NtVytiQSswcDl3aWQ3bzBF?=
 =?utf-8?Q?I73LmSBwP9JVyTvNsznvUrqPQXbZ9ghcKXdqlH/Utz3IK?=
X-MS-Exchange-AntiSpam-MessageData-1: EXFZ7+K7sPzu/Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 beb3b6e5-4528-4431-21ac-08df503500f4
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:27:49.1270
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 
 l4RsAZ935MQB8wA0nDD+PVWWWTNIamoXtF57jP4vpoaVF4af4vKh4S9KZgRgdBwrOcPPHeO/EhlndUci5L2d8w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5819
Message-ID-Hash: XO7BDTYYOETH4GBCXZV5J3447WLN6XRQ
X-Message-ID-Hash: XO7BDTYYOETH4GBCXZV5J3447WLN6XRQ
X-MailFrom: mperttunen@nvidia.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-tegra@vger.kernel.org, Mikko Perttunen <mperttunen@nvidia.com>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/XO7BDTYYOETH4GBCXZV5J3447WLN6XRQ/>
Archived-At: 
 <https://lore.freedesktop.org/20261202-nouveau-gv11b-v1-18-758af3553ef6@nvidia.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvkm_device_tegra_new uses iommu_bit to set the DMA mask before
constructing the device. On GK20A, GM20B and GP10B, the IOMMU selector
is the first bit above the platform DMA mask. GV11B bypasses the system
IOMMU while still needing to set a DMA mask.

Give the Tegra platform data a dma_bits field and use it for the early
dma_set_mask call. Keep iommu_bit for the private IOMMU domain and its
address tag. Set dma_bits to 34 on GK20A and GM20B and to 36 on GP10B
to preserve their existing masks.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h  | 1 +
 drivers/gpu/drm/nouveau/nouveau_platform.c         | 3 +++
 drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c | 5 +----
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h b/drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h
index 0189043382d0..5900e3336db6 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h
@@ -37,6 +37,7 @@ struct nvkm_device_tegra {
 };
 
 struct nvkm_device_tegra_func {
+	u8 dma_bits;
 	/*
 	 * If an IOMMU is used, indicates which address bit will trigger a
 	 * IOMMU translation when set (when this bit is not set, IOMMU is
diff --git a/drivers/gpu/drm/nouveau/nouveau_platform.c b/drivers/gpu/drm/nouveau/nouveau_platform.c
index 9fd351273236..9ca6272ce809 100644
--- a/drivers/gpu/drm/nouveau/nouveau_platform.c
+++ b/drivers/gpu/drm/nouveau/nouveau_platform.c
@@ -59,17 +59,20 @@ static SIMPLE_DEV_PM_OPS(nouveau_pm_ops, nouveau_platform_suspend,
 
 #if IS_ENABLED(CONFIG_OF)
 static const struct nvkm_device_tegra_func gk20a_platform_data = {
+	.dma_bits = 34,
 	.iommu_bit = 34,
 	.require_vdd = true,
 };
 
 static const struct nvkm_device_tegra_func gm20b_platform_data = {
+	.dma_bits = 34,
 	.iommu_bit = 34,
 	.require_vdd = true,
 	.require_ref_clk = true,
 };
 
 static const struct nvkm_device_tegra_func gp10b_platform_data = {
+	.dma_bits = 36,
 	.iommu_bit = 36,
 	/* power provided by generic PM domains */
 	.require_vdd = false,
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c b/drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c
index c04006d38c64..7070d991f3ee 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c
@@ -325,10 +325,7 @@ nvkm_device_tegra_new(const struct nvkm_device_tegra_func *func,
 		goto free;
 	}
 
-	/**
-	 * The IOMMU bit defines the upper limit of the GPU-addressable space.
-	 */
-	ret = dma_set_mask(&pdev->dev, DMA_BIT_MASK(tdev->func->iommu_bit));
+	ret = dma_set_mask(&pdev->dev, DMA_BIT_MASK(func->dma_bits));
 	if (ret)
 		goto free;
 

-- 
2.56.1

