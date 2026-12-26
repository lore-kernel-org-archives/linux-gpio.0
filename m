Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245206;
	b=gGw8KTqLzgsO4i2ATuIZq7601SeFNkJ2zjo3yE/GsYaMY3yqZ/ai1KOfaMjvWPp1sNNm
	 tBlHHiCGHEp3czYfyB+Ds0H0CdqOUqby0E5uSZDCjG6HFA2KREsWY0pq3Tbaxo55xTsjC
	 OeCsFJLOiHyvNCMJonAV/Sf4ypb4pQ9u6mFa4kX3Zo7gBT1r2NGzWVV42iVBu8gOnswoO
	 NSa0/VF85fsWrLHn7SvU+vEIjE5x73U40FPb4XsZBkIsWwqPEWkunuUZd3b6c5ok2W1YE
	 j4Va8569peXSt82iz2SZXGyAgQ4+Yk2scOsTyQsZn2gjHvxlTNaz2B+fzHewt89oRZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245206;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SLqivFmZADl/E3wBWowYVwdvVxSo+XdUdN4U4L+Uxd8=;
	b=4Bm+deGbV8LvF3Gdia7fH4mupM7PAxClncnZXZUvTC9t8KILYOhPvDRTMfyWVzNC8ULd
	 ZEwdD8w/Aa1Up5HAJYqDYrf3oCj9jmvAjeh0jg5gxiBZ42pewJ+VcvM3J+4QXXAQo8E7W
	 J8IIjOscjBb3eL4ic8kwJO9K396sujEMM3grrn0zipv1AuOf5IXOWkk2glaEdzmssHIzH
	 EdFDvO78PONyJeNzLBNp1Fv519fDy4RitZQEvxd9lvktJVHiZMiHJ3QSzPKyV7u3wByUK
	 kTVGgiIJRzi/hKu5wvOylGatOmG4eC1hTMSyPrLvCKz1q7qkPoMk+FK9wVX+SAtmRZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqTseTrp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374DE606A31A;
	Sat, 26 Dec 2026 00:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqTseTrp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC93F1F000D9;
	Sat, 26 Dec 2026 00:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798245205;
	bh=SLqivFmZADl/E3wBWowYVwdvVxSo+XdUdN4U4L+Uxd8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iqTseTrpL+/NWtGz3ZLHQGHR6GacKjgftc3Ux9++1e4BRZvo7VFQjfVzvqYlDyVJG
	 Io0gToj7yNaA7zpGMIHpnGeZmLYE2wwmv506wHYQPzZBz5zitGvHJ/7vHL0wBrC7iy
	 6GFKmryBrxWKH0p0VzS+WILIw3YT7XSNIwCMqv8spIBwySu7xJFIQS16aXlSqhecBL
	 oXMw95nQsxtoc5VHFb+7k/mmmCK4f+JxjCAbDNxzJeOSf/PLvbG/5YeOgoJHlldprl
	 uvimby4GoGRMdZJeB5DV250ASKJZPve089g01sdqUR+VRf+AxZIBxLSiyVn58r+5n9
	 XBBh7A3NCekdg==
Message-ID: <sashiko-outbox-288555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 07/10] ASoC: rt5677: Provide a bias path for headset
 buttons
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226001341.211005-8-mauriziocasciano7@gmail.com>
References: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
 <20261226001341.211005-8-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 00:33:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: rt5677: failed OFF-to-STANDBY lets DAPM reach BIAS_ON
  unpowered
- [Medium] ASoC: rt5677: rt5677_resume() omits irq_lock around DSP
  release and sync
--

commit e23b2b432979edc845941077c27bc40a5b166661
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Provide a bias path for headset buttons

This commit adds an optional jack-controlled headset button bias path using
MICBIAS1 and reworks rt5677 DSP VAD and bias level transitions with error
propagation and locking.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 4f13f401f506e..2f8c91ee70978 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -4648,68 +4996,84 @@ static int rt5677_set_bias_level(struct snd_soc_c=
omponent *component,
>  	case SND_SOC_BIAS_PREPARE:
>  		if (prev_bias =3D=3D SND_SOC_BIAS_STANDBY) {
> +			guard(mutex)(&rt5677->dsp_mode_lock);
> +			if (rt5677->bias_off_pending || READ_ONCE(rt5677->cache_restore_pendi=
ng))
> +				return -EBUSY;

[ ... ]

>  		}
>  		break;
> =20
>  	case SND_SOC_BIAS_STANDBY:
> -		if (prev_bias =3D=3D SND_SOC_BIAS_OFF &&
> -				rt5677->dsp_vad_en_request) {
> +		if (prev_bias =3D=3D SND_SOC_BIAS_OFF) {
> +			guard(mutex)(&rt5677->irq_lock);
> +			guard(mutex)(&rt5677->dsp_mode_lock);
> +			if (rt5677->bias_off_pending && !rt5677->cache_restore_pending) {
> +				ret =3D rt5677_release_dsp(rt5677);
> +				if (ret)
> +					return ret;
> +			}

[Severity: Medium]
Can a failed OFF-to-STANDBY transition let DAPM reach SND_SOC_BIAS_ON with
the codec still unpowered?

If rt5677_release_dsp() fails during SND_SOC_BIAS_OFF, rt5677_set_bias_leve=
l()
still returns 0 with bias_off_pending set.  On the next power-up, if the
rt5677_release_dsp() retry in SND_SOC_BIAS_STANDBY also fails,
dapm->bias_level stays at SND_SOC_BIAS_OFF.  dapm_pre_sequence_async() does
not abort on that error and invokes SND_SOC_BIAS_PREPARE next with
prev_bias =3D=3D SND_SOC_BIAS_OFF.

Because SND_SOC_BIAS_PREPARE only runs when prev_bias =3D=3D SND_SOC_BIAS_S=
TANDBY,
it skips both the bias_off_pending check and all power-up writes and returns
0.  DAPM then advances to SND_SOC_BIAS_ON with VREF, PWR_CORE, LDO1/2,
BIAS_CUR4, and DIG_MISC unpowered.

rt5677_check_headset_bias() only retries snd_soc_dapm_sync_unlocked() when
bias_level is SND_SOC_BIAS_STANDBY or SND_SOC_BIAS_PREPARE, so it cannot
recover from SND_SOC_BIAS_ON (nor from SND_SOC_BIAS_OFF once
SND_SOC_BIAS_PREPARE rejects prev_bias =3D=3D SND_SOC_BIAS_OFF).

[ ... ]

> @@ -4959,11 +5355,10 @@ static int rt5677_resume(struct snd_soc_component=
 *component)
>  static int rt5677_resume(struct snd_soc_component *component)
>  {
>  	struct rt5677_priv *rt5677 =3D snd_soc_component_get_drvdata(component);
> -	bool restore_cache =3D !rt5677->dsp_vad_en ||
> -			     READ_ONCE(rt5677->cache_restore_pending);
>  	int ret;
> =20
> -	if (restore_cache) {
> +	guard(mutex)(&rt5677->dsp_mode_lock);
> +	if (!rt5677->dsp_vad_en || rt5677->cache_restore_pending) {
>  		rt5677->pll_src =3D 0;
>  		rt5677->pll_in =3D 0;
>  		rt5677->pll_out =3D 0;
> @@ -4973,7 +5368,12 @@ static int rt5677_resume(struct snd_soc_component =
*component)
>  			msleep(10);
> =20
>  		regcache_cache_only(rt5677->regmap, false);
> -		ret =3D regcache_sync(rt5677->regmap);
> +		/* Finish shutdown before replaying cached VAD settings. */
> +		ret =3D 0;
> +		if (rt5677->bias_off_pending || rt5677->dsp_state =3D=3D RT5677_DSP_ST=
OPPING)
> +			ret =3D rt5677_release_dsp(rt5677);
> +		if (!ret)
> +			ret =3D regcache_sync(rt5677->regmap);

[Severity: Medium]
Does rt5677_resume() need to hold rt5677->irq_lock before dsp_mode_lock aro=
und
rt5677_release_dsp() and cache restoration?

Every other caller of rt5677_release_dsp() acquires irq_lock before
dsp_mode_lock.  Even while the parent IRQ is disabled during suspend, child
virqs on rt5677->domain can still run rt5677_irq_bus_sync_unlock(), which o=
nly
holds irq_lock while updating RT5677_IRQ_CTRL1:

CPU0                                    CPU1
rt5677_resume()                         rt5677_irq_bus_lock()
  lock(&rt5677->dsp_mode_lock)            lock(&rt5677->irq_lock)
  regcache_cache_only(regmap, false)    rt5677_irq_bus_sync_unlock()
  rt5677_release_dsp()                    regmap_update_bits(IRQ_CTRL1)
    rt5677_stop_dsp()                       reads is_dsp_mode  <-- data race
      is_dsp_mode =3D false
  regcache_sync()

This can race on rt5677->is_dsp_mode and send I2C transactions over the wro=
ng
transport or concurrently with cache-only toggling and error-path chip rese=
t.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226001341.2110=
05-1-mauriziocasciano7@gmail.com?part=3D7
