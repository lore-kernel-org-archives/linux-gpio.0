Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811865;
	b=bchhGfjuWpRr/uoqPJJ271wwZSZelwF/5QG7tJ27gErwOfDW7g9Wel7rO/NwcTadlKpS
	 ZHc9+M1G1S4jB+vnjHe9hRqTbz5Qzz5UBDGZ23op9Cjo6+Dcmp346tP9NanyRQkiJJhQi
	 RJjBJtuGpVMmoCfw5uFB5m4QZUmGoDZYoddChe17xtUCFrERt/9jtVkroFg65+25ozsxI
	 qZYkPnxGvwIySE6CRrUp4DXdU0+MsqJbrTr9B5ToC+lie4L1SURbThQcaNu8NpGzHD9Gl
	 hS8+TPorJ+EmoJcd5vk34BBOnG6CcrxtBXx9B00PMS7Jx7qA7Jzs6x1OkaYoSoS7+lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=L4t1kL+nrzEFBU/oH696g8EC5b6boXauscpF82w/ytY=;
	b=GtwTyOSANKTDL+Dd9oZt4Nyy8zeu5OTbl87GKWpyyrU45ItXD7mriyInU3Yo0Md5Aqta
	 54Iv0HioderB/6VCCSTcckRtMJPLZPkhONPgPiCN+Y+ngbtJ1PCJ49s5odXkNNMC5LX4Y
	 NpiTxqWquGd+vQ5cFCUKto0NEsKLgCEAkgqA/YK5E8Sd3moWPa0anit7J/pngRmmRwuL/
	 2AwZydR28ox5Lx2jTajdEnk8hGmaGFZrRvlpBzGbvojWYeRuItTI1zp5QvR72whTnom7t
	 t40+yQqJAza0kYxboosfp+U+g1AEP+2AKJmaMmxQy2xziTR7pzlynSQSTsbzyZishKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWMAo9aB;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8839F606A33E
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 10:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8839F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWMAo9aB
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1062082f8f.1
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 02:24:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811864; x=1797416664; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4t1kL+nrzEFBU/oH696g8EC5b6boXauscpF82w/ytY=;
        b=cWMAo9aBSpuAfpcg9n+9VzN9aCPrDtNqB/qT88UtiR3CSQISTk3sfVRX1caarJlxhm
         H95cKHjL1gZ453ll7d8ysi2TMf+ZYqihYcU+coWFYGr6OnqGgtqI4RP+Rix2dL6j/gDR
         Vvsk0Z+L7iN6rq85w6o/bs+5sSeY688IEaIRJoJkMpHmPcwXwzUWJnvo3104HhXpIyJA
         BEDk2TJ374Q79GlCxjJYEPySb5UkyY3O2ICSiZ49aAKDf80cKFlOUXmRYuKlX7cqyOdj
         2I19FaEhJhcurp3Fz+d4BKfDRrnn141nUMkNPFSKZb5S0ku5Rqv8fCzZMP4zN77/oeqS
         /DyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811864; x=1797416664;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L4t1kL+nrzEFBU/oH696g8EC5b6boXauscpF82w/ytY=;
        b=b8JQEiKsTNlC9PoHI+UPa5T7t4bfJ70aE9EqJ5AvZHfeo9D0T/EDsIbqK1KUZNUlxQ
         TxUI7XeGaYz06hKuH8FD5sw9gcXzvvY7zysvqEmuM4RRQMygBEbUHFps22/OYOKHZsif
         rcBP491bL6vgyvkECcVbsnXYiOaCfgzixORyOT6MOajP29EjOoGvHY+Cqbg/HkFbnvie
         hGjHnhDK371+4tycgYC8yw09bY0QleIRdgMxYpw4j0NvTozz6jkUDVytv7fYU452iXeh
         kv/HtiEdmLkMn4OyaE2us1vRdRwvuH7bXhdqWqB61NJmZJCldGeiV16Eq0+8j8Jrbacq
         Q72g==
X-Forwarded-Encrypted: i=1; AL+hErHKY8CUN8E+DNSTZu21JQocSnqlOuUGYDotWLprAgpyzqdT3Qwexhq5cZ4vTt7bv69llJBe5XPGijll@vger.kernel.org
X-Gm-Message-State: AB4q+uHMnUzFpHpk31kaBfrRa0gGzdn1ijN0cVaKlqPnZ8+RD6Bnamxh
	6I6rPixN6554cy+VP2h3w4xkeZSqVC5W2+O2yuvZ00QPKKR1c6gOQA6E
X-Gm-Gg: AZFdTZegX8ISehKhAVyyuIvsQullo8v9KmUegYRQwkYuEFKBnEvwBxQkj0vwUjh7Wdd
	rThYLHmAqW8YNyEP7xLKedJCHBP/Vwum3ibQqgufmq6QFa7kxObY6Q+f+VZuxgvIBKdX9FcN0oD
	U24sGH9Win9SgfcI6K9yp0MbGTNOfcSvsldBfFuc89oxy0xFLi2xlrWIYBebEeBtpZwOHkqINzy
	y3mHh7n+kuc3LjY984OktCd42JR2wgOKTDylmgBAfHh/xBF3I+wEhdN6K8UjfQLxgWZVAEq8538
	kMGtOiViZp/osL2/GeyOXRWdmK7gIe+i99jGbFzOz5Fac9eScB4ChhDr+6LFQNneinEefImpQEs
	RzIECNIhHvEfvu9EMWRz7V7KU/dadgRt7FBfUZD2d8U66QLVtk0oVjJWThJtlHod4RKChLcAH/v
	+0bsUvmvUGsurlr/YgmRjjfX7KFIUeP14x6e41xKCZtx5NA5R6UlgTv9cSWeU0CyN4ZbhyIza3q
	UsvHXa9XQVpo/mwX4z4ZxlzJYG09nRM79pcRq7g8bw44DZJR/pfXYMb+k2/HViM5qQVHSVo69Ra
	8ufiUM2VB0bSpXKgjywq0nhmTHobAsDbaFlFZhtqoypaQtJn5rnEPZqZwCiicJbli5aXhowJfsy
	P2d6hB6TooxDQ3WgdfweIMEgI0THN
X-Received: by 2002:a05:6000:40e1:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4dd8325a840mr11503938f8f.24.1796811863889;
        Wed, 09 Dec 2026 02:24:23 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:23 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:17 +0100
Subject: [PATCH v4 2/8] of: property: fw_devlink: Follow GPIO nexus maps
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
Message-Id: <20261209-fw-devlink-nexus-ready-v4-2-f3b591e01f1e@toradex.com>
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
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, stable@vger.kernel.org, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

GPIO consumers use of_parse_phandle_with_args_map() to resolve
specifiers through gpio-map properties. fw_devlink instead parses GPIO
properties as direct phandle references, so it records the nexus node as
the supplier rather than the mapped GPIO provider.

A nexus is a translation node, not the GPIO provider, and need not be
populated as a device. The resulting fwnode link can therefore remain
unresolved and indefinitely defer the consumer while
device_links_check_suppliers() waits for the nexus.

Use the map-aware parser for all supported GPIO property spellings. This
makes fw_devlink resolve the same provider as the GPIO consumer API.
Direct GPIO references continue to work because the map-aware parser
returns the original provider when no gpio-map property is present.

Fixes: 7f00be96f125 ("of: property: Add device link support for interrupt-parent, dmas and -gpio(s)")
Reported-by: Leonardo Costa <leonardo.costa@toradex.com>
Link: https://lore.kernel.org/all/juuc4af7ndbajcl7gzf4tg5qz2q2j5tt3rvql4jbauradujrre@gc5nbdhhixaf/
Tested-by: Leonardo Costa <leonardo.costa@toradex.com>
Cc: stable@vger.kernel.org
Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
v4: Rename the helpers to DEFINE_SUFFIX_MAP_PROP() and parse_map_prop()
    (Saravana)
---
 drivers/of/property.c | 38 ++++++++++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 10 deletions(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 51db25cbcd4e..3237361704d6 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1311,6 +1311,19 @@ static struct device_node *parse_prop_cells(struct device_node *np,
 	return sup_args.np;
 }
 
+static struct device_node *parse_map_prop(struct device_node *np,
+					  const char *prop_name, int index,
+					  const char *stem_name)
+{
+	struct of_phandle_args sup_args;
+
+	if (of_parse_phandle_with_args_map(np, prop_name, stem_name, index,
+					   &sup_args))
+		return NULL;
+
+	return sup_args.np;
+}
+
 #define DEFINE_SIMPLE_PROP(fname, name, cells)				  \
 static struct device_node *parse_##fname(struct device_node *np,	  \
 					const char *prop_name, int index) \
@@ -1361,6 +1374,15 @@ static struct device_node *parse_##fname(struct device_node *np,	     \
 	return parse_suffix_prop_cells(np, prop_name, index, suffix, cells); \
 }
 
+#define DEFINE_SUFFIX_MAP_PROP(fname, suffix, stem)			     \
+static struct device_node *parse_##fname(struct device_node *np,	     \
+					const char *prop_name, int index)    \
+{									     \
+	if (!strends(prop_name, suffix))				     \
+		return NULL;						     \
+	return parse_map_prop(np, prop_name, index, stem);		     \
+}
+
 /**
  * struct supplier_bindings - Property parsing functions for suppliers
  *
@@ -1416,7 +1438,7 @@ DEFINE_SIMPLE_PROP(pses, "pses", "#pse-cells")
 DEFINE_SIMPLE_PROP(power_supplies, "power-supplies", NULL)
 DEFINE_SIMPLE_PROP(mmc_pwrseq, "mmc-pwrseq", NULL)
 DEFINE_SUFFIX_PROP(regulators, "-supply", NULL)
-DEFINE_SUFFIX_PROP(gpio, "-gpio", "#gpio-cells")
+DEFINE_SUFFIX_MAP_PROP(gpio, "-gpio", "gpio")
 
 static struct device_node *parse_pinctrl_n(struct device_node *np,
 					   const char *prop_name, int index)
@@ -1436,8 +1458,10 @@ static struct device_node *parse_gpios(struct device_node *np,
 	if (strends(prop_name, ",nr-gpios"))
 		return NULL;
 
-	return parse_suffix_prop_cells(np, prop_name, index, "-gpios",
-				       "#gpio-cells");
+	if (!strends(prop_name, "-gpios"))
+		return NULL;
+
+	return parse_map_prop(np, prop_name, index, "gpio");
 }
 
 static struct device_node *parse_iommu_maps(struct device_node *np,
@@ -1452,8 +1476,6 @@ static struct device_node *parse_iommu_maps(struct device_node *np,
 static struct device_node *parse_gpio_compat(struct device_node *np,
 					     const char *prop_name, int index)
 {
-	struct of_phandle_args sup_args;
-
 	if (strcmp(prop_name, "gpio") && strcmp(prop_name, "gpios"))
 		return NULL;
 
@@ -1464,11 +1486,7 @@ static struct device_node *parse_gpio_compat(struct device_node *np,
 	if (of_property_read_bool(np, "gpio-hog"))
 		return NULL;
 
-	if (of_parse_phandle_with_args(np, prop_name, "#gpio-cells", index,
-				       &sup_args))
-		return NULL;
-
-	return sup_args.np;
+	return parse_map_prop(np, prop_name, index, "gpio");
 }
 
 static struct device_node *parse_i2c_parent(struct device_node *np,

-- 
2.43.0

