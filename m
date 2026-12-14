Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241237;
	b=CWMTz8/ZcPXnj4SYP9pBFr0JjSXHzcBnZ+HXpRnJlv2/68MQdtpbNYaaNwwxkOjPvIHH
	 aAzxreAQ+umMZ9pex9e/2AFvqmCDVsry1B77xM8ZSLVM5NfE+9GmiqAp+7amtNYDVfei/
	 deEAmsjF5dT4I8OSi+Gd++E9/bbSTC4kgYtVuCfzUSlbVNdxIzfG5LqDl11d+uE0VN13d
	 c/koo7GowT84JG4DC2N9BT7wtUyLtN3UDqz1RXXi059Tq5mCujZhEZNrCoEQDQUU8Lw0I
	 cpGYKU43kMRysrdIl0Gyri9UIqxDK9xfS03ccvyU8x9PMzktK4Hqm6Vq5pd5G4Wztfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kcj7Cs9LzEEYl4dv5txNM5K/fd1LaMFA0nGqn2odJCM=;
	b=rQhb/OP9si/QFKxl1xQA78tn000BUxMuf2HvTxchjijSKBGn9eyZL3l3+VFWaZCX7PuB
	 iBkXH/2VMyMpJU4544zOmiiQK3/oPGPjxTHjKe8Z/WtM3XedVxGCHPQR3WG+AeB7/xrZK
	 ivhnPK02uNfwARSgSd1JV+yVB6Vy8BXe1YTu4Si2GUko47Mjkz7Ll7ysuS35byqwqHqs0
	 PFNAE8uwP+gypcYA8dox9doRzknNWp0WiF0RU7keaoR+mugONeFScDUodNB8n0VnHIcY/
	 /V13zrEYCE3Q2yNExMoTD3D2tUnqm/d0Ge9GScwJ7ZDMASKuRMbFrSFwF8stGZpJ/Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYsmgaRA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81251606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYsmgaRA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE3751F00936;
	Mon, 14 Dec 2026 09:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241237;
	bh=kcj7Cs9LzEEYl4dv5txNM5K/fd1LaMFA0nGqn2odJCM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MYsmgaRALLNWQCxAZwxFTpN+AaLYR2YF/3VV+Bhdn9PENSqlpqLzJ8ZDUOwmrKdWT
	 I7TRYtdPC0J7o8cZYcGPDsEL3UlqWf11c66kZPtvyArQ6xHqJDAhPDFyVux5lx/G20
	 96deXBEzL/3a0WeMDiyvyyPRo0M/Szij3oVQuBVeDENPFA5wDANERGUSLE/wRNIg3z
	 76YdVyA+74VYGqhM5NLmpSlfmpV/+Si5H93Pyu/Ksj90tcWixTbRIr/2s603/aFFv7
	 ww6doZtDbKpM061/KePsGWLJDW00CgkhRbsbgsnRwvqAZkPNRr3eY1ObIvWJ848CHd
	 R7b7ri3qwMJ9Q==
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
Subject: [PATCH v4 12/14] gpio: 104-idi-48: create the regmap-irq chip from the gpio-regmap callback
Date: Mon, 14 Dec 2026 10:39:20 +0100
Message-ID: <20261214093925.367529-13-mwalle@kernel.org>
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

Use the new gpio_regmap_add_irq_chip_nolock() helper to create the
regmap-irq domain. Use the _nolock() variant to keep the current
behavior.

Signed-off-by: Michael Walle <mwalle@kernel.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/gpio/gpio-104-idi-48.c | 39 +++++++++++++++++++++++++---------
 1 file changed, 29 insertions(+), 10 deletions(-)

diff --git a/drivers/gpio/gpio-104-idi-48.c b/drivers/gpio/gpio-104-idi-48.c
index 93d7ccaded83..0e5e150c7de3 100644
--- a/drivers/gpio/gpio-104-idi-48.c
+++ b/drivers/gpio/gpio-104-idi-48.c
@@ -123,15 +123,34 @@ static const char *idi48_names[IDI48_NGPIO] = {
 	"Bit 18 B", "Bit 19 B", "Bit 20 B", "Bit 21 B", "Bit 22 B", "Bit 23 B"
 };
 
+struct idi_48_gpio {
+	struct regmap_irq_chip chip;
+	struct device *dev;
+	unsigned int irq;
+};
+
+static struct irq_domain *idi_48_create_irq_domain(struct gpio_regmap *gpio)
+{
+	struct idi_48_gpio *const idi48gpio = gpio_regmap_get_drvdata(gpio);
+	struct irq_domain *domain;
+
+	domain = gpio_regmap_add_irq_chip_nolock(gpio, idi48gpio->irq, IRQF_SHARED,
+						 &idi48gpio->chip);
+	if (IS_ERR(domain))
+		return dev_err_cast_probe(idi48gpio->dev, domain,
+					  "IRQ registration failed\n");
+
+	return domain;
+}
+
 static int idi_48_probe(struct device *dev, unsigned int id)
 {
 	const char *const name = dev_name(dev);
 	struct gpio_regmap_config config = {};
+	struct idi_48_gpio *idi48gpio;
 	void __iomem *regs;
 	struct regmap *map;
 	struct regmap_irq_chip *chip;
-	struct regmap_irq_chip_data *chip_data;
-	int err;
 
 	if (!devm_request_region(dev, base[id], IDI_48_EXTENT, name)) {
 		dev_err(dev, "Unable to lock port addresses (0x%X-0x%X)\n",
@@ -148,10 +167,14 @@ static int idi_48_probe(struct device *dev, unsigned int id)
 		return dev_err_probe(dev, PTR_ERR(map),
 				     "Unable to initialize register map\n");
 
-	chip = devm_kzalloc_obj(dev, *chip);
-	if (!chip)
+	idi48gpio = devm_kzalloc_obj(dev, *idi48gpio);
+	if (!idi48gpio)
 		return -ENOMEM;
 
+	idi48gpio->dev = dev;
+	idi48gpio->irq = irq[id];
+	chip = &idi48gpio->chip;
+
 	chip->name = name;
 	chip->status_base = IDI48_IRQ_STATUS;
 	chip->unmask_base = IDI48_IRQ_ENABLE;
@@ -160,11 +183,6 @@ static int idi_48_probe(struct device *dev, unsigned int id)
 	chip->irqs = idi48_regmap_irqs;
 	chip->num_irqs = ARRAY_SIZE(idi48_regmap_irqs);
 
-	err = devm_regmap_add_irq_chip(dev, map, irq[id], IRQF_SHARED, 0, chip,
-				       &chip_data);
-	if (err)
-		return dev_err_probe(dev, err, "IRQ registration failed\n");
-
 	config.parent = dev;
 	config.regmap = map;
 	config.ngpio = IDI48_NGPIO;
@@ -172,7 +190,8 @@ static int idi_48_probe(struct device *dev, unsigned int id)
 	config.reg_dat_base = GPIO_REGMAP_ADDR(0x0);
 	config.ngpio_per_reg = 8;
 	config.reg_mask_xlate = idi_48_reg_mask_xlate;
-	config.irq_domain = regmap_irq_get_domain(chip_data);
+	config.drvdata = idi48gpio;
+	config.create_irq_domain = idi_48_create_irq_domain;
 
 	return PTR_ERR_OR_ZERO(devm_gpio_regmap_register(dev, &config));
 }
-- 
2.47.3

