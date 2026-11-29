Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945670;
	b=qhMN6oSo541kdZapLgXHV5Q9oz5N54TiUCQ85y0Vpi87Lo8dLY317olNWWN2mzxeOrCp
	 doP49Vh4YJMTPL8+/L11ZGbdDWwWCMHiXrDdzRrUsayQxZeZ+JwaAYJTXZi1s0ROyZ14z
	 KVM6T/6PHvEiNsKcIlAss7kDTqs17M9zRoi28bwLdg67fsREeCiNQyjpwleLd8EOE6v3m
	 mFMtEfMjiVePhNNZNhjaKZCO20dCAFbrYp1bPFtnk7SKYBpT9ZeeyvsHbyWps9ILTTlUM
	 uxtyEuILVmNOHCjHL2Lf0jiq7vMm1tAyKay9Y14UGHT+ALab3ZoVO9D6zQpShEEKIdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945670;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=3aADoBbWscmd4GDv0myH6/ANxSFnbcpkUxDujNKC5fc=;
	b=xMvGU2Q+KdKAPutXzjhGVbcqRPeFBit2Bs78FPdyK+Jr9tqagcnVjBG1oLyqy93gLygr
	 Zha5FF+zC1ORrMeZkAOV6RTB5z2DF1hT4U8RgenWEKHyKwkFPK+kD4js6nYUa8ZLH7QE8
	 vxSm0pP5Tmyg4aaUDhNoTYyxc8W6LhlsqUZ6vaTaDnOmbt8ZnQI+4xnuqC97mUSacaapO
	 Hg2mZN/kDufsvoAFg5L1RHLRI/dKgjVm+n0DexUfi+yXat8Vfs/LfMF5oyw4nr38e2EGo
	 pSTIV7ZGlbwMDglPUDMepi/cAxehWRrmao4NmKEKZJHhGQ8ikH0EfdM+AfLSgHFw+hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=STqcuYLr;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 370DB606A325
	for <linux-gpio@vger.kernel.org>; Sun, 29 Nov 2026 09:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 370DB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=STqcuYLr
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566121f95;
	Sun, 29 Nov 2026 17:47:40 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: robert.jarzmik@free.fr,
	linusw@kernel.org,
	brgl@kernel.org,
	haojian.zhuang@gmail.com,
	arnd@arndb.de
Cc: linux-gpio@vger.kernel.org,
	liguangshuo@mail.sdu.edu.cn
Subject: [PATCH] gpio: pxa: Publish the legacy IRQ domain after GPIO setup succeeds
Date: Sun, 29 Nov 2026 17:47:39 +0800
Message-Id: <20261129094739.1691742-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa226b4007703a2kunmbbe76da13ff269
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTB9JVkxLHktLTEJMGk5KHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=STqcuYLrqZOuEhAXvQX1r9f8fN2KiV+AgUz6LkS9LkVx+BzS7CSkGjRJnOTskeXYK8Xk+RL8V3HO/CMV0eZynkX0BsOtF4PjcCA2D/aTuIXJhBQqPYhCtiT6GPde8RpiL19YKDgRw56KoUYvIcaIE8xMUzmGYhI/+bikyDFhZxU=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=3aADoBbWscmd4GDv0myH6/ANxSFnbcpkUxDujNKC5fc=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Probe errors and manual unbind can leave the legacy IRQ domain pointing
to the old GPIO controller.
Avoid leaving the IRQ domain behind on probe errors by creating it after
the last fallible GPIO setup step. Defer GPIO-to-IRQ lookups until then
and keep the built-in system GPIO controller bound once its IRQ and
syscore users are active.

This issue was found by our static analysis tool under development.

Fixes: 7a4d5079baf2 ("gpio: pxa: parse gpio from DTS file")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/gpio/gpio-pxa.c | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/drivers/gpio/gpio-pxa.c b/drivers/gpio/gpio-pxa.c
index 17e95ee4fef6..1689a05da6c9 100644
--- a/drivers/gpio/gpio-pxa.c
+++ b/drivers/gpio/gpio-pxa.c
@@ -248,8 +248,15 @@ static bool pxa_gpio_has_pinctrl(void)
 static int pxa_gpio_to_irq(struct gpio_chip *chip, unsigned offset)
 {
 	struct pxa_gpio_chip *pchip = chip_to_pxachip(chip);
+	struct irq_domain *domain;
 
-	return irq_find_mapping(pchip->irqdomain, offset);
+	/* The GPIO chip is visible before the legacy domain is initialized. */
+	domain = smp_load_acquire(&pchip->irqdomain);
+
+	if (!domain)
+		return -EPROBE_DEFER;
+
+	return irq_find_mapping(domain, offset);
 }
 
 static int pxa_gpio_direction_input(struct gpio_chip *chip, unsigned offset)
@@ -370,7 +377,7 @@ static int pxa_init_gpio_chip(struct pxa_gpio_chip *pchip, int ngpio, void __iom
 		bank->regbase = regbase + BANK_OFF(i);
 	}
 
-	return gpiochip_add_data(&pchip->chip, pchip);
+	return devm_gpiochip_add_data(pchip->dev, &pchip->chip, pchip);
 }
 
 /* Update only those GRERx and GFERx edge detection register bits if those
@@ -612,6 +619,7 @@ static int pxa_gpio_probe(struct platform_device *pdev)
 	struct pxa_gpio_bank *c;
 	struct clk *clk;
 	struct pxa_gpio_platform_data *info;
+	struct irq_domain *domain;
 	void __iomem *gpio_reg_base;
 	int gpio, ret;
 	int irq0 = 0, irq1 = 0, irq_mux;
@@ -637,11 +645,6 @@ static int pxa_gpio_probe(struct platform_device *pdev)
 	if (!pxa_last_gpio)
 		return -EINVAL;
 
-	pchip->irqdomain = irq_domain_create_legacy(dev_fwnode(&pdev->dev), pxa_last_gpio + 1,
-						    irq_base, 0, &pxa_irq_domain_ops, pchip);
-	if (!pchip->irqdomain)
-		return -ENOMEM;
-
 	irq0 = platform_get_irq_byname_optional(pdev, "gpio0");
 	irq1 = platform_get_irq_byname_optional(pdev, "gpio1");
 	irq_mux = platform_get_irq_byname(pdev, "gpio_mux");
@@ -668,6 +671,13 @@ static int pxa_gpio_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	domain = irq_domain_create_legacy(dev_fwnode(&pdev->dev), pxa_last_gpio + 1,
+					  irq_base, 0, &pxa_irq_domain_ops, pchip);
+	if (!domain)
+		return -ENOMEM;
+	/* Publish the fully initialized domain to concurrent GPIO-to-IRQ lookups. */
+	smp_store_release(&pchip->irqdomain, domain);
+
 	/* clear all GPIO edge detects */
 	for_each_gpio_bank(gpio, c, pchip) {
 		writel_relaxed(0, c->regbase + GFER_OFFSET);
@@ -722,6 +732,7 @@ static struct platform_driver pxa_gpio_driver = {
 	.probe		= pxa_gpio_probe,
 	.driver		= {
 		.name	= "pxa-gpio",
+		.suppress_bind_attrs = true,
 		.of_match_table = of_match_ptr(pxa_gpio_dt_ids),
 	},
 	.id_table	= gpio_id_table,

base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
-- 
2.43.0

