Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242023;
	b=1dfFZF2VvLI0kdO1ehGNQVzv59N7uz02tEmQIpuKOFWrelAzbKu38uLH+2VXx+a9C1tx
	 qHZqN4mzx4j9O+foNwKGvVKBjCAkqEupXvzFWlD5ljbKW8FsrxRt7hrtY5ubGbEUDy7v4
	 h0Zn3ZJk9qeZwscZAZ+eVSs94bgoJQCYWw0STjSo5J58ZmbgqeH6vQ6F35GKjw7EfwVwp
	 +Nh1Dp1a8ja3ttx5MFO8/XccENvQSISXtgKXFo13mM+hlLamIwUV3EdoPkRztDpqNsfmn
	 SUTgB11LjJeVs9tuMstjQ3UU0RiFbN9FFUGk8urawML6pZy3HLjLddqx87VqSeK6pJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242023;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l5GnITyJ1E4lbwRqi8CXliG9E6JuZvQGoBNVBMCX63A=;
	b=NtXCm1y+d8sn+ExW6r7T0Cm2mLvhmW60CP7fIjrI70U9Acl7mgEpII0ykfAgiqh5KwRZ
	 FLMIm6YwTA0pbbwDxojReRnF3yeWr4kPKVo2he5xXguW0eFhuXY3NfbBZcgH6l6R/l3DX
	 7H1pBkOHiw489xts/JVDrVMFIHv+rbwWK6Tp5coGE2DSWKa14c+KUqc3gxx2dHixU1B/u
	 9J3jptQDUi4zbVke0JRJV8timIhmZ1fmaXXxQYzyxIcSGrEtYPwao7U6KdTA8hnqVOEw3
	 kGEPk6e/lXuI5c0sNGG9O5ThoPVBS4iOzZZv+bVsx8H7hpZchCorWDqd0ur6SpQizQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRr+RnaU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537BF606A327
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRr+RnaU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14F251F00936;
	Mon, 14 Dec 2026 09:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242023;
	bh=l5GnITyJ1E4lbwRqi8CXliG9E6JuZvQGoBNVBMCX63A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oRr+RnaU89mdX/tYbQtmOhuNGUDRAp8PEy1HovlWTl5zK4Vc8j74ohTCxSRxamQ1T
	 wY2+W/St1du2WUJUrgUkCzru5ilqywBZmHsgh1SM5nxWqSVJGVpmEz0evfZMFC/Ksh
	 gG7/dU7x2HcMfDC1L/aKCu8vZOcx1xlJu3GnG5Nz3QyGhismaMhCcBzKylNMwd84CY
	 UXs3A9Js4sihWHjL7/vdLl727ipFaKFzyY5JtEaURZqU34StIzr462DHga4Ol6A/ws
	 NAsIzhaV1ElkskklXDTUb1b5y8Ny9wsxar0g1HG3jQ95z+tLyMu/7ZCX0EgjpUTKRD
	 HNpWrI2dWXtig==
Message-ID: <sashiko-outbox-268230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 06/14] gpio: regmap: add helpers to add a regmap-irq
 chip
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Walle" <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261214093925.367529-7-mwalle@kernel.org>
References: <20261214093925.367529-1-mwalle@kernel.org>
 <20261214093925.367529-7-mwalle@kernel.org>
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
Date: Mon, 14 Dec 2026 09:53:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] gpio: regmap: remove_irq_domain() runs before
  regmap_del_irq_chip()
- [Medium] gpio: regmap: gpio_regmap_add_irq_chip_nolock() ignores
  config->fwnode
- [Medium] gpio: regmap: UAF on gdev between gpiochip_remove() and
  regmap_del_irq_chip()
--

commit d6cf9733a1da60ade4c1955749ad677556928fb0
Author: Michael Walle <mwalle@kernel.org>

gpio: regmap: add helpers to add a regmap-irq chip

This commit adds gpio_regmap_add_irq_chip() and
gpio_regmap_add_irq_chip_nolock() helpers to register a regmap-irq chip
from the .create_irq_domain() callback, with optional GPIO line locking
while an interrupt is requested.

> diff --git a/drivers/gpio/gpio-regmap.c b/drivers/gpio/gpio-regmap.c
> index bda0bc572e3ee..241f76ea08e6c 100644
> --- a/drivers/gpio/gpio-regmap.c
> +++ b/drivers/gpio/gpio-regmap.c
> @@ -410,6 +410,80 @@ static void __maybe_unused gpio_regmap_irq_relres(vo=
id *irq_drv_data, irq_hw_num
>  	gpio_regmap_relres_irq(irq_drv_data, hwirq);
>  }
> =20
> +#ifdef CONFIG_REGMAP_IRQ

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

struct gpio_regmap_config documents @fwnode as an optional override for
the parent device's firmware node, which gpio_regmap_register() stores in
gpio->gpio_chip.fwnode and gpiolib honors via gpiochip_choose_fwnode().
For drivers that pass a child node (such as pinctrl-bcm63xx) or an
auxiliary device whose own dev_fwnode() is NULL (such as gpio-ad7768), the
regmap-irq domain is attached to the wrong fwnode or becomes anonymous,
breaking interrupt-parent lookups or causing domain collisions across
banks.

Passing gpio->gpio_chip.fwnode ?: dev_fwnode(gpio->parent) would match
gpiolib.

> +	if (ret)
> +		return ERR_PTR(ret);
> +
> +	gpio->regmap_irq_line =3D irq;
> +
> +	return regmap_irq_get_domain(gpio->irq_chip_data);
> +}
> +EXPORT_SYMBOL_GPL(gpio_regmap_add_irq_chip_nolock);

[Severity: Medium]
Can teardown in gpio_regmap_unregister() and gpio_regmap_register()
use-after-free chip or driver IRQ state when a driver pairs
gpio_regmap_add_irq_chip_nolock() with remove_irq_domain()?

Now that gpio_regmap_add_irq_chip_nolock() sets gpio->irq_chip_data from
inside create_irq_domain(), both gpio->remove_irq_domain and
gpio->irq_chip_data can be active at the same time, and teardown runs
remove_irq_domain() first:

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

Because create_irq_domain() forbids devm allocations and instructs drivers
to free resources in remove_irq_domain(), freeing chip or callback state
there causes a use-after-free while regmap_irq_thread() is still running
and when regmap_del_irq_chip() later calls free_irq() and dereferences
d->chip->num_irqs and d->chip->irqs[].

Also, if create_irq_domain() fails after calling
gpio_regmap_add_irq_chip*(), gpio->irq_chip_data is already populated
while gpio->remove_irq_domain is not yet assigned and there is no helper
to undo it, so freeing chip on the driver's error path triggers a
use-after-free in err_remove_gpiochip while leaving it allocated leaks it.

Calling regmap_del_irq_chip() before gpio->remove_irq_domain(gpio) in both
gpio_regmap_unregister() and err_remove_gpiochip would preserve reverse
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
> +EXPORT_SYMBOL_GPL(gpio_regmap_add_irq_chip);

[Severity: Medium]
Can a concurrent request_irq() or free_irq() hit a use-after-free on
gc->gpiodev during gpio_regmap_unregister()?

gpiochip_irqchip_remove() skips externally allocated domains, so the
regmap-irq domain stays registered after gpiochip_remove() drops the last
gdev reference and frees gdev and gdev->descs.  Because
gpiochip_reqres_irq() and gpiochip_relres_irq() do not hold a gdev
reference, an IRQ request or release in the window before
regmap_del_irq_chip() dereferences freed memory:

CPU0                          CPU1
gpio_regmap_unregister()
  gpiochip_remove()
    gpio_device_put(gdev)
      kfree(gdev->descs)
      kfree(gdev)
                              request_irq()
                                regmap_irq_reqres()
                                  gpiochip_reqres_irq()
                                    gc->gpiodev->owner
                                      <-- use-after-free
  regmap_del_irq_chip()

On the err_remove_gpiochip path in gpio_regmap_register(), gc->to_irq is
still NULL if create_irq_domain() or gpiochip_irqchip_add_domain() fails
after gpio_regmap_add_irq_chip(), so gpiod_free_irqs() returns early and
leaves any IRQ requested in that window active when gdev and gpio are
freed, causing a use-after-free on a later free_irq().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093925.3675=
29-1-mwalle@kernel.org?part=3D6
