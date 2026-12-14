Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242059;
	b=t8eaWQp6fnlVecdspl/4VH69xfj3jO0Lipc7XsREem3hxijE/mtdxTwnWJsXKwv6Ut1I
	 x++aa4dxawXdFS4V+/C2NZNum4GxZGhLt583FEaJCMYpDByJpmjT1cDiSvj9tbdmitzh+
	 76CAywDGWs7SBD9oOUWI5rRAm4L3Wx8HR/840ijSMZeRJNg0jyX34Th5/fCG2P+XG9Pvj
	 T4015jkyv+/HJ7MtUwufQNIgwm1Vl0sHNLtEoVH9O/jXkFeh6WXG2Zcvg0AJ3/p1xED4e
	 g9p+sU/6+sitWASef0mdwCVyFzveyWaRA43LeQwci3QUIRaopjmiDg77KqPky8spWvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242059;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uCwSBjUBTgeyaoGNHkOx8a/dIxZgD65AK6GBzkbHsCM=;
	b=ZKeVPVL6x//WP/nJX9ZwhZTZtciVrThJRIXYF16nulmfvsA79U467NsEEjQCjd97Wf91
	 5BipZHF/oVGydwI/L2mCB0iicXxZw1xgnURvIesD75TwoIcecHTLChAMxaotz3z1hzENe
	 AwQQ4MwpJQaC9ViTJ6vU1diR38mQENrKG//gyoSZp+y0PDn54YlpTKwHff4W/hdFSTZ/R
	 OyCD5LOAiTsCCA5vwoOUop4B/VIaFmwUNwjBXkYcp55MjejhSh1gfsIy53oxdhPs1RdyH
	 JONfN3wHePRtZC3HJRb1iR69vE971BLmcxWDn4Mhgga5ydW5I8EfrNIPYKzI7iMfMBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ork3j/P1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73793606A32D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ork3j/P1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CFD81F01563;
	Mon, 14 Dec 2026 09:54:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242059;
	bh=uCwSBjUBTgeyaoGNHkOx8a/dIxZgD65AK6GBzkbHsCM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ork3j/P1VZWWpByAAKmXecABFI7GtoounKrqZLifOgoYCHIYYcAl7KUrNJJVgm/9a
	 hWV5/okc9aJSHCc3GhQNF8axr7Dqb0+bkl80Bdb5hBKxW/ZV8uy9uVS0FDjQ56HuLd
	 MKw3pqGGGdB74iJJwGqMvv33tnVs1zpt2WUZxCh9hXIIYrJAOYTgJUbAfq1BnYWcmd
	 /IGdlF4WbnnKZAihj7ez6sDc34pmloXBcpP6J8W/9hgri1byTKlqSFbl1W+N2FpZrf
	 qmv8Bon2PG/nviL2cLZrt/onnWli6nz/54K1p/xEMG3Tt5lc8EHDRYPYIuaiGYnEfF
	 7ExkwpEP9i0pg==
Message-ID: <sashiko-outbox-268232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 03/14] gpio: regmap: add callbacks to handle IRQ
 domains
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Walle" <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261214093925.367529-4-mwalle@kernel.org>
References: <20261214093925.367529-1-mwalle@kernel.org>
 <20261214093925.367529-4-mwalle@kernel.org>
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
Date: Mon, 14 Dec 2026 09:54:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: regmap: UAF of gpio_device in remove_irq_domain()
  teardown order
--

commit 129d461fa7a218b270950990eecb4f0bf770b0b6
Author: Michael Walle <mwalle@kernel.org>

gpio: regmap: add callbacks to handle IRQ domains

This commit adds create_irq_domain() and remove_irq_domain() callbacks to
struct gpio_regmap_config so controller drivers can create their IRQ domain
after gpiochip_add_data() and tear it down during unregistration or error
rollback.

> diff --git a/drivers/gpio/gpio-regmap.c b/drivers/gpio/gpio-regmap.c
> index c04b79da5cdb4..bda0bc572e3ee 100644
> --- a/drivers/gpio/gpio-regmap.c
> +++ b/drivers/gpio/gpio-regmap.c

[ ... ]

> @@ -573,6 +593,9 @@ struct gpio_regmap *gpio_regmap_register(const struct=
 gpio_regmap_config *config
>  err_remove_gpiochip:
>  	gpiochip_remove(chip);
>
> +	if (gpio->remove_irq_domain)
> +		gpio->remove_irq_domain(gpio);
> +
>  #ifdef CONFIG_REGMAP_IRQ
>  	if (gpio->irq_chip_data)
>  		regmap_del_irq_chip(gpio->regmap_irq_line, gpio->irq_chip_data);
> @@ -601,6 +624,9 @@ void gpio_regmap_unregister(struct gpio_regmap *gpio)
>  	 */
>  	gpiochip_remove(&gpio->gpio_chip);
>
> +	if (gpio->remove_irq_domain)
> +		gpio->remove_irq_domain(gpio);
> +
>  #ifdef CONFIG_REGMAP_IRQ
>  	if (gpio->irq_chip_data)
>  		regmap_del_irq_chip(gpio->regmap_irq_line, gpio->irq_chip_data);

[Severity: Medium]
Can calling gpiochip_remove() before gpio->remove_irq_domain() cause a
use-after-free of struct gpio_device (gdev)?

gpiochip_irqchip_add_domain() marks the domain as externally allocated, so
gpiochip_irqchip_remove() inside gpiochip_remove() leaves it live.  When no
gpiod or chardev consumer holds gdev, gpio_device_put(gdev) frees gdev and
gdev->descs while the IRQ domain is still reachable:

CPU0                            CPU1
gpio_regmap_unregister()
  gpiochip_remove()
    gpiochip_irqchip_remove()
      (external domain kept)
    gpio_device_put(gdev)
      gpiodev_release()
        kfree(gdev)
                                request_irq()
                                  gpio_regmap_reqres_irq()
                                    gpiochip_reqres_irq()
                                      gc->gpiodev->owner  <-- use-after-free
  gpio->remove_irq_domain()

Even if another consumer pins gdev, on sleeping regmap chips a concurrent
request_irq() after gpiochip_free_remaining_irqs() still succeeds because
gpiochip_lock_as_irq() skips gpiod_get_direction() and never checks
gdev->chip, leaving an active irqaction referencing gpio after kfree(gpio).

On the err_remove_gpiochip path in gpio_regmap_register(), if
gpiochip_irqchip_add_domain() fails after create_irq_domain() exposed the
domain, chip->to_irq is still NULL so gpiod_free_irqs() returns early witho=
ut
freeing already-requested IRQs before gdev and gpio are freed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093925.3675=
29-1-mwalle@kernel.org?part=3D3
