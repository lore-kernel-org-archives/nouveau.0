Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C125C606A31F
	for <nouveau@archiver.kernel.org>; Tue, 29 Dec 2026 18:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DQkHh7cG
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 3336510F7DC;
	Tue, 29 Dec 2026 18:36:08 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 013A8406A7;
	Tue, 29 Dec 2026 18:36:03 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798569362;
 b=decK6u9TAQbK/CdXBYzOe2zO7TWczIILWwMEYFIS37qsJgPShDITXaE2FpSFcYMkKW7T3
 5yBjOeRhdAJoE+mh7Vaqn/n2ppu+hn6K1c8OgIVt2rXLzKwsSCNAZzK16fD6dzEhioKp1B8
 U/CuNPYt9CndwcKpPPiHCpige/8Vl/IgTA3dX145pNjiJ9r8SDHCiDf0yKEur18vW3NnjgX
 617fllX7e7WEFyubaysp09gfJ3OCU51jIfEP4gjO4rYkkN6IzrhteU2ufMIMfJLDtCKz8Mu
 KIzwDiMyYJXU9v1UVwbKEXbvUvh/2ZcPadtkQhU3G2WWbOeAf99jWT8fS/aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798569362; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=NxGQjpAP49qnGQjVonsK01+XfDdIU3H11+ezGNr54Ns=;
 b=NlMN0HmILsgrMRfyrgkw6+mlEZqtx/AEPcb+iOg1su1CJDt9D6pl1tTZ3CGOcHV9vfgk5
 gEm1xCM/4ymF5bJRtliN6Beaj2GIHSxuH9RqKntLCmzomrY/uz0xE+Td31Y7ysX1e5xr837
 mbrBDN9o1C0ZzzwWJgu4ZwWfNtnIRes4hWo7LpPaU4mh5b3e/jqph8fFCpnoDUenC71JWtg
 SE3b+tULqInhMqYjXNUI0Tu5T1bJPe/EDnNelNV1hWe7f74b/SlWi0AS3QwSScy6s7VPd0s
 tYnNg6ZvQqnATCpGmKSIBLZ90MdfC9W3Rwv2lU31w7ZZZa5bEKYLzEOychaw==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail header.d=linux.dev;
 arc=none;
 dmarc=fail header.from=linux.dev policy.dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=fail header.d=linux.dev;
 arc=none (Message is not ARC signed);
 dmarc=fail (Used From Domain Record) header.from=linux.dev policy.dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id 359594045E
	for <nouveau@lists.freedesktop.org>; Tue, 29 Dec 2026 18:36:01 +0000 (UTC)
X-Greylist: delayed 2078 seconds by postgrey-1.36 at gabe;
 Tue, 29 Dec 2026 18:35:55 UTC
Received: from out-135.mta1.migadu.com (out-135.mta1.migadu.com
 [95.215.58.135])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D05FB10F351
	for <nouveau@lists.freedesktop.org>; Tue, 29 Dec 2026 18:35:55 +0000 (UTC)
X-Envelope-To: nouveau@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=cMC2fPpSou3cyK4iCNhiNzr9gvZRffBr/Yj5ssAqwyg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798569353; v=1; x=1799174153;
 b=DQkHh7cGNa8f4L2rqocXymX081Zm+H8alAqPLM6ZcslFLJFNSFLqJ3LvV+LhpD79Txjo+HdB
 nFLhIYJXWy5eAw16CD3go/sp9eoLZkKXifgmKW7A1PIMrQM4y5ZamzaDUW+6mXsI1pky2MQV1uq
 +MBJe+XSSuBrEGXzHdmCliSQ=
X-Envelope-To: nouveau@lists.freedesktop.org
Received: by mta10.migadu.com with ESMTPS id 626fb8cbd591fee9;
	Tue, 29 Dec 2026 18:35:53 +0000
X-Mizu-Trace-ID: 626fb8cbd591fee9
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Zi Yan <ziy@nvidia.com>
Subject: Re: [PATCH for 7.6 23/26] docs/mm: document procfs and pagemap
 behavior for non-rmappable pages
Date: Tue, 29 Dec 2026 10:35:45 -0800
Message-ID: <20261229183546.2500940-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261216-add_pg_folio-v1-23-ee31b3b253a3@nvidia.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: COO7TCIXLNXEDF7MNQFT4BVUCWE5NBCT
X-Message-ID-Hash: COO7TCIXLNXEDF7MNQFT4BVUCWE5NBCT
X-MailFrom: usama.arif@linux.dev
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Usama Arif <usama.arif@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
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
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, linux-sh@vger.kernel.org,
 linux-doc@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/COO7TCIXLNXEDF7MNQFT4BVUCWE5NBCT/>
Archived-At: 
 <https://lore.freedesktop.org/20261229183546.2500940-1-usama.arif@linux.dev/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 15:03:14 -0500 Zi Yan <ziy@nvidia.com> wrote:

> Pages that are not tracked by reverse mapping (PG_folio clear, e.g., vDSO
> or driver-allocated pages mapped into userspace) no longer maintain a
> mapcount or contribute to NR_FILE_MAPPED.
> 
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> To: David Hildenbrand <david@kernel.org>
> To: Jonathan Corbet <corbet@lwn.net>
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: Mike Rapoport <rppt@kernel.org>
> Cc: Suren Baghdasaryan <surenb@google.com>
> Cc: Michal Hocko <mhocko@suse.com>
> Cc: Shuah Khan <skhan@linuxfoundation.org>
> Cc: Randy Dunlap <rdunlap@infradead.org>
> Cc: linux-mm@kvack.org
> Cc: linux-doc@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-fsdevel@vger.kernel.org
> ---
>  Documentation/admin-guide/mm/pagemap.rst | 12 +++++++++---
>  Documentation/filesystems/proc.rst       | 13 +++++++++++--
>  2 files changed, 20 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/admin-guide/mm/pagemap.rst b/Documentation/admin-guide/mm/pagemap.rst
> index f000296e5ab37..b48960de5d272 100644
> --- a/Documentation/admin-guide/mm/pagemap.rst
> +++ b/Documentation/admin-guide/mm/pagemap.rst
> @@ -50,7 +50,9 @@ There are four components to pagemap:
>     process. Bit 56 is clear when any page page of the larger allocation
>     is *maybe* mapped in a different process. In some cases, a large allocation
>     might be treated as "maybe mapped by multiple processes" even though this
> -   is no longer the case.
> +   is no longer the case. For pages that are not tracked by reverse mapping
> +   (e.g., vDSO or certain driver-allocated pages mapped into userspace), bit 56
> +   is always clear.
>  
>     Efficient users of this interface will use ``/proc/pid/maps`` to
>     determine which areas of memory are actually mapped and llseek to
> @@ -62,7 +64,9 @@ There are four components to pagemap:
>     (e.g., THP) is mapped. In these configurations, the average number of
>     mappings per page in this larger allocation is returned instead. However,
>     if any page of the large allocation is mapped, the returned value will
> -   be at least 1.
> +   be at least 1. Pages that are not tracked by reverse mapping (e.g., vDSO or
> +   certain driver-allocated pages mapped into userspace) report 0 even when
> +   mapped.
>  
>  The page-types tool in the tools/mm directory can be used to query the
>  number of times a page is mapped.
> @@ -183,7 +187,9 @@ LRU related page flags
>  9 - RECLAIM
>     The page will be reclaimed soon after its pageout IO completed.
>  11 - MMAP
> -   A memory mapped page.
> +   A memory mapped page. Not set for pages that are not tracked by reverse
> +   mapping (e.g., vDSO or certain driver-allocated pages mapped into
> +   userspace).
>  12 - ANON
>     A memory mapped page that is not part of a file.
>  13 - SWAPCACHE
> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
> index 8696359b06498..5c7c4c3337fd0 100644
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -525,6 +525,11 @@ average number of mappings per page in this larger allocation might be used
>  as an approximation for the number of mappings of a page. The PSS calculation
>  will be imprecise in this case.
>  
> +Pages that are not tracked by reverse mapping (e.g., vDSO or certain
> +driver-allocated pages mapped into userspace) do not maintain a mapcount.
> +Such pages are accounted as "private" and contribute their full size to PSS
> +even when mapped multiple times.
> +

This makes the vDSO show up as Private_Clean in every process, so it looks
like memory that only that process uses. Could we account these pages as
shared instead, like smaps_account() already does for non-present entries
("maybe shared, but not sure how often")? That would also match pagemap,
which never reports them as exclusively mapped.

>  "Referenced" indicates the amount of memory currently marked as referenced or
>  accessed.
>  
> @@ -722,7 +727,9 @@ size, in KB, that is backing the mapping up.
>  Note that some kernel configurations do not track the precise number of times
>  a page part of a larger allocation (e.g., THP) is mapped. In these
>  configurations, "mapmax" might correspond to the average number of mappings
> -per page in such a larger allocation instead.
> +per page in such a larger allocation instead. Pages that are not tracked by
> +reverse mapping (e.g., vDSO or certain driver-allocated pages mapped into
> +userspace) do not maintain a mapcount and are not reflected in "mapmax".
>  
>  1.2 Kernel data
>  ---------------
> @@ -1191,7 +1198,9 @@ Mapped
>                files which have been mmapped, such as libraries. Note that some
>                kernel configurations might consider all pages part of a larger
>                allocation (e.g., THP) as "mapped", as soon as a single page is
> -              mapped.
> +              mapped. Pages that are not tracked by reverse mapping (e.g.,
> +              vDSO or certain driver-allocated pages mapped into userspace)
> +              are not included.

Does Mlocked need the same note? mlock_pte_range() now skips these pages,
so an mlocked KVM vCPU mapping, for example, still counts in VmLck but no
longer in Mlocked.

>  Shmem
>                Total memory used by shared memory (shmem) and tmpfs
>  KReclaimable
> 
> -- 
> 2.53.0
> 
> 
