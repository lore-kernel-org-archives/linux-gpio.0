Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180134;
	b=Sf+oFf5BPU3zcY2eDNjFLewL/naoarG81nGVCjrHOShQAo1AOI4j6sjqj+tdiJM0bKv8
	 tegnGBhFZxHbq+SCtuAPNdxb99SmUPvn3sdr/OkP3XY6KcAjKjXrPnPY7rvDtLX5VoG92
	 7EdcFJU6+D5bJjJKo2uqG/XTj0Jq6ybfxDeooHTyym5NPCSrXEzAIXbo5iEGLjJsUMVdA
	 /eB3WEuCZcsgTvIT9YdtVHI5Yv4yQkifqlbZdh0k51XinzQDMuMDCA5t6pD8KdkPKaFUX
	 htCX0uWVnoHkkX46QHDuHRn4kliMBkwiKLXIkFPq5oFSypXnl5FwwI68zNuo8A0v91Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180134;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=A0LMDI2kMKRSyUvlB0FeWU4PgDwNOBFBmAWx37LUT+8=;
	b=su1iB+d/qG8CKQDI7emdmzTZI1Dj622Lf2MobmXOWP7XFY/OTWsj56GjibyBXLbN0oIC
	 TnhQwHl5xyAKBiH2I1fXwHUICOA5g86v/TMrTzgGUgqPvxAbaEC3hmO6HKPD/uOudV9Pf
	 jEsD6SJPa7vCr1iSQu36K2cLbRnEQ4rFkDN05LBtaXz4P2pfFApe3iRyoA+qbXMDCYqQN
	 PjKfxYuddlBt7lCec7tThfc9LFkIflnZ6RKYuRPztVi7uT+QSwoxsOiVphT31X/HOzKR1
	 N68fxYZxXr/mFAwXtVO0neqhBxkTUm0OssqBTPoVTAdvYDPZcuG6aGPe+UV80fUopYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRPrXybz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A39606A32C;
	Sun, 13 Dec 2026 16:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRPrXybz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 416A61F01566;
	Sun, 13 Dec 2026 16:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180134;
	bh=A0LMDI2kMKRSyUvlB0FeWU4PgDwNOBFBmAWx37LUT+8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hRPrXybzWRtwMWHsCrFHmLSSmRkkn6k/7Jnbhu0yi6akeGkYuzN15bS6c2bMGmJK0
	 qUrzp9EsgyOHxEEILwexsbdBRpHblKiQ+UhHQ9zKeZcC/B4zdbahGOZisNCvqHHEiY
	 D34mwVAhGNZI1fQGuIqPipX8NJFtXGCkGjONotqUtqnZ+Iz9krpj+LwokXQGALD07b
	 NrC6qksLdeVYFvA23g59BljgqzU8htSVA9F4zkguvOVzyP41IzZ40B6X7HsQtSvAfP
	 b3DIiXo8qk53rWgAJuxxOzz26sG88c2Meq5OmiTq9Krbha+Z2qV+DUVLfnRpSApFUq
	 DPzxEDkUSdECQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/9] gpio: mvebu: Clear and synchronise chained IRQ handlers on unbind
Date: Sun, 13 Dec 2026 16:40:30 +0000
Message-ID: <20261213164134.3360665-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213164134.3360665-1-lee@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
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

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/gpio/gpio-mvebu.c | 108 +++++++++++++++++++++++++-------------
 1 file changed, 71 insertions(+), 37 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 4273d0957cd8..8fed5ba8fe29 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1218,6 +1218,72 @@ static void mvebu_gpio_remove_irq_domain(void *data)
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
@@ -1227,7 +1293,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	unsigned int ngpios;
 	bool have_irqs;
 	int soc_variant;
-	int i, cpu, id;
+	int i, id;
 	int err;
 
 	soc_variant = (unsigned long)device_get_match_data(&pdev->dev);
@@ -1292,41 +1358,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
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
@@ -1407,7 +1439,9 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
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

