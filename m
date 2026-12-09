Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831654;
	b=Z9AWReAsuXbi9hlBtGDsKaTdefRxshMBBhD94tqiEYrPHSPhMe7fMPCNI6I+N2bfETOl
	 K+1qGZdDiZ3fLwFwPr6BZ+2NUKCz0m93+BKu9e+fH43l7T94jYQ6JRKkaoxNpQ9Zk2nfA
	 8szKKFWbXubPVne+nZFCEQbJdqXJJaaboK3L/kuag+dYvDHpjFyvhiaTi+VXNZArRsG9m
	 kLzUVvn7RY4RX8G024k8kl4GvIpqVMZb/Sl2orSltQRoOZpP3kgPUXQCV1hW+eJwyhP0R
	 sq+DBi3jdtcHrHRJstaf9OMCar9YwXDtC6g8Vbo3NhZE9nqp5ApECdT3ya0ekVDytSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831654;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=S//4WoLXR7L5s5aGJqM80EG2dsquU7qhU4RttDEAqhE=;
	b=Gvq1iQStuhlEYpht1yO8DMN6BNX5EnDHlAST2SlDF9u4WXDKNVncsRtZYE4DJ9iRDrD7
	 Lis1YaMz4fKJijpgE0r+d2d0Ep2C7rJ1lQdEwBmysHqYhVbeyNHr1vBYX/a8CIfRkVR5M
	 VCKWXVBjvvwdXKC9w+u21SZX671xdbAmH9XkX+1C4h2tKLqkPV/RIXE291eItJxJrCr8/
	 KOyQFmF8llVrp5+TBkQFNxNRjEdz4Nt9Ula+1zO08xKvPTvXK4f+dDzVjaY77HeO5APzH
	 DlqJA+6mGmsTbkTKgnP8K7LomxoQpHOm1OB5iw0aJ1btuSZCz30ZKC+Ja5XKqAMMRHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFJtnsqm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C46E3606A338
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFJtnsqm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8371F0092B;
	Wed,  9 Dec 2026 15:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831654;
	bh=S//4WoLXR7L5s5aGJqM80EG2dsquU7qhU4RttDEAqhE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aFJtnsqmBlXCToWOaXNWujLWb5aRYwgU5hrF8mtpOk42RWlyooeqY4NBCSSGGxBgK
	 SeBd2Kvvhsm5qAPDMnEMX4lZc2dy/QKQa7smrf6hNTEDIPlxmgW8HZU+MF+Ab9x5SL
	 Q79Y+oYzCuRYJI6uJC6EQdBghzi5dy2YK6zf2x0/aTtwLLfgB1s5IoW1/SPPh52dqC
	 SPy7iMXvfBUBkNeph53gZ5ojxfSneDllugMNypA9/joHba6Ti1V2gpKEuptoIbJjbE
	 UgylPJJP4e4u8zUo/MtY0xS/sc/LG0AjP5zj6eeQ/BiYPkqYnAOin/UdJLKiP1fNQZ
	 Odd4vzoAYg1Iw==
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
	linux-arm-kernel@lists.infradead.org,
	Long Zhao <zl020895@163.com>
Subject: [PATCH v3 14/14] gpio: regmap: remove irq_domain and the regmap-irq configuration
Date: Wed,  9 Dec 2026 16:53:12 +0100
Message-ID: <20261209155314.2686390-15-mwalle@kernel.org>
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

Now that all users have been converted to the new .create_irq_domain()
callback, remove the old methods.

Also remove the __maybe_unused annotations because the helpers are now
guarded with CONFIG_REGMAP_IRQ.

Signed-off-by: Michael Walle <mwalle@kernel.org>
Tested-by: Joseph Telaak <joseph@telaak.dev>
Tested-by: Long Zhao <zl020895@163.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/gpio/gpio-regmap.c  | 34 ++++------------------------------
 include/linux/gpio/regmap.h | 17 -----------------
 2 files changed, 4 insertions(+), 47 deletions(-)

diff --git a/drivers/gpio/gpio-regmap.c b/drivers/gpio/gpio-regmap.c
index 241f76ea08e6..062409d4e73c 100644
--- a/drivers/gpio/gpio-regmap.c
+++ b/drivers/gpio/gpio-regmap.c
@@ -400,17 +400,17 @@ void gpio_regmap_relres_irq(struct gpio_regmap *gpio, unsigned int offset)
 }
 EXPORT_SYMBOL_GPL(gpio_regmap_relres_irq);
 
-static int __maybe_unused gpio_regmap_irq_reqres(void *irq_drv_data, irq_hw_number_t hwirq)
+#ifdef CONFIG_REGMAP_IRQ
+static int gpio_regmap_irq_reqres(void *irq_drv_data, irq_hw_number_t hwirq)
 {
 	return gpio_regmap_reqres_irq(irq_drv_data, hwirq);
 }
 
-static void __maybe_unused gpio_regmap_irq_relres(void *irq_drv_data, irq_hw_number_t hwirq)
+static void gpio_regmap_irq_relres(void *irq_drv_data, irq_hw_number_t hwirq)
 {
 	gpio_regmap_relres_irq(irq_drv_data, hwirq);
 }
 
-#ifdef CONFIG_REGMAP_IRQ
 /**
  * gpio_regmap_add_irq_chip_nolock() - Add a regmap-irq chip without line locking
  * @gpio: gpio_regmap device
@@ -510,7 +510,7 @@ EXPORT_SYMBOL_GPL(gpio_regmap_disable_irq);
  */
 struct gpio_regmap *gpio_regmap_register(const struct gpio_regmap_config *config)
 {
-	struct irq_domain *irq_domain;
+	struct irq_domain *irq_domain = NULL;
 	struct gpio_regmap *gpio;
 	struct gpio_chip *chip;
 	int ret;
@@ -531,14 +531,6 @@ struct gpio_regmap *gpio_regmap_register(const struct gpio_regmap_config *config
 	if (config->reg_dir_out_base && config->reg_dir_in_base)
 		return ERR_PTR(-EINVAL);
 
-	/* there is only one way to provide an IRQ domain */
-	if (config->create_irq_domain && config->irq_domain)
-		return ERR_PTR(-EINVAL);
-#ifdef CONFIG_REGMAP_IRQ
-	if (config->create_irq_domain && config->regmap_irq_chip)
-		return ERR_PTR(-EINVAL);
-#endif
-
 	gpio = kzalloc_obj(*gpio);
 	if (!gpio)
 		return ERR_PTR(-ENOMEM);
@@ -630,8 +622,6 @@ struct gpio_regmap *gpio_regmap_register(const struct gpio_regmap_config *config
 	if (ret < 0)
 		goto err_free_bitmap_output;
 
-	irq_domain = config->irq_domain;
-
 	if (config->create_irq_domain) {
 		irq_domain = config->create_irq_domain(gpio);
 		ret = PTR_ERR_OR_ZERO(irq_domain);
@@ -640,22 +630,6 @@ struct gpio_regmap *gpio_regmap_register(const struct gpio_regmap_config *config
 		gpio->remove_irq_domain = config->remove_irq_domain;
 	}
 
-#ifdef CONFIG_REGMAP_IRQ
-	if (config->regmap_irq_chip) {
-		gpio->regmap_irq_line = config->regmap_irq_line;
-		config->regmap_irq_chip->irq_reqres = gpio_regmap_irq_reqres;
-		config->regmap_irq_chip->irq_relres = gpio_regmap_irq_relres;
-		config->regmap_irq_chip->irq_drv_data = gpio;
-		ret = regmap_add_irq_chip_fwnode(dev_fwnode(config->parent), config->regmap,
-						 config->regmap_irq_line, config->regmap_irq_flags,
-						 0, config->regmap_irq_chip, &gpio->irq_chip_data);
-		if (ret)
-			goto err_remove_gpiochip;
-
-		irq_domain = regmap_irq_get_domain(gpio->irq_chip_data);
-	}
-#endif
-
 	if (irq_domain) {
 		ret = gpiochip_irqchip_add_domain(chip, irq_domain);
 		if (ret)
diff --git a/include/linux/gpio/regmap.h b/include/linux/gpio/regmap.h
index ff2732f909d9..eff3a6f11479 100644
--- a/include/linux/gpio/regmap.h
+++ b/include/linux/gpio/regmap.h
@@ -63,16 +63,11 @@ enum gpio_regmap_operation {
  * @reg_stride:		(Optional) May be set if the registers (of the
  *			same type, dat, set, etc) are not consecutive.
  * @ngpio_per_reg:	(Optional) Number of GPIOs per register
- * @irq_domain:		(Optional) IRQ domain if the controller is
- *			interrupt-capable. Cannot be used together with the
- *			gpio_regmap_*_irq() callbacks. Use @create_irq_domain
- *			instead.
  * @create_irq_domain:	(Optional) Callback to create the IRQ domain in the
  *			controller driver. Called after the gpio_chip is added
  *			so the gpio_regmap_*_irq() have a valid gpio_regmap
  *			pointer. Do NOT use any resource managed allocations in
  *			this callback.
- *			Mutually exclusive with @irq_domain and @regmap_irq_chip.
  * @remove_irq_domain:	(Optional) Callback to remove the IRQ domain created in
  *			the .create_irq_domain() callback. Dispose any IRQ
  *			mappings, remove the IRQ domain and free any resources.
@@ -86,11 +81,6 @@ enum gpio_regmap_operation {
  *			(Optional) Bitmap representing the fixed direction of
  *			the GPIO lines. Useful when there are GPIO lines with a
  *			fixed direction mixed together in the same register.
- * @regmap_irq_chip:	(Optional) Pointer on an regmap_irq_chip structure. If
- *			set, a regmap-irq device will be created and the IRQ
- *			domain will be set accordingly.
- * @regmap_irq_line:	(Optional) The IRQ the device uses to signal interrupts.
- * @regmap_irq_flags:	(Optional) The IRQF_ flags to use for the interrupt.
  * @reg_mask_xlate:	(Optional) Translates base address and GPIO
  *			offset to a register/bitmask pair. If not
  *			given the default gpio_regmap_simple_xlate()
@@ -145,18 +135,11 @@ struct gpio_regmap_config {
 	unsigned int reg_dir_out_base;
 	int reg_stride;
 	int ngpio_per_reg;
-	struct irq_domain *irq_domain;
 	struct irq_domain *(*create_irq_domain)(struct gpio_regmap *gpio);
 	void (*remove_irq_domain)(struct gpio_regmap *gpio);
 	unsigned long *fixed_direction_mask;
 	unsigned long *fixed_direction_output;
 
-#ifdef CONFIG_REGMAP_IRQ
-	struct regmap_irq_chip *regmap_irq_chip;
-	int regmap_irq_line;
-	unsigned long regmap_irq_flags;
-#endif
-
 	int (*reg_mask_xlate)(struct gpio_regmap *gpio, enum gpio_regmap_operation,
 			      unsigned int base, unsigned int offset,
 			      unsigned int *reg, unsigned int *mask);
-- 
2.47.3

