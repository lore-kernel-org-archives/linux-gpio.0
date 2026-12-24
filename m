Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091001;
	b=UevL8Afxs8/ZbD7K7yTt57qe2hr3toF44CY+swJ7r022QfzMMg+bvNaL5CCPKlGWPPyc
	 +Ck4XiEWTVNEMB1demPgq5aWe9JPQzAWcFL5iJ3LQ3SIAs9yJFnmOwfdkWoiHlmzM98mA
	 dJUaYZDvGIo9Xm2iCnAap4ne1a5xtvTLozVAiwzLeR+6MD7h3Y/Dbr/LBoWwCrPHR/s5j
	 dgX9C3l/H8vdRKCKw0e+TCUVGmM510oNDLgStm82rQ1g7MV+LdzGeDaywxy7XsnnV6mGm
	 FJDtyRvsW4vwFXB+WE1ouGyFmzi+8O4jKm19VVj/DE9CmN+DPnXqanFe/a8aJMh6EYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rz3Ij52SPDNqyoNaFnOVLMCpptTnhb/ckDrLnPpjP6w=;
	b=Pmqi33tOPjy9LZkXTre54kfqivMlxjdcOm4Ldv6eFQ7gYYROILE8TOTKXBvjlUrHlHpB
	 jXADj4+aHoDpIH6BLT/G0CC62a+fuVvXzdnWs3rJn9PmdQWWfaIO3Em9KvmSzYBJAmkN8
	 6mayK3tshuPHNc2/6SzD7Nw9Sa/vZhfL7Na3Ls+K3qFXaFCwY7GYOcQtgc4ZwmYhpKhHT
	 5Tzy/KW5ANffMB6cezn0dIhPlb31sG2QWVzlurKj7TGxt04DZB127I3N6SPh43iDmxI6v
	 huLq9hS+AKgFJvasN1dGwkoJ+r8YEf8y0Z0HKY0YZkQw95f0mHk+kyjOopO4jpQ2PdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oM4JGDht;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BCECB606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 05:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCECB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oM4JGDht
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-89d6bd67045so1314097b3a.0
        for <linux-gpio@vger.kernel.org>; Wed, 23 Dec 2026 21:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798091000; x=1798695800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rz3Ij52SPDNqyoNaFnOVLMCpptTnhb/ckDrLnPpjP6w=;
        b=oM4JGDhtYzdRiN83WBZHzDsjhSenOEWBXPkg5zQQoTeaDkKamrz+JIRDoaYTAaOc21
         8kHRfeZnRJw2KfrCpZI9S6hMVkfrBm03OOpULoFEGEaHxMsqYtZXSVN3w3qTgC7zhgYV
         Gu/LsIlrs7/yIzQ/WAxvVTHPHuBR35VaLMHcO0n/15SsIVTeMnaOS2QXWJKyr9zc7VkQ
         mnelPp5/Jp7Ac47n/uetbww8BYWlg5jtGMr+mnjhAFysAguy8NdxKIU9zjTRlP36Sidu
         4Twlxsc8uxMkNnG4jxUztDw/6HC0gmp9OGaN9JaBret7nWK1OUvITM71Rb3QtyoOzh8Z
         rXrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091000; x=1798695800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rz3Ij52SPDNqyoNaFnOVLMCpptTnhb/ckDrLnPpjP6w=;
        b=IkGMvr+zmX5awS4pIpar6OkL9NH6VALH+/0gHriQBqlQn3AEuNR/mcPVR1wT30Sw09
         yY6seTbt/eX9VlmCgNUzw1JmOJM59tKoBbwAxiRMdPFhV4/SRbhglCIJyOS8PjSZSGxC
         ACm2XTS/ByUfH3POtwxJC/dVnnNd4gvCgusK3IVoOoU8u68+LK2YCk2Lk/NMQQihI3ep
         9eN9fp1ZToq3P8dcN5MtLr9Fbw+HxNRj2ieQkBhzcOV1a8/prFRpY3HNTZiLk4N3yRjN
         3gjMZljLU2KiR67E7kRJ7t7rO2NjyO8u6c1erIbrLxskpJGR6IDEXbV4G+8eyL4i4KU3
         tMTw==
X-Gm-Message-State: AB4q+uG23ojUpnwAOcqCn3xFiEr0/OLzPLlcclBjvaP8nJN/PwjQUkY9
	A7mhLheBGPOL/eUhA1m6EPHghbrD7pcgK/D6da/gSr8diRZxMqhfkXC4
X-Gm-Gg: AZFdTZfuyeStbbu8XMl44pffsaauoCg/9WGRCa+LdNFqLhpc+djH0bGDVutrY/xBR2p
	reS8NYRUxh36O0r347n2O3XhBG/cAjGXAMedp5OwNRvZll50SuYIdqTcc98pbK9CJ94HbFnFBio
	BrNq/u8tNyihNlxJ5h0UZ8r9D83LWoOz6Ey53sZad/LMyMvaYZeHnIjzcS63tJzPR4F2rdQ6DsX
	FFvsBpV+seXL8+kU06/iThAmuxWWuU671neMluQc1bHuJ+UqsMPX058fjRnTcRE2npQATAOEZ/8
	LWKeA+DAf9s8/hKzHdktgYGjyxhBhiSbLZ74sgS3SUnUFeffl1aKOXGXDR5VtGgiFae9o0YMzGN
	e5jgLdJib09VG8jsMm5wokHCqfMeV7IKWx6pcT9S0k00pMG/FcSTPzZsNfTTZAE+qMTCTxIwj6D
	NePGbjbAQyoRVpqdyrMW+60VBmgUkA7ZuqSfy/Tmx2LFLnBOrVZMqXvdS4ikZ1+84fzOETdjYUV
	g8pzaCZeu7qw18rtU+qYl2KSc4NNobg+5FD6ISzCfnWdK2bU8pOO+Cz0y6i1MC8lp1Y7sqyFT/c
	2Yh+GXH7lhd/zbskDCCl7iO6W7E4Yf0Uuia4zLTILUzutELj8fBTz83WeSfzwlkcFt7GAW4PZIk
	ZsLaKH7CiFmS06oxTOjCcHNcni6xHUGLKkxVhkjDPs2RaYaJ3wQsG3tx53tH9M6iUKD2P3BEQcH
	Uu7wymkXRsQsNXR79qfdc3XWEaGWw/C3pjhv2FTDKBOF8c1wAm5zk8a6HmswDj9fKo0KDNvcT3Z
	+aUjK8Z
X-Received: by 2002:a05:6a00:2e10:b0:8e0:ff80:915c with SMTP id d2e1a72fcca58-8f26ff47438mr5561975b3a.50.1798091000034;
        Wed, 23 Dec 2026 21:43:20 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm12598436b3a.35.2026.12.23.21.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:43:19 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Jason Cooper <jason@lakedaemon.net>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>,
	Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v3 2/4] gpio: mvebu: remove the IRQ domain after the gpiochip
Date: Wed, 23 Dec 2026 21:43:09 -0800
Message-ID: <20261224054311.1173518-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224054311.1173518-1-rosenp@gmail.com>
References: <20261224054311.1173518-1-rosenp@gmail.com>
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
 drivers/gpio/gpio-mvebu.c | 44 +++++++++++++++++++++++++++++----------
 1 file changed, 33 insertions(+), 11 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index ada70d2d15fc..1adbfabac7cb 100644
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
@@ -1287,6 +1293,9 @@ static void mvebu_gpio_remove_irq_domain(void *data)
 	struct irq_domain *domain = mvchip->domain;
 	unsigned int i;
 
+	if (!domain)
+		return;
+
 	for (i = 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
 		if (mvchip->bank_irq[i])
 			irq_set_chained_handler(mvchip->bank_irq[i], NULL);
@@ -1321,6 +1330,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 {
 	struct mvebu_gpio_chip *mvchip;
 	struct device_node *np = pdev->dev.of_node;
+	struct irq_domain *domain;
 	struct irq_chip_generic *gc;
 	struct irq_chip_type *ct;
 	unsigned int ngpios;
@@ -1390,6 +1400,19 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 
 	mvebu_gpio_mask_irqs(mvchip);
 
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
@@ -1406,25 +1429,21 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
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
-				       mvchip);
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
 
@@ -1432,7 +1451,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	 * NOTE: The common accessors cannot be used because of the percpu
 	 * access to the mask registers
 	 */
-	gc = irq_get_domain_generic_chip(mvchip->domain, 0);
+	gc = irq_get_domain_generic_chip(domain, 0);
 	gc->private = mvchip;
 	ct = &gc->chip_types[0];
 	ct->type = IRQ_TYPE_LEVEL_MASK;
@@ -1454,6 +1473,9 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	ct->handler = handle_edge_irq;
 	ct->chip.name = mvchip->chip.label;
 
+	/* Let ->to_irq() and the teardown see the domain only now. */
+	smp_store_release(&mvchip->domain, domain);
+
 	/*
 	 * Setup the interrupt handlers. Each chip can have up to 4
 	 * interrupt handlers, with each handler dealing with 8 GPIO
-- 
2.56.1

