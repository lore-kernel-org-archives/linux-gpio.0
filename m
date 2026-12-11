Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996302;
	b=qvXVqn+Ay0Oe8oWlINUutxQjQPFf/z4136P1uMM8jJIIuVJYlVezqqR5J7ckWPKvUXdy
	 lKMHRqLy8tGIvoAkuNNLeVQKcj0iIxq4SOQDhZtyNCoN5CK1zR01jxbn1mwrjoYxAw7MA
	 QRlYD/83B4Wnefhf7UMyfdvUTDz3EYk4fxjgoXZChHh+aBNjb/hIfgzEXA68nrwPx4NDV
	 znn2JUIiTzDk2jvExvh894K4d7ALsTwRi0Ww1KC1x5K1b95Ev8/MWnvpUK9bt3erKk31l
	 C9Mt75JONDv7JbedKOr7+EcXr7NTmJgt2Rkex0cyDBEZS/9oY7EFor4ajx1vlrOg10Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996302;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=C51tWoO54ZbOAbTb/xUadn/F3ntuAMv0VKBwZf5SA1M=;
	b=cc7wDyLLiR04R6p5hwVENC0YBG79ESXrESV7p29wjiF8vx0k0tj3iGh1rb/yPQEjhqtE
	 oLf70WJnM87ya7PPF+kMQ/Z3LFrn0lXw7bwDZAB+udkiqr4FqyoBX6cJhOgqhGPbvhDnJ
	 ZZOAAr4s5+drq6YypexxnlybLRxN0Jo7rKDgKRDsJTn28xEq5zZAxlDkCp1tbgAZASfrt
	 /E+buiMXvNF08VtkoQBTVOr4m7TDbHHZHKUz8tA5GUXVl2FS3WDYDSnPGUh0hh6a5GcB2
	 jWh50gOierO7LxMFtGVOHwz6QTSrij4m4fKbDbPJ8M5e1U4bC7y8xjYYAPxrjIFKEkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Kph9VGQL;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F01606A31D
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Kph9VGQL
Received: from lgs.. (unknown [101.76.247.158])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709d34e1d;
	Fri, 11 Dec 2026 21:38:17 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: linusw@kernel.org
Cc: ray.jui@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brgl@kernel.org,
	florian.fainelli@broadcom.com,
	scott.branden@broadcom.com,
	j-keerthy@ti.com,
	linux-gpio@vger.kernel.org
Subject: [PATCH 2/3] gpio: davinci: Tear down banked IRQs on removal
Date: Fri, 11 Dec 2026 21:38:13 +0800
Message-ID: <20261211133814.20226-3-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211133814.20226-1-liguangshuo@mail.sdu.edu.cn>
References: <20261211133814.20226-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26553734f03a1kunm9aa49503df725
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGU4YVhpDGh5KSkhKQkwfTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9MVUpOQ1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=Kph9VGQLhfNhPujmgyoRck6QTyWjGP9Gqkw5E1cdLE4FQtYg5SIflhSS14XmPlwIBsemNjXUChTO/kssvU736ybo43LibcfoFBZqPxr+zpomz3NMCYZPXr3ShrIr9PjT8RYOcCO2UyIgqzyPd/eIV9LTcV4/HpsC1Y1ts5YrFqc=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=C51tWoO54ZbOAbTb/xUadn/F3ntuAMv0VKBwZf5SA1M=;
	h=date:mime-version:subject:message-id:from;

GPIO removal leaves the bank handlers and IRQ domain pointing to
device-managed data. Detach the handlers, unregister the GPIO chip
and dispose of the mappings before removing the domain.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 9211ff3140f2 ("gpio: davinci: convert to use irqdomain support.")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/gpio/gpio-davinci.c | 42 +++++++++++++++++++++++++++----------
 1 file changed, 31 insertions(+), 11 deletions(-)

diff --git a/drivers/gpio/gpio-davinci.c b/drivers/gpio/gpio-davinci.c
index 5f24367ad9af..f42694f1e7d1 100644
--- a/drivers/gpio/gpio-davinci.c
+++ b/drivers/gpio/gpio-davinci.c
@@ -238,14 +238,16 @@ static int davinci_gpio_probe(struct platform_device *pdev)
 	for (bank = 0; bank < nbank; bank++)
 		chips->regs[bank] = gpio_base + offset_array[bank];
 
-	ret = devm_gpiochip_add_data(dev, &chips->chip, chips);
+	ret = gpiochip_add_data(&chips->chip, chips);
 	if (ret)
 		return ret;
 
 	platform_set_drvdata(pdev, chips);
 	ret = davinci_gpio_irq_setup(pdev);
-	if (ret)
+	if (ret) {
+		gpiochip_remove(&chips->chip);
 		return ret;
+	}
 
 	return 0;
 }
@@ -318,7 +320,7 @@ static void gpio_irq_handler(struct irq_desc *desc)
 	u32 mask = 0xffff;
 	int bank_num;
 	struct davinci_gpio_controller *d;
-	struct davinci_gpio_irq_data *irqdata;
+	struct davinci_gpio_irq_data *irqdata = NULL;
 
 	irqdata = (struct davinci_gpio_irq_data *)irq_desc_get_handler_data(desc);
 	bank_num = irqdata->bank_num;
@@ -471,7 +473,7 @@ static int davinci_gpio_irq_setup(struct platform_device *pdev)
 	struct davinci_gpio_regs __iomem *g;
 	struct irq_domain	*irq_domain = NULL;
 	struct irq_chip *irq_chip;
-	struct davinci_gpio_irq_data *irqdata;
+	struct davinci_gpio_irq_data *irqdata = NULL;
 	gpio_get_irq_chip_cb_t gpio_get_irq_chip;
 
 	/*
@@ -490,7 +492,11 @@ static int davinci_gpio_irq_setup(struct platform_device *pdev)
 	}
 
 	if (!chips->gpio_unbanked) {
-		irq = devm_irq_alloc_descs(dev, -1, 0, ngpio, 0);
+		irqdata = devm_kzalloc_objs(dev, *irqdata, DIV_ROUND_UP(ngpio, 16));
+		if (!irqdata)
+			return -ENOMEM;
+
+		irq = irq_alloc_descs(-1, 1, ngpio, 0);
 		if (irq < 0) {
 			dev_err(dev, "Couldn't allocate IRQ numbers\n");
 			return irq;
@@ -499,6 +505,7 @@ static int davinci_gpio_irq_setup(struct platform_device *pdev)
 		irq_domain = irq_domain_create_legacy(dev_fwnode(dev), ngpio, irq, 0,
 						      &davinci_gpio_irq_ops, chips);
 		if (!irq_domain) {
+			irq_free_descs(irq, ngpio);
 			dev_err(dev, "Couldn't register an IRQ domain\n");
 			return -ENODEV;
 		}
@@ -550,12 +557,6 @@ static int davinci_gpio_irq_setup(struct platform_device *pdev)
 	 * Or, AINTC can handle IRQs for banks of 16 GPIO IRQs, which we
 	 * then chain through our own handler.
 	 */
-	irqdata = devm_kzalloc_objs(dev, *irqdata,
-				    DIV_ROUND_UP(ngpio, 16));
-	if (!irqdata) {
-		irq_domain_remove(chips->irq_domain);
-		return -ENOMEM;
-	}
 
 	for (gpio = 0, bank = 0; gpio < ngpio; bank++, gpio += 16) {
 		/* disabled by default, enabled only as needed
@@ -591,6 +592,24 @@ static int davinci_gpio_irq_setup(struct platform_device *pdev)
 	return 0;
 }
 
+static void davinci_gpio_remove(struct platform_device *pdev)
+{
+	struct davinci_gpio_controller *chips = platform_get_drvdata(pdev);
+	unsigned int i;
+
+	if (chips->irq_domain) {
+		for (i = 0; i < DIV_ROUND_UP(chips->chip.ngpio, 16); i++)
+			irq_set_chained_handler_and_data(chips->irqs[i], NULL, NULL);
+	}
+
+	gpiochip_remove(&chips->chip);
+	if (chips->irq_domain) {
+		for (i = 0; i < chips->chip.ngpio; i++)
+			irq_dispose_mapping(irq_find_mapping(chips->irq_domain, i));
+		irq_domain_remove(chips->irq_domain);
+	}
+}
+
 static void davinci_gpio_save_context(struct davinci_gpio_controller *chips,
 				      u32 nbank)
 {
@@ -675,6 +694,7 @@ MODULE_DEVICE_TABLE(of, davinci_gpio_ids);
 
 static struct platform_driver davinci_gpio_driver = {
 	.probe		= davinci_gpio_probe,
+	.remove		= davinci_gpio_remove,
 	.driver		= {
 		.name		= "davinci_gpio",
 		.pm = pm_sleep_ptr(&davinci_gpio_dev_pm_ops),
