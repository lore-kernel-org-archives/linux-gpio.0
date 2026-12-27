Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412997;
	b=DZOaxTf0N1XKgIm/DRIIAFjfrRN6WExIm2JGiD9U2Co4psRmXq+lzVeLS3itCMKJ8Y0L
	 G/lGRewiiDND38NcGzTzTWh1XcZ0sVQaMPr64PhNHA1NtyNQ8LbQlY6U+2RH0Ccdtlv46
	 aEqswVoTNRwMcoyl3jT+kP+G3qGWSv9SwRrXSXwjscOFSJLVCFW40aKI1Yr9jFyvS6TGI
	 u+WAKJE/wcQDC6c0l/E9j2KI/CggJRGr+ujwdTYtqIiBr6XNjpFRr7p0QQz8B/2/1VLEk
	 hn5c6euzPS4O0OEPiW5uAWFL44307z0s4xvMqNKtZWQbAsX2c7BnYDlUQUBcGG0LDGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412997;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cWDRn4QVdcnTj/8Gl5FZ/7huolYSdKfh1PbwuMw3+Xw=;
	b=DvEr3w8iOmsnKKQ4aUdMh2PMZYjX5CZcEKH5UQSLlMVWmIPforu/OJ+UVLO/oxLOK+6s
	 MEq+scr2amuuEEMlsQBVzCqEkCAYRG4cLinc5l2ceamfDcnMtwodplcvcIjKX3uUrS8d6
	 sz5p7y32hG0O0e8GwGzpp7cxhMMq+DpOjyRYaLIvdMe40L7DBWLKs8GRvHXEAlkwiCZJN
	 HytAJngeu3hsU8GkRwMllC+luKdKstBXzYAqYm49OlLP01eFDmb3dDUelHc2ah4by9Y6h
	 IpUvIudaVro4RIMfL5F8tDfiEECn/SkQSD5lPSOwG25fDZm1ym4t/o+th0lFnKAWE8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z/t1MHYM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333F6606A31F
	for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 23:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/t1MHYM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F12701F000D9;
	Sun, 27 Dec 2026 23:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798412997;
	bh=cWDRn4QVdcnTj/8Gl5FZ/7huolYSdKfh1PbwuMw3+Xw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z/t1MHYMYj4hDYmBTrcoSvJDEI0mUEjl4+eyFhtj6wVPVMpWExg9NjFEA+oeOKKd3
	 YYwyxk88OxIhdMexgW20b56+9XL/xxw+itMIESK+5p1MHir5t3lsaCdv87gH0obXtB
	 Vjt6bIrT7vBc2y1fPLUAgcw/yFGJUPcpXr+YCp+eaEoS/heDmDRDHenrOuKnvb/mHb
	 J3Ts+jzuJm/QHpif+hGePNNhhdWDmhQrEYCrEVKBFGQ2qeMzwe4kIvm9PQe2mPSqSW
	 kRPanUHnnIMr0RVE1uRYSzE4J8VswIaxQj0ugZS11A/5M1MQvu7u+PiAOiWCcRu66X
	 Ph4qOikR88Vlg==
Message-ID: <sashiko-outbox-289857@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/4] gpio: mvebu: mark the GPIO lines used as
 interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261227225329.55358-4-rosenp@gmail.com>
References: <20261227225329.55358-1-rosenp@gmail.com>
 <20261227225329.55358-4-rosenp@gmail.com>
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
Date: Sun, 27 Dec 2026 23:09:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: mvebu: UAF and NULL deref racing irq_reqres/relres with
  teardown
- [Medium] gpio: mvebu: TOCTOU race lets request_irq() bypass unbind
  teardown
--

commit a8d5cd7469739ca4a11cdc34ff9414cd0d19838a
Author: Rosen Penev <rosenp@gmail.com>

gpio: mvebu: mark the GPIO lines used as interrupts

This commit adds irq_request_resources() and irq_release_resources()
callbacks to the mvebu GPIO generic irq_chips so requested interrupts mark
their lines as used for IRQs, and holds a gpio_device reference until the
IRQ domain is removed.

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index f84889d24f5fd..d5a8b15bf0a5e 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c

[ ... ]

> @@ -412,6 +414,34 @@ static int mvebu_gpio_to_irq(struct gpio_chip *chip,=
 unsigned int pin)
>  /*
>   * Functions implementing the irq_chip methods
>   */
> +static int mvebu_gpio_irq_reqres(struct irq_data *d)
> +{
> +	struct irq_chip_generic *gc =3D irq_data_get_irq_chip_data(d);
> +	struct mvebu_gpio_chip *mvchip =3D gc->private;
> +	int ret;
> +
> +	ret =3D gpiochip_reqres_irq(&mvchip->chip, irqd_to_hwirq(d));
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can a concurrent request_irq() slip past gpiochip_free_remaining_irqs()
during unbind and leave an active irqaction on the removed IRQ domain?

Because mvchip->chip.can_sleep is false and get_direction is set,
gpiochip_reqres_irq() -> gpiochip_lock_as_irq() calls
gpiod_get_direction(), which acquires and releases gdev->srcu before
GPIOD_FLAG_USED_AS_IRQ is set:

CPU0                              CPU1
request_irq()
  mvebu_gpio_irq_reqres()
    gpiochip_lock_as_irq()
      gpiod_get_direction()
        /* drops gdev->srcu */
                                  gpiochip_remove()
                                    rcu_assign_pointer(gdev->chip, NULL)
                                    synchronize_srcu(&gdev->srcu)
                                    gpiochip_free_remaining_irqs()
                                      /* skips line: flag not set */
      set_bit(GPIOD_FLAG_USED_AS_IRQ, ...)
    return 0
  /* installs desc->action */
                                  mvebu_gpio_remove_irq_domain()
                                    irq_domain_remove(domain)
                                      <-- irqaction left on freed domain

request_irq() then succeeds after gpiochip_remove(), running
mvebu_gpio_irq_set_type() after the chip is gone and leaving an active
irqaction on a freed IRQ domain, which causes a use-after-free when the
consumer later calls free_irq().

[ ... ]

> @@ -1349,6 +1379,8 @@ static void mvebu_gpio_remove_irq_domain(void *data)
> =20
>  	irq_domain_remove_generic_chips(domain);
>  	irq_domain_remove(domain);
> +
> +	gpio_device_put(mvchip->gdev);
>  }

[Severity: Medium]
Can mvebu_gpio_remove_irq_domain() free the generic irq_chip, gdev, and
mvchip while mvebu_gpio_irq_reqres() or mvebu_gpio_irq_relres() is still
running?

__setup_irq() calls irq_request_resources() and __free_irq() calls
irq_release_resources() in sleeping context under desc->request_mutex,
without holding desc->lock or an RCU read lock.  The synchronize_rcu()
calls in mvebu_gpio_remove_irq_domain() do not wait for them, and
irq_domain_remove_generic_chips() only takes desc->lock while clearing
d->chip_data and freeing the generic chip:

CPU0                              CPU1
__setup_irq()
  /* holds desc->request_mutex */
  mvebu_gpio_irq_reqres(d)
    gc =3D irq_data_get_irq_chip_data(d)
    mvchip =3D gc->private
                                  mvebu_gpio_remove_irq_domain()
                                    irq_domain_remove_generic_chips()
                                      /* clears d->chip_data, frees gc */
                                    irq_domain_remove(domain)
                                    gpio_device_put(mvchip->gdev)
                                  devm kfree(mvchip)
    gpiochip_reqres_irq(&mvchip->chip, ...)
      <-- use-after-free on mvchip and gdev

If CPU1 clears d->chip_data before CPU0 reads it, gc->private hits a NULL
pointer dereference.  A similar race affects mvebu_gpio_irq_relres(): once
gpiochip_unlock_as_irq() clears GPIOD_FLAG_USED_AS_IRQ,
gpiochip_free_remaining_irqs() skips the line and teardown can free mvchip
and gdev before gpiochip_relres_irq() reads gc->gpiodev->owner.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227225329.5535=
8-1-rosenp@gmail.com?part=3D3
