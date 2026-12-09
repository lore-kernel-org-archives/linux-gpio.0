Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831632;
	b=G6Z+MAk3B5BO6kDlCtVptU4+SyNsg80G0W1eaIBamWQrBKD4fRbqYjovnZQvY9eyzqa5
	 xecimeh3I0DL33/xGP/bwnZRY+GOVdJ7b+mg8rDY0oKOqvQOUPCRrP07ALGMn9gaQfSlp
	 sWGQpSZKTfV9+kDz1hgM0XWFpB9UZRd800Kaz62QxeY6vnStKT2V93wWtCwe4eKyF1EYt
	 37sVaYUSgoq+axl3EcUWqTvoVpKlcYW5QVYZ3fXygwD9bw83BBDbwTLEBLoRNDP3tE53D
	 XPlQWTrSPWnTV1Rw1lOG8+yqIwTfNAUKuNdRGvP0E5JUokZaORhrR6+D+P3ufnxsALA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831632;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=teInCXB1IQUkEfsUoC42cAGLIlvhiPKtcU6j6iJ2U/o=;
	b=AyKt7vJwpnY0j/NjzvAdWdIdLzYYhWU1/FUIgtC71YBsphc8SLM1VnQIx6t5V6f7SjJ7
	 5RV5yivpcxXaxemsoPfoD2f+2ewYTYpt183+TlEGyMIjbJ44h3HSr79Is0CtpuSFdwVMc
	 h2cO9v2wfjnVRHlwxhtmWhi3jF6tIr0KoxbWQwhOK+Du2/OzZcmzOgqjNb/o+0OdIjQTD
	 Jh4PGEJYwch4S6+rWOGIqf5Qf+qS4sslfpl8Yo571zOjhHeIWjWfGP1BaoeI6K++iUILH
	 +OeXGOEEBLJwfDco7FqcsoxI8QUSYzts4LryP4ND8djbTuRDGS4nL0I8wT0rbnKm74A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEca4Z2d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E641B606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEca4Z2d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79A851F00936;
	Wed,  9 Dec 2026 15:53:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831631;
	bh=teInCXB1IQUkEfsUoC42cAGLIlvhiPKtcU6j6iJ2U/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gEca4Z2dZ8j7ED0AEeqi/7vaq71W42WAE/RA5RrAHRO+lXdzpsX9ewEBTZ0UaEKwV
	 YwjNfZ7Eqv/qaUPmIC1zbOktHq5hyRxW4UKC+q/1vPCFpLTaIKM506F3alqQG6x7TU
	 0SHj9Pl+uJ/sRwVTAbyR8cYVG9Yl3yip6ncCuzktw+d1AY2DtfI0YBG4Zeia04q0kN
	 39IPS5MduGQ4Dvvl79276o1aAWcAlgnhV/AVaT9nnwdXCzfJNKdht08pt+6adHQ9xl
	 YzEOjNG55jcMuRs35rKBdCZauV1/6Zm00Op0Vj3mJvELowB+xiZ4SZf87Ppuc4N1Y3
	 xNv1jXyS/3E7w==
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
Subject: [PATCH v3 08/14] gpio: sl28cpld: create the regmap-irq chip from the gpio-regmap callback
Date: Wed,  9 Dec 2026 16:53:06 +0100
Message-ID: <20261209155314.2686390-9-mwalle@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209155314.2686390-1-mwalle@kernel.org>
References: <20261209155314.2686390-1-mwalle@kernel.org>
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

