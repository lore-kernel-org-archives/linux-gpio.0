Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798242143;
	b=QXGfFEXcBWIVKiHp/PO+VWYSnYJ64if023m8hvdpbah/YzBJHGTX5FYaSAj61po+oJP2
	 QbMbFtwoUUVbrGZ23tJnE80sV9wLg1c7DuRcgTUhWCgGRqDbO2Xs37Jmkbghn5Tt6pLMp
	 bXwbc/Crf1UIXB/oFZ8WU2SdDDJiHTxhmLXKVse3DDQg9qrBwHZko2ZQPN7zO4LC50Q0y
	 B0YKPfSWbduGCxajzBmxm/XQUVTBYZldAfFx0678T7xnQXO5sT0vxcYAQ0MSFw12ylKBY
	 RsTWat7ZbKonuz/2LL3/qbsWZr90xb6e0MN6jGU6kPcIyuX6o53W7/DaDOMiZuZSstA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798242143;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PbbDiy1nasEdZ5Z4lzTXYyA2WV05U402aJN957Pn2Q8=;
	b=QrMS814pf30vPCcVkcM3pQ82fXaCLSvGaVyxbFTe3gLRAfkfCoxGMHO8sWRH0Lb9+oPU
	 kPz7wuvXcyZAFMN2cLpxW5AoVQsuOjrJ+obGDm0fi0Waj5/WE7fzS1roFeKPSMMKGlVR5
	 d+f4xANObP5ErdTmizaiBPaX1Jzrbu7DBpf28cvr09K9O6KDdta6RjIY5SVdE6jGyCz/D
	 rh2igKHb2TYazAi9LT3OmNqcw3BaicuhPIY+dAUxyYJEWm+ZayW3yzD9e00frW4HcI041
	 ockhslEBlNf60hEVJfpVhPdc5I4bqqBUSxbO7APNBEQhqR2fFRYkcbQ59dd8uocSjGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWutO2hA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78AA606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 23:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWutO2hA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF4FC1F000E7;
	Fri, 25 Dec 2026 23:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798242142;
	bh=PbbDiy1nasEdZ5Z4lzTXYyA2WV05U402aJN957Pn2Q8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nWutO2hAvUekSwYSoXPD8bbNQ/j28rkuwysUE8Ih7GfF4MEQuDHA0In4nQQYiACIv
	 8xGbJkU/vTfUtS2+g3mvNfo0JGP+UbVDMaKZjy2XZUFlidGByu2guNs30wjt0932tU
	 PpDPxw47hd3Utyf1cy2s/V/qRo+WRF6N5m27Bxth/RwHApRRvpiInOEs/6arTyYpPk
	 8HsQGlxYdKgtsYdntUC0Fyn0s6MLns/Oe7eYO9eQ9c53SoBk6yDZegGvNzTGkLf/ch
	 Mi1akWXp8jwC02SwZPAdR1whTF6+48cwDtR8A1fH5Rl/rCVHeBonK6AkoHFHTW/kcF
	 vP910Ch/gc9pg==
Message-ID: <sashiko-outbox-288529@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] gpio: mvebu: mark the GPIO lines used as
 interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225232938.746244-4-rosenp@gmail.com>
References: <20261225232938.746244-1-rosenp@gmail.com>
 <20261225232938.746244-4-rosenp@gmail.com>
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
Date: Fri, 25 Dec 2026 23:42:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] gpio: mvebu: unpaired gpiochip_disable_irq() bypasses
  active-IRQ output guard
- [Medium] gpio: mvebu: race between mvebu_gpio_irq_reqres() and domain
  teardown
- [Medium] gpio: mvebu: TOCTOU race lets request_irq() bypass unbind IRQ
  teardown
- [Low] gpio: mvebu: direct access to opaque internal chip.gpiodev field
--

commit cbddf81fdb92cc0892590d8a2434756fc26f4c21
Author: Rosen Penev <rosenp@gmail.com>

gpio: mvebu: mark the GPIO lines used as interrupts

This commit adds irq_request_resources() and irq_release_resources()
callbacks to gpio-mvebu's generic irq_chips so requested interrupts mark
their GPIO lines as used for IRQ, and holds an extra gpio_device reference
until the IRQ domain is removed.

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index ad6140e69eaa2..48d9f8d11ba0f 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c
> @@ -412,6 +412,34 @@ static int mvebu_gpio_to_irq(struct gpio_chip *chip,=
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
Can a concurrent request_irq() still slip past
gpiochip_free_remaining_irqs() during unbind?

In gpiochip_lock_as_irq(), gpiod_get_direction() takes and releases
gdev->srcu before GPIOD_FLAG_USED_AS_IRQ is set:

CPU0 (request_irq)                CPU1 (unbind)
mvebu_gpio_irq_reqres()
  gpiochip_lock_as_irq()
    gpiod_get_direction()
      srcu_read_lock(...)
      (sees gdev->chip !=3D NULL)
      srcu_read_unlock(...)
                                  gpiochip_remove()
                                    rcu_assign_pointer(gdev->chip, NULL)
                                    synchronize_srcu(&gdev->srcu)
                                    gpiochip_free_remaining_irqs()
                                      (flag not set yet; skips line)
                                  mvebu_gpio_remove_irq_domain()
                                    irq_domain_remove(domain)
                                    gpio_device_put(gdev)
    set_bit(USED_AS_IRQ, ...)     <-- use-after-free on gdev->descs

If CPU1 finishes teardown first, CPU0 writes to freed gdev->descs.  If CPU0
completes request_irq() before teardown, desc->action is left installed on
the removed domain and a later free_irq() dereferences freed
irq_data->domain->ops.

> +
> +	/*
> +	 * Only mark the line as used for an interrupt. disable_irq() is lazy
> +	 * and does not call ->irq_mask(), so a line marked as enabled would
> +	 * refuse to become an output even with its interrupt disabled.
> +	 */
> +	gpiochip_disable_irq(&mvchip->chip, irqd_to_hwirq(d));

[Severity: Medium]
Does clearing GPIOD_FLAG_IRQ_IS_ENABLED here without any matching
gpiochip_enable_irq() bypass gpiolib's output-direction guard for active
IRQs?

gpiod_direction_output_nonotify() only refuses to switch an IRQ line to
output when both GPIOD_FLAG_USED_AS_IRQ and GPIOD_FLAG_IRQ_IS_ENABLED are
set.  With GPIOD_FLAG_IRQ_IS_ENABLED always cleared, a consumer,
mvebu_pwm_request(), or /dev/gpiochipN user can switch an actively unmasked
IRQ pin to output and trigger spurious edge interrupts or a level interrupt
storm.

In kernel/irq/chip.c:__irq_disable(), lazy disabling is only used when
chip->irq_disable is NULL.  Implementing ->irq_enable() and ->irq_disable()
on both chip_types[] entries to pair gpiochip_enable_irq() and
gpiochip_disable_irq() with unmasking and masking the hardware would make
disable_irq() eager, letting consumers disable the IRQ before driving the
line while keeping active IRQs protected.

[ ... ]

> @@ -1333,6 +1361,8 @@ static void mvebu_gpio_remove_irq_domain(void *data)
> =20
>  	irq_domain_remove_generic_chips(domain);
>  	irq_domain_remove(domain);
> +
> +	gpio_device_put(mvchip->chip.gpiodev);
>  }

[Severity: Medium]
Can mvebu_gpio_remove_irq_domain() race with an in-flight
mvebu_gpio_irq_reqres() and cause a NULL pointer dereference or
use-after-free?

__setup_irq() calls irq_request_resources() holding only
desc->request_mutex, without desc->lock or an RCU read lock.
mvebu_gpio_remove_irq_domain() does not acquire desc->request_mutex and its
synchronize_rcu() does not wait for preemptible callers:

CPU0 (request_irq)                 CPU1 (unbind)
__setup_irq()
  mutex_lock(&desc->request_mutex)
  mvebu_gpio_irq_reqres(d)
    gc =3D irq_data_get_irq_chip_data(d)
    mvchip =3D gc->private
                                   mvebu_gpio_remove_irq_domain()
                                     irq_domain_remove_generic_chips()
                                       (chip_data =3D NULL; kfree dgc)
                                     irq_domain_remove(domain)
                                     gpio_device_put(gdev) (frees gdev)
                                   devm frees mvchip
    gpiochip_reqres_irq(&mvchip->chip, ...)
      <-- use-after-free on mvchip and gdev

If CPU1 clears d->chip_data before CPU0 reads it, CPU0 instead hits a NULL
pointer dereference on gc->private.

[ ... ]

> @@ -1478,10 +1510,18 @@ static int mvebu_gpio_probe(struct platform_devic=
e *pdev)
[ ... ]
> +	/*
> +	 * The interrupts can be requested until the domain is removed, which
> +	 * is after the gpiochip is, and that needs the gpio_device.
> +	 */
> +	gpio_device_get(mvchip->chip.gpiodev);

[Severity: Low]
Should this driver be reaching into mvchip->chip.gpiodev directly?

struct gpio_chip documents gpiodev as an opaque internal gpiolib state
holder, and no other GPIO driver refcounts it manually with
gpio_device_get() and gpio_device_put().  Accessing chip.gpiodev here and
in mvebu_gpio_remove_irq_domain() couples the driver to the internal detail
that gpiochip_remove() leaves gc->gpiodev populated after dropping
gpiolib's own reference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225232938.7462=
44-1-rosenp@gmail.com?part=3D3
