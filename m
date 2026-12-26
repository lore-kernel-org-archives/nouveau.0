Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0583606A31A
	for <nouveau@archiver.kernel.org>; Sat, 26 Dec 2026 19:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alum.mit.edu header.i=@alum.mit.edu header.a=rsa-sha256 header.s=selector2 header.b=WXrLpQ3N
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id C7AE310E77A;
	Sat, 26 Dec 2026 19:02:34 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id ADA604067F;
	Sat, 26 Dec 2026 19:02:29 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798311749;
 b=R39Iz+CTpWgXMtB8oY1gE/lY+UZ4NdtJ22olgQCnqPvDNS0QhPApmiz9L5FVpnjN3CJ8o
 iWpcdnZ5X74KEwel5ie3c8bl0Y0bfIhhUJ/IePI5bvqYlOVpWQZOyuhB0WjEQwHPoKrwLBS
 dAyfA/yayp2GqxKfEczZOv4HZW7X76JK/AnzrdH3IEjdXeIBI6wF7QtPovyNp2bGQwHBzMJ
 pJdFMmNzm12MCtTdevejK6OwhBWuTGyuu2MZaM6b7sf0zEYpMUhzEJ+N/C/h2ZNdT+EqESx
 izhzWrxhLhefqdSSkkBi58G/QQyhPqarak6gqMT7Q2enph4oIjGxiVBS6hdQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798311749; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=DlfJhJuFXk/d2znhfwpQmmID+Zn+jhxfxne2+C0apxc=;
 b=pto5AYaX8hDpwLl/knNGHAHat6HJ9+EiGx6kWSWtRkeAxV9ZOJmYL48p3uMkYykv30rZT
 jrz/qbXLEq6TEy6h6oqyMPLqgvQY+2h4+9TOgi1h2iPH5vgUld0N630U8W6k/3thDf8A9o/
 onpkw1nCf6ftbg+1ijRgJpF6YSnO0mbsLXcdtU2ercyXbmIfwaR1QsCkV68o1QKNS+qmw+7
 oNGvvO6Pe0TuKpedXhXscT5DaLNF9xDpw5I2xrOHyt5j8IXSJDK8HQ8mzhLSSkjtYuEH7r1
 2Lu9qSqJj/R2+uiaIHUeedzHhFYiFXpOxhwzpCc+iEdpGCpmy6ppdFHX4X/w==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=fail header.d=alum.mit.edu;
 arc=pass;
 dmarc=fail header.from=alum.mit.edu policy.dmarc=reject
Authentication-Results: mail.freedesktop.org; dkim=fail header.d=alum.mit.edu;
 arc=pass;
 dmarc=fail (Used From Domain Record) header.from=alum.mit.edu policy.dmarc=reject
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 372124005D
	for <nouveau@lists.freedesktop.org>; Sat, 26 Dec 2026 19:02:27 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11020133.outbound.protection.outlook.com [52.101.61.133])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 021F910E6B0
	for <nouveau@lists.freedesktop.org>; Sat, 26 Dec 2026 19:02:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nwS11C53uKk5Q1v3ro8B+EEN+lWgrWAZiLHc0FgC2uX1BhmpJDWld8Ud8CBMErkFIQpGM4j0suDAE6wZoCtDikizqpy1kWw8l8Q5zE8Z9mQXb+ei7pfGxC/hrP/I3Lp8Zb8idWc+1OSkrBt+D4x0YLHYhhRq/uPpvY5g3ybtQdFxIqB5o3J842YGsOa0FhaYxU8yGXYw3A1hdwuI89cCoFwrrFCwh4CsWBzr38AoVysNq62hY2b1O5yFUSHON7kGfPT3YvBSxR41uAQXef9ZYN1wFmGg9yHc35W9xLQFOVVhw1MPjvMoIusqZwomPDmJxJYRmsqptOZOG9D8Q25fxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DlfJhJuFXk/d2znhfwpQmmID+Zn+jhxfxne2+C0apxc=;
 b=lBbtBUiZXmKCbYD+1/AgtzAgTAJaDZa5ANKOLxndy0biwVF/zcnv/NClTRmmjBAwPjq2PK8BgIkKjrMPlEtz2X6GR7+ssj4aXlqhR/ZoO9d6rBAYSSU26fQUNvU6lQAfhyqcDXH+GN7K5rN8PMO190DA10w6cVCtapRp/4t6pZWZR9EPdMCYCxJ6NbYF8ASbSOAu1M2PQT1YLy53bbs3fsVMqT57wUP/WwDcnmIclGl1uMKwXVR7EM2faOH0Imxqy7J/FZzSH1uqtFtUFYeoJ0d3SxmJ+rWtb+hTMLnsZWX0rpQS536VbLp4yevZM8brbysM25zOVJjCV7NW1XOh3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 18.7.68.33) smtp.rcpttodomain=lists.freedesktop.org
 smtp.mailfrom=alum.mit.edu; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=alum.mit.edu; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alum.mit.edu;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DlfJhJuFXk/d2znhfwpQmmID+Zn+jhxfxne2+C0apxc=;
 b=WXrLpQ3NlGS57lZXAQpVqGlMsbuQA+GHk8gp+A2x9OM+t2wWFc4kUniqdEm27JcmV6QWPRqCayZPRtvPrzvsg1gTbn3osmAOJuxPa7So06/a1oHloWjFBrt4mKnyUIzLUdoI5Q+SW7/kR7UmPDej2xnpl79RdCRue7hLyxt2FsI=
Received: from CH2PR03CA0011.namprd03.prod.outlook.com (2603:10b6:610:59::21)
 by SJ0PR12MB6877.namprd12.prod.outlook.com (2603:10b6:a03:47f::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sat, 26 Dec
 2026 19:02:19 +0000
Received: from LV8PEPF0000005B.namprd02.prod.outlook.com
 (2603:10b6:610:59:cafe::79) by CH2PR03CA0011.outlook.office365.com
 (2603:10b6:610:59::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Sat,
 26 Dec 2026 19:02:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 18.7.68.33) smtp.mailfrom=alum.mit.edu; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=alum.mit.edu;
Received-SPF: Pass (protection.outlook.com: domain of alum.mit.edu designates
 18.7.68.33 as permitted sender) receiver=protection.outlook.com;
 client-ip=18.7.68.33; helo=outgoing-alum.mit.edu; pr=C
Received: from outgoing-alum.mit.edu (18.7.68.33) by
 LV8PEPF0000005B.mail.protection.outlook.com (10.167.245.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sat, 26 Dec 2026 19:02:18 +0000
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com
 [209.85.218.42])
	(authenticated bits=0)
        (User authenticated as imirkin@ALUM.MIT.EDU)
	by outgoing-alum.mit.edu (8.14.7/8.12.4) with ESMTP id 6BQJ2G3T027083
	(version=TLSv1/SSLv3 cipher=AES128-GCM-SHA256 bits=128 verify=NOT)
	for <nouveau@lists.freedesktop.org>; Sat, 26 Dec 2026 14:02:17 -0500
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c59a3761303so646538066b.3
        for <nouveau@lists.freedesktop.org>;
 Sat, 26 Dec 2026 11:02:17 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErFDdmzFS+aDL+hjOVXkqNhsWlrsZtoZdJxbdOOJTk3y50mZLyqYhT00PfeoNJmS3q9hSY+RpYJN@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHTOSWoC6WQ7kC2pcQ2BnfRwP23xgCEvLoUxSbUPtro9furEPIC
	6kbeprlkN97xl7mNp7vAaRpxHb03SMAV31xvYjDR0PflnApxAgmL6DH81xpeiggs6GjoYARe9gN
	3LJkVWrgYsFkE3j0/ZGEWDwNsj2So+BQ=
X-Received: by 2002:a17:907:3d44:b0:c58:3b17:c4fb with SMTP id
 a640c23a62f3a-c59ea7d3b85mr974708666b.15.1798311735879; Sat, 26 Dec 2026
 11:02:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225054533.203088-1-hirap1939@gmail.com>
In-Reply-To: <20261225054533.203088-1-hirap1939@gmail.com>
From: Ilia Mirkin <imirkin@alum.mit.edu>
Date: Sat, 26 Dec 2026 14:02:02 -0500
X-Gmail-Original-Message-ID: 
 <CAKb7Uvjj71VYwoE7YHKAuvFSaCiMrJOqfhbfzPSFPZGQtAzRhQ@mail.gmail.com>
X-Gm-Features: Aa3M54rKUdmPsYN9G_FYfm5YthTB07t1k7EdZCFto686JvtrGZ1In8-gamnt2vE
Message-ID: 
 <CAKb7Uvjj71VYwoE7YHKAuvFSaCiMrJOqfhbfzPSFPZGQtAzRhQ@mail.gmail.com>
Subject: Re: [PATCH] drm/nouveau/disp: program HDMI audio AVAL on MCP89
To: Hiraku Sato <hirap1939@gmail.com>
Content-Type: multipart/alternative; boundary="000000000000366f6d06638e14d3"
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005B:EE_|SJ0PR12MB6877:EE_
X-MS-Office365-Filtering-Correlation-Id: 23dfe95e-7d3f-4c34-4077-08df6382c35d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
 BCL:0;ARA:13230040|82310400026|376014|261223233116899003|36860700016|786006|23010399003|41320700013|43022699015|1800799024|56012099006|6133799003|8096899003|13003099007|18002099003|22082099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261009223027099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|10067099003;
X-Microsoft-Antispam-Message-Info: 
 HctAUlpp/2YuWbUZdH76ZcWMcrJkuZonJrGfT58fr3p2z5qLnR0d8yVIVvkXwXVE+hc2gc39Oh60tRTy64F2S6K0EzAbhvoydP9Ssn450aU/eIU3kf0fil+rZRsvOOq3zzhvSiLy5rOaPL4Oxey3FDCFklq0hQ/x685VTlSOBSYshlZpN4uoADhH2rPCisKm8cs/gSrbnMh8Kf3sDQOBTJSOMaL1T2+MMMlVBT8Xf9irStgiMPBHhs7wvAPQKL2g5KMLp1ZO/N6+rBj3E+Pr9QUZ/LZy9d7yyRhfaqCiBhGn3Mq88fh63J0jqwalisRV2qUvM3DsSP6ijo87155mdjlBZhOAda5gTiVtOaQc+hOLjT8Xr5jyQtzjAG8ZXoUqGVWT2mRO+qKu7vyL6yKyAPLslWfiHi3i7EphYZ0UC/F2IYMBpK+qvEvNnJ/qgHOVpxW3HYsqW4l95maIor9Pr4PIl8JvfuMpxPb6eHBoG6rnJK7lbsNqsZFxIE2YBW/GiuxzpoUMKVfWHaBbkQKr88hHNqzOk7VMrWXRMP259HSsZwiHAlHuORHaR8tpSM5mSQi0kbbBpn0sVZV4Wyra+rK7nd7GpKUTQDdbe/rx79cLTsoQJDbM04xSrLTjHNpaw2gyuRt6uNB65pymwUib+Q==
X-Forefront-Antispam-Report: 
 CIP:18.7.68.33;CTRY:US;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:outgoing-alum.mit.edu;PTR:outgoing-alum.mit.edu;CAT:NONE;SFS:(13230040)(82310400026)(376014)(261223233116899003)(36860700016)(786006)(23010399003)(41320700013)(43022699015)(1800799024)(56012099006)(6133799003)(8096899003)(13003099007)(18002099003)(22082099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261009223027099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
 ShVYsTwNTR46pTjp/JOFAs/2O49gjKX24JxXouGHewLVigVkQZJ84SZEd8NuVJTaeOpaeJtSzVoJYz/SX9YospfNxxBb+bOGdZygUiQkZIUe+tnaa5NwRCxkzB46shzTDQC1IWNJbyIyDfmKYTaeHzfKrxN29HRMgHp2pAAwOa+B76tUjQ02nJ9nF/RZy14Za3x9HBDtIdxEP01gAhREKWXMkv1j2g//UGeTz6Y7IQPglIk4Njq4D1QzZ7+cLgdAzPhrwktJ+n+CXU9LGr2Zya7ICXoTE5d5189SAWmpwYctuptexgxM58Bo//5C23Jn2n2eFNRYsDGludieK62UcewFHyAJ5D3D4W8kubNzH7/SujEYOA/DgERztqV0DFtP9K/RKziyiRO+qo6weBcS10lDRvoCVmtzvz4Td5feVTzppE/smb/YRnphy68HWiQF
X-OriginatorOrg: alum.mit.edu
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 19:02:18.2134
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 23dfe95e-7d3f-4c34-4077-08df6382c35d
X-MS-Exchange-CrossTenant-Id: 3326b102-c043-408b-a990-b89e477d582f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: 
 TenantId=3326b102-c043-408b-a990-b89e477d582f;Ip=[18.7.68.33];Helo=[outgoing-alum.mit.edu]
X-MS-Exchange-CrossTenant-AuthSource: 
 LV8PEPF0000005B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6877
Message-ID-Hash: FIHYMLPUMP7XPTDUDFYU2PN4GKUWCJZ2
X-Message-ID-Hash: FIHYMLPUMP7XPTDUDFYU2PN4GKUWCJZ2
X-MailFrom: imirkin@alum.mit.edu
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>,
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/FIHYMLPUMP7XPTDUDFYU2PN4GKUWCJZ2/>
Archived-At: 
 <https://lore.freedesktop.org/CAKb7Uvjj71VYwoE7YHKAuvFSaCiMrJOqfhbfzPSFPZGQtAzRhQ@mail.gmail.com/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000366f6d06638e14d3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I'm curious if you've looked at a mmiotrace of the blob driver for this.
Unfortunately I wasn't able to find an existing one after looking through
old bugs, private repos, etc. I do have one for a GT215 here:
https://people.freedesktop.org/~imirkin/traces/nva3/ and there are no
writes to the AVAL registers that I can see. In a vbios I have for MCP89, I
also don't see any writes there either -- one might have expected the vbios
to set these things up "correctly".

We haven't had to program these for other GT21x chips (which are the most
similar to MCP89). I'm 99% sure that at least some people had working audio
in some GT21x HDMI configurations. Perhaps there's something completely
different going wrong -- maybe this sequence of magic things
in gt215_sor_hdmi_ctrl needs to be slightly different to account for the
different clock (set some extra bits, etc)?

I'm sure your approach also functions, but I suspect these values are meant
to be determined automatically (and correctly). The chip and/or vbios
should know about the different clocks. The tegra code
(drivers/gpu/drm/tegra/hdmi.c:tegra_hdmi_setup_audio) seems to write
slightly different values in adjacent registers as well, so I'm not sure
the strategy is exactly 1:1 with nouveau's in terms of letting the hw
generate things, as I see it write the N/CTS values as well. (But I have a
weak understanding of these details, so perhaps it does match -- a bunch of
the extra bits being set by the tegra code are already pre-set in the
registers in my nva3 trace, for example.)

And finally, the Tegra HDMI driver writes these values *after* the reset
sequence, but before the CTRL value. No idea if that's potentially
important. Since the values are constant, perhaps it'd be sufficient to
write them on initialization once.

Cheers,

  -ilia

On Fri, Dec 25, 2026 at 11:33=E2=80=AFAM Hiraku Sato <hirap1939@gmail.com> =
wrote:

> On the Mac mini 2010 (MCP89, GeForce 320M), HDMI audio playback runs
> without errors, but the sink stays silent.  The ELD is read correctly
> and the HDA stream is running.
>
> The cause is that the AVAL registers (0x61c470 + soff, one per sample
> rate, eight in total), which the SOR uses to generate the CTS of the
> HDMI ACR packets, are left at their reset values.  nouveau never
> programs them, and the reset values assume a 54MHz clock (54000 for
> 48kHz), while the HDA audio clock is 24MHz.  The resulting ACR packets
> are wrong and the sink mutes the audio.  54000 is also the value that
> NVIDIA's published GA102 dev_hdacodec manual lists as the reset value
> of AVAL_0480.
>
> Give MCP89 its own HDMI ctrl that writes 24000000 * N / (128 * fs) to
> the AVAL register of each rate before enabling HDMI, the same formula
> the Tegra HDMI driver uses for its AVAL registers, and otherwise reuses
> gt215_sor_hdmi_ctrl.
>
> Only MCP89 is changed, as it is the only chipset this was tested on.
> Other GT21x chipsets share gt215_sor_hdmi and may need the same fix,
> but were not tested.
>
> AI was also used to investigate the cause.  I reviewed the result and
> tested it on real hardware.
>
> Signed-off-by: Hiraku Sato <hirap1939@gmail.com>
> ---
> Tested on:
> - Mac mini 2010 (Macmini4,1), Sony TV, direct HDMI connection
> - 1920x1080: all seven sample rates from 32 to 192kHz play
> - 1280x720 and 1024x768: 48kHz and 44.1kHz play
> - Without this patch, no sample rate plays
>
> The 44.1kHz family (44.1k, 88.2k, 176.4k) does not divide evenly at
> 24MHz (26666.67), so I rounded it to 26667.  Audio plays with the
> rounded value, but I am not sure whether this is the right choice, so
> feedback would be appreciated.
>
>  .../gpu/drm/nouveau/nvkm/engine/disp/gt215.c  |  6 ++--
>  .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |  3 ++
>  .../gpu/drm/nouveau/nvkm/engine/disp/mcp89.c  | 36 ++++++++++++++++++-
>  3 files changed, 41 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c
> index 6318721b6..d5bba776c 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c
> @@ -92,7 +92,7 @@ gt215_sor_dp =3D {
>         .watermark =3D g94_sor_dp_watermark,
>  };
>
> -static void
> +void
>  gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *ior, int head, void *data,
> u32 size)
>  {
>         struct nvkm_device *device =3D ior->disp->engine.subdev.device;
> @@ -115,7 +115,7 @@ gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *ior, in=
t
> head, void *data, u32 siz
>         nvkm_mask(device, 0x61c53c + soff, 0x00010001, 0x00010001);
>  }
>
> -static void
> +void
>  gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *ior, int head, void *data,
> u32 size)
>  {
>         struct nvkm_device *device =3D ior->disp->engine.subdev.device;
> @@ -137,7 +137,7 @@ gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *ior, in=
t
> head, void *data, u32 siz
>         nvkm_mask(device, 0x61c520 + soff, 0x00000001, 0x00000001);
>  }
>
> -static void
> +void
>  gt215_sor_hdmi_ctrl(struct nvkm_ior *ior, int head, bool enable, u8
> max_ac_packet, u8 rekey)
>  {
>         struct nvkm_device *device =3D ior->disp->engine.subdev.device;
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
> index 5d682a774..95f249b25 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
> @@ -150,6 +150,9 @@ void g94_sor_dp_watermark(struct nvkm_ior *, int, u8)=
;
>
>  extern const struct nvkm_ior_func_bl gt215_sor_bl;
>  extern const struct nvkm_ior_func_hdmi gt215_sor_hdmi;
> +void gt215_sor_hdmi_ctrl(struct nvkm_ior *, int, bool, u8, u8);
> +void gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *, int, void *, u32);
> +void gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *, int, void *, u32);
>  void gt215_sor_dp_audio(struct nvkm_ior *, int, bool);
>  extern const struct nvkm_ior_func_hda gt215_sor_hda;
>
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
> index e0c5fb6df..73a539bb9 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
> @@ -26,6 +26,40 @@
>
>  #include <nvif/class.h>
>
> +/*
> + * Audio clock reference values (AVAL), one per sample rate, in the orde=
r
> + * 32k, 44.1k, 88.2k, 176.4k, 48k, 96k, 192k and default.  Their reset
> + * values assume a 54MHz clock, but the HDA audio clock is 24MHz, so eac=
h
> + * value here is 24000000 * N / (128 * fs).  With the reset values the
> + * ACR packets are wrong and the sink mutes the audio.
> + */
> +static const u32
> +mcp89_sor_hdmi_aval[] =3D {
> +       24000, 26667, 26667, 26667, 24000, 24000, 24000, 24000,
> +};
> +
> +static void
> +mcp89_sor_hdmi_ctrl(struct nvkm_ior *ior, int head, bool enable, u8
> max_ac_packet, u8 rekey)
> +{
> +       struct nvkm_device *device =3D ior->disp->engine.subdev.device;
> +       const u32 soff =3D nv50_ior_base(ior);
> +       int i;
> +
> +       if (enable) {
> +               for (i =3D 0; i < ARRAY_SIZE(mcp89_sor_hdmi_aval); i++)
> +                       nvkm_wr32(device, 0x61c470 + soff + i * 4,
> mcp89_sor_hdmi_aval[i]);
> +       }
> +
> +       gt215_sor_hdmi_ctrl(ior, head, enable, max_ac_packet, rekey);
> +}
> +
> +static const struct nvkm_ior_func_hdmi
> +mcp89_sor_hdmi =3D {
> +       .ctrl =3D mcp89_sor_hdmi_ctrl,
> +       .infoframe_avi =3D gt215_sor_hdmi_infoframe_avi,
> +       .infoframe_vsi =3D gt215_sor_hdmi_infoframe_vsi,
> +};
> +
>  static const struct nvkm_ior_func_dp
>  mcp89_sor_dp =3D {
>         .lanes =3D { 3, 2, 1, 0 },
> @@ -45,7 +79,7 @@ mcp89_sor =3D {
>         .power =3D nv50_sor_power,
>         .clock =3D nv50_sor_clock,
>         .bl =3D &gt215_sor_bl,
> -       .hdmi =3D &gt215_sor_hdmi,
> +       .hdmi =3D &mcp89_sor_hdmi,
>         .dp =3D &mcp89_sor_dp,
>         .hda =3D &gt215_sor_hda,
>  };
> --
> 2.56.1
>
>

--000000000000366f6d06638e14d3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I&#39;m curious if you&#39;ve looked at a mmiotrace of the=
 blob driver for this. Unfortunately I wasn&#39;t able to find an existing =
one after looking through old bugs, private repos, etc. I do have one for a=
 GT215 here:=C2=A0<a href=3D"https://people.freedesktop.org/~imirkin/traces=
/nva3/">https://people.freedesktop.org/~imirkin/traces/nva3/</a> and there =
are no writes to the AVAL registers that I can see. In a vbios I have for M=
CP89, I also don&#39;t see any writes there either -- one might have expect=
ed the vbios to set these things up &quot;correctly&quot;.<div><br></div><d=
iv>We haven&#39;t had to program these for other GT21x chips (which are the=
 most similar to MCP89). I&#39;m 99% sure that at least some people had wor=
king audio in some GT21x HDMI configurations. Perhaps there&#39;s something=
 completely different going wrong -- maybe this sequence of magic things in=
=C2=A0gt215_sor_hdmi_ctrl needs to be slightly different to account for the=
 different clock (set some extra bits, etc)?<div><br></div><div>I&#39;m sur=
e your approach also functions, but I suspect these values are meant to be =
determined automatically (and correctly). The chip and/or vbios should know=
 about the different clocks. The tegra code (drivers/gpu/drm/tegra/hdmi.c:t=
egra_hdmi_setup_audio) seems to write slightly different values in adjacent=
 registers as well, so I&#39;m not sure the strategy is exactly 1:1 with no=
uveau&#39;s in terms of letting the hw generate things, as I see it write t=
he N/CTS values as well. (But I have a weak understanding of these details,=
 so perhaps it does match -- a bunch of the extra bits being set by the teg=
ra code are already pre-set in the registers in my nva3 trace, for example.=
)</div><div><br></div><div>And finally, the Tegra HDMI driver writes these =
values *after* the reset sequence, but before the CTRL value. No idea if th=
at&#39;s potentially important. Since the values are constant, perhaps it&#=
39;d be sufficient to write them on initialization once.</div><div><br></di=
v><div>Cheers,</div><div><br></div><div>=C2=A0 -ilia</div></div></div><br><=
div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Dec=
 25, 2026 at 11:33=E2=80=AFAM Hiraku Sato &lt;<a href=3D"mailto:hirap1939@g=
mail.com" target=3D"_blank">hirap1939@gmail.com</a>&gt; wrote:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-lef=
t:1px solid rgb(204,204,204);padding-left:1ex">On the Mac mini 2010 (MCP89,=
 GeForce 320M), HDMI audio playback runs<br>
without errors, but the sink stays silent.=C2=A0 The ELD is read correctly<=
br>
and the HDA stream is running.<br>
<br>
The cause is that the AVAL registers (0x61c470 + soff, one per sample<br>
rate, eight in total), which the SOR uses to generate the CTS of the<br>
HDMI ACR packets, are left at their reset values.=C2=A0 nouveau never<br>
programs them, and the reset values assume a 54MHz clock (54000 for<br>
48kHz), while the HDA audio clock is 24MHz.=C2=A0 The resulting ACR packets=
<br>
are wrong and the sink mutes the audio.=C2=A0 54000 is also the value that<=
br>
NVIDIA&#39;s published GA102 dev_hdacodec manual lists as the reset value<b=
r>
of AVAL_0480.<br>
<br>
Give MCP89 its own HDMI ctrl that writes 24000000 * N / (128 * fs) to<br>
the AVAL register of each rate before enabling HDMI, the same formula<br>
the Tegra HDMI driver uses for its AVAL registers, and otherwise reuses<br>
gt215_sor_hdmi_ctrl.<br>
<br>
Only MCP89 is changed, as it is the only chipset this was tested on.<br>
Other GT21x chipsets share gt215_sor_hdmi and may need the same fix,<br>
but were not tested.<br>
<br>
AI was also used to investigate the cause.=C2=A0 I reviewed the result and<=
br>
tested it on real hardware.<br>
<br>
Signed-off-by: Hiraku Sato &lt;<a href=3D"mailto:hirap1939@gmail.com" targe=
t=3D"_blank">hirap1939@gmail.com</a>&gt;<br>
---<br>
Tested on:<br>
- Mac mini 2010 (Macmini4,1), Sony TV, direct HDMI connection<br>
- 1920x1080: all seven sample rates from 32 to 192kHz play<br>
- 1280x720 and 1024x768: 48kHz and 44.1kHz play<br>
- Without this patch, no sample rate plays<br>
<br>
The 44.1kHz family (44.1k, 88.2k, 176.4k) does not divide evenly at<br>
24MHz (26666.67), so I rounded it to 26667.=C2=A0 Audio plays with the<br>
rounded value, but I am not sure whether this is the right choice, so<br>
feedback would be appreciated.<br>
<br>
=C2=A0.../gpu/drm/nouveau/nvkm/engine/disp/gt215.c=C2=A0 |=C2=A0 6 ++--<br>
=C2=A0.../gpu/drm/nouveau/nvkm/engine/disp/ior.h=C2=A0 =C2=A0 |=C2=A0 3 ++<=
br>
=C2=A0.../gpu/drm/nouveau/nvkm/engine/disp/mcp89.c=C2=A0 | 36 +++++++++++++=
+++++-<br>
=C2=A03 files changed, 41 insertions(+), 4 deletions(-)<br>
<br>
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c b/drivers/gpu=
/drm/nouveau/nvkm/engine/disp/gt215.c<br>
index 6318721b6..d5bba776c 100644<br>
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c<br>
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c<br>
@@ -92,7 +92,7 @@ gt215_sor_dp =3D {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .watermark =3D g94_sor_dp_watermark,<br>
=C2=A0};<br>
<br>
-static void<br>
+void<br>
=C2=A0gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *ior, int head, void *da=
ta, u32 size)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct nvkm_device *device =3D ior-&gt;disp-&gt=
;engine.subdev.device;<br>
@@ -115,7 +115,7 @@ gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *ior, int =
head, void *data, u32 siz<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 nvkm_mask(device, 0x61c53c + soff, 0x00010001, =
0x00010001);<br>
=C2=A0}<br>
<br>
-static void<br>
+void<br>
=C2=A0gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *ior, int head, void *da=
ta, u32 size)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct nvkm_device *device =3D ior-&gt;disp-&gt=
;engine.subdev.device;<br>
@@ -137,7 +137,7 @@ gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *ior, int =
head, void *data, u32 siz<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 nvkm_mask(device, 0x61c520 + soff, 0x00000001, =
0x00000001);<br>
=C2=A0}<br>
<br>
-static void<br>
+void<br>
=C2=A0gt215_sor_hdmi_ctrl(struct nvkm_ior *ior, int head, bool enable, u8 m=
ax_ac_packet, u8 rekey)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct nvkm_device *device =3D ior-&gt;disp-&gt=
;engine.subdev.device;<br>
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h b/drivers/gpu/d=
rm/nouveau/nvkm/engine/disp/ior.h<br>
index 5d682a774..95f249b25 100644<br>
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h<br>
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h<br>
@@ -150,6 +150,9 @@ void g94_sor_dp_watermark(struct nvkm_ior *, int, u8);<=
br>
<br>
=C2=A0extern const struct nvkm_ior_func_bl gt215_sor_bl;<br>
=C2=A0extern const struct nvkm_ior_func_hdmi gt215_sor_hdmi;<br>
+void gt215_sor_hdmi_ctrl(struct nvkm_ior *, int, bool, u8, u8);<br>
+void gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *, int, void *, u32);<br=
>
+void gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *, int, void *, u32);<br=
>
=C2=A0void gt215_sor_dp_audio(struct nvkm_ior *, int, bool);<br>
=C2=A0extern const struct nvkm_ior_func_hda gt215_sor_hda;<br>
<br>
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c b/drivers/gpu=
/drm/nouveau/nvkm/engine/disp/mcp89.c<br>
index e0c5fb6df..73a539bb9 100644<br>
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c<br>
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c<br>
@@ -26,6 +26,40 @@<br>
<br>
=C2=A0#include &lt;nvif/class.h&gt;<br>
<br>
+/*<br>
+ * Audio clock reference values (AVAL), one per sample rate, in the order<=
br>
+ * 32k, 44.1k, 88.2k, 176.4k, 48k, 96k, 192k and default.=C2=A0 Their rese=
t<br>
+ * values assume a 54MHz clock, but the HDA audio clock is 24MHz, so each<=
br>
+ * value here is 24000000 * N / (128 * fs).=C2=A0 With the reset values th=
e<br>
+ * ACR packets are wrong and the sink mutes the audio.<br>
+ */<br>
+static const u32<br>
+mcp89_sor_hdmi_aval[] =3D {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A024000, 26667, 26667, 26667, 24000, 24000, 24000=
, 24000,<br>
+};<br>
+<br>
+static void<br>
+mcp89_sor_hdmi_ctrl(struct nvkm_ior *ior, int head, bool enable, u8 max_ac=
_packet, u8 rekey)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct nvkm_device *device =3D ior-&gt;disp-&gt=
;engine.subdev.device;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0const u32 soff =3D nv50_ior_base(ior);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0int i;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (enable) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i &lt=
; ARRAY_SIZE(mcp89_sor_hdmi_aval); i++)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0nvkm_wr32(device, 0x61c470 + soff + i * 4, mcp89_sor_hdmi_aval[i]=
);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0gt215_sor_hdmi_ctrl(ior, head, enable, max_ac_p=
acket, rekey);<br>
+}<br>
+<br>
+static const struct nvkm_ior_func_hdmi<br>
+mcp89_sor_hdmi =3D {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.ctrl =3D mcp89_sor_hdmi_ctrl,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.infoframe_avi =3D gt215_sor_hdmi_infoframe_avi=
,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.infoframe_vsi =3D gt215_sor_hdmi_infoframe_vsi=
,<br>
+};<br>
+<br>
=C2=A0static const struct nvkm_ior_func_dp<br>
=C2=A0mcp89_sor_dp =3D {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .lanes =3D { 3, 2, 1, 0 },<br>
@@ -45,7 +79,7 @@ mcp89_sor =3D {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .power =3D nv50_sor_power,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .clock =3D nv50_sor_clock,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .bl =3D &amp;gt215_sor_bl,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.hdmi =3D &amp;gt215_sor_hdmi,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.hdmi =3D &amp;mcp89_sor_hdmi,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .dp =3D &amp;mcp89_sor_dp,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .hda =3D &amp;gt215_sor_hda,<br>
=C2=A0};<br>
-- <br>
2.56.1<br>
<br>
</blockquote></div>

--000000000000366f6d06638e14d3--
