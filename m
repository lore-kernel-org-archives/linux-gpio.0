Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616294;
	b=yMMp2o1gXNeXHJ/R96XNGzrbcd8yGcMYkidmRhVOLPAL40Z+aSkqRO+8N9rlOoWmTuJ1
	 pisgEjbzYu4kX+uN/PyQAW6ds8JimobcCJfZjEsEfYQ3JPe7ZMhhPpzC05rP0lrDLnAK6
	 k7dmAR2cFgZuT/SzV432Ne6qkdFvP0RhlARS4zvGdCUnA9YIcmJjkZNSLHleh2/8F5A4A
	 cBjD4+nv0J0ghcTWr04wNGfj3CQxxOJ/qpHirz/Psxn7qh1mJuz4J2JJOYT3PkRD22F31
	 fKyNncebdE8OhLXN10MkUfm28O0dhT0yygPiXMeJfd4APlCTnN0XbsVS4+fG/wNRgCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616294;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Wbeg1IoejhUpbOA179AG1+teivVMYmN+IsQl+auOg6M=;
	b=fAnxgsYij+TJeWJuKAt+HXzGfdlocuaVzlGphmOxkDgWyhojk1D/sjss2F9J4fzt8lvE
	 0mfLDaipAS1qUdJaPW4zZ6vYbN5SqIGbAHVhTU0arkZDnfP40lpKf+bWbHtdeULeLTEL7
	 wm5w+hCoj0MLQ/i299NKugxGgdfI4eeb/oqrZbu2Lviopy8pW82lOzADto08DGD7dBL0b
	 XsTOnxCK+B9Rr5Q695jFL6GhkGdqGWySCSyLLMVA5dOfHPLks4bcI22Fm5Ckrh7FFUTGV
	 CqUj8IWwAHAaolAv7nufNpKRP9RAPgmEi5xfCqHouGurVgRlH944b9AxH/o2asZuFCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=z1rCr1ez;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41374606A32D
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 17:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41374606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=z1rCr1ez
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id A897EC026E9;
	Fri, 18 Dec 2026 17:51:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 98B086044E;
	Fri, 18 Dec 2026 17:51:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2D1B5103C1AF3;
	Fri, 18 Dec 2026 18:51:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797616287; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Wbeg1IoejhUpbOA179AG1+teivVMYmN+IsQl+auOg6M=;
	b=z1rCr1ez95D4E9lvEiKR8FMxyDiTOzoODXZYWFxVOO5uax99R2hoJVzo6dXu7+Zr9hkGxx
	I7toiwNSX9/d2oUh7uneFLavBk5W9oDIaXZ3va39r0TqskrGlcyVuHYRe6AdJ1z8eJWBf7
	vbjH/bakIGJknsBdOKSAdIVT/RC9iZZIKOa3NqWgtHi4q8S01mZOo6LFzHeftDamW0rUvr
	VUymQZTKki3s3Ep4e/77PQquB2GOhBwn+Xe/1eJIDlA3f/fOjwxJzdEJ7663LXgJViOZKv
	4K30E8645Vo1I3Pz9VVpTeDYUx9KnTu/PW/0Kcnb+iHVZMJLc0aEhgehgA2sDQ==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 18 Dec 2026 18:51:15 +0100
Subject: [PATCH 1/2] gpio: nomadik: make nmk_chip->lock a raw spinlock
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-rt-gpio-nomadik-v1-1-20f2845369c3@bootlin.com>
References: <20261218-rt-gpio-nomadik-v1-0-20f2845369c3@bootlin.com>
In-Reply-To: <20261218-rt-gpio-nomadik-v1-0-20f2845369c3@bootlin.com>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

irq_chip callbacks cannot sleep, so they cannot grab nmk_chip->lock
which is a sleeping spinlock with PREEMPT_RT=y.

The (naive) fix is therefore to turn it into a raw spinlock.

nmk_chip->lock is protecting tiny critical sections accessing hardware
registers. It is all quick and straight-forward code.

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 drivers/gpio/gpio-nomadik.c       | 14 +++++++-------
 include/linux/gpio/gpio-nomadik.h |  2 +-
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/gpio/gpio-nomadik.c b/drivers/gpio/gpio-nomadik.c
index dfb74a05c965..eb2bccede0be 100644
--- a/drivers/gpio/gpio-nomadik.c
+++ b/drivers/gpio/gpio-nomadik.c
@@ -157,14 +157,14 @@ static void nmk_gpio_irq_maskunmask(struct nmk_gpio_chip *nmk_chip,
 
 	clk_enable(nmk_chip->clk);
 	spin_lock_irqsave(&nmk_gpio_slpm_lock, flags);
-	spin_lock(&nmk_chip->lock);
+	raw_spin_lock(&nmk_chip->lock);
 
 	__nmk_gpio_irq_modify(nmk_chip, d->hwirq, NORMAL, enable);
 
 	if (!nmk_chip->is_mobileye_soc && !(nmk_chip->real_wake & BIT(d->hwirq)))
 		__nmk_gpio_set_wake(nmk_chip, d->hwirq, enable);
 
-	spin_unlock(&nmk_chip->lock);
+	raw_spin_unlock(&nmk_chip->lock);
 	spin_unlock_irqrestore(&nmk_gpio_slpm_lock, flags);
 	clk_disable(nmk_chip->clk);
 }
@@ -199,7 +199,7 @@ static int nmk_gpio_irq_set_wake(struct irq_data *d, unsigned int on)
 
 	clk_enable(nmk_chip->clk);
 	spin_lock_irqsave(&nmk_gpio_slpm_lock, flags);
-	spin_lock(&nmk_chip->lock);
+	raw_spin_lock(&nmk_chip->lock);
 
 	if (irqd_irq_disabled(d))
 		__nmk_gpio_set_wake(nmk_chip, d->hwirq, on);
@@ -209,7 +209,7 @@ static int nmk_gpio_irq_set_wake(struct irq_data *d, unsigned int on)
 	else
 		nmk_chip->real_wake &= ~BIT(d->hwirq);
 
-	spin_unlock(&nmk_chip->lock);
+	raw_spin_unlock(&nmk_chip->lock);
 	spin_unlock_irqrestore(&nmk_gpio_slpm_lock, flags);
 	clk_disable(nmk_chip->clk);
 
@@ -230,7 +230,7 @@ static int nmk_gpio_irq_set_type(struct irq_data *d, unsigned int type)
 		return -EINVAL;
 
 	clk_enable(nmk_chip->clk);
-	spin_lock_irqsave(&nmk_chip->lock, flags);
+	raw_spin_lock_irqsave(&nmk_chip->lock, flags);
 
 	if (enabled)
 		__nmk_gpio_irq_modify(nmk_chip, d->hwirq, NORMAL, false);
@@ -252,7 +252,7 @@ static int nmk_gpio_irq_set_type(struct irq_data *d, unsigned int type)
 	if (!nmk_chip->is_mobileye_soc && (enabled || wake))
 		__nmk_gpio_irq_modify(nmk_chip, d->hwirq, WAKE, true);
 
-	spin_unlock_irqrestore(&nmk_chip->lock, flags);
+	raw_spin_unlock_irqrestore(&nmk_chip->lock, flags);
 	clk_disable(nmk_chip->clk);
 
 	return 0;
@@ -669,7 +669,7 @@ static int nmk_gpio_probe(struct platform_device *pdev)
 	 * so we can simply convert the resource address, without remapping
 	 */
 	nmk_chip->sleepmode = supports_sleepmode;
-	spin_lock_init(&nmk_chip->lock);
+	raw_spin_lock_init(&nmk_chip->lock);
 
 	chip = &nmk_chip->chip;
 	chip->parent = dev;
diff --git a/include/linux/gpio/gpio-nomadik.h b/include/linux/gpio/gpio-nomadik.h
index 44c47645649c..bea1cfeae907 100644
--- a/include/linux/gpio/gpio-nomadik.h
+++ b/include/linux/gpio/gpio-nomadik.h
@@ -54,7 +54,7 @@ struct nmk_gpio_chip {
 	struct clk *clk;
 	unsigned int bank;
 	void (*set_ioforce)(bool enable);
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	bool sleepmode;
 	bool is_mobileye_soc;
 	/* Keep track of configured edges */

-- 
2.56.1

