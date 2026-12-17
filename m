Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A84F6606A31D
	for <nouveau@archiver.kernel.org>; Thu, 17 Dec 2026 15:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=acj8nKUj
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 92EE71131C3;
	Thu, 17 Dec 2026 15:31:54 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id BC0094065F;
	Thu, 17 Dec 2026 15:31:49 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797521509;
 b=Q4xsuzuKWRCXV/YToiRZbEcMJST1yw/KLcLhDFZQSCMlwl+Q1HGeGPzV5lELcAPP6oKqv
 dP4ZJwdNuVzXsz56f+tfQ9+iTLf9WJQbNTqkdSaD0QwtMtjbEnMrwciuQANlLaILpnZb/Zm
 jDjrU4Tewh24nxEkpQ3kqKjobCyQwjOB2igjWsfB6xHRNgMH9nA+S87fMFjsP+5/wRhXQVr
 m18cJFrXVmo9AdMuKwAMlHKt5rF9/TJ13/12ovqJu7DtV1UzGcnzsH2r1RCMvYYToxq0T/O
 xmrGnTObTr13yUD00BQF0qIHLzY5nXlH5QcNAzzVEr3zbuzwfuZk/33oDFsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797521509; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=npDgGfoCRD7v1jThRA30oAr9yoMae2uSmiJsJiMgfhw=;
 b=E1XBgL+UdaFNTlY7bekSC3nt7StMSeHnQgk2NLmx7LHMehAri+uHGRHugiVTAVyUvRgii
 4jUxpJcAcmTXxCBgB9Qt4VrxMQ+0oNx6HF/0vGehy5XwSJJ87ZUq7H4kpuwmjpghgRuuszK
 3rVPFhn3zuJUEzRTE64NZmiKEyg8ejb4Ab7ZAxm4JQ0R5oLInN7FNqzK5Eh+I0K4rRVFn/b
 /I8Yv3bK0A3MdsMGIoCVmc3ULAqA0SQ+PzT4Mh/jAfjfSms3sRYeKNKYK1SOtaLkhm96xWe
 YLq/oCCT4eH1omaZl6SMT7XbgA0tXqXm37TffNUSLMLc4fkNl3hadhN/iHGQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=linux.alibaba.com;
 arc=none;
 dmarc=pass header.from=linux.alibaba.com policy.dmarc=none
Authentication-Results: mail.freedesktop.org;
 dkim=pass header.d=linux.alibaba.com; arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=linux.alibaba.com
 policy.dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 5FE5E403C3
	for <nouveau@lists.freedesktop.org>; Thu, 17 Dec 2026 09:18:30 +0000 (UTC)
X-Greylist: delayed 305 seconds by postgrey-1.36 at gabe;
 Thu, 17 Dec 2026 09:18:24 UTC
Received: from out30-112.freemail.mail.aliyun.com
 (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 58A3B112E62;
	Thu, 17 Dec 2026 09:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797499102; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=npDgGfoCRD7v1jThRA30oAr9yoMae2uSmiJsJiMgfhw=;
	b=acj8nKUjhvOVcmkt9p4FMlIKsxGXrPx/eoi9q6sPuPVG7Plr9NFfk/sR2HXGWMIB0Po33un+9lsqfFZVx+atoSe1J/i3YUb0Q2PjruJ/68Z07Rvk8tKy+IfTxVrlt2YucOeImW9SQB6yxMXsET2y2qjFFS0hws2Acd91MQx0kWQ=
X-Alimail-AntiSpam: 
 AC=PASS;BC=-1|-1;BR=01201311R691e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=fengwei_yin@linux.alibaba.com;NM=1;PH=DS;RN=87;SR=0;TI=SMTPD_---0XHbE8LX_1797498788;
Received: from U-V2QX163P-2032.local(mailfrom:fengwei_yin@linux.alibaba.com
 fp:SMTPD_---0XHbE8LX_1797498788 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 17:13:11 +0800
Date: Thu, 17 Dec 2026 17:13:07 +0800
From: YinFengwei <fengwei_yin@linux.alibaba.com>
To: Zi Yan <ziy@nvidia.com>
Subject: Re: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
Message-ID: <ayOno1uFQGmStsxV@U-V2QX163P-2032.local>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
X-MailFrom: fengwei_yin@linux.alibaba.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation
Message-ID-Hash: TUXA6PPOOFFGMETH62XXILVAC2EHEFLH
X-Message-ID-Hash: TUXA6PPOOFFGMETH62XXILVAC2EHEFLH
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:31:46 +0000
CC: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Hugh Dickins <hughd@google.com>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Alistair Popple <apopple@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>,
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>,
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Usama Arif <usama.arif@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, linux-sh@vger.kernel.org,
 linux-doc@vger.kernel.org, Phillip Lougher <phillip@squashfs.org.uk>,
 Pratyush Yadav <pratyush@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Dan Williams <djbw@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/TUXA6PPOOFFGMETH62XXILVAC2EHEFLH/>
Archived-At: 
 <https://lore.freedesktop.org/ayOno1uFQGmStsxV@U-V2QX163P-2032.local/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Wed, Dec 16, 2026 at 03:02:51PM -0500, Zi Yan wrote:
> This series uses the PG_folio page flag (reserved by commit b26c65bedbff4
> "mm/page-flags: remove PG_private") to identify pages belonging to
> non-hugetlb rmappable folios, and stops calling into rmap for user-mapped
> non-folio pages (e.g., driver buffers mapped via vm_insert*(),
> remap_vmalloc_range*(), or driver ->fault(), and vDSO).

For pages inserted via vm_insert_page(), memory_failure() can locate the mapping
task through rmap. Why are these pages being filtered out here? Thanks.

Regards
Yin, Fengwei

