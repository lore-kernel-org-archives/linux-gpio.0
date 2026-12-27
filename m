Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412018;
	b=Pg+07xVa0DCxwqEMoHUrnEA5SazGvSu1ZCmSw4QwslOiLIpklvcj1w2tBjautlIYvCsH
	 CE2pw5ghAeDU9O+7nHbZAS5+aQjyD1HdknW/lDa2ST+fh8bR7TuBgPko8dx3uluSPNpab
	 pH8cQOkTU6w5d7RqvNX5Vg8FCo9N33XhUm3wF5znMgv0+wgJQy89FJXxVsdNI3fKWwg78
	 mP1WyJfcRQkO/TcZynL4tsT92jMm43b/HMsOFGrTfHw99o5Dqlz27h05cBD3/ze+U9poN
	 CRcCX0hafZrYHHtcuczRiKTPuD4EeEctAofWSTHGPtw1GcCw6e+lp0DfHe5kqedA7AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KnTjUF/mh6SN0F2ZacF9o/y0yUS1Nng/ph9VEk3lN28=;
	b=oVzcT36hG7vo+EgLC3lZgJjJifAzqcldKFdqvPseq1eSPHqbKW4oYO3XBfYEy96Vi4+T
	 +r9F4hL5DrciAFziHelnp0Q03Ejo/QBtR0eWLwzU7zKQauCsLgiVBrNnfMhgrHfo+rpUl
	 MLa44jTPNDuSrMvdTnpVdHN+O9xxo4ql6FftD/wrgMzClt3q1U6FydNAqAojJoukMpzJf
	 uRHJfswCGjKJSzoaup1IE4tYgA0oHNmkN06BnZ9YyRvsjT2+NPPhE1YZ5WWIn28RC0gK3
	 xV42l2uOIT4+91IdajWEq51HtILs/9gQKyZpbljTOrvIe4kadryW02WWv8BrTX6Vcdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuzMcw7Z;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6D56D606A31F
	for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 22:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D56D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuzMcw7Z
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1d6231bbce7so2826486c88.0
        for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 14:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412017; x=1799016817; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KnTjUF/mh6SN0F2ZacF9o/y0yUS1Nng/ph9VEk3lN28=;
        b=KuzMcw7ZLgkKWYBoetoSt4kdqIt5VgUgAw2LDUAx8MnYYQatSrneZYYuAMDiVr7NS7
         DvwRoszH1lqFIEw2HPRwriFL0bGJ7WfghO3FgG9vkBQLEfJDQxIPvb16+W8Li5xQAYkC
         L1o7pkuY2wOqqg9hDsWZII8blYiNFOvhitJmabhiRjhd9rxysiVszdUnn8OpFrv0dCMw
         H0yAfZvfSXwMjXVjpGd7ajaDTPzJ3zHntW1xHjzoHYAxI89vj7+mw0IrEEAMvPrchQGW
         JGwiE99I2zCHg32p3Urqo598dNheOjpxD46v8eCl7MIAdmut19VX4ibQlZx18ElEZ0eV
         Wudg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412017; x=1799016817;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KnTjUF/mh6SN0F2ZacF9o/y0yUS1Nng/ph9VEk3lN28=;
        b=KGIhkDCbbZ5XIt2YXUdr6vUw3kOlhxije8t2+8TCrnJM3zYmrr2c109BQGKcvDB3pE
         dVf1hm4XVHk8XJAz7XDyct5dqeuIQnlcPrrwljgbR4j2lL6dN5rRjZdN1UXQCntYObsz
         0glzaffBBrDL5pzTIlmBLI2ag5BRR07FwAIF8zS5M4sRSPKpPgNQQylvfYVG9vqC1yrk
         8OE4ERa8MyuwrHSNwJCKyYyfV7CTbOH9pJNzSZulGSt3lUryIslJU1smGcTRUazVxjsJ
         xQtrRkfGXxE3R0/fLMTYRLMI1Bl/ZJsalk+YrwOoUCtZTaAVg9qijtanG491CamxTl/4
         +ijg==
X-Gm-Message-State: AB4q+uG9dq+X263epYGX1Mh7rduBhiy+NsD9TrucojiyHVpDG7SIKO7/
	Het4PjKkvsoZNR3IuKltp7u7XMnH58ziG7Zt8dLJXEjly5da48asXYF8
X-Gm-Gg: AZFdTZcjRUIg8oXvJF3Lfw+rbelQs7plerOLxphBEBjKOBcvh0p08iZRAq3+4/KHKP4
	LwiuWSJ4q70VVCjcVKIsfQMIh3PqJETW/OBSqi3GKKcTjAoPZW+G53XuhgmA4qgNn9MHxlDVO8e
	yGQN5WCfQqJm44z+1P12Sz96FlTjnzpXqEQAm/RxJYlPYs3FFeIn9goJeHHS8WTbQ5j7zQEs8yL
	C9aWNXKUA2+CpvSxGtw45qPUygB4gD+eVSpU8jpmeblAlD3u9ZCyq+I72CQnmRnu/AcUqW79WMy
	H23FCdJflg0JyZMxDOZoXm56rBLKXOzH6N/6SKXbwQaLNT+nWIf9msRss2dv55PaxJQCx6ztYAP
	wShacqKYey0RrXJx5mi0yM4k+CG41T61n+YPnH8mdUI0Ks9wO1dBAJYEKrfM9SRdY7vOxeErohf
	nESAjrLyef1wG/NdAUAAH8JI5eO5vCkgfQloW0Rk8rOgfh+W7jvqTehGIX5h7Wp2VG11u1Ncw5z
	mz03DUf4KyFckV5Fa5jlx3zwnqBRe1QPIdzpjSWvTGPPWP/PMuMh9SU2ecMyp4eHnTch3OtBWdB
	8orhOS7MlaS/zKvfcd29/BAsiOGl1DEl4URERHKxemwAtg73it+k0DJG3ifk0q9cQtSrMKBfvBq
	tSJ1Np60Ge2CTkir7ztx72nAy4Hql2jqyMW2/B1cT3Hv6/sxBEMdcmtzmPm7KDMyAfM4xXpBb0W
	i17fHZVoFY/G53DZfdJQbm7Ec2TZY7VF7dc9Rtp2QP7SVOwduXgHwndYnIDOA=
X-Received: by 2002:a05:693c:8809:20b0:38d:1c2:d943 with SMTP id 5a478bee46e88-38d01c2daf6mr16946277eec.29.1798412017424;
        Sun, 27 Dec 2026 14:53:37 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm20955804eec.6.2026.12.27.14.53.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:53:36 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Jason Cooper <jason@lakedaemon.net>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>,
	Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v5 2/4] gpio: mvebu: remove the chained bank handlers on unbind
Date: Sun, 27 Dec 2026 14:53:27 -0800
Message-ID: <20261227225329.55358-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227225329.55358-1-rosenp@gmail.com>
References: <20261227225329.55358-1-rosenp@gmail.com>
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
again, so set a flag under gc->lock that makes the unmask callbacks do
nothing. The mask callbacks write the rest of the mask cache back to
the hardware, which would unmask the other lines, so clear the cache as
well. After that no GPIO can raise a bank interrupt.

Then wait for an RCU grace period before removing the handlers:
synchronize_irq() cannot be used, as a chained handler does not mark
its interrupt in progress, but it runs with interrupts disabled. The
order matters on a parent chip without irq_eoi(), where
chained_irq_exit() unmasks the bank interrupt. If that happened after
the handler was replaced by handle_bad_irq(), which does not mask
anything, the bank interrupt would be left unmasked, and one that is
still asserted would fire forever.

A bank interrupt that was already pending in the parent can still enter
the handler after that, until it is removed. Wait for a second grace
period before anything the handler uses is freed, and only then clear
the handler data: with NULL data the handler returns early, without the
irq_eoi() the parent needs.

mvebu_gpio_mask_irqs() writes the masks before it clears the edge
cause, unlike probe did, so that no edge latches in between.

Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoCs")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 139 +++++++++++++++++++++++++++-----------
 1 file changed, 100 insertions(+), 39 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 93ede44b16d3..f84889d24f5f 100644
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
@@ -1241,14 +1250,103 @@ static int mvebu_gpio_probe_syscon(struct platform_device *pdev,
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
+	 * one. The mask callbacks write back the whole mask cache, so clear
+	 * that too. Nothing can raise the bank interrupts after that.
+	 */
+	gc = irq_get_domain_generic_chip(domain, 0);
+	scoped_guard(raw_spinlock_irqsave, &gc->lock) {
+		mvchip->irqs_off = true;
+		for (i = 0; i < gc->num_ct; i++)
+			gc->chip_types[i].mask_cache_priv = 0;
+		mvebu_gpio_mask_irqs(mvchip);
+		/* Read back to flush the posted writes. */
+		mvebu_gpio_read_level_mask(mvchip);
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
+			irq_set_chained_handler(mvchip->bank_irq[i], NULL);
+	}
+
+	/*
+	 * A bank interrupt that was already pending may have entered the
+	 * handler just before it was removed. Keep the handler data until it
+	 * is done, as it needs mvchip to complete the interrupt.
+	 */
+	synchronize_rcu();
+
+	for (i = 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
+		if (mvchip->bank_irq[i])
+			irq_set_handler_data(mvchip->bank_irq[i], NULL);
+	}
+
 	irq_domain_remove_generic_chips(domain);
 	irq_domain_remove(domain);
 }
@@ -1263,7 +1361,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	unsigned int ngpios;
 	bool have_irqs;
 	int soc_variant;
-	int i, cpu, id;
+	int i, id;
 	int err;
 
 	soc_variant = (unsigned long)device_get_match_data(&pdev->dev);
@@ -1325,44 +1423,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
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

