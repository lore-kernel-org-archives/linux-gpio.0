Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798306913;
	b=Rl35hG8ewkz/XmD3bO34ESOW+z41UN8xhZfWUvowEfGBjkhhkrWRru645KwlYoSgDQ8n
	 i9Oo2YLl/KJfGl69Kqb3ZCc5Yw8bN2VRjqyACNRqgsKAoO3SAmfHPBWYh6JBnwS+JPe8Y
	 ymLkNauX7OwBxiXXInGxEXWvw/R8fpGLrZxLn8mVtVR7b/tHI3HiJ5XOPWWW4CcCm4Bzp
	 OTEGYT8Vk8PjdLN4IhaZu+Ov4vdCR0LFBX2ayd1+a+Z7c8VH71BupLwAtticDlJUeyCOF
	 yixRnvhG0CCDz96RYdjLZxbJXyUdH//N0bwo38hTPHvAAjmw4P3ieSwge2vidPWo+mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798306913;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jFrMa/RlmUx2PiWGnagvmOcYt6UOD3PzPA4B5uvKjZo=;
	b=pAQorGgNbYm41kHG7Ubeb2PWpTHj4zpEm2vqSTIo7zRTqPD7yk4rad5KYy4zQLUZXtNa
	 4m89OmGf263yW5CwbBhCZxQPLVVT2vWqw20bGeuw3vdC4iQ8SM+BPLXSnDfU8b7dDQjKZ
	 Fs7hrNFiGldVq0JyB/ZPltZDDl5X846gPvCaNH2KJltmP128q06c0CajrAB6l/ZXq1lP7
	 hlRxPod7dg3krcrqcNF+n1A7+l0KcvquX4/69ra3i84DOkCXDQHqE639eoRrnTsYi3NPt
	 kWrUm/d4OBWERFmKanE+6jX4xXZJIUooZ93J0W4hsJPEBhv5/gd8ZI6CpEPCtlfibWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jolDBCv2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77869606A31A;
	Sat, 26 Dec 2026 17:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jolDBCv2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 243C01F000D9;
	Sat, 26 Dec 2026 17:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798306913;
	bh=jFrMa/RlmUx2PiWGnagvmOcYt6UOD3PzPA4B5uvKjZo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jolDBCv2p1hp758/DzJmzD4FuQCICPdmdoyvgavV/pl8G+oorMMIiUwgYPw80oJso
	 Y/gT0ZyHYE9Thx6LpBZuOJ8uquD8Ef27SPel7whyPTfuES0GoTT2pUT0ovyGHZlGLb
	 VjJNnqhwPe7LzNf7oTGb68laVtcWOmhvgB45R/ycjHdoJx0S0vZc11cqTXR+cg8QNN
	 AMcU7h+PYk6dm44qh+K/6P/o4CBbwGf63hZJLsCBaNEvcELZ6/4yBQQpUpSH3A0mGW
	 3Zbky7VpjeAkztS5OGxPA9BUzksjWFsV1fAjId7V7095wi3PIYGw7D7mt+o8gNHNF/
	 MvEnTxuaWkahQ==
Message-ID: <sashiko-outbox-289136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 10/11] ASoC: rt5677: Restore GPIO outputs on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226171717.1271512-11-mauriziocasciano7@gmail.com>
References: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
 <20261226171717.1271512-11-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 17:41:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: rt5677: rt5677_gpio_get_direction() returns -EIO after
  failed input
- [Low] ASoC: cht_rt5677: redundant gpiod_direction_output() in DAPM
  events
--

commit e86d38c8779dbd03cc74d670b3cf34b1f4112b67
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Restore GPIO outputs on resume

This commit tracks gpiolib-configured outputs for RT5677 GPIO1 through
GPIO5 under a mutex so they can be restored after suspend resets the
volatile GPIO_CTRL2 register, and switches cht_rt5677 DAPM callbacks to
gpiod_direction_output().

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 2843b4224fe51..9b9321b1910a3 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c
> @@ -5110,6 +5110,91 @@ static int rt5677_update_gpio_bits(struct rt5677_p=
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

> +	/* A failed write can change the hardware despite the error. */
> +	rt5677->gpio_dir_valid &=3D ~BIT(offset);
> +	ret =3D rt5677_update_gpio_bits(rt5677, offset, mask, val);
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

[ ... ]

> @@ -5158,12 +5247,30 @@ static int rt5677_gpio_get_direction(struct gpio_=
chip *chip, unsigned int offset
>  	unsigned int shift =3D RT5677_GPIOx_DIR_SFT + (offset % 5) * 3;
>  	unsigned int bank =3D offset / 5;
>  	unsigned int reg =3D bank ? RT5677_GPIO_CTRL3 : RT5677_GPIO_CTRL2;
> +	bool output;
>  	int ret;
> =20
> +	guard(mutex)(&rt5677->gpio_lock);
> +	output =3D !bank && (rt5677->gpio_ctrl2_val & BIT(shift));
> +
> +	/* Use the request sample even if the next bus access would fail. */
> +	if (!bank && (rt5677->gpio_dir_valid & BIT(offset)))
> +		return output ? GPIO_LINE_DIRECTION_OUT : GPIO_LINE_DIRECTION_IN;
> +	if (!bank && READ_ONCE(rt5677->cache_restore_pending))
> +		return -EIO;
> +
>  	ret =3D regmap_test_bits(rt5677->regmap, reg, BIT(shift));
>  	if (ret < 0)
>  		return ret;
> =20
> +	/*
> +	 * Reset can leave a requested output as an input if restoration
> +	 * failed or was skipped. Reporting input would clear gpiolib's
> +	 * output flag and prevent the next value write from repairing it.
> +	 */
> +	if (output && !ret)
> +		return -EIO;
> +
>  	return ret ? GPIO_LINE_DIRECTION_OUT : GPIO_LINE_DIRECTION_IN;
>  }

[Severity: Low]
Can rt5677_gpio_get_direction() persistently return -EIO on a working bus
after a failed output-to-input transition?

If rt5677_gpio_direction_in() fails in rt5677_update_gpio_bits() even
though the write took effect in hardware, rt5677_gpio_update() clears
gpio_dir_valid but leaves RT5677_GPIOx_DIR_OUT set in gpio_ctrl2_val.

A subsequent rt5677_gpio_get_direction() then reads 0 (input) from the
chip while output is still true, returning -EIO until another direction
write succeeds or the line is freed.

[ ... ]

> diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards=
/cht_rt5677.c
> index 47ba0217fcddf..7257c7bdcd31b 100644
> --- a/sound/soc/intel/boards/cht_rt5677.c
> +++ b/sound/soc/intel/boards/cht_rt5677.c
> @@ -129,7 +129,7 @@ static int cht_rt5677_hp_event(struct snd_soc_dapm_wi=
dget *w,
>  	struct snd_soc_card *card =3D snd_soc_dapm_to_card(w->dapm);
>  	struct cht_rt5677_private *ctx =3D snd_soc_card_get_drvdata(card);
> =20
> -	return gpiod_set_value_cansleep(ctx->gpio_hp_en,
> +	return gpiod_direction_output(ctx->gpio_hp_en,
>  					 SND_SOC_DAPM_EVENT_ON(event));
>  }
> =20
> @@ -146,7 +146,7 @@ static int cht_rt5677_spk_event(struct snd_soc_dapm_w=
idget *w,
>  	/* Shut down both stages even if one GPIO write fails. */
>  	if (!enable) {
>  		ret =3D gpiod_set_value_cansleep(ctx->gpio_spk_en1, 0);
> -		rollback_ret =3D gpiod_set_value_cansleep(ctx->gpio_spk_en2, 0);
> +		rollback_ret =3D gpiod_direction_output(ctx->gpio_spk_en2, 0);
>  		return ret ?: rollback_ret;
>  	}
> =20
> @@ -162,7 +162,7 @@ static int cht_rt5677_spk_event(struct snd_soc_dapm_w=
idget *w,
>  	if (ret)
>  		goto disable_boost;
> =20
> -	ret =3D gpiod_set_value_cansleep(ctx->gpio_spk_en2, 1);
> +	ret =3D gpiod_direction_output(ctx->gpio_spk_en2, 1);
>  	if (ret)
>  		goto disable_boost;

[Severity: Low]
Are these gpiod_direction_output() calls needed now that rt5677 handles
direction recovery internally?

rt5677_gpio_update() already includes RT5677_GPIOx_DIR_OUT on value writes
from rt5677_gpio_set(), and rt5677_gpio_get_direction() avoids clearing
gpiolib's output flag on tracked outputs, so gpiod_set_value_cansleep()
performs the same hardware recovery.

Calling gpiod_direction_output() here causes gpiolib to emit
GPIO_V2_LINE_CHANGED_CONFIG notifications to userspace chardev watchers on
every headphone or speaker DAPM transition even though the line direction
never changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226171717.1271=
512-1-mauriziocasciano7@gmail.com?part=3D10
