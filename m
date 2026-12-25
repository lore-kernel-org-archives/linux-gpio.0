Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241393;
	b=ynPblbscok8Zuc425qwZC1T5XT6Z2cFcqQz4TFLloO9+nEtiEdM4MBcozWNWM0UkB8wU
	 t9bwCYA7QLmXBYl7YBJARcuRLvtWyxnKtpFaVIhjuTUDaryycv2MIZDZkud1/PlpVyNyg
	 BgFC0ticiV++RgsY/vG/He8pso86UlFC3BfbsBBxtBOgcmdc2dmSnNym7Ecoz/Ix9BoaF
	 7lVYXfA/YHok+L4ugxPKgTKvug/0Fi35M/bZ+O+MiA45RvIZg5F+g8i5ssuA+Qk6k+DVC
	 WVAcrHyEZ4OCSUPR9atJfxxY+a9Erj8JKZSZ6f61MRTfmDG6swBub6PfnuubqIzxwCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4QCPv16l3ZbfjmQdw029auaRC6siEh8e2HTpe3uOT0Q=;
	b=G9UhOzMZQaZ/Ir8Kz+33n4SUbld0D+BUvoWT4A7rdhnlPV0X+QuN0E98y6rN27L441KA
	 8ehsbgn3ii0v12q6e7oakpC1PavTsVp4B1lddMp5b8HyYMhxeGbJQkcF+z0G6EVgcQXXF
	 VmeWweSJBS+xguMHEIO0m4XTX1RhP7Mk8agvTA4tgrVqz4iwVenhxzzZMoaZqaJvBLxER
	 4Q91n3CDXU7SNzRLYK9ZGys0peocQGMU3Uodh61zjwImmLRdiTS6+GZSeXSSkBsHLHbS1
	 d6BFAsnX2rLlX5GaOBUCEg/jF1wJ9+FyF868JPQ2PqmSMWiUF1FWVb1/aJLzYfXncJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OLPUMxPd;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 960BD606A323
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 23:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 960BD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OLPUMxPd
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f71330bc20so33956025ad.0
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 15:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241392; x=1798846192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4QCPv16l3ZbfjmQdw029auaRC6siEh8e2HTpe3uOT0Q=;
        b=OLPUMxPdCzh80XpFD4bqx+m2CL/R/vKsO3Ox+8WMtJCX+rAeoY8aokRX4l2YI1q1NU
         HpsL95AJaMrZLZpbmvgK2m9a758lGz8f6UJyIzbA7yhRexPmH/12Om+C7LZz/a1qZLJi
         UBblPBy0k6bqBNvn+vVqIaihg+WvQFe3bZQ8GdL+AWxguFwCOkPFcyKyGRkPNLyak6NH
         EBnX/N2h7mFpXuM7H3KEqvkT6JobcfBVzdtzhbt8dhN0ANWeuiN47UsOIMc4uyNl0ZJT
         Bo+3nZljbVjR6BQ419luVzQMHpE603xxl/zvJS/+e8ovKUodDkgTp+CmII2aOW78YHai
         iL/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241392; x=1798846192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4QCPv16l3ZbfjmQdw029auaRC6siEh8e2HTpe3uOT0Q=;
        b=X67i8O15pUXrztqPsczC5Lk49nDneDPX59xROidTcFhffoEtzkuu0/Pgiqzvz6AHL+
         usFX+qYdLlRcgdFOY9OMHGtWChO09LBXj2yC8Yj4C5YoVHrxqGaU83F0lLuTrdNDNbqK
         udqvW9MTuteapniWZgASVjqjKwYFD2Ux3ELTy2+cnOHleXZ/7nzrlWjm4SPpYY35zAzG
         /DEH4zQccmefYj0jv1xPO7aALf/ZKBCj1hrZOtaMNhomedrzcof5Jvng6CNU09vgCY23
         ymZ4Xp9yoImxRn6fqmUdDGfZxoxNAzOOqdPQzNN2BkGB71DLvroSO2GhG/EsO9fbaNU6
         tJQw==
X-Gm-Message-State: AB4q+uFD4U7ENxv0nrE2Yr5Cqz3im7b7LpFSmxMSv3KEd0jiaqqP4qYn
	NlWbrp/wJ604AROCGObrPz9Bg4pyiCprlwZFPw52e2Z3jLnt8yIszoo+S9QLIg==
X-Gm-Gg: AZFdTZefYh4Sk3lGQrcjz6R1ENyCpMfpm7+/kgtXp1yYitt33gQw/kM1FNAF8Jt5NX9
	4qYlU2xHT8YB+fAnGaxVRGDSzkDGA1knaGcs4+pi7A2/Ihu1leRPzG4W6ns91JPW+q7EgDyjqTJ
	v/xiz0F0HPeE+X+VfP4buBblvmG2paG5aB7hjyFu4uUvoI2A7Ppttrr5R7ew6mQAMt9uQqVp61U
	jkbve60eAZwsYQTzLLth3pI8t8jRxjJyf9tZ/RmJQTnqDUqNAXNIRjgzsh5pofKNGjCUqV4tl3E
	E2WBgwWlnmKrh6f05JwF1I8QZRM8djZoW1wdNr0pFV8RoCP6Lk2+gN3s9U66TfZYUvhaGAZxjwQ
	pHGKSB8p2DauCt3jdZaubd+tLkWEJs/ghNtDTfrw+1scahy1OrekUWmWAs3wYIm7wyhctQP8ubW
	3Vf66m0SUojoWuz5A3G71uSK3xNwo7F7j8vZgBXoiT+OsaRdLuTWhk5mXZfGaG9VfHdSGG3eUQM
	EMJB5c+sdPHaNvSHLtTh9ro7VI3YK6ma05ZGrXk/aVL0mh02DPVWPbDgYn9BVXtZsst2vNaiRxq
	wJ3YJjlFGVwPhAMdcQptHGG2JwuYI2TqMlmRxdrM0cBQR8uAm33qReBTjPOy9a4e4FXs3LkE/0+
	16K7BgMz8usbyWyar7NEJracymE2JrcrMNelzdZm9E5QnKdYicSIQwuBP20YpFFm/gTZBAzFmHF
	8hFFIK2Dn09x5Elf6DYaD53uqNb7ExMQL2+noAWX8SczL5tameQ0taj05O0kg=
X-Received: by 2002:a17:902:f606:b0:2f7:5605:4f17 with SMTP id d9443c01a7336-2f7723488c1mr111051795ad.30.1798241392056;
        Fri, 25 Dec 2026 15:29:52 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52d22fsm137224075ad.75.2026.12.25.15.29.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:29:50 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v4 1/4] gpio: mvebu: remove the IRQ domain after the gpiochip
Date: Fri, 25 Dec 2026 15:29:35 -0800
Message-ID: <20261225232938.746244-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225232938.746244-1-rosenp@gmail.com>
References: <20261225232938.746244-1-rosenp@gmail.com>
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

Probe registers the gpiochip, with ->to_irq() already set, before it
creates the IRQ domain. A consumer that looks up a GPIO interrupt in
between gets irq_create_mapping() called with a NULL domain, which
falls back to the default domain and fails. On unbind the devm actions
run in reverse, so the domain and the bank handlers are torn down while
the gpiochip is still registered, and ->to_irq() then passes the freed
domain to irq_create_mapping().

Register the devm action that removes the domain before the gpiochip,
so that it runs after the gpiochip is removed. The domain itself is
still set up last, so a probe deferral from the gpiochip registration
(pinctrl gpio-ranges) or from mvebu_pwm_probe() never tears down a
domain that consumers could already use. Build it in a local and
publish it in mvchip->domain only once its generic chips are set up;
until then ->to_irq() returns -EPROBE_DEFER, and the devm action does
nothing. Remove the domain directly if allocating the generic chips
fails, as the action no longer sees it then.

Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoCs")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 47 +++++++++++++++++++++++++++++----------
 1 file changed, 35 insertions(+), 12 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index cda84338e1ee..93ede44b16d3 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -396,8 +396,14 @@ static int mvebu_gpio_get_direction(struct gpio_chip *chip, unsigned int pin)
 static int mvebu_gpio_to_irq(struct gpio_chip *chip, unsigned int pin)
 {
 	struct mvebu_gpio_chip *mvchip = gpiochip_get_data(chip);
+	struct irq_domain *domain;
+
+	/* Pairs with smp_store_release() in mvebu_gpio_probe(). */
+	domain = smp_load_acquire(&mvchip->domain);
+	if (!domain)
+		return -EPROBE_DEFER;
 
-	return irq_create_mapping(mvchip->domain, pin);
+	return irq_create_mapping(domain, pin);
 }
 
 /*
@@ -1237,7 +1243,11 @@ static int mvebu_gpio_probe_syscon(struct platform_device *pdev,
 
 static void mvebu_gpio_remove_irq_domain(void *data)
 {
-	struct irq_domain *domain = data;
+	struct mvebu_gpio_chip *mvchip = data;
+	struct irq_domain *domain = mvchip->domain;
+
+	if (!domain)
+		return;
 
 	irq_domain_remove_generic_chips(domain);
 	irq_domain_remove(domain);
@@ -1247,6 +1257,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 {
 	struct mvebu_gpio_chip *mvchip;
 	struct device_node *np = pdev->dev.of_node;
+	struct irq_domain *domain;
 	struct irq_chip_generic *gc;
 	struct irq_chip_type *ct;
 	unsigned int ngpios;
@@ -1353,6 +1364,19 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 		BUG();
 	}
 
+	/*
+	 * The IRQ domain is set up after the gpiochip is registered, but has
+	 * to be torn down after the gpiochip is removed, as removing the
+	 * gpiochip frees the interrupts of its lines through ->to_irq().
+	 */
+	if (have_irqs) {
+		err = devm_add_action_or_reset(&pdev->dev,
+					       mvebu_gpio_remove_irq_domain,
+					       mvchip);
+		if (err)
+			return err;
+	}
+
 	err = devm_gpiochip_add_data(&pdev->dev, &mvchip->chip, mvchip);
 	if (err)
 		return dev_err_probe(&pdev->dev, err,
@@ -1369,25 +1393,21 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	if (!have_irqs)
 		return 0;
 
-	mvchip->domain = irq_domain_create_linear(dev_fwnode(&pdev->dev), ngpios,
-						  &irq_generic_chip_ops, NULL);
-	if (!mvchip->domain) {
+	domain = irq_domain_create_linear(dev_fwnode(&pdev->dev), ngpios,
+					  &irq_generic_chip_ops, NULL);
+	if (!domain) {
 		dev_err(&pdev->dev, "couldn't allocate irq domain %s (DT).\n",
 			mvchip->chip.label);
 		return -ENODEV;
 	}
 
-	err = devm_add_action_or_reset(&pdev->dev, mvebu_gpio_remove_irq_domain,
-				       mvchip->domain);
-	if (err)
-		return err;
-
 	err = irq_alloc_domain_generic_chips(
-	    mvchip->domain, ngpios, 2, np->name, handle_level_irq,
+	    domain, ngpios, 2, np->name, handle_level_irq,
 	    IRQ_NOREQUEST | IRQ_NOPROBE | IRQ_LEVEL, 0, IRQ_GC_INIT_NESTED_LOCK);
 	if (err) {
 		dev_err(&pdev->dev, "couldn't allocate irq chips %s (DT).\n",
 			mvchip->chip.label);
+		irq_domain_remove(domain);
 		return err;
 	}
 
@@ -1395,7 +1415,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	 * NOTE: The common accessors cannot be used because of the percpu
 	 * access to the mask registers
 	 */
-	gc = irq_get_domain_generic_chip(mvchip->domain, 0);
+	gc = irq_get_domain_generic_chip(domain, 0);
 	gc->private = mvchip;
 	ct = &gc->chip_types[0];
 	ct->type = IRQ_TYPE_LEVEL_MASK;
@@ -1417,6 +1437,9 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	ct->handler = handle_edge_irq;
 	ct->chip.name = mvchip->chip.label;
 
+	/* Let ->to_irq() and the teardown see the domain only now. */
+	smp_store_release(&mvchip->domain, domain);
+
 	/*
 	 * Setup the interrupt handlers. Each chip can have up to 4
 	 * interrupt handlers, with each handler dealing with 8 GPIO
-- 
2.98.0

