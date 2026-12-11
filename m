Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997781;
	b=47XwUk6tMXRF18rIH0MQKhuCSe+QWyC36vkqAz5BmlCqBPsuDvBnDIy8hWPU208spOBt
	 uh32AYGRBOtnH+r5G7b0LjC7EOB/o7hW7+k2jU/aBz3VW7BTcUD+XBL0c+hnSJab3fUN6
	 xBzDpD08XIqwF+6qxMkgYSGe98CVPmvy1JSTXbVQt66CUteeNIeciMf4AWj1+Ky16sHLw
	 8wA3j0/Luxx7QU85rsxcviRZX8Hec0wk7YmfRaLPyfTTPmp711jLc4gcEpQC4D0m0uXN7
	 M78NLuvT2nkxf4vRD+Q8k/DggfZxc2ITmuh3dDU6wc9zz8BWCHGZa0nGIkStQ+2XYvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997781;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BREql6t4r046ajesrkzQUk/0kjKF7N5JtEbjuatJ1o0=;
	b=YrbVGL1KIZ+6VEPp3X4+vPSZS2BDtfRiVy7Ggyg9n6w2ym3GN8l3l72hWkZs7FHnKTb2
	 sz4nO1PMzemj+ifNPOuWsCSR2THUbPXveOPBHLv0ah80z+RC0otz+9tQyhOVstRzvXGC9
	 /y/avH9Tnpcru118h2u+ZSySlMwz7FykmpjzVYZHJHrry66gVZs8/6RMe3Ksw43jhfdjA
	 1wGoiVN90YC2jeQYmhMQX6sOwR+3iLJwJGDWLuocwrxavYOJdtT6cX5e3Nn4dWuZQdRp6
	 9UT1/AZx8iSay+FMhdwUS/cK6MPaVbFLooEItundFD2eKyqEpn3sLpp8x0Rcj/l8YUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2RfenHv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF1E606A31D
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2RfenHv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A82861F0092B;
	Fri, 11 Dec 2026 14:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997780;
	bh=BREql6t4r046ajesrkzQUk/0kjKF7N5JtEbjuatJ1o0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q2RfenHvPlsdGTKou2zVTYt5xXJgAS3Iygx9hwqDUVopYjnnJoslFz1iFZqh1Ytx5
	 LrAn3wBwgON1QDWIdww7YG+KIiYH3Pd2cRpVv1m4QQzYVGq+Cpttq/eBgM8KVcqYm1
	 nt31a2LaQmEp6JoLapErsaA5PPKm0O1hfZqQDFwjcMO7WD8NfRtUrG6hIt28ZpO0II
	 W9JlNw4wMgsEwiYJLqWZPC4I7EGBofEycXJdO0e5cnf4E5xpsp84AvjPotHrgKyYnP
	 rtHKJdztKxqnaxcWwjiINy/c0ijumj1cbRHnkb0RNBjzTKtC3W5WhmEPnMndc5VWpe
	 J6KzQvTH2dHOA==
Message-ID: <sashiko-outbox-263599@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pinctrl: stm32: Unregister GPIO banks before releasing
 them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261211133819.20263-1-liguangshuo@mail.sdu.edu.cn>
References: <20261211133819.20263-1-liguangshuo@mail.sdu.edu.cn>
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
Date: Fri, 11 Dec 2026 14:03:00 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] pinctrl: stm32: legacy range outlives gdev in
  stm32_gpiolib_unregister_banks()
- [Medium] pinctrl: stm32: IRQ domain outlives gdev in
  stm32_gpiolib_unregister_banks()
- [Medium] pinctrl: stm32: active IRQs disposed on gpiochip_add_data()
  failure
- [Medium] pinctrl: stm32: legacy pin range kept after gpiochip_remove()
  during teardown
--

commit f2ed666555fc8d57b43eee8a00917ce4bd17c8e4
Author: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

pinctrl: stm32: Unregister GPIO banks before releasing them

This commit registers a devm action to unregister STM32 GPIO banks on
unbind and disposes of each bank's legacy pin range and IRQ domain after
removing the GPIO chip, including on probe failure.

> diff --git a/drivers/pinctrl/stm32/pinctrl-stm32.c b/drivers/pinctrl/stm3=
2/pinctrl-stm32.c
> index 405ebb22c9eaf..9c1561485b1fd 100644
> --- a/drivers/pinctrl/stm32/pinctrl-stm32.c
> +++ b/drivers/pinctrl/stm32/pinctrl-stm32.c
> @@ -1625,6 +1625,34 @@ static struct stm32_desc_pin *stm32_pctrl_get_desc=
_pin_from_gpio(struct stm32_pi
>  	return NULL;
>  }
> =20
> +static void stm32_gpiolib_release_bank(struct stm32_pinctrl *pctl,
> +				       struct stm32_gpio_bank *bank)
> +{
> +	unsigned int i;
> +
> +	if (bank->range.gc)
> +		pinctrl_remove_gpio_range(pctl->pctl_dev, &bank->range);

[Severity: Medium]
Can removing the legacy GPIO range after gpiochip_remove() cause a
use-after-free on bank->gpio_chip.gpiodev?

Because devm_pinctrl_register() runs before devm_add_action(),
pctl->pctl_dev is still active during unbind.  For legacy DT banks
without a gpio-ranges property, &bank->range is added directly to
pctl->pctl_dev->gpio_ranges, so gpiochip_remove_pin_ranges() does not
unlink it before gpiochip_remove() clears gdev->data and frees gdev.

CPU0                                  CPU1
stm32_gpiolib_unregister_banks()
  gpiochip_remove(&bank->gpio_chip)
    gpiochip_set_data(gc, NULL)
    gpio_device_put(gdev)
                                      pinconf_pins_show()
                                        stm32_pconf_dbg_show()
                                          pinctrl_find_gpio_range...()
                                          gpiochip_get_data(range->gc)
                                            <-- use-after-free
  stm32_gpiolib_release_bank()
    pinctrl_remove_gpio_range(...)

If an open gpiochip fd still holds a reference to gdev,
gpiochip_get_data() returns NULL instead and stm32_pconf_dbg_show()
dereferences a NULL bank pointer.  Registering legacy ranges via
gc->add_pin_ranges and gpiochip_add_pin_range() would let
gpiochip_remove() unlink them before tearing down gdev.

> +
> +	if (bank->domain) {
> +		for (i =3D 0; i < STM32_GPIO_IRQ_LINE; i++)
> +			irq_dispose_mapping(irq_find_mapping(bank->domain, i));
> +		irq_domain_remove(bank->domain);
> +	}
> +}

[Severity: Medium]
Does tearing down bank->domain after gpiochip_remove() allow a concurrent
request_irq() to use a freed gpio_device?

Because bank->domain is created manually with
irq_domain_create_hierarchy() rather than through gc->irq,
gpiochip_remove() leaves it registered after
gpiochip_free_remaining_irqs() finishes.

CPU0                                  CPU1
stm32_gpiolib_unregister_banks()
  gpiochip_remove(&bank->gpio_chip)
    gpiochip_free_remaining_irqs(gc)
                                      request_irq()
                                        stm32_gpio_irq_request_resources()
                                          gpiochip_lock_as_irq(...)
    gpiochip_set_data(gc, NULL)
    gpio_device_put(gdev)
                                      stm32_gpio_irq_trigger()
                                        stm32_gpio_get(&bank->gpio_chip, ..=
.)
                                          gpiochip_get_data(...)
                                            <-- use-after-free
  stm32_gpiolib_release_bank()
    irq_dispose_mapping(...)
    irq_domain_remove(bank->domain)

Once gdev is freed or gdev->data is cleared, a level-triggered IRQ unmask
or EOI hits a use-after-free or NULL pointer dereference in
stm32_gpio_get(), and irq_dispose_mapping() then frees an irq_desc that
still has an active irqaction.

> +
> +static void stm32_gpiolib_unregister_banks(void *data)
> +{
> +	struct stm32_pinctrl *pctl =3D data;
> +	unsigned int i =3D pctl->nbanks;
> +
> +	while (i--) {
> +		struct stm32_gpio_bank *bank =3D &pctl->banks[i];
> +
> +		gpiochip_remove(&bank->gpio_chip);
> +		stm32_gpiolib_release_bank(pctl, bank);
> +	}
> +}

[Severity: Medium]
Can stm32_gpiolib_unregister_banks() leave a legacy &bank->range
reachable by pinctrl consumers after gpiochip_remove() tears down gdev?

In the window between gpiochip_remove() and pinctrl_remove_gpio_range(),
a concurrent pinctrl_select_state() -> stm32_pconf_group_set() ->
stm32_pconf_parse_conf() still finds &bank->range under pctldev->mutex
and calls gpiochip_get_data(range->gc) and
gpiochip_line_is_valid(range->gc, offset).  This triggers a
use-after-free on gdev, or a NULL pointer dereference on
bank->rif_control if an open gpiochip fd keeps gdev alive with
gdev->data cleared.

[ ... ]

> @@ -1721,8 +1735,24 @@ static int stm32_gpiolib_register_bank(struct stm3=
2_pinctrl *pctl, struct fwnode
> =20
>  	bank->gpio_chip.names =3D (const char * const *)names;
> =20
> +	if (pctl->domain) {
> +		/* create irq hierarchical domain */
> +		bank->fwnode =3D fwnode;
> +
> +		bank->domain =3D irq_domain_create_hierarchy(pctl->domain, 0, STM32_GP=
IO_IRQ_LINE,
> +							   bank->fwnode, &stm32_gpio_domain_ops,
> +							   bank);
> +
> +		if (!bank->domain)
> +			return -ENODEV;
> +	}
> +
> +	if (range->gc)
> +		pinctrl_add_gpio_range(pctl->pctl_dev, range);
> +
>  	err =3D gpiochip_add_data(&bank->gpio_chip, bank);
>  	if (err) {
> +		stm32_gpiolib_release_bank(pctl, bank);
>  		dev_err(dev, "Failed to add gpiochip(%d)!\n", bank_nr);
>  		return err;
>  	}

[Severity: Medium]
Can this error path dispose of active IRQs after gpiochip_add_data()
fails?

bank->domain is published before gpiochip_add_data() runs, so once
of_gpiochip_add() adds the pin ranges, a concurrent DT consumer can map
and request an IRQ on bank->domain.  If gpiochip_add_data() then fails
in gpiochip_setup_dev(), its error unwind frees gdev without calling
gpiochip_free_remaining_irqs().

CPU0                                  CPU1
stm32_gpiolib_register_bank()
  irq_domain_create_hierarchy(...)
  gpiochip_add_data(&bank->gpio_chip)
    of_gpiochip_add(gc)
                                      request_irq()
                                        stm32_gpio_irq_request_resources()
    gpiochip_setup_dev() /* fails */
    gpio_device_put(gdev)
                                      <hardirq>
                                      stm32_gpio_irq_eoi()
                                        stm32_gpio_irq_trigger()
                                          stm32_gpio_get(...)
                                            <-- use-after-free
  stm32_gpiolib_release_bank()
    irq_dispose_mapping(...)

A firing level-triggered interrupt then dereferences the freed gdev in
hardirq context, and stm32_gpiolib_release_bank() calls
irq_dispose_mapping() on an irq_desc that still has an active irqaction.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211133819.2026=
3-1-liguangshuo@mail.sdu.edu.cn?part=3D1
