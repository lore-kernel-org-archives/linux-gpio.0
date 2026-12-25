Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241395;
	b=cixm1KWj3VOqsJT+PapbGBxmKbCp7991BmQkfBm2377mpfDFEpxVbu53Ww02kne9CkCW
	 ACLSRZO2eAZ3JdkMkCljGb0HBUveMGsXJ/PTmrEXdWWp+8qNDcOtyfvVG8hcmNUmhK+P2
	 hiwHVv03eYeym73/tbL5jI3DrZdEuqWWySMf4lOI4rNWNZrIHBn9G+ZCWL+iB3dpDnnbC
	 PNLtIyv8zH4Nm/+fbL4yOr6b2FS5gXSAnTz/ZglQF0Yz9gvLfzDwI5W8L/K6NIB/sm+XD
	 uXTJynZnXybTGUrPlQRPAlrg3Tztksupkj7E7Uk59K3pk9eXNN0M0cvSWAgmujKvfkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nspn8dF42zf5Jr+VOixTNDQLp2eVu8AMwUIin1ubjCY=;
	b=H9z1vCBva61E4D5YDHVcQmm8VZpaa8pqAEwp+5HsIK7YarZQvhv09bYRW+8EQkNJRb7h
	 QKF9L66jb4gH2Ajf/4icv27bB20ih2hTHTrqYieSyvrJ9+UUHP8KDmjQFDqhO4e2ltq/4
	 unH+DBR57zmNczwTWolR1C6v7pRWSAEZg1yQWxkgS9AINUCi33MHocoWLCcpcjeqWC93R
	 AKcEZWo4VEgEKbOYjeUC6i880iiaDhpw9I0mQfiOOY9sEvpqKRCkeh8j44PUOI4ssEya6
	 6qCMPlM+KeKXabYNy5pH3MoiY/8XO+/BIT89mVV3cQMX8OAPeOP9IY/xdkT0nKk5l2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPHxp1d5;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C2CC6606A320
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 23:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2CC6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPHxp1d5
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f7607efdb3so33926785ad.3
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 15:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241394; x=1798846194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nspn8dF42zf5Jr+VOixTNDQLp2eVu8AMwUIin1ubjCY=;
        b=YPHxp1d53uMPRc2Zy4cqr+C6rQZ/xaFV76chpILEp7vd+68Qjc41zSEbmDEkMWgtXy
         igh7AFIdpFqQM3vJwjOlUzwKyvqLObEI2IuYSrg17zfD7vnMrTsyK2vvUM72wwZkFf2J
         uhO83k2x6nxvdSWnap3WPKbUqUOn2clvyTD341pNHHtzBR3mHCyadtt6lT0yF6V+lco0
         PeNHhZybWNiL9cvSDvkhyrNj9sTmsnzvQ/bAS7zL3Y+DMfZNA3KOG8vaoFqFf55vVshq
         04eYOMPLvpgZ0S5swD3uxaCtCptj7kvJlw8Xe934g7EFUhG+auD1mryRsF6VKD49qGNk
         Cguw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241394; x=1798846194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nspn8dF42zf5Jr+VOixTNDQLp2eVu8AMwUIin1ubjCY=;
        b=2Gxw4ufipL2S5cVf8RDZboLCLdWQbZYQ8D13EJLzxIB/zqww13O/k0cVrzN6pPale9
         R8QINyiL0Meg6ieaSAS1q2OTu9SqOW9ecbrzVCX2Rywq7PA91tqiGbTs66N7ngg8iEUl
         2v8D2rYL0us7yPicRV9LErYZz506tzWi7NB1bNMFIUExWJP3OqmQtcP3mKsTLfvivi/v
         aRxZCKr8vyWrgiuDnsAmPY9dmKsyJ+pZUEM2SASVJDnOrrY+pG+2wEEIZb3wCKgGV5Wn
         I9DukgUTh1Auw1miu3WEI2QHlQGrorDZvPzO1j2gWvsZD/Q1YWmt7+3MRjdt994SSDeg
         btUg==
X-Gm-Message-State: AB4q+uEo7hV71GfDP94N6e4BsHv1ia1i3h0VDajSFZ/U0yZNAghp5LIc
	9vlpBtYlLKibWHeg1Ytquw3Es67vBNfZx5vmtpKm5Zl3AjqDNSEGBpbD
X-Gm-Gg: AZFdTZeJ4jT/qkRI2wSGoNQxKxDAcE/VSfusX3jVIED7zj5qdm8CFs6WBpoX73At1YT
	DDmVjxziKd9nJT7GUz9Um0ksJ6ec9WxmKthPcbeV3SAKmFFRjS6yDLPWoREJeORzsi16WQGOgaV
	klvwIZk4FVHnUjHoQ6IouhrrshQgxsTHSJCQOrkgJD2kMhBlgbW/WlTzDjCRGaWjDotv3+sqtWY
	cETYR5wMwD5dB1nOk4p6iIBv59Q3kpaImmAq+ec+JV5K4PcoqI+QbNLkjblvmAban4y4lU8aGB3
	xJ/SJpPMS214uj54HBiA2/UDyvH3guSwNtNb+ClJrwiF25WAOVA7Yv7wP4q+Kq5lQzl5WJpolZH
	TunNVwQ1xVT58eXWlUJqKdIRSTrBm8iHnVCkdi6zfDQGAsu6Rf6eOYZhMsSzarJRNyUQOxS55My
	6a3Z4p/Iy59ZYgaFTsxeyqcJnu6lJgVnyJrlEAO+NDLDFWX5qGCsP1KL6DCakeLz7IpQQX6ZTso
	dl5jzOCOlAP+aQs5AgQXVDYl/yGoTkv64nSY+Iw9VPE9kjhAjk8vHszNkubG6cf9ZM80poyOs6n
	zx1yL+rVswk9oxGRA58P55fSAC3SLVmGuK4p8wTy7+sE1XpO7WxxvVojmtoJ96eLJ3RBTqj/xxM
	beASYfZEDhpNRnDjmIlo0+l8S6bcsIsG0b3kLhVqmAaT/us+YzfAAQAtot2YofccTfpCPq/pUv8
	SdS0x3T/S0jfPg4AXA6J2j3CRaNrDbuYeS0MQ4SbgkmUVT2TcpdEUMDAyK5zk=
X-Received: by 2002:a17:903:9cc:b0:2f7:2f5f:a030 with SMTP id d9443c01a7336-2f772388ba3mr137302705ad.58.1798241394121;
        Fri, 25 Dec 2026 15:29:54 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52d22fsm137224075ad.75.2026.12.25.15.29.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:29:53 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v4 2/4] gpio: mvebu: remove the chained bank handlers on unbind
Date: Fri, 25 Dec 2026 15:29:36 -0800
Message-ID: <20261225232938.746244-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225232938.746244-1-rosenp@gmail.com>
References: <20261225232938.746244-1-rosenp@gmail.com>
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
the IRQ domain, before the domain goes away. An unused entry in
bank_irq[] is zero and is skipped.

Mask the GPIO interrupts of all CPUs first, with the mask-and-clear
sequence probe uses, now moved into mvebu_gpio_mask_irqs(). A handler
still running on another CPU, or a late enable_irq(), could unmask one
again from the mask cache, so set a flag under gc->lock that makes the
unmask callbacks do nothing. After that no GPIO can raise a bank
interrupt.

Then wait for an RCU grace period before removing the handlers:
synchronize_irq() cannot be used, as a chained handler does not mark
its interrupt in progress, but it runs with interrupts disabled. The
order matters on a parent chip without irq_eoi(), where
chained_irq_exit() unmasks the bank interrupt. If that happened after
the handler was replaced by handle_bad_irq(), which does not mask
anything, the bank interrupt would be left unmasked, and one that is
still asserted would fire forever.

mvebu_gpio_mask_irqs() writes the masks before it clears the edge
cause, unlike probe did, so that no edge latches in between.

Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoCs")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 123 ++++++++++++++++++++++++++------------
 1 file changed, 84 insertions(+), 39 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 93ede44b16d3..ad6140e69eaa 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -119,6 +119,9 @@ struct mvebu_gpio_chip {
 	struct irq_domain *domain;
 	int		   soc_variant;
 
+	/* Set on teardown to keep the GPIO interrupts masked, under gc->lock */
+	bool		   irqs_off;
+
 	/* Used for PWM support */
 	struct clk	  *clk;
 	struct mvebu_pwm  *mvpwm;
@@ -439,6 +442,9 @@ static void mvebu_gpio_edge_irq_unmask(struct irq_data *d)
 	u32 mask = d->mask;
 
 	guard(raw_spinlock)(&gc->lock);
+	if (mvchip->irqs_off)
+		return;
+
 	mvebu_gpio_write_edge_cause(mvchip, ~mask);
 	ct->mask_cache_priv |= mask;
 	mvebu_gpio_write_edge_mask(mvchip, ct->mask_cache_priv);
@@ -464,6 +470,9 @@ static void mvebu_gpio_level_irq_unmask(struct irq_data *d)
 	u32 mask = d->mask;
 
 	guard(raw_spinlock)(&gc->lock);
+	if (mvchip->irqs_off)
+		return;
+
 	ct->mask_cache_priv |= mask;
 	mvebu_gpio_write_level_mask(mvchip, ct->mask_cache_priv);
 }
@@ -1241,14 +1250,87 @@ static int mvebu_gpio_probe_syscon(struct platform_device *pdev,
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
 	struct mvebu_gpio_chip *mvchip = data;
 	struct irq_domain *domain = mvchip->domain;
+	struct irq_chip_generic *gc;
+	unsigned int i;
 
 	if (!domain)
 		return;
 
+	/*
+	 * Mask the GPIO interrupts of all CPUs first, and keep them masked
+	 * even if a handler still running or enable_irq() tries to unmask
+	 * one. Nothing can raise the bank interrupts after that.
+	 */
+	gc = irq_get_domain_generic_chip(domain, 0);
+	scoped_guard(raw_spinlock_irqsave, &gc->lock) {
+		mvchip->irqs_off = true;
+		mvebu_gpio_mask_irqs(mvchip);
+	}
+
+	/*
+	 * Wait for the chained handlers still running on other CPUs before
+	 * removing them, as chained_irq_exit() may unmask the bank interrupt.
+	 * synchronize_irq() cannot be used, as chained handlers do not mark
+	 * the interrupt in progress, but they run with interrupts disabled.
+	 */
+	synchronize_rcu();
+
+	for (i = 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
+		if (mvchip->bank_irq[i])
+			irq_set_chained_handler_and_data(mvchip->bank_irq[i],
+							 NULL, NULL);
+	}
+
 	irq_domain_remove_generic_chips(domain);
 	irq_domain_remove(domain);
 }
@@ -1263,7 +1345,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	unsigned int ngpios;
 	bool have_irqs;
 	int soc_variant;
-	int i, cpu, id;
+	int i, id;
 	int err;
 
 	soc_variant = (unsigned long)device_get_match_data(&pdev->dev);
@@ -1325,44 +1407,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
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
 
 	/*
 	 * The IRQ domain is set up after the gpiochip is registered, but has
-- 
2.98.0

