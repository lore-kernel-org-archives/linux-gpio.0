Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235461;
	b=snWpozdaKu/kuqVUMR3GOrN/atoVEzx59r/Ha2PbCiL05Xuw22agHaJGI6Eg0LUWrPYt
	 Xbtxj49bPcgZZfEOG+eXkzoOkwUg54fvdkbTieWwRTzT4RzgfVDAtgPIboK6FTVPpQuqK
	 fG5Kwl9b+xq1vlAFEPREObnZx4/zhDotbV6Vi576nx4C3JUpYGGPvVK6uf+94Xn2xrkOo
	 Ho4FSVFIQyO+MND6YpYnFYxUCA3/crddtv1kfCefU0pP3uCS/1rSQBy4ub3WN3PT6DtMK
	 lynax+k1lkzpxLg9ySUWZAisuXotq2PkosjazDXhej/seedhLFwclf3/HX8r0Cp3BLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235461;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1FyIR3dHVbsbRuRGQgkxlcqX8fiyjNoYTy7b5AvegFM=;
	b=V2sW5tvJj6Nm7ytLDKov0hd9YwiFOfsMfH/thOmQuMDbP4Q4O8q5728nkzxjJxM+pid9
	 5bJsxrY5eTo5ZCB8J0QbjPVRA3bJl9WtcRltvY1fioPgHmxwqse3j7Xr8sUf0nKHXUpvC
	 Vd787XHzfjvzL9D8bSMZR+YHPfz3srKTTDHnUdVGJPtwnlOPunH1dTf7oP36vY9JH+8Z0
	 jAg6aMOQ8290RS6B+FXdOOxVU1QJuXjP++lbcPH1jkWsxvb+fak5pZE+EjDa9Ed3ZglN7
	 0/eqihWZm860sCmObfVh6XcdgZj4q2XW/5cVbTUbK+00SEg8FV5Pcfpmh8aRuVcmVlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7oGNwez;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F93606A31A;
	Fri, 25 Dec 2026 21:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7oGNwez
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6594D1F000D9;
	Fri, 25 Dec 2026 21:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798235460;
	bh=1FyIR3dHVbsbRuRGQgkxlcqX8fiyjNoYTy7b5AvegFM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a7oGNwez2mF4RY7pGBB1PYJbJSxXmdkCAVNZ69IS/3/cRDTJWwWrlNQpHrwyOJEya
	 UaxZMUrO443MUb5JDQtr6axkZ6PVtwUCDOC+ey7Qy4/WdBPWlhsK19r3AMrrbJztuo
	 4892oqoSBexjB8VDMoSNDZbnTP8UdxVcRYBL33h/cW203tIbhVnCEMgSSOFIz4BZam
	 yJgQ4yU5lzRLyKUK8JoSUZ+o9c6TEdRx/6e2sM1Ng3Pz6/kAdIGKNyRm0SejabrQ+w
	 1ckl4JNMeOmRk/pQG27mv0SY7p/p2dnekRDxHAx9rcvcjszTZyHN9UEp1yx+XNoJfH
	 YwJOgS3yn/vWw==
Message-ID: <sashiko-outbox-288472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 07/10] ASoC: rt5677: Provide a bias path for headset
 buttons
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225212705.67862-8-mauriziocasciano7@gmail.com>
References: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
 <20261225212705.67862-8-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 21:50:59 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] ASoC: rt5677: rt5677_apply_dsp() skips rollback on release
  error
- [Medium] ASoC: rt5677: BIAS_OFF release error strands bias and DSP
  state
- [Medium] ASoC: rt5677: in-flight dsp_work bypasses 1000 ms MCLK delay
- [Medium] ASoC: rt5677: rt5677_suspend() early return breaks resume
  state
- [Medium] ASoC: rt5677: card dapm_mutex held across SPI upload in
  rt5677_update_dsp()
- [Medium] ASoC: rt5677: cached updates skip retry writes in
  rt5677_set_vad_source()
- [Low] ASoC: rt5677: rt5677_headset_bias_notifier() kernel-doc
  contradicts locking
--

commit fd1b026af344905a2deae5d65221a7bf5e7cb1d7
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Provide a bias path for headset buttons

This commit adds an optional headset button bias DAPM path for rt5677,
serializes DSP mode transitions with DAPM and bias verification, and
propagates register write errors during VREF, bias, and DSP transitions.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 4f13f401f506e..49e95997e3803 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

>  	/* DMIC1 power =3D enabled
>  	 * DMIC CLK =3D 256 * fs / 12
>  	 */
> -	regmap_update_bits(rt5677->regmap, RT5677_DMIC_CTRL1,
> -		RT5677_DMIC_CLK_MASK, 5 << RT5677_DMIC_CLK_SFT);
> +	ret =3D regmap_update_bits(rt5677->regmap, RT5677_DMIC_CTRL1,
> +				 RT5677_DMIC_CLK_MASK, 5 << RT5677_DMIC_CLK_SFT);
> +	if (ret)
> +		return ret;
> =20
>  	/* I2S pre divide 2 =3D /6 (clk_sys2) */
> -	regmap_update_bits(rt5677->regmap, RT5677_CLK_TREE_CTRL1,
> -		RT5677_I2S_PD2_MASK, RT5677_I2S_PD2_6);
> +	ret =3D regmap_update_bits(rt5677->regmap, RT5677_CLK_TREE_CTRL1,
> +				 RT5677_I2S_PD2_MASK, RT5677_I2S_PD2_6);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Should these cached register updates in rt5677_set_vad_source() use
regmap_write_bits() instead of regmap_update_bits()?

_regmap_write() updates the regmap cache before executing the bus write,
so a transient I2C error on RT5677_DMIC_CTRL1, RT5677_CLK_TREE_CTRL1,
RT5677_VAD_CTRL4, or RT5677_PWR_ANLG1 leaves the new value cached while
the hardware register is unchanged.  Because rt5677_release_dsp() does
not reset those registers, a subsequent DSP startup retry sees a cache
hit in regmap_update_bits() and skips the physical write, leaving the DSP
running with wrong LDO voltages or clock dividers.

[ ... ]

> +		if (rt5677->dsp_state =3D=3D RT5677_DSP_STOPPING ||
> +		    (!rt5677->dsp_vad_en && rt5677->dsp_state =3D=3D RT5677_DSP_RUNNIN=
G)) {
> +			int err =3D rt5677_release_dsp(rt5677);
> +
> +			if (err)
> +				return err;
> +		}

[Severity: Medium]
When rt5677->dsp_vad_en is true and rt5677_release_dsp() fails here, does
returning err directly skip the startup failure rollback?

If a prior failed release left dsp_state in RT5677_DSP_STOPPING and this
cleanup also fails during DSP startup, returning err bypasses
rt5677_dsp_failure().  Both dsp_vad_en and dsp_vad_en_request stay true
and *failed stays false, so rt5677_dsp_work() never notifies userspace
that "DSP VAD Switch" failed and no retry is scheduled.

[ ... ]

> +static int rt5677_update_dsp(struct rt5677_priv *rt5677, bool *failed)
> +{
> +	struct snd_soc_dapm_context *dapm =3D snd_soc_component_to_dapm(rt5677-=
>component);
> +	const struct firmware *fw __free(firmware) =3D NULL;
> +	bool load;
> +	int ret =3D 0;
> +
> +	/* Firmware lookup can sleep for seconds. Leave jack IRQs unblocked. */
> +	scoped_guard(mutex, &rt5677->dsp_mode_lock) {
> +		if (rt5677->cache_restore_pending)
> +			return -EBUSY;
> +		load =3D rt5677->dsp_vad_en && rt5677->dsp_state !=3D RT5677_DSP_RUNNI=
NG;
> +	}
> +	if (load)
> +		ret =3D request_firmware(&fw, "rt5677_elf_vad", rt5677->dev);

[Severity: Medium]
Can an in-flight rt5677_dsp_work() sleeping in request_firmware() bypass
the 1000 ms MCLK settling delay after a BIAS_OFF -> BIAS_STANDBY cycle?

CPU0                              CPU1
rt5677_update_dsp()
  load =3D true
  request_firmware(...) (sleeps)
                                  rt5677_set_bias_level(BIAS_OFF)
                                    cancel_delayed_work(&dsp_work)
                                    dsp_vad_en =3D false
                                  rt5677_set_bias_level(BIAS_STANDBY)
                                    dsp_vad_en =3D true
                                    schedule_delayed_work(..., 1000ms)
  snd_soc_dapm_mutex_lock(dapm)
  rt5677_apply_dsp()
    rt5677_prepare_dsp()          <-- runs before 1000ms MCLK delay

Because SND_SOC_BIAS_OFF uses non-waiting cancel_delayed_work() and
SND_SOC_BIAS_STANDBY sets dsp_vad_en before the 1000 ms timer expires,
the surviving worker sees dsp_vad_en true and a valid firmware image and
boots the DSP immediately.  If MCLK is not yet stable, RT5677_PWR_DSP_ST
polling times out and rt5677_dsp_failure() permanently turns off "DSP VAD
Switch".

> +	/* Serialize the actual mode change with DAPM widget writes. */
> +	snd_soc_dapm_mutex_lock(dapm);
> +	ret =3D rt5677_apply_dsp(rt5677, fw, ret, failed);
> +	snd_soc_dapm_mutex_unlock(dapm);
> +	return ret;
> +}

[Severity: Medium]
Does holding the card-wide DAPM mutex across rt5677_apply_dsp() stall
other audio paths during the SPI firmware upload?

rt5677_apply_dsp() drops irq_lock and dsp_mode_lock around
rt5677_parse_and_load_dsp(), but snd_soc_dapm_mutex_lock(dapm) locks
card->dapm_mutex for the entire 6 MHz SPI transfer (hundreds of blocking
240-byte spi_sync() bursts in rt5677_spi_write()).  On every DSP VAD
startup, this stalls card-wide DAPM operations such as __soc_pcm_prepare()
(which already holds card->pcm_mutex), snd_soc_jack_report(), DAPM mixer
controls, and rt5677_set_dsp_vad() for tens to hundreds of milliseconds.

[ ... ]

> +/**
> + * rt5677_headset_bias_notifier - DSP release notifications for headset =
bias
> + * @component: RT5677 supplier
> + *
> + * Subscribers must queue work only. DAPM may flush the DSP worker while
> + * holding its mutex. Do not enter DAPM or check bias from the callback.
> + * Unregister before detaching the supplier.
> + *
> + * Return: the component-owned notifier chain.
> + */

[Severity: Low]
Is the comment that "DAPM may flush the DSP worker while holding its
mutex" still accurate?

This commit changes rt5677_update_dsp() to take the DAPM mutex and
replaces flush_delayed_work() with cancel_delayed_work() in
rt5677_set_bias_level(SND_SOC_BIAS_OFF) specifically because flushing
dsp_work under the DAPM mutex would ABBA deadlock.

[ ... ]

> +	case SND_SOC_BIAS_OFF: {
> +		/* The worker also takes the DAPM mutex. Never wait for it here. */
> +		cancel_delayed_work(&rt5677->dsp_work);
> +		guard(mutex)(&rt5677->irq_lock);
> +		guard(mutex)(&rt5677->dsp_mode_lock);
> +		rt5677->dsp_vad_en =3D false;
> +		if (rt5677->cache_restore_pending)
> +			return 0;
> +		if (rt5677->dsp_state !=3D RT5677_DSP_IDLE) {
> +			ret =3D rt5677_release_dsp(rt5677);
> +			if (ret)
> +				return ret;
> +		}

[Severity: Medium]
What happens to DAPM bias and suspend if rt5677_release_dsp() fails here?

Returning a non-zero error from rt5677_set_bias_level() prevents
snd_soc_dapm_set_bias_level() from advancing dapm->bias_level to
SND_SOC_BIAS_OFF, leaving it at SND_SOC_BIAS_STANDBY while dsp_vad_en is
false and dsp_state is stuck at RT5677_DSP_STOPPING.  Because
soc_component_dev_rt5677 does not set idle_bias_on, snd_soc_suspend()
then skips rt5677_suspend() and rt5677_resume(), leaving the codec
unsynced across sleep; outside suspend, future wakeups never see an
OFF -> STANDBY transition to re-enable DSP VAD.

[ ... ]

> +	if (!rt5677->cache_restore_pending) {
> +		if (rt5677->dsp_state !=3D RT5677_DSP_IDLE) {
> +			int ret =3D rt5677_release_dsp(rt5677);
> +
> +			if (ret)
> +				return ret;
> +		}
>  		WRITE_ONCE(rt5677->cache_restore_pending, true);
>  		regcache_cache_only(rt5677->regmap, true);
>  		regcache_mark_dirty(rt5677->regmap);

[Severity: Medium]
Can returning early on rt5677_release_dsp() failure leave resume out of
sync with the hardware?

snd_soc_component_suspend() ignores the return value of
component->driver->suspend() and still marks the component suspended, so
rt5677_resume() will run on wakeup even though cache_restore_pending,
regcache_cache_only(), regcache_mark_dirty(), and pow_ldo2/reset_pin
power-down were skipped.  On resume, if dsp_vad_en is true, restoration
is skipped entirely and dsp_state stays in RT5677_DSP_STOPPING; if
dsp_vad_en is false, regcache_sync() runs with stale is_dsp_mode set,
routing normal-mode register writes through the DSP indirect protocol.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225212705.6786=
2-1-mauriziocasciano7@gmail.com?part=3D7
