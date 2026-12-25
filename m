Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229574;
	b=hG8c+bBrdQwSs95SIiWTr/pM9Zs3WUQu/bp/VvOaLQX8MwyCJGxbBN0+f16FbFzfBI9/
	 MAgjpGxrhok7hPT3i/T8bn4pH8u5nooJeMp2ihvPhorwrN1riA3xCvfez1/qT6RwvU7km
	 NslWDvFu3SUn8lZNnUP3FBu8SQShZRS1WLSxTUKFyTP0BzF/EHv6pCD3H7gJ4PeWWmUiz
	 uoobsVEDfAJCH35dnm5BxzmdvR1uiHrGaTwi1JPtgy4Y7sb6+A+LSJ3u87v9deh/B5osb
	 l8F1mYA6s1N64ZxX5yXqc7yB0RqwkGrdTK82V83i56Lp8Q5QG9XGPDSWLlOtzDnSaOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229574;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dyQ3HbcCxO5DQuuGufawt1a3zHzLMFurI2uljV7Wioo=;
	b=G303ufR8is1dMqyG2DsKkwyMcOtjw/rp72/Q3Gdo6eZKjeU7qEh2LceP7RPLlVGpqFwp
	 zcXJmsbIywzTiSYhZEmAerHiUlkc5zIVAdlqIj/2xZ7rSq0NEKCkqfG2KV0TpD20EkIQI
	 VXG9jbWAeDi/PnO3niToKbcKkgmth/y7hwLSE38IBrNDFoG0DtyWRsdT2j/PT4V1CwcBl
	 xwBQo853IP/dfhw4QU8B43aOCexeui7aOU1B2tlArminxkqPtIPcX8fPDJsrltipupIJA
	 hJhbRyOa0tcDrMu8uU3vvVAdYpgd5KE1FW+v8e6Qf8vPFInOMQ0GyWR2eYjd78bziAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ugjk60qk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A490606A31A;
	Fri, 25 Dec 2026 20:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ugjk60qk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1AF81F000DA;
	Fri, 25 Dec 2026 20:12:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798229574;
	bh=dyQ3HbcCxO5DQuuGufawt1a3zHzLMFurI2uljV7Wioo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ugjk60qkAe8GhO1FhPBPPV/YzLx1jYlKyIR4PekF5z8BEAHrtp1TYa3DKivZ5mpgv
	 f72k+VBElc0RztAfEo3nun93JYMqhuPLtPEJ2+vkwps09GxmjvPZ7QGtIw3H6UssEv
	 vsjP+XdJtPv0mlC8ZmSFWKPWU84J67Ut6xac3V1PnbrrpkjjTN1b+sdWxGvCokP/Ws
	 qiCYr98FW/qqNN5utEsnUiJQV5dp/324ZLqXm9bT/QF/nANgk2XnzhfYQHl/PjEJgV
	 2suo8TeiHbJX7/gOPH48jpfIUYTtX14/AgjoOK544iAVfL63LA79mAuD3jZ4JIKI8H
	 pd0Tw9+dGZZfw==
Message-ID: <sashiko-outbox-288430@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 10/10] ASoC: rt5677: Restore GPIO outputs on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225183728.805928-11-mauriziocasciano7@gmail.com>
References: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
 <20261225183728.805928-11-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 20:12:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: rt5677: failed GPIO restore leaves gpiod_set_value()
  pins as inputs
- [Medium] ASoC: rt5677: Yoga Book quirk in rt5677_gpio_update() leaves
  stale state
--

commit efd3e5430e6bf226552a624eaf6a6ba902f6fd78
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Restore GPIO outputs on resume

This commit tracks gpiolib-managed RT5677 GPIO1-GPIO5 output state in
software so rt5677_resume() can restore it after suspend resets the
volatile GPIO_CTRL2 register.  It also switches cht_rt5677 DAPM amplifier
controls from gpiod_set_value_cansleep() to gpiod_direction_output().

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 17c06014b7e86..ff8b4d646b878 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c
> @@ -4975,6 +4975,74 @@ static int rt5677_update_gpio_bits(struct rt5677_p=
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
> +	if (READ_ONCE(rt5677->cache_restore_pending))
> +		return -EBUSY;
> +
> +	/* Do not replay an amplifier enable after a failed shutdown. */
> +	if (rt5677->yoga_book && (offset =3D=3D RT5677_GPIO3 || offset =3D=3D R=
T5677_GPIO5) &&
> +	    (mask & RT5677_GPIOx_OUT_MASK) && !(val & RT5677_GPIOx_OUT_MASK))
> +		rt5677->gpio_ctrl2_val &=3D ~(RT5677_GPIOx_OUT_MASK << shift);
> +
> +	ret =3D rt5677_update_gpio_bits(rt5677, offset, mask, val);
> +	if (ret)
> +		return ret;
> +
> +	rt5677->gpio_ctrl2_val &=3D ~(mask << shift);
> +	rt5677->gpio_ctrl2_val |=3D val << shift;
> +
> +	return 0;
> +}

[Severity: Medium]
Can restricting the failed-shutdown clear to Yoga Book GPIO3 and GPIO5
leave stale output state in gpio_ctrl2_val on other boards and polarities?

On bdw-rt5677, bdw_rt5677_event_hp() disables the headphone amp via
gpiod_set_value_cansleep(), and dapm_seq_run_coalesced() marks the widget
off even if the callback fails.  If that I2C write fails, gpio_ctrl2_val
keeps the old high level and resume replays it onto the amplifier.

Active-low outputs (where shutdown drives the line high) and
rt5677_gpio_direction_in() hit the same mismatch.  Updating gpio_ctrl2_val
generically rather than gating it on yoga_book and specific pins would
match how regmap caching already handles RT5677_GPIO6.

[ ... ]

> @@ -5257,6 +5376,8 @@ static int rt5677_resume(struct snd_soc_component *=
component)
> =20
>  		regcache_cache_only(rt5677->regmap, false);
>  		ret =3D regcache_sync(rt5677->regmap);
> +		if (!ret && rt5677_restore_gpio_outputs(rt5677))
> +			dev_err(rt5677->dev, "Failed to restore GPIO outputs\n");
>  		if (ret) {
>  			WRITE_ONCE(rt5677->cache_restore_pending, true);
>  			regcache_cache_only(rt5677->regmap, true);

[Severity: Medium]
If rt5677_restore_gpio_outputs() fails after regcache_sync() succeeds,
does clearing cache_restore_pending leave standard gpiod_set_value()
consumers stuck as inputs?

Hardware RT5677_GPIO_CTRL2 remains 0x0000 after the suspend reset, and
rt5677_gpio_set() only updates RT5677_GPIOx_OUT_MASK.  While cht_rt5677
works around this by calling gpiod_direction_output(), other consumers
such as bdw_rt5677_event_hp() still use gpiod_set_value_cansleep().

Once cache_restore_pending is cleared, any gpiod_get_direction() call
reads the reset register, clears GPIOD_FLAG_IS_OUT in gpiolib, and causes
later gpiod_set_value_cansleep() calls to fail with -EPERM.

Tracking pending GPIO restore state in the rt5677 provider so
rt5677_gpio_set() re-asserts direction and rt5677_gpio_get_direction()
reports saved state until hardware is synced would recover all consumers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225183728.8059=
28-1-mauriziocasciano7@gmail.com?part=3D10
