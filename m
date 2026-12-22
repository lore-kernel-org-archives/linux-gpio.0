Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936278;
	b=3bC/75bnjsAeKRnrKSzvjkAiH+9o16CTYSWuYUmC+BKVrJ07TJpt9PAKJmcP3ZSRB9kI
	 hDZTFBN8l+6fT9gGTGSeSYt14N9ETFGGm+zE5BlhUrGgAs+zkJGIX6RythJMMAlNjBrZ/
	 t0gdNSGBDAfeFxDqF9F/69f/kLoXxhOUZpCxWWzqZLbc+l3yO8IBT3ow4hLi874/dKorB
	 WtV9cUNl2vOCMqumGi8PEvikvyJjBzdeDWsuvijyaoqRp8FaFsQhMchpScRK+CrJ1UrTq
	 gcEeC6cxRFEFyOQyJl4Umz/gIM5c+gp/AwT4+xwGcnj74vANuIkIAIR4zv2BXnAbM3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936278;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/LELgQucie8NduY6cwHSftDUJzLNVAduECT9ydWynN4=;
	b=CXTu2FZ+e84x+V8TdshNpDLAa2ealnCtZHsCmRTmI5RCwC06W1smM95e0K8YATSUherr
	 RQsNQlXeZ6v4BqpYPJ0xxvBfrOaou7KUHgYqW9di1HTGM0RbkcOD+MD8/QTdk+sImYBKS
	 rblgMOw32CuH2rKe5rAO08WTS25FD95x1eJd96PGPEEZ3H+19WHF3urHllfraQR/ojRZe
	 yfADc/7yYBO8QlcIk2sdSGrQy4zs+83Nt9w2AU2j/x7Oi3kdZ50GbxFomuV8kH1mUYTw4
	 6vUx2on6bXWi7mlsQeCOI9uBQexvzF1xIPMz6SUYmlfvNChH5AR/ORGNQXcSilgi1Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YAaMVWH1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0521606A31A;
	Tue, 22 Dec 2026 10:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YAaMVWH1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 675AD1F000D9;
	Tue, 22 Dec 2026 10:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936277;
	bh=/LELgQucie8NduY6cwHSftDUJzLNVAduECT9ydWynN4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YAaMVWH1JXAodXF+yzJZgf8cEB6tZbpRO6Z/hIg8gwT1d1d814a9YDTo1peGDEZOT
	 nr7LT59Rn9MEdwlJFWaGXKEL294jgDRFRAN+FbUtM5WA0L7fGDNzt3NQ4fnA0Q322C
	 4hwx8FaRgc9tXYv/2vQnYEWU9Aiqhlsr197S6z1e2aanLQsgH9ASQNiiBMnJHbrtYX
	 VNY3Bg3a755ZB9ctFzHX2Oo6USlmgWLUwYFeuric+5WpgLB1ctf6Ww2RbbeZGXqB42
	 lGek4BdFqc6toOKFNL3ielPSGvnAxrp3e11ihIzjo2doTG44m5n7Bnk9Rwcp3MzHHX
	 yMh0shGonVx5Q==
Message-ID: <sashiko-outbox-284169@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] gpio: atcgpio100: Add ATCGPIO100 GPIO driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "CL Wang" <cl634@andestech.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222103020.557215-3-cl634@andestech.com>
References: <20261222103020.557215-1-cl634@andestech.com>
 <20261222103020.557215-3-cl634@andestech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 10:44:37 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] gpio: atcgpio100: atcgpio_irq_handler() does not mask status by
  int_en
- [Medium] gpio: atcgpio100: atcgpio_set_debounce() clears enable bit on
  -ENOTSUPP
- [Medium] gpio: atcgpio100: atcgpio_resume() fails to clear non-wakeup
  IRQ state
- [Medium] gpio: atcgpio100: missing IRQCHIP_ENABLE_WAKEUP_ON_SUSPEND
  flag
- [Low] gpio: atcgpio100: clk_get_rate() unsigned long truncated to
  unsigned int
- [Low] gpio: atcgpio100: live REG_DEBOUNCE_CTRL update while
  REG_DEBOUNCE_EN set
--

commit 194287f2a43426ee305cf55c44fd20b26bbb5114
Author: CL Wang <cl634@andestech.com>

gpio: atcgpio100: Add ATCGPIO100 GPIO driver

This commit adds a platform driver for the Andes ATCGPIO100 GPIO controller,
supporting up to 32 GPIOs with direction, pull bias, hardware debounce,
chained interrupts, and suspend/resume.

> diff --git a/drivers/gpio/gpio-atcgpio100.c b/drivers/gpio/gpio-atcgpio10=
0.c
> new file mode 100644
> index 0000000000000..66ff3307bd154
> --- /dev/null
> +++ b/drivers/gpio/gpio-atcgpio100.c

[ ... ]

> +struct atcgpio_priv {
> +	struct gpio_generic_chip	chip;
> +	struct platform_device	*pdev;
> +	void __iomem		*base;
> +	struct regmap		*regmap;
> +	struct atcgpio_context	ctx;
> +	u32			int_en;
> +	unsigned int		extclk_rate;
> +	unsigned int		pclk_rate;

[Severity: Low]
Should extclk_rate and pclk_rate be unsigned long?

clk_get_rate() returns unsigned long, so storing it in unsigned int in
atcgpio_init_resources() truncates rates >=3D 2^32 Hz on 64-bit platforms.
If widened to unsigned long, the multiplication in atcgpio_set_debounce()
would also need to guard against 64-bit overflow.

[ ... ]

> +	if (pclk_cycles && pclk_cycles <=3D CONFIG_DEBOUNCE_MAX_CYCLES) {
> +		cycles =3D pclk_cycles;
> +		ctrl_val =3D CONFIG_DEBOUNCE_CTRL_CLK_SEL;
> +	} else if (ext_cycles && ext_cycles <=3D CONFIG_DEBOUNCE_MAX_CYCLES) {
> +		cycles =3D ext_cycles;
> +		ctrl_val =3D 0;
> +	} else {
> +		gpio_generic_chip_lock_irqsave(&priv->chip, flags);
> +		regmap_clear_bits(priv->regmap, REG_DEBOUNCE_EN, BIT(gpio));
> +		gpio_generic_chip_unlock_irqrestore(&priv->chip, flags);
> +		return -ENOTSUPP;
> +	}
> +
> +	ctrl_val |=3D (u32)(cycles - 1) & GENMASK(7, 0);
> +
> +	gpio_generic_chip_lock_irqsave(&priv->chip, flags);
> +
> +	regmap_read(priv->regmap, REG_DEBOUNCE_EN, &active_users);
> +	regmap_read(priv->regmap, REG_DEBOUNCE_CTRL, &current_ctrl);
> +
> +	active_users &=3D ~BIT(gpio);
> +	current_ctrl &=3D CONFIG_DEBOUNCE_CTRL_MASK;
> +
> +	if (active_users && current_ctrl !=3D ctrl_val) {
> +		regmap_clear_bits(priv->regmap, REG_DEBOUNCE_EN, BIT(gpio));
> +		gpio_generic_chip_unlock_irqrestore(&priv->chip, flags);
> +		return -ENOTSUPP;
> +	}

[Severity: Medium]
Should these -ENOTSUPP paths leave REG_DEBOUNCE_EN untouched?

When a line already has hardware debounce enabled and a reconfiguration
request fails, clearing BIT(gpio) silently disables the existing debounce.

gpio_do_set_config() only updates desc->debounce_period_us when
set_config() returns 0, leaving descriptor state out of sync with hardware.

> +
> +	regmap_update_bits(priv->regmap, REG_DEBOUNCE_CTRL,
> +			   CONFIG_DEBOUNCE_CTRL_MASK, ctrl_val);
> +	regmap_set_bits(priv->regmap, REG_DEBOUNCE_EN, BIT(gpio));

[Severity: Low]
Can updating REG_DEBOUNCE_CTRL while BIT(gpio) is set in REG_DEBOUNCE_EN
glitch the debouncer?

When reconfiguring the sole active debounced line to a different clock
source or prescaler, REG_DEBOUNCE_CTRL is written while debounce is active.
Clearing BIT(gpio) in REG_DEBOUNCE_EN first when current_ctrl !=3D ctrl_val
avoids mutating the clock mux and prescaler live.

[ ... ]

> +static void atcgpio_irq_handler(struct irq_desc *desc)
> +{
> +	struct gpio_chip *gc =3D irq_desc_get_handler_data(desc);
> +	struct atcgpio_priv *priv =3D gpiochip_get_data(gc);
> +	unsigned long status;
> +	unsigned int val;
> +	int offset;
> +
> +	chained_irq_enter(irq_desc_get_chip(desc), desc);
> +
> +	regmap_read(priv->regmap, REG_CHAN_INT_STATE, &val);
> +	status =3D val;
> +	if (unlikely(!status)) {
> +		dev_warn_ratelimited(gc->parent, "Spurious IRQ: status is 0\n");
> +		goto irq_out;
> +	}
> +
> +	for_each_set_bit(offset, &status, gc->ngpio)
> +		generic_handle_domain_irq(gc->irq.domain, offset);

[Severity: High]
Does atcgpio_irq_handler() need to mask REG_CHAN_INT_STATE with
priv->int_en?

atcgpio_set_irq_mask() only clears the line bit in REG_CHAN_INT_EN, leaving
any pending status bit in REG_CHAN_INT_STATE intact.  If a level-triggered
IRQF_ONESHOT line is masked while its threaded handler runs and another
GPIO fires the parent IRQ, this loop dispatches the masked line too.

handle_level_irq() only checks irqd_irq_disabled(), not whether the line is
masked, so handle_irq_event() will re-enter while the oneshot thread is
still active.  Masking status against priv->int_en before the !status check
and loop ensures only enabled lines are dispatched.

[ ... ]

> +static const struct irq_chip atcgpio_irqchip =3D {
> +	.name =3D "gpio-atcgpio100",
> +	.irq_ack =3D atcgpio_ack_irq,
> +	.irq_mask =3D atcgpio_set_irq_mask,
> +	.irq_unmask =3D atcgpio_set_irq_unmask,
> +	.irq_set_type =3D atcgpio_set_irq_type,
> +	.irq_set_wake =3D atcgpio_irq_set_wake,
> +	.flags =3D IRQCHIP_IMMUTABLE | IRQCHIP_SET_TYPE_MASKED |
> +		 IRQCHIP_MASK_ON_SUSPEND,
> +	GPIOCHIP_IRQ_RESOURCE_HELPERS,
> +};

[Severity: Medium]
Is IRQCHIP_ENABLE_WAKEUP_ON_SUSPEND missing from atcgpio_irqchip.flags?

atcgpio_irq_set_wake() only forwards wakeup to priv->irq_parent without
unmasking the line in REG_CHAN_INT_EN.  Without this flag,
suspend_device_irq() leaves a disabled wakeup-armed line (such as an
IRQF_NO_AUTOEN IRQ) masked in hardware, so it cannot wake the system.

[ ... ]

> +	if (priv->int_option) {
> +		regmap_write(priv->regmap, REG_INT_MODE0, ctx->int_mode[0]);
> +		regmap_write(priv->regmap, REG_INT_MODE1, ctx->int_mode[1]);
> +		regmap_write(priv->regmap, REG_INT_MODE2, ctx->int_mode[2]);
> +		regmap_write(priv->regmap, REG_INT_MODE3, ctx->int_mode[3]);
> +		regmap_write(priv->regmap, REG_CHAN_INT_EN, priv->int_en);
> +	}

[Severity: Medium]
Does atcgpio_resume() need to clear REG_CHAN_INT_STATE for non-wakeup lines
after restoring REG_INT_MODE0..3?

atcgpio_set_irq_type() clears REG_CHAN_INT_STATE after programming trigger
modes, whereas atcgpio_resume() leaves stale status bits set so
resume_device_irqs() can fire spurious interrupts on unmask.  Writing
~priv->int_en to REG_CHAN_INT_STATE clears them while keeping wakeup IRQs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222103020.5572=
15-1-cl634@andestech.com?part=3D2
