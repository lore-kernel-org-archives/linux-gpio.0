Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798323556;
	b=nqgwlzzx6nmIQ0/5UzRQBSYXWzTWC2oLqw9AbLTtbpjMyWWuTyw0Hvy5vjZ3WJf/OPh4
	 FXkg0p8dIa9zNd5Yqg3NvLrfF6T0szgTxge+2RiMmYKnPOGGB+/9JJWGo1CUQXou2mdJM
	 fNm1ZImMuna0c29WWDCdCm0vy/ZdMd5/9cBvxvUhObhv4yrqQ3j7v5c+I6ytNSCBOAOeK
	 n6lcbBTOoXixkjQ3tWvKrixB9SdnG/h7rJc6XctE3rElLX38UCtHci9M0b7BvvJQw3jf4
	 O0N4OdU+LRzBJEhWb9nk6AZItJZJkZ3XzoR+9Md8kUl5uxYM+3qVf5u6SybaTIwTLjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323556;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MyAnU3kBbAk12HV3vMzuStPgk5eaDxwDwli+9iE435g=;
	b=ia61FixIYzA070uCBVamA7Z8pGd9ROci0u+ArlIqlq4JR+w1VpISibEsWZEzO+ygmV24
	 5/ytEw4hWBBOUILvOqYINMRodMJiWw283nhw18FNqS418+oPkEs8lP2WV13uj8QHMTALC
	 Fj4TEEPrQXYexjfHMp83rjzkD5n4IpC9ZabDrO+ErEQQH0u7Rxmdv+UEIqRM7FFkmw2SF
	 XM5zxIue6yIFPiK7mLkBlm/iGfcCdl2oHiJn5JW0ajo9hU5wbQ4mlhlLg77J0MpDid+b2
	 oe3YAYTygTpLLDQFCdfhXLg/00vIdvJ6ejsiWhS54Eq/ae69bFSmxnDkyw49F2Ws5Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFNy+x09;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF39D606A31A;
	Sat, 26 Dec 2026 22:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFNy+x09
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CAA61F000D9;
	Sat, 26 Dec 2026 22:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798323556;
	bh=MyAnU3kBbAk12HV3vMzuStPgk5eaDxwDwli+9iE435g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LFNy+x09kk8CE607Y6KPjlgohpZnhIR72DQb3r4BRLkYdS/sbtEmGPaaOPGmaxuFY
	 /BPe/tGaumZ7lgvYOcsysTXEKqjVRNmIYFt1Eya/qqQN0/WGB9dmlGlyl5qwOSbwrV
	 GhA8uAPhbUV3cz447ZUZYEiOfQ/SuN9LIVq45rvlLPQj/GEx4DIn9DSwyF7uHQ9HYS
	 2QMoL9Q1ZEdyqWF5IdYOFBps70k/MNfcptTS+a8gjLMLdfhf6lh+XviYbWoZewMH3Z
	 qzxnKlScp0BVzRsQTvZW9fb8YUq18H5i2kSRUfFvS+o4E7/PpRn0PMjh1MPyojUu4b
	 jSoyTg7OdzMQw==
Message-ID: <sashiko-outbox-289279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 10/12] ASoC: Intel: cht_rt5677: Resolve board GPIOs
 without codec reprobe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226215405.1641970-11-mauriziocasciano7@gmail.com>
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
 <20261226215405.1641970-11-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 22:19:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: rt5677: use-after-free of rt5677->component in DSP I2C
  teardown
--

commit e3e8ca8f7505b47ca9199bee386f2face4137b80
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe

This commit moves the Lenovo Yoga Book ACPI GPIO mapping into the RT5677
codec driver, requests the remaining board GPIOs via a private software node
at link init, and adds core and codec serialization for card bind, unbind,
and PM transitions.

Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.c=
om/

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index fe2eef45715c9..10f21003f6201 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -6137,7 +6234,18 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
>  			RT5677_MICBIAS1_CTRL_VDD_MASK,
>  			RT5677_MICBIAS1_CTRL_VDD_3_3V);
> =20
> -	rt5677_init_gpio(i2c);
> +	if (rt5677->yoga_book) {
> +		ret =3D devm_add_action_or_reset(&i2c->dev, rt5677_power_off, rt5677);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret =3D rt5677_init_gpio(i2c);
> +	if (ret) {
> +		if (rt5677->yoga_book)
> +			return dev_err_probe(&i2c->dev, ret, "Cannot register amplifier GPIOs=
\n");
> +		dev_err(&i2c->dev, "Failed to add GPIOs: %d\n", ret);
> +	}
>  	ret =3D rt5677_init_irq(i2c);
>  	if (ret)
>  		dev_err(&i2c->dev, "Failed to initialize irq: %d\n", ret);

[Severity: Medium]
Can rt5677_power_off() dereference a freed rt5677->component during Yoga Bo=
ok
I2C device teardown?

devm_add_action_or_reset() registers rt5677_power_off() before
devm_snd_soc_register_component(), which allocates the component via
devm_kzalloc_obj().  During I2C teardown, devres unwinds in LIFO order:
rt5677_remove() runs and skips rt5677_power_off() on Yoga Book, then the
component is freed while rt5677->component still points to it.

If the codec was in DSP mode and rt5677_release_dsp() failed in
rt5677_remove(), rt5677->is_dsp_mode stays true.  When rt5677_power_off()
then calls regmap_write(rt5677->regmap, RT5677_RESET, 0x10ec), an I2C error
in rt5677_dsp_mode_i2c_write_addr() dereferences the freed component:

sound/soc/codecs/rt5677.c:rt5677_dsp_mode_i2c_write_addr() {
	struct snd_soc_component *component =3D rt5677->component;
	...
	if (ret < 0) {
		dev_err(component->dev, "Failed to set addr msb value: %d\n", ret);
		return ret;
	}
}

This triggers a use-after-free in rt5677_dsp_mode_i2c_write_addr() (and
likewise in rt5677_dsp_mode_i2c_read_addr()).  Using rt5677->dev instead of
component->dev in those DSP I2C helpers avoids touching the component after
it is freed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226215405.1641=
970-1-mauriziocasciano7@gmail.com?part=3D10
