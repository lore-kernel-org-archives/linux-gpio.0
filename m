Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797738409;
	b=rWlzg2iyFHEPrGk638VMp9UP4TNXRwBxRo/qCNmD4lrz3H7SDh8MNLAGpXWrotytKGhU
	 ZTzboueGGW5fFpwhAV47hxpHxbbVb+QqmcH6+I49+4E6OIADVNdwkEQePgcWtqOsqqq8X
	 zwCF6ZHycb11ef+bdF/PKH8fgeHCOs0SFNWka/cagVi3raWJ97/JG/q9+2VGiTpaehN1z
	 //S6lQ+xdRMTpSkFN1M0OcMl9utYQXE1XVgn4S0YZMtX9Kmy7FxkKtMU8Q4YRtqrQF8Js
	 f70+uQ/mUestSrWE0ruTI6YfAwgmC3usW6JyRq8/jzfmLEIYj8GqAz71woy2g1ZljGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738409;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0iwaWleJOR9p7yC2vPXTZAGM3PuiBIugn6GTV140VRY=;
	b=38duTwTAtheKqdruPHNw97HkPRPKPvBc7ep7ArufsHsNPsfVKb4dVhnB2SSQdA8qfIrw
	 oZiwbSvMvFZ23teBp1zOPdM8UKN+kmv24+L6fiwqE7iDN253HzBokrUSJju32AOOCyeGk
	 Tl9t1M5ZQHU/XdOl+5Dt6NZGl/8r9LgC1QWBzSe/OCh02jhMdOqGQQkXviihjWsO9dnVG
	 u4Bgj1fI7I2hQ+GZxVrXmlhTPfqtzeX9FmrYEKOAF2TIb3Nb68/W+dRfjXL64YiRkisdi
	 avkPVIseGY0jlXj9dnPz+vrW2naiGJFVJpfpyoK8c5/zC91pcJ6nM0AIVtxygCqeVqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELIVC5WK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E27606A333
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 03:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELIVC5WK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797738409;
	b=VjoMzJG6ZOYl8gRU9NCfWUVzppRwGxg+IWN0+HS0QUDcDSA9OHiY7m0vwzGc4zblm5II
	 DhDoKnZKGZY7gJD1ROdNZQTRdo2kezafMLSWbzYRdwBez9b+I8jNOFIMjXF+2QGMFaISH
	 bAA/maJ1VvJnWS14JlFyolIlNT36UQ74B18Ab50aj5dpJ2X5yTmzyZ5e3ExlMwGI1H8dD
	 8DukNlUwR6Rif8a+yjBq9/BUugxytOMIDbb+R4ms0gymVfHvhpnZ5ILV1fk/SgKPCtgmP
	 u9DuYriyizYH08WqAXxqsIPnB6W8biScC34HVyTkhJ2/dcqLNTw57+JTFHWk7XbEV5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797738409;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0iwaWleJOR9p7yC2vPXTZAGM3PuiBIugn6GTV140VRY=;
	b=WzTtnpeyf6QEmVExS9iVtcGJREx8bX/2pdoyJyZ41CDUCPlzORcVU4ipxDTuRczWcdMV
	 RFX1Aaoy9NTLzizfb8Y3Dg+nquhvZhGfWL3SKfvd+XvD6WNysNDZQkKwb0NPfzugD8hUk
	 b5x2S54nsIt7gq6RiIyeCSEYMxzVfScGI/mJV9rLlX0u82L9WolSInx0y9K6MGuWGZgfr
	 8D+LT0Ydv0x8S4y3X/YLfb2Re5y+nZruhJLotx6cFAmwIZQzMPYWCOp/fgy2VDVKFMVSJ
	 UG2oRpb1u4D00SXx8ffP8Oh8pV3fWmG5GQX+KDZyg2lY+uqO0eoxugYPBJnwgv8TTBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F21A81F000DB;
	Sun, 20 Dec 2026 03:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797738409;
	bh=0iwaWleJOR9p7yC2vPXTZAGM3PuiBIugn6GTV140VRY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ELIVC5WKrD4G4WhmKqyMyAQ5NSvP8nQtSMD6ABucUmvlrKVXojTn2i9hOop0DFqV5
	 FrUeGREmpiHaqcYzjO0R1n25n2YcA+dSYDwgB8dlrXnH7EvWoj6Yqf/CXT/kHr+ufb
	 QZBjRuPAHkVYt2uUvFFrHn/BOhIj5t7GnE7BmjHETSw6Q3vMKKxPV+UI4u5x8b/LUd
	 ms9n9+DxMRSa0QnnLEZmrCM7SkcTv8hzLBYl5iXgnMH6GtiMK0ZRPKMyGOPBKeL9kq
	 Nhgz0RAHXWMHcBAeeKqAP6B4oTkdIJxMLH1/+Xq5Hic0BwXm2uc/za9hjZHKlSZkFj
	 dUesn5ZWLB4+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7B03555AEE;
	Sun, 20 Dec 2026 03:46:48 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Sun, 20 Dec 2026 03:45:11 +0000
Subject: [PATCH v2 2/2] gpio: rockchip: Add RK3572 support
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
Message-Id: <20261220-add-board-ok3572-c-gpio-2-v2-2-7a10394f32d8@qq.com>
References: <20261220-add-board-ok3572-c-gpio-2-v2-0-7a10394f32d8@qq.com>
In-Reply-To: <20261220-add-board-ok3572-c-gpio-2-v2-0-7a10394f32d8@qq.com>
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: Ye Zhang <ye.zhang@rock-chips.com>, linux-gpio@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797738406; l=3463;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=0a4ZfOFuc27dksw8aP/v9w2ORKiJg1o2HPACjOi+J04=;
 b=+IQkKkhNC6tlHvAWnvi2cHnd916kQzFevqKbp9YHq4tGHN/ru+oysgjdjKqp9AucfcrPTfiQ5
 FRxVeDZs4TDCdICBum0l6y23rwHmIDl2h/3xIVEcyPYmtQfLsar0RaU
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com
Content-Transfer-Encoding: 7bit

From: Cunhao Lu <1579567540@qq.com>

RK3572 uses GPIO V2.7, which shares the GPIO v2 register layout but
clocks the debounce divider at twice the reference rate.

Use the hardware version ID to select the debounce divider and
calculate the maximum debounce interval.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
 drivers/gpio/gpio-rockchip.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/gpio/gpio-rockchip.c b/drivers/gpio/gpio-rockchip.c
index 25e46f5af8bb..16aeb3828a45 100644
--- a/drivers/gpio/gpio-rockchip.c
+++ b/drivers/gpio/gpio-rockchip.c
@@ -35,6 +35,7 @@
 #define GPIO_TYPE_V2		(0x01000C2B)
 #define GPIO_TYPE_V2_1		(0x0101157C)
 #define GPIO_TYPE_V2_2		(0x010219C8)
+#define GPIO_TYPE_V2_7		(0x01074D2E)
 
 static const struct rockchip_gpio_regs gpio_regs_v1 = {
 	.port_dr = 0x00,
@@ -203,7 +204,7 @@ static int rockchip_gpio_set_debounce(struct gpio_chip *gc,
 	const struct rockchip_gpio_regs	*reg = bank->gpio_regs;
 	unsigned long flags, div_reg, freq;
 	bool div_debounce_support;
-	unsigned int cur_div_reg;
+	unsigned int cur_div_reg, divisor;
 	u64 div, max_debounce;
 
 	if (bank->gpio_type == GPIO_TYPE_V2 && !IS_ERR(bank->db_clk)) {
@@ -212,13 +213,19 @@ static int rockchip_gpio_set_debounce(struct gpio_chip *gc,
 		if (!freq)
 			return -EINVAL;
 
-		div = (u64)(GENMASK(23, 0) + 1) * 2 * USEC_PER_SEC;
+		/* GPIO V2.7 uses twice the clock rate instead of half. */
+		if (bank->version_id == GPIO_TYPE_V2_7)
+			divisor = USEC_PER_SEC / 2;
+		else
+			divisor = 2 * USEC_PER_SEC;
+
+		div = (u64)(GENMASK(23, 0) + 1) * divisor;
 		max_debounce = div64_u64(div, freq);
 		if (debounce > max_debounce)
 			return -EINVAL;
 
 		div = (u64)debounce * freq;
-		div_reg = DIV_ROUND_CLOSEST_ULL(div, 2 * USEC_PER_SEC);
+		div_reg = DIV_ROUND_CLOSEST_ULL(div, divisor);
 		div_reg = div_reg ? div_reg - 1 : 0;
 	} else {
 		div_debounce_support = false;
@@ -653,7 +660,7 @@ static void rockchip_clk_put(void *data)
 static int rockchip_get_bank_data(struct rockchip_pin_bank *bank)
 {
 	struct platform_device *pdev = to_platform_device(bank->dev);
-	int id = 0, ret;
+	int ret;
 
 	bank->reg_base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(bank->reg_base))
@@ -668,12 +675,13 @@ static int rockchip_get_bank_data(struct rockchip_pin_bank *bank)
 	if (IS_ERR(bank->clk))
 		return PTR_ERR(bank->clk);
 
-	id = readl(bank->reg_base + gpio_regs_v2.version_id);
+	bank->version_id = readl(bank->reg_base + gpio_regs_v2.version_id);
 
-	switch (id) {
+	switch (bank->version_id) {
 	case GPIO_TYPE_V2:
 	case GPIO_TYPE_V2_1:
 	case GPIO_TYPE_V2_2:
+	case GPIO_TYPE_V2_7:
 		bank->gpio_regs = &gpio_regs_v2;
 		bank->gpio_type = GPIO_TYPE_V2;
 		bank->db_clk = of_clk_get(bank->of_node, 1);
@@ -692,7 +700,8 @@ static int rockchip_get_bank_data(struct rockchip_pin_bank *bank)
 		bank->gpio_type = GPIO_TYPE_V1;
 		break;
 	default:
-		dev_err(bank->dev, "unsupported version ID: 0x%08x\n", id);
+		dev_err(bank->dev, "unsupported version ID: 0x%08x\n",
+			bank->version_id);
 		return -ENODEV;
 	}
 
@@ -812,6 +821,7 @@ static void rockchip_gpio_remove(struct platform_device *pdev)
 
 static const struct of_device_id rockchip_gpio_match[] = {
 	{ .compatible = "rockchip,gpio-bank" },
+	{ .compatible = "rockchip,rk3572-gpio-bank" },
 	{ .compatible = "rockchip,rk3188-gpio-bank0" },
 	{ }
 };

-- 
2.53.0


