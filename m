Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428042;
	b=Vsv/BcA4c055Vg+bHndh2iGkfAQ4LzbLh2ze9xplxzVcXWPAn687XJLHsuTaHokIT7FR
	 WOim2dfVxc/IZeuPfNHK8XRmQ10QQNwkZ468UkN3K3FvZfVVKTzQHW5ZG2fbc1CqpX2zB
	 w7Eg1JrxgCRnSnZ2NwyNZRMwO9aPXrSp4Ca922qgscgN36J6Ww791YqXNmaXlwRbvVYjw
	 xCEPEJSkyLwPmimjdA6N+caCRAY6tfA2XFNuI4AkiAFI8fVoFXvP6arZru2ok0QLCH1Ag
	 Hjz9wUITfxNd4J/hm4qU9MheSmmFYVtOA5nbV5csJOzj7EfcOakvQ15dLzdqUjP0/vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428042;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dJvSnHX4/g4W/V0LW//q35/3FioWaqyDdcoNR4y1d2s=;
	b=RMh89wX2NP5SKpB7kuo2yRdzOjbAI5UhOUWHQivyALkImXUV3so4BfalxtUdukw74G7w
	 G5JrIjlIkLLnbGl87AtZp+S3+tAysW/qQ7L8UPzyzl7yQRTiF+fJMZ2Nfj0AUJHR/ZAPT
	 SKgUivIDNdtXFlf2f/0vJjEHRNnN1zfrfssT1oSfpFcorKUuyyoDrjSUzfjgOKdJW/c9Q
	 OhiyO/f1EzmHHYz8onmAo9cqbFeGB/iIvoNl14qWZZx6fh5gH3l9b4XDZDjRLkgrScWuN
	 WyXtbkGPr6jE6jHsASN4qf9WadlZf2fa34UCEvF8WO+jDbDohSFSYgaikZB1aJ1QGCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l+dzS/Bf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00BA606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 13:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+dzS/Bf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9249B1F00936;
	Wed, 16 Dec 2026 13:34:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797428041;
	bh=dJvSnHX4/g4W/V0LW//q35/3FioWaqyDdcoNR4y1d2s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l+dzS/BfcvnfplrJz8C65kwyggjau3f4lcciAqSh4rOPacluXkJtM/KHL0mR2k8sc
	 4+zbdK3p5DnR+vVlSPevBcVOORW9j8mZGVGsbCIxuOH3clJo2elewW1VX71lZV9tSo
	 Xwnw+3L9VwcNVF69TzDVwBiXpgY7gpc8V8/38mamMzrgbsh38wHxoLZLCbF21SJXQ6
	 yUGXS01NBqshPP5v/nvM5KgNrFHh1pylJG/BJt+aXXZIZL1F6izuLh2q9E9vLvfw8J
	 xTk6fON/X7fCZURAnXM/IX5Oo9JNTO/bxEF/xqgWUi7Qmrkw1md07FGLpEIw07em6C
	 535NS5n2CVMag==
Message-ID: <sashiko-outbox-273074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] pinctrl: qcom: lpass-lpi: Restore pin configuration
 after LPASS power collapse
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261216131607.242430-1-shengchao.guo@oss.qualcomm.com>
References: <20261216131607.242430-1-shengchao.guo@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 13:34:01 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] pinctrl: qcom: missing QCOM_RPROC_COMMON dependency breaks
  vmlinux link
- [Medium] pinctrl: qcom: lpi_pinctrl_ssr_notify() async work races with
  ADSP powerup
- [Medium] pinctrl: qcom: OOB read of groups[pin] in lpi_gpio_cfg_mask()
  on SM4250
- [Medium] pinctrl: qcom: lpi_gpio_set_mux() indexes value_shadow by
  group not pin
- [Medium] pinctrl: qcom: lpi_config_set_slew_rate() clobbers shared
  slew shadow bits
- [Medium] pinctrl: qcom: lpi_pinctrl_ssr_work() skips restore when
  runtime suspended
- [Medium] pinctrl: qcom: lpass-lpi: ssr_work races with
  pm_runtime_force_suspend()
- [Medium] pinctrl: qcom: lpass-lpi: RMW pin updates corrupt shadow
  before SSR restore
- [Low] pinctrl: qcom: lpass-lpi: lpi_pinctrl_ssr_work() skips transient
  RPM states
- [Low] pinctrl: qcom: lpass-lpi: lpi_gpio_set_mux() indexes value
  shadow by group
--

commit 0d934837d8ae9d42d2fbc19e02371b25ca24413c
Author: Shawn Guo <shengchao.guo@oss.qualcomm.com>

pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power colla=
pse

This commit shadows the LPASS LPI pin configuration, value, and slew rate
registers and restores them when context is lost on runtime resume or
after an LPASS SSR powerup.

> diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/q=
com/pinctrl-lpass-lpi.c
> index d855fa3bb3a6a..4b220244a6eec 100644
> --- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
> +++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c

[ ... ]

> @@ -154,16 +182,18 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pct=
ldev, unsigned int function,
>  	    !test_and_set_bit(group, pctrl->ever_gpio)) {
>  		lpi_gpio_read_reg(pctrl, group, LPI_GPIO_VALUE_REG, &io_val);
> =20
> -		if (io_val & LPI_GPIO_VALUE_IN_MASK) {
> -			if (!(io_val & LPI_GPIO_VALUE_OUT_MASK))
> -				lpi_gpio_write_reg(pctrl, group,
> -						   LPI_GPIO_VALUE_REG,
> -						   io_val | LPI_GPIO_VALUE_OUT_MASK);
> +		if (io_val & LPI_GPIO_VALUE_IN_MASK)
> +			out_val =3D io_val | LPI_GPIO_VALUE_OUT_MASK;
> +		else
> +			out_val =3D io_val & ~LPI_GPIO_VALUE_OUT_MASK;
> +
> +		if (out_val !=3D io_val) {
> +			lpi_gpio_write_reg(pctrl, group, LPI_GPIO_VALUE_REG,
> +					   out_val);

[Severity: Low]
Should this value shadow update use pin (g->pin) rather than group?

On SM4250, sm4250_groups[] omits gpio24, so groups[24].pin is 25 and
groups[25].pin is 26.  Since LPI_GPIO_CFG_REG is updated using pin,
indexing lpi_gpio_write_reg() by group records the output value under the
wrong pin and restores it to the wrong register after context loss.

>  		} else {
> -			if (io_val & LPI_GPIO_VALUE_OUT_MASK)
> -				lpi_gpio_write_reg(pctrl, group,
> -						   LPI_GPIO_VALUE_REG,
> -						   io_val & ~LPI_GPIO_VALUE_OUT_MASK);
> +			/* Not written, but needed to restore the pin */
> +			pctrl->value_shadow[group] =3D out_val;
> +			__set_bit(group, pctrl->value_valid);
>  		}
>  	}

[Severity: Medium]
Can indexing value_shadow and value_valid by group instead of pin
mismatch cfg_shadow?

Later in lpi_gpio_set_mux(), cfg_shadow and cfg_valid are indexed by
pin =3D g->pin.  On SM4250, groups[24].pin is 25 and groups[25].pin is 26,
so lpi_pinctrl_restore() will write the saved output level to the wrong
pin's LPI_GPIO_VALUE_REG and leave the target pin's value unrestored.

> @@ -279,6 +309,19 @@ static int lpi_config_set_slew_rate(struct lpi_pinct=
rl *pctrl,
>  	sval |=3D slew << slew_offset;
>  	iowrite32(sval, reg);
> =20
> +	if (pctrl->data->flags & LPI_FLAG_SLEW_RATE_SAME_REG) {
> +		if (reg =3D=3D lpi_gpio_reg(pctrl, group, LPI_GPIO_CFG_REG)) {
> +			pctrl->cfg_shadow[group] =3D sval;
> +			__set_bit(group, pctrl->cfg_valid);
> +		}
> +	} else if (g->slew_base_spare_1) {
> +		pctrl->spare_1_shadow =3D sval;
> +		pctrl->spare_1_mask |=3D LPI_SLEW_RATE_MASK << slew_offset;
> +	} else {
> +		pctrl->slew_shadow =3D sval;
> +		pctrl->slew_mask |=3D LPI_SLEW_RATE_MASK << slew_offset;
> +	}
> +
>  	mutex_unlock(&pctrl->lock);

[Severity: Medium]
Can assigning the full hardware readback sval to slew_shadow or
spare_1_shadow clobber other pins' saved slew rates?

On variants with shared slew registers, if LPASS power collapses while the
pin controller stays runtime active and another pin sharing the register
is updated before lpi_pinctrl_ssr_work() runs, ioread32(reg) reads 0 for
the other pins' fields.  Overwriting the entire shadow with sval resets
those fields to 0 while leaving their bits set in the mask, so
lpi_slew_restore() never restores them.

Updating only the LPI_SLEW_RATE_MASK << slew_offset field in the shadow
avoids overwriting unrelated pins.

[ ... ]

> +	INIT_WORK(&pctrl->ssr_work, lpi_pinctrl_ssr_work);
> +	pctrl->ssr_nb.notifier_call =3D lpi_pinctrl_ssr_notify;
> +	pctrl->ssr_cookie =3D qcom_register_ssr_notifier("lpass", &pctrl->ssr_n=
b);

[Severity: Medium]
Does calling qcom_register_ssr_notifier() and
qcom_unregister_ssr_notifier() break the vmlinux link when
CONFIG_PINCTRL_LPASS_LPI=3Dy and CONFIG_QCOM_RPROC_COMMON=3Dm?

In include/linux/remoteproc/qcom_rproc.h, these functions are extern
declarations under IS_ENABLED(CONFIG_QCOM_RPROC_COMMON), so the inline
stubs are only used when QCOM_RPROC_COMMON=3Dn.  Because PINCTRL_LPASS_LPI
in drivers/pinctrl/qcom/Kconfig has no dependency on QCOM_RPROC_COMMON,
Kconfig allows building the pin controller into vmlinux while
qcom_common.ko is a module, failing the link with undefined references.

Adding "depends on QCOM_RPROC_COMMON || QCOM_RPROC_COMMON=3Dn" to
PINCTRL_LPASS_LPI prevents that configuration while keeping
QCOM_RPROC_COMMON optional.

[ ... ]

> +static u32 lpi_gpio_cfg_mask(struct lpi_pinctrl *pctrl, unsigned int pin)
> +{
> +	int slew_offset =3D pctrl->data->groups[pin].slew_offset;
> +	u32 mask =3D LPI_GPIO_CFG_MASK;
> +
> +	/* Some variants keep the slew rate in the configuration register */
> +	if ((pctrl->data->flags & LPI_FLAG_SLEW_RATE_SAME_REG) &&
> +	    slew_offset !=3D LPI_NO_SLEW)
> +		mask |=3D LPI_SLEW_RATE_MASK << slew_offset;
> +
> +	return mask;
> +}

[Severity: Medium]
Can indexing pctrl->data->groups[pin] read out of bounds on SM4250?

sm4250_lpi_pins[] has 27 entries (npins =3D 27), while sm4250_groups[] omits
gpio24 and has only 26 entries (ngroups =3D 26, with groups[25].pin =3D 26).
When pin 26 is configured via GPIO or group 25 is muxed, bit 26 is set in
pctrl->cfg_valid, and lpi_pinctrl_lost_context() iterates up to npins and
passes pin =3D 26 here.

Because groups[pin].slew_offset is read before checking
LPI_FLAG_SLEW_RATE_SAME_REG and without checking pin < ngroups, this reads
past the end of sm4250_groups[] and triggers a KASAN global-out-of-bounds
report.

[ ... ]

> +static void lpi_pinctrl_ssr_work(struct work_struct *work)
> +{
> +	struct lpi_pinctrl *pctrl =3D container_of(work, struct lpi_pinctrl,
> +						 ssr_work);
> +	struct device *dev =3D pctrl->dev;
> +
> +	/* A suspended pin controller restores its pins when it resumes */
> +	if (pm_runtime_get_if_active(dev) <=3D 0)
> +		return;

[Severity: Medium]
Does returning early when the pin controller is runtime suspended leave
pins owned by non-runtime-PM consumers unrestored after an ADSP restart?

Consumers such as snd-sm8250 (e.g. lpass_i2s1_active on Fairphone 5),
pinctrl hogs, and static GPIO outputs do not participate in runtime PM, so
their device links never trigger lpi_pinctrl_runtime_resume().  If the
ADSP restarts after the 100 ms autosuspend delay, those pins stay in their
reset state until reboot or an unrelated consumer resumes the controller.

Resuming the controller with pm_runtime_resume_and_get() when any shadow
state is valid would restore pins for those consumers too.

[Severity: Low]
Can pm_runtime_get_if_active() also return 0 during transient RPM_RESUMING
or RPM_SUSPENDING states and skip restoration?

CPU0 (runtime PM)                 CPU1 (lpi_pinctrl_ssr_work)
rpm_resume()
  lpi_pinctrl_runtime_resume()
    /* before register reset */
    lpi_pinctrl_lost_context() =3D=3D false
                                  pm_runtime_get_if_active() =3D=3D 0
                                  return  <-- restore skipped
  runtime_status =3D RPM_ACTIVE

The same thing happens if runtime_status is RPM_SUSPENDING and
runtime_suspend fails, reverting status to RPM_ACTIVE without running
lpi_pinctrl_runtime_resume().  In both cases the active pin controller is
left with reset pin registers.

> +	scoped_guard(mutex, &pctrl->lock) {
> +		if (lpi_pinctrl_lost_context(pctrl)) {
> +			dev_info(dev, "lost pin configuration across audio DSP restart, resto=
ring\n");
> +			lpi_pinctrl_restore(pctrl);
> +		}
> +	}
> +
> +	pm_runtime_mark_last_busy(dev);
> +	pm_runtime_put_autosuspend(dev);
> +}

[Severity: Medium]
Can lpi_pinctrl_ssr_work() access MMIO registers after
pm_runtime_force_suspend() disables the LPI clocks?

ssr_work is scheduled on system_percpu_wq, which is not freezable, and
lpi_pinctrl_pm_ops uses pm_runtime_force_suspend() directly without
cancelling ssr_work.  pm_runtime_force_suspend() does not wait for
usage_count holders before calling pm_clk_suspend():

CPU0 (lpi_pinctrl_ssr_work)       CPU1 (system suspend)
pm_runtime_get_if_active() =3D=3D 1
                                  pm_runtime_force_suspend()
                                    pm_runtime_disable()
                                    pm_clk_suspend()  /* clocks off */
scoped_guard(mutex, &pctrl->lock)
  lpi_pinctrl_lost_context()
    ioread32(...)  <-- unclocked MMIO access

Reading or writing tlmm_base or slew_base with clocks disabled can cause a
bus hang or SError on Qualcomm SoCs.

> +static int lpi_pinctrl_ssr_notify(struct notifier_block *nb,
> +				  unsigned long action, void *data)
> +{
> +	struct lpi_pinctrl *pctrl =3D container_of(nb, struct lpi_pinctrl, ssr_=
nb);
> +
> +	switch (action) {
> +	case QCOM_SSR_BEFORE_SHUTDOWN:
> +		cancel_work_sync(&pctrl->ssr_work);
> +		break;
> +	case QCOM_SSR_AFTER_POWERUP:
> +		schedule_work(&pctrl->ssr_work);
> +		break;
> +	default:
> +		break;
> +	}
> +
> +	return NOTIFY_OK;
> +}

[Severity: Medium]
Why defer active pin restoration to schedule_work() instead of restoring
synchronously on QCOM_SSR_AFTER_POWERUP?

ssr_notify_start() invokes QCOM_SSR_AFTER_POWERUP via
srcu_notifier_call_chain() in sleepable process context, and this notifier
already blocks in cancel_work_sync() on QCOM_SSR_BEFORE_SHUTDOWN.
Returning before the pins are restored leaves a window where subsequent
lpass SSR listeners (such as drivers/slimbus/qcom-ngd-ctrl.c) or consumers
waking up after remoteproc powerup see pins still in their reset state.

Running the restore directly in the notifier closes that window and drops
ssr_work.

[Severity: Medium]
Can concurrent read-modify-write pin updates corrupt the shadow registers
before ssr_work runs?

While the pin controller remains RPM_ACTIVE across an ADSP restart,
pm_runtime_resume_and_get() returns without calling
lpi_pinctrl_runtime_resume().  Any update while the hardware registers are
still in their reset state reads back 0 for untouched fields and saves
that into the shadow:

CPU0 (consumer)                   CPU1 (ADSP restart)
                                  /* LPASS power collapse: regs =3D 0 */
lpi_config_set()
  lpi_gpio_read_reg(CFG_REG) /* 0 */
  u32p_replace_bits(...)
  lpi_gpio_write_reg(CFG_REG)
    cfg_shadow[pin] =3D val  <-- mux bits lost
                                  lpi_pinctrl_ssr_work()
                                    lpi_pinctrl_restore()

The same overwrite happens in lpi_gpio_set_mux() and
lpi_config_set_slew_rate().  When ssr_work later runs, it restores the
corrupted shadow values or sees hardware matching the shadow and skips
restoration altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216131607.2424=
30-1-shengchao.guo@oss.qualcomm.com?part=3D1
