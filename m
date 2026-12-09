Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837910;
	b=lQlni11GUYDFTV6j4CTnUcSAhdlISlZ0fhziFaTXH+StGTv5IJG44w+xz1eDJP6hv42X
	 /u/tMnIFVZmgf9CWjOpJ23V+RDvjWra1j3EJu4ZaJsKulxU/RjSrNWYatqxuv2XUhzAIV
	 UOW23/9KXwEKn42rvfqifB2PZqbUgodIPg22OEaGONvgHM/oU3iH6qf5sKnC+SS47991m
	 zUchstCwGdKu5lDeiZg9yqCcPRGP8BTaNjKFF9VNu4VGKooUbY5cUSt1VZwdxe34wNUKF
	 zoKBQR9VKi8qYXYm1vG2LssJtavctjxqIpfEPJUkqehfflEyDfhPiikBtTFmuqn/uXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837910;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YfM0bHnuImSI5vpB439j0VX0zFY7VXtoew4Jo55Cy9U=;
	b=2sQNzMn9MQZxshlsvKpkYTXBdBXXRcfPoHpymJJY9pDdb7SN7CJjiU35AnQkIUuw8tbn
	 Sqe+pV4Kt247cGTe6kNkgGclO5JWLWznUv1pALzB7HtnJIAdaimz4ZNORkfay17ylSOg+
	 tvqs/QWps1Y7qaSZwDa2U0HrP8L66m4U+Izqf+Qr6/HapvvXT5XmsCBDbYl3tHjqlo+Zj
	 eDu1QqAZe6EYb+hiFIKpOukXY6pbgrIfqQGwG6jzW8iK1yBei+9dvN9d0fQZs0AuNe4kM
	 qJC+/3P8mSUeKTogNrS8ge9RL7XkJRsikfY/VoUfSIdeRufMYiA0Ve0LYB5uP9IKAHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rv0yPNvR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1382606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 17:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rv0yPNvR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BAFC1F0092B;
	Wed,  9 Dec 2026 17:38:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837910;
	bh=YfM0bHnuImSI5vpB439j0VX0zFY7VXtoew4Jo55Cy9U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rv0yPNvRP7HRab3IMIPraZjnAqdbQbv+Kp1gqEx/bSobl+qgvFVLW8hHnDniDYS0n
	 C9RKegtLc0UDroL0DIZhcFOswKbnh9Cak4KbNmkBmoo44BHMyYYJtgYswHHnyngpH9
	 AjFUBjbZB9JO3N0GnADgdl6vF7+VglVm+WvcL2u9lzWcBUQJ0nny4kdyDKY7TzLPp4
	 OlBnoLjBv06z99RlFCrdtreF5OZNquiDvuaagu/dm7yoEFwOAHSY69/9MXxCzaVHwm
	 bTRZqGHz1iRwCWw2Ev15FRsEdvAiAXlqbYKkymtS+J0lXEBXGJj17cOg5A5PZ4dIvG
	 TXfKISSyGCqpw==
Message-ID: <sashiko-outbox-259300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/14] gpio: sl28cpld: create the regmap-irq chip
 from the gpio-regmap callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Walle" <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261209155314.2686390-9-mwalle@kernel.org>
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-9-mwalle@kernel.org>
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
Date: Wed, 09 Dec 2026 17:38:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: UAF of gpio_device via regmap-irq reqres/relres on
  teardown
--

commit cc5b940c2d19d54edc1d647eb3147a751b1c8625
Author: Michael Walle <mwalle@kernel.org>

gpio: sl28cpld: create the regmap-irq chip from the gpio-regmap callback

This commit converts the sl28cpld GPIO driver to register its regmap-irq
domain via gpio_regmap_config.create_irq_domain and
gpio_regmap_add_irq_chip() instead of calling
devm_regmap_add_irq_chip_fwnode() directly.

> diff --git a/drivers/gpio/gpio-sl28cpld.c b/drivers/gpio/gpio-sl28cpld.c
> index 57cadeb07fdeb..46141da2d2f7f 100644
> --- a/drivers/gpio/gpio-sl28cpld.c
> +++ b/drivers/gpio/gpio-sl28cpld.c
> @@ -44,14 +44,28 @@ static const struct regmap_irq sl28cpld_gpio_irqs[] =
=3D {
>  	REGMAP_IRQ_REG_LINE(7, 8),
>  };
> =20
> +struct sl28cpld_gpio {
> +	struct regmap_irq_chip irq_chip;
> +	int irq;
> +};
> +
> +static struct irq_domain *sl28cpld_gpio_create_irq_domain(struct gpio_re=
gmap *gpio)
> +{
> +	struct sl28cpld_gpio *sl28cpld_gpio =3D gpio_regmap_get_drvdata(gpio);
> +
> +	return gpio_regmap_add_irq_chip(gpio, sl28cpld_gpio->irq,
> +					IRQF_SHARED | IRQF_ONESHOT,
> +					&sl28cpld_gpio->irq_chip);
> +}

[Severity: Medium]
Can this cause a use-after-free of struct gpio_device during driver unbind?

gpio_regmap_add_irq_chip() sets irq_reqres and irq_relres to
gpio_regmap_irq_reqres() and gpio_regmap_irq_relres(), which forward to
gpiochip_reqres_irq() and gpiochip_relres_irq() and access gc->gpiodev
without pinning it.

On unbind, gpio_regmap_unregister() calls gpiochip_remove() before
regmap_del_irq_chip().  Because the regmap-irq domain is externally
allocated, gpiochip_remove() leaves the domain registered while
gpio_device_put() frees gdev and gdev->descs when no gpiod or chardev user
holds a reference, leaving gc->gpiodev dangling:

CPU0                            CPU1
gpio_regmap_unregister()
  gpiochip_remove()
    gpio_device_put(gdev)
      gpiodev_release()
        kfree(gdev)
                                request_irq()
                                  regmap_irq_reqres()
                                    gpiochip_reqres_irq()
                                      gc->gpiodev->owner
                                        <-- use-after-free
  regmap_del_irq_chip()

A concurrent request_irq() or free_irq() from an IRQ consumer that holds no
gpio_device reference then dereferences the freed gdev and gdev->descs.  If
request_irq() wins in this window, an active irqaction also remains when
regmap_del_irq_chip() disposes the domain, so a later free_irq() accesses
freed regmap_irq_chip_data and gpio_regmap as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209155314.2686=
390-1-mwalle@kernel.org?part=3D8
