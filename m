Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895701;
	b=vNTMqPj+IHEMBlV5IYZs/WpL1RFvfGeEDpJTkZ0819oPN6pWHcRrEwAz9UeBN17Uzbuy
	 o6gfp8qwEEdg+NCZmdWKxJNlzZlnXfRWomHcy6AOsUyMSutnf13hlqW8gt80t6i9domAk
	 ozeQpTVAz5cG2vcTLOq9H+Xe3ZxC6mYJhdj+xRab4n3n0h/564g9OfoFpxosMRWIYTYzS
	 mg33EMve+zlQsPDqO1msZtkkZ3/KDnz5eoWmXKuPpCPPrg3ua88ZNLcbGe9iro9Y79R13
	 rpKaLE3huo1wlawLHTvGRn/Lj9Zvokrkt0FBu2XXLV0OnlK39FBk0zCdmv9OPPqwgfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TH4z7d27K3l2FvIfHiU5D1zMz5k8Um7zQebVdwDLwqc=;
	b=xi4ly+xi/NiKvJtIgjZCOtWPj5Abv9MAaOk9ayC+5HoRjWgZB+yzoqM8O0kaRaBIW5Co
	 Y46CQqB5MwA/BdY/AWcYGVkS1ZwVf6QR5Un8REo9R+lrxESv0/YrCG2i4g3UIhfnMXdqm
	 Kao+nQLm946rdLMwjpYEMoFK8+8sWfRWxvAC+mBB01qrWsiSftT+jaQ/96g7cIOCB4HVm
	 +fScil0unyh6UvH2JiWs2euAgIlWjRhiV1sw7E5cGDMDLHUf0vUeJeHN63FQbdXZG95NE
	 L8Iz1svmRlCqVjvZyg9WK7hOIk7Js2seXtLszsyIWTqJN7wWTvaL1rfekOIaleneyKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZ8Bi+7m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00BE606A333
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 23:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZ8Bi+7m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 188271F000D9;
	Mon, 21 Dec 2026 23:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895701;
	bh=TH4z7d27K3l2FvIfHiU5D1zMz5k8Um7zQebVdwDLwqc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EZ8Bi+7mcYZ9EoapF/90C9cd/3MhNAF0Uoj6Raq1AZNWa+fdI4X49qxhk0609dkqM
	 59cPbAGfOxDSNFxMJYL58HtKajMSUxgdXaVYGu99JoNz70h9DzvaJ6PjlTgN3id/5y
	 8Gj1ZujaXBaHBGeQLfOR4ATurrny7rf4MPSJdgr4Hn53UG644j7YZwBa25QrLK924p
	 x8QazLLamidcQdQSmh+qiiG68VEhIUVuZcN2XwlRU2hsAN/JuWEenx+2aZCDQdmSf6
	 flwbutZcgSZHiVFx26Ogag4GOrLDz/2OVFqSI8Seln/iHpWSOUkFsKFq1j5ss/jG5s
	 O4gfObALgAiIA==
Message-ID: <sashiko-outbox-283482@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] gpio: mvebu: set up the IRQ domain before
 registering the gpiochip
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261221231734.26516-3-rosenp@gmail.com>
References: <20261221231734.26516-1-rosenp@gmail.com>
 <20261221231734.26516-3-rosenp@gmail.com>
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
Date: Mon, 21 Dec 2026 23:28:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: mvebu: early IRQ domain publication before deferrable
  probe steps
--

commit 8845070dddcbff49feaa2f6f7cf23208e7738545
Author: Rosen Penev <rosenp@gmail.com>

gpio: mvebu: set up the IRQ domain before registering the gpiochip

This commit moves IRQ domain setup into mvebu_gpio_probe_irq() and calls it
before devm_gpiochip_add_data(), and hoists the -EPROBE_DEFER check for
devm_clk_get() ahead of IRQ setup.

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index a5d65035b5671..7333247e1d1c6 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c

[ ... ]

> @@ -1381,6 +1463,17 @@ static int mvebu_gpio_probe(struct platform_device=
 *pdev)
> =20
>  	mvebu_gpio_mask_irqs(mvchip);
> =20
> +	/*
> +	 * Set up the IRQ domain before the gpiochip is registered, so that
> +	 * ->to_irq() never sees it missing, and the gpiochip is removed
> +	 * before the domain on unbind.
> +	 */
> +	if (have_irqs) {
> +		err =3D mvebu_gpio_probe_irq(pdev, mvchip, ngpios);
> +		if (err)
> +			return err;
> +	}
> +
>  	err =3D devm_gpiochip_add_data(&pdev->dev, &mvchip->chip, mvchip);
>  	if (err)
>  		return dev_err_probe(&pdev->dev, err,

[Severity: Medium]
Can devm_gpiochip_add_data() still defer probe after mvebu_gpio_probe_irq()
has already published mvchip->domain?

The commit message assumes the clock is the only deferral after domain setu=
p,
but devm_gpiochip_add_data() calls of_gpiochip_add() ->
of_gpiochip_add_pin_range(), which returns -EPROBE_DEFER when the pinctrl
provider in DT gpio-ranges (such as on armada-38x) has not probed yet.

CPU0                                   CPU1
mvebu_gpio_probe()
  mvebu_gpio_probe_irq()
    irq_domain_create_linear()
      /* publishes mvchip->domain */
                                       of_irq_get()
                                         irq_create_fwspec_mapping()
                                           fwspec_to_domain() -> domain
  devm_gpiochip_add_data()
    of_gpiochip_add_pin_range()
      of_pinctrl_get() =3D=3D NULL
      return -EPROBE_DEFER
  /* devres unwind */
  mvebu_gpio_remove_irq_domain()
    irq_domain_remove_generic_chips()
                                           irq_map_generic_chip()
                                             d->gc  <-- use-after-free
    irq_domain_remove()

Because irq_domain_create_linear() publishes mvchip->domain immediately, a
concurrently probing consumer can resolve it while devm_gpiochip_add_data()
is deferring.  Devres rollback then runs mvebu_gpio_remove_irq_domain(),
freeing the generic chips while the domain is still listed and removing the
domain before freeing mvchip, causing a use-after-free in the consumer.

A non-deferral failure in mvebu_pwm_probe() hits the same teardown path aft=
er
devm_gpiochip_add_data() has succeeded, and gpiochip_remove() does not
release those consumer IRQs because this driver does not use GPIOLIB_IRQCHI=
P.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221231734.2651=
6-1-rosenp@gmail.com?part=3D2
