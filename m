Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245674;
	b=IKV3mlrYdTQOkzpYMZQglbRKg2i6+ys3pjhKT8HWIuwFWVEXZ2Q8NhT8F34OUSRtMxY6
	 tmXj7i+emJGzKKOEwWZDTUwYAivHxgNGVcTRDlzsrW55rRRBKAw1GjXbG0Njkkf8Cr+9l
	 fSs/tGPjmyTxNz0H3AZguWvRaXef2QT11P3lz1rAQt4g7Jf18UJy6RSqy+rzeeJWk2y12
	 CRh3msnuJ9gz4mmR0PWioVwhxSk9L1d4YwiapWRC0QSVs8v014dXkrn9bTDYTflCkgIc0
	 HTfvFN6XmY7sTzgxif+pIs00YBRMI92FccC3eWS/ztm7/BKvR315bRHU6Kg9KyVUqNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245674;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y4EixQzyAjTM00FotRJrwDPok2DArzaaMhLmeKtiYkc=;
	b=GEl+NzRgyXYt4ca0AgnLM0JxtXjt4HXR33EMGOrOMxJ8kq6Rv9CaWsE5Ep6awcTF92QU
	 2edAaKcKNK2OJefSq7Y/J9Y4jMNLLZ6tzjfrW1LcpzEqeVm6VA3B7n1Va3bccfjqUe2ca
	 6roF/7u/uTNdw7USlv327ZE/WEC5VExxvK1NaPqu7kTh4FrNASCSByi/4WHX7m5/opIme
	 nDZg3Z+VPNuCnXMX5qy0jDeAHlfAp0yTLGjrXUvHMTlxIGcU+GIfn+c2QA5mFXAtxf61L
	 fdpw6aki1nxFbltVlzc99zGFeXPaH1+TojTnJ5EQkUq8fO7tdcxO9GQEAiyhhVlHplg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAIiKlV2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C6E606A322;
	Sat, 26 Dec 2026 00:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAIiKlV2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D29D1F000DB;
	Sat, 26 Dec 2026 00:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798245674;
	bh=y4EixQzyAjTM00FotRJrwDPok2DArzaaMhLmeKtiYkc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EAIiKlV2VE0uB3T2KZMl0/PITrFgTmkGTkcgQAV5JbBU1aC2u5qTA0OyZr8VDGuiu
	 lU1YJUxcUmnJM33rzIH5AuJunzK9eSdrxxzyuRyulEwW8OhKOv5bnoLUbofXyNW80O
	 g/oAEVw3AKIUFJWGUi8QNME4n4B7ZtYu/ISDQnTPJDwWLjrCNEoiJOU6kDtiKh2yOP
	 N7uz8UtezmUxZ9d4zNpZrS2JXOK3mlVPeCCFyTSOHU5IcHdLEL6168Q6cDDHuKVFfh
	 BU+GSedAEkIFRj7Wf8v+XKyW6saZfXl7RquAb/0MlRFCwR6zdMZ/j9F7p/CWqnmdzr
	 ANn2Wh7Eu2BWw==
Message-ID: <sashiko-outbox-288563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 10/10] ASoC: rt5677: Restore GPIO outputs on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226001341.211005-11-mauriziocasciano7@gmail.com>
References: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
 <20261226001341.211005-11-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 00:41:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: rt5677: rt5677_gpio_update() misses DIR_OUT when learned
  via hardware
--

commit 8aa35d6f07f9af7c942d57170d48563e13dc241a
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Restore GPIO outputs on resume

This commit tracks gpiolib-owned GPIO1 through GPIO5 output state under a
mutex and restores those outputs in RT5677_GPIO_CTRL2 after regcache_sync()
on resume. It also updates cht_rt5677 to use gpiod_direction_output() when
toggling the Yoga Book amplifier GPIOs.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index c06201e094601..824166b21ae74 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c
> @@ -5093,6 +5093,87 @@ static int rt5677_update_gpio_bits(struct rt5677_p=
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
> +	/* A value-only consumer must also recover a lost direction. */
> +	if (mask =3D=3D RT5677_GPIOx_OUT_MASK &&
> +	    (rt5677->gpio_ctrl2_val & (RT5677_GPIOx_DIR_OUT << shift))) {
> +		mask |=3D RT5677_GPIOx_DIR_MASK;
> +		val |=3D RT5677_GPIOx_DIR_OUT;
> +	}

[Severity: Low]
Can gating this on rt5677->gpio_ctrl2_val miss RT5677_GPIOx_DIR_OUT when
gpiolib learned the output direction from hardware?

If an I2C error during gpiod_direction_output() leaves DIR_OUT latched in
the codec while gpio_ctrl2_val still has DIR_IN, rt5677_gpio_get_direction()
reads DIR_OUT from hardware and lets gpiolib set GPIOD_FLAG_IS_OUT without
updating gpio_ctrl2_val.

Subsequent gpiod_set_value_cansleep() calls then omit RT5677_GPIOx_DIR_OUT,
clear gpio_uncertain, and leave DIR_OUT unset in gpio_ctrl2_val.  After the
next suspend/resume resets RT5677_GPIO_CTRL2, rt5677_restore_gpio_outputs()
skips the line and value-only writes leave it stuck as an input.

Since gpiolib already rejects gc->set() with -EPERM unless GPIOD_FLAG_IS_OUT
is set, rt5677_gpio_update() can unconditionally add RT5677_GPIOx_DIR_MASK
and RT5677_GPIOx_DIR_OUT when mask =3D=3D RT5677_GPIOx_OUT_MASK.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226001341.2110=
05-1-mauriziocasciano7@gmail.com?part=3D10
