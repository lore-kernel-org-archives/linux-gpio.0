Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241968;
	b=Tmnna5aH/cUw9CfbLmCesWltlOxbfSZ2RSmTTDPmCL9Lyc2DlQs0c/2G8FM5T91W3ICh
	 +mo+ibap1oYsFEKysK2w+N7rE2AZKDCSHG/gHXebl0tqC6xDjX4o1BNBv55HxYBT65c/9
	 qLDz/krT+AZ0mEA4n6Z6kjNe1Kg2sEdTGcri+FFovGJeAJEx/2WEWEZeCAtByWiF0ouPB
	 KrfE2mW8EZV5ezCKE23WtKoe40MxGDxhN65G5nV9Vzl2+oCFYPP23lXRhpaTRDKplTluU
	 YXiaxiuS7vJMyqP9feWVsCuKFDbZ+uXBPIi2qlxzv39TW5jZWtgpUbZyWauQj7q06OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241968;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nbp2dxO9dpr0stxICxMQ+d0mkqY/wWuXOXPfBU6oWxQ=;
	b=EnRAMggRblqoa+FUhqOPNtPAHvJFtt/2RJ/b16/dsfSOWlHJL4APqmcQFD3b9mLuDkAe
	 K4Y/FU2eqQyoEX0OMQIDRSREEf885kGPv7/Cgk4cBkdpdBrl0dXKITs7tGuoreyGjILE7
	 iUR+jfAxpIgQ3T5crTK/XD562X6XMr8dJp7M+R1XNgc79PInYafJ/QeRsNZO65VAOx3tO
	 cuv31ETmy1dQbxtNOSy0W2sZgJkT8JydS9h/WUw8UmtO/Y7se7n1WDP5OvCJuAH63NHuO
	 0scfpctQA1wV4rMHp9hhSqv+492lzAPXs7Ql/osPfB4AnCnkbaAoM8RN/9Ggmw4QWLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3cRTeB+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456F7606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3cRTeB+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A83521F01563;
	Mon, 14 Dec 2026 09:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241967;
	bh=nbp2dxO9dpr0stxICxMQ+d0mkqY/wWuXOXPfBU6oWxQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o3cRTeB+hT9YzGGpgAJKlpDS69POh+1m/oPGuITkk2nEBFySqaeab0BU/gQ0TZSRx
	 phoBegvCz5JyksRvYMK7X8JDxhbFleRocFNssCop6yWGVebrfaq1QKmqV/2gAtBg7v
	 d2E30OboO/BpNaLyEcozeyVahwMLfjHQat5eOzvWWysg0unnoguk1ffutyANdsB07D
	 ZlyYoVIWCCip08MSy5dWRAOmyUu3cDEAfwVIMDgU+gkUzKriG23PV6dOXKoHvQ26Xs
	 QpjjNTVfXUM/0g0/IvDtRIJVbToDieHgku6MKTsWtnW09iYsDUyld/DeVpvx/XvFKp
	 LwQgVuZ1yBOSg==
Message-ID: <sashiko-outbox-268228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 08/14] gpio: sl28cpld: create the regmap-irq chip
 from the gpio-regmap callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Walle" <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261214093925.367529-9-mwalle@kernel.org>
References: <20261214093925.367529-1-mwalle@kernel.org>
 <20261214093925.367529-9-mwalle@kernel.org>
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
Date: Mon, 14 Dec 2026 09:52:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: UAF of gpio_device via regmap-irq reqres/relres on
  teardown
--

commit 2b4dfe54cdb2aec31977dec6b63a2855518b08ab
Author: Michael Walle <mwalle@kernel.org>

gpio: sl28cpld: create the regmap-irq chip from the gpio-regmap callback

This commit converts sl28cpld_gpio_irq_init() to create the regmap-irq
domain from the gpio_regmap_config.create_irq_domain callback using
gpio_regmap_add_irq_chip(), instead of calling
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
Can switching to gpio_regmap_add_irq_chip() cause a use-after-free of
struct gpio_device during driver unbind?

gpio_regmap_add_irq_chip() installs gpio_regmap_irq_reqres() and
gpio_regmap_irq_relres(), which forward to gpiochip_reqres_irq() and
gpiochip_relres_irq() and dereference gc->gpiodev and gdev->descs without
holding a gpio_device reference.

In gpio_regmap_unregister(), gpiochip_remove() runs before
regmap_del_irq_chip().  Because gpiochip_irqchip_add_domain() marks the
regmap-irq domain as externally allocated, gpiochip_remove() leaves the
domain active while gpio_device_put() frees gdev and gdev->descs:

CPU0                            CPU1
gpio_regmap_unregister()
  gpiochip_remove()
    gpio_device_put(gdev)
      kfree(gdev->descs)
      kfree(gdev)
                                request_irq()
                                  regmap_irq_reqres()
                                    gpiochip_reqres_irq()
                                      gc->gpiodev->owner  <-- use-after-free
  regmap_del_irq_chip()

A concurrent consumer calling request_irq() or free_irq() in this window
reads freed gc->gpiodev->owner and modifies freed gdev->descs[offset].flags,
causing kernel memory corruption or an oops.  The same ordering also occurs
on the err_remove_gpiochip path in gpio_regmap_register().

Holding a gpio_device reference across the lifetime of the regmap-irq
domain would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093925.3675=
29-1-mwalle@kernel.org?part=3D8
