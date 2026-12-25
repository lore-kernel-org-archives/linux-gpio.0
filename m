Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209119;
	b=w+q2gHGBEPPDvTjvymxhCjjYGw9bYyESot0gyQa7CpnJWBG6kG5DGgG2JuE0mZ7y/Zv0
	 hjncbltO4+CnGoOGuov1VZxUgri8eHxVNtMJ1B6x6x5ekFmVNfOopPzLX8P3FTI7wd25Y
	 KqU2mw3truKVoVeHGZabe7uLf86vTL5cld9elOY1rhrEtf9eRkPqoyIQfxE+8xQa1xWku
	 nvZYmNgp/ZbEb1vvvvZUulXTclVElx99fPianrw35lkxXU21NHXdc73YjWObG1ierlHj1
	 UtT6OO0PUrMP954QXwpWDD8rOlXyKxCkx3f2s1ogFM7XRNRraTIJBsol53t6yX9yXRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209119;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6D8y+pBYaP6T0SbGrv/Q3WuFD/IA3EY+ryOiTfMitYg=;
	b=QQ94UvayVgOaVQt4/eadeibFQumzZ/hFaRyGN9oPI0NPA/jVtkGCn+UTcAWtBevE5cNg
	 9HEpqObW16MfqhbeXdfQbQkHLGYb/WykjP1OZg7GcXB7AorE42q5cVgN0vjD5/35P8JKR
	 MXOwTSPIy95m3yZJx5HSuODmAW2dGVxPBzHPTI/76RPcWPE3EWjnmYliCdZjcygu0U2W3
	 f2rCZ7+ijRgjx2UDCXDiMscixOKXwg0iLhBQlYaewVgt4qg8qcxqoa0mW8ckHOJ7EMCTo
	 gi0yV89wlLcaoP1alfcTR2c5axHBHpsARr6sOMq/g4OpfvvqlTqGnClI2woEmqhouxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLpspCNL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6643606A31A;
	Fri, 25 Dec 2026 14:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLpspCNL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F3001F000D9;
	Fri, 25 Dec 2026 14:31:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798209119;
	bh=6D8y+pBYaP6T0SbGrv/Q3WuFD/IA3EY+ryOiTfMitYg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VLpspCNLP4+Lscu7ioC0q0WC0Y/RlgESQ7mQVgLajPaXV1Yh8pEcFZ3bk6aYSnA2L
	 UcJAgtB6uiY66kAuRkwbj893RF3EPiIERw6yj5eA1YYFs5kuEYNLNpHZzli1lR3Nbv
	 jqWJDy82ayKQvjkeXwbbRkpjww9fi2i4NOTb9CQFRexvqkafMVbGOB4eovP6Hvjbus
	 yIcjyevTlpi6e+sNmMBaes3GUciL6sQQ5N27Ikowy9jbnda6KkZC1IuUYbENKNfwmA
	 Y7yp1Do0YX/t1u7gyyeuENQFMtaj8gDmJBIsnFnQXyvnldVcQdh9HsPmCFniU2Q082
	 NxI251V9xPOIA==
Message-ID: <sashiko-outbox-288314@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 10/10] ASoC: rt5677: Restore GPIO outputs on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225140546.445667-11-mauriziocasciano7@gmail.com>
References: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
 <20261225140546.445667-11-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 14:31:58 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ASoC: rt5677: Yoga Book quirk in rt5677_gpio_update() leaves
  stale replay
- [Medium] ASoC: rt5677: rt5677_remove() resets codec without blocking
  GPIO access
- [Medium] ASoC: rt5677: rt5677_probe() skips GPIO output restore on
  rebind
- [Medium] ASoC: rt5677: rt5677_probe() error path leaves regmap active
  in reset
- [Medium] ASoC: rt5677: race clearing cache_restore_pending outside
  gpio_lock on resume
- [Medium] ASoC: rt5677: missing rt5677_gpio_block() in rt5677_resume()
  restore and reset
--

commit 4a59bd210ed02016bacb7a0ec81ace3d5990494c
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Restore GPIO outputs on resume

This commit tracks GPIO1 through GPIO5 direction and output level changes
under a mutex and restores active gpiolib-owned outputs in GPIO_CTRL2 on
resume after regcache_sync().

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index ea68ee9beedc3..6d5e15d0f903d 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c
> @@ -4960,6 +4960,74 @@ static int rt5677_update_gpio_bits(struct rt5677_p=
riv *rt5677, unsigned offset,
>  }
> =20
>  #ifdef CONFIG_GPIOLIB
> +/*
> + * GPIO_CTRL2 is volatile because the DSP also writes it. Remember only
> + * outputs configured through gpiolib, leaving all other pins alone.
> + */
> +static int rt5677_gpio_update(struct rt5677_priv *rt5677, unsigned int o=
ffset,
> +			      int mask, int val)
> +{
> +	unsigned int shift =3D offset * 3;
> +	int ret;
> +
> +	if (offset >=3D RT5677_GPIO6)
> +		return rt5677_update_gpio_bits(rt5677, offset, mask, val);
> +
> +	guard(mutex)(&rt5677->gpio_lock);
> +	/* Never replay a failed amplifier shutdown after codec reset. */
> +	if (rt5677->yoga_book && (offset =3D=3D RT5677_GPIO3 || offset =3D=3D R=
T5677_GPIO5) &&
> +	    (mask & RT5677_GPIOx_OUT_MASK) && !(val & RT5677_GPIOx_OUT_MASK))
> +		rt5677->gpio_ctrl2_val &=3D ~(RT5677_GPIOx_OUT_MASK << shift);
> +
> +	if (READ_ONCE(rt5677->cache_restore_pending))
> +		return -EBUSY;

[Severity: Medium]
Can this Yoga Book special case leave stale output state in gpio_ctrl2_val
on other boards, pins, or direction changes?

Only Yoga Book GPIO3 and GPIO5 with a low level update gpio_ctrl2_val
before cache_restore_pending returns -EBUSY.  Other boards, active-low
outputs, other GPIO1-GPIO5 pins, and rt5677_gpio_direction_in() on any pin
skip that check, so the next rt5677_resume() replays the stale DIR_OUT and
OUT_HI bits onto hardware.  By contrast, RT5677_GPIO6 uses regmap caching
and records updates while cache-only generically without board quirks.

[ ... ]

> @@ -5185,6 +5266,43 @@ static void rt5677_remove(struct snd_soc_component=
 *component)
>  }
> =20
>  #ifdef CONFIG_PM
> +static void rt5677_gpio_block(struct rt5677_priv *rt5677)
> +{
> +#ifdef CONFIG_GPIOLIB
> +	/* Drain in-flight direction reads and updates before resetting the cod=
ec. */
> +	guard(mutex)(&rt5677->gpio_lock);
> +#endif
> +	WRITE_ONCE(rt5677->cache_restore_pending, true);
> +}

[Severity: Medium]
Does rt5677_remove() also need to call rt5677_gpio_block() before resetting
and powering off the codec?

rt5677_i2c_probe() registers gpio_chip before devm_snd_soc_register_compone=
nt(),
so gpio_chip remains live across component unbind and until after
rt5677_remove() finishes.  rt5677_remove() writes RT5677_RESET and drops
pow_ldo2 / asserts reset_pin without calling rt5677_gpio_block() or enabling
cache-only mode, letting concurrent GPIO callbacks race with the reset and
issue I2C transfers against a powered-off codec.  Moving rt5677_gpio_block()
out of #ifdef CONFIG_PM would let rt5677_remove() call it unconditionally.

> +
> +static int rt5677_restore_gpio_outputs(struct rt5677_priv *rt5677)
> +{
> +#ifdef CONFIG_GPIOLIB
> +	unsigned int mask =3D 0;
> +	unsigned int i;
> +
> +	guard(mutex)(&rt5677->gpio_lock);
> +	for (i =3D 0; i < RT5677_GPIO6; i++) {
> +		if (rt5677->gpio_ctrl2_val & (RT5677_GPIOx_DIR_OUT << (3 * i)))
> +			mask |=3D (RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK) << (3 * i);
> +	}
> +
> +	if (mask) {
> +		int ret, attempt;
> +
> +		for (attempt =3D 0; attempt < 3; attempt++) {
> +			ret =3D regmap_update_bits(rt5677->regmap, RT5677_GPIO_CTRL2,
> +						 mask, rt5677->gpio_ctrl2_val);
> +			if (!ret)
> +				return 0;
> +			usleep_range(1000, 2000);
> +		}
> +		return ret;
> +	}
> +#endif
> +	return 0;
> +}

[Severity: Medium]
Should rt5677_probe() call rt5677_restore_gpio_outputs() when recovering
from rt5677->component_reset?

On component rebind after rt5677_remove(), rt5677_probe() runs
regcache_sync() and clears cache_restore_pending without restoring
RT5677_GPIO_CTRL2.  Because GPIO_CTRL2 is volatile, GPIO1-GPIO5 remain
configured as inputs in hardware while gpiolib still tracks held lines as
outputs, breaking subsequent gpiod_set_value() calls and causing
gpiod_get_direction() to clear GPIOD_FLAG_IS_OUT so later writes fail with
-EPERM.  Moving rt5677_restore_gpio_outputs() out of #ifdef CONFIG_PM would
allow rt5677_probe() to use it even when CONFIG_PM is disabled.

[ ... ]

> @@ -5228,6 +5346,8 @@ static int rt5677_resume(struct snd_soc_component *=
component)
> =20
>  		regcache_cache_only(rt5677->regmap, false);
>  		ret =3D regcache_sync(rt5677->regmap);
> +		if (!ret)
> +			ret =3D rt5677_restore_gpio_outputs(rt5677);

[Severity: Medium]
Is there a race between rt5677_restore_gpio_outputs() releasing gpio_lock
and rt5677_resume() clearing cache_restore_pending?

rt5677_resume() runs asynchronously from snd_soc_card_resume_deferred(), so
GPIO consumers can execute concurrently:

CPU0                              CPU1
rt5677_resume()
  rt5677_restore_gpio_outputs()
    lock(&gpio_lock)
    regmap_update_bits(...)
    unlock(&gpio_lock)
                                  rt5677_gpio_update(GPIO3/5, low)
                                    lock(&gpio_lock)
                                    gpio_ctrl2_val &=3D ~OUT_MASK
                                    cache_restore_pending =3D=3D true
                                    unlock(&gpio_lock)
                                    return -EBUSY  <-- hw still high
  WRITE_ONCE(cache_restore_pending, false)

On Yoga Book, if GPIO3 or GPIO5 was restored high, a low write in this
window clears gpio_ctrl2_val and returns -EBUSY while leaving the hardware
pin driven high.  Other GPIO1-GPIO5 consumers racing in this window also
receive spurious -EBUSY or -EAGAIN errors.  Clearing cache_restore_pending
under gpio_lock on success inside rt5677_restore_gpio_outputs() closes the
window.

>  		if (ret) {
>  			WRITE_ONCE(rt5677->cache_restore_pending, true);
>  			regcache_cache_only(rt5677->regmap, true);

[Severity: Medium]
Can rt5677_resume() enter this restore path and reset the codec on error
without first draining in-flight GPIO callbacks via rt5677_gpio_block()?

When dsp_vad_en is true during rt5677_suspend(), rt5677_gpio_block() is
skipped and cache_restore_pending stays false.  If rt5677_dsp_work() later
fails and clears dsp_vad_en to false, rt5677_resume() enters the restore
block with cache_restore_pending still false:

CPU0                              CPU1
rt5677_resume()
  !dsp_vad_en -> enter restore
                                  rt5677_gpio_update()
                                    lock(&gpio_lock)
                                    cache_restore_pending =3D=3D false
  regcache_sync() fails
  WRITE_ONCE(cache_restore_pending, true)
  reset_pin =3D 1; pow_ldo2 =3D 0
                                    rt5677_update_gpio_bits()
                                      <-- I2C transfer during reset
                                    unlock(&gpio_lock)

Because the error path sets cache_restore_pending without taking gpio_lock,
in-flight GPIO callbacks can still be issuing I2C transfers while reset_pin
is asserted and pow_ldo2 is dropped.  Calling rt5677_gpio_block() upon
entering the restore block in rt5677_resume() drains in-flight accesses and
blocks new ones consistently with rt5677_suspend().

[Severity: Medium]
Does the component_reset error path in rt5677_probe() leave the regmap out
of cache-only mode while putting the codec back into reset?

Unlike rt5677_resume() above, when regcache_sync() fails in rt5677_probe(),
it reasserts reset_pin and drops pow_ldo2 without restoring
regcache_cache_only(rt5677->regmap, true), regcache_mark_dirty(), or
cache_restore_pending:

sound/soc/codecs/rt5677.c:rt5677_probe() {
    ...
	regcache_cache_only(rt5677->regmap, false);
	regcache_mark_dirty(rt5677->regmap);
	ret =3D regcache_sync(rt5677->regmap);
	if (ret) {
		gpiod_set_value_cansleep(rt5677->reset_pin, 1);
		gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
		return ret;
	}
    ...
}

Subsequent GPIO and regmap callers can then issue live I2C transfers
against a powered-off codec.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225140546.4456=
67-1-mauriziocasciano7@gmail.com?part=3D10
