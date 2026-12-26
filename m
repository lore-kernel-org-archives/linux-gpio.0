Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307041;
	b=DgBoCRQTgpsOk8mNxu4BglE0v8BGX99zlyqVxgWcsR+oaHamTlfpva3Byt0we+a91VQi
	 TJX4G5CLn1UKHbfoO6fLkZ57TxhXYi8s0J6wqIKjday6FzaSpwtyrvaVUojYG/jAEvEOI
	 Vbdd7jhX39ryb98kM+NH2Thj6TnaqtNdzIxEPsmInQpBdXKykUMHb5EPy+aBnbeK8u++h
	 /bqtXxJ1TeUPkoAcwGdYIKlby4llRDePbvkCW+h/K/e2SR8GuZqgDuLhwZntOo/Kgc0yz
	 NaHUJlez/BlIj2YjRqa1Vs37xqp0VFZXH99Az5wVjR0Jb5lbVh3uo14Fjo2pr54fa6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307041;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wxLi/oGrwq9+jryioIKl4aXBUPSmvOJqJIPs9vIuFSE=;
	b=AAPanhqF+TseGQQFnZduIdoKQLSTJVxcLOeZewq1GnGZQFp844Dmq4Q+PjD2vMtzdpKI
	 5ZdfyK1yT6QFKEMwk0QbbH1rm1W8MB6NCdyj0hu20BBBV2D7fEpvpsf9bn6Q7PZ0wEALe
	 cMUK6hv4knj65RIXSLUt8tYJEB0bVIn3SuGdJFYD/UgR+lWqDFUZrOUEJRlfeSDxyHuwP
	 9vQ2l39RcbuMZlYwiFmalpc7uegMiKfICfC8OpR/zyc0W8NQjsstDbMX7F9EfH4UaXCms
	 VprkCni45qH8YhB3xUxeqYBC3bDuF6uwpFLi6Ept4ZnLch5CpzHU0Myg6IYMdFgw0jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eotaec0Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99723606A31A;
	Sat, 26 Dec 2026 17:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eotaec0Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 343C11F000D9;
	Sat, 26 Dec 2026 17:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798307041;
	bh=wxLi/oGrwq9+jryioIKl4aXBUPSmvOJqJIPs9vIuFSE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Eotaec0YNdBLOlq+J1dejDB97GFht+BEhR/wES7NQ1Yv8Da3z/DtS+hqmCJClzJa/
	 vmenmmg936iALc6q9BBU5URvb6ty++DBaTN+mFABWXj8xHOeW0sUIBeW+nbbAP7BSX
	 wqOuiy+K35odUN214dHMLGBAOkR/fQ76kd0nG/9VWoen0gD6bZGKbbMYvqvGc4liYu
	 7D4tOecDHhoUbB3TMnTlBpyNEiMWMc6m1EDe+lSqZrzhqM+qhllpDsut6MAwdL91gU
	 tItI6D+7Ykfo0zYmjX5Ga8YhwRLnJ/SN/QJao0GSMB171uK03OQsDsQgIkbYnGeSXL
	 5haGZF6GwX/jw==
Message-ID: <sashiko-outbox-289137@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 09/11] ASoC: Intel: cht_rt5677: Resolve board GPIOs
 without codec reprobe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226171717.1271512-10-mauriziocasciano7@gmail.com>
References: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
 <20261226171717.1271512-10-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 17:44:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: rt5677: rt5677_resume() drops volatile IRQ and
  GPIO1/DMIC2 registers
--

commit 2f8ff67c73bec056191e3333f58465749975a1e2
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe

This commit moves the Yoga Book ACPI GPIO mapping into the RT5677 codec
driver and resolves the codec-backed speaker and headphone GPIOs through a
private software node at link initialization.  It also adds ASoC card PM
serialization and reuses rt5677_resume() during component probe to recover
codec state after removal.

Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.c=
om/

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 048001c5e2ffe..2843b4224fe51 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -5318,13 +5358,13 @@ static void rt5677_remove(struct snd_soc_componen=
t *component)
>  			dev_err(rt5677->dev, "DSP shutdown failed: %d\n", ret);
>  	}
> =20
> -	ret =3D regmap_write(rt5677->regmap, RT5677_RESET, 0x10ec);
> -	gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
> -	gpiod_set_value_cansleep(rt5677->reset_pin, 1);
> -	if ((!ret && !rt5677->cache_restore_pending) ||
> -	    rt5677->pow_ldo2 || rt5677->reset_pin) {
> -		rt5677->is_dsp_mode =3D false;
> -		rt5677->dsp_state =3D RT5677_DSP_IDLE;
> +	/* The Yoga Book GPIO provider outlives a sound card rebind. */
> +	if (!rt5677->yoga_book) {
> +		rt5677_power_off(rt5677);
> +		/* The next bind reuses this I2C device and its register cache. */
> +		WRITE_ONCE(rt5677->cache_restore_pending, true);
> +		regcache_cache_only(rt5677->regmap, true);
> +		regcache_mark_dirty(rt5677->regmap);
>  	}
>  }

[ ... ]

> @@ -5368,16 +5403,24 @@ static int rt5677_suspend(struct snd_soc_componen=
t *component)
> =20
>  	return 0;
>  }
> +#else
> +#define rt5677_suspend NULL
> +#endif
> =20
>  static int rt5677_resume(struct snd_soc_component *component)
>  {
>  	struct rt5677_priv *rt5677 =3D snd_soc_component_get_drvdata(component);
>  	int ret;
> =20
> +	guard(mutex)(&rt5677->pm_lock);
>  	/* Child IRQ mask updates also access the codec during resume. */
>  	guard(mutex)(&rt5677->irq_lock);
>  	guard(mutex)(&rt5677->dsp_mode_lock);
> -	if (!rt5677->dsp_vad_en || rt5677->cache_restore_pending) {
> +	/* A deferred resume may already have completed the recovery. */
> +	if (!rt5677->cache_restore_pending && !rt5677->suspend_irq_disabled)
> +		return 0;
> +
> +	if (rt5677->cache_restore_pending) {
>  		rt5677->pll_src =3D 0;
>  		rt5677->pll_in =3D 0;
>  		rt5677->pll_out =3D 0;

[Severity: Medium]
Does rt5677_resume() leave the volatile IRQ and GPIO registers cleared
after a hardware reset?

On non-Yoga Book boards, rt5677_remove() resets the codec via
rt5677_power_off() and relies on rt5677_probe() -> rt5677_resume() to
recover state.  Since rt5677_volatile_register() marks RT5677_GPIO_CTRL1,
RT5677_IRQ_CTRL1, and RT5677_GPIO_CTRL2 volatile, regcache_sync() skips the=
m:

- RT5677_GPIO_CTRL1 clears RT5677_GPIO1_PIN_IRQ back to GPIO1 mode, which
  is otherwise only set in rt5677_init_irq(), so re-enabling rt5677->irq
  leaves codec jack-detect interrupts silent (e.g. on bdw-rt5677).
- RT5677_IRQ_CTRL1 clears RT5677_EN_IRQ_GPIO_JD1/JD2/JD3, losing
  rt5677->irq_en when child IRQs stay enabled without being re-requested.
- For boards with dmic2_clk_pin =3D=3D RT5677_DMIC_CLK2, RT5677_GPIO5 is
  configured as an output directly via rt5677_update_gpio_bits() in
  rt5677_i2c_probe() and reverts to an input in RT5677_GPIO_CTRL2.

Note that the later commit "ASoC: rt5677: Restore GPIO outputs on resume"
restores gpiolib-managed RT5677_GPIO_CTRL2 outputs, but still does not
restore RT5677_GPIO_CTRL1, RT5677_IRQ_CTRL1, or the DMIC2 GPIO5 direction.

Restoring RT5677_GPIO1_PIN_IRQ (when rt5677->irq is set), rt5677->irq_en,
and the DMIC2 GPIO5 output direction after regcache_sync() in
rt5677_resume() would keep these paths working across rebind and resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226171717.1271=
512-1-mauriziocasciano7@gmail.com?part=3D9
