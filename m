Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997232;
	b=mvzOecEa93owRHHf6MPijghlicpXDWXAJZUFCOU2loorJfGMjplTbbxzk+AidrP/Wv7P
	 bbmLrF2paByXwCsn1OXNWNNy0eDoEFq0gbvVFzO9Rlg/Ep1/sXt6f4302BhTkIE7klOJ4
	 zWVHj6EEE155jotMDYWkqU1WKFqgUz/xQKURL48x0OUJG9A7HGP8LD5uMwARG7d/dneLK
	 Pavfr/nuJcaoHg0HA2uATPmtpEhQC5L7MME8MebaCZPlo1fS1t/hOTg+7vnnS+E7e87/r
	 n4PGI954APLJIGIE43+QwAxc+rxkB21cU8ZcEthOWm7LheITOHqOP/Nx+9YZfdtvlzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997232;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6MJC7HvK6JGlXm0ziyMVR3fNJsae6b2y4w/tgmtLqVY=;
	b=vxDBZia2eFSJm0ODe+B0JluC1RMJqyofn/gDxv+8SskvoBHwDGQyIAizH0/eYevIUfob
	 YD2lfuOx0DFSWCTeZeRrblHJyJrS/qd9anld6bFAhE79y9uY2Z+dKICmvKO88O4Fj4OES
	 RDv47WmQv2bWsz4SBOCcCVzAHQ0HZW/Eh2drssBj5IzeDV5uIXH+GoRwEK+9W0uSwJhkc
	 qnmD4FQDZv8+kP4GkAsyIixd58wLs3zEPFPTcprtLURZnF8sS9yqbeEFX/lEpSlN66URq
	 cmDwgn8uQWZJiYuKtrHlz0E460DO+tajgVxXj0oKQYRdbjnDQuJutsbAkIUrri6DCKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDYhWHLy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DAF606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDYhWHLy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449901F00A04;
	Fri, 11 Dec 2026 13:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997232;
	bh=6MJC7HvK6JGlXm0ziyMVR3fNJsae6b2y4w/tgmtLqVY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RDYhWHLyf73kCRPdbngudMqWXAiS4Z2X9pmoXEf2h5nKivV6AvBtlOL5Wj4w4e2O7
	 xUAaUxgFjgtJPorRCQEwW+CM8xLaZMD6ZclBFSBsbgTa6viuDR7EKxUCurOFh+Qouv
	 qOBgNp05Ep3Ny7RBJF6dBSuyGfKyp8lM8z/g+2zVMQHMCagmQ+pEmz74XWy18Ljn4n
	 TKWf5qm6XTLo8mF7vlWvg307yEMU/Qzuc3ZSjKe/vgEn6gFM0qq6wuBOnMhaoWAcef
	 Zc2GP8IgN7i2hAJbQdgCeM/E99/q5tvLenRyto0Au+BTYvc1ZhaG0EiTU5TgC2/Xlj
	 lDTXrsyG3gNbg==
Message-ID: <sashiko-outbox-263569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] gpio: davinci: Tear down banked IRQs on removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261211133814.20226-3-liguangshuo@mail.sdu.edu.cn>
References: <20261211133814.20226-1-liguangshuo@mail.sdu.edu.cn>
 <20261211133814.20226-3-liguangshuo@mail.sdu.edu.cn>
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
Date: Fri, 11 Dec 2026 13:53:51 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] gpio: davinci: UAF on gpio_device during
  davinci_gpio_remove()
- [Medium] gpio: davinci: unsynchronized chained IRQ teardown in
  davinci_gpio_remove()
- [Low] gpio: davinci: redundant NULL init of irqdata in
  gpio_irq_handler()
--

commit 8eb0cdc79732e0ae769d1bec74ce5422068a8a92
Author: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

gpio: davinci: Tear down banked IRQs on removal

This commit adds a platform remove callback to detach chained bank IRQ
handlers, remove the GPIO chip, dispose of banked IRQ mappings, and
remove the IRQ domain, while switching away from devm for GPIO chip
registration and IRQ descriptor allocation.

> diff --git a/drivers/gpio/gpio-davinci.c b/drivers/gpio/gpio-davinci.c
> index 5f24367ad9af8..f42694f1e7d1b 100644
> --- a/drivers/gpio/gpio-davinci.c
> +++ b/drivers/gpio/gpio-davinci.c

[ ... ]

> @@ -318,7 +320,7 @@ static void gpio_irq_handler(struct irq_desc *desc)
>  	u32 mask =3D 0xffff;
>  	int bank_num;
>  	struct davinci_gpio_controller *d;
> -	struct davinci_gpio_irq_data *irqdata;
> +	struct davinci_gpio_irq_data *irqdata =3D NULL;
> =20
>  	irqdata =3D (struct davinci_gpio_irq_data *)irq_desc_get_handler_data(d=
esc);
>  	bank_num =3D irqdata->bank_num;

[Severity: Low]
Is this =3D NULL initialization needed?  irqdata is unconditionally
overwritten on the next line, so this looks like an unrelated dead
assignment.

[ ... ]

> @@ -591,6 +592,24 @@ static int davinci_gpio_irq_setup(struct platform_de=
vice *pdev)
>  	return 0;
>  }
> =20
> +static void davinci_gpio_remove(struct platform_device *pdev)
> +{
> +	struct davinci_gpio_controller *chips =3D platform_get_drvdata(pdev);
> +	unsigned int i;
> +
> +	if (chips->irq_domain) {
> +		for (i =3D 0; i < DIV_ROUND_UP(chips->chip.ngpio, 16); i++)
> +			irq_set_chained_handler_and_data(chips->irqs[i], NULL, NULL);
> +	}

[Severity: Medium]
Can an in-flight gpio_irq_handler() on another CPU race with this teardown
and hit a NULL pointer dereference or use-after-free?

irq_set_chained_handler_and_data() clears handler_data before masking the
parent IRQ and does not wait for an active chained handler to finish,
while handle_irq_desc() invokes gpio_irq_handler() without desc->lock:

CPU0                              CPU1
davinci_gpio_remove()
                                  handle_irq_desc()
                                    gpio_irq_handler()
  irq_set_chained_handler_and_data(..., NULL, NULL)
    handler_data =3D NULL
                                      irqdata =3D irq_desc_get_handler_data=
()
                                      irqdata->bank_num  <-- NULL deref

Even if CPU1 loads irqdata first, missing synchronize_irq() lets
davinci_gpio_remove() free chips->irq_domain and return to devres
teardown (disabling the clock, unmapping MMIO, and freeing irqdata) while
gpio_irq_handler() still reads &g->intstat and uses d->irq_domain.

davinci_gpio_remove() also leaves BINTEN enabled in hardware.  Clearing
BINTEN, calling irq_set_chained_handler(chips->irqs[i], NULL), and
synchronizing with synchronize_irq(chips->irqs[i]) before clearing handler
data and freeing the domain would avoid these races.

> +
> +	gpiochip_remove(&chips->chip);
> +	if (chips->irq_domain) {
> +		for (i =3D 0; i < chips->chip.ngpio; i++)
> +			irq_dispose_mapping(irq_find_mapping(chips->irq_domain, i));
> +		irq_domain_remove(chips->irq_domain);
> +	}
> +}

[Severity: Medium]
Can calling gpiochip_remove() before disposing of chips->irq_domain cause
a use-after-free on struct gpio_device?

Because chips->irq_domain is managed outside struct gpio_irq_chip,
gpiochip_remove() leaves the domain and its mapped virqs active while
dropping the last reference to gdev when no GPIO descriptor or chardev
client is open:

CPU0                            CPU1
davinci_gpio_remove()
  gpiochip_remove(&chips->chip)
    gpio_device_put(gdev)
      gpiodev_release()
        kfree(gdev->descs)
        kfree(gdev)
                                request_irq(virq, ...)
                                  gpiochip_irq_reqres()
                                    gpiochip_reqres_irq()
                                      gc->gpiodev->owner  <-- use-after-free
  irq_dispose_mapping(...)
  irq_domain_remove(...)

Simply reversing the order breaks gpiochip_free_remaining_irqs() inside
gpiochip_remove(), which relies on chips->irq_domain via
gpio_to_irq_banked().  Converting banked IRQs to gpiolib's struct
gpio_irq_chip, or marking the virqs IRQ_NOREQUEST before teardown, would
close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211133814.2022=
6-1-liguangshuo@mail.sdu.edu.cn?part=3D2
