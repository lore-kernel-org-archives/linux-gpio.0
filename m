Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235725;
	b=gMwICpfwuUowW/PEcSbSIs9Ia6M81njPMGhJVXF7wCZIePfBCnbS2M9/yNQ4aDEHI2+D
	 3Yl/USfnCO8bP3rw4+UujG3Kz5pHhRREKOM9RUYeOEb+KRF1YvwQ2i/UqFHSYmRpfxhrz
	 UNCobirS5j+4nZrhIJJ6QKDzJ74ogB44d7VAO5AsUziwKTeQpRRSB0olDtsSO24tlqMfi
	 ZlZ5ZP3It9HS8J40WQAJbQVfgMdYCqWwZw3VxzKSrce+tIboN5I+p865oF33NsJ7K1m0j
	 1wTdPKRDdnzkIdjQ/stoz3LCRS4G4waI9A2OvQtADRABJTBUQPg6ZfRRwVM/Q6wJA8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SQjVlLO6A/2GPJrvjd/MjxsAxTuM7nOSOFTD7quMl2A=;
	b=aslJZ6SsGTI1eqxKevI7a24t2KQHgO1g+im/nwadxQMzEijr/vn6tP4GOkCwANt7VbOL
	 Svadr0CXUmj9JzBVtW70QRw4VHnzV3/RoLEsoMQ0DZouZGRUVremq8iQ9F34z/BIULDYM
	 TjchBVJAzsHndeP/m8trGOSy4Lccy2r3p07h/kLHWZGuQ/RO3+f9jNg1ZbZD8GbgVYBVV
	 NLh6BIkQ0BHmF0f/WG6tvEM+suvzvn1tJJnl74OBKVkEg5/9/eLcxs8oQOxsgO1yacIDx
	 xkIBU33DDCdUVy+FnPG6vNEA4Z5dXyO4j/7T6Wl/fPORTAY5J3bG+XXDILpun4+OndA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICFM0LEu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC14D606A31A;
	Fri, 25 Dec 2026 21:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICFM0LEu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B0B71F000DA;
	Fri, 25 Dec 2026 21:55:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798235725;
	bh=SQjVlLO6A/2GPJrvjd/MjxsAxTuM7nOSOFTD7quMl2A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ICFM0LEuzDkaBb2x+qPKUQVPFBR9Y89J0mP5XQYWIcni3c3UH53CR2+CbtKFJMnFw
	 6OukIrYJ90hmRBFWt3P03YadAHikHfvHaecpWtd4y/eyq+F3fAo5oy4viSINJLxUi6
	 VUqpN1PHMLfx0TIRtqUCFmeQqiN7eeMseh3OQM/aPX8gVpE3nU3mvyycFjCkAqd2mh
	 8OxoV+if1/GDx6u2S29h0VHfGFgoLsdh++wq+QpBXl/LH2huqhYmsl5V81mKw3VKcF
	 O2qI/sGxPC0xxxq+MbL3/9fF0WI2NY6FUBNxzN8KJoI1eKkuY6jleVeamy6Hasvt9N
	 RfbM5NlKQhYQw==
Message-ID: <sashiko-outbox-288474@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 10/10] ASoC: rt5677: Restore GPIO outputs on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225212705.67862-11-mauriziocasciano7@gmail.com>
References: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
 <20261225212705.67862-11-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 21:55:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: rt5677: rt5677_gpio_update() taints gpio_uncertain on
  -EBUSY and enables
- [Medium] ASoC: rt5677: lock-gap race clearing cache_restore_pending in
  rt5677_resume()
--

commit 24783afac92e25b7e3d1815d0ff1c64af29fe4cb
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Restore GPIO outputs on resume

This patch tracks gpiolib-configured output directions and levels for GPIO1
through GPIO5 under a mutex so rt5677_resume() can restore them after
regcache_sync().  It also blocks concurrent GPIO accesses while cache
recovery is pending and switches Yoga Book amplifier transitions in
cht_rt5677 to gpiod_direction_output().

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index e8c399f9048bb..5e75bce460d13 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c
> @@ -5036,6 +5036,87 @@ static int rt5677_update_gpio_bits(struct rt5677_p=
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

[ ... ]

> +	if (READ_ONCE(rt5677->cache_restore_pending))
> +		ret =3D -EBUSY;
> +	else
> +		ret =3D rt5677_update_gpio_bits(rt5677, offset, mask, val);
> +	if (ret) {
> +		/* Do not replay either level after an ambiguous transfer. */
> +		if (rt5677->yoga_book && (offset =3D=3D RT5677_GPIO3 || offset =3D=3D =
RT5677_GPIO5) &&
> +		    (mask & RT5677_GPIOx_OUT_MASK) && !(val & RT5677_GPIOx_OUT_MASK)) {
> +			rt5677->gpio_ctrl2_val &=3D ~(RT5677_GPIOx_OUT_MASK << shift);
> +			rt5677->gpio_uncertain &=3D ~BIT(offset);
> +		} else {
> +			rt5677->gpio_uncertain |=3D BIT(offset);
> +		}
> +		return ret;
> +	}

[Severity: Medium]
Should rt5677_gpio_update() taint gpio_uncertain when cache_restore_pending
is true and no bus transfer occurred?

When cache_restore_pending is set, ret =3D -EBUSY falls into the transfer-e=
rror
path and sets BIT(offset) in gpio_uncertain for any non-Yoga Book pin or any
Yoga Book OUT_HI write, even though gpio_ctrl2_val still holds the last
committed state.  rt5677_restore_gpio_outputs() then skips that pin on resu=
me,
leaving it as an undriven input after the codec reset instead of restoring
its known output state (including driving Yoga Book amplifier pins low after
a failed enable).

Returning -EBUSY before the transfer-error path would avoid tainting
gpio_uncertain when no transfer was attempted.  Hardcoding yoga_book with
RT5677_GPIO3/RT5677_GPIO5 active-high polarity here also duplicates
board-specific GPIO policy owned by cht_rt5677_get_gpios() in the generic
codec driver.

[ ... ]

> @@ -5340,6 +5475,8 @@ static int rt5677_resume(struct snd_soc_component *=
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
Can a concurrent GPIO update race with rt5677_resume() between
rt5677_restore_gpio_outputs() releasing gpio_lock and cache_restore_pending
being cleared?

CPU0                            CPU1
rt5677_resume()
  rt5677_restore_gpio_outputs()
    lock(&rt5677->gpio_lock)
    regmap_update_bits(...)
    unlock(&rt5677->gpio_lock)
                                rt5677_gpio_update()
                                  lock(&rt5677->gpio_lock)
                                  cache_restore_pending =3D=3D true
                                  ret =3D -EBUSY  <-- no HW write,
                                                    mutates SW state
                                  unlock(&rt5677->gpio_lock)
  WRITE_ONCE(..., false)

rt5677_restore_gpio_outputs() drops gpio_lock before returning, and
rt5677_resume() only clears cache_restore_pending afterwards (after a
possible dev_err() call).  A concurrent rt5677_gpio_update() in that gap
rejects the write with -EBUSY without touching hardware while still mutating
gpio_ctrl2_val or gpio_uncertain after the restore has already run, leaving
software and hardware state out of sync.  Clearing cache_restore_pending
inside rt5677_restore_gpio_outputs() while still holding gpio_lock would
close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225212705.6786=
2-1-mauriziocasciano7@gmail.com?part=3D10
