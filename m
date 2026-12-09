Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842533;
	b=HmAadRaf85MJdNnaLDcNKXOdhEemaAq5bKUlLKlLq9VxZ7WQdl0zDR+H79PMHY1Mp9fc
	 XBWLuOm2FYL/t8jYH34W80MqCs1pBy+jByxZoQ9QoXnuNOu5V1BQUPg8mJyVZBm3r4fyV
	 Jd3XzxRBL4AoH4zXutuctOMnIRcBwY2Z5VF1eMFXVOszAHQ6C3te1bPY1fYeO9/Bw8mCu
	 PR1XsPKH6Wk/j+P4btnjbU6+8dTPpGuDdR5/SmSbX8AiGYlZbZA6zfzInAdbwbncvEQ93
	 69IVjGWW2wQaWh0hHxbNzrPuEc1YVdPqdF2nB/x80WYtKET+4a2OMSraL3Fmhdy47Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842533;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lWuUwzl+khdVZ0kb78PLRuL+xI4auSp4ZQ3nN9H4zWg=;
	b=YsKPAqIpJqVlJzHBYDgn2ytgbRkApPgsScUNNDEKD2Zdrc9Tg30kdhdBxKJlAGGdiOyJ
	 RtZ8qxTtL8B9nBsCFQMKUUxC56ZG3KhFVhRS3CqT5QdUkaQXp3mHmxLqb6iAfk32NEcCV
	 fjY5ksEmo1CesQHwE40dm6c7k0j8Nf8cRvOz9B5hpYR1Fa9w+CD9/EHH3Uxt3GbiKRl5D
	 3nZXzSvAZ7blTgM28bn/R/i/Et3QPXrWyH0BF8rLCD1enpPFcqgz459WkYeLrF/WCMYYl
	 apLwCZbvnaZ9oQEXkOsTN/cQF43A6i8P6u9Za+Dqk6HTzZnnzP4l8DZZpyAP4F7Ud0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OosLlFw8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8465606A31A
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 18:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OosLlFw8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 718AB1F00A06;
	Wed,  9 Dec 2026 18:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842533;
	bh=lWuUwzl+khdVZ0kb78PLRuL+xI4auSp4ZQ3nN9H4zWg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OosLlFw8lUPas6KDwmHSl0/gGotbwFmwrj4iZGXvfaN1c10eAoQRGums2XXZp1hOY
	 7TjdirIWK1FH+bugVSTfrvcLTNKGldQkDqmW3SyY3T7ODhkdlmNJ/YjmxcUv//1ffB
	 eQVYykOEwK5Lh0U2tCyFnmUDNXKprvOQ/eeNfJdBtxp+vPQ3TCKa0QkBKn1U3waUGR
	 dhlqqqZ+rcZ2QKwB7zWKpRTN7Eq5Z7xC5ZhyCuaBLcEidRpcHgOFEehF5hBoBDr7vS
	 bYXyhedyAaA+3sQXFpSpnaRjywODhV3g3N7uVFxwuXaa5fkCZkzq6teJfmiFK58j1V
	 E7cgL5VxozvoQ==
Message-ID: <sashiko-outbox-259397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 14/14] gpio: regmap: remove irq_domain and the
 regmap-irq configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Walle" <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261209155314.2686390-15-mwalle@kernel.org>
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-15-mwalle@kernel.org>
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
Date: Wed, 09 Dec 2026 18:55:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: regmap: UAF of gpio_device in gpio_regmap_unregister()
--

commit 77c66f0cf7d9c7f45628faa5d9932a001ec96959
Author: Michael Walle <mwalle@kernel.org>

gpio: regmap: remove irq_domain and the regmap-irq configuration

This commit removes the legacy irq_domain and regmap-irq configuration fiel=
ds
from struct gpio_regmap_config and gpio_regmap_register(), now that all use=
rs
have been converted to .create_irq_domain().  It also moves
gpio_regmap_irq_reqres() and gpio_regmap_irq_relres() under CONFIG_REGMAP_I=
RQ
and drops their __maybe_unused annotations.

> diff --git a/drivers/gpio/gpio-regmap.c b/drivers/gpio/gpio-regmap.c
> index 241f76ea08e6c..062409d4e73c4 100644
> --- a/drivers/gpio/gpio-regmap.c
> +++ b/drivers/gpio/gpio-regmap.c
> @@ -400,17 +400,17 @@ void gpio_regmap_relres_irq(struct gpio_regmap *gpi=
o, unsigned int offset)
>  }
>  EXPORT_SYMBOL_GPL(gpio_regmap_relres_irq);
> =20
> -static int __maybe_unused gpio_regmap_irq_reqres(void *irq_drv_data, irq=
_hw_number_t hwirq)
> +#ifdef CONFIG_REGMAP_IRQ
> +static int gpio_regmap_irq_reqres(void *irq_drv_data, irq_hw_number_t hw=
irq)
>  {
>  	return gpio_regmap_reqres_irq(irq_drv_data, hwirq);
>  }
> =20
> -static void __maybe_unused gpio_regmap_irq_relres(void *irq_drv_data, ir=
q_hw_number_t hwirq)
> +static void gpio_regmap_irq_relres(void *irq_drv_data, irq_hw_number_t h=
wirq)
>  {
>  	gpio_regmap_relres_irq(irq_drv_data, hwirq);
>  }
> =20
> -#ifdef CONFIG_REGMAP_IRQ

[Severity: Medium]
Can gpio_regmap_irq_reqres() and the other IRQ callbacks trigger a
use-after-free on struct gpio_device during gpio_regmap_unregister()?

In gpio_regmap_unregister(), gpiochip_remove() runs before the IRQ domain is
torn down:

drivers/gpio/gpio-regmap.c:gpio_regmap_unregister() {
	...
	gpiochip_remove(&gpio->gpio_chip);

	if (gpio->remove_irq_domain)
		gpio->remove_irq_domain(gpio);

#ifdef CONFIG_REGMAP_IRQ
	if (gpio->irq_chip_data)
		regmap_del_irq_chip(gpio->regmap_irq_line, gpio->irq_chip_data);
#endif
	...
}

Because the domain is attached with gpiochip_irqchip_add_domain(),
gpiochip_irqchip_remove() leaves the external IRQ domain and parent IRQ liv=
e.
When no gpiod or chardev consumer holds a reference, gpio_device_put(gdev) =
at
the end of gpiochip_remove() frees gdev and gdev->descs while
gpio->gpio_chip.gpiodev remains dangling.

CPU0                                CPU1
gpio_regmap_unregister()
  gpiochip_remove(&gpio->gpio_chip)
    gpiochip_free_remaining_irqs()
    gpiochip_irqchip_remove()
      /* external domain kept */
    gpio_device_put(gdev)
      gpiodev_release()
        kfree(gdev->descs)
        kfree(gdev)
                                    request_irq()
                                      ...
                                        gpio_regmap_irq_reqres()
                                          gpiochip_reqres_irq()
                                            gc->gpiodev->owner
                                              <-- use-after-free
  remove_irq_domain(gpio)
  regmap_del_irq_chip(...)

In that window, a concurrent request_irq() dereferences freed
gc->gpiodev->owner and writes to freed gdev->descs[offset].flags in
gpiochip_lock_as_irq(), which can cause a kernel oops or heap corruption.

A concurrent request_irq() that completes after
gpiochip_free_remaining_irqs() is also never freed by gpiochip_remove(),
leaving an active IRQ whose callbacks can later use freed gpio memory after
kfree(gpio).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209155314.2686=
390-1-mwalle@kernel.org?part=3D14
