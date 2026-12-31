Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705262;
	b=gNa3Z1KOpfdDlZTb1ZXXPSmXZlf5AddP7z2HC0BvsBv1R5laDKdCTrk/ub8cxWdl/YgJ
	 6lChNU8Jtonw0RIDXdDfIgTZc/+8XLUF4EdlLoy73IXDy2nAxUPME7CoXHGujxRRLa+WL
	 4QVyySdCo8dTmgHMoJqXD3CeDI+CycIkm0CBHPlqVec0hH2HZTE0yTUZ0rCUTPZ3YNA+8
	 WndNoTSvG4k9Wxg7DDb8yiY/ROGw+WLHS0c0qF0yvy0Ld028hCi8jxR4c/rEfixRjmz6c
	 1VKekBltnTe+u/6yBgn5rfVDhKdFBjl1gEFVwJeUGbultg5NFAxDpncWVrd81EWkpVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705262;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MhP5HjBQx+VYtMTB+XGVlKtpmVw5aS1MM3+eal69dJo=;
	b=Az7Dlz2kpQlaqbi6W598sATk36z5RgYtohWwGxOmjQJWIKBtVUWNRmKDDGNtVwZVGOX/
	 zckrTEBx3w4A3WbVH8s8UDi9IU3zGgaaXDrPp0Lkau9MmZj8vpXmbmyke9RjsCoBj0/Zv
	 H0DRRoZmSgDRHRemjxvEI3sbTvo4ZEsiA5E+im7772qRij0hzD0xqG+DhYRfZnxBYckYp
	 5XkeCorimoD6dYSclSCW1PIVfh8B23tgDTgkH+4PJ6/+U/AV6A05zqlaJzWwRFz4rT9I4
	 FkLZXP8fk6LyttRiA4DjdO4Nle6ba1ewEWe68BCaJDijbuE+s6Zqi2a54lqjakuSr0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFpSdFoh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B373C606A69C;
	Thu, 31 Dec 2026 08:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFpSdFoh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 530FE1F02821;
	Thu, 31 Dec 2026 08:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705262;
	bh=MhP5HjBQx+VYtMTB+XGVlKtpmVw5aS1MM3+eal69dJo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NFpSdFohyTJryutLEm7Prq7zug9jJMlbdXbmQ62C3gJrs+FbJH/YOYgyNJ3HZIukN
	 i0MOQ2vJhKpxzqN57O2sIxsSDimLNdS6hmDdnQ22JY30klWj5NPNWoeaStpVDafY26
	 ApFBl8s9Gl1ZnuFK4rZA3nsEcCYQalLUlbAKI6zb3BvwF0HwnUEBbBGj98jeeIM9PZ
	 DmFue2j24CIhUU5BaTOLAuplyPFeWZNmxA2ha+R9W58T57ykVt2KSlvn2hya2TOwsP
	 COnbAPNh5qo8SRAeZUfyv14vjMaiyHTkZkmboLAkdec89uugThD3CNKtcD2eFw1w2m
	 72iQv3+9hgVOg==
Message-ID: <sashiko-outbox-293715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] pinctrl: qcom: lpass-lpi: Restore pin
 configuration after LPASS power collapse
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261231080520.2256719-4-shengchao.guo@oss.qualcomm.com>
References: <20261231080520.2256719-1-shengchao.guo@oss.qualcomm.com>
 <20261231080520.2256719-4-shengchao.guo@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 08:21:01 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] pinctrl: qcom: lpass-lpi: lost output values missed and
  glitched in set_mux()
- [Medium] pinctrl: qcom: lpass-lpi: lpi_gpio_set_mux() clobbers
  existing value_shadow
- [Medium] pinctrl: qcom: lpass-lpi: SSR restore races other listeners
  and GLINK start
- [Medium] pinctrl: qcom: lpass-lpi: AB-BA lock order holding lock in
  runtime_suspend()
- [Low] pinctrl: qcom: lpass-lpi: slew shadow state not rolled back on
  config error
--

commit 6ea84b86c0675f70864712418e00a77f080c1767
Author: Shawn Guo <shengchao.guo@oss.qualcomm.com>

pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power colla=
pse

This commit caches programmed LPASS LPI pin configuration, output value, and
slew rate registers and restores them on runtime resume or LPASS SSR
notifications after power collapse.

> diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/q=
com/pinctrl-lpass-lpi.c
> index f4237cc357a57..746fc02e1f197 100644
> --- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
> +++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c

[ ... ]

> @@ -188,7 +233,7 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctld=
ev, unsigned int function,
>  		return ret;
> =20
>  	guard(mutex)(&pctrl->lock);
> -	lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_CFG_REG, &val);
> +	val =3D lpi_gpio_get_cfg(pctrl, pin);
> =20
>  	/*
>  	 * If this is the first time muxing to GPIO and the direction is
> @@ -200,16 +245,18 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pct=
ldev, unsigned int function,
>  	    !test_and_set_bit(group, pctrl->ever_gpio)) {
>  		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_VALUE_REG, &io_val);
> =20
> -		if (io_val & LPI_GPIO_VALUE_IN_MASK) {
> -			if (!(io_val & LPI_GPIO_VALUE_OUT_MASK))
> -				lpi_gpio_write_reg(pctrl, pin,
> -						   LPI_GPIO_VALUE_REG,
> -						   io_val | LPI_GPIO_VALUE_OUT_MASK);
> +		if (io_val & LPI_GPIO_VALUE_IN_MASK)
> +			out_val =3D io_val | LPI_GPIO_VALUE_OUT_MASK;
> +		else
> +			out_val =3D io_val & ~LPI_GPIO_VALUE_OUT_MASK;
> +
> +		if (out_val !=3D io_val) {
> +			lpi_gpio_write_reg(pctrl, pin, LPI_GPIO_VALUE_REG,
> +					   out_val);
>  		} else {
> -			if (io_val & LPI_GPIO_VALUE_OUT_MASK)
> -				lpi_gpio_write_reg(pctrl, pin,
> -						   LPI_GPIO_VALUE_REG,
> -						   io_val & ~LPI_GPIO_VALUE_OUT_MASK);
> +			/* Not written, but needed to restore the pin */
> +			pctrl->value_shadow[pin] =3D out_val;
> +			__set_bit(pin, pctrl->value_valid);
>  		}
>  	}

[Severity: Medium]
Can this overwrite an already valid value_shadow[pin] with 0 after an LPASS
power collapse?

Because lpi_gpio_pinmux_ops does not implement gpio_request_enable, gpiolib
output setup (gpiod_direction_output() -> lpi_config_set()) sets cfg_shadow,
value_shadow, cfg_valid, and value_valid without setting ever_gpio.  If LPA=
SS
power collapses and resets LPI_GPIO_VALUE_REG to 0, a first lpi_gpio_set_mu=
x()
to GPIO before restore reads val from cfg_shadow with LPI_GPIO_OE_MASK set,
reads 0 from hardware LPI_GPIO_VALUE_REG, and overwrites value_shadow[pin]
with 0.

Even when lpi_pinctrl_restore() runs later, the pin is then restored low
instead of high.  Checking !test_bit(pin, pctrl->value_valid) before sampli=
ng
hardware LPI_GPIO_VALUE_REG would avoid clobbering the saved output value.

[ ... ]

> @@ -320,12 +367,38 @@ static int lpi_config_set_slew_rate(struct lpi_pinc=
trl *pctrl,
>  	if (ret < 0)
>  		return ret;
> =20
> +	field =3D LPI_SLEW_RATE_MASK << slew_offset;
> +
>  	mutex_lock(&pctrl->lock);
> =20
> -	sval =3D ioread32(reg);
> -	sval &=3D ~(LPI_SLEW_RATE_MASK << slew_offset);
> -	sval |=3D slew << slew_offset;
> -	iowrite32(sval, reg);
> +	if (pctrl->data->flags & LPI_FLAG_SLEW_RATE_SAME_REG) {
> +		if (reg =3D=3D lpi_gpio_reg(pctrl, group, LPI_GPIO_CFG_REG)) {
> +			sval =3D lpi_gpio_get_cfg(pctrl, group);
> +			sval =3D (sval & ~field) | (slew << slew_offset);
> +			iowrite32(sval, reg);
> +			pctrl->cfg_shadow[group] =3D sval;
> +			__set_bit(group, pctrl->cfg_valid);
> +		} else {
> +			sval =3D ioread32(reg);
> +			sval =3D (sval & ~field) | (slew << slew_offset);
> +			iowrite32(sval, reg);
> +		}
> +	} else {
> +		u32 *shadow =3D g->slew_base_spare_1 ? &pctrl->spare_1_shadow :
> +						     &pctrl->slew_shadow;
> +		u32 *mask =3D g->slew_base_spare_1 ? &pctrl->spare_1_mask :
> +						   &pctrl->slew_mask;
> +
> +		/* Keep the fields set here even if the register was reset */
> +		sval =3D ioread32(reg);
> +		sval =3D (sval & ~*mask) | (*shadow & *mask);
> +		sval =3D (sval & ~field) | (slew << slew_offset);
> +		iowrite32(sval, reg);
> +
> +		/* Only this pin's field, the others may not be set here */
> +		*shadow =3D (*shadow & ~field) | (slew << slew_offset);
> +		*mask |=3D field;
> +	}
> =20
>  	mutex_unlock(&pctrl->lock);

[Severity: Low]
Should these shadow updates wait until lpi_config_set() finishes validating
configs[] and acquires the runtime PM reference?

lpi_config_set() calls lpi_config_set_slew_rate() inside its parsing loop, =
so
if a later entry in configs[] returns -EINVAL or pm_runtime_resume_and_get()
fails, the mutated cfg_shadow/cfg_valid or slew_shadow/slew_mask state is
left behind and re-applied on future resumes and ADSP restarts.  Deferring
the slew-rate update until after validation and runtime PM resume avoids
partial shadow updates.

[ ... ]

> @@ -698,31 +782,31 @@ int lpi_pinctrl_probe(struct platform_device *pdev)

[ ... ]

> +	pctrl->ssr_nb.notifier_call =3D lpi_pinctrl_ssr_notify;
> +	pctrl->ssr_cookie =3D qcom_register_ssr_notifier("lpass", &pctrl->ssr_n=
b);
> +	if (IS_ERR(pctrl->ssr_cookie)) {
> +		dev_warn(dev, "failed to register for audio DSP restarts: %ld\n",
> +			 PTR_ERR(pctrl->ssr_cookie));
> +		pctrl->ssr_cookie =3D NULL;
> +	}

[Severity: Medium]
Can other LPASS SSR listeners and GLINK consumers run before
lpi_pinctrl_ssr_notify() restores the pins?

pctrl->ssr_nb.priority is left at 0.  When lpass_tlmm defers probe for
q6prmcc or q6afecc clocks, earlier-probed priority-0 listeners such as
drivers/slimbus/qcom-ngd-ctrl.c:qcom_slim_ngd_ctrl_probe() run before
lpi_pinctrl_ssr_notify() on QCOM_SSR_AFTER_POWERUP.  Setting a higher
priority such as INT_MAX on pctrl->ssr_nb would order it ahead of other
listeners.

In addition, drivers/remoteproc/qcom_q6v5_pas.c:qcom_pas_probe() registers
glink_subdev before ssr_subdev, so rproc_start_subdevices() brings up GLINK
before QCOM_SSR_AFTER_POWERUP fires:

CPU0                              CPU1
rproc_start_subdevices()
  glink_subdev->start()
                                  audio consumer wakes via GLINK
                                    accesses LPI peripheral  <-- reset pins
  ssr_subdev->start()
    lpi_pinctrl_ssr_notify()
      lpi_pinctrl_check_restore()

Because lpi_pinctrl_hold() keeps the pin controller runtime active, consumer
device links do not trigger lpi_pinctrl_runtime_resume(), so consumers can
access peripherals while the pins are still in their reset state.

[ ... ]

> @@ -731,16 +815,167 @@ void lpi_pinctrl_remove(struct platform_device *pd=
ev)

[ ... ]

> +static bool lpi_pinctrl_lost_context(struct lpi_pinctrl *pctrl)
> +{
> +	unsigned int pin;
> +	u32 val;
> +
> +	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins) {
> +		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_CFG_REG, &val);
> +		if ((val ^ pctrl->cfg_shadow[pin]) & lpi_gpio_cfg_mask(pctrl, pin))
> +			return true;
> +	}
> +
> +	return lpi_slew_lost(pctrl, LPI_SLEW_RATE_CTL_REG, pctrl->slew_shadow,
> +			     pctrl->slew_mask) ||
> +	       lpi_slew_lost(pctrl, LPI_SPARE_1_REG, pctrl->spare_1_shadow,
> +			     pctrl->spare_1_mask);
> +}

[Severity: Medium]
Can lpi_pinctrl_lost_context() miss a reset LPI_GPIO_VALUE_REG after a mux
update on an output-high pin?

After LPASS power collapse resets both LPI_GPIO_CFG_REG and LPI_GPIO_VALUE_=
REG
to 0, an lpi_gpio_set_mux() call on a runtime-active output-high pin (with
ever_gpio already set) fetches cfg_shadow[pin] with LPI_GPIO_OE_MASK enabled
and writes it to LPI_GPIO_CFG_REG without restoring LPI_GPIO_VALUE_REG firs=
t.
That immediately drives a low glitch on the pin (such as an active-low
amplifier reset line).

Because LPI_GPIO_CFG_REG now matches cfg_shadow[pin] and
lpi_pinctrl_lost_context() never compares value_valid pins against
LPI_GPIO_VALUE_REG, a subsequent lpi_pinctrl_check_restore() skips
lpi_pinctrl_restore() and leaves the output stuck low.

[ ... ]

> +static int lpi_pinctrl_runtime_suspend(struct device *dev)
> +{
> +	struct lpi_pinctrl *pctrl =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	/* Not while lpi_pinctrl_ssr_notify() accesses the registers */
> +	guard(mutex)(&pctrl->lock);
> +
> +	ret =3D pm_clk_suspend(dev);
> +	if (!ret)
> +		pctrl->clocks_on =3D false;
> +
> +	return ret;
> +}

[Severity: Medium]
Can holding pctrl->lock across pm_clk_suspend() cause an ABBA deadlock with
the clock framework's prepare_lock?

LPASS LPI vote clocks (clk_vote_q6dsp_ops) only implement prepare and
unprepare, so pm_clk_suspend() -> __pm_clk_disable() calls
clk_disable_unprepare() and takes prepare_lock while holding pctrl->lock.
Because this driver registers a sleeping gpio_chip, any sleeping GPIO clock
provider (drivers/clk/clk-gpio.c:clk_sleeping_gpio_gate_prepare()) wired to
an LPASS LPI GPIO acquires these locks in the reverse order:

CPU0                              CPU1
----                              ----
lock(&pctrl->lock)
                                  lock(&prepare_lock)
lock(&prepare_lock)
                                  lock(&pctrl->lock)

 *** DEADLOCK ***

CPU0: lpi_pinctrl_runtime_suspend() -> pm_clk_suspend() ->
      clk_disable_unprepare()
CPU1: clk_prepare() -> clk_sleeping_gpio_gate_prepare() ->
      gpiod_set_value_cansleep() -> lpi_config_set()

Matching lpi_pinctrl_runtime_resume(), clearing pctrl->clocks_on =3D false
under scoped_guard(mutex, &pctrl->lock) before calling pm_clk_suspend() (and
restoring it on error) avoids holding pctrl->lock across clock operations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231080520.2256=
719-1-shengchao.guo@oss.qualcomm.com?part=3D3
