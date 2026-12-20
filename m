Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797807164;
	b=usrrL9p6NXBpggmzw/3tY+JNx4sigHYtqmCSTK4n8PE0RnSlH/1d8YQmRm2TVFCXHYXQ
	 MaVR5zphrtt72eALxsgzsBUGI1HCTOhx8H2AxuENBuf2Aozg7FpinBoTFMPaMuKK+GYES
	 0LTU2JbI7uVZkShWHZaSbhOzmgsd01/WR//SYQu9SJSXqKoc9gZaAb9fEJ34/gVFzwpPA
	 eRqHs9tmCPnAHnqAnNM9IV4Mya5aqmh3MxANfEy8uKxkR0H1ut0VF/VpXk6zsmyUgI3Yn
	 7O16n2t6EcNGfuGh2WrZB+QQknWQNRGKbryuG7ENFqtURdHUGDYE/lOfIivI5n+7giw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797807164;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Lhf1hHPkbX2+dnoL8hWejmVi2APRycQkrronWHW2ufk=;
	b=k668/cntlDh5sFnlMFuct6+8MgxRFMcjJ+NVzUU4BluqvOPFE/auyzSpJ0QM4GPToYVO
	 hLno1Ye6UGP0dBN8MUEXLe7zSba5YXywYl+VrVtOxKVHaZli+e2fBsrHn6v8o/6l8nTCH
	 j+84Rb9LScG0W6S/sg8M3As71fMNDXzEYVoCrlpdnR+ghCpwveBlBe8RzeBQHkcJE/Rw6
	 EtkGQhmTo+S4mDKVcE9m15PoJhEChR33z8JxTIELBwOF7yjNObfsf6T4vGe2EYnmwC2MJ
	 UPoefh3gaj/vBNoMP4q66F2CSh+921iRsqwznWy9qgmB66iF7ZCEhIBV84hjTyXeXXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfoQUIEw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A264B606A31A
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfoQUIEw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34C5D1F000D9;
	Sun, 20 Dec 2026 22:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797807164;
	bh=Lhf1hHPkbX2+dnoL8hWejmVi2APRycQkrronWHW2ufk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HfoQUIEwxo1kwzQol3VlO0eSAKqr2NPhlG+w7eYE8zzXYKiYi6F/BA1RaJMJhDgz5
	 dwngncrAcpY231Pc07m2fady60MVj1MN1/LoDkJIu7RVRA7nAhMwfzfHJrN5OlrcGg
	 UX9+92mayLz4kwDzQjkfp84FbEfhW89K/moUlAOMjTypgmXTr2iHpEWw2fEobOCUUP
	 khNFKQAoihjtW8CitbzRtq7/HvqVFy093BYFEGEenCyC13KKnSoYpBIkZOImoCDgeZ
	 COSUFjCgNbiCWFP3rdOSYgPCdyWIyPZQ8Ra+Nw7/L7w25B/rPKPX7vM8VeUkLBnDaQ
	 tP9n/HiPC9x6g==
Message-ID: <sashiko-outbox-280704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] gpio: mvebu: set up the irq domain before
 registering the gpiochip
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261220223921.262587-4-rosenp@gmail.com>
References: <20261220223921.262587-1-rosenp@gmail.com>
 <20261220223921.262587-4-rosenp@gmail.com>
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
Date: Sun, 20 Dec 2026 22:52:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: mvebu: early IRQ domain publication before deferrable
  probe steps
--

commit 485e4fdeb78284e73629acd51879fbf01451ec93
Author: Rosen Penev <rosenp@gmail.com>

gpio: mvebu: set up the irq domain before registering the gpiochip

This commit moves the IRQ domain, generic chip, and chained bank handler
setup into mvebu_gpio_probe_irq() and calls it before
devm_gpiochip_add_data() and mvebu_pwm_probe().

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index ded428d46a5ee..a784046b34879 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c

[ ... ]

> @@ -1363,6 +1435,17 @@ static int mvebu_gpio_probe(struct platform_device=
 *pdev)
>  		BUG();
>  	}
> =20
> +	/*
> +	 * Set up the irq domain before the gpiochip is registered, so that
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
Can publishing mvchip->domain before devm_gpiochip_add_data() and
mvebu_pwm_probe() cause a use-after-free if either step defers or fails?

mvebu_gpio_probe_irq() exposes mvchip->domain globally before two
deferrable steps: devm_gpiochip_add_data() can return -EPROBE_DEFER in
of_gpiochip_add_pin_range() if pinctrl is not ready, and
mvebu_pwm_probe() returns any deferred error from mvchip->clk.

CPU0                                CPU1
mvebu_gpio_probe()
  mvebu_gpio_probe_irq()
    irq_domain_create_linear()
                                    of_irq_get()
                                      irq_create_of_mapping()
                                    request_irq(virq, ...)
  devm_gpiochip_add_data()
    ... -> of_gpiochip_add_pin_range()
      return -EPROBE_DEFER
  devres unwind:
    mvebu_gpio_remove_irq_domain()
      irq_dispose_mapping(virq)
      irq_domain_remove_generic_chips()
      irq_domain_remove()
    kfree(mvchip)
                                    free_irq(virq, ...)  <-- use-after-free

When probe unwinds, mvebu_gpio_remove_irq_domain() unconditionally
calls irq_dispose_mapping(), freeing the irq_desc even while an
irqaction is active, then removes the generic chips and domain.  Any
later irq_chip callback or free_irq() then hits freed memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220223921.2625=
87-1-rosenp@gmail.com?part=3D3
