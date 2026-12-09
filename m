Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811871;
	b=yVPuRPHWv/8d6Z6lsbU4PwyRAHQ/d/XzQyezo98f3In/oFufxLejF3Pvaq+YjMP7vfpB
	 jKOxWrXZF6z3Ep27S5MikCyPD0ljeVKMwnQoTKBVsd7OjE1URggjV5FLnNXpUvf6glql2
	 jFsbO7k0xmuCM9cRt/l5M5vAzaL1AT44kXDQTaWwdM0lZ1mTkuW9hJiQCwfkmtRbX912Z
	 oZtelnBL9YiUh7ZOrMZZeUPZG4s7VBPZZQP61jiuChTsV9v3RoJ/vpXRekiHAwMorMgJJ
	 iOtupuexpZpoAkkjQHr9mJmnoFAycpeJ7YQrAvweWkI+R6c3AixrwKg+DExx+hCMiFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=xG+mv+oxvyAw30b1ofamsCX3gJusSQBYqkAI98UH0Ho=;
	b=afmaAIOAviMPUAtBW3Bs4QwzBelhsQ1oArgbsIV8OhigTphR3W0wJBCi1wwJdrnXaWAk
	 tfLD64KcmC0QHfosAyyQ3a2rG31ZRsYarqMX0xjKZRLmUOhY64yh7wDwI3l7S1t8cxsiB
	 WrgEp2VmizKjTBRmntjuHikIWVx7FDuRvsTXVJfg2ySD03gdRrT0kyDHNIf3snbaKxfsz
	 kfR6eeJZNUzveUrtdrrcbBE7BiccxIHd4sDm69zjCJvjcWkeZ0jvpKclUWM37HnaFhmGw
	 B4i+uXMOlz2mXVpBAZZf1dzBGs8WmuvKnC8qDV61OiTglz4Z/Csr1VcoKjYU1txx8SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cy0tv9Vl;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42FB606A6A9
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 10:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42FB606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cy0tv9Vl
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so532485f8f.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 02:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811869; x=1797416669; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xG+mv+oxvyAw30b1ofamsCX3gJusSQBYqkAI98UH0Ho=;
        b=Cy0tv9VlkCBt5pIqw3wjmV22Ik9zSp2WZYXVImb9jvKIthrXjLOuZsx+N39yDTP9kF
         ZgAAtEJy7qQ9uY3Q/VDpUvF7wOF81BDaPLpudNZ1yCCsaCeo/PgiwnBxsthvI4ESDUHl
         a4wOlosgTXKnrSaWbYKRnvKCjxz6J6WkXdCRUfUG7kcLcJxC4D47GZS+FpEFlWlmY3fQ
         J/yhxQGqDOtL8PLM/mjyapxbSo6LLa1iP61p23HBMPtWIVVo8+tY4dTNaXBpCZ2SvVvN
         YNQexVQEgKeNz+LqPdBq+d5JxWCboyr+PljajY6qQYFOz55TOrTMb1UTChQyQEmHXoY6
         acDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811869; x=1797416669;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xG+mv+oxvyAw30b1ofamsCX3gJusSQBYqkAI98UH0Ho=;
        b=MavpOPqvuhsDM/n8F1NpmvY8cwunvcZrvyh3yPJQpNYNcgiFvyovg70+P4rbl91xZK
         +NKP4yeQq8ti+OZnnZSMkjTFku8XCoZ8jI2mvcqGqmM33zoUyky6xCVdPQ1e0IQuwMUs
         gfHdajbQAVdsFxvlyRsRUyYU2MoLi1iIhP9RiBmrn5/teFKyTjMA7A5dkWL3/0x5IIpG
         qrh+UVAb8Xh7C3OML/LiD7Pf8ubQ01vNSXDTaDEZFxqDbY7bWCIFCWcDvoBre5DWbjGp
         ktDca8CsPwR9qXFTWFhvkrX4m79+rV4bti1kn/uPtxnAfp2oCL47LUiaCLi2gNuV+6Rm
         wM3Q==
X-Forwarded-Encrypted: i=1; AL+hErEiUw+5K27ntw7EyxlhcaFWoS9PrQeWabJ/RrzcQ9sH7tCseWbbTp2ogsoMh/Opy+3AICgTpWr6AdKN@vger.kernel.org
X-Gm-Message-State: AB4q+uGpNd5THrVtqoyVLxBYNI3HGPDNwRCsnzUsWMp7Al54E/MKR10i
	fMBkwpHsySEWcdbIY32uCd607oBaMwhG0BMe/tZEfJNU5c4CC/YAOcNF
X-Gm-Gg: AZFdTZen/iuxR9Dw54a7rTOnzZdmkaDFmyrv7eeEjMIq3teKVcirpGTRU3UilVWuE8L
	RtDDDtEeyw9zjZyHx7sdQ53IRrM0sLWV1KTSVoE+5R8vzyxvho8QI+yH+ETwCNipaJ3pKT/9Fk1
	dKXab1nbtD7htKZ3NVt0fhw/rSXAieWUK0wc+jq/dr9SVpfxYyb4M0gpTgT4fPu72A7PgOHapIA
	VOhnp3EnDKf/AmNSkZJ5fNKblGYJHwwKWB+jc9CwF3FkELsRBfi2aVKnfKLRJ34z5/z0uSR1PsK
	2uwMqcyKVM02u7wx33BSGIkOEpDFhx/kZQ1vaOjJj8oruRTageU04Rg6esfdqn71wIzGm8VqSBO
	Nc6le+grKBRhbImrjTKsAO6T8yLK3UV1LOKtKttYFslzCQC87rpmtObUX5CfqQfErW7x33rGzrd
	W8dk/ZFvHW9eZJBFJJMpq79SG2axCVZSfzHS+BE3I6pq+Zri0SJbxIVGD0F1fhccgO6eZcJVAEF
	4O6eU9zL9uFpQ1R/VPXSffLGtDxtsJX39Lpj7jjC0mNJ13FHvVXEIC0eeeVFmBAtjPsI2ZrX1cU
	xs7MjWWWhDNl8znvovfpybDcsLyuNhqAryPyfLF2DmTnAQeXiCKe10Bs7ie57j9IAF1JNGcaf31
	Zdch787+y6kfPnYc7Jy1EW2P1GXpKd6QGmLY=
X-Received: by 2002:adf:e8c8:0:b0:4b4:2ce4:6dc4 with SMTP id ffacd0b85a97d-4e04b2b637fmr3064164f8f.48.1796811869162;
        Wed, 09 Dec 2026 02:24:29 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:28 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:22 +0100
Subject: [PATCH v4 7/8] of: property: fw_devlink: Follow clock nexus maps
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-fw-devlink-nexus-ready-v4-7-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
To: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: "Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, 
 Frank Li <Frank.li@oss.nxp.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Geert Uytterhoeven <geert@linux-m68k.org>, 
 Leonardo Costa <leonardo.costa@toradex.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Clock consumers use of_parse_phandle_with_args_map() to resolve
specifiers through clock-map properties. fw_devlink instead parses the
clocks property as a direct phandle reference, so it records the nexus
node as the supplier rather than the mapped clock provider.

A nexus is a translation node, not the clock provider, and need not be
populated as a device. The resulting fwnode link can therefore remain
unresolved and indefinitely defer the consumer while
device_links_check_suppliers() waits for the nexus.

Use the map-aware parser for clocks so fw_devlink resolves the same
provider as the clock consumer API. Direct clock references continue to
work because the map-aware parser returns the original provider when no
clock-map property is present.

Fixes: aacc54c67869 ("clk: Add support for clock nexus dt bindings")
Link: https://lore.kernel.org/all/20260807-schneider-v7-2-rc1-eip201-upstream-v5-0-8785f9531cf0@bootlin.com/
Cc: stable@vger.kernel.org
Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
v4: Use DEFINE_SIMPLE_MAP_PROP() (Saravana)
---
 drivers/of/property.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 7b1bbc04ec1c..ce7c914a8344 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1422,7 +1422,7 @@ struct supplier_bindings {
 	u8 fwlink_flags;
 };
 
-DEFINE_SIMPLE_PROP(clocks, "clocks", "#clock-cells")
+DEFINE_SIMPLE_MAP_PROP(clocks, "clocks", "clock")
 DEFINE_SIMPLE_PROP(interconnects, "interconnects", "#interconnect-cells")
 DEFINE_SIMPLE_PROP(iommus, "iommus", "#iommu-cells")
 DEFINE_SIMPLE_PROP(mboxes, "mboxes", "#mbox-cells")

-- 
2.43.0

