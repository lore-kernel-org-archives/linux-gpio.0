Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242059;
	b=R2F63GH1IA9fp45uEPsLpPtYaRQwdvval8fBHZfnwa/DX0I+UO9OH2SBm7oRBwonc54t
	 W2LlP8fsgIxTcAaqF1X2bHne+GU+wRm7BHk14Bas7q9W4bhlCSi5yj/RMF4cpKFc/WaGz
	 STrdDzju8PtJl7FX51KeSMOBNn914Ws2q7i3cVDKboG6gVNotukqIxDa6JBX4r975xR0n
	 7GK4eDjIvqpRsHTmSJmq3jIcy6QIXbZzEE9oKRs+Cwg+rwcemn2+/dwQJHSmVzMP6fWoE
	 P6thLqmHcYK2k71QyNfnghPQADq7AQwLPrUdF/QWR4TPE6fRwl6ORwSFqoI/tqUN5ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242059;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v8MZnePRe/ANyiGNDYX3lPnv4bKKYB40bRFzz13FdjE=;
	b=AfIIfTWypoBiPK6kSho2/lCKvGrvJuE9G5f0tkciJYWPwJvAo4SStA0bEzTs/bv8vNVA
	 gLMnkw+qOlA4xYpn5IzxB8/5RJ0u3lvZUE/IlpNJbWTzndWx86QLmQdU8hBjPNx4ZW5j0
	 GFV8VrgWQoJwpUKIVn1jpu+zDMzD2jSeQLbnTVXv++vUkCIdX1akiBBeDRQJIpCUNIaAE
	 Mlr6eNcFL0iQHZGgiXJbidTxpT/yRsJV0vzw72l3nTqgRN1hy3+yzjSJYXlDEmhqO1C4i
	 YxPWKz1U2a1+s/cFa5Lyrhb7Q4E2NJfjLVUiqzz4t5Hoq58eGLN08BU8xsOuhu4iCDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iI82ywu+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294AD606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iI82ywu+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8FB81F00936;
	Mon, 14 Dec 2026 09:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242058;
	bh=v8MZnePRe/ANyiGNDYX3lPnv4bKKYB40bRFzz13FdjE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iI82ywu+z5c9CVMd1poOZwvDv2bbtzXQYCvUO4pKsheBJ+W0rZDlf5GjW+qRcixsI
	 2Guriy1FFCKv/nKiNfWyw/2+1eO0MvlQcxB/CObZWbuDRjpo5Tth1ZvMaPEur8/Ayt
	 wfSYDbPuUOwr/Ddcnul/0IYDUqo9AxkITEEpyZgnyUYSx0HrF8qJ5TrZ/kgBr84/VU
	 FEnnV6eDu8uNPwAEhGBebjeNflcfDO7NzgZxJ+U2mkMfbOLU6NVvJtVRqXC1UiLQjb
	 93esiNr2Hk92MRFMGYMfcwmHNds03WR+vpbz4RJ15d+e9OP2zhaGIKBeHIAQQdrHBL
	 sANHRznqSiaMw==
Message-ID: <sashiko-outbox-268231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 04/14] gpio: rtd1625: create the IRQ domain from the
 gpio-regmap callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Walle" <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261214093925.367529-5-mwalle@kernel.org>
References: <20261214093925.367529-1-mwalle@kernel.org>
 <20261214093925.367529-5-mwalle@kernel.org>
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
Date: Mon, 14 Dec 2026 09:54:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: rtd1625: use-after-free of gpio_device before
  remove_irq_domain()
- [Medium] gpio: rtd1625: unsynchronized chained IRQ teardown in
  remove_irq_domain()
--

commit ef21789c7e2bd7542a024e974fa8236853803888
Author: Michael Walle <mwalle@kernel.org>

gpio: rtd1625: create the IRQ domain from the gpio-regmap callback

This commit moves RTD1625 IRQ domain creation and removal into
gpio-regmap's .create_irq_domain() and .remove_irq_domain() callbacks and
switches the IRQ domain host_data and chip_data to struct gpio_regmap.

> diff --git a/drivers/gpio/gpio-rtd1625.c b/drivers/gpio/gpio-rtd1625.c
> index cf4f61603dfbf..5306ac1bf9292 100644
> --- a/drivers/gpio/gpio-rtd1625.c
> +++ b/drivers/gpio/gpio-rtd1625.c

[ ... ]

> +static void rtd1625_gpio_remove_irq_domain(struct gpio_regmap *gpio_reg)
> +{
> +	struct rtd1625_gpio *data =3D gpio_regmap_get_drvdata(gpio_reg);
> +
> +	for (unsigned int i =3D 0; i < data->num_irqs; i++)
> +		irq_set_chained_handler_and_data(data->irqs[i], NULL, NULL);
> +
> +	for (irq_hw_number_t hwirq =3D 0; hwirq < data->info->num_gpios; hwirq+=
+)
> +		irq_dispose_mapping(irq_find_mapping(data->domain, hwirq));
> +
> +	irq_domain_remove(data->domain);
> +}

[Severity: Medium]
Can clearing the chained handlers here race with an in-flight
rtd1625_gpio_irq_handle() on another CPU?

irq_set_chained_handler_and_data() clears handler_data and replaces
desc->handle_irq, but returns without waiting for an already-running
chained handler to finish, and generic_handle_irq_desc() invokes
desc->handle_irq() without holding desc->lock:

CPU0                              CPU1
rtd1625_gpio_remove_irq_domain()  generic_handle_irq_desc()
                                    rtd1625_gpio_irq_handle()
                                      data =3D irq_desc_get_handler_data()
                                      domain =3D data->domain
  irq_set_chained_handler_and_data(...)
  irq_dispose_mapping(...)
  irq_domain_remove(data->domain)
    kfree(domain)
                                      generic_handle_domain_irq(domain, ...)
                                        <-- use-after-free

If CPU0 clears handler_data before CPU1 calls irq_desc_get_handler_data(),
CPU1 also hits a NULL pointer dereference on data->regmap.

[ ... ]

>  	config.drvdata =3D data;
> +	config.create_irq_domain =3D rtd1625_gpio_create_irq_domain;
> +	config.remove_irq_domain =3D rtd1625_gpio_remove_irq_domain;

[Severity: Medium]
Does tearing down the IRQ domain in .remove_irq_domain() leave a window
where rtd1625_iso_gpio_irq_chip callbacks dereference a freed gpio_device?

gpio_regmap_unregister() removes the gpiochip before invoking the callback:

drivers/gpio/gpio-regmap.c:gpio_regmap_unregister() {
    ...
	gpiochip_remove(&gpio->gpio_chip);

	if (gpio->remove_irq_domain)
		gpio->remove_irq_domain(gpio);
    ...
}

Because the domain is externally allocated, gpiochip_remove() drops the
last reference on gdev and frees gdev and gdev->descs while data->domain
and the parent chained handlers are still active.  Before
rtd1625_gpio_remove_irq_domain() runs, a firing parent IRQ (via
handle_level_irq() -> mask_ack_irq() -> rtd1625_gpio_disable_irq() ->
gpio_regmap_disable_irq()) or a concurrent IRQ consumer calling into
rtd1625_gpio_irq_request_resources() can dereference the freed gc->gpiodev
and gdev->descs, causing a use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093925.3675=
29-1-mwalle@kernel.org?part=3D4
