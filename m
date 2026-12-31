Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798706920;
	b=qZ4/D451Am34WnftEDQYoc4h49RIvAIWAcyp8uAVTLT+mZlcp+b+8PQAP0ir8ohMqhPZ
	 IgT1qZg2pfTQ2D4vP5IfgdCF4tMeUy0tVGMTfYkWXGLjA8PGx7NIcIMIB4VzXTWyDoum4
	 WZyf67hAgRiU3i5lVaI8g8oFtttqkNI53rjWqRb03144lGNPgoC4OTVqILAUoKeoMWGH+
	 ue2vFOJ7p3zOaD3KhnPmfFaq51KQCntzrdnIQIMgunxjwaiT4T9UOAL6wZ0DRnDqFT+EK
	 K+KIeG+IgoubtlXbrlGUirnQ8mvfnlqBnWe3JmUTZw9dCuA6fbR82zSFDxFdHSzTuIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706920;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R7KJcHWtbRUkD5aMwpHtECanzfLxI2LkJq1jnlExOyg=;
	b=LOcFPXdR/QTvgQ8Qa1ENK9fY6cpQ5FWH7vA63L8kHQQ/MjKxOyq5jTOkrXIeaQ2etL/9
	 3MW/IW8YrZ5ygYiOb6NG7x+Zs3V4LaHPb2w6dTORl0fBx3OyRYEQorYF3D92QdAWy0uL9
	 NaZd/cgo1VpnrxUT4TzgPcjDIo668UbB6Jl9GkRaJkCPA//esIoMWPXCkfzFufP8EI/kY
	 t+E8boxNEuDjyJNxE6FkTs9U+PODdjPiChZnrcY1KAWMiRhuwptNmsgYH8TLtjbAHz9Rs
	 R1Peu9QGtp9rJgbhbhK6bgxvotScz58hLJzCcwMXxSjKkXDuClyaYUPNb3r/lqfAraw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIEPvpmB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B95E606A69E;
	Thu, 31 Dec 2026 08:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIEPvpmB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798706920;
	b=l2TjN5VYRYJm304bV3GPjukuczoPFQ7hjCzlTSbYTVNWRZlR9Efickd9eCh0mhS/AZGa
	 c8trc1OYmrAQ4R3UJtiOlrABNH443/ekYHByPQpbZLAArbemcRx/3lBm59FA6m8qsdnxC
	 dIFYrJDThndCK9OaLBDyDaHTFtVhfpfHo9MVD5P47m1K2f9EIEiujwApNFMwlvHt78Pss
	 l/ACukeRD+Iv7GCBhF88AXurTSWtouOcdV4VrGQPFKWQgn+QXnQbaqNt/9rkPMgB+EHsr
	 S5WASNOm4WNvJ9/RIQXPMw/wL3Ax78lVGN+9NVa3ZytSVjVNWJ/z2hoDdo+vmCNKtkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798706920;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R7KJcHWtbRUkD5aMwpHtECanzfLxI2LkJq1jnlExOyg=;
	b=1+dR5QAa/IdRkJtvUi/Sh3EOAbTdI9RLSO9KK8vleVGpZ5errF6GbNOgBQ9TN7E4luS/
	 k0PakXK87r2h302MvYj0DeGRvs8lcprmRyZBToudbMdYC8BN6Zl3DIapdtgLdJ/TCxaIC
	 UxGbV8gYN7a0dV2cONL92kS5pWRtAK4gp77O89F4fmaPD11v8vUJpPp4BXAeFr1NJsMCl
	 VR+YPRz8rtsPZybXgGf9epFlWE889BzmZnPKZiGDmM3D37T6XWRK4BuJvCv0v8ZOjhewj
	 83fN6F/FZGCMt0wF3XDS5r0VI0H4S4gZcUehxphAyoDmiST8zdb9IXCJh3aW6gHzH6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 29C1A1F000DD;
	Thu, 31 Dec 2026 08:48:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798706920;
	bh=R7KJcHWtbRUkD5aMwpHtECanzfLxI2LkJq1jnlExOyg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZIEPvpmBpblzYl0eu7KK7XoD6WQtCxyeykD8/I++7BpoWVwZOx3xqeB38flcus4jI
	 gAd0vZZfpHujm18aJbLwsmMeDRO2qrwx06RUxGLe/LnWUxmoigpUux0zW4KSsCoKRf
	 bqUQQSxrZyh4L0I1MPPIHV+LClX9a98X4V9Y4GHCaPBQ+Jt2J/e5dFwbNHQ2Cpmgs3
	 pHIBv+ZwD7UUaPSZB8b/XjukSMBsYhS5d1hpAi6MBc7X9XcsvIzfWCtWIueKJHnXYv
	 uJ5gXS4Rez3zBuPFzCJwehndwCaKLigDomMzMjvi2rsJN83yPQ4lhdr0A1xTNsQdFq
	 CFo5I6hYkADdg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A941D58DF8;
	Thu, 31 Dec 2026 08:48:38 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Date: Thu, 31 Dec 2026 16:48:29 +0800
Subject: [PATCH 2/3] pinctrl: ambarella: add SDIO IOMUX support for CV75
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
Message-Id: <20261231-b4-cv75-mmc-pinctrl-v1-2-0584847679f4@ambarella.com>
References: <20261231-b4-cv75-mmc-pinctrl-v1-0-0584847679f4@ambarella.com>
In-Reply-To: <20261231-b4-cv75-mmc-pinctrl-v1-0-0584847679f4@ambarella.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev, 
 Long Zhao <longzhao@ambarella.com>, Long Zhao <zl020895@163.com>, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798706916; l=7048;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=f85ig168R0C2fGsB8uZLna2ZQ0t49VPVhBUbIAPhTIQ=;
 b=8AaCJt0Ti7+p29UZMi/oBfF8NmLvpqffwUBP6reSuDDq0yisjuE7PZp8g7IR6dgwwC65oTIfN
 vhZOgFKkOtLCkyoHDsNgeSLO/3CsYrT5LDeKm+iXH4Cg8PUbRhE5JzS
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Reply-To: longzhao@ambarella.com
Content-Transfer-Encoding: 7bit

From: Long Zhao <longzhao@ambarella.com>

CV75 routes the SD/MMC pins through a dedicated SDIO IOMUX block
instead of the main IOMUX block. The layout is the same three
bit-planes per bank plus a commit register, but the block is
write-only, so its content cannot be read back.

Keep a shadow of the block and update it on every mux change. Pins
that fall into an SDIO IOMUX range are written there, everything else
still goes to the main block, and the commit register of whichever
block was touched is pulsed.

Signed-off-by: Long Zhao <longzhao@ambarella.com>
---
 drivers/pinctrl/pinctrl-ambarella-cv75.c |  6 +++
 drivers/pinctrl/pinctrl-ambarella.c      | 88 +++++++++++++++++++++++++++-----
 drivers/pinctrl/pinctrl-ambarella.h      |  7 +++
 3 files changed, 87 insertions(+), 14 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-ambarella-cv75.c b/drivers/pinctrl/pinctrl-ambarella-cv75.c
index eb25fd94ece8..44c9af2b06ad 100644
--- a/drivers/pinctrl/pinctrl-ambarella-cv75.c
+++ b/drivers/pinctrl/pinctrl-ambarella-cv75.c
@@ -561,6 +561,10 @@ static const struct pinfunction cv75_pin_functions[] = {
 	CV75_FUNCTION(hsync1),
 };
 
+static const struct amb_pin_range cv75_sdio_iomux_ranges[] = {
+	{ .start = 0, .end = 17 },
+};
+
 const struct amb_pinctrl_data ambarella_cv75_pinctrl_data = {
 	.groups = cv75_pin_groups,
 	.functions = cv75_pin_functions,
@@ -568,6 +572,8 @@ const struct amb_pinctrl_data ambarella_cv75_pinctrl_data = {
 	.nfunctions = ARRAY_SIZE(cv75_pin_functions),
 	.nr_banks = 3,
 	.npins = 96,
+	.sdio_iomux_ranges = cv75_sdio_iomux_ranges,
+	.sdio_iomux_nranges = ARRAY_SIZE(cv75_sdio_iomux_ranges),
 	.ds0 = {
 		0x314, 0x320, 0x32c,
 	},
diff --git a/drivers/pinctrl/pinctrl-ambarella.c b/drivers/pinctrl/pinctrl-ambarella.c
index 75d3cc2c6fdf..3c3dc483633a 100644
--- a/drivers/pinctrl/pinctrl-ambarella.c
+++ b/drivers/pinctrl/pinctrl-ambarella.c
@@ -41,6 +41,8 @@
 struct amb_pinctrl {
 	struct pinctrl_desc desc;
 	void __iomem *iomux_base;
+	void __iomem *sdio_iomux_base;
+	u32 sdio_iomux_shadow[AMBA_MAX_BANKS][3];
 	struct regmap *ds_regmap;
 	struct regmap *pull_regmap;
 	const struct amb_pinctrl_data *data;
@@ -60,25 +62,68 @@ static const struct pinctrl_ops amb_pctrl_ops = {
 	.dt_free_map		= pinconf_generic_dt_free_map,
 };
 
-static void amb_iomux_commit(struct amb_pinctrl *ipc)
+static void amb_iomux_commit(void __iomem *base)
 {
-	writel(0x1, ipc->iomux_base + IOMUX_CTRL_SET);
-	writel(0x0, ipc->iomux_base + IOMUX_CTRL_SET);
+	writel(0x1, base + IOMUX_CTRL_SET);
+	writel(0x0, base + IOMUX_CTRL_SET);
 }
 
-static void amb_pinmux_set_altfunc(struct amb_pinctrl *ipc, u32 bank,
-				   u32 offset, u32 altfunc)
+static bool amb_sdio_iomux_pin(const struct amb_pinctrl *ipc, unsigned int pin)
 {
+	const struct amb_pinctrl_data *data = ipc->data;
+
+	if (!ipc->sdio_iomux_base)
+		return false;
+
+	for (unsigned int i = 0; i < data->sdio_iomux_nranges; i++) {
+		const struct amb_pin_range *range = &data->sdio_iomux_ranges[i];
+
+		if (pin >= range->start && pin <= range->end)
+			return true;
+	}
+
+	return false;
+}
+
+/*
+ * Returns true when the pin lives in the SDIO IOMUX block, so the caller
+ * knows which block to commit.
+ */
+static bool amb_pinmux_set_altfunc(struct amb_pinctrl *ipc, unsigned int pin,
+				   u32 altfunc)
+{
+	unsigned int bank = PINID_TO_BANK(pin);
+	unsigned int offset = PINID_TO_OFFSET(pin);
+	void __iomem *base;
+	bool sdio;
+
 	if (bank >= ipc->data->nr_banks)
-		return;
+		return false;
+
+	sdio = amb_sdio_iomux_pin(ipc, pin);
+	base = sdio ? ipc->sdio_iomux_base : ipc->iomux_base;
 
 	for (unsigned int i = 0; i < 3; i++) {
 		unsigned long data;
 
-		data = readl_relaxed(ipc->iomux_base + IOMUX_REG(bank, i));
+		/*
+		 * The SDIO IOMUX block is write-only, so its content is
+		 * tracked in a shadow. The main block can be read back.
+		 */
+		if (sdio)
+			data = ipc->sdio_iomux_shadow[bank][i];
+		else
+			data = readl_relaxed(base + IOMUX_REG(bank, i));
+
 		__assign_bit(offset, &data, altfunc & BIT(i));
-		writel_relaxed(data, ipc->iomux_base + IOMUX_REG(bank, i));
+
+		if (sdio)
+			ipc->sdio_iomux_shadow[bank][i] = (u32)data;
+
+		writel_relaxed(data, base + IOMUX_REG(bank, i));
 	}
+
+	return sdio;
 }
 
 static int amb_pinmux_set_mux(struct pinctrl_dev *pctldev,
@@ -86,8 +131,10 @@ static int amb_pinmux_set_mux(struct pinctrl_dev *pctldev,
 {
 	struct amb_pinctrl *ipc = pinctrl_dev_get_drvdata(pctldev);
 	struct group_desc *grp;
-	const u8 *alts;
+	bool need_main = false;
+	bool need_sdio = false;
 	unsigned long flags;
+	const u8 *alts;
 
 	(void)selector;
 
@@ -101,10 +148,15 @@ static int amb_pinmux_set_mux(struct pinctrl_dev *pctldev,
 	for (unsigned int i = 0; i < grp->grp.npins; i++) {
 		unsigned int pin = grp->grp.pins[i];
 
-		amb_pinmux_set_altfunc(ipc, PINID_TO_BANK(pin),
-				       PINID_TO_OFFSET(pin), alts[i]);
+		if (amb_pinmux_set_altfunc(ipc, pin, alts[i]))
+			need_sdio = true;
+		else
+			need_main = true;
 	}
-	amb_iomux_commit(ipc);
+	if (need_main)
+		amb_iomux_commit(ipc->iomux_base);
+	if (need_sdio)
+		amb_iomux_commit(ipc->sdio_iomux_base);
 	spin_unlock_irqrestore(&ipc->lock, flags);
 
 	return 0;
@@ -124,8 +176,10 @@ static int amb_pinmux_gpio_request_enable(struct pinctrl_dev *pctldev,
 		return -EINVAL;
 
 	spin_lock_irqsave(&ipc->lock, flags);
-	amb_pinmux_set_altfunc(ipc, PINID_TO_BANK(pin), PINID_TO_OFFSET(pin), 0);
-	amb_iomux_commit(ipc);
+	if (amb_pinmux_set_altfunc(ipc, pin, 0))
+		amb_iomux_commit(ipc->sdio_iomux_base);
+	else
+		amb_iomux_commit(ipc->iomux_base);
 	spin_unlock_irqrestore(&ipc->lock, flags);
 
 	return 0;
@@ -481,6 +535,12 @@ static int amb_pinctrl_probe(struct platform_device *pdev)
 	if (IS_ERR(ipc->iomux_base))
 		return PTR_ERR(ipc->iomux_base);
 
+	if (platform_get_resource(pdev, IORESOURCE_MEM, 1)) {
+		ipc->sdio_iomux_base = devm_platform_ioremap_resource(pdev, 1);
+		if (IS_ERR(ipc->sdio_iomux_base))
+			return PTR_ERR(ipc->sdio_iomux_base);
+	}
+
 	ipc->ds_regmap = syscon_regmap_lookup_by_phandle(dev_of_node(dev),
 					"ambarella,drive-strength-syscon");
 	if (IS_ERR(ipc->ds_regmap))
diff --git a/drivers/pinctrl/pinctrl-ambarella.h b/drivers/pinctrl/pinctrl-ambarella.h
index 37e9c420662c..893255cbd9f4 100644
--- a/drivers/pinctrl/pinctrl-ambarella.h
+++ b/drivers/pinctrl/pinctrl-ambarella.h
@@ -20,13 +20,20 @@ struct amb_pinmux_group {
 	const u8 *alts;
 };
 
+struct amb_pin_range {
+	unsigned int start;
+	unsigned int end;
+};
+
 struct amb_pinctrl_data {
 	const struct amb_pinmux_group *groups;
 	const struct pinfunction *functions;
+	const struct amb_pin_range *sdio_iomux_ranges;
 	unsigned int ngroups;
 	unsigned int nfunctions;
 	unsigned int nr_banks;
 	unsigned int npins;
+	unsigned int sdio_iomux_nranges;
 	unsigned int ds0[AMBA_MAX_BANKS];
 	unsigned int ds1[AMBA_MAX_BANKS];
 	unsigned int ds2[AMBA_MAX_BANKS];

-- 
2.34.1


