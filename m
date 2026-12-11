Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997077;
	b=Gx4wGNPriadg/dDSUH+mWqmwQ5HhenlkL6fGrGddV9AIfqD2R/NMsAANhbu5Pl6n7ro2
	 RVZRntaPWIPUYOL9DNXBWSqo2IMqAaZYEtNJCv/4rzCodXKr0jMCwaGypMAYBQybx8oJD
	 Jq4xB/Sgg4MdYJxb2x3/F2N+G4EAL3ojrbHzEMwsSYwGIWeyuDBkkBnszhsi9uxjg02QR
	 g7Y5UMiUlNZl1WNCPtI++wfrb6JFZP4OBA5H5mPJwom/6WJP9094RZX0zWr1ZUftdl8zZ
	 hmdcf5lWNdfhRh74ibcSYoM6zt4TfSlT/E7Ny+rvfToFf1w/IUBiKQkoJhNbtGo8knQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997077;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GUGAMz1a8VTldsogERMYSedmsmyBRuLm6ve2rg+J3Ss=;
	b=fLbt2RT7fsAxcZbFBGwVt0wrNNs3T5KPIxo/ulXxZ4/wGRM5nALgybj4NJpyOnmRfHv6
	 BpMQ5RGZITqPXbv3fWp+aMofVeJNJvUi1Ys3QQvulOcuaH/a/kCMZd+hwVd5XA52/C+Sm
	 GxVXUVmU46G4IJWt/jrT11N6adlxvyRnh+b75INPyfug5RlmncRTLDGy0vOxAFNMpRwPE
	 NTpjkc6sPQwJMMvF+3Fa3btCLXiL1QAAE3uGv3oKeywBjDL7kAOFTRYWTbE2aUMQj6Ucz
	 vvR8+rYwoXCw4h9X0x1/FQsKcYUjxUHIHspJ18wCAnC09Kcq8gTxR/QJnMoRahq64QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfA7FJzS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D8F606A33B
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfA7FJzS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33C031F0092B;
	Fri, 11 Dec 2026 13:51:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997077;
	bh=GUGAMz1a8VTldsogERMYSedmsmyBRuLm6ve2rg+J3Ss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bfA7FJzSYzL/RT3khZlX/qmh/FvRcegLbtNmVIBAQa3O6FeDXT3w4G4LdnXmERop1
	 MT4Oiuq9kH/mylmfg3MCMm5FmbDRNjlg1MueQqNofyKVnSjK5mOZN0A7l54wOdvYdI
	 MhuETEXkwOKk9Ky5Z0IIy+F0cQwmhXqNKD7hiqlB8uwM7ueMY2PRDxAfpvrXciQImf
	 0ahCyA51k/kYKrKM+feUwAtnDpBkB+UKhh9ao/Zzb8HxGFRSAM2AhYTcvK7Cc2o9dX
	 qMR5QBOtxA7+TXQoJBx+v281aosQ//279Gcz4XkhrB85Xt1a2QWlypAU/z7hOwGQ+0
	 a5IhS49uDhlTg==
Message-ID: <sashiko-outbox-263561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] gpio: rtd1625: Detach chained handlers on removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261211133814.20226-4-liguangshuo@mail.sdu.edu.cn>
References: <20261211133814.20226-1-liguangshuo@mail.sdu.edu.cn>
 <20261211133814.20226-4-liguangshuo@mail.sdu.edu.cn>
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
Date: Fri, 11 Dec 2026 13:51:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: rtd1625: unsynchronized IRQ detach in
  rtd1625_gpio_remove_irqs()
- [Medium] gpio: rtd1625: premature gpio_chip registration in
  rtd1625_gpio_probe()
--

commit 9da72c8b27f58533f72af774b71345abdefd0e4a
Author: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

gpio: rtd1625: Detach chained handlers on removal

This commit collects all parent IRQs before installing chained handlers,
registers a devm cleanup action to detach them on removal, and moves
rtd1625_gpio_setup_irq() after devm_gpio_regmap_register() in probe.

> diff --git a/drivers/gpio/gpio-rtd1625.c b/drivers/gpio/gpio-rtd1625.c
> index cf4f61603dfbf..7e404f625a8a8 100644
> --- a/drivers/gpio/gpio-rtd1625.c
> +++ b/drivers/gpio/gpio-rtd1625.c
> @@ -477,6 +477,15 @@ static struct irq_chip rtd1625_iso_gpio_irq_chip =3D=
 {
>  	.irq_release_resources =3D rtd1625_gpio_irq_release_resources,
>  };
> =20
> +static void rtd1625_gpio_remove_irqs(void *private)
> +{
> +	struct rtd1625_gpio *data =3D private;
> +
> +	for (unsigned int i =3D 0; i < ARRAY_SIZE(data->irqs); i++)
> +		if (data->irqs[i])
> +			irq_set_chained_handler_and_data(data->irqs[i], NULL, NULL);
> +}

[Severity: Medium]
Can rtd1625_gpio_remove_irqs() race with an in-flight parent interrupt
running rtd1625_gpio_irq_handle() on another CPU during device unbind?

irq_set_chained_handler_and_data() clears desc->irq_common_data.handler_data
before calling __irq_do_set_handler() to mask the IRQ and replace
desc->handle_irq, and it does not wait for running chained handlers.
Chained handlers run without desc->lock and without IRQD_IRQ_INPROGRESS.

CPU0                                   CPU1
rtd1625_gpio_remove_irqs()
  irq_set_chained_handler_and_data()
                                       generic_handle_irq_desc()
                                         rtd1625_gpio_irq_handle()
    handler_data =3D NULL
                                           data =3D irq_desc_get_handler_da=
ta()
                                           regmap_get_device(data->regmap)
                                             <-- NULL pointer dereference
    __irq_do_set_handler(...)

If CPU1 already loaded data before handler_data was cleared, CPU0 can also
return from rtd1625_gpio_remove_irqs() and let devres tear down data->domai=
n,
data->regmap, the MMIO mapping, and data while rtd1625_gpio_irq_handle() is
still dereferencing them, causing a use-after-free.

Detaching the flow handler before clearing handler_data and waiting for
in-flight parent hardirqs to finish before devres teardown would close both
races.

[ ... ]

> @@ -588,10 +598,6 @@ static int rtd1625_gpio_probe(struct platform_device=
 *pdev)
>  	if (IS_ERR(data->domain))
>  		return PTR_ERR(data->domain);
> =20
> -	ret =3D rtd1625_gpio_setup_irq(pdev, data);
> -	if (ret)
> -		return ret;
> -
>  	config.irq_domain =3D data->domain;
>  	config.drvdata =3D data;
> =20
> @@ -601,7 +607,7 @@ static int rtd1625_gpio_probe(struct platform_device =
*pdev)
> =20
>  	data->gpio_reg =3D gpio_reg;
> =20
> -	return 0;
> +	return rtd1625_gpio_setup_irq(pdev, data);
>  }

[Severity: Medium]
Does moving rtd1625_gpio_setup_irq() after devm_gpio_regmap_register()
publish the gpio_chip and its IRQ domain too early?

rtd1625_gpio_setup_irq() still calls platform_get_irq_optional() and
platform_get_irq(), so when the parent IRQ controller has not probed yet and
lookup returns -EPROBE_DEFER, probe transiently registers and tears down a
live gpio_chip (creating /dev/gpiochipN and applying DT gpio-hogs).

Even when probe succeeds, consumers can acquire lines and enable child GPIO
IRQs in the window before irq_set_chained_handler_and_data() runs, causing
missed interrupts.

Collecting the parent IRQs before devm_irq_domain_instantiate() and
devm_gpio_regmap_register(), separately from installing the chained handlers
and devm teardown action, would avoid registering the gpio_chip before IRQ
acquisition succeeds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211133814.2022=
6-1-liguangshuo@mail.sdu.edu.cn?part=3D3
