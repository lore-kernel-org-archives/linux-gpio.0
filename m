Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157955;
	b=PTXPUeSCcJdH2TO7LKaeC4My5tECu5WILswNFc48JntWTrWTvkRix6H0L7A7HyCuupYS
	 shwm2LXrpkTUthcvVs0ajl687VHFFGN5gwykXad338qfuIGODGNRgcI+FZBXE7ODcP2tH
	 cIPzNOZc1WvsjER8ia2Qg7VvKKJwQKDghe2Yr/BIoSycuhlXRNBPpKOMMC5lVQ5o5zl3x
	 7i36pPhcqr/ZJ1PigNK4nwAzHA0o3uQ1DQqNneNhPywH3yO224keYk5CV6gGG0GZoEe8Q
	 DaYGyVFjiM7guPyf9L065eYPwXhkp+noABLBYTLMH42pl2ZLsll6meh87nHFTZlblAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157955;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QhlBQzYH/EVOuvEqn9RApjm6r/Lcn4FFt5wN3bgAQVc=;
	b=Rp4tJmDrofC26IAm88GHxDuEzHtd0E4aA+LAAr9t/f+Y4vxqD+j2FH069NNqNufvZBY5
	 mJCtw9hPKul5hT7kLhHRqfVyFLEZW42FBnlBDf4tWsSqQ8Y2mQFoKaKCLJdMKHe4baS7o
	 3A/yxanT9xZnSp2TnwhS07LRSs0li4ycOTIjldKBUoO1RbA56Su4oGdCTqBQjV4KXmuRn
	 1P2KjRO4hk2oVZd9i17ZdabB49M5sb3TEnYh4RAToMsqxhLEx6rjQXoHC0ImbMHbfo7XD
	 +Z0+Q3JhS6al1Jv6MEVantce10Sx+s47br5v0VE0iRqP3iimarow84vqstWPjE7ZK8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzk0eJ0Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05B1606A31A;
	Fri, 25 Dec 2026 00:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzk0eJ0Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C3F61F000DA;
	Fri, 25 Dec 2026 00:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157954;
	bh=QhlBQzYH/EVOuvEqn9RApjm6r/Lcn4FFt5wN3bgAQVc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mzk0eJ0Z0JFp6J5rsKa+XobpnIHiQw+zMeaNuhkHbO2y/qZsXpgYni0Qhanz8cl/c
	 Df0ByzAd/PGrqRwOLlGHfKLy/2hAf6af6tZ4x89QRRCjMqhFxS7jufAtZfY2qkbSER
	 TdA2SKHGSL4Ri0oEghpvxL8RuNcmah2u6aMDgbXAL40my4wacLDdTWvMVSu6mSUXVK
	 /EMtYX/0rLfiYcynp4Ji+q/UB0EHdLhFK3Tz8kRyrWCKrYiLNY4PrMXWVP37sMlS7Y
	 5aKYSy2fmStpNgOwBJPu3XnQdplMD6EXDsT8o9VKnFMUpa+gkj7VPsr9cHIKKnnxQt
	 uTqX71DvfTjjA==
Message-ID: <sashiko-outbox-287777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 07/10] ASoC: rt5677: Provide a bias path for headset
 buttons
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261224235131.607267-8-mauriziocasciano7@gmail.com>
References: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
 <20261224235131.607267-8-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 00:19:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: rt5677: unchecked PWR_CORE write wedges
  rt5677_check_headset_bias()
- [Medium] ASoC: rt5677: TOCTOU race between suspend/resume and
  dsp_mode_lock paths
--

commit fb9224b0b07667236701b51b3920fdf4022a7d53
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Provide a bias path for headset buttons

This commit adds an optional DAPM path and helper APIs so a machine driver
can keep MICBIAS1 powered for headset button detection without an active
audio stream, and serializes VREF settling and bias checks with DSP mode
transitions.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 4f13f401f506e..4cd71cd31ecee 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -2731,31 +2733,214 @@ static int rt5677_if2_adc_tdm_event(struct snd_s=
oc_dapm_widget *w,

[ ... ]

> +static int rt5677_finish_vref(struct rt5677_priv *rt5677)
> +{
> +	unsigned int mask =3D RT5677_PWR_FV1 | RT5677_PWR_FV2;
> +	int ret;
> +
> +	if (rt5677->is_vref_slow)
> +		return 0;
> +
> +	guard(mutex)(&rt5677->dsp_mode_lock);
> +	if (READ_ONCE(rt5677->cache_restore_pending))
> +		return -EBUSY;
> +
> +	usleep_range(20000, 21000);
> +	ret =3D regmap_write_bits(rt5677->regmap, RT5677_PWR_ANLG1, mask, mask);
> +	if (!ret)
> +		rt5677->is_vref_slow =3D true;
> +
> +	return ret;
> +}

[Severity: Medium]
Can rt5677_suspend() power off and reset the codec after
cache_restore_pending is checked here?

snd_soc_suspend() releases card->dapm_mutex before calling rt5677_suspend(),
and rt5677_suspend() enables cache-only mode and powers off the codec witho=
ut
taking dsp_mode_lock:

CPU0                                  CPU1
----                                  ----
rt5677_finish_vref()
  mutex_lock(&dsp_mode_lock)
  cache_restore_pending =3D=3D false
  usleep_range(20000, 21000)
                                      snd_soc_suspend()
                                        rt5677_suspend()
                                          cache_restore_pending =3D true
                                          regcache_cache_only(..., true)
                                          pow_ldo2 =3D 0; reset_pin =3D 1
  regmap_write_bits(...) =3D=3D 0
  is_vref_slow =3D true                 <-- codec is powered off in reset

In cache-only mode, regmap_write_bits() succeeds into the software cache
without touching hardware, leaving is_vref_slow set and letting DAPM advance
to SND_SOC_BIAS_ON while the codec is powered off.

The same unlocked window exists in rt5677_check_headset_bias() (where
regmap_physical issues uncached I2C reads against the powered-off codec),
rt5677_set_bias_level(), and rt5677_resume().  Serializing rt5677_suspend()
and rt5677_resume() with dsp_mode_lock would close the race.

[ ... ]

> @@ -4663,13 +4855,10 @@ static int rt5677_set_bias_level(struct snd_soc_c=
omponent *component,
>  			regmap_update_bits(rt5677->regmap,
>  				RT5677_PR_BASE + RT5677_BIAS_CUR4,
>  				0x0f00, 0x0f00);
> -			regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG1,
> -				RT5677_PWR_FV1 | RT5677_PWR_FV2 |
> -				RT5677_PWR_VREF1 | RT5677_PWR_MB |
> -				RT5677_PWR_BG | RT5677_PWR_VREF2,
> -				RT5677_PWR_VREF1 | RT5677_PWR_MB |
> -				RT5677_PWR_BG | RT5677_PWR_VREF2);
>  			rt5677->is_vref_slow =3D false;
> +			ret =3D rt5677_start_vref(rt5677);
> +			if (ret)
> +				return ret;
>  			regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG2,
>  				RT5677_PWR_CORE, RT5677_PWR_CORE);
>  			regmap_update_bits(rt5677->regmap, RT5677_DIG_MISC,

[Severity: Medium]
Does ignoring the return value of the RT5677_PWR_CORE write leave
rt5677_check_headset_bias() stuck returning -EAGAIN?

RT5677_PWR_ANLG2 is volatile, so a transient I2C error here fails silently
and DAPM still advances bias_level to SND_SOC_BIAS_ON with RT5677_PWR_CORE
cleared in hardware.

Once bias_level reaches SND_SOC_BIAS_ON, rt5677_check_headset_bias() skips
snd_soc_dapm_sync_unlocked(), and when it finds RT5677_PWR_CORE clear it
returns -EAGAIN even when repair is true.  Headset button detection then
stays wedged until all active codec paths drop back to STANDBY or OFF.
Propagating the error here, or repairing RT5677_PWR_CORE in
rt5677_check_headset_bias(), would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224235131.6072=
67-1-mauriziocasciano7@gmail.com?part=3D7
