Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011270;
	b=gKT16nPxKOY41vgYCfsVEqlopgDeGMNwTdN4HZOSatzNVGPorobsODoGTd2NLHR6FuRh
	 l9/kLuJ6WJNLcf08eT85KOGr7ttXKK0iCJenVR231/s1hU6gXF9EM4ZbWhzdzdUOCk+kn
	 xBDQQGXn/3uRlgN/3kKKgP6Vhb+o2fcViCNCJ+dsntDynWcnF3aGn3lqShQ6foY5sPB3w
	 Z6fm1QlifJbSp3ZBa0Pi3h4s0895+ndxrgDQ8P+RMRgHD36qwNCXtnhR6mM2o8oqeAbhz
	 eud/GOrim5ICRtpOix6Ip+ny4QcRaO0BgHTGCI/RmJC0e4BWAYhf0RKaAEMRbDB794Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HG81V/jHMo5hohlyeSmx0qsEd2LsJriKCmlylktgIAA=;
	b=sM/Ve0iFNw4ZN1DRXyUlVhSUi//IefXpzJsDCIC0KgzoOd0G5MmV1E6lFl0uR62OmyQc
	 FsES4gMVyW/n5vbMLs6ECYOg3RolNeI4V6R8iJ1fqvii2YiPJVAG59/FEdhzVMF0bqBZx
	 GdWEeXtz/DTqmMgiw89D1aqKOeglVxAtpyCDXBRzsLIv1F3vSAvgTIl3C8uEyU5+FpNyZ
	 y9Qs1nPsvrgr0jRohrLaRltlpIG69kWpLrxCIHxkZlnI0GwuHhainj0kucIZzv/LQSD9V
	 UEPUSWUAXtxQXKFsjNSyA4W4GWy4ibPW5+Rrj9JKQcv2nlrx3woh99ckUubbsp5fg+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hl3zkpNz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D44606A31A;
	Fri, 11 Dec 2026 17:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hl3zkpNz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 816111F01563;
	Fri, 11 Dec 2026 17:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011270;
	bh=HG81V/jHMo5hohlyeSmx0qsEd2LsJriKCmlylktgIAA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hl3zkpNzxoSvjmw+AQ3dM+D7nhwOIlqdJn6uENozT2haILQabtsAcT+ppSrugQL0P
	 YoC1Dst1sCYsoBRDrYphaMW1oWD1Ike7rYyAeIgI9Og07BLOTokfvFPor0wwc7U1uK
	 1FBu7PTRJfpNIXXcs8iHnS6Dy/ddaBImuG8IZZxA+Zn3l5xkoYCmk48tMO9WLGnkTF
	 rVxwvjljuJcA2Mayg54bkzaGLQHFt5yH96S2lWkGa2qvrwCwR3x1Z2O9oeQlfrfXis
	 b4RepEj4Q8jW5fiWC4DBfcDSeDNIJebGE0liBnBsDu663FaYEjkx/iFXiopmKpEtC1
	 aChzqTyLeYToA==
Message-ID: <sashiko-outbox-264171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] pinctrl: Add MStar/SigmaStar pin controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211171601.2032235-3-angelo.compagnucci@gmail.com>
References: <20261211171601.2032235-1-angelo.compagnucci@gmail.com>
 <20261211171601.2032235-3-angelo.compagnucci@gmail.com>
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
Date: Fri, 11 Dec 2026 17:47:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pinctrl: msc313: msc313_set_mux() does not clear conflicting
  mode fields
- [Medium] pinctrl: msc313: missing strict flag in msc313_pmx_ops
--

commit eb2b1d4f47bc43f4cf281e9f951eb21871ce5871
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

pinctrl: Add MStar/SigmaStar pin controller driver

This commit adds a pinmux driver for the CHIPTOP block on MStar and SigmaSt=
ar
ARMv7 SoCs, with initial support for the SSD201 and SSD202D.

> diff --git a/drivers/pinctrl/pinctrl-msc313.c b/drivers/pinctrl/pinctrl-m=
sc313.c
> new file mode 100644
> index 0000000000000..e788e49a86517
> --- /dev/null
> +++ b/drivers/pinctrl/pinctrl-msc313.c

[ ... ]

> +static int msc313_set_mux(struct pinctrl_dev *pctldev,
> +			  unsigned int func_selector,
> +			  unsigned int group_selector)
> +{
> +	struct msc313_pinctrl *pctl =3D pinctrl_dev_get_drvdata(pctldev);
> +	const struct msc313_function *func =3D &pctl->data->functions[func_sele=
ctor];
> +	const struct msc313_group *group =3D &pctl->data->groups[group_selector=
];
> +	u16 val;
> +
> +	guard(spinlock_irqsave)(&pctl->lock);
> +
> +	val =3D readw(pctl->base + func->reg);
> +	val &=3D ~func->mask;
> +	val |=3D (group->mode << __ffs(func->mask)) & func->mask;
> +	writew(val, pctl->base + func->reg);
> +
> +	return 0;
> +}

[Severity: Medium]
Does msc313_set_mux() leave conflicting peripheral mode fields enabled on
shared pads?

Peripherals that share physical pads (for example fuart_mode1, spi0_mode4,
and ej_mode1 on the fuart pads) are controlled by independent CHIPTOP mode
fields across separate registers.

Because msc313_pinctrl_probe() leaves bootloader-configured mode fields
untouched and nothing in the driver ever clears a mode field to 0, taking
over pads from the bootloader or from an unbound driver leaves both mode
fields non-zero.

A lingering higher-priority peripheral can then keep control of the shared
pads and silently prevent the newly selected peripheral from working.
Under pctl->lock, msc313_set_mux() could inspect the other functions'
current hardware modes and clear any overlapping mode field to 0.

> +static const struct pinmux_ops msc313_pmx_ops =3D {
> +	.get_functions_count =3D msc313_get_functions_count,
> +	.get_function_name =3D msc313_get_function_name,
> +	.get_function_groups =3D msc313_get_function_groups,
> +	.set_mux =3D msc313_set_mux,
> +};

[Severity: Medium]
Should msc313_pmx_ops set .strict =3D true?

CHIPTOP routes a pad exclusively to either a peripheral or the GPIO
controller, and gpio-msc313 already delegates requests to pinctrl via
gpiochip_generic_request().

Without .strict =3D true, pin_request() skips the mux_usecount conflict
check for GPIO requests, allowing a GPIO consumer to claim a pad already
muxed to a peripheral where GPIO operations will silently have no effect.

It also causes pinmux_can_be_used_for_gpio() to always return true, so
gpiolib-cdev will not mark peripheral-claimed pins with
GPIO_V2_LINE_FLAG_USED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211171601.2032=
235-1-angelo.compagnucci@gmail.com?part=3D2
