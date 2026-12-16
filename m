Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35952606A69C
	for <nouveau@archiver.kernel.org>; Wed, 16 Dec 2026 20:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZO25XG2K
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 20B7D112C22;
	Wed, 16 Dec 2026 20:28:41 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 22A3F40658;
	Wed, 16 Dec 2026 20:28:36 +0000 (UTC)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1797452915;
 b=EWrIXFQEYitNA9pOzJ/cxjWo78dk5StuK24sRtEFsRSJMC99SChOE5I+GOuT1evnClwE5
 hNwv/Hpi1FtRJT0Yutk36HaiRuDQ+zzXOO485XjVzH1pglPcypFbDpcIBaKFBmAssuljgTh
 PQkMuR1s+QU1Np/SCoPNmuNaPhBG+Jc4gbh+9pnHvJDGORnOBPn7GECyoP6OYsBJRv4hVzB
 wyLyMZiaOJ7cqwcWW94uKvqY+d/iPkAQlUVS3SEojcmpgUkmDkgfSfRNtsoG6qjJaV1NhST
 kAMF24k4DFm5y+0cvAqIZASWBCXbzqHLCF0qK4CFqbrDvOCWHDxtmBCElOpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1797452915; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=E9lccm0xVkpwp+WdOVKvw4kPpwI2yqbCl5WKb570/yc=;
 b=RwwWNTMfccoPBSsWcDfWVKpyRPVTgXqMtLrPF8WrBbiLcCWOgTSAThEg2E/ngjFZRk280
 h13rsPPvjgzhOJQjJPKaS1hJxq53Pa+Ci4cQyZD7B9X7KdiGhKex7Djb6qc3VYsh9ujudKp
 OpMd5qBtkV6/X9Mj4BXczxMQXfkEk3P/+Ouo7tXjuUK47L6Q/eoZQAJGvB3c2YcKMGf4KIL
 hVKTSOlP4ZNMxy5cC69imGP/yf0jY2oi9u+uPnTQ9BRvdr4Yix1+zSgR2+p7W3PgfrBr92T
 WKSLzy76iFUudlNARdoTJx9W7cT4ScNZFoEcDWO4aL0BqZiQHA3qJ2ei28Eg==
ARC-Authentication-Results: i=1; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=none;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=none (Message is not ARC signed);
 dmarc=pass (Used From Domain Record) header.from=kernel.org
 policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id EA7FC4038F
	for <nouveau@lists.freedesktop.org>; Wed, 16 Dec 2026 20:28:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by gabe.freedesktop.org (Postfix) with ESMTPS id D605510E9FF;
	Wed, 16 Dec 2026 20:28:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 40D5040D3C;
	Wed, 16 Dec 2026 20:28:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C4E1F00936;
	Wed, 16 Dec 2026 20:28:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452907;
	bh=E9lccm0xVkpwp+WdOVKvw4kPpwI2yqbCl5WKb570/yc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZO25XG2KktdBcFjA8JrhSSjqExxVKVyomnBPZlVZExLSrsLSf2VaESJt3bsGLZOPL
	 wy1xTXluwGQbwg3EodQhyudLuRbiMk6V5G8yJe4uWd8kSNR9U4sIDBOdWImiQDNNef
	 gbBfR0r1Y/E9gD3nk1iSYF+hQewIHTrjQJYyDY+0863ZqgHX0ySlZ7pL2yo6Fyzc3j
	 LLMocJjrIbyyPSMsUQmJ0baHOAUaF9QugTbQqio/RFsvtfdqB9j40/AHc722QYu7Cr
	 GZN5F0u7enRqZxhmSWIix8I5pONyJb+ilxpUTh9z9lCMFbq8ejIGv6z4uDbO0TL7hz
	 WKNyLBT6JuCBw==
Message-ID: <bea03c74-a133-4993-8d2e-8a4aabb96568@kernel.org>
Date: Wed, 16 Dec 2026 21:27:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
To: Zi Yan <ziy@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Message-ID-Hash: RDK43SQVLNN7NMGVJX2U4EJ4V3FIFVZS
X-Message-ID-Hash: RDK43SQVLNN7NMGVJX2U4EJ4V3FIFVZS
X-MailFrom: david@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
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
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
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
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/RDK43SQVLNN7NMGVJX2U4EJ4V3FIFVZS/>
Archived-At: 
 <https://lore.freedesktop.org/bea03c74-a133-4993-8d2e-8a4aabb96568@kernel.org/>
List-Archive: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/>
List-Archive: <https://lore.freedesktop.org/nouveau>
List-Help: <mailto:nouveau-request@lists.freedesktop.org?subject=help>
List-Owner: <mailto:nouveau-owner@lists.freedesktop.org>
List-Post: <mailto:nouveau@lists.freedesktop.org>
List-Subscribe: <mailto:nouveau-join@lists.freedesktop.org>
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 21:02, Zi Yan wrote:
> This series uses the PG_folio page flag (reserved by commit b26c65bedbff4
> "mm/page-flags: remove PG_private") to identify pages belonging to
> non-hugetlb rmappable folios, and stops calling into rmap for user-mapped
> non-folio pages (e.g., driver buffers mapped via vm_insert*(),
> remap_vmalloc_range*(), or driver ->fault(), and vDSO).
> 
> It is on top of mm-next-2026-12-16.
> 
> It is almost the end of the year, but I would like to push this out, so
> that people are aware of the fundamental changes in MM.
> 
> Happy New Year! :)
> 
> Background and design
> =====================
> 
> User-mapped driver/kernel pages have no anon_vma or page-cache mapping for
> reverse-mapping walks; calling into rmap only maintains mapcount,
> NR_FILE_MAPPED, and per-folio mlock state while preventing enforcing
> rmappable-folio invariants in rmap (see the TODO in
> __folio_rmap_sanity_checks() in the base tree).
> 
> For ordinary buddy-allocated folios, PG_folio is set at allocation time in
> page_rmappable_folio() on every page of a non-hugetlb rmappable folio
> before the folio is unfrozen, and cleared in __free_pages_prepare() before
> returning the pages to the buddy allocator. Restored memfd-LUO folios and
> ZONE_DEVICE folios (device-private/coherent, fsdax, devdax) set PG_folio
> in their respective initialization paths. Hugetlb folios keep their own
> rmap paths and do not set PG_folio.
> 
> Setting PG_folio per page aligns with the per-page memdesc direction,
> where each page will carry its own type.
> 
> Overview
> ========
> 
> 1. Preparation (patches 1-12):
>    - Mark folios rmappable before unfreezing them in the folio allocators.
>    - Allocate or initialize folios directly in:
>        a) NOMMU ramfs (via alloc_folio_pages_exact()),
>        b) SquashFS bio reads,
>        c) KHO/memfd-LUO restored folios (standalone fix),
>        d) nouveau and test_hmm migration destinations,
>        e) Btrfs extent buffers, and
>        f) device-private order-0 callers (folding zone_device_page_init()
>           into zone_device_folio_init()).
>    - Allocate the huge zero folio and movable_ops migration destinations
>      without marking them rmappable.

We probably want to get most of the above out of the way, such that we are left
with mostly core-mm changes I can then merge through my tree easily without
causing too many conflicts.

But let's discuss more details in the new year :)

[...]

-- 
Cheers,

David
