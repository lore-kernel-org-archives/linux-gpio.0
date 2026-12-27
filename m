Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412017;
	b=FY8LSD5z/G74t9SAIM6FTTIKA/nLvMk55MBuqRAKmXKQd5FQmBtTreBD2O/OMdIS5PqM
	 /oXYe8XZnF0n56K64Y1B3SBLan5PTzNss6isk2sm26mJFlN9tdU+jnHWgtR3d9/zsCkMl
	 kYJQVcpJx54Y4lzD17FfZlxqDHVrEoeirRb+TZunqzK3gUfA77cXNbSHJUfe3h+k0gSfn
	 +d0uI7olGq6CX3hi3XM7x6FAT4MppYOX81DJdZJ4ZGnuVVucWPj7MoMNl1FKVLJCZpj3x
	 7d5XJaUh62fu2uam89/Qrf2xeleEAyGyXuh5sNM/MF0hu+g90pDWApJumecGbZUqS+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NB75OgK/WwVLpec38xuR04rgKr+MIaryU3m2aZSfGnE=;
	b=hWnMgs9d/pscquxAzJPGtlNwCCh5Hu8iv8U6HeRIoEYrIjZaZK+EsglvmtZeh99CPjp4
	 zw/GdeANzneeYS6zpLheirS7MXdlPsBDtjsgx2iUVo2YE6xEF4aOdG/YELYZ9gTCjwNNm
	 dR6TEc90AH2X0jmJWiZ25Hqz9alJjS/I9xIKlCYZQrZARFPaL7YXoa/xfZ03krJj+Y2iF
	 i7dLiAmzO2Bok64n7EgNN4m8ZQsTLCSqiQOEMGtBpZjr0P/dluxx3CCGfw6VqAvwE/QBy
	 2aX+KFU7vis+Dxu0rm/G4f64M/FnBUW2klXcx6h6eNDFFxSWExlcmESzTpQZfGBEZHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qy5m2aOE;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D3F59606A31F
	for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 22:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qy5m2aOE
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab8092b33so7435913eec.1
        for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 14:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412016; x=1799016816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NB75OgK/WwVLpec38xuR04rgKr+MIaryU3m2aZSfGnE=;
        b=qy5m2aOERztxbjLw2PyyZAvcVJ7RekHCpDriK18KwmInQq0t9LBSJ69I4VV6zhs0cK
         cqgf/+AqKunSKmXQfMLtoaCdZBP4MGU3yQDztzEgNH6T4MVsB0BHT/QQlhMX1DPOYT7C
         4CHyoRJv67PJwaEYXIjLmnMLnCK27tan/DyYxgkQiiRLJ3zT639KTtlGEMgEANTBooES
         K1LYfxpjSQF+rHmMvn+YsTENgaEJ45gmtEQDxK7i3AmbQJ+Mmy4cLCpgVg3jiz2Hq3Q/
         wnnTKwzwF3t4Ov085Q75iK/qHa4CZlsL7zTr9od9G4047uZSnKIH3Kqrw+TxH8Z4trWb
         ONSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412016; x=1799016816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NB75OgK/WwVLpec38xuR04rgKr+MIaryU3m2aZSfGnE=;
        b=PIJeu1m3gCr6GoBKk4QrjQfxxitxOIltMYIngYpAmzMWv7pX9FgDT9cUBHBf6T4Kf2
         esaeFQAkw128iAN4vuM7Fg1WxMwduzzeYcVY1h29+tuLJqY2V3yAjdRe1Sj4jN0cAmsG
         vgPJJ8lrs+LNTaPcVGZEkvg/gT4xPfx/+1xib1qMj2QfVGpbUmqspsw/hoy0ZIpNozqY
         jFKn4VJbA7ryyqU712eZ/QP1x86nafhQE9tZX57SeI3JPW2l9vuf/C5Z/Vu6epPJkJ+E
         1QCyQP6cvGf3Q6r8EXDfpeM75EV6ArrnJ+1jmR7b/W3io+b2U/u9DpesE+O1sEZMZEvy
         FXtg==
X-Gm-Message-State: AB4q+uFqrN0+/k/AhEosKvpHjBd1pP2YaG8pJnSog9nIdG3IBJKickVq
	SUVPn0bFWFXFcq3rQk8+2ixJetZJs7v6x/yK8G+M2/HzeajaYG3DiO/CLMge+Q==
X-Gm-Gg: AZFdTZdYyYVd7fkKuo4AG0PevZN7Y0SfVdegqCzE5Ww6vpUCaas1tafggsJQws9DB0C
	cbkBUFcOutP+AC60qv8g5GPMCJPAf3nWewHGMCugvjKi8tK7S9nnapGBgbK5529OwmR4ajNSyDh
	8BHC5bfiwYERu4FeR0epT9+L2G3QmqdqRIKxvRhOA0Zs2JqoM/qxHMYy957crg14bT12h00O+2m
	de9+1iWoCueBQMq0YYBRPVCcMFw0bEzQe/NedC2dQl5U8j1bhH7JfRTTeyjkeBx4uGER++tgLB/
	oPsNML8Yv82COhbZ97qlgmWoFbF0eFGldhlbpINBPGbD+6TU49Xwj/4PEl7rCaCqFUyLFkuBI0/
	7TcrDEanR+U2Cu9vs74W4Y3FVpr51snywyAzCrbO8WtTmgefa3nGsKBlm8hSnBHn5ZMBBhwhHET
	E67irxePH4+Lg3DwZode33mYvL92MSP2jQuqGxD/pYgJlzCa+3imkX4z3PKM4zTgykEW/DMxTi8
	DdnQRVb3Ba0tjhXOGwFO7eBvBLGtRYG/lMThI074QbkxK9wg0eAOmqGd+I1N25Qx9tG1t+fuhB/
	ozn8f2zP5wavdwSX5I3AyZ/uwD9bSxyatFBbjrmSfzlVsc3jL07nqt3PJh8dqDtuNd5hDGIpxXQ
	Ta5wgem8s3hUXlF4kFq553P/dBv77evmRxba8Mzg8jP2WsyG8uL3cyYP0ktVm9EA4mv6Vq+OGfY
	xclvMbe9zsT9ONBadGDKEDBz9AUW4tzFAMKkzTPSqkWK6EVMOvHV0OzuEuwpFT
X-Received: by 2002:a05:693c:a8cb:10b0:38d:2baa:fd58 with SMTP id 5a478bee46e88-38d2baaff7emr9231605eec.26.1798412016016;
        Sun, 27 Dec 2026 14:53:36 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm20955804eec.6.2026.12.27.14.53.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:53:35 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Jason Cooper <jason@lakedaemon.net>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>,
	Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v5 1/4] gpio: mvebu: remove the IRQ domain after the gpiochip
Date: Sun, 27 Dec 2026 14:53:26 -0800
Message-ID: <20261227225329.55358-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227225329.55358-1-rosenp@gmail.com>
References: <20261227225329.55358-1-rosenp@gmail.com>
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
run in reverse, so the domain is removed while the gpiochip is still
registered, and ->to_irq() then passes the freed domain to
irq_create_mapping().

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
Fixes: 644ee70267a9 ("gpio: mvebu: fix irq domain leak")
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

