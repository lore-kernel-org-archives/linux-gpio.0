Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241199;
	b=aZKkG0xTSdUkuP0ktdmkGyJM765BYxPIZEAbJl36ECigC2jhes3juUEWIzMWkQ9O8l6w
	 m/0LTE+OoCDRnCgsmWPaoy2AFwrl+2rBmt2M5CnMd2igvjOheWYsd23B7R2Rb3KjLQiNB
	 nuZOmVeqC6djcCgoiPll54iY1r6ZqWSA34idLI6dgKBnuECD/8dfBJgVl00aOXyo0Sbq/
	 QWwfUGBuJ6J9JeXKGH3vF8cbPp0n9Jao5lPDbSK1yb+qBbC14+Au3rjyF2BvMaBGHlvkW
	 C39QIm1skB9W9MGN4MJMJYwSOi7kNgsXKO0sTOQGpvr0n7qZ+pt6iVkaYxyvLHvTYjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241199;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AnFRXkg357YQEgd0zIPgOGvppBNEWlplC/6X6FHOMaA=;
	b=dNkkao9dEk2r4kMVvN0j0rK4JKopSxRBUfVj8RNBopwF8zE8ymvC0C1KHUA1lIush0Y7
	 JdLNLBGiFOdlOK1ddlNE+C0eYBCJRVaACMvSt8mMtWjHiKvc1oOfMYqlbKcTnmrlCPn7H
	 mCVgW9twF6UeJvu6z8OPuWD5Yl8lTFwlTQqeAPXLnE5TcMA8WRmTOwD+HRxGbMqN+CqXz
	 Fi6uQefebnPQwVwT7GDj+sXm9YguodFXQ+PW8zyfkmSsbV3sY2MVKLctf4C58+kvNW/y+
	 dn5f0jLXHP5ULod9Kg1AimSwYyf8o312oRfC5HGYymsFalDD65dYPc5pJng1nZ6mZlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdNQEP24;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E247606A327
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdNQEP24
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29E441F01564;
	Mon, 14 Dec 2026 09:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241199;
	bh=AnFRXkg357YQEgd0zIPgOGvppBNEWlplC/6X6FHOMaA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jdNQEP24gz3M+azyuAdlRLQ4DFTGsWRJdtXeDCLGF+6qKN/2LSan7jUGUsO6J3yXA
	 LTsZtNpilLAdolGc/e83tGFdwSvC77zVVItyzBrXWwbEL4LG1iMDidBmAjUl2fQ+FI
	 S0PRcbi7POYj4Gr6VYFoEqhIy+lSr/+cRZRFVpOa8By836cox6TnYm6Q+gpqoWVACd
	 q2AI2PPGwd2/cHzEgamdk5UnZhs/kUpQExrM8JWC0yxtLnm4fBhTu7ApGtTODMGRvk
	 Ea/3hGHzsCElh4d4wgUGIqIGBIXzo632kf2DtrcoREwuw0GtEgDtKCDuV6uMFzC6/b
	 oNln8tAjpgHLQ==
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
Subject: [PATCH v4 02/14] gpio: regmap: remove gpiochip before tearing down irqchip
Date: Mon, 14 Dec 2026 10:39:10 +0100
Message-ID: <20261214093925.367529-3-mwalle@kernel.org>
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

From: Long Zhao <longzhao@ambarella.com>

gpiochip_remove() calls acpi_gpiochip_free_interrupts() and
gpiod_free_irqs(). Both still need the irq domain.
regmap_del_irq_chip() removes that domain, so remove the
gpiochip first.

Fixes: 553b75d4bfe9 ("gpio: regmap: Allow to allocate regmap-irq device")
Signed-off-by: Long Zhao <longzhao@ambarella.com>
Signed-off-by: Michael Walle <mwalle@kernel.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/gpio/gpio-regmap.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-regmap.c b/drivers/gpio/gpio-regmap.c
index 65e87177baf0..c04b79da5cdb 100644
--- a/drivers/gpio/gpio-regmap.c
+++ b/drivers/gpio/gpio-regmap.c
@@ -593,12 +593,19 @@ EXPORT_SYMBOL_GPL(gpio_regmap_register);
  */
 void gpio_regmap_unregister(struct gpio_regmap *gpio)
 {
+	/*
+	 * gpiochip_remove() runs acpi_gpiochip_free_interrupts() and
+	 * gpiod_free_irqs(). Both still need the irq domain.
+	 * regmap_del_irq_chip() removes that domain, so remove the
+	 * gpiochip first.
+	 */
+	gpiochip_remove(&gpio->gpio_chip);
+
 #ifdef CONFIG_REGMAP_IRQ
 	if (gpio->irq_chip_data)
 		regmap_del_irq_chip(gpio->regmap_irq_line, gpio->irq_chip_data);
 #endif
 
-	gpiochip_remove(&gpio->gpio_chip);
 	bitmap_free(gpio->fixed_direction_output);
 	bitmap_free(gpio->fixed_direction_mask);
 	kfree(gpio);
-- 
2.47.3

