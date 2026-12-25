Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158784;
	b=2EH8aXp0S397v9O9tYqCWrJNi+7SEeFfdK2DA35QNWt3FFoNFmKn/prgc337bHsy8k/P
	 CA+2WxGuA5chn4LThsaIpbxXwqPhb1jfa+Pcj3QiNPsnkrCv0Wl61OdlaWJeS4wW81qAU
	 LanmzoM5VgqnSTV2OfMPUnSjSX8t+7FRPuEBt9xIp6r6q5qt0Wd96WG3Sg1hJVMvn6fdz
	 goTepuA6XJKinVdNm/YM+6rZ45a8Lnsi/m/fMI8QX0FRFYhVWDcUY8eHNcJRnep07gX6q
	 g6g4cY10Xa2PBlMsz705cHhTm5fetX1grc0+rwP8Yh2cVJFKlhOMhbPlb/if0WqpyuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158784;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7FnUia/0RHTWr3U1RgqwW3FBZnRNyYtchHBsVUHbA10=;
	b=fK/MacB5cXYqKvwj9QSxaeKm7UivJn4mw2jnEbC1kM8HTSQP64RIW6BTJyBtS+++fGxL
	 GqS8HlLerz7edjtG3NJs/xdpfOQdFx2l34ZoWWGAdh64weHwVJs5AZkNwVwLUs5CJa1NL
	 eMM3wMffJHYewIo42iZe7wagHzycH/4zdrad3pAJuXA1GQaWXZBQIcLdS+WmbXNs2B519
	 G9hg/uKKmg54Qk43WKSylAjIsPCwpbWvUH4R0M1E0z/GcM6hHRVfCivuQ+2rXpXDwUMUM
	 Esev8oF7X7SeurhF5+vLxVOFuuBPwnYbrnbHWL6Od094FD3KC9x3usg8eIC0ueWXteQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYSIexFx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0798E606A31A;
	Fri, 25 Dec 2026 00:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYSIexFx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B5201F000D9;
	Fri, 25 Dec 2026 00:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798158783;
	bh=7FnUia/0RHTWr3U1RgqwW3FBZnRNyYtchHBsVUHbA10=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZYSIexFxMAwAJ+Nmsij9ui7/ByczEXAyItAAuAz1wJ3Bnvnv5fQR6LxleZJmVeUGu
	 vai69pD0ifpBJx3hoZHBsj/MOCFSBXjkVRL3Nmcs2EghYXWx9fE9eUQli/m3DDVaol
	 VkdfWI6t6Liym/hbUIfRy41awzUZ9zvRCgTWLBt0LaQ0oUP9lD0g49kNW1ezIfkhl8
	 yIVPHu/khjftH5taI6U9XhpzntKzir7a2Q17LZ4q4hb32IdGx/LBiC6MeZFTEElph7
	 YvBcinMzZRqtCaR4gM58cN6exganVKzZBj/HtZHG3iZIqy5MI3QjwmhJQtRPPRpMZO
	 SQNDpcfw+mqVw==
Message-ID: <sashiko-outbox-287786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 10/10] ASoC: rt5677: Restore GPIO outputs on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261224235131.607267-11-mauriziocasciano7@gmail.com>
References: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
 <20261224235131.607267-11-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 00:33:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: rt5677: rt5677_gpio_get() races with codec resume and
  reads reset state
- [Medium] ASoC: rt5677: -EBUSY in rt5677_gpio_request() breaks
  nonexclusive gpiolib
- [Low] ASoC: rt5677: rt5677_gpio_get_direction() -EBUSY desyncs
  GPIOD_ASIS flags
--

commit aee3a50bba214319777ed49722d636914a901e75
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Restore GPIO outputs on resume

This commit tracks GPIO1 through GPIO5 output directions and levels
configured via gpiolib under a mutex and restores them from
rt5677_resume() after regcache_sync().  It also blocks GPIO requests,
updates, and direction reads while cache restoration is pending.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 98f7b533a11de..76245f2f0dd7b 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c
> @@ -4918,6 +4918,69 @@ static int rt5677_update_gpio_bits(struct rt5677_p=
riv *rt5677, unsigned offset,

[ ... ]

> +static int rt5677_gpio_request(struct gpio_chip *chip, unsigned int offs=
et)
> +{
> +	struct rt5677_priv *rt5677 =3D gpiochip_get_data(chip);
> +	unsigned int mask, val;
> +	int ret;
> +
> +	if (offset >=3D RT5677_GPIO6)
> +		return 0;
> +
> +	guard(mutex)(&rt5677->gpio_lock);
> +	if (READ_ONCE(rt5677->cache_restore_pending))
> +		return -EBUSY;

[Severity: Medium]
Does returning -EBUSY from rt5677_gpio_request() break consumers that pass
GPIOD_FLAGS_BIT_NONEXCLUSIVE, such as regulator-fixed?

gpiolib treats -EBUSY from gpiod_request() as an already-requested shared
line:

drivers/gpio/gpiolib.c:gpiod_find_and_request() {
	...
	if (ret) {
		if (!(ret =3D=3D -EBUSY && flags & GPIOD_FLAGS_BIT_NONEXCLUSIVE))
			return ERR_PTR(ret);
		...
		return desc;
	}
}

When rt5677_gpio_request() returns -EBUSY, gpiod_request() drops the module
reference and skips gpio_device_get(), yet gpiod_find_and_request() still
returns desc without GPIOD_FLAG_REQUESTED, without configuring the line, and
without recording it in gpio_ctrl2_val.  When the consumer later calls
gpiod_put() -> gpiod_free(), both module_put() and gpio_device_put()
underflow their reference counts.

Returning -EAGAIN instead of -EBUSY avoids colliding with gpiolib's
nonexclusive check.

[ ... ]

> @@ -4968,6 +5031,11 @@ static int rt5677_gpio_get_direction(struct gpio_c=
hip *chip, unsigned int offset
>  	unsigned int reg =3D bank ? RT5677_GPIO_CTRL3 : RT5677_GPIO_CTRL2;
>  	int ret;
> =20
> +	guard(mutex)(&rt5677->gpio_lock);
> +	/* Do not report the reset direction while resume is in progress. */
> +	if (!bank && READ_ONCE(rt5677->cache_restore_pending))
> +		return -EBUSY;
> +
>  	ret =3D regmap_test_bits(rt5677->regmap, reg, BIT(shift));

[Severity: Low]
Can returning -EBUSY here leave GPIOD_FLAG_IS_OUT out of sync with
hardware and gpio_ctrl2_val for a GPIOD_ASIS consumer?

gpiod_request_commit() calls gc->request() and gpiod_get_direction()
separately and ignores errors from gpiod_get_direction().  A non-probe
caller such as acpi_gpio_adr_space_handler() can race with suspend:

CPU0 (GPIOD_ASIS consumer)        CPU1 (suspend)
gpiod_request_commit()
  rt5677_gpio_request()
    samples GPIO_CTRL2
                                  rt5677_suspend()
                                    rt5677_gpio_block()
                                      cache_restore_pending =3D true
  gpiod_get_direction()
    rt5677_gpio_get_direction()
      returns -EBUSY  <-- GPIOD_FLAG_IS_OUT left stale

Because gpiod_free_commit() preserves GPIOD_FLAG_IS_OUT across free and
re-request (or hardware direction may have been changed externally),
skipping the flag update leaves desc->flags permanently mismatched after
resume.  Later gpiod_set_value_cansleep() calls either fail with -EPERM or
write the output level bit of a pin still configured as an input.

Since rt5677_gpio_request() already recorded the direction in
gpio_ctrl2_val under gpio_lock, reporting the direction from gpio_ctrl2_val
while cache_restore_pending is set avoids the desync.

[ ... ]

> @@ -5164,6 +5263,8 @@ static int rt5677_resume(struct snd_soc_component *=
component)
> =20
>  		regcache_cache_only(rt5677->regmap, false);
>  		ret =3D regcache_sync(rt5677->regmap);
> +		if (!ret)
> +			ret =3D rt5677_restore_gpio_outputs(rt5677);
>  		if (ret) {
>  			WRITE_ONCE(rt5677->cache_restore_pending, true);
>  			regcache_cache_only(rt5677->regmap, true);

[Severity: Medium]
Can rt5677_gpio_get() race with this resume path and read transient
post-reset pin levels?

snd_soc_card_resume_deferred() runs rt5677_resume() asynchronously after
userspace and other drivers have resumed.  Unlike the other GPIO callbacks,
rt5677_gpio_get() does not acquire gpio_lock or check cache_restore_pending
before reading volatile RT5677_GPIO_ST:

kworker (deferred resume)         CPU1 (GPIO consumer)
snd_soc_card_resume_deferred()
  rt5677_resume()
    regcache_cache_only(..., false)
    regcache_sync()
                                  rt5677_gpio_get()
                                    regmap_read(..., RT5677_GPIO_ST)
                                      <-- reads reset pin state
    rt5677_restore_gpio_outputs()

As soon as regcache_cache_only(..., false) runs, a concurrent
rt5677_gpio_get() hits hardware before rt5677_restore_gpio_outputs()
re-enables GPIO1 through GPIO5 outputs (or before regcache_cache_only(...,
true) on restore failure), returning reset pin values instead of -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224235131.6072=
67-1-mauriziocasciano7@gmail.com?part=3D10
