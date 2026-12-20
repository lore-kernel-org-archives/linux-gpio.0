Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806519;
	b=4d4mccjmAgk3o6p+kes8NZtykpmvliW4KeKBK5ul7vpoNJmdHUg6/n1HP+rwPw51wriZ
	 CsLkbc71Y0JlhjqqkJ4JcS89mjTNQ4TQTIGC5eMDcqzi+QRg5CPoqqbveHOI+aPUEHnkU
	 Ggy6LJtK8J25wq15zdr2VwHpBnUU0UFO/0rFYYW98KnyKGruxyFk7pk1PQcyXaP+nztu2
	 a2MZV5U1V68fIrLyKNshy665Fo7oORlBvgsMziSRNaQdTAqu4sXtYhC5tgDlqe1yu5+jc
	 oUQtzcrSLkqPDuPp+9FcoqLQm6Rx2RDvj7sNrgMsd4qlL95X218gc4kuIb58RlKmWJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YWcPiohshmj54iBggyBADVHwnCDO4OPXU35KfiJe8XI=;
	b=4xK1YJDeTAvVJ5zpLAoqdV6p/HpJwVJ80d8ADObHTqOwsehaJEWoToQpg/QzspQllLR3
	 LWgUF4up9Vs3/t3LjXCw1wqDtX62LfaR98xEnixOImB9KAuQEjw+DKyVIQVsolkMNwzq0
	 QCfomvRI0FzGaJhVACkW8a8D7jAQCdMKI3rB1B8B8Mb4HlBGge61svZ6h5hkc1D4d6oBL
	 /+C+JBsEVB6LY62B6OJuRHzI+zW29xWNy1JCPd08qdcloDgTwJ4Xp0FR53ABErgQAkqMf
	 CoWqAj6PQj+7fWtTUlRCsIiAWtytkzd5S1gtrbhvj06QwiHz6L9B0yi/09phqZh7byg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8Xn8dCe;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 68699606A68F
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68699606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8Xn8dCe
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso1466946a12.0
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 14:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797806510; x=1798411310; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YWcPiohshmj54iBggyBADVHwnCDO4OPXU35KfiJe8XI=;
        b=i8Xn8dCeTTTNZTTLAgrLifyjYOBSJgKvtpkTcZTLH6wgbdzF0rYAgiRyg65t02zb1Y
         RUU6otdnGEcXbU8Cb9C/MHIBzW/o3zzXBjHH0rBVpgxdZJWyH86MLzuYsDgmniXmzQ7u
         WnTwxZNUHMupL8KO0DkJvOIpUPim2tCvElPDcsouC5Hf5oe4sT0ZneXoh3v9xvDBpBgX
         DyeklEjLJXBHPCFHsaIGkU7bk1gHr4haJFiEMZKiLEOYMM4Io50K8se4mIzOmSIBG3RV
         lTM0VSmHXqonVyZgqjJw54Gd6ZQECr5nVsfjdaSvZQ5nSIBJaPgbI3+/4AotpInnbxkf
         n40w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797806510; x=1798411310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YWcPiohshmj54iBggyBADVHwnCDO4OPXU35KfiJe8XI=;
        b=JWScBEkvAmdvtvjaFWsZDJlcABDLpZqzlzHVbfyF99HmuXgWZmdP4Zc9wO9cyDC3cF
         33ajdrW+CkeZSoSYq/QlpoiZqh/saJjosHnvuX+i1hQIZXAwKFj7VQJVFWkpNUjBVnzh
         H0Ci9FYOuwuJ4rKFKrGSpFDLesB1DoroCDh9Iex9ps6FCT3ZJDX/BSAyRB8uD9MY1+4z
         GbeWHjR6B/tDa9TZc5ZkEuAFYk4J7ch3QaGSwrtW1TgK4mEYBPu5dbx2IAHphmxhR5yI
         yHE7Fm3aL6XE1IP7+I14QLhcvxRPUKbHTXcGWYc5mruGfAtTguOG1pyMdqmigC2Gwoen
         SOyA==
X-Gm-Message-State: AB4q+uGryVHJMlYrEBEHd+aPbS69Uba7wLeMC7cBONnRQYkOPZNa3Wx6
	/5IjeC8i9lNRB7C1ZmhGU9bx3m5kDmhOEQRqaerRbk3u3tn7gSpJQpAtc8BSuQ==
X-Gm-Gg: AZFdTZcLPnjDgwuUYZPgoIsj4ToE2XyDSZRGaZp2KZm1U3Ihq8IOjEFmZRntm+cXzy/
	0NlrmUWRBDbPscZ05QWErc+SJjm0JQiD/8FxgKWScq4NL7acBJLajg5aR3/mmKlpSAIj0VrBcWG
	s5s7Qj3yBrFEVb7LrEXHHfhkG3pvtPtPAKG94QqegV+DCXmiFU7NhNtseNLy4jb/U2IZHh9yr2P
	h80Fu/OCHIq7o/UMEiEgrqh+V2r5y0NHHvVhgSLCZz57SmyyZcUhgTKjQNyWYRfAXc+ubQUbmCS
	7nYBdI+n2mUlxjEQa+e3RD7EZKzjJALxAQhQGK4ob8LeAoLh1ip4WtgGbGCAJb6rX0mkcX6JpB8
	+lonYzEPjebhLJnuQD0sd3OHM46UGQCtAXjvr/rn613H+gGlg/8F6MajNQRJ5DfAyzNfZkdiTg7
	qEymbo3D/IHLYtUy2F1EUGHEBnMOQBmh8tjdlJOFtpkNLBabyHqVnS64NyqF3Wow9T5afdPSUMH
	L7DbuXxRlED1uWULznEKqaiel4JOYQcOGDOCRV8J9VO46/hgfGlCfb5pBL9hkpXhWudQNjMCUF5
	tf4TooFif79Mu2pT6SYno1Litp/LWxwcpwE/8qEH8Vw6jdiX6Lq3T065+5LGwM9Eyy1YnB6wpfj
	ZoQRZeN7HAUxtyh1OeQnKFCY3uMtQRn2M3MTHm+XbEKN0wWWp967RI8fwJFjW42gBgZ9uuBh6aq
	bKdiKmQq036wBLv9xkgsfvY0r/8M8zjlQmu5VBOIsn8cYPdrN6qkfVzp2+cG8QggLb02Qb0NERQ
	N3S/N5IuA==
X-Received: by 2002:a05:6a21:8a93:b0:41b:4d92:ed09 with SMTP id adf61e73a8af0-42ccfd8a0e9mr4686998637.20.1797806509551;
        Sun, 20 Dec 2026 14:41:49 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm4050134a12.11.2026.12.20.14.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:41:49 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Jason Cooper <jason@lakedaemon.net>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>,
	Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH 3/3] gpio: mvebu: set up the irq domain before registering the gpiochip
Date: Sun, 20 Dec 2026 14:39:21 -0800
Message-ID: <20261220223921.262587-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220223921.262587-1-rosenp@gmail.com>
References: <20261220223921.262587-1-rosenp@gmail.com>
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
creates the irq domain. A consumer that looks up a GPIO interrupt in
between gets irq_create_mapping() called with a NULL domain, which
falls back to the default domain and fails. On unbind the devm actions
run in reverse, so the domain and the bank handlers are torn down while
the gpiochip is still registered, and ->to_irq() then passes the freed
domain to irq_create_mapping().

Move the irq setup into mvebu_gpio_probe_irq() and call it before the
gpiochip is registered. It runs after the interrupts have been masked
and cleared, and depends on nothing the gpiochip registration sets up.

Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoCs")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 156 +++++++++++++++++++++-----------------
 1 file changed, 86 insertions(+), 70 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index ded428d46a5e..a784046b3487 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1253,16 +1253,88 @@ static void mvebu_gpio_remove_irq_domain(void *data)
 	irq_domain_remove(mvchip->domain);
 }
 
-static int mvebu_gpio_probe(struct platform_device *pdev)
+static int mvebu_gpio_probe_irq(struct platform_device *pdev,
+				struct mvebu_gpio_chip *mvchip,
+				unsigned int ngpios)
 {
-	struct mvebu_gpio_chip *mvchip;
 	struct device_node *np = pdev->dev.of_node;
 	struct irq_chip_generic *gc;
 	struct irq_chip_type *ct;
+	int i, err;
+
+	mvchip->domain = irq_domain_create_linear(dev_fwnode(&pdev->dev), ngpios,
+						  &irq_generic_chip_ops, NULL);
+	if (!mvchip->domain) {
+		dev_err(&pdev->dev, "couldn't allocate irq domain %s (DT).\n",
+			mvchip->chip.label);
+		return -ENODEV;
+	}
+
+	err = devm_add_action_or_reset(&pdev->dev, mvebu_gpio_remove_irq_domain,
+				       mvchip);
+	if (err)
+		return err;
+
+	err = irq_alloc_domain_generic_chips(
+	    mvchip->domain, ngpios, 2, np->name, handle_level_irq,
+	    IRQ_NOREQUEST | IRQ_NOPROBE | IRQ_LEVEL, 0, IRQ_GC_INIT_NESTED_LOCK);
+	if (err) {
+		dev_err(&pdev->dev, "couldn't allocate irq chips %s (DT).\n",
+			mvchip->chip.label);
+		return err;
+	}
+
+	/*
+	 * NOTE: The common accessors cannot be used because of the percpu
+	 * access to the mask registers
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
+	for (i = 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
+		int irq = platform_get_irq_optional(pdev, i);
+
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
-	int i, cpu, id;
+	int cpu, id;
 	int err;
 
 	soc_variant = (unsigned long)device_get_match_data(&pdev->dev);
@@ -1363,6 +1435,17 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 		BUG();
 	}
 
+	/*
+	 * Set up the irq domain before the gpiochip is registered, so that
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
@@ -1375,73 +1458,6 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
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

