Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241204;
	b=5sTwdIt1iPOChajOZj/9dq8SUYZ80bY51keY6tuoY7xP+ou4Kd44OzX9lLoIGvrVAzA5
	 8a7e4iELJj5oH2TS+dvd3Sc3lYTzSvFcE0rzkBo31JbiE/RHIINb7ZcL8yPewuKUeOQMj
	 YMMTcZhRKH4uNREPVShRgJBljhQuXS24ka0lepH5g5CtqO7dV8psYuEjyRQ3dPiNMOlmA
	 f1bmoC5eYXdohSxc93/ZNfY1V5Auz1l4UOOLnmI+06sjST7uVl9wOHn90pM5KZuGqXCFI
	 NjlszhMOulnK/FcwM1bRNTVgMGJzopP8I/QUisKRgPrMQ+JrJrhwA9YjB7orJLXlVOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241204;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ypenab2kdoT/pE/jUkNpfZMlunovzelgS5HADpWOlSU=;
	b=oOrGqHxCkgA51Hh6XUr334dh10Y+I4I4dfYSRHvbeVOQALFjmTjR/RJ/istlasIaOKUb
	 WXFQKhYAYbS6WGWgrHQA03UrFP66V9HAT9dochv9NAaERAfgikKSYdEVw1enH2iY33lP7
	 hoeP7JzZMZmMOsalpwL0sqo0tk9p+2BY0ew/AqGH6hsRTPeavMIH8BcCj9QBIf2h3+Le+
	 BKw54ubeix5bHwLutVi6xspNizG7eF22CVYOVvAEu5CRVGimQLBdsG1xxGx9fOk20w3yt
	 8/+BtIAIpxkDDLbwnJOfUAIIBTQO+4DUchwJ9Sqx3ZU37KFaQ547h1u/lRHT74syljA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mp3a1fGD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5DF606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mp3a1fGD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCDBE1F01564;
	Mon, 14 Dec 2026 09:39:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241203;
	bh=Ypenab2kdoT/pE/jUkNpfZMlunovzelgS5HADpWOlSU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mp3a1fGDt8wBjeAPa4Uz0B1fv2q09Bs0dB/TpotHxGLGEBflatacrVPoyet4S45NT
	 Tg0KAT2d+T/cKXZol20dABrjb8fcGgJ9KxkLEtqXwDDeCX0VI+dprQVfhLcuiZ+keG
	 0PD5zgrCcIclk2qnl8L8s5O+YjHIkPH9buE5G87JkfwlDOP9e34eSJgRl0USLDCm0c
	 qaq4woGtcN5LRjQU7obQFpa2VjATempdQYkNl1N8qeimGp9LoJJolG8BUbcIPmO31D
	 KjUIie4clTib5VfeDcGcfGDzIGcY3EEH69T+vo7oCT+pFhcC/l+4dJ5Sb+RVSgnHfE
	 GZRjJHPMQqrSQ==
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
Subject: [PATCH v4 03/14] gpio: regmap: add callbacks to handle IRQ domains
Date: Mon, 14 Dec 2026 10:39:11 +0100
Message-ID: <20261214093925.367529-4-mwalle@kernel.org>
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

At the moment, an IRQ domain is attached via config->irq_domain.
This means, that it has to be created before the gpio_regmap_register()
call. The callbacks of the IRQ domain might use the gpio_regmap_*_irq()
functions. Consumers can already use the domain as soon as it is
created and this creates a small window where the callbacks dereference
a NULL pointer.

To fix this, create a new create_irq_domain() callback, that is called
after the gpio_chip is added.

Also add a remove_irq_domain() callback, which is called after the
gpio_chip is removed and before the gpio_regmap is freed. It is supposed
to dispose the IRQ mappings and remove the domain.

Also ordering of the resources matter, so we forbid any device managed
resource handling. Any resources allocated in the create_irq_domain()
callback has to be freed manually in the remove_irq_domain() callback.

Signed-off-by: Michael Walle <mwalle@kernel.org>
Tested-by: Joseph Telaak <joseph@telaak.dev>
Tested-by: Petar Stepanovic <pstepanovic@axiado.com>
Tested-by: Long Zhao <zl020895@163.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/gpio/gpio-regmap.c  | 30 ++++++++++++++++++++++++++++--
 include/linux/gpio/regmap.h | 15 ++++++++++++++-
 2 files changed, 42 insertions(+), 3 deletions(-)

diff --git a/drivers/gpio/gpio-regmap.c b/drivers/gpio/gpio-regmap.c
index c04b79da5cdb..bda0bc572e3e 100644
--- a/drivers/gpio/gpio-regmap.c
+++ b/drivers/gpio/gpio-regmap.c
@@ -39,6 +39,9 @@ struct gpio_regmap {
 	unsigned long *fixed_direction_mask;
 	unsigned long *fixed_direction_output;
 
+	/* create_irq_domain() is only used during .probe() */
+	void (*remove_irq_domain)(struct gpio_regmap *gpio);
+
 #ifdef CONFIG_REGMAP_IRQ
 	int regmap_irq_line;
 	struct regmap_irq_chip_data *irq_chip_data;
@@ -454,6 +457,14 @@ struct gpio_regmap *gpio_regmap_register(const struct gpio_regmap_config *config
 	if (config->reg_dir_out_base && config->reg_dir_in_base)
 		return ERR_PTR(-EINVAL);
 
+	/* there is only one way to provide an IRQ domain */
+	if (config->create_irq_domain && config->irq_domain)
+		return ERR_PTR(-EINVAL);
+#ifdef CONFIG_REGMAP_IRQ
+	if (config->create_irq_domain && config->regmap_irq_chip)
+		return ERR_PTR(-EINVAL);
+#endif
+
 	gpio = kzalloc_obj(*gpio);
 	if (!gpio)
 		return ERR_PTR(-ENOMEM);
@@ -545,6 +556,16 @@ struct gpio_regmap *gpio_regmap_register(const struct gpio_regmap_config *config
 	if (ret < 0)
 		goto err_free_bitmap_output;
 
+	irq_domain = config->irq_domain;
+
+	if (config->create_irq_domain) {
+		irq_domain = config->create_irq_domain(gpio);
+		ret = PTR_ERR_OR_ZERO(irq_domain);
+		if (ret)
+			goto err_remove_gpiochip;
+		gpio->remove_irq_domain = config->remove_irq_domain;
+	}
+
 #ifdef CONFIG_REGMAP_IRQ
 	if (config->regmap_irq_chip) {
 		gpio->regmap_irq_line = config->regmap_irq_line;
@@ -558,9 +579,8 @@ struct gpio_regmap *gpio_regmap_register(const struct gpio_regmap_config *config
 			goto err_remove_gpiochip;
 
 		irq_domain = regmap_irq_get_domain(gpio->irq_chip_data);
-	} else
+	}
 #endif
-	irq_domain = config->irq_domain;
 
 	if (irq_domain) {
 		ret = gpiochip_irqchip_add_domain(chip, irq_domain);
@@ -573,6 +593,9 @@ struct gpio_regmap *gpio_regmap_register(const struct gpio_regmap_config *config
 err_remove_gpiochip:
 	gpiochip_remove(chip);
 
+	if (gpio->remove_irq_domain)
+		gpio->remove_irq_domain(gpio);
+
 #ifdef CONFIG_REGMAP_IRQ
 	if (gpio->irq_chip_data)
 		regmap_del_irq_chip(gpio->regmap_irq_line, gpio->irq_chip_data);
@@ -601,6 +624,9 @@ void gpio_regmap_unregister(struct gpio_regmap *gpio)
 	 */
 	gpiochip_remove(&gpio->gpio_chip);
 
+	if (gpio->remove_irq_domain)
+		gpio->remove_irq_domain(gpio);
+
 #ifdef CONFIG_REGMAP_IRQ
 	if (gpio->irq_chip_data)
 		regmap_del_irq_chip(gpio->regmap_irq_line, gpio->irq_chip_data);
diff --git a/include/linux/gpio/regmap.h b/include/linux/gpio/regmap.h
index 6fe0877717cb..dee5f8d2c48c 100644
--- a/include/linux/gpio/regmap.h
+++ b/include/linux/gpio/regmap.h
@@ -62,7 +62,18 @@ enum gpio_regmap_operation {
  *			same type, dat, set, etc) are not consecutive.
  * @ngpio_per_reg:	(Optional) Number of GPIOs per register
  * @irq_domain:		(Optional) IRQ domain if the controller is
- *			interrupt-capable
+ *			interrupt-capable. Cannot be used together with the
+ *			gpio_regmap_*_irq() callbacks. Use @create_irq_domain
+ *			instead.
+ * @create_irq_domain:	(Optional) Callback to create the IRQ domain in the
+ *			controller driver. Called after the gpio_chip is added
+ *			so the gpio_regmap_*_irq() have a valid gpio_regmap
+ *			pointer. Do NOT use any resource managed allocations in
+ *			this callback.
+ *			Mutually exclusive with @irq_domain and @regmap_irq_chip.
+ * @remove_irq_domain:	(Optional) Callback to remove the IRQ domain created in
+ *			the .create_irq_domain() callback. Dispose any IRQ
+ *			mappings, remove the IRQ domain and free any resources.
  * @fixed_direction_mask:
  *			(Optional) Bitmap representing the GPIO lines that
  *			make use of the @fixed_direction_output list to
@@ -133,6 +144,8 @@ struct gpio_regmap_config {
 	int reg_stride;
 	int ngpio_per_reg;
 	struct irq_domain *irq_domain;
+	struct irq_domain *(*create_irq_domain)(struct gpio_regmap *gpio);
+	void (*remove_irq_domain)(struct gpio_regmap *gpio);
 	unsigned long *fixed_direction_mask;
 	unsigned long *fixed_direction_output;
 
-- 
2.47.3

