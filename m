Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241222;
	b=l7IkAh9RbR5f2Ou05FIUfpNH2vKWX5STW+sJwFtz7Xfjb5SnWjMxszCVXbCSihGDMZiP
	 LZVO/z+ihqSqlbDnLOS7fkYXF4/cYvq92WVEN5lIS2IrT3YG/gApgNz1GFl6GdE9PrhRn
	 mVFMsf280fG0huAest2bmHEUcMBgGTO0f7E6W+Sc1eba/EKdBu1PMBPYxpdqxHoA3mFWX
	 FLFYCixEi/NfmSkZ2TNLpLxNA6mx2TolcXAnkjcghGdpuCt3NzDh9TKFgrdlZUw9meyKn
	 v4dC3SbSERoEAv40tBYqpx0uZyTFHps1PUMhGPP+MoFOioLGi4gJrX+GiRNWrB8I2vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241222;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=teInCXB1IQUkEfsUoC42cAGLIlvhiPKtcU6j6iJ2U/o=;
	b=cDBJSHnCvUEvSWf0wBB5Ymn566p8yqATBhagcnTcjoQcX4GCOeyl3KrN7a1xeaFa8rKz
	 CGHrmz45PxFAWMcZFGp3li2vCX1WQB+c7hd1S2tbuSNONz+n5KWRBDl4JU9UNmCghD4zX
	 paqQA8SA/22+txvxQdPlONTICAMBH6F+QKISrTrbQh7v6XLm+vg+fU95yM4rLpnNKiuOC
	 XkIhMxXLFups5Jc3Er0E2I+DMw5wb1fPftdIIp/pL7Udk9IHIYCsWk9GXe3/IQK8DqsIQ
	 RKbc6ptoDaicGk3oVxnRATv2fyPh9p8tJCLAYHu5ciumskdTIP1Ux8iWu/ocrU4peYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvkDPPxi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D78606A327
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvkDPPxi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20D8B1F0157E;
	Mon, 14 Dec 2026 09:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241222;
	bh=teInCXB1IQUkEfsUoC42cAGLIlvhiPKtcU6j6iJ2U/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BvkDPPxiAG/VdnodjtQ0rge4iBBSJhWGZY1GSahoBMc4yj/JtLVDoI6MuoLdXCYMD
	 dJSI9OR5JaVGj8+cZG3rmaFLwIxekwiLZX0YATUPUqAaXBuG9l+2DilX9wIi6NJagZ
	 7IxjisVUx+gey+HJ/zvO7byIpj/Q9O0HvWZYSwQI+iYF22C4eyo/2XF4KPFanqy2QW
	 CCRkGgwUtHXNrZZwx+CVbvtR+YTspOnyVpdEUiXgABFb4dUPyoR0Ja+1svqqIrSvqF
	 vbxrWaPw4/BrS5KRpoadOF4o0qYqJ2IlyRtO6lMhr0qGu00nfOsXsFCNz+UDrnvuQr
	 xsfKo4niKwEag==
From: Michael Walle <mwalle@kernel.org>
To: William Breathitt Gray <wbg@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Petar Stepanovic <pstepanovic@axiado.com>,
	SriNavmani A <srinavmani@axiado.com>,
	Prasad Bolisetty <pbolisetty@axiado.com>,
	Tzu-Hao Wei <twei@axiado.com>,
	Karthikeyan Mitran <kmitran@axiado.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Michael Walle <mwalle@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Long Zhao <longzhao@ambarella.com>,
	Joseph Telaak <joseph@telaak.dev>
Cc: linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v4 08/14] gpio: sl28cpld: create the regmap-irq chip from the gpio-regmap callback
Date: Mon, 14 Dec 2026 10:39:16 +0100
Message-ID: <20261214093925.367529-9-mwalle@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214093925.367529-1-mwalle@kernel.org>
References: <20261214093925.367529-1-mwalle@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Use the new gpio_regmap_add_irq_chip() helper to create the regmap-irq
domain.

Signed-off-by: Michael Walle <mwalle@kernel.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/gpio/gpio-sl28cpld.c | 34 +++++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/drivers/gpio/gpio-sl28cpld.c b/drivers/gpio/gpio-sl28cpld.c
index 57cadeb07fde..46141da2d2f7 100644
--- a/drivers/gpio/gpio-sl28cpld.c
+++ b/drivers/gpio/gpio-sl28cpld.c
@@ -44,14 +44,28 @@ static const struct regmap_irq sl28cpld_gpio_irqs[] = {
 	REGMAP_IRQ_REG_LINE(7, 8),
 };
 
+struct sl28cpld_gpio {
+	struct regmap_irq_chip irq_chip;
+	int irq;
+};
+
+static struct irq_domain *sl28cpld_gpio_create_irq_domain(struct gpio_regmap *gpio)
+{
+	struct sl28cpld_gpio *sl28cpld_gpio = gpio_regmap_get_drvdata(gpio);
+
+	return gpio_regmap_add_irq_chip(gpio, sl28cpld_gpio->irq,
+					IRQF_SHARED | IRQF_ONESHOT,
+					&sl28cpld_gpio->irq_chip);
+}
+
 static int sl28cpld_gpio_irq_init(struct platform_device *pdev,
 				  unsigned int base,
 				  struct gpio_regmap_config *config)
 {
-	struct regmap_irq_chip_data *irq_data;
+	struct sl28cpld_gpio *sl28cpld_gpio;
 	struct regmap_irq_chip *irq_chip;
 	struct device *dev = &pdev->dev;
-	int irq, ret;
+	int irq;
 
 	if (!device_property_read_bool(dev, "interrupt-controller"))
 		return 0;
@@ -60,10 +74,12 @@ static int sl28cpld_gpio_irq_init(struct platform_device *pdev,
 	if (irq < 0)
 		return irq;
 
-	irq_chip = devm_kzalloc_obj(dev, *irq_chip);
-	if (!irq_chip)
+	sl28cpld_gpio = devm_kzalloc_obj(dev, *sl28cpld_gpio);
+	if (!sl28cpld_gpio)
 		return -ENOMEM;
 
+	irq_chip = &sl28cpld_gpio->irq_chip;
+
 	irq_chip->name = "sl28cpld-gpio-irq";
 	irq_chip->irqs = sl28cpld_gpio_irqs;
 	irq_chip->num_irqs = ARRAY_SIZE(sl28cpld_gpio_irqs);
@@ -72,14 +88,10 @@ static int sl28cpld_gpio_irq_init(struct platform_device *pdev,
 	irq_chip->unmask_base = base + GPIO_REG_IE;
 	irq_chip->ack_base = base + GPIO_REG_IP;
 
-	ret = devm_regmap_add_irq_chip_fwnode(dev, dev_fwnode(dev),
-					      config->regmap, irq,
-					      IRQF_SHARED | IRQF_ONESHOT,
-					      0, irq_chip, &irq_data);
-	if (ret)
-		return ret;
+	sl28cpld_gpio->irq = irq;
 
-	config->irq_domain = regmap_irq_get_domain(irq_data);
+	config->drvdata = sl28cpld_gpio;
+	config->create_irq_domain = sl28cpld_gpio_create_irq_domain;
 
 	return 0;
 }
-- 
2.47.3

