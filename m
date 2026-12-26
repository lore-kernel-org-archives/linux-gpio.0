Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798287979;
	b=tUMjcVSw/cOB4bVZZFV5ARY1k/tUTDLJZhLZKvgLkrkqlo8bbWM3NDq0ds+/FQBXj5Sf
	 I//aMH/gVsLSwVoDTgKbjFtEh2fbWyCvP5yDpwIp0LtSf3LAwmLRZw3v5270OzwRZ5WRh
	 n8pvj+146NOE5pcqWPdZtWHRzc3QvkDDgsnxcFq9TSiwVAidaotXiNk9LTrMj+defIU72
	 UufCP7fUyy7TdHQqNub5C80xVvY1RiwRi797GV8z58XBJND4W40ITG5g+k1seRyEQTV2w
	 shCFa5ordNngsYB9L+w1c80GuXJP6wu/c1HzEwthNast8F44lcOn2SB7DejyR5e2iHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287979;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qmauDGy8wsmR8DOYH9xW47KARQ686OOAc5cR1ImbeiY=;
	b=V+ifD3zdXKmRAXsT72XEHULszNPGYneOxTOe/OuLFajLsdh3KPuwSb+Ro06mPlMy2lEw
	 ygpjJaHiyvKiNP8gNC5wn8S5X2RGw8YlnrnEs+NvBjzTUsf/L8sR93ALKsqFPqqzStUbz
	 8pBhTUSM6RCe1strRk0JBYGWHrfsGCGlZLuV1KGf4CHKmRtczUq6aPjTPb/pRQy1iPBH7
	 k60hXyJ/r+8TPvelw6lfOXdvFhbrvpEfPfp1iqBW1hGDZvgt5Dwg9GNAlC/OtIhT+Je3O
	 p9LwHxEb0ewVme3RHwBd6oRY/FRm88VOWcEU2rLySW6TZ6Frl5RcJ8jBlaGP22BuYGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0xNuNpv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9E4606A31A;
	Sat, 26 Dec 2026 12:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0xNuNpv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A25731F000DA;
	Sat, 26 Dec 2026 12:26:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798287978;
	bh=qmauDGy8wsmR8DOYH9xW47KARQ686OOAc5cR1ImbeiY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F0xNuNpvV+yu/XYndfYi7E717p0UIc1r+f5ZU4NgSg3P1PRJhA0vUEfbSSqAqFr7m
	 D5G7JQangH/+aAoqu+AaBITcExcO6y+e8FC69YZ7V6btIo8OHczSTqObnL2nKsZ8jq
	 Y9twTfC2rFyv6c/fvdLhZnu9x+glXWRnvouhTDhO6VH8JGnp+DHihZ14n1TwRNYpNk
	 kmwUP0RNe95LX7hhHq552dAeAEDPWV+jaaEJgjtveb+KAzHNut2Fzd+au3WVKPtuzt
	 C6Vjc9zDi0D31kBYlxdOiZDb4OKCCQ+SDL8PJBIq1alTUBNlkhBDCi8PI9PQop2IhG
	 TsbYgMFKyu7MQ==
Message-ID: <sashiko-outbox-288935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 10/11] ASoC: rt5677: Restore GPIO outputs on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226120410.773986-11-mauriziocasciano7@gmail.com>
References: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
 <20261226120410.773986-11-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 12:26:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: rt5677: rt5677_gpio_get_direction() ignores
  gpio_uncertain
--

commit 27fe9a01c0ec893e9197c1fbaad31a00fce077f9
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Restore GPIO outputs on resume

This commit tracks GPIO1 through GPIO5 output state under a mutex and
restores those outputs in RT5677_GPIO_CTRL2 on resume after regcache_sync().
It also blocks volatile GPIO accesses during cache recovery and updates
cht_rt5677 to reprogram output direction on amplifier transitions.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index def30366d717a..e6dfede32e33d 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -5144,6 +5228,13 @@ static int rt5677_gpio_get_direction(struct gpio_c=
hip *chip, unsigned int offset
>  	unsigned int reg =3D bank ? RT5677_GPIO_CTRL3 : RT5677_GPIO_CTRL2;
>  	int ret;
> =20
> +	guard(mutex)(&rt5677->gpio_lock);
> +	/* Suspend can intervene between request and gpiolib's direction query.=
 */
> +	if (!bank && (READ_ONCE(rt5677->cache_restore_pending) ||
> +		      (rt5677->gpio_ctrl2_val & BIT(shift))))
> +		return rt5677->gpio_ctrl2_val & BIT(shift) ?
> +			GPIO_LINE_DIRECTION_OUT : GPIO_LINE_DIRECTION_IN;
> +
>  	ret =3D regmap_test_bits(rt5677->regmap, reg, BIT(shift));
>  	if (ret < 0)
>  		return ret;

[Severity: Medium]
Can rt5677_gpio_get_direction() report GPIO_LINE_DIRECTION_OUT for an
uncertain pin that is actually an input in hardware?

When a write to an output pin fails in rt5677_gpio_update(), gpio_uncertain
is set while RT5677_GPIOx_DIR_OUT remains set in gpio_ctrl2_val.  If the
codec then suspends and resumes, hardware reset clears RT5677_GPIO_CTRL2 to
inputs and rt5677_restore_gpio_outputs() skips the uncertain pin.

Once resume clears cache_restore_pending, the gpio_ctrl2_val check here sti=
ll
bypasses regmap_test_bits() and reports GPIO_LINE_DIRECTION_OUT, leaving
gpiolib's direction state out of sync with the hardware.

Checking !(rt5677->gpio_uncertain & BIT(offset)) before trusting
gpio_ctrl2_val when cache_restore_pending is false would let uncertain pins
read the hardware direction.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226120410.7739=
86-1-mauriziocasciano7@gmail.com?part=3D10
