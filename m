Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947998;
	b=mqutTx569Krwr8lcf2Phx/AezomWtVecgPDpzTloQY5Mv9SJK+StE8yCXhuh7sHiFLSG
	 JRjhg4ce7G/Ui6JzXZchnYJffzBwNCe31PtckBeNyBgWHDcm7frglhPa8yn6tPAuNomNA
	 ttHWPusV0bxR1DWfvg1c1TJBgPTXjJPAJkjw7tzx8s0X+pfJzxmn7++IbZ0AbGm0i4Jpp
	 bo9zyUVx9nd4+1mgDwMImGQpS2AafDK7impLRR73uuANffeersVOCL8MTxEuF61cq7fZf
	 yED1NX9pCJO3eGmdAhniqXqw7NZPKInJoZbTKiKpE7RbP/BJTlKsMMT6mz12Nb7UYuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947998;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3ip2veP0h2J9Z5NKG+PsJJdzl3IwxyYfWKDrv7FAlM4=;
	b=zUh3bGY6BLFMPu+NIxhV7H1bbT5qJOsqNG4Ieh8Cf0jpvfnTbyT9ypdi58qnnhVdthI3
	 eBUAlyAj4biskYhIr4Ghe9xD66zw1au2ANQxpanfRlS7dZZzPJer9USd+PTHZwyk/6pGX
	 E3oRUnatQWfePUWgQ+4y3ZdGKifbPoO91XG46z78/uN71u/8Zb9l5Qizr6PNrw2PrDjbe
	 S7+i3qeOyispQ+lqeMwyZjdsgHfyI3jq+uCLBtulWvuaRvKZQ+oRCYET4+GS+02a1qd06
	 O+ttzmuCm6XfS3bi7ijv02tA7/o+tOv3qf7H1IKa9/O4i44pAx649Kb84udn6nsaTeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ohojo+bq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD15606A680
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 00:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ohojo+bq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37E101F00A07;
	Fri, 11 Dec 2026 00:13:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796947998;
	bh=3ip2veP0h2J9Z5NKG+PsJJdzl3IwxyYfWKDrv7FAlM4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ohojo+bqnlbxD3jkvPiyJZWUcwaO2sz9diUHAQs7TOCWQpANyQMflctdZXEIGSFV1
	 L3LuGMshXhbqwbVOrai2MLfAm3jo9/glShuRwy3q88YAzGVkIABYm6+UnX9S/FBC1P
	 4+JbqtBlAtrYIjm9szI2Q+sHjdlgJagTGPhx0PEcmULTXgzrQ2rCkf6IOvJ5CRVbX6
	 vCIJyk7VrZYwloZFN60DvK/enGtjyovNCCOdxh3BBus+OkMfF7OoyFB+gHGNbdN03K
	 qrJFPyoMXSKc2MeKUOuMOctQezQ3Vbg4h8vqvhp26/86YfLuh2lKfaPaHWLP6AeI8V
	 mm9bWOzd9DLzA==
Message-ID: <sashiko-outbox-262241@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gpio: tegra186: Disable unhandled interrupts instead of
 warning forever
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexis Bouzigues" <BouziguesAlexis@JohnDeere.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261210-tegra186-gpio-unhandled-irq-v1-1-7447c3c964d5@JohnDeere.com>
References: <20261210-tegra186-gpio-unhandled-irq-v1-1-7447c3c964d5@JohnDeere.com>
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
Date: Fri, 11 Dec 2026 00:13:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: tegra186: unhandled IRQ disable accesses
  invalid/restricted pins
- [Medium] gpio: tegra186: unlocked RMW/TOCTOU in
  tegra186_gpio_disable_unhandled_irq()
--

commit c0efd894502df1e883ebfeff662575604d769111
Author: Alexis Bouzigues <BouziguesAlexis@JohnDeere.com>

gpio: tegra186: Disable unhandled interrupts instead of warning forever

This commit adds tegra186_gpio_disable_unhandled_irq() to mask and clear
unmapped GPIO interrupts from tegra186_gpio_irq() instead of only logging
a ratelimited warning.

> diff --git a/drivers/gpio/gpio-tegra186.c b/drivers/gpio/gpio-tegra186.c
> index 6ee18b150b5ce..3e9e908819741 100644
> --- a/drivers/gpio/gpio-tegra186.c
> +++ b/drivers/gpio/gpio-tegra186.c
> @@ -658,6 +658,25 @@ static const struct irq_chip tegra186_gpio_irq_chip =
=3D {
>  	GPIOCHIP_IRQ_RESOURCE_HELPERS,
>  };
> =20
> +static void tegra186_gpio_disable_unhandled_irq(struct tegra_gpio *gpio,
> +						unsigned int hwirq)
> +{
> +	void __iomem *base;
> +	u32 value;
> +
> +	base =3D tegra186_gpio_get_base(gpio, hwirq);
> +	if (WARN_ON(base =3D=3D NULL))
> +		return;
> +
> +	value =3D readl(base + TEGRA186_GPIO_ENABLE_CONFIG);
> +	value &=3D ~TEGRA186_GPIO_ENABLE_CONFIG_INTERRUPT;
> +	writel(value, base + TEGRA186_GPIO_ENABLE_CONFIG);
> +	writel(1, base + TEGRA186_GPIO_INTERRUPT_CLEAR);
> +
> +	dev_warn_ratelimited(gpio->gpio.parent,
> +			     "disabled unhandled interrupt, hwirq =3D %u\n", hwirq);
> +}

[Severity: Medium]
Can tegra186_gpio_disable_unhandled_irq() touch pins that are restricted
by VM/SCR permissions or excluded via gpio-reserved-ranges?

tegra186_init_valid_mask() and gpiolib mark VM/SCR-restricted and
reserved pins invalid in valid_mask, so they are never mapped in the IRQ
domain.  Because tegra186_gpio_init_route_mapping() routes every pin in
an unlocked port to IRQ 0, a set status bit for one reaches this helper.

Touching TEGRA186_GPIO_ENABLE_CONFIG or TEGRA186_GPIO_INTERRUPT_CLEAR on
a restricted pin can trigger a bus error in hardirq context, and on a
reserved pin it masks an interrupt owned by firmware or another VM.
Guarding this path with gpiochip_line_is_valid() would prevent that.

[ ... ]

> @@ -688,8 +707,8 @@ static void tegra186_gpio_irq(struct irq_desc *desc)
>  		value =3D readl(base + TEGRA186_GPIO_INTERRUPT_STATUS(1));
> =20
>  		for_each_set_bit(pin, &value, port->pins) {
> -			int ret =3D generic_handle_domain_irq(domain, offset + pin);
> -			WARN_RATELIMIT(ret, "hwirq =3D %d", offset + pin);
> +			if (generic_handle_domain_irq(domain, offset + pin))
> +				tegra186_gpio_disable_unhandled_irq(gpio, offset + pin);
>  		}

[Severity: Medium]
Can tegra186_gpio_disable_unhandled_irq() race with request_irq() and
leave a newly requested interrupt permanently masked in hardware?

struct tegra_gpio has no lock serializing TEGRA186_GPIO_ENABLE_CONFIG,
and tegra186_irq_unmask() only holds the child irq_desc lock:

CPU0                                      CPU1
tegra186_gpio_irq()
  generic_handle_domain_irq() -> -EINVAL
                                          irq_create_mapping()
                                          request_irq()
                                            tegra186_irq_set_type()
                                            tegra186_irq_unmask()
  tegra186_gpio_disable_unhandled_irq()
    readl(TEGRA186_GPIO_ENABLE_CONFIG)
    writel(value & ~INTERRUPT)  <-- masks newly requested IRQ

The IRQ core still considers the line enabled, so later interrupts are
silently lost.

The same unlocked read-modify-write also races with process-context
GPIO and HTE callbacks such as tegra186_gpio_direction_input() and
tegra186_gpio_en_hw_ts(), which run with IRQs enabled and can either
lose config updates or write back a stale INTERRUPT bit after preemption.

Serializing TEGRA186_GPIO_ENABLE_CONFIG accesses with a raw_spinlock_t
and re-checking gpiochip_line_is_irq() under that lock, as pinctrl-amd
does in do_amd_gpio_irq_handler(), would close both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-tegra186-g=
pio-unhandled-irq-v1-1-7447c3c964d5@JohnDeere.com?part=3D1
