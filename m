Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836524;
	b=3KGuIWbN1x3xiYOrvVsYTEBaOLbqjp/ehLqQvxqb2iEjpR6XPHArX6LWzaVAgohcMJEQ
	 Q1FE6zh2p9sLvSEhzE20NCTBHiQMydcrMuMx5rrXCOP+3DDgcXbYyCGkqvnn22vY8RIu1
	 7gQqi+39CFdgGC8qyqFc+BwdBW5+cxFcCpVsImQtHC2XBxLWNR8o1hbK2cxUPBSzSye0z
	 A7eyPbbi3u3D3q0oqi0ZRhUpygTUZ/EmVz01U1xzFxblWQ0w6T/g5Uu0GAu8l9K/pZidX
	 C/hMO0AwHBGtJbhfcSohjTsPPvKa0o5ogrEoKbMtEZdsebHvkZe7PeGoKhPvjRhLN8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836524;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rbiEBdX6f9aTPd3RoVjd30zwDoc4HQ25eFJYRKdWkrU=;
	b=wL+GssnIAIkm0iaUsc0BK4Ij0qv6NB/4HnTlSek7mcHi9UEiLoM2GlLrWJKeErL29XGq
	 kfEg31gmH10s6KOH5Las1NB5GxBHSSFtMeSEFuBG/ZG8EQHuBeZ1kQO8IqBOt7Oou4R7h
	 9SNTys+SDLW2cvnFJN1wL38TQp6TsmxzBc/kgBfAATsX4Vx5vfzXuhMoSa8r3ucLrPvV+
	 FM979qEv9zC5EC1+4hk6lKXWIHG1LiHw4Y5iaFwiOTglsGSHiYhi5fps+gHnwE/H6aBSy
	 4BmlKUeMS/U90SC5MYOsAsttxdq2PshL8mwl8dYbk4Nnj9Ty2hYkaVfF32XC0JnKIYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTAeblYl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED37606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 17:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTAeblYl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79A041F00936;
	Wed,  9 Dec 2026 17:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836524;
	bh=rbiEBdX6f9aTPd3RoVjd30zwDoc4HQ25eFJYRKdWkrU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mTAeblYljGpWwtZKFmegmCbypWt2ildQJjn0MO+N1tFMdCfeyxG2gaYminDeUX3ts
	 KO2x3khWnHPuqCjyFs2XQyitXbNPwB/LQMNolsz7bFYb38mS5iXFwQoxEikCIiS4EC
	 hBoqHecv7ZlC1UHdHHZZ6RXTCG815kAxP8dZyGNuE6QS6VTj1EuhN3FqZ5uj0gkumH
	 UPfm+Me6plFdu15SstK2skdSueFsFYeQVoeWLMopQCtd/KxAGY5EVTxe12ccgvEWOk
	 1GcaKBVb8U0qNVdrX5tWzaPJTYAAikNe4oVa+mlKSrGGFBWqvqqeC4iX3sqnw3KL/A
	 WVTTbh9WewVPg==
Message-ID: <sashiko-outbox-259253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/14] gpio: regmap: add helpers to add a regmap-irq
 chip
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Walle" <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261209155314.2686390-7-mwalle@kernel.org>
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-7-mwalle@kernel.org>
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
Date: Wed, 09 Dec 2026 17:15:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] gpio: regmap: gpio_regmap_add_irq_chip_nolock() ignores
  config->fwnode
- [Medium] gpio: regmap: remove_irq_domain() runs before
  regmap_del_irq_chip()
- [Medium] gpio: regmap: UAF on gdev between gpiochip_remove() and
  regmap_del_irq_chip()
--

commit c771ec61e8fb446467c8edec2beb7833a4c76f51
Author: Michael Walle <mwalle@kernel.org>

gpio: regmap: add helpers to add a regmap-irq chip

This commit adds gpio_regmap_add_irq_chip() and
gpio_regmap_add_irq_chip_nolock() to create and attach a regmap-irq
domain from the .create_irq_domain() callback.

> diff --git a/drivers/gpio/gpio-regmap.c b/drivers/gpio/gpio-regmap.c
> index bda0bc572e3ee..241f76ea08e6c 100644
> --- a/drivers/gpio/gpio-regmap.c
> +++ b/drivers/gpio/gpio-regmap.c
> @@ -410,6 +410,80 @@ static void __maybe_unused gpio_regmap_irq_relres(vo=
id *irq_drv_data, irq_hw_num

[ ... ]

> +struct irq_domain *gpio_regmap_add_irq_chip_nolock(struct gpio_regmap *g=
pio, int irq,
> +						   int irq_flags,
> +						   struct regmap_irq_chip *chip)
> +{
> +	int ret;
> +
> +	/* shouldn't be called more than once */
> +	if (WARN_ON(gpio->irq_chip_data))
> +		return ERR_PTR(-EBUSY);
> +
> +	chip->irq_drv_data =3D gpio;
> +
> +	ret =3D regmap_add_irq_chip_fwnode(dev_fwnode(gpio->parent), gpio->regm=
ap,
> +					 irq, irq_flags, 0, chip,
> +					 &gpio->irq_chip_data);

[Severity: Medium]
Should this honor gpio->gpio_chip.fwnode instead of unconditionally
passing dev_fwnode(gpio->parent)?

When a driver overrides config->fwnode (for example, an auxiliary device
with a NULL dev_fwnode(parent) like ad7768_gpio_probe()), the regmap-irq
domain attaches to the wrong fwnode or becomes anonymous, breaking
interrupt-parent lookups.

Passing gpio->gpio_chip.fwnode ?: dev_fwnode(gpio->parent) would match
gpiochip_choose_fwnode().

> +	if (ret)
> +		return ERR_PTR(ret);
> +
> +	gpio->regmap_irq_line =3D irq;
> +
> +	return regmap_irq_get_domain(gpio->irq_chip_data);
> +}

[Severity: Medium]
Can calling gpio->remove_irq_domain() before regmap_del_irq_chip() cause
a use-after-free on chip?

Previously create_irq_domain and regmap_irq_chip were mutually exclusive,
so remove_irq_domain and irq_chip_data could not both be set.  Now that
create_irq_domain() populates gpio->irq_chip_data, both
gpio_regmap_unregister() and the err_remove_gpiochip path in
gpio_regmap_register() tear them down in the wrong order:

drivers/gpio/gpio-regmap.c:gpio_regmap_unregister() {
	...
	if (gpio->remove_irq_domain)
		gpio->remove_irq_domain(gpio);

#ifdef CONFIG_REGMAP_IRQ
	if (gpio->irq_chip_data)
		regmap_del_irq_chip(gpio->regmap_irq_line, gpio->irq_chip_data);
#endif
	...
}

Since create_irq_domain() forbids devm allocations, a driver that
allocates struct regmap_irq_chip (or callback state) there and frees it
in remove_irq_domain() will free it while regmap_irq_thread() is still
active and before regmap_del_irq_chip() dereferences d->chip.

Also, if create_irq_domain() fails after
gpio_regmap_add_irq_chip_nolock() succeeds, freeing chip on the driver's
error path triggers the same use-after-free in err_remove_gpiochip.
Running regmap_del_irq_chip() before gpio->remove_irq_domain() fixes the
teardown order.

[ ... ]

> +struct irq_domain *gpio_regmap_add_irq_chip(struct gpio_regmap *gpio, in=
t irq,
> +					    int irq_flags,
> +					    struct regmap_irq_chip *chip)
> +{
> +	chip->irq_reqres =3D gpio_regmap_irq_reqres;
> +	chip->irq_relres =3D gpio_regmap_irq_relres;
> +
> +	return gpio_regmap_add_irq_chip_nolock(gpio, irq, irq_flags, chip);
> +}

[Severity: Medium]
Can wiring up gpio_regmap_irq_reqres and gpio_regmap_irq_relres cause a
use-after-free on gc->gpiodev during teardown?

gpio_regmap_unregister() calls gpiochip_remove() before
regmap_del_irq_chip().  Because gc->irq.domain_is_allocated_externally
is set, gpiochip_remove() leaves the regmap-irq domain registered while
dropping the last reference to gdev when no GPIO line is held:

CPU0                                CPU1
gpio_regmap_unregister()
  gpiochip_remove(&gpio->gpio_chip)
    gpio_device_put(gdev)
      gpiodev_release()
        kfree(gdev->descs)
        kfree(gdev)
                                    request_irq()
                                      regmap_irq_reqres()
                                        gpio_regmap_irq_reqres()
                                          gpiochip_reqres_irq()
                                            gc->gpiodev->owner
                                              <-- use-after-free
  regmap_del_irq_chip()

The same window exists on the err_remove_gpiochip path in
gpio_regmap_register(), where gc->to_irq is still NULL so
gpiod_free_irqs() does not even free an IRQ requested before
gpiochip_remove() frees gdev.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209155314.2686=
390-1-mwalle@kernel.org?part=3D6
