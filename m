Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268711;
	b=ZDbiAQBXQuyqocnnrPZjGgcCJyAXNZ2EPoKJIRfHkyIP83yofqmgw1ncVphm94aBYEzW
	 jUWq6cNr/Qlm6WisgGvAB1gZ593nRkY0Cm59xlWKK/XXaj8RMtLagQOQhzT0qzFT5yLm0
	 cxVOhrXdEKsEnfJHbx2fW9IK3veoJcNVGXVr279uNzsTnFI2zqYgZ7El0iB2ExoJAY5rG
	 F8K8897/sN1nU7/bsCJUIm/VJMSaVD4bJOUn0i+z0Dj2onInLgHut2IQJjcxnMcURHBel
	 HCLTbwSSAwKb5+a6LlKNbGQW7/E1kcuutdxomevGToGH8HkJ93bWsxzoFJx496seIeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268711;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ar0QBkxhGcNL7bLcLz/X+YrbPOr/90xrlDHFbeRn5OM=;
	b=FbhWSCzUdpoSyPlbzOEZamw7+gIXfNmmo7oZSxs4A+tbqhlhFHHXPRH4LDyS8OpqbOkF
	 VTujEXwfhbs8rDUP/kFbJv8n9WAIdYr3Db7lWD4idLOJcogBmeP0oPUknUsakEMTe3tnT
	 Ek7yz/I7IadEzNGhG05OOMnR78n2G3on2SBDw1qsQHoQZSL98fJcEdOad+D6mzSu1++pr
	 2k3IefTm2oSHu/bE0Acd9kPyDdJg55CvXtLwOP1XWzGDYpLOHq1H5UTPLL8RqxsUe1IFK
	 Rx5Xf05ObY9y5MUkVVFAVP2kLm3ZThc1/uewPIOUAsoqGBJqup4MlHtsF3Hue6YI4DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYauEJj3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7AD606A31D;
	Mon, 14 Dec 2026 17:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYauEJj3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF7071F00936;
	Mon, 14 Dec 2026 17:18:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268711;
	bh=ar0QBkxhGcNL7bLcLz/X+YrbPOr/90xrlDHFbeRn5OM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WYauEJj31HTVF5YBK+AdqEH91qmV2petHIUFo+YqGjL2+7JF+1z+OIR/M+kaBFcKR
	 MF8818XT+Ltt2pEbP2DbYMi7Ljy65pYTiPKoqe86Kd/OgDnekZiowlFWqS4G/1XrIY
	 pY7SUG5ukS8Mk3SlTzTiUlmGteNgdGPZIvzCrFdJCNaa6dOIOOXgIlKB95fccOx45M
	 RfwpDNmGpUCUE6TuboX6Tb7gKKE0Ee8T+RINKZG4U6CI1Y7OLCn4xrS7VY+RUI4DXz
	 8xwU602aheN3vM9S5dzH9J1dxzPldGN4Zp6sVwITsksJ+pVsryQywJL0ztnSwscinw
	 IfvOPLSmJFBZQ==
Message-ID: <sashiko-outbox-269134@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias
 configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214170603.121255-5-gianfranco.mariotti94@gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
 <20261214170603.121255-5-gianfranco.mariotti94@gmail.com>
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
Date: Mon, 14 Dec 2026 17:18:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: fxl6408: unprimed pull registers split-restore or lose
  bias on resume
- [Medium] gpio: fxl6408: unlocked two-register pull update races on
  same GPIO line
--

commit 81b7350ff6bea8f5383dbdb9b1cd421e927f0b7d
Author: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

gpio: fxl6408: Add pull-up and pull-down bias configuration

This commit exposes the pull-enable and pull-up selection registers in
the regmap access tables and adds a gpio-regmap .set_config callback to
configure pull-up, pull-down, and bias disable on FXL6408 pins.

> diff --git a/drivers/gpio/gpio-fxl6408.c b/drivers/gpio/gpio-fxl6408.c
> index 7a5b078c395b7..05fb0a0d1eade 100644
> --- a/drivers/gpio/gpio-fxl6408.c
> +++ b/drivers/gpio/gpio-fxl6408.c

[ ... ]

> @@ -95,6 +107,38 @@ static const struct regmap_config regmap =3D {
>  	.cache_type =3D REGCACHE_MAPLE,
>  };
> =20
> +static int fxl6408_gpio_set_config(struct gpio_regmap *gpio,
> +				   struct gpio_chip *chip,
> +				   unsigned int offset, unsigned long config)
> +{
> +	struct regmap *regmap =3D gpio_regmap_get_drvdata(gpio);
> +	unsigned int mask =3D BIT(offset);
> +	unsigned int enable =3D 0, pullup =3D 0;
> +	int ret;
> +
> +	switch (pinconf_to_config_param(config)) {
> +	case PIN_CONFIG_BIAS_DISABLE:
> +		break;
> +	case PIN_CONFIG_BIAS_PULL_UP:
> +		enable =3D mask;
> +		pullup =3D mask;
> +		break;
> +	case PIN_CONFIG_BIAS_PULL_DOWN:
> +		enable =3D mask;
> +		break;
> +	default:
> +		return -ENOTSUPP;
> +	}
> +
> +	if (enable) {
> +		ret =3D regmap_update_bits(regmap, FXL6408_REG_PULL_UP, mask, pullup);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return regmap_update_bits(regmap, FXL6408_REG_PULL_ENABLE, mask, enable=
);
> +}

[Severity: Medium]
Can skipping FXL6408_REG_PULL_UP here cause resume to flip a pin's pull
polarity after suspend?

Because regmap uses REGCACHE_MAPLE without reg_defaults, registers enter
the cache only when accessed.  fxl6408_probe() primes FXL6408_REG_OUTPUT
with regmap_read() to preserve bootloader state across fxl6408_resume(),
but neither pull register is primed.

If a bootloader set a pull-up on pin A and Linux disables bias on pin B,
only FXL6408_REG_PULL_ENABLE is cached.  On resume after a reset,
regcache_sync() restores it while FXL6408_REG_PULL_UP stays at its reset
value of 0, flipping pin A to pull-down.

Even if fxl6408_gpio_set_config() is never called, bootloader pull
settings are lost across resume.  Priming both FXL6408_REG_PULL_ENABLE
and FXL6408_REG_PULL_UP with regmap_read() in fxl6408_probe() would
avoid both cases.

[Severity: Medium]
Can concurrent .set_config calls on the same pin race between the two
regmap_update_bits() calls and leave the pin in a mismatched pull state?

regmap_update_bits() releases the regmap lock between calls, and
gpio_do_set_config() and linehandle_set_config() hold only an SRCU read
lock.  Two concurrent GPIOHANDLE_SET_CONFIG_IOCTL calls on the same line
can interleave across the I2C transfers:

CPU0                              CPU1
set_config(..., PULL_UP)
  update_bits(PULL_UP, 1)
                                  set_config(..., PULL_DOWN)
                                    update_bits(PULL_UP, 0)
                                    update_bits(PULL_ENABLE, 1)
                                  set_config(..., BIAS_DISABLE)
                                    update_bits(PULL_ENABLE, 0)
  update_bits(PULL_ENABLE, 1)  <-- pull-down left enabled

Both hardware and regcache end up with pull-down enabled, matching
neither CPU0's pull-up request nor CPU1's final bias-disable state.
Serializing the two updates with a driver mutex would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214170603.1212=
55-1-gianfranco.mariotti94@gmail.com?part=3D4
