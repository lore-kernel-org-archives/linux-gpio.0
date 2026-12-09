Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833103;
	b=fb83eSLNboB2CAWhFqJwvGYhhroLbxQAbVipzo7dj9yY0KLIwQ/AzRtf5MJR5LqRWkkz
	 l3nyOAfnpYkP2VQVWriSQbyoi/p6yf8IvC+iScPe6ThhOnFMF/vZe4dPBAJqgHGgKATJz
	 Ydgjw0tj/fXYVJHkYKXlsxX2yrBf3DTPcWyzjmAOQVAKFVs7vCHAbSQgV3rzj8VTC94fx
	 rSg8VtwpPfoH33EhQ0b4IffQYPi1epsx4ojuBK2h4ZLAFwLxa+nL8nmcmB79zpncNOe6y
	 nr5nA4h0mjVhSdZjG4RZkRH39sLAz9MCjLu8p4NSVPCQDoqZb6Oklq4wHFH1imuwvcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833103;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JI8bqqJxZw8ee7rRhEAnX3P9sUuYUI4425PnLIr+c90=;
	b=r8H7OrvRPdC6hcyZ/N+nd4h6gK4ru/xZL1YKfD2/5NrUN+hVCisKZlHPOkW8YxeOOPV8
	 0ebHdKxLq4+UV5ulr9EGVu0vKHBNcyBn6iMWSzMb7X1fahY4AM366IdlezoiqBMxzMixs
	 Cn/gCkfIU5i98bPePf/Y7XOnQVxxkoUoNTP37ks81BLHeujcppJGQhXQ9U9okAhbzvSKK
	 nk+W23WwQFRAM7FvU1g+B9DyizXX5edXhsKSBL3Y7KxJbeN6apeiG+sPEw35+LN+ph1C+
	 7fqUBD4SMA1vRHWzvgcvrHTe7rUINVVKTUkfVa3grywUpIdK2qOhvNxS/4EaVTDdVMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCaJk95d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E66606A336
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 16:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCaJk95d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD8A01F00A10;
	Wed,  9 Dec 2026 16:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833103;
	bh=JI8bqqJxZw8ee7rRhEAnX3P9sUuYUI4425PnLIr+c90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KCaJk95ddTzSLNyh4uJPUwP3LTFHly6n2xl0D/pj2Vr6dyUfiCaHeq4qOl4KIRnzX
	 3nMsMBiblqlbpwjUNSiOWX6spvXo9TIc+UHTP/eXxq8PripPHUgbl0lCCFjYdOgLa3
	 0iEJUtCLGCNGtlyXU08MAudVoYU302oQ3pMR5eGWScGhxw5zsFbkk17IEvhgAFbpJd
	 foOelbKsHMPYNo+7afIocwHH3B+Q74U0WhMqTpvfrarIo31+uT2Fm5tZRZxe+L2htd
	 eFNXKWGA44y42Bt+RvsiK91XpNJJkfFUV508RbGACHvv2g8D2Y5lA13iGwEV0no6NN
	 csXa7eiExkM+A==
Message-ID: <sashiko-outbox-259158@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/14] gpio: regmap: remove gpiochip before tearing
 down irqchip
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Walle" <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261209155314.2686390-3-mwalle@kernel.org>
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-3-mwalle@kernel.org>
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
Date: Wed, 09 Dec 2026 16:18:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: regmap: use-after-free of gpiodev in
  gpio_regmap_unregister()
--

commit 5fb9f54076e290887d472efd0b983f70a768a62c
Author: Long Zhao <longzhao@ambarella.com>

gpio: regmap: remove gpiochip before tearing down irqchip

This commit reorders gpio_regmap_unregister() so that gpiochip_remove() runs
before regmap_del_irq_chip(), keeping the IRQ domain available while
gpiochip_remove() frees GPIO interrupts.

> diff --git a/drivers/gpio/gpio-regmap.c b/drivers/gpio/gpio-regmap.c
> index 65e87177baf05..c04b79da5cdb4 100644
> --- a/drivers/gpio/gpio-regmap.c
> +++ b/drivers/gpio/gpio-regmap.c
> @@ -593,12 +593,19 @@ EXPORT_SYMBOL_GPL(gpio_regmap_register);
>   */
>  void gpio_regmap_unregister(struct gpio_regmap *gpio)
>  {
> +	/*
> +	 * gpiochip_remove() runs acpi_gpiochip_free_interrupts() and
> +	 * gpiod_free_irqs(). Both still need the irq domain.
> +	 * regmap_del_irq_chip() removes that domain, so remove the
> +	 * gpiochip first.
> +	 */
> +	gpiochip_remove(&gpio->gpio_chip);
> +
>  #ifdef CONFIG_REGMAP_IRQ
>  	if (gpio->irq_chip_data)
>  		regmap_del_irq_chip(gpio->regmap_irq_line, gpio->irq_chip_data);
>  #endif
> =20
> -	gpiochip_remove(&gpio->gpio_chip);

[Severity: Medium]
Can this cause a use-after-free of gc->gpiodev when a consumer requests a
regmap IRQ during unbind?

When config->regmap_irq_chip is set, gpio_regmap_register() hooks irq_reqres
and irq_relres into gpiochip_reqres_irq() and gpiochip_relres_irq().  Becau=
se
gpiochip_irqchip_add_domain() marks the domain as external, gpiochip_remove=
()
frees gdev and gdev->descs while leaving the domain and virq mappings live.

CPU0                                 CPU1
gpio_regmap_unregister()
  gpiochip_remove()
    gpiochip_free_remaining_irqs()
    gpio_device_put(gdev)
      gpiodev_release() // frees gdev
  regmap_del_irq_chip()
    free_irq() // sleeps
                                     request_irq(virq, ...)
                                       regmap_irq_reqres()
                                         gpio_regmap_irq_reqres()
                                           gpiochip_reqres_irq()
                                             gc->gpiodev->owner
                                               <-- use-after-free
    irq_domain_remove()

gpiochip_reqres_irq() dereferences freed gc->gpiodev->owner and
gdev->descs without checking whether gdev is still live, and free_irq()
sleeping on the parent IRQ thread widens this window.

Even if gdev is still pinned after gpiochip_free_remaining_irqs(),
gpiochip_reqres_irq() does not check gdev->chip.  A new irqaction can then =
be
installed after teardown, causing a later use-after-free in
gpiochip_relres_irq() or leaking the irqaction and module reference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209155314.2686=
390-1-mwalle@kernel.org?part=3D2
