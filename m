Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA59606A31D
	for <nouveau@archiver.kernel.org>; Mon,  7 Dec 2026 03:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iefZuG75
Received: from kara.freedesktop.org (unknown [131.252.210.166])
	by gabe.freedesktop.org (Postfix) with ESMTPS id 96E0610E697;
	Mon,  7 Dec 2026 03:29:16 +0000 (UTC)
Received: from kara.freedesktop.org (localhost [127.0.0.1])
	by kara.freedesktop.org (Postfix) with ESMTP id 1F522405E7;
	Mon, 07 Dec 2026 03:28:53 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=lists.freedesktop.org;
 s=20240201; t=1796614132;
 b=emvuSAxNgUs5OG0YY8FAYch0uD46fjwapfBs7drNfJ2pYBQ8v52dkLrZpQdXO2qz5NQ5w
 jFjT2FlFIWm7OBKZOD/cgNLsqcHBKbRLoScdELxjUf0NzDMapvaKgCW0NR/nWu3h1B1Scxr
 MdvZErVno6y0jB8wFBsgrkwQM6TKFvUliis/bmtYuKgCWkQimirMANHyeEs8w1+HLUZCxTa
 6qN95wSU7cGzQlDZoHOp18QmL1tBJQP9gHMEbR2IQ7gssJ2W6cvERRH+cu+2Ojyx69v3vQh
 /cUhMOHTPNpz0SzQAVlb+Lz5EZoqEv9HRCwvhc4QerwxYrlNBS6mFkWylNjQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=lists.freedesktop.org; s=20240201; t=1796614132; h=from : sender :
 reply-to : subject : date : message-id : to : cc : mime-version :
 content-type : content-transfer-encoding : content-id :
 content-description : resent-date : resent-from : resent-sender :
 resent-to : resent-cc : resent-message-id : in-reply-to : references :
 list-id : list-help : list-unsubscribe : list-subscribe : list-post :
 list-owner : list-archive;
 bh=cCyU5QDtVBjvU9wY948Wz8vn6JRN7SIbR16ib2TK/EM=;
 b=ApBW1LcwnnPIK6WxITDMf9fiMn6rAf2PomL+VIZjW+cB4tbs+lL+x2k62cZ+8VfglT1Hz
 XCJNosf7GjgNqwM24z6MLXy96cPr1TrGopTLQs3GeFowHxwYi8H07VY+76capX3nMkGkI/k
 O70rWawiUV7brXgAVsdFmvtDpKo3Js5DnJb4nRXe+64+IvqT6ySy/FRMVg2OHlW8Gd9MJO2
 HPmJWqD0XOvJgJv/FDHIG+0j2TCZd1rNySB9o5nPY7L2kVkRUlzvEgUPPLfDl6dT3CL0+mk
 OsixLYoWS/i7Sc0UU7MAKrBQRCWqbUY4EVvU7G7l6KawokoeO+fJwrpfwTEQ==
ARC-Authentication-Results: i=2; mail.freedesktop.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: mail.freedesktop.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	by kara.freedesktop.org (Postfix) with ESMTPS id D7D574047E
	for <nouveau@lists.freedesktop.org>; Mon, 07 Dec 2026 03:28:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by gabe.freedesktop.org (Postfix) with ESMTPS id B566810E2DF;
	Mon,  7 Dec 2026 03:28:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2FF2161B4A;
	Mon,  7 Dec 2026 03:28:45 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796614124;
	b=ZbeDN3pFVjjo1Vlo9JfhhI0in11qLTAK7grEDZ84fYNGorLr7zvv+rTDaqr0qtftzYhw
	 sKFbzWwyNxm1D1Vd/pA1GYTeBYQxQ9IC0m1fy4w7n2npuOwasPzZwaZTl8A4nGRGaUdJi
	 ayt9ctjwjlIp/zNNPO9PM1nH7m56ZrrL+ygsN3l19Py5YM2pk4tRhyLl+ICswVdw+n6tq
	 rGKdINq3jRpxPsRwwnqBDB1Qm3ACY9NRKIlOn0RRPKW7M2K2VwrBu9k/kAFJLtXgh7UTa
	 dcy3o51T/0UoTudgYnG374ltQA90SawQ5Ypp9QtPOHhN5CqpLKnIRbd3qemVQ18A0Xw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796614124;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cCyU5QDtVBjvU9wY948Wz8vn6JRN7SIbR16ib2TK/EM=;
	b=ASnU2ZCGKrcWD7Z/qNhw/3R30bAgZunA8Uc9q7Iau0MH4DYth7rciW7cKiVcqsbcs7m7
	 95XhyaR4WwCeo0LRB30p7lilnbMkgbbdVzxF2O9D/NtGcdxf8vGhLcIhsS0sMcqjMjJhE
	 cx66sqFmv/MegL+PS0Fq4otZgBUgRDaPu61hvLnqBhMh3a/qVAdeEsKkoI6ssXxc6bofH
	 WZKggplkJt65k4iGUhJo7SNLDfVphgw9pVxv3n4pbHhksx9Yvyg0cQQTfK2j3NUBr6o6Z
	 /tsoZlXrevmx5BQNOXVm4eXjLAEP068IdByng30UzrIwuA3My/PxVDl8MGJl3ZhV+Xw==
ARC-Authentication-Results: i=1; smtp.kernel.org;
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest
 SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BE1821F00A11;
	Mon,  7 Dec 2026 03:28:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614124;
	bh=cCyU5QDtVBjvU9wY948Wz8vn6JRN7SIbR16ib2TK/EM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iefZuG75ivFAw2LUoezJks2MfIRcBHIqPqFFxRgIz72BZTFx7hajB9JkBaiy9C5jI
	 ewF/o8F0uDeX4s5cIGflPyHnT3s8lvcUqy9KUc2x/7xl8ApSXKhwFxNxyFCNRcATaK
	 QGJWc8KN32tSOD3lW8qIf4NzPUuUfRWMoPZ1Ur620onE7HbtHRbZ4PDCl9DFUze0xf
	 jhaMGlaF2z5mpyAkxpm1LLwnRSqIjhrV4tbj5zpKyNK/cUDLRiPcdIo4fKsmT040Cl
	 bRpSERC1LYgvJ7eIhCBIb0RTqAdc3FTJwK6GW8zY6/p2VkO2EymH/3zg2ksoGMLCEk
	 6S/dixuCZcwJQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 70B5F50AC5;
	Mon,  7 Dec 2026 03:28:42 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Mon, 07 Dec 2026 13:28:36 +1000
Subject: [PATCH 6/8] nouveau/gsp: disp: add non-vram memory target support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-nouveau-cleanups-v1-6-8f214108993f@redhat.com>
References: <20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com>
In-Reply-To: <20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2549; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=PWu6uwP37RTsg92gZKVHvTDoQGZTSRptQKwiPnxDMRA=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrFifm+1um4qmm8SXo5uXs/sS/oTtC+uKpE+1nI
 5X9ZwHTumCJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCaxYn5gAKCRAMdPNZecSG
 vjrlD/0VUji+hp6Wg35ePtBaxxYK+LSm8WLfEf3mQcH1s+dOrL3q7FFiqKiKLRs7P4jVD3OaEId
 l/rjnb4F4YGyJuXr0gKUAQj1tlGEPH6moTazJ2Xm6SlpPctfGClUr80TcU1UeGD+nWEAIpkREEW
 g/GRyy2We6Jr8o2CY+8u2r57+O7LBtv03rkpBh0QBRziUW4XcvLC6kXFcqTXdHVQwBm9RTNMMb+
 wGji0vV1nUnH2uKISy9klxVVcA+r8DDBPNjLy/8WeYG5Pz67AO+hYIe4zCutPLuowuV4Y31U2Z5
 5mbR4Yvn5FX+b9XI/AJlwVOFdRJXzOTiT4ricui1ndTXg/r4wuIfWA0JPFBL6Ptx1t9DgdE3UOK
 wl6Hoq/uUeUlwMUjK6E7gnn6juXhM2zKQQZhS78VeBAh4BPXZP+ajjSp9CyOE1W36+OStpFMJc8
 L2hbB4A/hYAmyBoGKtZPtw0CSTQ5T7VB3veXi/5LL+bdKGthgg/t8/Qmxb3CtWcSDfThJDyxWmg
 A5n7PK289F/811FKkhki68mhb7JmeGiw1UO/fjtfj/2LZTjiHS0pnCExbLEAX+fCSxLLjtTMZmG
 FpJGam0Z8mPpRYvvjHGfhz5Wr8VyO3q5/Ia+9GhJKZ+Z0i98wTZM7wkt55J3FFX8BNpQeIC78Dw
 +2ZnWfhvrDbxabQ==
X-Developer-Key: i=airlied@redhat.com; a=openpgp;
 fpr=10A6D91DA1B05BD29F6DEBAC0C74F35979C486BE
X-Endpoint-Received: by B4 Relay for airlied@redhat.com/default with
 auth_id=1321
X-Original-From: Dave Airlie <airlied@redhat.com>
Content-Transfer-Encoding: 7bit
Message-ID-Hash: EJXVUIZUY3A2BF3CT4JWAO5ARYPLUD32
X-Message-ID-Hash: EJXVUIZUY3A2BF3CT4JWAO5ARYPLUD32
X-MailFrom: devnull+airlied.redhat.com@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; emergency; member-moderation; nonmember-moderation;
 administrivia; implicit-dest; max-recipients; max-size; news-moderation;
 no-subject; digests; suspicious-header
CC: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 Dave Airlie <airlied@redhat.com>
X-Mailman-Version: 3.3.10
Precedence: list
Reply-To: airlied@redhat.com
List-Id: Nouveau development list <nouveau.lists.freedesktop.org>
Archived-At: 
 <https://lists.freedesktop.org/hyperkitty/list/nouveau@lists.freedesktop.org/message/EJXVUIZUY3A2BF3CT4JWAO5ARYPLUD32/>
Archived-At: 
 <https://lore.freedesktop.org/20261207-nouveau-cleanups-v1-6-8f214108993f@redhat.com/>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dave Airlie <airlied@redhat.com>

This just allows for other types of memory to be used,
it should have no effect on current supported systems.

Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c | 18 +++++++++++++-----
 .../drm/nouveau/nvkm/subdev/gsp/rm/r535/nvrm/disp.h    |  2 ++
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
index f5f22173fc2c..1bffe0fb346b 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
@@ -1482,9 +1482,6 @@ r535_disp_oneinit(struct nvkm_disp *disp)
 	if (ret)
 		return ret;
 
-	if (WARN_ON(nvkm_memory_target(disp->inst->memory) != NVKM_MEM_TARGET_VRAM))
-		return -EINVAL;
-
 	ctrl = nvkm_gsp_rm_ctrl_get(&gsp->internal.device.subdevice,
 				    NV2080_CTRL_CMD_INTERNAL_DISPLAY_WRITE_INST_MEM,
 				    sizeof(*ctrl));
@@ -1493,8 +1490,19 @@ r535_disp_oneinit(struct nvkm_disp *disp)
 
 	ctrl->instMemPhysAddr = nvkm_memory_addr(disp->inst->memory);
 	ctrl->instMemSize = nvkm_memory_size(disp->inst->memory);
-	ctrl->instMemAddrSpace = ADDR_FBMEM;
-	ctrl->instMemCpuCacheAttr = NV_MEMORY_WRITECOMBINED;
+
+	enum nvkm_memory_target target = nvkm_memory_target(disp->inst->memory);
+
+	if (target == NVKM_MEM_TARGET_HOST) {
+		ctrl->instMemAddrSpace = ADDR_SYSMEM;
+		ctrl->instMemCpuCacheAttr = NV_MEMORY_CACHED;
+	} else if (target == NVKM_MEM_TARGET_NCOH) {
+		ctrl->instMemAddrSpace = ADDR_SYSMEM;
+		ctrl->instMemCpuCacheAttr = NV_MEMORY_UNCACHED;
+	} else {
+		ctrl->instMemAddrSpace = ADDR_FBMEM;
+		ctrl->instMemCpuCacheAttr = NV_MEMORY_WRITECOMBINED;
+	}
 
 	ret = nvkm_gsp_rm_ctrl_wr(&gsp->internal.device.subdevice, ctrl);
 	if (ret)
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/nvrm/disp.h b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/nvrm/disp.h
index 7b7539639540..5fb4a5b628a6 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/nvrm/disp.h
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/nvrm/disp.h
@@ -16,6 +16,8 @@ typedef struct NV2080_CTRL_INTERNAL_DISPLAY_WRITE_INST_MEM_PARAMS {
     NvU32 instMemCpuCacheAttr;
 } NV2080_CTRL_INTERNAL_DISPLAY_WRITE_INST_MEM_PARAMS;
 
+#define NV_MEMORY_CACHED             0
+#define NV_MEMORY_UNCACHED           1
 #define NV_MEMORY_WRITECOMBINED      2
 
 #define NV04_DISPLAY_COMMON                      (0x00000073)

-- 
2.56.1


