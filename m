Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833935;
	b=U9Vgnk4nqVXwubSFrPy2JdyKL8mlSZR31Fft41E11/EKGckoh+TWiDHn0wnsBs8uxJwo
	 in7q1ayT2NCnKRuaX7xqC7YV0vpOkHFhN9Ryh/5KImHql62tZ7ctr3ZSngd1fb5lcohew
	 5Q+RX2SslZBqjfegXD125HnfXPkKdRsIsczEIlKSRnI3PoPvbdOZZGwECAKgqGMTADzpD
	 fFr5J5egMqbGxURF0FW8/nvFpCqoEmjyFVNQ8SQjByb7WpYirkTVZXEqcc3sgW3XHkjUg
	 nBL7Ub4q8fQAff/iTio6U8zoI0HMRe57GIsATXKPIh5M6O0Qn4S+vdTq0B+2avIR7ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833935;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XHJokTMtC7nR7KZFoqKsNnpY/qRld7l3NauML7ICPa0=;
	b=kCnYA7jZbX5pmsCheAL1VvKgOoQKpDOd3dPNxsul3WnIcnWvqzfs9dUiZvMprzABYsZV
	 I+FrtiFltDlx5NrWLHi1lU701RWqDVSy6fGD1pVQwIXiWDT3EbgS4OjggewZ7i1S8xoob
	 VccbmHkAs8fbfVvZwMR8wrnTfdvqfwpcZLs9Die9eqUAul5rRa9qMVejMWtck+DK4tOPr
	 OtN8one/S+Jsxcmiqwz6C5GBk+Onjp5UfF7KlZOjwaSPsJbgsxWDAeetKGIANaQRZDIii
	 miFT8SdasYYPyzUol/k0kiRDLYB0+heF9reqZ2DsbA0cvqeoEWWW6DUxKynQHMiCkGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCFryK7o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F39606A32D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 16:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCFryK7o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96B6E1F0092B;
	Wed,  9 Dec 2026 16:32:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833934;
	bh=XHJokTMtC7nR7KZFoqKsNnpY/qRld7l3NauML7ICPa0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LCFryK7oPDqPJnOyRXxgVv5ZrYQRVDNn3ePhLp7ksR+XCNXctf5TGIT6ry+RtFPew
	 WhU56BKFVx8cSH2BIUipoLuH2BErsRqWnEnVCiU2n5DcYJYS1UmtoFngEjYbJYiBgG
	 UAxbsTOmU4Nh47VMjNURvmcOpG1lvVu0jj2itJyL1N3DIuHRMJEuXrchjgoKL2oHzi
	 KW9HGzD4H4jxxHpwe327Qu1RcatqikKtRUuGbVuLUP69lXVgE3reha1AY0te443tTA
	 41ZKV6XVXwEQS8zy3EzrOQyy9PrfxcjZcAMoQcM6numnoaVaU+wtlgnQfGwcHHQ8wu
	 Lw077LIJ3LtBQ==
Message-ID: <sashiko-outbox-259163@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/14] gpio: regmap: add callbacks to handle IRQ
 domains
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Walle" <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261209155314.2686390-4-mwalle@kernel.org>
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-4-mwalle@kernel.org>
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
Date: Wed, 09 Dec 2026 16:32:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: regmap: UAF of gpio_device in remove_irq_domain()
  teardown order
--

commit fe7e9f6b10ca4a2ca43d4220fc1940ea86f7f1e3
Author: Michael Walle <mwalle@kernel.org>

gpio: regmap: add callbacks to handle IRQ domains

This commit adds create_irq_domain() and remove_irq_domain() callbacks to
struct gpio_regmap_config so drivers can create an IRQ domain after the
gpio_chip is registered and tear it down after the gpio_chip is removed.

> diff --git a/drivers/gpio/gpio-regmap.c b/drivers/gpio/gpio-regmap.c
> index c04b79da5cdb4..bda0bc572e3ee 100644
> --- a/drivers/gpio/gpio-regmap.c
> +++ b/drivers/gpio/gpio-regmap.c

[ ... ]

> @@ -573,6 +593,9 @@ struct gpio_regmap *gpio_regmap_register(const struct=
 gpio_regmap_config *config
>  err_remove_gpiochip:
>  	gpiochip_remove(chip);
> =20
> +	if (gpio->remove_irq_domain)
> +		gpio->remove_irq_domain(gpio);
> +
>  #ifdef CONFIG_REGMAP_IRQ
>  	if (gpio->irq_chip_data)
>  		regmap_del_irq_chip(gpio->regmap_irq_line, gpio->irq_chip_data);
> @@ -601,6 +624,9 @@ void gpio_regmap_unregister(struct gpio_regmap *gpio)
>  	 */
>  	gpiochip_remove(&gpio->gpio_chip);
> =20
> +	if (gpio->remove_irq_domain)
> +		gpio->remove_irq_domain(gpio);
> +
>  #ifdef CONFIG_REGMAP_IRQ
>  	if (gpio->irq_chip_data)
>  		regmap_del_irq_chip(gpio->regmap_irq_line, gpio->irq_chip_data);

[Severity: Medium]
Can calling remove_irq_domain() after gpiochip_remove() trigger a
use-after-free of struct gpio_device?

Because gpiochip_irqchip_add_domain() marks the domain as externally
allocated, gpiochip_irqchip_remove() leaves the domain registered.  When no
chardev or gpiod consumer holds gdev, gpio_device_put(gdev) at the end of
gpiochip_remove() frees gdev and gdev->descs (gpiochip_reqres_irq() only
takes a module reference, not a gpio_device reference).

Between gpiochip_remove() and remove_irq_domain(), a concurrent IRQ consumer
invokes the driver's irq_chip callbacks, which forward through
gpio_regmap_*_irq() into gpiolib and dereference the freed gdev:

CPU0                            CPU1
gpio_regmap_unregister()
  gpiochip_remove()
    gpio_device_put(gdev)
      gpiodev_release()
        kfree(gdev->descs)
        kfree(gdev)
                                request_irq()
                                  gpio_regmap_reqres_irq()
                                    gpiochip_reqres_irq()
                                      gc->gpiodev->owner <-- use-after-free
  gpio->remove_irq_domain()

The err_remove_gpiochip rollback path in gpio_regmap_register() has the same
teardown order.  In addition, if request_irq() runs after
gpiochip_free_remaining_irqs() (or after gpiochip_irqchip_add_domain() fails
with chip->to_irq still NULL, causing gpiod_free_irqs() to return early),
sleeping regmaps skip gpiod_get_direction() in gpiochip_lock_as_irq(),
allowing request_irq() to succeed and leave an active irqaction referencing
the freed gpio and gdev.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209155314.2686=
390-1-mwalle@kernel.org?part=3D3
