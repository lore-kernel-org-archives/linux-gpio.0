Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761688;
	b=cND0uvGOV3MV/ZGfqM1oT3ZlaJ8YziDX1CU3froc33DGNKa4Xmz5W3S62qjHjGTQJqsJ
	 AhRsj6LxGsUAZbgCDpk1KLqNyxLQKIDIKfX64xpZ611y0GBteOAJ3+si/DarM/aVAWgAw
	 Tg1FKln7hX5MOFWoos2YFFyO7hto1ZYRxAEQZFU0wcLd8IGAglrrkHyGLAC10Dp/MlEvu
	 i6JCr85bGs7OTbefAWvJzkaEz5kigC+sc1FfUcUbBodY1fuRLq1hIfuw4exkhLjVVAWN1
	 RN1Fvd8VEFqLuh9fF6rjdU6v8R9jMjjmcXkaFmjWciPeqazk7jlKZCZrirwXV2nyubA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CoPE3XMNCvt5vEnsR0yN3XhuuG7L8QPELKe9JPbG9d8=;
	b=LLvLidHg0Wd7jWSx1HLSw3n7efV9/gI3aivvZPye60VqD66Y2iNyi52XMZXlFrZw9T5g
	 KqH69Cl5wzLL09h1vL62XfQMCFm+BZxsUmUuo4Ehz+3QxzKM8Sai9+DRrUqBDki8fA/zT
	 bqFigZDNokrjA84rUpw8JP4rp8OGypOBDvhWuyBrb7rJpTimq9yTl5atbK8XGp4rxVAPD
	 +vq7PC714aVvxm2s2d3S7wFvak0v2veUma7yVApL/x1OIKfo+r1y55xX3BPTrCVOYPE2B
	 QRvM9MDkn6k6cw5AxxC0QSi0Avyt+b5qKCTp8SgY/4Rfrl4nOexH2w62dXo4tMkTnPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GOT1/2jR";
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9A7606A333
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 10:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF9A7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOT1/2jR
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f04158d3cbso11785105ad.0
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 02:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761687; x=1798366487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CoPE3XMNCvt5vEnsR0yN3XhuuG7L8QPELKe9JPbG9d8=;
        b=GOT1/2jRq8Ld3o1Kb+bPHI+xsDLWmlX3wYqZKpKv3BN5baDaE/ivO7a3HXNqbyMYKG
         Fxu4AE07VreDd++AmK5tR03ehmc0D0ayNzIWf/p8JokXLbtWzipu4LHVneT0GIpAlyMd
         R0vneLpjF6LbIIolfcV9kszmPv8zRg68+UZX76Vnucq/JseFQpFIZsLENft5JvPt31gU
         Z/XYSnnt3Tf0ZWmLkPc65ME+/cJSMsGW/l4ggFy/JfQW2k8LilZGoASrTji6gPeF+86w
         /hHUpDGcA3hGEka7qEGjuMQ1xDRJt76KWuwED+vY/RKTyKfu1mUC8EbfL8dOtui+SEzR
         Vg4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761687; x=1798366487;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CoPE3XMNCvt5vEnsR0yN3XhuuG7L8QPELKe9JPbG9d8=;
        b=M9UvYzS3ebvJ+PkARpUIH8vdfs7aTscsYEQmcWuaq/L39JEs3+C1RFQI07oQVsbgdv
         yjt8CtOyQvwGrLnJDRBwAeJiHEDBeM9JiIfBbS+e/WRU0Ujk6GomWOv25vXnkp4L2PQm
         /aeMjAZvfjZ2WLV61uUegXUtweCo7yJMu42/SiXwYzxNqE7ahAkZ7f8oIAYncO72K7t+
         AYDT3kTuXApn9YcWKdwkTv3rpAj8W1TQ7tIKpl9qb7MtL6OvbYJLKCzrKPeKGAtkg4di
         uFi2cSvH4HOiwwYenW2wtfaAWurGuqwsmCsr1fODj81hmyDl5wHQge+L4e6+40TqIxkt
         wImg==
X-Forwarded-Encrypted: i=1; AL+hErGKs873YqgECZvmHwFSCL+UbVBJlsIJVupJsbOZW2vcC3N1dJRHO3ZxVZGiwfaTGLQJcFpljGT4ltui@vger.kernel.org
X-Gm-Message-State: AB4q+uGyHWIXv1GFwbBS2eipQvbufXhmJ0X0lahgax8sxzqek3mdmOGG
	UJsK8JOe6mI2qGFgZu+LmtCUsg2I0hOoSR6Xiy5eeB/l8318mwUQUDuM
X-Gm-Gg: AZFdTZfshRt9cZF3xsoFiAHWXwKC3s7soU/AyXu7h+zLNHXJlRALsLok+uTzsnSCW4H
	00PhO18JGo1mVTmfkFTfiloyeDbGaLdts3nHQrVSmbRHdNsNU301D9qK46P/Q5wvBOBqmXxmd8V
	9F6pc3yhYZ56zEobug54p/lFnVfMHIlgEtTQjIg+2k1kvQMK84VFEVet943XQ0oyJQhJHNS+N9a
	6QkAv4wPml07APdMdAMIowT5LUduPcNfUJK5ejNsfY1dPxC4qLns4XUXeQ3cHJpC6szUclsuVX7
	7e3QXcGJxNHTp0iAqLtfB2gI9NXBil66MQezHeoSIBdlEA8qfeLm5eKMYQJl6rR5FTkK8RpYMQ8
	n6ldW8GGXb4AJf5BO6dQtfUeyJZmYNtS+hI6AduVR6Mi9ldOcTCXNRM+ghZZSlZZiB/s+NFu3E9
	NcWEWzE7ADcEyw/UmDRj4MURfpoKhdIYZERbAN32CQ8isyyqlUEi2xi7igJ6ynQbbwJ9Xypv/bU
	TO9MCfRRUxKXIU6XON7z9c8G0OEBmsY8xumP3iUZ6m5n83cIgbLPK4nvCSk73EakcviHameQJV+
	1FuBuKtLuxIgEPzVKm2NFyyY8aNvpuvD
X-Received: by 2002:a17:902:f60d:b0:2f1:950d:f7d1 with SMTP id d9443c01a7336-2f58ca7d4famr32260165ad.0.1797761686934;
        Sun, 20 Dec 2026 02:14:46 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.14.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:14:46 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Yixun Lan <dlan@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-gpio@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/9] gpio: use explicit bank ID in multi-bank controllers
Date: Sun, 20 Dec 2026 18:14:04 +0800
Message-ID: <20261220101410.70485-4-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220101410.70485-1-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com>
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

Set the explicit bank ID via gpiochip_set_bank_id() in multi-bank GPIO
controllers that register multiple gpio_chips under a single firmware
node: gpio-spacemit-k1, gpio-lpc32xx, gpio-mt7621, and gpio-brcmstb.

Use has_bank_id and bank_id directly in of_gpio_threecell_xlate(),
of_gpiochip_add_pin_range(), of_gpiochip_add(), and
gpiochip_irq_select() (also ensuring gpiochip_irq_select() verifies
d->fwnode and d->bus_token before matching the bank index). Remove the
now-unused of_node_instance_match callback and
of_gpiochip_instance_match().

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpio/gpio-brcmstb.c     |  1 +
 drivers/gpio/gpio-lpc32xx.c     |  1 +
 drivers/gpio/gpio-mt7621.c      |  1 +
 drivers/gpio/gpio-spacemit-k1.c | 13 +------------
 drivers/gpio/gpiolib-of.c       | 20 ++++----------------
 drivers/gpio/gpiolib-of.h       |  6 ------
 drivers/gpio/gpiolib.c          |  8 +++++---
 include/linux/gpio/driver.h     | 10 ----------
 8 files changed, 13 insertions(+), 47 deletions(-)

diff --git a/drivers/gpio/gpio-brcmstb.c b/drivers/gpio/gpio-brcmstb.c
index ed4f97e6d3..042201d6fe 100644
--- a/drivers/gpio/gpio-brcmstb.c
+++ b/drivers/gpio/gpio-brcmstb.c
@@ -736,6 +736,7 @@ static int brcmstb_gpio_probe(struct platform_device *pdev)
 		}
 		gc->of_gpio_n_cells = 2;
 		gc->of_xlate = brcmstb_gpio_of_xlate;
+		gpiochip_set_bank_id(gc, bank->id);
 		/* not all ngpio lines are valid, will use bank width later */
 		gc->ngpio = MAX_GPIO_PER_BANK;
 		gc->offset = bank->id * MAX_GPIO_PER_BANK;
diff --git a/drivers/gpio/gpio-lpc32xx.c b/drivers/gpio/gpio-lpc32xx.c
index dfa18058ab..8c92c727b7 100644
--- a/drivers/gpio/gpio-lpc32xx.c
+++ b/drivers/gpio/gpio-lpc32xx.c
@@ -519,6 +519,7 @@ static int lpc32xx_gpio_probe(struct platform_device *pdev)
 
 	for (i = 0; i < ARRAY_SIZE(lpc32xx_gpiochip); i++) {
 		lpc32xx_gpiochip[i].chip.parent = &pdev->dev;
+		gpiochip_set_bank_id(&lpc32xx_gpiochip[i].chip, i);
 		if (pdev->dev.of_node) {
 			lpc32xx_gpiochip[i].chip.of_xlate = lpc32xx_of_xlate;
 			lpc32xx_gpiochip[i].chip.of_gpio_n_cells = 3;
diff --git a/drivers/gpio/gpio-mt7621.c b/drivers/gpio/gpio-mt7621.c
index 93baaded50..4674dec9b1 100644
--- a/drivers/gpio/gpio-mt7621.c
+++ b/drivers/gpio/gpio-mt7621.c
@@ -417,6 +417,7 @@ mt7621_gpio_bank_probe(struct device *dev, int bank)
 
 	rg->chip.gc.of_gpio_n_cells = 2;
 	rg->chip.gc.of_xlate = mt7621_gpio_xlate;
+	gpiochip_set_bank_id(&rg->chip.gc, bank);
 	rg->chip.gc.ngpio = MTK_BANK_WIDTH;
 	rg->chip.gc.label = devm_kasprintf(dev, GFP_KERNEL, "%s-bank%d",
 					dev_name(dev), bank);
diff --git a/drivers/gpio/gpio-spacemit-k1.c b/drivers/gpio/gpio-spacemit-k1.c
index 98f0177ff5..b68da2b8ca 100644
--- a/drivers/gpio/gpio-spacemit-k1.c
+++ b/drivers/gpio/gpio-spacemit-k1.c
@@ -179,17 +179,6 @@ static struct irq_chip spacemit_gpio_chip = {
 	GPIOCHIP_IRQ_RESOURCE_HELPERS,
 };
 
-static bool spacemit_of_node_instance_match(struct gpio_chip *gc, unsigned int i)
-{
-	struct spacemit_gpio_bank *gb = gpiochip_get_data(gc);
-	struct spacemit_gpio *sg = gb->sg;
-
-	if (i >= SPACEMIT_NR_BANKS)
-		return false;
-
-	return (gc == &sg->sgb[i].chip.gc);
-}
-
 static int spacemit_gpio_add_bank(struct spacemit_gpio *sg,
 				  void __iomem *regs,
 				  int index, int irq)
@@ -232,7 +221,7 @@ static int spacemit_gpio_add_bank(struct spacemit_gpio *sg,
 	gc->ngpio		= SPACEMIT_NR_GPIOS_PER_BANK;
 	gc->base		= -1;
 	gc->of_gpio_n_cells	= 3;
-	gc->of_node_instance_match = spacemit_of_node_instance_match;
+	gpiochip_set_bank_id(gc, index);
 
 	girq			= &gc->irq;
 	girq->threaded		= true;
diff --git a/drivers/gpio/gpiolib-of.c b/drivers/gpio/gpiolib-of.c
index 8bc4562608..979397d2a4 100644
--- a/drivers/gpio/gpiolib-of.c
+++ b/drivers/gpio/gpiolib-of.c
@@ -920,11 +920,7 @@ static int of_gpio_threecell_xlate(struct gpio_chip *gc,
 	if (WARN_ON(gpiospec->args_count != 3))
 		return -EINVAL;
 
-	/*
-	 * Check chip instance number, the driver responds with true if
-	 * this is the chip we are looking for.
-	 */
-	if (!gc->of_node_instance_match(gc, gpiospec->args[0]))
+	if (!gc->has_bank_id || gc->bank_id != gpiospec->args[0])
 		return -EINVAL;
 
 	if (gpiospec->args[1] >= gc->ngpio)
@@ -990,9 +986,9 @@ static int of_gpiochip_add_pin_range(struct gpio_chip *chip)
 		 * With multiple GPIO chips per node, check that this chip is the
 		 * right instance.
 		 */
-		if (chip->of_node_instance_match &&
+		if (chip->has_bank_id &&
 		    chip->of_gpio_n_cells == 3 &&
-		    !chip->of_node_instance_match(chip, pinspec.args[0]))
+		    chip->bank_id != pinspec.args[0])
 			continue;
 
 		/* Ignore ranges outside of this GPIO chip */
@@ -1077,7 +1073,7 @@ int of_gpiochip_add(struct gpio_chip *chip)
 
 	if (!chip->of_xlate) {
 		if (chip->of_gpio_n_cells == 3) {
-			if (!chip->of_node_instance_match)
+			if (!chip->has_bank_id)
 				return -EINVAL;
 			chip->of_xlate = of_gpio_threecell_xlate;
 		} else {
@@ -1109,11 +1105,3 @@ void of_gpiochip_remove(struct gpio_chip *chip)
 
 	of_node_put(np);
 }
-
-bool of_gpiochip_instance_match(struct gpio_chip *gc, unsigned int index)
-{
-	if (gc->of_node_instance_match)
-		return gc->of_node_instance_match(gc, index);
-
-	return false;
-}
diff --git a/drivers/gpio/gpiolib-of.h b/drivers/gpio/gpiolib-of.h
index 9ca540d93f..461b91a53a 100644
--- a/drivers/gpio/gpiolib-of.h
+++ b/drivers/gpio/gpiolib-of.h
@@ -23,7 +23,6 @@ struct gpio_desc *of_find_gpio(struct device_node *np,
 			       unsigned long *lookupflags);
 int of_gpiochip_add(struct gpio_chip *gc);
 void of_gpiochip_remove(struct gpio_chip *gc);
-bool of_gpiochip_instance_match(struct gpio_chip *gc, unsigned int index);
 int of_gpio_count(const struct fwnode_handle *fwnode, const char *con_id);
 int of_gpiochip_get_lflags(struct gpio_chip *chip,
 			   struct fwnode_reference_args *gpiospec,
@@ -38,11 +37,6 @@ static inline struct gpio_desc *of_find_gpio(struct device_node *np,
 }
 static inline int of_gpiochip_add(struct gpio_chip *gc) { return 0; }
 static inline void of_gpiochip_remove(struct gpio_chip *gc) { }
-static inline bool of_gpiochip_instance_match(struct gpio_chip *gc,
-					      unsigned int index)
-{
-	return false;
-}
 static inline int of_gpio_count(const struct fwnode_handle *fwnode,
 				const char *con_id)
 {
diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 8610bbae2c..f679e406d7 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -2102,11 +2102,13 @@ static int gpiochip_irq_select(struct irq_domain *d, struct irq_fwspec *fwspec,
 	struct gpio_chip *gc = d->host_data;
 	unsigned int index = fwspec->param[0];
 
+	if (!fwnode || d->fwnode != fwnode || d->bus_token != bus_token)
+		return 0;
+
 	if (fwspec->param_count == 3 && is_of_node(fwnode))
-		return of_gpiochip_instance_match(gc, index);
+		return gc->has_bank_id && gc->bank_id == index;
 
-	/* Fallback for twocells */
-	return (fwnode && (d->fwnode == fwnode) && (d->bus_token == bus_token));
+	return 1;
 }
 
 static const struct irq_domain_ops gpiochip_domain_ops = {
diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index 83b394144a..deeed209a4 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -511,16 +511,6 @@ struct gpio_chip {
 	 */
 	unsigned int of_gpio_n_cells;
 
-	/**
-	 * @of_node_instance_match:
-	 *
-	 * Determine if a chip is the right instance. Must be implemented by
-	 * any driver using more than one gpio_chip per device tree node.
-	 * Returns true if gc is the instance indicated by i (which is the
-	 * first cell in the phandles for GPIO lines and gpio-ranges).
-	 */
-	bool (*of_node_instance_match)(struct gpio_chip *gc, unsigned int i);
-
 	/**
 	 * @of_xlate:
 	 *
-- 
2.56.1

