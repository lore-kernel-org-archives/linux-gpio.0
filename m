Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241973;
	b=AjO44eZ2rLpOQg2AKtHFLOOmmX6xqxTZs48MO/YLiuptdx053znNcXrMEwDQBqgSlk3f
	 wWoNsm0GX+6VvgMhbuDP7b6UXDeb56n26GlUiGZ+O5bx3SEroMlaeNNZ+hf3SZ4Qid2WQ
	 vXsocFD3p5hw/P0VzB0RuHYeg3G5w4afaG4UMVIatl78LOnot/CQfWupfD9DsVpxoNNKO
	 QGpLYHAdwXyEJgMWEhwj9Z6fcfSI9w3B1Ee9kybPxI04Fnojv01g7pBcUdXLROSLo+8TE
	 l+UG7r0Jua84ZcrdCDOOmIX8NJIhXlk17sNWbvhxv04eh7rL012F+MUxfZE3ZGQ0ERw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241973;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fvO/rJ6SrVYPN2/2ir5sPQsKKvWoL5EKkjjdOHbjYWI=;
	b=LN4MWgfcHX+1hjaKmlHkaHXjPFwFJRExxJ25bR9Fr4E/T4mmTpJh14RL465djBkIz9PU
	 lfSVkQtEkYB5j3CTGmb+szuKT5xSNeGMxyVYur2zVHsTG8o/Q/Y7HVLZsrTnsooXs2rDb
	 W7Wo/9J+BgoZBxhdA+rUZ96mpFt+TnLeifBeu31vGhChWk7ZBxFAT1GiRnu04xoRSG3tv
	 WZherAlSqeAsCNGsQaPV/Am/zHcXOOaA69IuS3hEGtOpMKa4isaRR2g4yIBRzXZb/iCOB
	 NVFTLCo6+Yod0nrS0uATybJNLhCkOU4yqvbL8ZjK5rwD1KoA7hS4BHfaSmW531q6/4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfxUytmS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF98D606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfxUytmS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 426F61F00936;
	Mon, 14 Dec 2026 09:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241973;
	bh=fvO/rJ6SrVYPN2/2ir5sPQsKKvWoL5EKkjjdOHbjYWI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RfxUytmSTevVQXZF/eOEEqdUU/GrvKbSwOJiIqTwdhzAlfufc8/1nLZQC8wfMGVv0
	 yE+G/ukNLt9m/WAbuiXQgWvpO5ntDsL1vQwa0euBsZTP7lYyUDv6bykL94zKcFN9gT
	 lcEV4ciPx3R4sKH24Ls/FQ0U13ub/lKPMIkljlgR8vVDrEOBxzURZeHwH/pE98gOEz
	 ZqOhlb4zss6kUXiv3un5PBg9hpq5qK+LiQ3IfVtZWVQj6bsZUOHpkdjZEUcUELDpBX
	 wy3Jg7CuRA9NmEfWwMMLOYd5qqnHzGpMSNrrYQ8BuBaR1DqppUHoFZMvZQdF3XiPlo
	 AYeJAqf4JdPwg==
Message-ID: <sashiko-outbox-268229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 02/14] gpio: regmap: remove gpiochip before tearing
 down irqchip
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Walle" <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261214093925.367529-3-mwalle@kernel.org>
References: <20261214093925.367529-1-mwalle@kernel.org>
 <20261214093925.367529-3-mwalle@kernel.org>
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
Date: Mon, 14 Dec 2026 09:52:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: regmap: use-after-free of gpiodev in
  gpio_regmap_unregister()
--

commit 2560dc230659d2f18bc79130043781c81c176922
Author: Long Zhao <longzhao@ambarella.com>

gpio: regmap: remove gpiochip before tearing down irqchip

This commit reorders gpio_regmap_unregister() so that gpiochip_remove() runs
before regmap_del_irq_chip(), keeping the IRQ domain alive while the gpioch=
ip
frees its interrupts.

> diff --git a/drivers/gpio/gpio-regmap.c b/drivers/gpio/gpio-regmap.c
> index 65e87177baf05..c04b79da5cdb4 100644
> --- a/drivers/gpio/gpio-regmap.c
> +++ b/drivers/gpio/gpio-regmap.c
> @@ -593,12 +593,19 @@ EXPORT_SYMBOL_GPL(gpio_regmap_register);
>   */
>  void gpio_regmap_unregister(struct gpio_regmap *gpio)
>  {
> +	/*
> +	 * gpiochip_remove() runs acpi_gpiochip_free_interrupts() and
> +	 * gpiod_free_irqs(). Both still need the irq domain.
> +	 * regmap_del_irq_chip() removes that domain, so remove the
> +	 * gpiochip first.
> +	 */
> +	gpiochip_remove(&gpio->gpio_chip);
> +
>  #ifdef CONFIG_REGMAP_IRQ
>  	if (gpio->irq_chip_data)
>  		regmap_del_irq_chip(gpio->regmap_irq_line, gpio->irq_chip_data);
>  #endif
> =20
> -	gpiochip_remove(&gpio->gpio_chip);
>  	bitmap_free(gpio->fixed_direction_output);
>  	bitmap_free(gpio->fixed_direction_mask);
>  	kfree(gpio);

[Severity: Medium]
Can calling gpiochip_remove() before regmap_del_irq_chip() cause a
use-after-free on gc->gpiodev when a consumer requests an IRQ during unbind?

gpio_regmap_register() wires irq_reqres and irq_relres to the gpio-regmap
callbacks and attaches the domain via gpiochip_irqchip_add_domain().
Because the domain is externally allocated, gpiochip_irqchip_remove()
leaves it active while gpio_device_put() frees gdev and gdev->descs.

CPU0                                  CPU1
gpio_regmap_unregister()
  gpiochip_remove(&gpio->gpio_chip)
    gpiochip_irqchip_remove()
    ... (external domain kept)
    gpio_device_put(gdev)
      gpiodev_release() -> kfree(gdev)
                                      request_irq(virq, ...)
                                        ... -> gpio_regmap_irq_reqres()
                                          gpiochip_reqres_irq()
                                            gc->gpiodev->owner
                                              <-- use-after-free
  regmap_del_irq_chip(...)
    free_irq(irq, d)
    irq_domain_remove(d->domain)

regmap_del_irq_chip() also sleeps in free_irq() waiting for any in-flight
parent IRQ thread before removing the domain, widening this window.  In
gpiochip_reqres_irq(), both try_module_get(gc->gpiodev->owner) and
gpiochip_lock_as_irq() then access freed gdev and gdev->descs.

Even while gdev is still pinned, gpiochip_lock_as_irq() skips checking
gdev->chip on sleeping controllers, so a late request_irq() after
gpiochip_free_remaining_irqs() can install an irqaction and module
reference that leak when regmap_del_irq_chip() disposes the mapping.

A concurrent free_irq() can also hit a use-after-free in
gpiochip_relres_irq(), which clears GPIOD_FLAG_USED_AS_IRQ before reading
gc->gpiodev->owner in module_put(), letting gpiochip_free_remaining_irqs()
skip it and free gdev first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093925.3675=
29-1-mwalle@kernel.org?part=3D2
