Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241219;
	b=X3UcBZdAGIb1XBMXJcLuNNpxoTqE1We3Ofp2saRytuUimJSYmcnbW5w4ylkNMRb3qKLq
	 rMbEGiUSH3fpfSLVRYuXlStUIUVI5uEf71y6oztqiIsYikm/WTrtoEqlJ+pg6qR6huKPt
	 OfZ+Nr/J+C2S1lJXBt2W54mlP2qniflU5D5tAEAMQN4xhRr/ZtMgUHAZrDvNH8rJcT3s0
	 ngc5bmwl2A5M10zGI1rFR2XBu9Gpo7+TwnNFBHweD8DmIuTNMmyZP0IcUqbGvncDDwlQI
	 TjhemKBmE7LRQd7I39Und/1QuCA3UXQ8+s/HkAVDh1lE//J/2pPoT26KKyGj4ixJ77w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241219;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QE0oVtI/py717JnDeulrVx+SoFxs8JDa1YElE+ziiL4=;
	b=Q3m29heiZfARE2Wt5uqdjrt8TA6fhpJczAcC5P/4BNAS1lQGy8IirimFVBw7bEpLBQFg
	 z9HPLDW2xr8hB9Y6koRtY5z9E5iM7YBFLNfITMSPzT2lxoRiQwFtnymQlD3ZyIIevHKzC
	 kOuC/1bkrO/SJUjg8I63qTJnD//6GZMQpAV1ssx5RnmdFbqao4UNSK/ey0eFGCRX4R7oC
	 BZhBT9mkMnvGguDNj+M7bGsHr+dW7Uv1zPEfJIbyl1Il6CudNqrtbBDgtijYbnSGSMir/
	 bSIkquPxHoxczJHTMX09W3y3LRZD94asnyPupxJQgdK8tEaYLpuFhSIa6evOwfYsxpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWYLEO7D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5AE606A32F
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWYLEO7D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7322A1F01564;
	Mon, 14 Dec 2026 09:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241218;
	bh=QE0oVtI/py717JnDeulrVx+SoFxs8JDa1YElE+ziiL4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aWYLEO7DcUfgjyE+qfFIAO6X8sN8V4iZGzkb69xD8CKpF77JNZDu2uq1BGE32G+JT
	 DHW6qUnJySkSN7yAiXnRFz+l6WgNVIpZEtsWrevvrZMFZQGSxH477GSYeQzt+vVm1k
	 lLC9ttKwU6bL+xg1kW3+brJTxkXMkDpov2X50WV562OEjVDi1zQrqRMBCa8M18aUns
	 NOxwhJtMYM/yec7EwlodAZPpGzn0VkuTobSQmzHcpjtm9g8t05V1DbXE8QkqfVP4Lo
	 eZuvM0VkVYAKXyL6u2xvG68vfhI7rkq4A57F2YJAM38aC9LCLVgmQYzPf6iOF2K4un
	 BmttW+yLWmxaQ==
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
Subject: [PATCH v4 07/14] gpio: max7360: create the regmap-irq chip from the gpio-regmap callback
Date: Mon, 14 Dec 2026 10:39:15 +0100
Message-ID: <20261214093925.367529-8-mwalle@kernel.org>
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
---
 drivers/gpio/gpio-max7360.c | 35 ++++++++++++++++++++++++++++-------
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/drivers/gpio/gpio-max7360.c b/drivers/gpio/gpio-max7360.c
index b77a51092dcb..372659edc8fb 100644
--- a/drivers/gpio/gpio-max7360.c
+++ b/drivers/gpio/gpio-max7360.c
@@ -27,6 +27,12 @@ struct max7360_gpio_plat_data {
 	unsigned int function;
 };
 
+struct max7360_gpio {
+	struct regmap *regmap;
+	struct regmap_irq_chip *irq_chip;
+	int irq;
+};
+
 static struct max7360_gpio_plat_data max7360_gpio_port_plat = { .function = MAX7360_GPIO_PORT };
 static struct max7360_gpio_plat_data max7360_gpio_col_plat = { .function = MAX7360_GPIO_COL };
 
@@ -128,7 +134,8 @@ static int max7360_handle_mask_sync(const int index,
 				    const unsigned int mask_buf,
 				    void *const irq_drv_data)
 {
-	struct regmap *regmap = gpio_regmap_get_drvdata(irq_drv_data);
+	struct max7360_gpio *max7360_gpio = gpio_regmap_get_drvdata(irq_drv_data);
+	struct regmap *regmap = max7360_gpio->regmap;
 	int ret;
 
 	for (unsigned int i = 0; i < MAX7360_MAX_GPIO; i++) {
@@ -141,10 +148,19 @@ static int max7360_handle_mask_sync(const int index,
 	return 0;
 }
 
+static struct irq_domain *max7360_gpio_create_irq_domain(struct gpio_regmap *gpio)
+{
+	struct max7360_gpio *max7360_gpio = gpio_regmap_get_drvdata(gpio);
+
+	return gpio_regmap_add_irq_chip(gpio, max7360_gpio->irq, IRQF_ONESHOT | IRQF_SHARED,
+					max7360_gpio->irq_chip);
+}
+
 static int max7360_gpio_probe(struct platform_device *pdev)
 {
 	const struct max7360_gpio_plat_data *plat_data;
 	struct gpio_regmap_config gpio_config = { };
+	struct max7360_gpio *max7360_gpio;
 	struct regmap_irq_chip *irq_chip;
 	struct device *dev = &pdev->dev;
 	struct regmap *regmap;
@@ -162,11 +178,15 @@ static int max7360_gpio_probe(struct platform_device *pdev)
 			 * Port GPIOs with interrupt-controller property: add IRQ
 			 * controller.
 			 */
-			gpio_config.regmap_irq_flags = IRQF_ONESHOT | IRQF_SHARED;
-			gpio_config.regmap_irq_line =
+			max7360_gpio = devm_kzalloc_obj(dev, *max7360_gpio);
+			if (!max7360_gpio)
+				return -ENOMEM;
+
+			max7360_gpio->regmap = regmap;
+			max7360_gpio->irq =
 				fwnode_irq_get_byname(dev_fwnode(dev->parent), "inti");
-			if (gpio_config.regmap_irq_line < 0)
-				return dev_err_probe(dev, gpio_config.regmap_irq_line,
+			if (max7360_gpio->irq < 0)
+				return dev_err_probe(dev, max7360_gpio->irq,
 						     "Failed to get IRQ\n");
 
 			/* Create custom IRQ configuration. */
@@ -181,9 +201,10 @@ static int max7360_gpio_probe(struct platform_device *pdev)
 			irq_chip->num_irqs = MAX7360_MAX_GPIO;
 			irq_chip->irqs = max7360_regmap_irqs;
 			irq_chip->handle_mask_sync = max7360_handle_mask_sync;
+			max7360_gpio->irq_chip = irq_chip;
 
-			gpio_config.regmap_irq_chip = irq_chip;
-			gpio_config.drvdata = regmap;
+			gpio_config.drvdata = max7360_gpio;
+			gpio_config.create_irq_domain = max7360_gpio_create_irq_domain;
 
 			for (unsigned int i = 0; i < MAX7360_MAX_GPIO; i++) {
 				ret = regmap_write_bits(regmap, MAX7360_REG_PWMCFG(i),
-- 
2.47.3

