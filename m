Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740690;
	b=GWdN/YWjFitNM/+49E21rGhkNwcNVm8AnrjS39J/Z7+0EDyFeesIgezNDXW0128qIdqX
	 l3+0Yi+P52be9uA+v7SRGctJRDVcQEOiT/fgLRJWjBcsJL7PU4LyYpOuIhdmdt6z2p/Aq
	 BPMycKxaJnPrrkDQC5WiLyumBqsLqIVa0VFP8vvysyB/hokN085H2q8gL2sSnhO+JLLKo
	 L/H0b/goLH6xeap8UCw8lst/sKdMs0Q04EE7ucGDya53LaI44Dj5apQ+Gn5Zr+eoPrtwW
	 7Za3/yoKpl5COIWq5OHw/5s792HxMYPYBnQr5WTXMD821tRGh3MhKKMLaH4QEf82Sdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740690;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OfSzPeCO++I8QQ6cE/EYmd29dKyBm5P1JbiF4RtacmY=;
	b=oLg2yiLz85i3eJ4uADqz8jR4OAfPxZOuXAVhGV8iDUuXPDXCF3qV/xrMGToNgBsPqQUB
	 voRzFmgzAfGillbfTnGdRWQC9A2dOtey9A/6nIuRAhqco5Ig+3RFkIfI8RufEuuTXugMN
	 amCiGdhObxIf59gD17whrFVVfRsTZNqwO9dNuHYVdEhhrBkC7sDapcQ6zhiOcmUC+XhZa
	 RpxTAg3SYjxo6R4OZlMPKXZvnAgv83wiX6JW82Wn45Djpo6FzuIJX0J5JAxHfISw8xpkH
	 zDbFfvfYyeeXsNHNEyKMZmJTtUVR/7223/S/CqEp7m30/fIIZZOhyMlTW7vIPbQ6aRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbhKdpfA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2584606A335;
	Tue,  8 Dec 2026 14:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbhKdpfA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9DD21F00A10;
	Tue,  8 Dec 2026 14:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740689;
	bh=OfSzPeCO++I8QQ6cE/EYmd29dKyBm5P1JbiF4RtacmY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RbhKdpfAks3r0Tk9hFTyvMOl6/Es7CJF9n2zkpA7Tos2OQ4tSUeXF/7UPXXuJID02
	 jcf7bNA/5k3rDERc+MdFHAJVkRjIpRCylm3yq+XDJFlrrCvGhrR7Sh42NcE9yiPQsg
	 PdnpoW5hs6iObsTLPPu6Ze4SfaUaImZg2Dr0ujFsdyBdWxzvacfCnDLhu6tYIRdKhq
	 I65tA1icWyJrHtJ5el7an37qnyN4QVeNdsgHI9mHj8e4nNLuqevNXmOcBJciQVDUgy
	 WH5E1nM03MVs5NFnUSLOc8Am/iD0NHN++TR/25XQmzFG/Mx0PF2xhnF00YYAnfnuJa
	 +PU3OA3rCfWQw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Jason Cooper <jason@lakedaemon.net>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/9] gpio: mvebu: Clear and synchronise chained IRQ handlers on unbind
Date: Tue,  8 Dec 2026 14:36:23 +0000
Message-ID: <20261208143729.732005-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208143729.732005-1-lee@kernel.org>
References: <20261208143729.732005-1-lee@kernel.org>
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

mvebu_gpio_probe() installs chained IRQ handlers via
irq_set_chained_handler_and_data() for up to four bank IRQs, but the
driver never removes them on unbind or probe error.  When devres frees
mvchip and tears down mvchip->domain, any subsequent or in-flight
interrupt invokes mvebu_gpio_irq_handler() with a dangling mvchip
pointer, causing a use-after-free.

Factor out mvebu_gpio_mask_irqs() and register a devm cleanup action
to mask all GPIO interrupts, detach each chained bank IRQ handler with
irq_set_chained_handler(..., NULL), wait for any in-flight hardirq
handlers with synchronize_rcu() while handler_data remains valid for
chained_irq_exit(), re-mask the GPIO interrupts in case an in-flight
handler re-enabled a level line, and then clear handler_data with
irq_set_handler_data(..., NULL).

Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoCs")
Closes: https://sashiko.dev/#/bug/linux-c18819e9-083d-4361-86c2-a791751387d9
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Detach chained handlers with irq_set_chained_handler(..., NULL), synchronise with synchronize_rcu(), re-mask GPIO interrupts, and clear handler_data afterwards
 - Drop Stable tag per Andrew Lunn

 drivers/gpio/gpio-mvebu.c | 108 +++++++++++++++++++++++++-------------
 1 file changed, 71 insertions(+), 37 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 8cb240a46a17..5c154b31ce97 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1182,6 +1182,72 @@ static void mvebu_gpio_remove_irq_domain(void *data)
 	irq_domain_remove(domain);
 }
 
+static void mvebu_gpio_mask_irqs(struct mvebu_gpio_chip *mvchip)
+{
+	switch (mvchip->soc_variant) {
+	case MVEBU_GPIO_SOC_VARIANT_ORION:
+	case MVEBU_GPIO_SOC_VARIANT_A8K:
+		regmap_write(mvchip->regs,
+			     GPIO_EDGE_CAUSE_OFF + mvchip->offset, 0);
+		regmap_write(mvchip->regs,
+			     GPIO_EDGE_MASK_OFF + mvchip->offset, 0);
+		regmap_write(mvchip->regs,
+			     GPIO_LEVEL_MASK_OFF + mvchip->offset, 0);
+		break;
+	case MVEBU_GPIO_SOC_VARIANT_MV78200:
+		regmap_write(mvchip->regs, GPIO_EDGE_CAUSE_OFF, 0);
+		for (int cpu = 0; cpu < 2; cpu++) {
+			regmap_write(mvchip->regs,
+				     GPIO_EDGE_MASK_MV78200_OFF(cpu), 0);
+			regmap_write(mvchip->regs,
+				     GPIO_LEVEL_MASK_MV78200_OFF(cpu), 0);
+		}
+		break;
+	case MVEBU_GPIO_SOC_VARIANT_ARMADAXP:
+		regmap_write(mvchip->regs, GPIO_EDGE_CAUSE_OFF, 0);
+		regmap_write(mvchip->regs, GPIO_EDGE_MASK_OFF, 0);
+		regmap_write(mvchip->regs, GPIO_LEVEL_MASK_OFF, 0);
+		for (int cpu = 0; cpu < 4; cpu++) {
+			regmap_write(mvchip->percpu_regs,
+				     GPIO_EDGE_CAUSE_ARMADAXP_OFF(cpu), 0);
+			regmap_write(mvchip->percpu_regs,
+				     GPIO_EDGE_MASK_ARMADAXP_OFF(cpu), 0);
+			regmap_write(mvchip->percpu_regs,
+				     GPIO_LEVEL_MASK_ARMADAXP_OFF(cpu), 0);
+		}
+		break;
+	default:
+		WARN_ON_ONCE(1);
+		break;
+	}
+}
+
+static void mvebu_gpio_remove_chained_handlers(void *data)
+{
+	struct mvebu_gpio_chip *mvchip = data;
+
+	mvebu_gpio_mask_irqs(mvchip);
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
+		if (mvchip->bank_irq[i] > 0)
+			irq_set_chained_handler(mvchip->bank_irq[i], NULL);
+	}
+
+	/* Wait for any in-flight hardirq chained handlers to complete. */
+	synchronize_rcu();
+
+	/*
+	 * Re-mask GPIO interrupts in case an in-flight handler unmasked a
+	 * level interrupt before synchronize_rcu() completed.
+	 */
+	mvebu_gpio_mask_irqs(mvchip);
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
+		if (mvchip->bank_irq[i] > 0)
+			irq_set_handler_data(mvchip->bank_irq[i], NULL);
+	}
+}
+
 static int mvebu_gpio_probe(struct platform_device *pdev)
 {
 	struct mvebu_gpio_chip *mvchip;
@@ -1191,7 +1257,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	unsigned int ngpios;
 	bool have_irqs;
 	int soc_variant;
-	int i, cpu, id;
+	int i, id;
 	int err;
 
 	soc_variant = (unsigned long)device_get_match_data(&pdev->dev);
@@ -1256,41 +1322,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	/*
 	 * Mask and clear GPIO interrupts.
 	 */
-	switch (soc_variant) {
-	case MVEBU_GPIO_SOC_VARIANT_ORION:
-	case MVEBU_GPIO_SOC_VARIANT_A8K:
-		regmap_write(mvchip->regs,
-			     GPIO_EDGE_CAUSE_OFF + mvchip->offset, 0);
-		regmap_write(mvchip->regs,
-			     GPIO_EDGE_MASK_OFF + mvchip->offset, 0);
-		regmap_write(mvchip->regs,
-			     GPIO_LEVEL_MASK_OFF + mvchip->offset, 0);
-		break;
-	case MVEBU_GPIO_SOC_VARIANT_MV78200:
-		regmap_write(mvchip->regs, GPIO_EDGE_CAUSE_OFF, 0);
-		for (cpu = 0; cpu < 2; cpu++) {
-			regmap_write(mvchip->regs,
-				     GPIO_EDGE_MASK_MV78200_OFF(cpu), 0);
-			regmap_write(mvchip->regs,
-				     GPIO_LEVEL_MASK_MV78200_OFF(cpu), 0);
-		}
-		break;
-	case MVEBU_GPIO_SOC_VARIANT_ARMADAXP:
-		regmap_write(mvchip->regs, GPIO_EDGE_CAUSE_OFF, 0);
-		regmap_write(mvchip->regs, GPIO_EDGE_MASK_OFF, 0);
-		regmap_write(mvchip->regs, GPIO_LEVEL_MASK_OFF, 0);
-		for (cpu = 0; cpu < 4; cpu++) {
-			regmap_write(mvchip->percpu_regs,
-				     GPIO_EDGE_CAUSE_ARMADAXP_OFF(cpu), 0);
-			regmap_write(mvchip->percpu_regs,
-				     GPIO_EDGE_MASK_ARMADAXP_OFF(cpu), 0);
-			regmap_write(mvchip->percpu_regs,
-				     GPIO_LEVEL_MASK_ARMADAXP_OFF(cpu), 0);
-		}
-		break;
-	default:
-		BUG();
-	}
+	mvebu_gpio_mask_irqs(mvchip);
 
 	err = devm_gpiochip_add_data(&pdev->dev, &mvchip->chip, mvchip);
 	if (err)
@@ -1371,7 +1403,9 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 		mvchip->bank_irq[i] = irq;
 	}
 
-	return 0;
+	return devm_add_action_or_reset(&pdev->dev,
+					mvebu_gpio_remove_chained_handlers,
+					mvchip);
 }
 
 static struct platform_driver mvebu_gpio_driver = {
-- 
2.56.1.987.g2ec0ab4260-goog

