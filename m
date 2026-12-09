Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839897;
	b=PZb6cg9jfzzmSKlfltMcUlpYaommJgqzRJ35UfwsZQ0crAVmu8tRTkRTsagir90wUmMs
	 QKaF9YJGmESkTURgPwgyAvttFLGFWdWN7O1NwoimqzVAQpYx7crZvop8GeThzmQvXNR3y
	 zSI1r+NXpImsw/I6GbRytXQ4W/YVnZpBbr35Vz4tQFXnGLrLjln5okuj3YtbetZ0zrwk6
	 HflU5r4SZcLyjOBhmWWnhup1VEYo4MwOzOhsj0upirhUMIxi+eDRUQy48rQV/Bw4bfsrV
	 3tMn5w4Dssr2C9TYQ8MJm3G121BeL0F+rb0eJeUVw92od2r++kX4bzt6j2PyBLiTDRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839897;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cMl+9yAPRKsnGTdDA2V2SKUBssyAVsQ2guq/kOpUtCE=;
	b=HAmzilCFctuuzTAqZikqBgdSdWnYlqX13g+vl9aWVLWey1HMvgWY8TjUjtUQqFhzqTEN
	 3it/awoLp1F7+q4sjhOyJuM9IL84fhmLMkymMuLHDCT2zLD4SJMhZA5ejYM+bSdS65a/D
	 45K00D1fPLOpNOy1AtXMrrY6PcqqpSG0+n73UTH38+1RCSvW3+yJM4D6QtCWx/KhBiA2w
	 oSxtPfOJdZcBoej3L5KS+4fzDkTC5ZHOcIUZbboxbjwkwXGP1SPTRjTLiojgJ7LPMZRSL
	 +/s//Zt/emKKGEMNc7UFD7VGEo1bXf1lFU2uKtoDfFqSTv/T9D0gP7Sf8aa9Lwznqvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAEulPUR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2761606A31A
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 18:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAEulPUR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CA4A1F0092B;
	Wed,  9 Dec 2026 18:11:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839897;
	bh=cMl+9yAPRKsnGTdDA2V2SKUBssyAVsQ2guq/kOpUtCE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iAEulPURPm1sLjBmrdP6mBtpQ0u4b0nZk+hNYxi1+2BD/Zyp33fU55IGxwBKVU/8A
	 XP0bU+7EryUSphqZ3Ph1BYKjS8V6XC2i/CSTTyTt6H6ERP2QRzv/XctD4CKwlnsChG
	 NIVbQu/4Lxdb/4DeXvnUWpruMWj/RftGO+L5wJJftHkQ2LIIUHlC30OD0ZP0XYvW/W
	 MUYaWPce/MEqZecMrnZsi7tbXtOLXM3Ak1r5rRJxXfZjrz/EeQVoaVOCTod/G+RByk
	 7lVUTzdLVDwSyuqm48vg36NqcdtW3bhAj7oz/aLGdP5A1UcyFz5Nw6Hs4ke7Bif14Q
	 Nn3ShdNdh5CUA==
Message-ID: <sashiko-outbox-259333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 11/14] gpio: ws16c48: create the regmap-irq chip from
 the gpio-regmap callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Walle" <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261209155314.2686390-12-mwalle@kernel.org>
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-12-mwalle@kernel.org>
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
Date: Wed, 09 Dec 2026 18:11:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] gpio: ws16c48: gpio_regmap_add_irq_chip() breaks IRQ setup on
  low inputs
- [Medium] gpio: regmap: use-after-free of gc->gpiodev on teardown via
  irq_reqres
--

commit 79c56b257014c91cc624d513e94413e9144d4b13
Author: Michael Walle <mwalle@kernel.org>

gpio: ws16c48: create the regmap-irq chip from the gpio-regmap callback

This commit converts gpio-ws16c48 to register its regmap-irq chip from a
gpio_regmap create_irq_domain() callback using gpio_regmap_add_irq_chip()
instead of calling devm_regmap_add_irq_chip() directly during probe.

> diff --git a/drivers/gpio/gpio-ws16c48.c b/drivers/gpio/gpio-ws16c48.c
> index cd0c35c057cbc..6a5e74fc3395c 100644
> --- a/drivers/gpio/gpio-ws16c48.c
> +++ b/drivers/gpio/gpio-ws16c48.c

[ ... ]

> @@ -242,6 +246,19 @@ static int ws16c48_irq_init_hw(struct regmap *const =
map)
>  	return regmap_write(map, WS16C48_PAGE_LOCK, INT_ID_PAGE);
>  }
> =20
> +static struct irq_domain *ws16c48_create_irq_domain(struct gpio_regmap *=
gpio)
> +{
> +	struct ws16c48_gpio *const ws16c48gpio =3D gpio_regmap_get_drvdata(gpio=
);
> +	struct irq_domain *domain;
> +
> +	domain =3D gpio_regmap_add_irq_chip(gpio, ws16c48gpio->irq, 0, ws16c48g=
pio->chip);
> +	if (IS_ERR(domain))
> +		return dev_err_cast_probe(regmap_get_device(ws16c48gpio->map), domain,
> +					  "IRQ registration failed\n");
> +
> +	return domain;
> +}

[Severity: High]
Does switching to gpio_regmap_add_irq_chip() break IRQ setup whenever an
input pin is externally low?

gpio_regmap_add_irq_chip() installs gpio_regmap_irq_reqres(), which runs
gpiochip_reqres_irq() -> gpiochip_lock_as_irq() on every IRQ request.
Because this chip does not sleep and provides gpio_regmap_get_direction(),
gpiochip_lock_as_irq() re-reads the line direction via gpiod_get_direction(=
).

WS16C48 points reg_dir_out_base at WS16C48_DAT_BASE, which is volatile,
so gpio_regmap_get_direction() reads the live port register.  Those reads
return the inverted external pin level (1 when low), so an externally low
input reads as output and gpiochip_lock_as_irq() fails with -EIO.

Using gpio_regmap_add_irq_chip_nolock() would avoid this regression and
keep the previous behavior.

[Severity: Medium]
Can wiring up gpio_regmap_irq_reqres() also cause a use-after-free of
gc->gpiodev during driver unbind?

After commit "gpio: regmap: remove gpiochip before tearing down irqchip",
gpio_regmap_unregister() calls gpiochip_remove() before
regmap_del_irq_chip().  When no gpio_desc or chardev fd pins gdev,
gpio_device_put() frees gdev while mapped virqs are still alive:

CPU0                                CPU1
gpio_regmap_unregister()
  gpiochip_remove()
    gpio_device_put(gdev)
      gpiodev_release()
        kfree(gdev)
                                    request_irq()
                                      ...
                                        gpio_regmap_irq_reqres()
                                          gpiochip_reqres_irq()
                                            gc->gpiodev->owner
                                              <-- use-after-free
  regmap_del_irq_chip()

A consumer that previously called gpiod_to_irq() and gpiod_put() leaves
the virq mapped without holding a reference on gdev, so a concurrent
request_irq() in that window dereferences the freed gc->gpiodev.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209155314.2686=
390-1-mwalle@kernel.org?part=3D11
