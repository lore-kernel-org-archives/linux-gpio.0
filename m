Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255050;
	b=xAlt7nEuw7OQWZwmFdsK9k9eKMifLrejPdWA5XamgHQNtsa21pRmS1oTArkJgIaIChyS
	 xPGe/le/T2XfRBdbFMO53oyWeMpNUtzArWvu2oxgqO6nSGAygvNV6/Mjh+umI3bH3mA2F
	 l3yfWsVioxHudnEpsmoOYqziJ4ZJim5wqJpl6k0Tda9XmyosoZKKswXU1C+5cOrOSOclb
	 n4LbICh/uBow08SDfZVx4v0IyXS6kJ9js/Pps6iiwq2A0YPOcfnLjfX+B8i4W2EhLIINY
	 OdSwOb1Xr+QfvHy6N3ZdEdqvfLa2tgCxyrDmLS7qse7b1e7pzU4MY91SI4p3Wb8IKQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255050;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vngCRAIqufpRNrKY4YLYQ/lvFdxZsEk1FYsSfBMu+Aw=;
	b=Fkyu7WOnNaDAGRaF4rSEnS6E3103yBJvjQYpGANq8GGmfYPToBnquGrt8JqAIs6mZJzE
	 usCSJeYb6M1J9xGLwacJdZcbDQcaOAyJJMs3yVl1FVEpOKJR21IyGy7RsljBumkUdHwOO
	 DT4USYJzSkbFJsnRnWMmKG2ZsAMHSrk0qsaMoqI35AFWaRU0nj/KXxNC5a1JJwrcRpPg6
	 RVSzhkVgCzmPRH+jHFgvrz1r3jAzdxV4i1TZxNpI3LHxDUy50iAx3IYddperrK+zUBh+n
	 oCo1XOMbov0QYGBi/gjkn1jmVLDv48DRpxg96ZmsulujaWHuspiMMstEzTvjwL5+AZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EENIhQ0j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B793606A31D;
	Mon, 14 Dec 2026 13:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EENIhQ0j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8AE81F01563;
	Mon, 14 Dec 2026 13:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255049;
	bh=vngCRAIqufpRNrKY4YLYQ/lvFdxZsEk1FYsSfBMu+Aw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EENIhQ0jAZ8zFb0A2mhs5PrVMNVXnVcrddaGbdjhNcJixDARiWNzfVNYrGHB0qMLo
	 stbZo2HVqS3nskRNYNUNMHeSUnPruXMflRtx4Azqa882y2sWCbSS4QGcbh1c93IVUP
	 7F2jLYpTwG8g02JgiWNUQsYhoFlMSX7T4ObkMnCPND5FuSgu+icjoC0vSVJV0JSEPO
	 ckVMzmYHo8yYlq2rtPf7BbDDlBsUCOXiv8IOkZzODPGz6b+jhR24NcZQTH4PD3rQ6y
	 gUFA0jHuViE5hAyffXBIeyFKhQX/tW5seDDVY/MZ+LrfUxV3UrY0f4+h/TTISCeSY7
	 ZSk5khoskoBfQ==
Message-ID: <sashiko-outbox-268597@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] pinctrl: qcom: lpass-lpi: Restore pin configuration
 after LPASS power collapse
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, linux-sound@vger.kernel.org
In-Reply-To: <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
 <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 13:30:49 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] pinctrl: qcom: lpi_pinctrl_restore() clobbers shared slew
  registers
- [Medium] pinctrl: qcom: lpi_pinctrl_lost_context() ignores slew-rate
  registers
- [Medium] pinctrl: qcom: lpi_gpio_set_mux() misses value_shadow for
  high outputs
- [Medium] pinctrl: qcom: mutex_destroy() runs before devm runtime PM
  disable
- [Low] pinctrl: qcom: missing mutex_destroy() on error in
  lpi_pinctrl_probe()
--

commit 0d550a52e4dc3b874a337b91e2d68a418ac03f90
Author: Shawn Guo <shengchao.guo@oss.qualcomm.com>

pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power colla=
pse

This commit caches the values written to the LPASS LPI pin configuration,
output value, and slew rate registers and restores them in the runtime
resume callback when the hardware configuration no longer matches.

> diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/q=
com/pinctrl-lpass-lpi.c
> index d855fa3bb3a6a..51783ee808309 100644
> --- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
> +++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c

[ ... ]

> @@ -619,6 +653,9 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
>  	if (ret < 0 && ret !=3D -ENODEV)
>  		return ret;
> =20
> +	/* Taken by the runtime resume callback */
> +	mutex_init(&pctrl->lock);
> +
>  	pm_runtime_set_autosuspend_delay(dev, 100);
>  	pm_runtime_use_autosuspend(dev);
>  	ret =3D devm_pm_runtime_enable(dev);

[Severity: Low]
Does this skip mutex_destroy(&pctrl->lock) if devm_pm_runtime_enable()
fails?  The error check right below returns directly instead of jumping to
err_pinctrl, leaving pctrl->lock un-destroyed under CONFIG_DEBUG_MUTEXES.

[ ... ]

> @@ -679,9 +714,67 @@ void lpi_pinctrl_remove(struct platform_device *pdev)
>  }
>  EXPORT_SYMBOL_GPL(lpi_pinctrl_remove);
> =20
> +/* The bits lpi_gpio_set_mux() and lpi_config_set() program */
> +#define LPI_GPIO_CFG_MASK	(LPI_GPIO_PULL_MASK | LPI_GPIO_FUNCTION_MASK |=
 \
> +				 LPI_GPIO_OUT_STRENGTH_MASK | LPI_GPIO_OE_MASK)
> +
> +static bool lpi_pinctrl_lost_context(struct lpi_pinctrl *pctrl)
> +{
> +	unsigned int pin;
> +	u32 val;
> +
> +	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins) {
> +		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_CFG_REG, &val);
> +		if ((val ^ pctrl->cfg_shadow[pin]) & LPI_GPIO_CFG_MASK)
> +			return true;
> +	}
> +
> +	return false;
> +}

[Severity: Medium]
Can lpi_pinctrl_lost_context() miss lost slew-rate configuration after a
power collapse?

LPI_GPIO_CFG_MASK only covers bits 9:0, which excludes the per-pin slew
bits on LPI_FLAG_SLEW_RATE_SAME_REG variants (bits 12:11 on SM8650), and
this function never checks LPI_SLEW_RATE_CTL_REG or LPI_SPARE_1_REG.

If the programmed pins have bits 9:0 matching their reset state while using
a non-default slew rate, or if power collapse happens between
lpi_config_set_slew_rate() and the register write in lpi_config_set(),
restore is skipped and the next read-modify-write overwrites the shadow
with the reset slew rate.

> +static void lpi_pinctrl_restore(struct lpi_pinctrl *pctrl)
> +{
> +	unsigned int pin;
> +
> +	/* As in lpi_config_set(), set the output value before enabling OE */
> +	for_each_set_bit(pin, pctrl->value_valid, pctrl->data->npins)
> +		iowrite32(pctrl->value_shadow[pin],
> +			  lpi_gpio_reg(pctrl, pin, LPI_GPIO_VALUE_REG));
> +
> +	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins)
> +		iowrite32(pctrl->cfg_shadow[pin],
> +			  lpi_gpio_reg(pctrl, pin, LPI_GPIO_CFG_REG));

[Severity: Medium]
Can this drive a firmware-configured high output pin low after power
collapse?

In lpi_gpio_set_mux(), when a pin with LPI_GPIO_OE_MASK already set is
first muxed to GPIO_FUNC, lpi_gpio_write_reg() is only called for
LPI_GPIO_VALUE_REG if the input and output bits disagree.  If the pin is
already driving high (both IN and OUT set), value_valid stays clear while
cfg_shadow records OE=3D1.

After power collapse resets both registers, lpi_pinctrl_restore() skips
LPI_GPIO_VALUE_REG and writes cfg_shadow with OE=3D1, actively driving the
pin low.  Recording io_val in value_shadow and value_valid inside
lpi_gpio_set_mux() would avoid this.

> +	if (pctrl->slew_valid)
> +		iowrite32(pctrl->slew_shadow,
> +			  pctrl->slew_base + LPI_SLEW_RATE_CTL_REG);
> +	if (pctrl->spare_1_valid)
> +		iowrite32(pctrl->spare_1_shadow,
> +			  pctrl->slew_base + LPI_SPARE_1_REG);
> +}

[Severity: Medium]
Can these raw iowrite32() calls clobber unowned bits in the shared slew
registers?

On variants with separate slew registers, LPI_SLEW_RATE_CTL_REG packs
multiple pins into one 32-bit register and LPI_SPARE_1_REG on SM6350 only
assigns bits 1:0 to Linux-controlled gpio14.  lpi_config_set_slew_rate()
stores the full 32-bit value, so writing it back unmasked overwrites any
bits updated by ADSP firmware after a restart before Linux resumes.

Tracking a bitmask of Linux-configured slew fields and doing a masked
read-modify-write in lpi_pinctrl_restore() would preserve unowned bits.

> +static int lpi_pinctrl_runtime_resume(struct device *dev)
> +{
> +	struct lpi_pinctrl *pctrl =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	ret =3D pm_clk_resume(dev);
> +	if (ret)
> +		return ret;
> +
> +	guard(mutex)(&pctrl->lock);
> +
> +	if (lpi_pinctrl_lost_context(pctrl)) {
> +		dev_info(dev, "lost pin configuration while suspended, restoring\n");
> +		lpi_pinctrl_restore(pctrl);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can lpi_pinctrl_runtime_resume() acquire pctrl->lock after it has been
destroyed?

Both lpi_pinctrl_remove() and the err_pinctrl path in lpi_pinctrl_probe()
call mutex_destroy(&pctrl->lock) before device_unbind_cleanup() runs
devres teardown to disable runtime PM:

__device_release_driver()
  device_remove() -> lpi_pinctrl_remove()
    mutex_destroy(&pctrl->lock)
  device_unbind_cleanup() -> devres_release_all()
    pm_runtime_disable_action() -> __pm_runtime_disable()
      rpm_resume() -> lpi_pinctrl_runtime_resume()
        guard(mutex)(&pctrl->lock)  <-- locks destroyed mutex

If an RPM_REQ_RESUME is pending when __pm_runtime_disable() runs (or a
sysfs power/control write races before teardown), the resume callback
locks an already-destroyed mutex.  Using devm_mutex_init() before
devm_pm_runtime_enable() and dropping the manual mutex_destroy() calls
keeps the lock alive until runtime PM, pinctrl, and gpiochip teardown
finish.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214131721.5283=
7-1-shengchao.guo@oss.qualcomm.com?part=3D1
