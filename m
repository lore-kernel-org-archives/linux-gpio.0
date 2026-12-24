Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091000;
	b=yyWiB5CdXtUlXjQOPLq56JpkW+ORIaKduSCWiB2j9RHAasrlOLbcXYgG9yz//SZg/P+T
	 r4TjUse9/a9iXA6O1gDPEluJNCIapxsm9Ko1vytUX+vLcQAJo/8vetit3Ssj6o5H7URcK
	 TyqhfTiDtdzRnDnsoHHNYNUbxoVA5coDW4nhCSpcIIpHzIYbtGloAlmijtKtLkTjvOWJ9
	 GQXmB+YMdajGNKqwZBhiG3GUPb1RVfb7V+MyZPA7zg4iUP7HSMkb9K2NChXE90vZC7McK
	 1cGJGRjPTkW3PbqkoCuhaQ/4T3HeTvuQqM+iTlte7jRHBm3+YOE24Z1WEopGn41oF4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mbWDyxY2oqC/Q8MgMYywxYieDTugqKI+s4EuXqOgZ7g=;
	b=skxmvf+nkKX7Zb0aQ7OXe/QpU0RaLcQaxzO+k5i9+Kg5e4POplO9Z1wmkXkSqa4+bUVV
	 tkbx3W51hs51hxUqxonkivbS4JatNuuPEPaDZ82GvWqoMMLYWonMbJDmBq9ivLPt8swS5
	 lmqRQcC7RVjB1OtosAjBBi5X/oFHIgv6TzoYzHqldyRZf3uS7sVgZAMEo6DEQxO5E7c/O
	 CXe+W6yBkQDtr1EJI9FUW6+TISDj+ik0UX4e0THojRmZcy4RahESGugTyCHNH3Ygkbds9
	 FtIluuPPoRQfSDfcWnj6q8XW9TQMikCl2qHEol7hUj4WCOEPxExSkj6wDR9hu5hkgXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iyz1pxae;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A01EA606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 05:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A01EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iyz1pxae
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f2468a852dso1252762b3a.3
        for <linux-gpio@vger.kernel.org>; Wed, 23 Dec 2026 21:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798090999; x=1798695799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mbWDyxY2oqC/Q8MgMYywxYieDTugqKI+s4EuXqOgZ7g=;
        b=iyz1pxaeuwWzrSXZQqUyuJS+uENySo65Vx2Hky/9GX7Bkc0yCxoxHAS3rLc+vuFWD2
         Uk73hMtloHkJy5jyTh1EIBzDhxJ90CK5/NNV/h2FHIzWcrKZsslA7+sS6QfTo/StNz3M
         0edkXQ99v4jkv5vE65E37s6ECmbyS3ubpZDxjO+nuRksjFR0lN3EHktDvuTEn9Bo+AB1
         Cjk37GnwYj4UxvIsWWFoI/59rE678Lt9/4bH4MQWvCcpeBhKAXx2MRAbHpm9V49tn6Y6
         W4Q/Z3fxLxtBQE2AtCVq4WEuU/mIu3zVeFLfiYAcuxV9RvnAM2uM95b+nbHmrCebDVRD
         QC2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798090999; x=1798695799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mbWDyxY2oqC/Q8MgMYywxYieDTugqKI+s4EuXqOgZ7g=;
        b=2GqBbfcAEiPxbYlmD6j9M1dPXSm0KTXqb3v5SwOkajWl2rGIGDfJl71v4RS2ufuLiM
         mMo5TaGRFwRHgjQS/dMNk6xyjAaRC1jzgDT/qrkNI3Rrdfb3lulyMp0bpwkxxJnl3nL5
         liqTLqYlpq3s+mucXn0Uj0dYK+xZhGui1jh6UCA3/qe48Y4anuUxOZvDo1G27JXdy1VY
         eayOX+Y1FFOpbPrhQ3sVdvKaFqfsyvAGDqnxVcl08I4Qa2jCmerKxRv/iP5JhJ3GCeb3
         mixVJFErIWwFOD6DMy7rZYG5pAzKEMtmMbReD1QaYycOXpDcu2M+sxiwDUfQQIfzPCRF
         0WiA==
X-Gm-Message-State: AB4q+uEXFshVTtHU+MRNm3qGXyuFVxsAjtxWBI/nyC8QbKqztqdaCGFX
	bWignCZ4/SgtfFhdboZ8FbzKRtOOTbXnscTklHKk+KMfVEJ1nE6H6yIA
X-Gm-Gg: AZFdTZc3WurZZDvURw1G1WAjtWtRUWxuEGV1pqMz42g8C0RfIrSWnmzKgpOU1C+9dkw
	wH8rk9abkrB7ryz0OFMQ+5oZVoRyZnQevwroTop7OCF2Hxa4Rsj0+nVv8f9fz0XhcuddA901Azw
	o+xAHcZ2Qxnn6E/A96GvUZyglYRZS28E5ZvvJbZfOwphy8eE7Y9qjAs53S8S1NuZc6kgUWan+ZK
	UZTK7QtYJcRgPGTnVm6R2yFtUIIzZYhdasAp9saKFoith+TuW4YU/0FYaFZ/6jSDFgGoirXqd0v
	WLjxwRveEGBE3PpC41THzv+SL3Nk52qSAm2ATe+wredktVyTzdh6NlM4calbrSuG82Z9T1rKvTa
	EHw8YBAYtseCt4DW+gI0svy+gCaYcbGuDImbL5yAYWnXWGtPNshgnkUwxMhqiwvDYKYr6yi+BUg
	fq27gHM8cqB1H3OzednP+rxxWWHa4xVnQhBANfHw2eWTVflj+oZZUBQFQDWGMmogCi+N9TkD46G
	0SjG4XcSoh+wLazbxIn+4lwVtE3Z4PvE9oWpZ6Qj9i1HPShGQQEEHJZdb7p0DusENYH6Y2VBJOo
	N0gFxebXCcipa/wSZWJuKBZGdpzRXy0XAZ/7CnyZcB0bhrhCnA5EWP4S11fZKX57mrz+9ysUnig
	2nHc+5MDcUBNHJIPYjMHusj6cTZBj/1tTwleEoSizq/EV/pi1vWjtJDHDqBohpvtfxHN20FIRnz
	PdjtCOYPejbuDnegn0ccDjZqGVN0JmNuzr2Hq7nIw8Oh1hphBp1R7cwg9C5fo0M31XY7zISzDm7
	Bal+lD2
X-Received: by 2002:a05:6a00:98f:b0:8ef:f4b:c49b with SMTP id d2e1a72fcca58-8f274e27fa0mr6444535b3a.45.1798090998859;
        Wed, 23 Dec 2026 21:43:18 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm12598436b3a.35.2026.12.23.21.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:43:18 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Jason Cooper <jason@lakedaemon.net>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>,
	Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v3 1/4] gpio: mvebu: remove the chained bank handlers on unbind
Date: Wed, 23 Dec 2026 21:43:08 -0800
Message-ID: <20261224054311.1173518-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224054311.1173518-1-rosenp@gmail.com>
References: <20261224054311.1173518-1-rosenp@gmail.com>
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

Probe installs mvebu_gpio_irq_handler() as the chained handler of each
bank interrupt, with the devm-allocated mvebu_gpio_chip as its data,
but nothing removes it again. The driver can be unbound through sysfs,
after which a bank interrupt still runs the handler on the freed
mvebu_gpio_chip and IRQ domain.

Remove the chained handlers in the devm action that already removes
the IRQ domain, before the domain goes away. The action now takes the
mvebu_gpio_chip so it can reach the bank interrupts; an unused entry
in bank_irq[] is zero and is skipped.

A handler may already be running on another CPU when the action runs.
Removing the handlers masks the bank interrupts, then wait for an RCU
grace period before anything is freed: synchronize_irq() cannot be
used, as a chained handler does not mark its interrupt in progress,
but it runs with interrupts disabled. Only clear the handler data
after that, so the handler never sees it NULL and returns without the
EOI from chained_irq_exit().

The handler still running may unmask a level GPIO interrupt from the
mask cache, and on a parent chip without irq_eoi() its
chained_irq_exit() unmasks the bank interrupt again. So mask the GPIO
interrupts only after the grace period, with the mask-and-clear
sequence probe uses, now moved into mvebu_gpio_mask_irqs(); nothing
can raise the bank interrupt after that. The helper now writes the
masks before it clears the edge cause, so that no edge latches in
between.

Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoCs")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 119 +++++++++++++++++++++++++-------------
 1 file changed, 78 insertions(+), 41 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index cda84338e1ee..ada70d2d15fc 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1235,9 +1235,83 @@ static int mvebu_gpio_probe_syscon(struct platform_device *pdev,
 	return 0;
 }
 
+/*
+ * Mask and clear all GPIO interrupts of the bank. Mask before clearing the
+ * edge cause, so that no edge latches in between.
+ */
+static void mvebu_gpio_mask_irqs(struct mvebu_gpio_chip *mvchip)
+{
+	int cpu;
+
+	switch (mvchip->soc_variant) {
+	case MVEBU_GPIO_SOC_VARIANT_ORION:
+	case MVEBU_GPIO_SOC_VARIANT_A8K:
+		regmap_write(mvchip->regs,
+			     GPIO_EDGE_MASK_OFF + mvchip->offset, 0);
+		regmap_write(mvchip->regs,
+			     GPIO_LEVEL_MASK_OFF + mvchip->offset, 0);
+		regmap_write(mvchip->regs,
+			     GPIO_EDGE_CAUSE_OFF + mvchip->offset, 0);
+		break;
+	case MVEBU_GPIO_SOC_VARIANT_MV78200:
+		for (cpu = 0; cpu < 2; cpu++) {
+			regmap_write(mvchip->regs,
+				     GPIO_EDGE_MASK_MV78200_OFF(cpu), 0);
+			regmap_write(mvchip->regs,
+				     GPIO_LEVEL_MASK_MV78200_OFF(cpu), 0);
+		}
+		regmap_write(mvchip->regs, GPIO_EDGE_CAUSE_OFF, 0);
+		break;
+	case MVEBU_GPIO_SOC_VARIANT_ARMADAXP:
+		regmap_write(mvchip->regs, GPIO_EDGE_MASK_OFF, 0);
+		regmap_write(mvchip->regs, GPIO_LEVEL_MASK_OFF, 0);
+		for (cpu = 0; cpu < 4; cpu++) {
+			regmap_write(mvchip->percpu_regs,
+				     GPIO_EDGE_MASK_ARMADAXP_OFF(cpu), 0);
+			regmap_write(mvchip->percpu_regs,
+				     GPIO_LEVEL_MASK_ARMADAXP_OFF(cpu), 0);
+		}
+		regmap_write(mvchip->regs, GPIO_EDGE_CAUSE_OFF, 0);
+		for (cpu = 0; cpu < 4; cpu++)
+			regmap_write(mvchip->percpu_regs,
+				     GPIO_EDGE_CAUSE_ARMADAXP_OFF(cpu), 0);
+		break;
+	default:
+		BUG();
+	}
+}
+
 static void mvebu_gpio_remove_irq_domain(void *data)
 {
-	struct irq_domain *domain = data;
+	struct mvebu_gpio_chip *mvchip = data;
+	struct irq_domain *domain = mvchip->domain;
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
+		if (mvchip->bank_irq[i])
+			irq_set_chained_handler(mvchip->bank_irq[i], NULL);
+	}
+
+	/*
+	 * A chained handler may still be running on another CPU, and
+	 * synchronize_irq() cannot wait for it as chained handlers do not
+	 * mark the interrupt in progress. They run with interrupts disabled,
+	 * so wait for an RCU grace period instead.
+	 */
+	synchronize_rcu();
+
+	/*
+	 * Mask the GPIO interrupts only now: a handler that was still running
+	 * may have unmasked a level interrupt from the mask cache, and its
+	 * chained_irq_exit() may have unmasked the bank interrupt again. With
+	 * every GPIO interrupt masked, nothing can raise the bank interrupt.
+	 */
+	mvebu_gpio_mask_irqs(mvchip);
+
+	for (i = 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
+		if (mvchip->bank_irq[i])
+			irq_set_handler_data(mvchip->bank_irq[i], NULL);
+	}
 
 	irq_domain_remove_generic_chips(domain);
 	irq_domain_remove(domain);
@@ -1252,7 +1326,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	unsigned int ngpios;
 	bool have_irqs;
 	int soc_variant;
-	int i, cpu, id;
+	int i, id;
 	int err;
 
 	soc_variant = (unsigned long)device_get_match_data(&pdev->dev);
@@ -1314,44 +1388,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	if (err)
 		return err;
 
-	/*
-	 * Mask and clear GPIO interrupts.
-	 */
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
@@ -1378,7 +1415,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	}
 
 	err = devm_add_action_or_reset(&pdev->dev, mvebu_gpio_remove_irq_domain,
-				       mvchip->domain);
+				       mvchip);
 	if (err)
 		return err;
 
-- 
2.56.1

