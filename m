Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808030;
	b=m7XdD7udZcBvEQIBRBgaVMjOUdWfcZm+1LAGoj1V0d3Nq2TfgIyhOQynM8gOr//sKQSh
	 Cpyv6MS68z0yMaUI23WGOHQ+LV9747V6crR+9i/VpjWdk037iCGMEdAL0yZ4X8mVA8g10
	 EXMfXt2cuB+RxfZGrPC9H14shTGhrQjcOvazpdod5d9324WGMsTf7Em0KcWu2+plPhne1
	 TbuJ2KmwN4sBHVdVjICNGHX+hKVUsSfPF2TfD71VDPatVTQigg0s3esOj5M6/8HhnJth0
	 zvYlC9sdsa8w8g06NoIy+lfl6Pb/YDBBCWSMtNLkPlipuvhUvFuGvEcweGrjDjedTgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808030;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8WsBdGdj2pacKCIVH1+UebGKBTNmV2wZNzcLv1BnONY=;
	b=hJhGapbrfcOq/aGIi3t7v19Voq1EAy5BkB2sqY6U7OPJ5kImmitgO1/hvBxNntjA15yy
	 c9UjFfLfktD4E4qvn5OJ4WBqM9B0HewY0BT/a+mwlXyVALEGMHz5OS8mofQSmN86cwlZq
	 thgoc6myle8atyWt5r9cBZjioBSmYUTBrBd7gFCv8D5eH0TalM6BdA8pPzJHiny0VHftP
	 y7tif66Zpt+rnaxMDRx2NWE6pE0aYi6m4LDkWGi2K3NtBBMmpWQtubXi5tF+VtXtTP6lF
	 rHXGxkuBwsF/i5GxIQCiWBqVI6/HLysCQNfQIWT/IjupOz9g7HBHuxU5SJHRia7ALmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1+9b6he;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03356606A32F
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 09:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1+9b6he
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD9781F00936;
	Wed,  9 Dec 2026 09:20:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808029;
	bh=8WsBdGdj2pacKCIVH1+UebGKBTNmV2wZNzcLv1BnONY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=e1+9b6heAxa/p++ibUqnA84TUiyO+1GT2imPHf1c9WY5Crbm+dFWWSl4N7akFH5z0
	 cIWLUhNK8FhgAFfSoT8rPa+n/PoQnh+xE26D0AXX3rP8oCyz3xv6VfAiNd4ed+5jLH
	 jJhYmV5SyXyT5obzgWA0pbq9R6eLeZpiFx+QAq4LSMfyAI0lg0uWEa9fKQ+aT4O3rQ
	 czBCrgtsZ/tlXqNzPN+QeiPzwPanyLSDSpxD6SANRe5OCAwam2+07ZTpmBXFumryIw
	 fcL5pS77JZUkTRukQpsKQaqAPl6heS9cepkXFwknJ9VdTPk5PmAAFYBD5nY6roGtdt
	 5EGj+NQdkp3Iw==
Message-ID: <sashiko-outbox-258377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gpio: tb10x: free the IRQ before tearing down the irq
 domain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-gpio@vger.kernel.org
In-Reply-To: <2F00E78E-9952-4D0D-B035-E08E37F11327@stu.pku.edu.cn>
References: <2F00E78E-9952-4D0D-B035-E08E37F11327@stu.pku.edu.cn>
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
Date: Wed, 09 Dec 2026 09:20:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: tb10x: 32-bit shift UB in BIT(ngpio) - 1 during generic
  chip removal
- [Medium] gpio: tb10x: UAF on new probe error path while gpiochip and
  domain stay live
--

commit e2a04d57ed2c73df97ec2b7e3fb473d330105ff1
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

gpio: tb10x: free the IRQ before tearing down the irq domain

This commit frees the cascade IRQ at the start of tb10x_gpio_remove()
before tearing down the IRQ domain, and moves devm_request_irq() in
tb10x_gpio_probe() after the domain and generic chip are initialized.

> diff --git a/drivers/gpio/gpio-tb10x.c b/drivers/gpio/gpio-tb10x.c
> index 7fb8e6223bd19..eb3be8dbf4d46 100644
> --- a/drivers/gpio/gpio-tb10x.c
> +++ b/drivers/gpio/gpio-tb10x.c

[ ... ]

> @@ -186,10 +180,21 @@ static int tb10x_gpio_probe(struct platform_device =
*pdev)
>  		gc->chip_types[0].chip.irq_set_type  =3D tb10x_gpio_irq_set_type;
>  		gc->chip_types[0].regs.ack           =3D OFFSET_TO_REG_CHANGE;
>  		gc->chip_types[0].regs.mask          =3D OFFSET_TO_REG_INT_EN;
> +
> +		ret =3D devm_request_irq(dev, tb10x_gpio->irq,
> +				       tb10x_gpio_irq_cascade,
> +				       IRQF_TRIGGER_NONE | IRQF_SHARED,
> +				       dev_name(dev), tb10x_gpio);
> +		if (ret !=3D 0)
> +			goto err_remove_generic_chip;
>  	}
> =20
>  	return 0;
> =20
> +err_remove_generic_chip:
> +	irq_remove_generic_chip(tb10x_gpio->domain->gc->gc[0],
> +				BIT(tb10x_gpio->chip.gc.ngpio) - 1, 0, 0);
> +	kfree(tb10x_gpio->domain->gc);

[Severity: Medium]
Can BIT(tb10x_gpio->chip.gc.ngpio) - 1 overflow on 32-bit ARC when ngpio
is 32?

In arch/arc/boot/dts/abilis_tb100.dtsi, gpioj configures abilis,ngpio =3D <=
32>
with interrupt-controller enabled.  On 32-bit ARC, BIT(32) is undefined
behavior and evaluates to mask 0 on modulo-32 shift hardware, so
irq_remove_generic_chip() executes zero iterations and leaves mapped IRQ
descriptors pointing to freed irq_chip_generic memory.

Calling irq_domain_remove_generic_chips(tb10x_gpio->domain) instead (here
and in tb10x_gpio_remove()) uses mask ~0U, clears domain->gc, and frees
the generic chip container without reaching into domain->gc internals.

>  err_remove_domain:
>  	irq_domain_remove(tb10x_gpio->domain);
>  	return ret;

[Severity: Medium]
Can this error path free tb10x_gpio->domain while a concurrent
gpiod_to_irq() caller is still using it?

tb10x_gpio_probe() registers the gpiochip via devm_gpiochip_add_data()
before setting up the IRQ domain, and devres only removes the gpiochip
after probe returns:

CPU0                              CPU1
tb10x_gpio_probe()
  devm_gpiochip_add_data()
  tb10x_gpio->chip.gc.to_irq =3D ...
  irq_domain_create_linear()
  devm_request_irq() fails
  err_remove_generic_chip:
  kfree(tb10x_gpio->domain->gc)
  irq_domain_remove(...)
                                  gpiod_to_irq()
                                    tb10x_gpio_to_irq()
                                      irq_create_mapping(domain, ...)
                                        <-- use-after-free
  return ret
really_probe()
  device_unbind_cleanup()
    gpiochip_remove()

Between kfree(tb10x_gpio->domain->gc) and irq_domain_remove(), domain->gc
is also left dangling while the domain is still published, allowing a
concurrent lookup to dereference freed domain->gc in
irq_map_generic_chip().

Registering devm_gpiochip_add_data() after IRQ setup (or tearing down the
IRQ domain via a devm action registered before devm_gpiochip_add_data())
and removing the domain before freeing domain->gc avoids both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/2F00E78E-9952-4D0D-=
B035-E08E37F11327@stu.pku.edu.cn?part=3D1
