Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242563;
	b=plxKqZs0xFGNot7wD6QDU8PNaFCQYRZ7g3jc/KPlfzC87aAwXmKTj6S1c9vcXKfU4Y6a
	 3cWhsb7pw7+lBtS8FywmP3oSywGilLem9gr4Ynh604FZzODJjePrxNAdu73puZCXQCx1c
	 tXFn156OMdv315Qed8OGXonfAtnedGZRYezys7xRG3ATgUx24IXcpVBJpGEKvL/u+qx9e
	 JDW1ESLsRJZT++Z+4BpxzgRSKbc2QjzY8QK2GC6eu5lCsdlGkr4/U4LCQisCWo9YqqU+O
	 WSSGElmp9luCLEExS5zOgOnFzLmvsrb1MbEyv2FM1nqAXQN7h5lZHV0zF+V5Kifh6QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242563;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fItKiKfxpdp8ZPyWLqXYjqN41TLON6/atxb7dBWoAKc=;
	b=ZZaBHjeGqg1L9AAbrIsicWCwwL9x2qPTyCauJw5U+TRqcMceppQ0j9XtJAh0NpCHANG4
	 IAft878KR9cXzUv/Te16DbYcy8QLrKxx2gmAiDc0/zi4ch++TuHqNF8+NktNmarefBxlN
	 piciWtNH3Cqb50Hsf5AF3uUmxI6p9a+vRGHvxFNRPMX0NjjnWzeRD6URIItN8zyg0OiZr
	 XEEIYzfvrM137ccjLHSreOQclB/8lUJPmr7rImWKnDz9iMsGzVv1ZrYB7A7l5fudKHVZE
	 OmFoJC7Eh/qZfGcTmFxqpr7ugYRzMfaCr+QENDK9jjE0Q7s7mA3xEDIV/21TVdKHl+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ne/DymZK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683FD606A32F
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 10:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ne/DymZK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDB771F01567;
	Mon, 14 Dec 2026 10:02:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242563;
	bh=fItKiKfxpdp8ZPyWLqXYjqN41TLON6/atxb7dBWoAKc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ne/DymZKFYegbN9Lr1sv5ccf6i0Yutpp2EKoN7zWeVpsQOILltE27/o6wpQnhDIFk
	 /GU4668AjX9oCmyxNaOoVPrmk1ihRJRkycwor7mEg78b4Hi9mfN2sUJOdl6JD6KdPM
	 dSa2EHdbA2KqCProq5RBmo8WWvyjO4zXpCsSWR2GcYEzQ71Xmtn3NDvY2StHx49NcD
	 EFSQLsA/zyexnEoDRVxJiEsKhhQ/I2QzcIN/gmmDolnqmVOZPy2IUUslyXAJRzp8nM
	 G6pfOFHAESXCPom3XpmUzMXe+e3clCvZ5pR8untJUDEQs/PAVDQmhQfEPYeaC1IFS/
	 dxdr8zLU/qeiw==
Message-ID: <sashiko-outbox-268255@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 14/14] gpio: regmap: remove irq_domain and the
 regmap-irq configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Walle" <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261214093925.367529-15-mwalle@kernel.org>
References: <20261214093925.367529-1-mwalle@kernel.org>
 <20261214093925.367529-15-mwalle@kernel.org>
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
Date: Mon, 14 Dec 2026 10:02:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: regmap: UAF of gpio_device in gpio_regmap_unregister()
--

commit f62d25c1f2ae0be4b68addf5cc6773388700bdc0
Author: Michael Walle <mwalle@kernel.org>

gpio: regmap: remove irq_domain and the regmap-irq configuration

This commit removes the old irq_domain and regmap_irq_chip configuration
fields from struct gpio_regmap_config and their handling in
gpio_regmap_register(), leaving .create_irq_domain() as the only way to
attach an IRQ domain.  It also replaces the __maybe_unused annotations on
gpio_regmap_irq_reqres() and gpio_regmap_irq_relres() with a
CONFIG_REGMAP_IRQ guard.

> diff --git a/drivers/gpio/gpio-regmap.c b/drivers/gpio/gpio-regmap.c
> index 241f76ea08e6c..062409d4e73c4 100644
> --- a/drivers/gpio/gpio-regmap.c
> +++ b/drivers/gpio/gpio-regmap.c
[ ... ]
> @@ -630,8 +622,6 @@ struct gpio_regmap *gpio_regmap_register(const struct=
 gpio_regmap_config *config
>  	if (ret < 0)
>  		goto err_free_bitmap_output;
> =20
> -	irq_domain =3D config->irq_domain;
> -
>  	if (config->create_irq_domain) {
>  		irq_domain =3D config->create_irq_domain(gpio);
>  		ret =3D PTR_ERR_OR_ZERO(irq_domain);
> @@ -640,22 +630,6 @@ struct gpio_regmap *gpio_regmap_register(const struc=
t gpio_regmap_config *config
>  		gpio->remove_irq_domain =3D config->remove_irq_domain;
>  	}
> =20
> -#ifdef CONFIG_REGMAP_IRQ
> -	if (config->regmap_irq_chip) {
> -		gpio->regmap_irq_line =3D config->regmap_irq_line;
> -		config->regmap_irq_chip->irq_reqres =3D gpio_regmap_irq_reqres;
> -		config->regmap_irq_chip->irq_relres =3D gpio_regmap_irq_relres;
> -		config->regmap_irq_chip->irq_drv_data =3D gpio;
> -		ret =3D regmap_add_irq_chip_fwnode(dev_fwnode(config->parent), config-=
>regmap,
> -						 config->regmap_irq_line, config->regmap_irq_flags,
> -						 0, config->regmap_irq_chip, &gpio->irq_chip_data);
> -		if (ret)
> -			goto err_remove_gpiochip;
> -
> -		irq_domain =3D regmap_irq_get_domain(gpio->irq_chip_data);
> -	}
> -#endif
> -
>  	if (irq_domain) {
>  		ret =3D gpiochip_irqchip_add_domain(chip, irq_domain);
>  		if (ret)

[Severity: Medium]
Can gpio_regmap_unregister() trigger a use-after-free on struct gpio_device?

Because the IRQ domain is attached via gpiochip_irqchip_add_domain(),
domain_is_allocated_externally is true and gpiochip_irqchip_remove() leaves
the IRQ domain and parent interrupt active.  In gpio_regmap_unregister(),
gpiochip_remove() runs before remove_irq_domain() and regmap_del_irq_chip()
(following commit "gpio: regmap: remove gpiochip before tearing down
irqchip"):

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

When no gpiod or chardev user holds a reference to gdev, gpiochip_remove()
frees gdev and gdev->descs while the IRQ domain is still live.  A concurrent
request_irq() on a line from that domain can then call into the freed
gpio_device:

CPU0                              CPU1
gpio_regmap_unregister()
  gpiochip_remove()
    ...
    gpio_device_put(gdev)
      gpiodev_release()
        kfree(gdev->descs)
        kfree(gdev)
                                  request_irq()
                                    gpio_regmap_irq_reqres()
                                      gpiochip_reqres_irq()
                                        gc->gpiodev->owner <-- use-after-fr=
ee
  gpio->remove_irq_domain(gpio)
  regmap_del_irq_chip(...)

gpiochip_reqres_irq() dereferences the freed gc->gpiodev->owner and
gpiochip_lock_as_irq() writes to the freed gdev->descs[offset].flags, which
can cause a kernel oops or heap memory corruption.  A request_irq()
completing after gpiochip_free_remaining_irqs() can also leave an active IRQ
action referencing freed gpio memory after kfree(gpio).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093925.3675=
29-1-mwalle@kernel.org?part=3D14
