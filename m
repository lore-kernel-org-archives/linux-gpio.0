Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635245;
	b=A630e3xijg8J2X0p6aMWPslickKShGTCu61CjY62MFR7TTtT0V1YIA03sSlCnIOVKHZe
	 5oC++BGARBByKP382ht+I/ya/PQyGfhBI4MIaniQNV5LlHFJe+4ZUBn5rnjMXHaWhT3sc
	 lo+tSKrDW7KRp43U66plrqYjwP28SQInuxY+9EDZqquk8+p3CgHMcW6O0E8uFzyg8yfZx
	 8VqxLCJuZboL+KgDfL+/Yd5QIO8spwjAj4rjNDbk4OeGu9OH2JwAHbne6UNCEbZKh49hp
	 GPe3TZbsXgwZ+8uF6jbjdDr7/SwDkj7eeY4vTfHdG/zNCZlDVCGuCwp0hMq5E56B5DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635245;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1L3ORi0MxywE5b4Pqb3QzSN5FrepptAQtgdTmwSN6Ms=;
	b=FKoQh5HR/pgt+kdNgXbMZ2Q+YZnOdmknAXtuM9gRsKEBhrWkD61jFn9cYhrg/Yx+q+jL
	 fp16YeAmhGXtBwCVSxtyP0XfLwuzQsi+iFs52KvWi6/BhJQaId0SFpbMUKgvyaiPm2fdx
	 e3sxoZDmUxfJsAWjM58DSACvgCARQDD77xTODOY9/BG3yP6daq5udBNXJGyK0LABrX74S
	 gIOa2u5Ny2fHzCBySIBHq6I/BSMZGRZnrgLsFam1mag004y8SqUGBH4Eqcqzl62yjVX2X
	 IqWLzaK/BlQE8FvbWYEarcOucgvFRa03CVDLIukTGlRJMJrsCHULlXwh6xtioFCbEcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+XHqbPc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BB5606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 30 Dec 2026 12:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+XHqbPc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C984A1F000D9;
	Wed, 30 Dec 2026 12:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635244;
	bh=1L3ORi0MxywE5b4Pqb3QzSN5FrepptAQtgdTmwSN6Ms=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X+XHqbPciMC1yYwlgO2l6CSbSjgvBTghjwoDAQ2krrKPI4G6WzdD+ImvS8ku8KGjT
	 nbxCvEvxDIjBE68GNl1FRQxey6krtYDmpVFNghCAyQNP/tJIhF69yWLxCgm6BWbY4X
	 Z/Xo2GWmmbER7VytdC4bZcpcvpc0KrkZRayVd12RhDBqMl/Ov9rAIKWTISqL4bOvIk
	 aOo0a7hRioJZMxtQq75XpmCMWnmbWXlmaDWw8WT8EdloAY8SjrWJDKvEddT9IRYYCz
	 iBQqaO2bRfTELsKi9IWu2kpatq9VlMl290mM8JojyoNH1kw2La7R4wrtGaUCSqtAdx
	 KQ0anc9TqV6mg==
Message-ID: <sashiko-outbox-292819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gpio: loongson-64bit: Normalize labels in
 loongson_gpio_chip_data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Huacai Chen" <chenhuacai@loongson.cn>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261230124346.3230485-1-chenhuacai@loongson.cn>
References: <20261230124346.3230485-1-chenhuacai@loongson.cn>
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
Date: Wed, 30 Dec 2026 12:54:04 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] gpio: loongson-64bit: renaming chip labels breaks userspace ABI
  and stable rules
- [Medium] gpio: loongson-64bit: undisclosed LS7A2000 rename and
  off-by-one numbering
- [Low] gpio: loongson-64bit: missing Fixes trailers for duplicate label
  fixes
--

commit 13e211a40387535bb4c353f4bb0182ac975b6371
Author: Huacai Chen <chenhuacai@kernel.org>

> gpio: loongson-64bit: Normalize labels in loongson_gpio_chip_data
>
> LS2K0500 has two groups of GPIOs and LS2K2000 has three groups of GPIOs.
> However, all groups of the same SOCs have the same labels, which may
> confuse gpio_device_find_by_label(). So use different labels for them.
> Until now there is no consumers use gpio_device_find_by_label() on top
> of this driver, so we have the chance to change labels.
>
> BTW, change "ls2k_gpio/ls7a_gpio" to "ls2k1000_gpio/ls7a1000_gpio" for
> consistency.
>
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>

[Severity: Low]
If the duplicate-label changes are kept as a bug fix, should this include
Fixes tags for the commits that introduced the duplicate labels?

  Fixes: 3feb70a61740 ("gpio: loongson: add more gpio chip support")
  Fixes: 44fe79020b91 ("gpio: loongson-64bit: Add more gpio chip support")

> diff --git a/drivers/gpio/gpio-loongson-64bit.c b/drivers/gpio/gpio-loong=
son-64bit.c
> index 197f821d52779..d2d0b2415477c 100644
> --- a/drivers/gpio/gpio-loongson-64bit.c
> +++ b/drivers/gpio/gpio-loongson-64bit.c

[ ... ]

> @@ -397,8 +388,17 @@ static const struct loongson_gpio_chip_data loongson=
_gpio_ls2k0500_data1 =3D {
>  	.inten_offset =3D 0x98,
>  };
> =20
> +static const struct loongson_gpio_chip_data loongson_gpio_ls2k1000_data =
=3D {
> +	.label =3D "ls2k1000_gpio",
> +	.mode =3D BIT_CTRL_MODE,
> +	.conf_offset =3D 0x0,
> +	.in_offset =3D 0x20,
> +	.out_offset =3D 0x10,
> +	.inten_offset =3D 0x30,
> +};

[Severity: High]
Does renaming these chip labels break userspace ABI?

loongson_gpio_init() assigns chip_data->label to gpio_chip.label, which
gpiolib exposes to userspace through GPIO_GET_CHIPINFO_IOCTL (used by
libgpiod tools) and /sys/class/gpio/gpiochipN/label.  Checking only for
in-kernel gpio_device_find_by_label() callers misses userspace consumers
that match chips by label.

In particular, ls2k_gpio and ls7a_gpio have been exposed since commit
7944d3b7fe86 ("gpio: loongson: add gpio driver support") with no
duplicates, so renaming them breaks ABI for no functional benefit.
Renaming the multi-group labels also alters names in released kernels.

Since no consumer currently hits the duplicate-label issue and the patch
includes cosmetic renames, Cc: <stable@vger.kernel.org> also does not
meet the stable kernel rules and would break userspace labels across
stable updates.

[ ... ]

>  /* LS7A2000 chipset GPIO */
>  static const struct loongson_gpio_chip_data loongson_gpio_ls7a2000_data0=
 =3D {
> -	.label =3D "ls7a2000_gpio",
> +	.label =3D "ls7a2000_gpio0",
>  	.mode =3D BYTE_CTRL_MODE,
>  	.conf_offset =3D 0x800,
>  	.in_offset =3D 0xa00,
>  	.out_offset =3D 0x900,
>  	.inten_offset =3D 0xb00,
>  };
> =20
>  /* LS7A2000 ACPI GPIO */
>  static const struct loongson_gpio_chip_data loongson_gpio_ls7a2000_data1=
 =3D {
> -	.label =3D "ls7a2000_gpio",
> +	.label =3D "ls7a2000_gpio1",
>  	.mode =3D BIT_CTRL_MODE,
>  	.conf_offset =3D 0x4,
>  	.in_offset =3D 0x8,
>  	.out_offset =3D 0x0,
>  };

[Severity: Medium]
Should the LS7A2000 labels match the 1-based DT compatible numbering
instead of using 0-based suffixes?

In loongson_gpio_of_match[], loongson,ls7a2000-gpio1 maps to
loongson_gpio_ls7a2000_data0 and loongson,ls7a2000-gpio2 maps to
loongson_gpio_ls7a2000_data1.  Using ls7a2000_gpio0 and ls7a2000_gpio1
makes ls7a2000_gpio1 refer to loongson,ls7a2000-gpio2 (ACPI GPIO).

Also, the commit message mentions renaming LS2K0500 and LS2K2000 labels,
but omits this LS7A2000 label change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230124346.3230=
485-1-chenhuacai@loongson.cn?part=3D1
