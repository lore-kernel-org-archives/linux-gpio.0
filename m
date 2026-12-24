Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091634;
	b=eEV+laVoHdfN6nsF+kHdsRXU5Y1YbtqZzP7CYeOWVZunefCiJamwMYbTGDtGQb8BMRcd
	 5wJIJs/tbkKPE5cMysTzwdYMHhUhyOQMKQJUGZF3FzVfZTGtYk9Tmy/mzeuSF3JlIQ4PW
	 FpFQAvOYJOc9gu8i9MnTXaHgcLkqjFiyJcKOhVCfzzQKILtL6/A0zPPy5/ndS5dKPgktk
	 OunQWnejP9NzdLQXQlZJEpnhKFT0QZvt8qeh7J/nTnS3aa3S6q81aEtSSTsUvFZyLilaB
	 f3YEQtS03XEJHE3nkAovvyggsQXBK4OBfIiBTMQXQhh94rOCJ3KzTdyQHSqZrRbMB+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091634;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/lSb7PJf/xEAj8D2BNQ/OED6+w4ZbMxx+iYMqXjQ62w=;
	b=tRyzWsKwjrvvovnrquHW+MkORmH4EDhN9Q0SnT4EOqjLfQlkjGLAkk5u9d0+ppb37Qa+
	 mzE6pfYUFdG7ySrtMKaXhjMPuAz7SSpw9tF2/zvPf+p+nJB/fH/HhJkaEgDtP6BORWHUS
	 h7HnmcTVSTAMGx/0ryN27cq0MsyKPiwOVGMrj7Ma++iRx1aIvFFqV2pEatdUKnYKWX1kj
	 ITwC5BjLfaYTGM1M5fqgXEFuWVMY9L0ibePEC8/nqHoINLHrEIYUUA4xdXKveG4Nxh91x
	 jA+59UcKljIhcU852NV7eRPq0bBFxz2KEyStuQ3Bp92WAdTBaIp5C1U1D7UMXrsrsYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CTJz/kO8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A252606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 05:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTJz/kO8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6BA21F000D9;
	Thu, 24 Dec 2026 05:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798091633;
	bh=/lSb7PJf/xEAj8D2BNQ/OED6+w4ZbMxx+iYMqXjQ62w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CTJz/kO8lM1XfP4am1CoYcdJKwfQ1Odx0E0oPxOdPC/UVVbDGlFliaWIu1v8gTnw7
	 QMVSWXHA0nfiJ2flu1YibT8dP8n013iuRBMvoJXJii1LrpHvdBgiRvmgT2/MvHFhOa
	 aUYTAIkGLEl0S+WwhP5yjsT/wkBR7Mwz9WWFxxTaqbNrroslNyvu0HTsXEdd7VH34D
	 0rmCUUFjI8LYqBzN2FSrMQeFfOAq+k+HUwo8mUKgobRXRQkaI/dCI0lnaQjRc2SMEy
	 sH18y773tKqpipsOGkpWRz7Iouuam8PA4nO4PrsTicdHwfu+91DvzLHpMbM229uUti
	 Mx5nWRii4UiKg==
Message-ID: <sashiko-outbox-286903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] gpio: mvebu: lock the GPIO lines used as
 interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261224054311.1173518-4-rosenp@gmail.com>
References: <20261224054311.1173518-1-rosenp@gmail.com>
 <20261224054311.1173518-4-rosenp@gmail.com>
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
Date: Thu, 24 Dec 2026 05:53:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: mvebu: UAF of freed gpio_device in
  mvebu_gpio_irq_reqres()/relres()
- [Medium] gpio: mvebu: missing gpiochip_disable_irq()/enable_irq()
  blocks output mode
--

commit 9a05647dc7967c17af3c216511a99bdf5d1b4fc5
Author: Rosen Penev <rosenp@gmail.com>

gpio: mvebu: lock the GPIO lines used as interrupts

This commit adds irq_request_resources and irq_release_resources callbacks
to the mvebu generic irq_chips so requested interrupts lock and unlock
their GPIO lines via gpiochip_reqres_irq() and gpiochip_relres_irq().

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index 1adbfabac7cbd..056de6f6153df 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c
> @@ -409,6 +409,22 @@ static int mvebu_gpio_to_irq(struct gpio_chip *chip,=
 unsigned int pin)
>  /*
>   * Functions implementing the irq_chip methods
>   */
> +static int mvebu_gpio_irq_reqres(struct irq_data *d)
> +{
> +	struct irq_chip_generic *gc =3D irq_data_get_irq_chip_data(d);
> +	struct mvebu_gpio_chip *mvchip =3D gc->private;
> +
> +	return gpiochip_reqres_irq(&mvchip->chip, irqd_to_hwirq(d));
> +}
> +
> +static void mvebu_gpio_irq_relres(struct irq_data *d)
> +{
> +	struct irq_chip_generic *gc =3D irq_data_get_irq_chip_data(d);
> +	struct mvebu_gpio_chip *mvchip =3D gc->private;
> +
> +	gpiochip_relres_irq(&mvchip->chip, irqd_to_hwirq(d));
> +}

[Severity: Medium]
Can mvebu_gpio_irq_reqres() and mvebu_gpio_irq_relres() use a freed
gpio_device during driver unbind?

mvebu_gpio_probe() registers mvebu_gpio_remove_irq_domain() via
devm_add_action_or_reset() before devm_gpiochip_add_data().  On unbind,
devres runs in reverse order, so gpiochip_remove() drops the gpiochip
reference on gdev before the IRQ domain is torn down.

CPU0                              CPU1
mvebu unbind (devres teardown)
  gpiochip_remove()
    gpio_device_put(gdev)
      kfree(gdev)
  mvebu_gpio_remove_irq_domain()
    synchronize_rcu()
                                  request_irq()
                                    mvebu_gpio_irq_reqres()
                                      gpiochip_reqres_irq()
                                        gc->gpiodev->owner
                                          <-- use-after-free
    irq_domain_remove_generic_chips()
    irq_domain_remove()

When no GPIO descriptor holds an extra reference on gdev, gpiodev_release()
frees gdev, gdev->descs, and gdev->srcu before synchronize_rcu() completes.
A concurrent request_irq() then dereferences the dangling
mvchip->chip.gpiodev in gpiochip_reqres_irq(), causing a use-after-free.

A similar race happens if request_irq() is preempted inside
gpiochip_lock_as_irq() after gpiod_get_direction() drops gdev->srcu and
before GPIOD_FLAG_USED_AS_IRQ is set, letting gpiochip_remove() skip the
line and leaving mvebu_gpio_irq_relres() to touch freed gdev on free_irq().

In addition, irq_remove_generic_chip() clears d->chip and d->chip_data
under desc->lock rather than desc->request_mutex, so it does not serialize
against an in-flight mvebu_gpio_irq_reqres() or mvebu_gpio_irq_relres().

[ ... ]

> @@ -1459,6 +1475,8 @@ static int mvebu_gpio_probe(struct platform_device =
*pdev)
>  	ct->chip.irq_unmask =3D mvebu_gpio_level_irq_unmask;
>  	ct->chip.irq_set_type =3D mvebu_gpio_irq_set_type;
>  	ct->chip.irq_set_wake =3D mvebu_gpio_set_wake_irq;
> +	ct->chip.irq_request_resources =3D mvebu_gpio_irq_reqres;
> +	ct->chip.irq_release_resources =3D mvebu_gpio_irq_relres;
>  	ct->chip.flags =3D IRQCHIP_SET_TYPE_MASKED | IRQCHIP_MASK_ON_SUSPEND;
>  	ct->chip.name =3D mvchip->chip.label;
> =20
> @@ -1469,6 +1487,8 @@ static int mvebu_gpio_probe(struct platform_device =
*pdev)
>  	ct->chip.irq_unmask =3D mvebu_gpio_edge_irq_unmask;
>  	ct->chip.irq_set_type =3D mvebu_gpio_irq_set_type;
>  	ct->chip.irq_set_wake =3D mvebu_gpio_set_wake_irq;
> +	ct->chip.irq_request_resources =3D mvebu_gpio_irq_reqres;
> +	ct->chip.irq_release_resources =3D mvebu_gpio_irq_relres;
>  	ct->chip.flags =3D IRQCHIP_SET_TYPE_MASKED | IRQCHIP_MASK_ON_SUSPEND;
>  	ct->handler =3D handle_edge_irq;
>  	ct->chip.name =3D mvchip->chip.label;

[Severity: Medium]
Does this regress consumers that disable the IRQ before driving the GPIO
line as an output?

gpiochip_reqres_irq() calls gpiochip_lock_as_irq(), which sets both
GPIOD_FLAG_USED_AS_IRQ and GPIOD_FLAG_IRQ_IS_ENABLED.  Neither chip_type
calls gpiochip_disable_irq() or gpiochip_enable_irq(), so
GPIOD_FLAG_IRQ_IS_ENABLED stays set until free_irq().

A consumer that calls disable_irq() (or requests the IRQ with
IRQF_NO_AUTOEN) and then calls gpiod_direction_output() will now fail with
-EIO in gpiod_direction_output_nonotify().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224054311.1173=
518-1-rosenp@gmail.com?part=3D3
