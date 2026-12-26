Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798299955;
	b=az8mX3HbOOwIMbqnYMnI7XWsWZU5+rX7W4XDW2qY7JKBlK0XCHmg339WiKmqAM0RPBUM
	 vnSe/+KXvARtR/lhwzo/LI2FMqz4z3q1a2fj0nKkZ7b8IW5HWWx/y5XGAzqQ3DThifEVT
	 rCA6Kk6YBswM5Ao3ZuTWiPeaRVdqKZo0juAPRkPlyL9JCjueWQz7x6trEeu+gogyYL/Xk
	 0L0dljAr9ITtm2vQbd3zQMa3yFgElgmjPSt7txv09Mls6kMcbEJmtEXAdCygachuHbOpn
	 wTEOZMjo3+vum0OLXdBdi20Jy69sZ9eJJi6HjdWhA0Dz7KUDX9PjUlxOKcrRhue1s9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798299955;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DP1aOeRRsF6WuLY+dw+dwPeXrTtJSdnKpsH+1QyZ2wo=;
	b=RR5D5fy5+ci9szNqAo0a/Ale4v/Wl+lCaSF8oIafTJxAB7I3LccxrRY/2Iks1jIGQHgP
	 8ppwnPL37zKRjVTajLOe1eMyiB7aX3QlPVxztt9r9kvSRE6jhunyTOS5CB/TXaD+fhD1h
	 WCDD14o5CK/qtV/zfeQIVo6ek1iUXd8bVRK2T8FnJTH7CNhdqi5/TuPt0dEk6qx6y8g2s
	 q9u25zELy1Pa5InKUemzE+ifvw9VFmfyUvNtYMoOlH31LEw07kOshN1DXJyW6/IbJAG35
	 P6QY4UN5flkUP54ep6SkW5piBeCTic/crABoO1gacCzDeZakHKZXLaOwJmuJGZ1GAJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pps8Axtz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13B3606A31A;
	Sat, 26 Dec 2026 15:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pps8Axtz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 785211F000DA;
	Sat, 26 Dec 2026 15:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798299954;
	bh=DP1aOeRRsF6WuLY+dw+dwPeXrTtJSdnKpsH+1QyZ2wo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pps8AxtzLjEX7t0UDplesEeQcEPXgnmVmA8/hC10axn85d85/cWt5FXs38AQkyE0h
	 LNQacAzyH4EqnD4Gqo7xipDRgz2hWSK1btra7N2+yT4Ge+tWKmllLqnb+WzXuNR0Es
	 /rEVmn1lSlUX5ssEM7Pm/q44td+AePxpEPgOWWZYTpJIM1CCm6/qDhHVAD3MV+ouRu
	 ihkalo02lLvBGc6j0UYNx8M4tdv8THcFRKsjuxj3gqNKtwhWaU6GJrImAjictqsYwL
	 pXJYBXJKjlq1VQE7i1yhiYP3B2KA5PX/O2dRdCvUaKg4mVZLQE2KuFdsgMauP4tre1
	 zmS31iHtpPhrA==
Message-ID: <sashiko-outbox-289075@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 10/11] ASoC: rt5677: Restore GPIO outputs on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226152027.1039334-11-mauriziocasciano7@gmail.com>
References: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
 <20261226152027.1039334-11-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 15:45:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: rt5677: rt5677_remove() invalidation races with
  gpiod_request_commit()
- [Low] ASoC: cht_rt5677: redundant gpiod_direction_output() in DAPM
  callbacks
--

commit df9d9bfb79765199dc478829a587c34ad6e26b1e
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Restore GPIO outputs on resume

This commit tracks GPIO1-GPIO5 output directions and levels in the rt5677
codec driver so they are restored after suspend resets the volatile
GPIO_CTRL2 register, and switches cht_rt5677 DAPM callbacks to
gpiod_direction_output().

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 6a835da702e5b..a0a2d030ab15d 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -5331,6 +5441,11 @@ static void rt5677_remove(struct snd_soc_component=
 *component)
> =20
>  	/* The Yoga Book GPIO provider outlives a sound card rebind. */
>  	if (!rt5677->yoga_book) {
> +#ifdef CONFIG_GPIOLIB
> +		/* Drain GPIO users before reset and invalidate the sampled directions=
. */
> +		guard(mutex)(&rt5677->gpio_lock);
> +		rt5677->gpio_dir_valid =3D 0;
> +#endif
>  		rt5677_power_off(rt5677);
>  		/* The next bind reuses this I2C device and its register cache. */
>  		WRITE_ONCE(rt5677->cache_restore_pending, true);

[Severity: Medium]
Can zeroing gpio_dir_valid in rt5677_remove() race with a concurrent
gpiod_request_commit() and leave gpiolib with a stale direction flag?

gpiod_request_commit() calls rt5677_gpio_request() and then
gpiod_get_direction() without holding gpio_lock, ignoring any error from
gpiod_get_direction():

CPU0                                    CPU1
gpiod_request_commit()
  rt5677_gpio_request()
    lock(&rt5677->gpio_lock)
    gpio_dir_valid |=3D BIT(offset)
    unlock(&rt5677->gpio_lock)
                                        rt5677_remove()
                                          lock(&rt5677->gpio_lock)
                                          gpio_dir_valid =3D 0
                                          rt5677_power_off()
                                          cache_restore_pending =3D true
                                          unlock(&rt5677->gpio_lock)
  gpiod_get_direction()
    rt5677_gpio_get_direction()
      returns -EIO                      <-- desc->flags not updated

Because gpiod_free_commit() preserves GPIOD_FLAG_IS_OUT across free, an
ignored -EIO leaves desc->flags out of sync with the hardware and
gpio_ctrl2_val after rebind.  Later gpiod_set_value_cansleep() calls on an
output line can then fail with -EPERM.

Using rt5677_gpio_block() here instead of clearing gpio_dir_valid would
preserve the request sample while unbound, since
rt5677_restore_gpio_outputs() already resets gpio_dir_valid on recovery.

[ ... ]

> diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards=
/cht_rt5677.c
> index 1b173d36cd501..824bbcb06a6d5 100644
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
Are these gpiod_direction_output() calls redundant with the rt5677 codec
changes?

cht_rt5677_get_gpios() requests gpio_hp_en and gpio_spk_en2 with
GPIOD_OUT_LOW.  In rt5677.c, rt5677_gpio_update() promotes
rt5677_gpio_set() writes to set RT5677_GPIOx_DIR_OUT, and
rt5677_gpio_get_direction() preserves GPIOD_FLAG_IS_OUT on failed restore.

Because gpiod_set_value_cansleep() already reprograms both direction and
level, calling gpiod_direction_output() on every headphone and speaker
DAPM transition unnecessarily emits GPIO_V2_LINE_CHANGED_CONFIG
notifications to userspace watchers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226152027.1039=
334-1-mauriziocasciano7@gmail.com?part=3D10
