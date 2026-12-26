Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295990;
	b=eA3SAuUw37V+X2ZHhwoq8j0HI3eDzv/yus4in+uguc5k0+sSR6ix6QGe2Zn40j+IxOK3
	 bp480H/N7cTBo//MJlaoIW1Rkf8OE5qSpX+QcIrek+aVM0tseh1Upl/gnNJZYDDi4fczC
	 tfZ/BrWJGNl/Nqoolrg8BRTpZPinvhUP88kFzmDlgUYGnMzhdXkC/LEcTYAjYE8EfHvIb
	 VKiBGntVSwO3B6VorTYDapo3F+ix/HAHuODXFTm5nKQOskkMqhEYqMTpkAENiK9UDer16
	 NWYq2SzWmEYax1dmHHtgEiGA4gcMBi5J4rYHMj4iPvsOiXW9Y/LNT1YYgK0qWvUmBYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CXae3tp/2QYZif5bymNv98KAPu7LIk99N/NKB9qB4y0=;
	b=0Uc6ZDjZ6HxoSPTajq2ceLM7umj4TuRl41Ra1w0pX2ccS8FINbFhm6MfkQcnOBVq8o9s
	 hEeX6DMCYSN/nC7aKXW2ZFsJB4TPbGnu2PhG8VqmxD+UMyJwM1Pa9nLNr/05IrXMoD7Y8
	 DgJ3nqTZVQ7Gfzv2kBVvKel4EdEe/AvzkMUlTiHRgcsq8UggZfo2Vt/TLnYtwzSTUyacp
	 fGA8EhmiKF7nHje6WPNl+xd0NhlY/S1oHlrmSDLR0JqdLTsUqaIPKe/EQszMbSdvOgJbx
	 zOd93xhwKAQPEtLJhSXFaAsxI3q81NMfCytqjjLmbwQHRLHPQgRzgM6Xy2Vkdc/1j9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsEQEqac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AF6606A31A;
	Sat, 26 Dec 2026 14:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsEQEqac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D18A1F000DA;
	Sat, 26 Dec 2026 14:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798295989;
	bh=CXae3tp/2QYZif5bymNv98KAPu7LIk99N/NKB9qB4y0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QsEQEqacxMIqCAdp20SLrESDJWgqHnGoeTLGLgLFRMJjfR0LZNBhC1WetU8l89+DW
	 pucaVteHmzr65nkoR4tDyY7Qe6ui/zql+TmlMt51W3s+oyVJs4GHtCqb42CRvbMzoP
	 OAWlCjKE+EfHBpIxkJZ1LLm+DRhFN8a3t3VYUAJCezM5Y0lATCI2mWPZDxBgQD5WDA
	 XYvJfkFsh1PQpcTDcfhxxKsMyz9daGlHiCxUnQamsaIdunaMinAghkDC8USZrw8+bP
	 VbqbY8plap5WO32AlQMQhKLynmF8cmvn+/XPoM6lvkdPGnWsH+i/w/CtydQ+vSqsTS
	 pDwjRilDGbnqw==
Message-ID: <sashiko-outbox-289042@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 10/11] ASoC: rt5677: Restore GPIO outputs on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226141704.961205-11-mauriziocasciano7@gmail.com>
References: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
 <20261226141704.961205-11-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 14:39:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: rt5677: gpio_dir_valid not re-set after resume restore
- [Medium] ASoC: rt5677: rt5677_power_off() races with gpiolib and
  leaves stale cache
--

commit 1bd1c2dd0e0256c78604c500b0f014c060a2dc6f
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Restore GPIO outputs on resume

This commit tracks RT5677 GPIO1 through GPIO5 output state under a mutex
and restores those outputs after regcache_sync() on resume, while blocking
gpiolib accesses during codec reset and cache recovery.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 355b04080e6da..48532b3babf68 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -5342,6 +5452,49 @@ static void rt5677_remove(struct snd_soc_component=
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
Should rt5677_power_off() also block gpiolib and clear gpio_dir_valid
before resetting the codec?

On non-Yoga-Book boards, rt5677_remove() calls rt5677_power_off() while
the devm-registered gpio_chip is still live.  Because rt5677_power_off()
writes RT5677_RESET and powers down the codec without taking gpio_lock or
setting cache_restore_pending, in-flight gpiolib callbacks can race with
the reset and power-down.

Leaving gpio_dir_valid set also causes subsequent
rt5677_gpio_get_direction() calls to return the stale cached direction
even though RT5677_GPIO_CTRL2 has been reset to inputs.

> +
> +static int rt5677_restore_gpio_outputs(struct rt5677_priv *rt5677)
> +{
> +	int ret =3D 0;
> +
> +#ifdef CONFIG_GPIOLIB
> +	unsigned int mask =3D 0;
> +	unsigned int i;
> +
> +	guard(mutex)(&rt5677->gpio_lock);
> +	/* Reset invalidates direction samples, including skipped outputs. */
> +	rt5677->gpio_dir_valid =3D 0;
> +	for (i =3D 0; i < RT5677_GPIO6; i++) {
> +		if (rt5677->gpio_uncertain & BIT(i))
> +			continue;
> +		if (rt5677->gpio_ctrl2_val & (RT5677_GPIOx_DIR_OUT << (3 * i)))
> +			mask |=3D (RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK) << (3 * i);
> +	}
> +
> +	if (mask) {
> +		int attempt;
> +
> +		for (attempt =3D 0; attempt < 3; attempt++) {
> +			ret =3D regmap_update_bits(rt5677->regmap, RT5677_GPIO_CTRL2,
> +						 mask, rt5677->gpio_ctrl2_val);
> +			if (!ret)
> +				break;
> +			usleep_range(1000, 2000);
> +		}
> +	}
> +#endif
> +	WRITE_ONCE(rt5677->cache_restore_pending, false);
> +	return ret;
> +}

[Severity: Medium]
Should rt5677_restore_gpio_outputs() re-set the restored bits in
gpio_dir_valid after regmap_update_bits() succeeds?

Clearing gpio_dir_valid to 0 without re-setting it for restored outputs
means that on a second suspend with no intervening GPIO write,
rt5677_gpio_get_direction() bypasses the gpio_dir_valid fast path and
returns -EIO while cache_restore_pending is true.

This also contradicts the commit message's statement that GPIO1 through
GPIO5 report the saved direction while restore is pending.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226141704.9612=
05-1-mauriziocasciano7@gmail.com?part=3D10
