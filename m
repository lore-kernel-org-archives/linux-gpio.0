Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798150204;
	b=BBQcxpyyaZyfuxxjTAUCJ3kDyhxaOwuSb2lE+hUKvIVJ07EF/eVQtIlC6fQKAZN1qFgs
	 uWoPVA5xi/H8tBkq3P/z2gyY6DJq/cwMMF90sH/kvaNoSNWGfFfMqXTmMWFM1TAjqL241
	 q3/qRoFqRzR7ESN6PiJScDl2H4Y1m6uNTB5z7wTuS3tjwssYkzkFAUL2/EqSn0d8D/5mU
	 EWX2vp5zogZWINUDlstbHpuB5ofOcWv8p2mXIFxlZRhPTRBi7lxcf5ATnj17uA6L/XbE+
	 CMzWiktEV1j5MDRjsZhLtg2kcu67n3wP0j7X+Sxv/Xu7WyjsFZoP3lCPaPXZ4LLi1Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798150204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z32002/zJkQc3gBk0UCqQKiW4d3Ti/5L7kG2d/CjX3E=;
	b=Qdf7jidNhgVQTmQz+8o27GtARZ/t6HbK0NFFlUAhpgS92WjnSpZjPNe5g9/XYc8L42SF
	 67PzgsfPMcp7b58FLuhpta98c2HKeykxmeobd7k6h1U9TLsKn3b4L+tm+O2OboIJPQDfE
	 n/2I9m0qwPxrfRXEIiQzbxKzKx5Xhg7a+BBAwXYdIROafxIfaWYX5xj+DI7PL3DAGjDi2
	 ySgRkMfbGVnETPPcOMxFl1oSClmu4SzcQ3mZ55ecbPlSwMwZFxjZjZP7ZkQG3km31mw+N
	 DLZGkkIRE4Ma3C8KONnpyhqg3M0w86LiNaymTjUtlvJONGLLzw0z0ulc/IWJhFpJ7gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBLfxUmd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E5A606A31A;
	Thu, 24 Dec 2026 22:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBLfxUmd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA61B1F000D9;
	Thu, 24 Dec 2026 22:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798150203;
	bh=z32002/zJkQc3gBk0UCqQKiW4d3Ti/5L7kG2d/CjX3E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PBLfxUmdWuMfRPDR9tkDkdSg/l9whOu46SJrSSH4rcZl1vZMNzC0u6LLaMZoYZPIN
	 EbrAHncZHUa9o05x7GLyNLXXtrpznlff6xkNPjHk0kIgBEvfPSMnNsgsUKyW8lxPtI
	 /2/4rpEMWjdTCdZUEASdGo2/OIx6ouS164NmNEzu0nTtYsXoxerunKmfFxVj2qyPWs
	 WeSOtGtWlgbLO4w0FqpXeCrWMFMbaTAsaXEMPwhmgn6oIJEaD1GQO438TpNeHjyydx
	 5dQgdXtFtD4cYN7Puiyd+op/jtEAQMVgNGE0DSPhr7lOlSLizqXnfACPps+VLxRAEc
	 qH7l4yxVzRpjQ==
Message-ID: <sashiko-outbox-287719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 7/7] ASoC: rt5677: Restore GPIO outputs on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261224213427.405117-8-mauriziocasciano7@gmail.com>
References: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
 <20261224213427.405117-8-mauriziocasciano7@gmail.com>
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
Date: Thu, 24 Dec 2026 22:10:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: rt5677: rt5677_gpio_free() desyncs GPIOD_ASIS output
  restore
- [Medium] ASoC: rt5677: rt5677_gpio_update() lacks
  cache_restore_pending guard
- [Low] ASoC: rt5677: TOCTOU race in rt5677_gpio_get_direction() resume
  guard
--

commit 3d3d84a8193a367f03e318d98549c80d4b6e6e1a
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Restore GPIO outputs on resume

This commit tracks GPIO1 through GPIO5 output direction and level changes
under a mutex and restores active outputs in GPIO_CTRL2 after regcache_sync=
()
on resume.  It also returns -EBUSY from rt5677_gpio_get_direction() while
cache_restore_pending is set.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 8370a355e6201..96e3064f5be5c 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c
> @@ -4870,6 +4870,41 @@ static int rt5677_update_gpio_bits(struct rt5677_p=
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
Should rt5677_gpio_update() also check cache_restore_pending, matching
rt5677_gpio_get_direction()?

ASoC runs rt5677_resume() asynchronously via deferred_resume_work and clears
cache-only mode before regcache_sync() finishes.  A concurrent
rt5677_gpio_set() then writes only the output bit into the post-reset
GPIO_CTRL2 and returns 0 while the pin is still an input.

If regcache_sync() or rt5677_restore_gpio_outputs() then fails,
rt5677_resume() resets and powers down the codec after rt5677_gpio_update()
has already returned 0 and updated gpio_ctrl2_val.

> +
> +static void rt5677_gpio_free(struct gpio_chip *chip, unsigned int offset)
> +{
> +	struct rt5677_priv *rt5677 =3D gpiochip_get_data(chip);
> +
> +	if (offset >=3D RT5677_GPIO6)
> +		return;
> +
> +	guard(mutex)(&rt5677->gpio_lock);
> +	rt5677->gpio_ctrl2_val &=3D ~(RT5677_GPIOx_DIR_MASK << (offset * 3));
> +}

[Severity: Medium]
Can clearing RT5677_GPIOx_DIR_MASK here cause rt5677_restore_gpio_outputs()
to skip an active output if the line is re-requested with GPIOD_ASIS?

rt5677_gpio_free() clears the tracked direction bit in gpio_ctrl2_val witho=
ut
changing hardware GPIO_CTRL2.  A later GPIOD_ASIS request reads the hardware
direction via rt5677_gpio_get_direction(), sets GPIOD_FLAG_IS_OUT, and never
calls rt5677_gpio_direction_out().

Subsequent rt5677_gpio_set() calls only update RT5677_GPIOx_OUT_MASK, so
rt5677_restore_gpio_outputs() skips the line on the next resume and leaves =
it
as an input in hardware.

[ ... ]

> @@ -4920,6 +4955,10 @@ static int rt5677_gpio_get_direction(struct gpio_c=
hip *chip, unsigned int offset
>  	unsigned int reg =3D bank ? RT5677_GPIO_CTRL3 : RT5677_GPIO_CTRL2;
>  	int ret;
> =20
> +	/* Do not report the reset direction while resume is in progress. */
> +	if (!bank && READ_ONCE(rt5677->cache_restore_pending))
> +		return -EBUSY;
> +
>  	ret =3D regmap_test_bits(rt5677->regmap, reg, BIT(shift));
>  	if (ret < 0)
>  		return ret;

[Severity: Low]
Is this check racy against rt5677_suspend() and rt5677_resume()?

Because rt5677_gpio_get_direction() checks cache_restore_pending and reads
GPIO_CTRL2 without a lock shared with suspend and resume, a non-freezable
kernel caller preempted between the two can read the post-reset register
before rt5677_restore_gpio_outputs() runs:

CPU0                                    CPU1
rt5677_gpio_get_direction()
  if (cache_restore_pending) -> false
                                        rt5677_suspend()
                                          /* resets GPIO_CTRL2 to 0 */
                                        rt5677_resume()
                                          regcache_cache_only(..., false)
                                          regcache_sync(...)
  regmap_test_bits(GPIO_CTRL2, ...)  <-- reads 0 (input)
                                          rt5677_restore_gpio_outputs()

gpiod_get_direction() then clears GPIOD_FLAG_IS_OUT on the descriptor,
causing subsequent gpiod_set_value*() calls to fail with -EPERM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224213427.4051=
17-1-mauriziocasciano7@gmail.com?part=3D7
