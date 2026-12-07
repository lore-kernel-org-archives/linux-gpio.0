Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658159;
	b=1ajrjEaJ2jI3Ip5tyuY0utdU0fAYcNrBjTMFGTsJVpbHcGoNzbOk5T8nXDpHX8RQBNXk
	 eHXY/j+we4F+geHupvVCLIsApfd2GPeL904QvUmemKNK1V2LRsCZiqfJpHk4ahrPD4ZQP
	 qi96UfpsKtfa6kbdU//G/jhpXLCEJJLqWGDDeaf6mGHQXFQBsBn3kjN8RNmvGkaMeZxOS
	 cPLBGe/DOBgf8p44cNuubHsqVxybLlmwpV5R9p528Qi5uTI32C7O+HmWAPW3Bj2Pixz3B
	 eE02av6hvZ1mFoa2djqRHRYsZ9s05RVilrE6SDwYDUfrCldG+4kx1j9gRnQInuUrwNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=pQHAPgvqi94dbOyG6GAA6C/XjKORnXbJrtb4SK2+XfM=;
	b=qO605gXpI5StsyiIzamGgqTH6im/01fYjlscDgNYCCC0FgqFOWhvVTg5uB05v9tobgeX
	 Ptu6lZJbZK/WI/YqDnaJ+MeNfbgBAqVXKv4HC2DoyZgzeFobojeqTu7XRs0k71VgH3Phz
	 HFVH7RASQvJFjHm+eEpo9+N2PJGh71jfunyAXwSW+q9gonQKXeWr270ZXYReT0aIqCs//
	 hO+D6UCCe6bdnE2tsaxYPCFM5VOrPh9cZzrJrPSjAo/3+vLJ+OZLczWLyWN5ZXUV7QYvh
	 4JySowCI8R0eR90Bdl3SykRbvcw5RBozBzrg2hppIx47xo+118leRVqw9hxYSs7tB3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYJqbX7E;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864BD606A322
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 15:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 864BD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYJqbX7E
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce150734d53so487878a12.0
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 07:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658158; x=1797262958; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQHAPgvqi94dbOyG6GAA6C/XjKORnXbJrtb4SK2+XfM=;
        b=FYJqbX7EFKrprdDwy9kqPmNKuH6M60n1wP0kW8mHcFwuM4lTtLSrEUDeNERNKVtx89
         Joo63O8s16E/WMjV21b/QMFatYQm42+agD2mH6gsysVpEeJk6BBCKB2SgVbKmqCfBSlg
         WsM1/CyMKdg788IwUq/PUfarC/RrPcw/z/9NYq1P4NDFIKdthbs4r2VnnEWpwE8M8kUH
         dUrtbSYW29jiBJQab9RTgYrhMGos6olfbFiBSSyjtHLMhZoTTPHFW02dK3DTEl9VkNj8
         hnQoBGC7UH9v9xdzhATR3T3WUR9DeUwaGFzJ25+zn/8qdnJJi8wko2fzsp30QFAUmv6p
         N+Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658158; x=1797262958;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pQHAPgvqi94dbOyG6GAA6C/XjKORnXbJrtb4SK2+XfM=;
        b=NcE9JSRhrOryoYLdazmmPFVpwmNeky+0i7N8XtFNTqF+R4JOaoSFWl44v1BAlWj6pr
         S+C8iRBRQA0HgspqX55qtkxh8R7wGOCpa/j67szgeKb8+zQhYHJT0Y0Cj2pqiivnMVhB
         0KHa5Ena2wW21Ldes+4TaH88l5lEJWFi+PSzsllSAK1Qmw966B4g3NT5307FLOdMde8s
         7MWeoTz/0dW2WaZaRKExKHbjvrGmGQ+N956PMFRIXTSFFHpQf1Po+yVxDnPRYK7tiJXR
         Wr+oqp82J1DDeKBykhFiz0/I3u8swWs/Kkdfhv0yG6+ZxXofd8QlpkmUc3tqWTOSOJ0j
         GaKw==
X-Forwarded-Encrypted: i=1; AL+hErFZM6HSSuHOqXVNAgCRoGPFR6cWxH2MEeIAOOVCCJUyiQIM5bID7MUp86waphVgt3+iFlHP2NJacaHR@vger.kernel.org
X-Gm-Message-State: AB4q+uHT9j+vnbt8+gY6/5v0Fofsy92LdS4FqTX9i2fVH9aQfGAs6atu
	cf+QxJlnn7znvZIEvEarF0iXXoEbGIz2TpAWLw1dXQHHUFpq1XLT0Bdi
X-Gm-Gg: AZFdTZcYgllFwtBdKtdr36WaI4YmbngGjdw0wIAGvKTgA+vgExOItzc/Y1F5MNgzfXi
	4GpcGoD/IqW5xdrQvVFM5YowjiIUvPdcR9gBW3wHZWL/HZgqYCH89IyjHs7gMvgUlWFVVtYyMWE
	ytlD/ne9CZQB4sJVjSEO6dzdLRAX5/O5Fx24rZUZ9dlTcFDHgalvRIwZhjIcc1M35xzygtP9mUs
	CBiE9UNkKhFfz159zdCooin814QUajM3FvJumVNRnJOsHwFm7mmm9deKj1rF+oY3C5/3cSDhSaR
	xcAlnGmfDdM3DKdoGFV7AXnn88VWA75akc5yRA0dgyhNWQlNG1TOrgVaTmZyFzEkLIH8/icW2ko
	PJXmO9LXFaHGv4jRs5FL+vgEzLPz9MGnxwouCczFaZH8EsTDuJ+ZFhISaPA52G/S/MYZAS6CNOD
	ezeVxY+/KPLOMWEnar/Hq0qE+0Tf7VyYvbtIJdZMQfBdFeyU06EgF9/BshuZ/wU0A8QyB9JCB4T
	3blWOzWrxOIC8ZtDsTYu+rMPB/ikL2qdMvXkrAiaiWO1oFFPobpfySjb82UwQKtt3PTJSTsFMi2
	WY3mSM/aWjeRZzfdG7XyCu0zStZOrA9DyX1yOwFX
X-Received: by 2002:a17:90b:1d45:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b5e0652b31mr9811474a91.26.1796658157591;
        Mon, 07 Dec 2026 07:42:37 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9c004sm23058918a91.17.2026.12.07.07.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:42:37 -0800 (PST)
Subject: [PATCH] pinctrl: renesas: checker: Fix OF node reference leak
From: Alex Guo <alexguo1023@gmail.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
 Linus Walleij <linusw@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:42:32 +0000
Message-ID: <179665815240.1185095.1617059190294491019@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

sh_pfc_check_driver() uses of_find_matching_node() only to test
whether the system has a Renesas PFC node. of_find_matching_node()
returns the node with its reference count incremented, but the result
is discarded without of_node_put().

The checker is built when DEBUG is defined, e.g. with
CONFIG_DEBUG_PINCTRL=y, and runs once at postcore init, so on every
Renesas DT platform with that option one reference on the PFC node
is leaked at boot.

Drop the reference after the test, as done in commit f2642d97f210
("ARM: versatile: fix OF node leak in CPUs prepare").

Fixes: 6dd169fc201d ("pinctrl: renesas: checker: Restrict checks to Renesas platforms")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
Similar fixes:
  f2642d97f210 ARM: versatile: fix OF node leak in CPUs prepare
    - of_find_matching_node() reference not dropped; fixed with a plain
      of_node_put().
  27b98d331f1d ARM: vexpress: fix device_node refcount leak in vexpress_smp_dt_prepare_cpus()
    - same API, node only used briefly at init and never put.
  7c6daeaf0a72 pinctrl: nomadik: fix possible object reference leak
    - same subsystem, reference from an OF lookup not released.
  core.c does not use the cleanup helpers, so an explicit of_node_put()
  is used rather than __free(device_node).

 drivers/pinctrl/renesas/core.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/renesas/core.c b/drivers/pinctrl/renesas/core.c
index bc735422971e..44f8b435d4c8 100644
--- a/drivers/pinctrl/renesas/core.c
+++ b/drivers/pinctrl/renesas/core.c
@@ -1261,11 +1261,15 @@ static void __init sh_pfc_check_info(const struct sh_pfc_soc_info *info)
 
 static void __init sh_pfc_check_driver(const struct platform_driver *pdrv)
 {
+	struct device_node *np;
 	unsigned int i;
 
-	if (!IS_ENABLED(CONFIG_SUPERH) &&
-	    !of_find_matching_node(NULL, pdrv->driver.of_match_table))
-		return;
+	if (!IS_ENABLED(CONFIG_SUPERH)) {
+		np = of_find_matching_node(NULL, pdrv->driver.of_match_table);
+		if (!np)
+			return;
+		of_node_put(np);
+	}
 
 	sh_pfc_regs = kzalloc_objs(*sh_pfc_regs, SH_PFC_MAX_REGS);
 	if (!sh_pfc_regs)
-- 
2.43.0

