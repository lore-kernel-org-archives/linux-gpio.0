Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319615;
	b=VPfy41fBkLyiGXgJE2NR5RdH2T28zixUNblL7VtsqcHWz0vHam7PKAEmgy02k1F7ezqA
	 7Q8yr2h9rk74rsYlpCPjqnFNt/zNMhe8lFprQ6zng68PqK2WYy7M7Xg94Iu5xh5IOXWlm
	 5xKPFSsANpzioQixSjk8d2OH8A9DQ+h10sweeQMDeStiFv1Ihr8QTS92yn+SEVYBeUN75
	 nDkf+v1Q4TId6uEGZ2fU+JAZPW8PzO/3j0o3KzLiRarf6zxlQYus6S+4eL8Dr2mP8QoNp
	 /ifKooaLWBI2FjxJmTbrHdhdvbAnDQXVvE5hiY/BPAZqLapyDEWiaCpr/+xkIZSFHXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319615;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TBvZqsP7+RHN0hmeb1fHlm+Nv8x3hGpBkPEj5iMLgm8=;
	b=ihhy4p6RPNfSCK5KftsJ4L9pYjMSeBRM0Hj/gozm5Ot/b7sTG+ua1qQ/XZ2mMhj1ipw+
	 OhxLsmG68vBsjGDyWI2DpaVxYDtYG6jUzkQwmXIQcj1cc8agbV/I97fIrZ9tjcNGrNEjn
	 pNG8uQYH1bgqrtvJIXlc2cEJ68BYrcaRvrjzYLRbuL6OlqFa3OY8IcqTe7yScGHPer8Aj
	 H19oeLI5ktr/i+BvjEPPFpSrfzLh0lTvi37SsX5W2W+kCoLPUEJL5h6ibdvnu1QzSWohd
	 wALE6UN4I4ybTetfwtjDGl8F8kQImQwNzP2U1PK9ily2qwMCji4+aVFGG7moo8QsmRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoP0tTu2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5575606A31A;
	Sat, 26 Dec 2026 21:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoP0tTu2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B2B81F000D9;
	Sat, 26 Dec 2026 21:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798319615;
	bh=TBvZqsP7+RHN0hmeb1fHlm+Nv8x3hGpBkPEj5iMLgm8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CoP0tTu23QXuNfK6qI162u67MzqLtmIJyqytzTGFjTz7jvAzYlL+KBbDYxmVIIzEi
	 uoRfIifuVjbNY0pl5lC1/Gs1xQW9za4B3X5AzfU4qftfWpJwOYa9lSSD2VYQKuGj6L
	 Zoj16/6dDMdH9YHnYsEwun5GIp5531fgY1TlCbbiktgOwcwxv4j01fd0dd8tOqkiTL
	 +zNDPYDQQ5Vq19Dnh/2oW+tC5VpVm23ikS2zLsPEVXau1JJ0i5sm0I6C881/HJ86R/
	 i1usYGB22q9kSKj9XXyyCC9TLBVw1b6BRuckdwPlU6QBT40O3goCNVEtMn1g/zYINk
	 79175rEL563yQ==
Message-ID: <sashiko-outbox-289254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 11/12] ASoC: rt5677: Restore GPIO outputs on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226204914.1546866-12-mauriziocasciano7@gmail.com>
References: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
 <20261226204914.1546866-12-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 21:13:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: rt5677: GPIO6 bypasses cache_restore_pending in
  rt5677_gpio_update()
--

commit a56a3e034804e19b58901c38a692c055fa814143
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Restore GPIO outputs on resume

This commit tracks gpiolib-owned GPIO1 through GPIO5 output settings under
a mutex and restores them on resume after regcache_sync(), while blocking
concurrent GPIO accesses during reset and cache recovery.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 10f21003f6201..9ef6c21d2056c 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c
> @@ -5114,6 +5114,95 @@ static int rt5677_update_gpio_bits(struct rt5677_p=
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
> +	guard(mutex)(&rt5677->gpio_lock);
> +	if (offset >=3D RT5677_GPIO6)
> +		return rt5677_update_gpio_bits(rt5677, offset, mask, val);
> +
> +	/* gpiolib may have learned the output direction from hardware. */
> +	if (mask =3D=3D RT5677_GPIOx_OUT_MASK) {
> +		mask |=3D RT5677_GPIOx_DIR_MASK;
> +		val |=3D RT5677_GPIOx_DIR_OUT;
> +	}
> +
> +	if (READ_ONCE(rt5677->cache_restore_pending))
> +		return -EBUSY;

[Severity: Medium]
Should the cache_restore_pending check happen before the early return for
RT5677_GPIO6?

rt5677_resume() sets cache_restore_pending and re-enables live bus writes
with regcache_cache_only(..., false) without holding gpio_lock.  Because
RT5677_GPIO6 skips the cache_restore_pending check, a concurrent GPIO6
write during resume or rebind can race with rt5677_release_dsp():

CPU0                                CPU1
rt5677_resume()
  rt5677_gpio_block()
  regcache_cache_only(..., false)
  rt5677_release_dsp()
    rt5677_stop_dsp()
      regmap_update_bits(...,
        RT5677_PWR_DSP, 0)
                                    rt5677_gpio_update(RT5677_GPIO6)
                                      rt5677_update_gpio_bits()
                                        rt5677_write()
                                          if (rt5677->is_dsp_mode)
                                            rt5677_dsp_mode_i2c_write()
                                              <-- DSP power already off
      rt5677->is_dsp_mode =3D false

rt5677_stop_dsp() clears RT5677_PWR_DSP before clearing
rt5677->is_dsp_mode outside regmap locking, while rt5677_write() reads
rt5677->is_dsp_mode without dsp_mode_lock.  This causes a data race and
can send a DSP-mode I2C write after DSP power has been cut.

Separately, if rt5677_release_dsp() or regcache_sync() fails, a concurrent
GPIO6 write can succeed on the live bus right before the rollback path
re-enables cache-only mode, asserts reset_pin, and powers off pow_ldo2.

Checking cache_restore_pending before the RT5677_GPIO6 early return avoids
both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226204914.1546=
866-1-mauriziocasciano7@gmail.com?part=3D11
