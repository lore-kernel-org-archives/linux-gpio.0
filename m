Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831609;
	b=YZsW94qXrC5TOv4/uTWfmsmujm6qeoP9wQiSHqRTDG+Mj35SqnaRiYkk6NF+QbgT0Bvd
	 IINe8pdPA/TbPD8OU81jktZkFoyTwx92MuoXB/SIkAa2txdP2b+6I7Ym0N9REMFIL8eZU
	 3X1MeVdXUqbVhXnOdfeVIZ9Dwtgo25EjfVroHRM0WI1uoATqJdLrqtdq1xtkWSsNqPyQq
	 Sv2ZHpVvGhPr0INm/nXFtUuk9ysmEv2gYlARIZ1x9Si5RlS42/8gEVfqd2+LfeEQ72VWA
	 hLUV0lWAVyuPAEvZfE0alHSmREUzqqPX6dzQumZdR7IgyquKLonAVq8YI7NGk/erlrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831609;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mM+nlrhKbK4WC6Y/6cYKALQYZxBYN1UNsFQbvT8nqEE=;
	b=XqYPH+fz2JWVS77u0d28KOQjICfbn8mySq9CSEZ/+lh8jOmOxwUvhzLd/VJWk+NsTR4R
	 THr7PAhyz4mdIIg5SV+atKrpxMRlHocu7trjVcTpmL/+f08N6t5W3JruLVReEd6EoJNsP
	 VaLzRCsn3wP+YqvEv1waIomtOvxYZJehO+qO5ESc93nR/7Sh0FIhitTD95r6ZQrCCpILW
	 gQcZ/Qnazfnvbpep6IBxy+t2K4MXmXkcnehmkRx6g7A3uWq1ytrYDELtIwEYhSa1aZQGX
	 PdtVM4EkZR0sBfXPmX1ZT9pSWqL+hMR1j2Y/wAe3BhKEhsnFUitiLKk2RgfppT0kYbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4y8wh2j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCC0606A334
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4y8wh2j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A59291F00936;
	Wed,  9 Dec 2026 15:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831609;
	bh=mM+nlrhKbK4WC6Y/6cYKALQYZxBYN1UNsFQbvT8nqEE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b4y8wh2jqTIoSef5oqEU9URgxNj0y4gRgWNunb08pjH3F07/GKIoYIxZjaSNej9l/
	 ZeDXHyI83ATQTra2k38AddebzZUBC1kZN2d2dZvmQdkp5RsO56xUdsm2GezBELw3Co
	 2kxAc6ePeI5G5iBlwSibsUZYjt3hSXTw6LF3xWCNZwrzu9inbFzXIyrXNYrmAvmHN2
	 +AAGafrAEMAQ/GkAvuHl8WA627zhpK6XZW3zgCF3cMLvre7x1mWlfdPkuq3SJb2bPZ
	 gM8mfaQH3lhd9VavQBZ1Ww/NqmT6YidmplCkqu5Um3lwic1cOJdc6F8cukxyr0qXey
	 8MYffWUu+fQog==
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
Subject: [PATCH v3 02/14] gpio: regmap: remove gpiochip before tearing down irqchip
Date: Wed,  9 Dec 2026 16:53:00 +0100
Message-ID: <20261209155314.2686390-3-mwalle@kernel.org>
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

From: Long Zhao <longzhao@ambarella.com>

gpiochip_remove() calls acpi_gpiochip_free_interrupts() and
gpiod_free_irqs(). Both still need the irq domain.
regmap_del_irq_chip() removes that domain, so remove the
gpiochip first.

Fixes: 553b75d4bfe9 ("gpio: regmap: Allow to allocate regmap-irq device")
Signed-off-by: Long Zhao <longzhao@ambarella.com>
Signed-off-by: Michael Walle <mwalle@kernel.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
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

