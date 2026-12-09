Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840880;
	b=cTgPFFEE422SJf57adwiWlnzYsqJrcApwR6CPDTGKMHe2DfvcTFQ/gwFo2EyUZHclzHb
	 mby2NRLBHAgIvUxIZM+crpKWA8oiDJbxn8qpXFn6UQY4D/eI0mYU+UgS9qFcjxkDwDXy1
	 uMLapgl1jkZMGEFWuwl1mlPEw71IPKhHSRXcjOF/r1WPJ2IWJKOzG5nVrFcfk8fWIf5Qa
	 u5l2A6WOXf0DKpEpXwBd/uLxBpD8t9251YzVoqqiAoPlI48zIWbl9mpMlOPsHqPFl/+6l
	 m2kMHlP98NEy6MZ1IMsaj8O9oXB4Ltgki9TBs5L4lHEPyy8dTHYRydsEYZEt4qrKWug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840880;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rie8zYt6vqeJ1JXIEjl2y6KLhXCazUCglSNbjj+5fbw=;
	b=S5J6JOirydBpCAbgtHxsqAMXNZ3f0x54fcKK6UepKJdWIaUXBb39WKjdFiGwh1Ghw3Hc
	 GnpEB2zAsDzMEzfNRGvO/lF4LJnNbwBEaxrp1yn14hf0itgX6ZBdvq9wvHE+G+0iH9vVb
	 FWT9d/a+1dWhgnFCDdR2a2Nuh26dFs4lK5c6qYhUukGYWDKMOjSIDj8lTAa2kIX8Yy2YC
	 VxER8d2qCITBXTE/5NO7q98u2GRoPcXgQJ110eXBGoIrlQkfAmwqHP1FQQyMNYWTrni+K
	 kOw+U8EihUUBqEA9dTl9dRwrfN6yGXhUcz0f22uTc1uuaNJfi+BxgSPGuTXhVjjUiDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4ncMLjr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC1E606A31A
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 18:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4ncMLjr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 695781F00A04;
	Wed,  9 Dec 2026 18:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840879;
	bh=Rie8zYt6vqeJ1JXIEjl2y6KLhXCazUCglSNbjj+5fbw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L4ncMLjruSd9gHdiJ4lCZtRHiJBLI0AEU5drbj8guyDoTw7C/+2bGyR7HmXb9r+mh
	 qdBIQJhZtK0Znb3hK1ErqbCOZGCh/rnERW9kD44Uium7CDHEHFgZjfAU5xMHKNkyu3
	 TsHJbJrQWjnmPXrpjpCSYgNttmwYASkGjqztU09lC/fTFyKGUUweoNXGNO3XUZr2UU
	 NHAnmg70ieTxHMT3y9Tx8N1F0fjryFRw0HQiJyYPG2kASkh5tGob1+SCj/EeUUuuUG
	 7NOyQvfI25WVUAOlWgSCiLTFEQnYg7f9o4Mxh0cUDffRTIOTQ92S43w6rm0AHLW0uM
	 2Birkj5v0v7DA==
Message-ID: <sashiko-outbox-259363@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 12/14] gpio: 104-idi-48: create the regmap-irq chip
 from the gpio-regmap callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Walle" <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261209155314.2686390-13-mwalle@kernel.org>
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-13-mwalle@kernel.org>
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
Date: Wed, 09 Dec 2026 18:27:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: 104-idi-48: UAF on gdev and gpio_regmap during irqchip
  teardown
--

commit 060cfe21c92d7cec4d2219b336abaab47d7f4316
Author: Michael Walle <mwalle@kernel.org>

gpio: 104-idi-48: create the regmap-irq chip from the gpio-regmap callback

This commit switches the 104-idi-48 driver from registering its regmap-irq
chip directly in probe to creating it via a gpio-regmap create_irq_domain
callback using gpio_regmap_add_irq_chip().

> diff --git a/drivers/gpio/gpio-104-idi-48.c b/drivers/gpio/gpio-104-idi-4=
8.c
> index 93d7ccaded83e..434704c06d7ef 100644
> --- a/drivers/gpio/gpio-104-idi-48.c
> +++ b/drivers/gpio/gpio-104-idi-48.c
> @@ -123,15 +123,33 @@ static const char *idi48_names[IDI48_NGPIO] =3D {
>  	"Bit 18 B", "Bit 19 B", "Bit 20 B", "Bit 21 B", "Bit 22 B", "Bit 23 B"
>  };
> =20
> +struct idi_48_gpio {
> +	struct regmap_irq_chip chip;
> +	struct device *dev;
> +	unsigned int irq;
> +};
> +
> +static struct irq_domain *idi_48_create_irq_domain(struct gpio_regmap *g=
pio)
> +{
> +	struct idi_48_gpio *const idi48gpio =3D gpio_regmap_get_drvdata(gpio);
> +	struct irq_domain *domain;
> +
> +	domain =3D gpio_regmap_add_irq_chip(gpio, idi48gpio->irq, IRQF_SHARED, =
&idi48gpio->chip);
> +	if (IS_ERR(domain))
> +		return dev_err_cast_probe(idi48gpio->dev, domain,
> +					  "IRQ registration failed\n");
> +
> +	return domain;
> +}

[Severity: Medium]
Can switching to gpio_regmap_add_irq_chip() cause a use-after-free on
gc->gpiodev and gpio_regmap during driver teardown?

gpio_regmap_add_irq_chip() wires chip->irq_reqres to
gpio_regmap_irq_reqres(), which calls gpiochip_reqres_irq(&gpio->gpio_chip,
hwirq) and dereferences gc->gpiodev.  Previously chip->irq_reqres was NULL.

After commit "gpio: regmap: remove gpiochip before tearing down irqchip",
gpio_regmap_unregister() calls gpiochip_remove() before
regmap_del_irq_chip().  Because the regmap-irq domain is marked as allocated
externally, gpiochip_irqchip_remove() leaves the IRQ mappings live while
gpiochip_remove() drops the chip's reference on gdev:

CPU0                                 CPU1
gpio_regmap_unregister()
  gpiochip_remove(&gpio->gpio_chip)
    gpiochip_irqchip_remove()
      (skips external domain)
    gpio_device_put(gdev)
      gpiodev_release()
        kfree(gdev)
                                     request_irq(virq, ...)
                                       regmap_irq_reqres()
                                         gpio_regmap_irq_reqres()
                                           gpiochip_reqres_irq()
                                             gc->gpiodev->owner
                                               <-- use-after-free
  regmap_del_irq_chip(...)

If a kernel consumer obtained a virq via gpiod_to_irq() and released its
gpio_desc, a concurrent request_irq() in this window dereferences the freed
gdev and can continue into gpiochip_lock_as_irq() accessing freed
gdev->descs and destroyed gdev->srcu.

Even when a consumer still holds a gpio_desc pinning gdev, request_irq() do=
es
not hold gdev->srcu across gpiochip_lock_as_irq(), so
gpio_regmap_unregister() can finish regmap_del_irq_chip() and kfree(gpio)
while a racing request_irq() is still executing inside
gpiochip_reqres_irq().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209155314.2686=
390-1-mwalle@kernel.org?part=3D12
