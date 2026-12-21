Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895066;
	b=SG7mBFwtTq+q2SaG4EiFEqdyupXRERAlRbCc3hrNHEdXR+vQTC2nakPTwC2EyRS9kHp6
	 qaFyihdwk6ZVt7mlVkabWwk+iR3UFlXGnp4GHIFGEbYiwsw1PWFR+58JJ+GTm+dM7phRs
	 jOCYRnef+rCU3GeI9gmcZh5mISmiKkgvfDIs0tvkcE9HYgAKHnsVJIoPY1btJZYL+CyOg
	 KyuzWS6eiUT1gCzSFl+CIsndJ/GxLzE+uu3UMqnduCksdfRifapL9Dq5vREekIOcfnUnB
	 qxtBnFPeQNiZOZ3h12cfB9HP39FjVfj2q0XcBH2Cv6VGFBzvX1coXg5EHLQ4U6Rzifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Bz+4x82rwKxEizUyvguY20nxmIhS9oFQz4gEEtq8SEw=;
	b=ITDPNiOpjrzloWCAgMLHbUZI06uovHJilyT1SMi7QyhJskyVSqgoehOF9EKOwCrg2Sff
	 ntdB0JVR2Z15i8ItkF27JCC/pdd9yT1/FmwV87RIvFmpaY/F3K+xv4ObCV4LIag9EC8FZ
	 029IduR7tOnhgbIgRs/BeiGPGgQuKoiB6WYFF935qOmVTq4j5QMq79Q5P/DH0Xk6S5U0W
	 BhHL5OTrbFB/MlRgBCJtnAbyKMXstcGYSsOdOBp+1zG7qIeNL1tfwV1d1FQUCpOMFUGqr
	 xvm3pd/37KYr0s50ZZyjBaZ5oIy0MRTUcoQVKaEgotxxHD9qD8x9XXPLTL7wp/JkfRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duvX4yEH;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 47D7B606A31A
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 23:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47D7B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duvX4yEH
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso95902a91.2
        for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 15:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895066; x=1798499866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bz+4x82rwKxEizUyvguY20nxmIhS9oFQz4gEEtq8SEw=;
        b=duvX4yEHdCi7RHplIyMr4GYxq6XyZcaQnkQ5aSy7ARqq9vwixGD05pLpxZhV2DHks7
         5ZigoTbUfQPDdScVZdKg2zWOQCZFIt0VJrs/FlwwXNlREG0apx1MU6a7rzH+AcUNy/KH
         4D9AFl+dnSXuVr9v2C9FTUoZY/rdx2VlVidgcghn/VKkHhX6bpWoacfGMBA37PGH27V/
         8vcCnZDfwjHdu/kL02YV1VPowyFCUOt2LO57fYIMz8kmZQAjI91FB00XCPkdA858SXVR
         Q7c6Pb56WncxN+BqOi3koD+L5fQHN5DWHDWDOF9aO/2R4Q19L9C2/sftf2diP33/f/4K
         6qNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895066; x=1798499866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bz+4x82rwKxEizUyvguY20nxmIhS9oFQz4gEEtq8SEw=;
        b=s5AXoUz6EijyXytrvwDvRqV1CtX5t1bSorsaQN8O9pFjThi4kwOZS8oJMggyH+JiSC
         xs/HaTfE6KhccvaVDeiSVhoIBWhvw50Q+ho/v8OJf++hq8zFyRUgbpIdAz5RX86KamRt
         5I1h15n5mZMPYrD8srw/sa2OxSrqKrAF5cF1njGHNnBeZH/bLyTx2c/WiWQ3kVapnlCP
         edPINWIMbaHZV25+ZJ8Y6toAM43MRPimQX1dtVri+gEVouNAkIJe8+4DRVE1+9wdltyK
         tGkaHjYcUr+YBNr2KbZzYrAQZUQ2lIK4qkEToKK+AiB1DIj+4+WmOEQYVgZC/UDSWWpJ
         h0Pw==
X-Gm-Message-State: AB4q+uFN8Hlf6OHVJGUYO9lQVh7Tvz7xV1fM7gPcS1u3IEXhkXkA2jsn
	S+YUeFsC/BgRXF6zslvO77iq/QlIQ3wW41SwrIkU+hicgYb7byQWG7BN
X-Gm-Gg: AZFdTZd5+WL5m6/9MfEJWHJ/242R7jaWDHVodHx60gKNO2ElX01r7bhZxHWnnEyJ5Yp
	bHZivq0XtBImfRCLPhmopDc+6poJc3EghbF0NTS/cLpt5G9tJRBiQSFVYoggnrJ6i0y26y5lvoX
	IkgcZjKmK+N3e5BIkkGd+9ET8rwT0LfETO9zq5Uy2i/NbhIkW4Ga6AJRSmJ6qGjPUQ18Q+SArIZ
	I7P1h9ZxpLylTxataaoC/hMnI1GWsWpfbTS8J4CFIZaJ7/tKQP/2OWDsvj5R3IRcS5qvgVim6vA
	FHPIQPTCYgD4eLmHswZkCgegbdHmT/W/Zf86K5GuPEvU8JfUjF5SFEDZjcfsCpGWnUKRCkBsKUp
	0MigBdswVr4zGxDcCR5oIJhHWEYXYnmJA89wZq+OvJNwOyfFkmpMisVMg39qwy6ixk5cF1GjxWl
	+XOJNcI6oU8psCju1z+Ld8og/dIclzDauzrpDksPcC/H3Yn9KIp2/W19gP9Gwp90Kum6h9tl1AI
	xm9jX4DIh1Dm7Mru908AkrGbh9wx6PPvCYPhuLjTBR5eFNt0k8E9KJLgEhFm8H5voLi4k2aQXsP
	e52lXBqFYItMSBZ130oq2O94qcQxXx2Wkbc9FJKI+FMjyrKDUB5tlYzcaBFZEXPpc8dlJ3ZFSDj
	bwRlzVL8NfNg5/U7VYZUFku/F+h0kive/DRYnPm9d8/k07Arko85S2+nMOomw2Bj53Q1wsbsWta
	Tlw4M2M5WO1pr6FrTpd+WvRyIW9JtLYOyoWe1NPbtXGvDUya8popB2Zn4sf2s=
X-Received: by 2002:a17:90b:1e42:b0:3b9:4b77:d5da with SMTP id 98e67ed59e1d1-3bbbb48d680mr269267a91.13.1797895065575;
        Mon, 21 Dec 2026 15:17:45 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm14406997a91.16.2026.12.21.15.17.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:17:45 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v2 2/3] gpio: mvebu: set up the IRQ domain before registering the gpiochip
Date: Mon, 21 Dec 2026 15:17:33 -0800
Message-ID: <20261221231734.26516-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221231734.26516-1-rosenp@gmail.com>
References: <20261221231734.26516-1-rosenp@gmail.com>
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

Move the IRQ setup into mvebu_gpio_probe_irq() and call it before the
gpiochip is registered. It runs after the interrupts have been masked
and cleared, and depends on nothing the gpiochip registration sets up.

The domain is now visible before mvebu_pwm_probe() runs, and a probe
deferral from there would tear it down under a consumer that already
mapped one of its interrupts. The only deferral there is the clock's,
so return it from probe right after devm_clk_get(), before the domain
is set up.

Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoCs")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 168 ++++++++++++++++++++++----------------
 1 file changed, 97 insertions(+), 71 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index a5d65035b567..7333247e1d1c 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1308,16 +1308,91 @@ static void mvebu_gpio_remove_irq_domain(void *data)
 	irq_domain_remove(domain);
 }
 
-static int mvebu_gpio_probe(struct platform_device *pdev)
+static int mvebu_gpio_probe_irq(struct platform_device *pdev,
+				struct mvebu_gpio_chip *mvchip,
+				unsigned int ngpios)
 {
-	struct mvebu_gpio_chip *mvchip;
-	struct device_node *np = pdev->dev.of_node;
+	struct device *dev = &pdev->dev;
+	struct device_node *np = dev->of_node;
 	struct irq_chip_generic *gc;
 	struct irq_chip_type *ct;
+	int err;
+
+	mvchip->domain = irq_domain_create_linear(dev_fwnode(dev), ngpios,
+						  &irq_generic_chip_ops, NULL);
+	if (!mvchip->domain) {
+		dev_err(dev, "couldn't allocate irq domain %s (DT).\n",
+			mvchip->chip.label);
+		return -ENODEV;
+	}
+
+	err = devm_add_action_or_reset(dev, mvebu_gpio_remove_irq_domain,
+				       mvchip);
+	if (err)
+		return err;
+
+	err = irq_alloc_domain_generic_chips(mvchip->domain, ngpios, 2, np->name,
+					     handle_level_irq,
+					     IRQ_NOREQUEST | IRQ_NOPROBE | IRQ_LEVEL,
+					     0, IRQ_GC_INIT_NESTED_LOCK);
+	if (err) {
+		dev_err(dev, "couldn't allocate irq chips %s (DT).\n",
+			mvchip->chip.label);
+		return err;
+	}
+
+	/*
+	 * NOTE: The common accessors cannot be used because of the percpu
+	 * access to the mask registers.
+	 */
+	gc = irq_get_domain_generic_chip(mvchip->domain, 0);
+	gc->private = mvchip;
+	ct = &gc->chip_types[0];
+	ct->type = IRQ_TYPE_LEVEL_MASK;
+	ct->chip.irq_mask = mvebu_gpio_level_irq_mask;
+	ct->chip.irq_unmask = mvebu_gpio_level_irq_unmask;
+	ct->chip.irq_set_type = mvebu_gpio_irq_set_type;
+	ct->chip.irq_set_wake = mvebu_gpio_set_wake_irq;
+	ct->chip.flags = IRQCHIP_SET_TYPE_MASKED | IRQCHIP_MASK_ON_SUSPEND;
+	ct->chip.name = mvchip->chip.label;
+
+	ct = &gc->chip_types[1];
+	ct->type = IRQ_TYPE_EDGE_BOTH;
+	ct->chip.irq_ack = mvebu_gpio_irq_ack;
+	ct->chip.irq_mask = mvebu_gpio_edge_irq_mask;
+	ct->chip.irq_unmask = mvebu_gpio_edge_irq_unmask;
+	ct->chip.irq_set_type = mvebu_gpio_irq_set_type;
+	ct->chip.irq_set_wake = mvebu_gpio_set_wake_irq;
+	ct->chip.flags = IRQCHIP_SET_TYPE_MASKED | IRQCHIP_MASK_ON_SUSPEND;
+	ct->handler = handle_edge_irq;
+	ct->chip.name = mvchip->chip.label;
+
+	/*
+	 * Setup the interrupt handlers. Each chip can have up to 4
+	 * interrupt handlers, with each handler dealing with 8 GPIO
+	 * pins.
+	 */
+	for (unsigned int i = 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
+		int irq;
+
+		irq = platform_get_irq_optional(pdev, i);
+		if (irq < 0)
+			continue;
+		irq_set_chained_handler_and_data(irq, mvebu_gpio_irq_handler,
+						 mvchip);
+		mvchip->bank_irq[i] = irq;
+	}
+
+	return 0;
+}
+
+static int mvebu_gpio_probe(struct platform_device *pdev)
+{
+	struct mvebu_gpio_chip *mvchip;
 	unsigned int ngpios;
 	bool have_irqs;
 	int soc_variant;
-	int i, id;
+	int id;
 	int err;
 
 	soc_variant = (unsigned long)device_get_match_data(&pdev->dev);
@@ -1350,6 +1425,13 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	}
 
 	mvchip->clk = devm_clk_get(&pdev->dev, NULL);
+	/*
+	 * The PWM needs the clock, so defer now rather than from
+	 * mvebu_pwm_probe(), once the IRQ domain is already set up.
+	 */
+	if (PTR_ERR(mvchip->clk) == -EPROBE_DEFER)
+		return dev_err_probe(&pdev->dev, -EPROBE_DEFER,
+				     "failed to get clock\n");
 	/* Not all SoCs require a clock.*/
 	if (!IS_ERR(mvchip->clk))
 		clk_prepare_enable(mvchip->clk);
@@ -1381,6 +1463,17 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 
 	mvebu_gpio_mask_irqs(mvchip);
 
+	/*
+	 * Set up the IRQ domain before the gpiochip is registered, so that
+	 * ->to_irq() never sees it missing, and the gpiochip is removed
+	 * before the domain on unbind.
+	 */
+	if (have_irqs) {
+		err = mvebu_gpio_probe_irq(pdev, mvchip, ngpios);
+		if (err)
+			return err;
+	}
+
 	err = devm_gpiochip_add_data(&pdev->dev, &mvchip->chip, mvchip);
 	if (err)
 		return dev_err_probe(&pdev->dev, err,
@@ -1393,73 +1486,6 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 			return err;
 	}
 
-	/* Some gpio controllers do not provide irq support */
-	if (!have_irqs)
-		return 0;
-
-	mvchip->domain = irq_domain_create_linear(dev_fwnode(&pdev->dev), ngpios,
-						  &irq_generic_chip_ops, NULL);
-	if (!mvchip->domain) {
-		dev_err(&pdev->dev, "couldn't allocate irq domain %s (DT).\n",
-			mvchip->chip.label);
-		return -ENODEV;
-	}
-
-	err = devm_add_action_or_reset(&pdev->dev, mvebu_gpio_remove_irq_domain,
-				       mvchip);
-	if (err)
-		return err;
-
-	err = irq_alloc_domain_generic_chips(
-	    mvchip->domain, ngpios, 2, np->name, handle_level_irq,
-	    IRQ_NOREQUEST | IRQ_NOPROBE | IRQ_LEVEL, 0, IRQ_GC_INIT_NESTED_LOCK);
-	if (err) {
-		dev_err(&pdev->dev, "couldn't allocate irq chips %s (DT).\n",
-			mvchip->chip.label);
-		return err;
-	}
-
-	/*
-	 * NOTE: The common accessors cannot be used because of the percpu
-	 * access to the mask registers
-	 */
-	gc = irq_get_domain_generic_chip(mvchip->domain, 0);
-	gc->private = mvchip;
-	ct = &gc->chip_types[0];
-	ct->type = IRQ_TYPE_LEVEL_MASK;
-	ct->chip.irq_mask = mvebu_gpio_level_irq_mask;
-	ct->chip.irq_unmask = mvebu_gpio_level_irq_unmask;
-	ct->chip.irq_set_type = mvebu_gpio_irq_set_type;
-	ct->chip.irq_set_wake = mvebu_gpio_set_wake_irq;
-	ct->chip.flags = IRQCHIP_SET_TYPE_MASKED | IRQCHIP_MASK_ON_SUSPEND;
-	ct->chip.name = mvchip->chip.label;
-
-	ct = &gc->chip_types[1];
-	ct->type = IRQ_TYPE_EDGE_BOTH;
-	ct->chip.irq_ack = mvebu_gpio_irq_ack;
-	ct->chip.irq_mask = mvebu_gpio_edge_irq_mask;
-	ct->chip.irq_unmask = mvebu_gpio_edge_irq_unmask;
-	ct->chip.irq_set_type = mvebu_gpio_irq_set_type;
-	ct->chip.irq_set_wake = mvebu_gpio_set_wake_irq;
-	ct->chip.flags = IRQCHIP_SET_TYPE_MASKED | IRQCHIP_MASK_ON_SUSPEND;
-	ct->handler = handle_edge_irq;
-	ct->chip.name = mvchip->chip.label;
-
-	/*
-	 * Setup the interrupt handlers. Each chip can have up to 4
-	 * interrupt handlers, with each handler dealing with 8 GPIO
-	 * pins.
-	 */
-	for (i = 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
-		int irq = platform_get_irq_optional(pdev, i);
-
-		if (irq < 0)
-			continue;
-		irq_set_chained_handler_and_data(irq, mvebu_gpio_irq_handler,
-						 mvchip);
-		mvchip->bank_irq[i] = irq;
-	}
-
 	return 0;
 }
 
-- 
2.56.1

