Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841843;
	b=E3/qAl+4lcXUsAU5+w/kRKGAvI91b60NnCOEoXQZaSqLRDXcXG3xRK71VuVm0IIQA6qS
	 0Abz6AEs/C0+LrCvm3RFtDbVhMndP+9xNUcdD+DyO7zSclv2N/IGbuzXhthslEiCJAg+q
	 BWJggJsWYOJC9wYUXMvA83WQ3ohDNO3qp41AnmQKRY74LXhmfveVcnOu7Snvw2Wia+Xmo
	 KZbyhmBwkttChjPREK0HRdxO7Z2Mp6OJkar+KA7KeZeumbG6D2I67PhuhkGCrooIlc19E
	 BmhZbEv/aiE2Ah19hurjV65MI91Ro009w7kbMiVzawifQxcv958wLAIyWduLHeDOuRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841843;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=prldxJXrRyA9K6YghEH9OtlRQTP/WF8QHbIRRFsgnac=;
	b=gJ1OB0DGVPwk8RuZ912Nxhd/TOSQVe/4+q2TukchzijX6GGAxuLmgWnO2oLcF1sY2EY0
	 nA65uej3tTgn/eVpmvDjvfaRX1BOdQVkZM0eprGV1LdDiCJC+8AdVXUAXzeaCulP3GAbi
	 c3yUuOvc2dnLmSPAWL4UZ2ktUPCABJf+hOabWNV4Lx6y4eB05X9MBZOkOL/X61p6q0R0B
	 3X8YxblqAxvGDt84eYx0rQcLXkmaKKdnrqWy4WKWogVBUaHRYY7bIH1jFZngZNAiQsn/5
	 KkovU5HWnSnVxz05vk75cIIjxm0kUZzb/axo6uTHJfrvKHLaPBIRiQ400xint2tgGiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1xvBdbw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906F7606A31A
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 18:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1xvBdbw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A90D1F0092B;
	Wed,  9 Dec 2026 18:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841843;
	bh=prldxJXrRyA9K6YghEH9OtlRQTP/WF8QHbIRRFsgnac=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P1xvBdbwxdKcafGKs6OqCDXJsLp6Z0TtTlUERAEaeQFVhARmgbaPrGZqtFvo2Cv+x
	 4Pc8CBYWbyw5lWYd5bFYs67h+itZvW61MXyblDtlupBXQXBP5Ey9rFr5km6Tmo1hAf
	 Q7NXcH02QbCz72O5YZH7o8T0v7APOlNer93+DFE4a4dNchPcmHjlUsBFkIRY6Ko/Kv
	 TDHZ/1tZawkHedArb9tP0sCW2fhN0NVasQjqFXwXxK1anxkZieK1W1w+2wra9HwNSm
	 HJG7k5LAMDXVWcJnbA0Fyjs/sIlwHOFch6st582Sx+r/ocaBYKwV0Ivo4f19SEKbrw
	 DEoL3BuwG7xaw==
Message-ID: <sashiko-outbox-259377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/14] gpio: i8255: create the regmap-irq chip from
 the gpio-regmap callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Walle" <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261209155314.2686390-14-mwalle@kernel.org>
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-14-mwalle@kernel.org>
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
Date: Wed, 09 Dec 2026 18:44:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: 104-dio-48e: unnecessary _nolock() skips IRQ line
  locking and refcount
--

commit d021f1757813f01fef3ea092dd6986b0532a110a
Author: Michael Walle <mwalle@kernel.org>

gpio: i8255: create the regmap-irq chip from the gpio-regmap callback

This commit updates the i8255 GPIO library and the 104-DIO-48E driver to
create the regmap-irq domain from the gpio-regmap create_irq_domain
callback using gpio_regmap_add_irq_chip_nolock().

> diff --git a/drivers/gpio/gpio-104-dio-48e.c b/drivers/gpio/gpio-104-dio-=
48e.c
> index 7ddf578ba5301..27a3f94c6e796 100644
> --- a/drivers/gpio/gpio-104-dio-48e.c
> +++ b/drivers/gpio/gpio-104-dio-48e.c

[ ... ]

> @@ -218,6 +223,19 @@ static int dio48e_irq_init_hw(struct regmap *const m=
ap)
>  	return regmap_read(map, DIO48E_DISABLE_INTERRUPT, &val);
>  }
> =20
> +static struct irq_domain *dio48e_create_irq_domain(struct gpio_regmap *g=
pio)
> +{
> +	struct dio48e_gpio *const dio48egpio =3D gpio_regmap_get_drvdata(gpio);
> +	struct irq_domain *domain;
> +
> +	domain =3D gpio_regmap_add_irq_chip_nolock(gpio, dio48egpio->irq, 0, di=
o48egpio->chip);
> +	if (IS_ERR(domain))
> +		return dev_err_cast_probe(regmap_get_device(dio48egpio->map), domain,
> +					  "IRQ registration failed\n");
> +
> +	return domain;
> +}

[Severity: Medium]
Should this call gpio_regmap_add_irq_chip() instead of
gpio_regmap_add_irq_chip_nolock()?

The commit message says the _nolock() variant is needed because the hwirqs
do not match the GPIO offsets, but dio48e_regmap_irqs[] places its entries
at indices 19 and 43 (Port C bit 3 on each PPI), matching GPIO offsets 19
and 43 1:1.

Using _nolock() leaves chip->irq_reqres and chip->irq_relres unset,
skipping gpiochip_reqres_irq() and gpiochip_relres_irq().

As a result, requesting an IRQ on line 19 or 43 neither locks the line via
gpiochip_lock_as_irq() (allowing an output line to be used as an IRQ or an
active IRQ line switched to output) nor pins the gpio_chip owner module.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209155314.2686=
390-1-mwalle@kernel.org?part=3D13
