Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838506;
	b=tmtikxBCrPBnvswL9Qt6jrAfx4qoWmBWm2JW64Li+iT0wGiY2pGrTeioISob5jX7PEl7
	 ekutu1/Ok9G+1t0QD2gev5UAU8iH8TcAE8Uohc+0xklrskZIHhzVYCGQAm+hEzApqvAh6
	 z4vkPn/ylvzinZ8fNQdHS+VK/POE4fqXRWBIlghM2djM6ad0SIbvAmT8YvW4G1kCXbwyh
	 KCUnvG8TJRL0/7/SJAbzo/3AC/8pdMjqGx6Wr7osePCxkvcfXWCOJ/fb3Kn1FSfBrg0ty
	 32kqeTKoTAOAFHRKMtnq8gkamgPukg8CFxLmDgFhojWNLGbAZaIh10ekQlaconnWj1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838506;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6Q9/ihReNs4q4V2pSs4P2Ltb385HEObdweQ3QB3HTow=;
	b=tzsO79z6MmIuZzf0F6OPGZmmUSogzNDW1Ec1mSkxMchvQCWNKdXMDc0KzZGqhPcQfCPM
	 G4es0vesv+Dht1ZesS5nw5av1Zo565J0nhh8r6GLvAw6rj2bn3R5F6loJZapvH4uPqfuC
	 xT8c9zFAvfr7LY/aqUXT0lloUrCx2zklW/edZk4PxzaeZ2XNJL2rlrSe7MdKDnW2y1brN
	 +/hTWrBbAG46pjaJdKP1FU7hnDHnXQD/XX3mIMgDbyIkWjo0u4r+5QPgUbpopqDQMxjjP
	 ktILaVDigo+dVqAbo5WmAzVfjJMXzDKlBaMUOjGADlH8netUZLmAHTOV6aX544IaBNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chQUGaJk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A5F606A325
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 17:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chQUGaJk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01D401F0092B;
	Wed,  9 Dec 2026 17:48:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838506;
	bh=6Q9/ihReNs4q4V2pSs4P2Ltb385HEObdweQ3QB3HTow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=chQUGaJkpBzqg5E/mfpPdwaylJhVjXa2YEMeTOvRW2bvMwQa7TSguFVE5KsOC1E9q
	 tLqsRUNS0ADyo3Z8cgi2MD4ctnzWy/WI5phplqGLcArV88HRNdjgtUWPoXrHAMEuc9
	 cm6qqtBs9r6+rdPmEIyEC9qlbkg9OmutQ9oiUMbddQW5ThvOgGkcAcE62TrHdOXZRs
	 w8tyu1Q/Zn7brtPPzid1iif4ZfEuxjziGaDL24P2nQ+ypmGAP6y1rTkgIHFwyP0fa/
	 5kEhzWCxjtgHtODuIum3SQkc1iNocI/p1Jnp0JD239+aNFBBjNZxZEvZb66tT5L2g2
	 vvXGtUU6hi4kQ==
Message-ID: <sashiko-outbox-259314@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/14] gpio: idio-16: create the regmap-irq chip from
 the gpio-regmap callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Walle" <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261209155314.2686390-10-mwalle@kernel.org>
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-10-mwalle@kernel.org>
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
Date: Wed, 09 Dec 2026 17:48:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: idio-16: wrong gpio_regmap_add_irq_chip_nolock() call
  skips IRQ locking
--

commit 701fd4328a82ac826da5f608c543468b43bc1661
Author: Michael Walle <mwalle@kernel.org>

gpio: idio-16: create the regmap-irq chip from the gpio-regmap callback

This commit switches the idio-16 GPIO driver to create its regmap-irq
domain from the gpio-regmap create_irq_domain callback using
gpio_regmap_add_irq_chip_nolock().

> diff --git a/drivers/gpio/gpio-idio-16.c b/drivers/gpio/gpio-idio-16.c
> index b9aa8bb9347ae..16744ecb5fad8 100644
> --- a/drivers/gpio/gpio-idio-16.c
> +++ b/drivers/gpio/gpio-idio-16.c

[ ... ]

> @@ -66,6 +68,19 @@ static int idio_16_handle_mask_sync(const int index, c=
onst unsigned int mask_buf
>  	return 0;
>  }
> =20
> +static struct irq_domain *idio_16_create_irq_domain(struct gpio_regmap *=
gpio)
> +{
> +	struct idio_16_data *data =3D gpio_regmap_get_drvdata(gpio);
> +	struct irq_domain *domain;
> +
> +	domain =3D gpio_regmap_add_irq_chip_nolock(gpio, data->irq, 0, data->ch=
ip);
> +	if (IS_ERR(domain))
> +		return dev_err_cast_probe(regmap_get_device(data->map), domain,
> +					  "IRQ registration failed\n");
> +
> +	return domain;
> +}

[Severity: Medium]
Should this call gpio_regmap_add_irq_chip() instead of the _nolock()
variant?

The commit message states that hwirqs do not match the GPIO offsets, but
both gpio-104-idio-16.c and gpio-pci-idio-16.c index their input IRQs at
[16 + _id], matching GPIO input offsets 16..31 one-to-one (and
gpiochip_to_irq() maps offsets directly to hwirq).

Using _nolock() leaves chip->irq_reqres and chip->irq_relres unset,
skipping gpiochip_reqres_irq(): active IRQs are missed by
gpiochip_free_remaining_irqs() on unbind, the module is not pinned while
an IRQ is active, and output lines 0..15 are not rejected as IRQs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209155314.2686=
390-1-mwalle@kernel.org?part=3D9
