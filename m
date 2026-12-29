Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 999B3606A31F
	for <nouveau@archiver.kernel.org>; Tue, 29 Dec 2026 18:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=obVlz2Hc
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 8291310F847;
	Tue, 29 Dec 2026 18:07:35 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 5E5C4406A7;
	Tue, 29 Dec 2026 18:07:30 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1798567650;
 b=QH7wPZkOBo8mSJ2/+i/t+kd452PZ3WdZqBIG+rdJUcXVI060tcjGFNbzAR8eg3iXqJXzm
 XOYP8ES40oPdDiUfcKAv3Ixa26gmLDlAMhBSOrdHUvvq3tzq8DMidB0QXyFBuwdhIUmy7Vk
 4YeODHrW/aQkhdSTIE7lSq3Wk3iu5kRpupwjIPCfIfXcMZXWRawApQS0Dzh96quzVxle8Ul
 H4qWhWxyohh2GqE0Yfm5L8kBQZxgeWONorEd3lCSxnm4B8a/IvWPVl5Woc+zbUGQffPxKAW
 TfgODghrN7UkaUQvOrHCAkj/0o7Sr0hEkVkh9rH7/GTim8K+0nd9tKSz4p8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1798567650; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=eIZFvLK458PpW+EWTQxQJhsrlGWnUJwe5rd+3H29ptg=;
 b=EplVz28rdVNeD5ZIMX1YRnoSyLqrnOSu2SmTMGa4M9mnELuChPY1ZLsZqp5d5zRvC39Uv
 2YBvIV0UYn7dosS8YsNwTigCmpjbYDvr3f0tl1wyekvDQK66HD1b76D0gZpQWn03SWbWLo7
 dDcXmlBFTyLN6mxPfNRkRX3P5/lhDY3Gd/zcmIQPLug2G6kte62qyRll5Y/VI72XXHoPeIV
 cQ7o3ZG8QHpYJ3HvnMdkshYXdKaKF2/5ANDj8dwjjNDNbd5IMn37Cl/MBNX1L/EpERD+lsl
 3IUDRpndzBaNkTf6Zv2ZHtuURu+rVdjvNC94EhSugAIW0B49E1V3JmJCFxeQ==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=fail header.d=linux.dev;
 arc=none;
 dmarc=fail header.from=linux.dev policy.dmarc=none
Authentication-Results: mail.freedesktop.org; dkim=fail header.d=linux.dev;
 arc=none (Message is not ARC signed);
 dmarc=fail (Used From Domain Record) header.from=linux.dev policy.dmarc=none
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id DA6354045E
	for <nouveau@lists.freedesktop.org>; Tue, 29 Dec 2026 18:07:26 +0000 (UTC)
X-Greylist: delayed 302 seconds by postgrey-1.36 at gabe;
 Tue, 29 Dec 2026 18:07:21 UTC
Received: from out-82.mta0.migadu.com (out-82.mta0.migadu.com [91.218.175.82])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 8252510EBC7
	for <nouveau@lists.freedesktop.org>; Tue, 29 Dec 2026 18:07:21 +0000 (UTC)
X-Envelope-To: nouveau@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=4E17x7O6XqKPZKGUcGI5fHOxncDlk5vrqsKTxVyjkLo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798567639; v=1; x=1799172439;
 b=obVlz2Hc/gfScU4kiMqO1FlggVvblTmF4EItMa+EHQvAXn/+NLWZluyuQYDGUh65ZWF9QwG6
 uWOgM0oQtv+fIySNPiGsK62QbO811PGKgwbfmSAYEOva+I0Xq1xjqw804tn/cQfZ2vQbhjtNY0m
 s/mjIhblebd7R/xMP2E/cF+c=
X-Envelope-To: nouveau@lists.freedesktop.org
Received: by mta11.migadu.com with ESMTPS id 7caa1a5e61bea27a;
	Tue, 29 Dec 2026 18:01:14 +0000
X-Mizu-Trace-ID: 7caa1a5e61bea27a
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Zi Yan <ziy@nvidia.com>
Subject: Re: [PATCH for 7.6 13/26] mm: add PG_folio for rmappable folios
 except hugetlb
Date: Tue, 29 Dec 2026 10:01:06 -0800
Message-ID: <20261229180107.906818-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261216-add_pg_folio-v1-13-ee31b3b253a3@nvidia.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: D4LUNWBA5XOFE4R54IYU5FNSM57BINMB
X-Message-ID-Hash: D4LUNWBA5XOFE4R54IYU5FNSM57BINMB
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
 linux-doc@vger.kernel.org
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/D4LUNWBA5XOFE4R54IYU5FNSM57BINMB/>
Archived-At: 
 <https://lore.freedesktop.org/20261229180107.906818-1-usama.arif@linux.dev/>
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

On Wed, 16 Dec 2026 15:03:04 -0500 Zi Yan <ziy@nvidia.com> wrote:

> PG_folio is used to mark every page of a rmappable folio, except hugetlb
> folios. hugetlb folios have their own rmap handling code, so PG_folio is
> not set to keep the code separate from normal rmap code.
> 
> For PG_folio accessors, only PageFolio() and __SetPageFolio() are added,
> since PG_folio is only set at folio allocation/initialization time and
> cleared via ->flags.f directly when the folio is freed to buddy. For folio,
> folio_test_rmappable() is added instead of folio_test_folio() to avoid
> confusion.
> 
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> To: David Hildenbrand <david@kernel.org>
> To: Zi Yan <ziy@nvidia.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: Mike Rapoport <rppt@kernel.org>
> Cc: Suren Baghdasaryan <surenb@google.com>
> Cc: Michal Hocko <mhocko@suse.com>
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: Nico Pache <nico.pache@linux.dev>
> Cc: Ryan Roberts <ryan.roberts@arm.com>
> Cc: Dev Jain <dev.jain@arm.com>
> Cc: Barry Song <baohua@kernel.org>
> Cc: Lance Yang <lance.yang@linux.dev>
> Cc: Usama Arif <usama.arif@linux.dev>
> Cc: Kiryl Shutsemau <kas@kernel.org>
> Cc: linux-mm@kvack.org
> Cc: linux-kernel@vger.kernel.org
> ---
>  include/linux/page-flags.h | 22 +++++++++++++++++++++-
>  mm/huge_memory.c           |  1 +
>  mm/internal.h              | 11 +++++++++--
>  3 files changed, 31 insertions(+), 3 deletions(-)
> 
> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
> index 0da1f1ec2e230..0abc933fdb45b 100644
> --- a/include/linux/page-flags.h
> +++ b/include/linux/page-flags.h
> @@ -101,7 +101,7 @@ enum pageflags {
>  	PG_owner_2,		/* Owner use. If pagecache, fs may use */
>  	PG_arch_1,
>  	PG_reserved,
> -	PG_folio,		/* Do not use: reserved for folio identification */
> +	PG_folio,		/* Page belongs to an rmappable folio */
>  	PG_private_2,		/* If pagecache, has fs aux data */
>  	PG_reclaim,		/* To be reclaimed asap */
>  	PG_swapbacked,		/* Page is backed by RAM/swap */
> @@ -571,6 +571,26 @@ FOLIO_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>  	__FOLIO_CLEAR_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>  	__FOLIO_SET_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>  
> +/*
> + * PG_folio is set on every page of a non-hugetlb rmappable folio at folio
> + * allocation/initialization and cleared when freed to buddy allocator.
> + * hugetlb folios and zero folios (order-0 or huge) do not have it.
> + */
> +static __always_inline bool PageFolio(const struct page *page)
> +{
> +	return test_bit(PG_folio, &PF_ANY(page, 0)->flags.f);
> +}
> +
> +static __always_inline void __SetPageFolio(struct page *page)
> +{
> +	__set_bit(PG_folio, &PF_ANY(page, 1)->flags.f);
> +}
> +
> +static __always_inline bool folio_test_rmappable(const struct folio *folio)
> +{
> +	return test_bit(PG_folio, const_folio_flags(folio, FOLIO_HEAD_PAGE));
> +}
> +
>  /*
>   * Private page markings that may be used by the filesystem that owns the page
>   * for its own purposes.
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 9bb4b7bb37ef8..dfa0ad8f524be 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -3861,6 +3861,7 @@ static void __split_folio_to_order(struct folio *folio, int old_order,
>  		 */
>  		new_flags.f |= data_race(folio->flags.f) &
>  				((1L << PG_referenced) |
> +				 (1L << PG_folio) |
>  				 (1L << PG_swapbacked) |
>  				 (1L << PG_swapcache) |
>  				 (1L << PG_mlocked) |
> diff --git a/mm/internal.h b/mm/internal.h
> index 23c6b6d19b6af..eba5cff203763 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -822,8 +822,15 @@ static inline struct folio *page_rmappable_folio(struct page *page)
>  {
>  	struct folio *folio = (struct folio *)page;
>  
> -	if (folio && folio_test_large(folio))
> -		folio_set_large_rmappable(folio);
> +	if (folio) {
> +		int i;
> +
> +		for (i = 0; i < folio_nr_pages(folio); i++)
> +			__SetPageFolio(folio_page(folio, i));

Hello Zi!

Do we need this on tail pages already? As far as I can see, the functional
checks all use folio_test_rmappable(), which only looks at the head page.
Only the DEBUG_VM checks in patch 24 and dax_folio_init() itself test tail
pages. Could marking just the head avoid the +47% on unzeroed order-9
alloc+put, and the second set of vmemmap templates in patch 16?
The DEBUG_VM checks would then have to test only the head instead of the
first and last mapped page, and fsdax could mark all pages at memmap init,
as you already plan.

Thanks,
Usama

> +
> +		if (folio_test_large(folio))
> +			folio_set_large_rmappable(folio);
> +	}
>  	return folio;
>  }
>  
> 
> -- 
> 2.53.0
> 
> 
