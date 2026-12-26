Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798299755;
	b=Cc+OygV6uGK4VB7P47MlsOLrOqFgnFXDoy0UoyooA2V9D8NVfr2YKG9QpsCwvHqNyxVv
	 1UOyAzuxafwmdm+9Qb3zDRuyoHO1ulB1uxkNZnk4TVWj1wd3nZgJkQ2usU1dwFcaJ1Rue
	 I79g5jOxviVWP1ucEIE3M1GXOiW7Uq/ANOMhk36UH3Cu1OIu9zR433vrpwO9RL7XZoY20
	 nXn4saHYnph8ZZ2WgUgRk+G6j9vzjxpxW3Phfdl8NdXKJ4uSybgwwXxURmrEosTtTQ/S+
	 MvJjPU+40I1dPC+uq0BU97QHeP2Y403+caVR35+W95hh8Ip6Qx7D58HHCDGtEiKikXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798299755;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LPy086p7l0dFx2lgILxfU6mUTwGWJNOIYv7Kab+KaPA=;
	b=39mboJsfYg0gtLrsTB20ggJZpfI0H7EfqwpmhjprYZacVEJIrwBALWHbmEvR20VdWF8k
	 p/i0/a5fB46LASaw4Bgwrsf01uW+Q0sBQq9tByph/HpyEKYiTVO1EfD8NnCnbrB6WvtC7
	 j1keeugjOoGgFkqsmzlQTRgllximHR4NFVBzg2bZzzN8DwdxWrwArJB3lOPZ8ol0whLPh
	 U7rqWaHVePiclkBhhVcdDF48Ydv0gpLaYr3ZMepn2Hg0r/hojABO0MVSzd72MlmlS95Rq
	 fYJIrKnfbi4/GvL2YgupbRZUPN2Pv/T1cJLo5FSOmQQ9CoQvHGShNjzv//yVg361Miw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nu6d5+t3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F66606A31A;
	Sat, 26 Dec 2026 15:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nu6d5+t3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CFAF1F000D9;
	Sat, 26 Dec 2026 15:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798299755;
	bh=LPy086p7l0dFx2lgILxfU6mUTwGWJNOIYv7Kab+KaPA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nu6d5+t3pGl9WuWin4coxiPcdgR9c3SNUK7x9ovN34bg7Jy4YtB771u6kMn3T6XVQ
	 ZNFHNn7qYpbnlPrytZAxsc3rnskgtFYd2k2Rgj46LChi5LuBdVSPJ9W4SDVaknCfD3
	 huZiKDAO7dlEHaIVANeWfxj6lMyEOWWAAXan4e3S/Hpm9LFXc7A+x6cdTdBPb6R11y
	 6nYK69y4AINWtLrDFknM+RlWHooSbgwBsGWQTlnRmpm8GiiHDIakBynTXpVAx9hyvn
	 ScUHGUKKkpnrDqkfsvQRFN2iUAA1qbysAaeFiwBeyAy3yIai5gb3tw69FY606cN3hT
	 vN3Tvd7ar2UvQ==
Message-ID: <sashiko-outbox-289074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 07/11] ASoC: rt5677: Provide a bias path for headset
 buttons
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226152027.1039334-8-mauriziocasciano7@gmail.com>
References: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
 <20261226152027.1039334-8-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 15:42:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: rt5677: deferred bias_off_pending overwrites live DAPM
  widget bits
- [Medium] ASoC: rt5677: lock convoy during SPI firmware load in
  rt5677_apply_dsp()
--

commit 978d2dccf2370ca0ef3520eddd5b43182a34a991
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Provide a bias path for headset buttons

This commit adds an optional headset button bias DAPM path for RT5677,
adds bias verification and resume notification helpers, and reworks DSP
VAD startup/shutdown locking and error recovery.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 4f13f401f506e..4afdb6d594934 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -846,119 +875,255 @@ static int rt5677_parse_and_load_dsp(struct rt567=
7_priv *rt5677, const u8 *buf,

[ ... ]

> +static int rt5677_bias_off(struct rt5677_priv *rt5677)
> +{
> +	int ret;
> +
> +	lockdep_assert_held(&rt5677->dsp_mode_lock);
> +
> +	ret =3D regmap_write_bits(rt5677->regmap, RT5677_DIG_MISC, 0x1, 0);
> +	if (ret)
> +		return ret;
> +	ret =3D regmap_write(rt5677->regmap, RT5677_PWR_DIG1, 0);
> +	if (ret)
> +		return ret;
> +	ret =3D regmap_write(rt5677->regmap, RT5677_PWR_ANLG1,
> +			   2 << RT5677_LDO1_SEL_SFT | 2 << RT5677_LDO2_SEL_SFT);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can replaying a deferred bias-off here wipe out live DAPM widget bits in
RT5677_PWR_DIG1 and RT5677_PWR_ANLG1?

When rt5677_set_bias_level(SND_SOC_BIAS_OFF) defers shutdown by setting
bias_off_pending (for example while cache_restore_pending is true), a
later DAPM sync can still power up widgets in those registers.  Even if
STANDBY -> PREPARE returns an error, dapm_pre_sequence_async() only logs
it, so dapm_seq_run_coalesced() still sets w->power =3D 1 and enables the
widget bits.

When rt5677_release_dsp() later replays rt5677_bias_off() in
rt5677_resume() before regcache_sync(), or in SND_SOC_BIAS_PREPARE, these
full-register regmap_write() calls zero all DAC/ADC/I2S and LOUT1-3 amp
bits in both hardware and regcache.  Neither regcache_sync() nor DAPM
restores them because w->power is already 1, leaving active audio silent
until streams are restarted.

[ ... ]

> +		rt5677->dsp_state =3D RT5677_DSP_STOPPING;
> +		ret =3D rt5677_prepare_dsp(rt5677);
> +		if (ret)
> +			return rt5677_dsp_failure(rt5677, ret, failed);
> +		rt5677->dsp_state =3D RT5677_DSP_LOADING;
> +	}
> +
> +	/*
> +	 * Keep the transport stable during SPI without blocking unrelated
> +	 * DAPM paths or jack IRQs. Bias OFF can win either lock handoff.
> +	 */
> +	snd_soc_dapm_mutex_unlock(dapm);
> +	scoped_guard(mutex, &rt5677->dsp_mode_lock) {
> +		ret =3D -ECANCELED;
> +		if (rt5677->dsp_state =3D=3D RT5677_DSP_LOADING && rt5677->is_dsp_mode=
 &&
> +		    rt5677->dsp_vad_en && !delayed_work_pending(&rt5677->dsp_work))
> +			ret =3D rt5677_parse_and_load_dsp(rt5677, fw->data, fw->size);
> +	}
> +	snd_soc_dapm_mutex_lock(dapm);

[Severity: Medium]
Does holding dsp_mode_lock across rt5677_parse_and_load_dsp() still stall
DAPM paths and jack IRQs during the SPI firmware download?

kworker                  CPU1                        IRQ thread
rt5677_apply_dsp()
  lock(dsp_mode_lock)
  rt5677_parse_and_load_dsp()
    rt5677_spi_write()
                         rt5677_set_bias_level()
                           (holds dapm_mutex)
                           lock(irq_lock)
                           lock(dsp_mode_lock)
                             <-- blocks on SPI
                                                     rt5677_irq()
                                                       lock(irq_lock)
                                                         <-- stalled

Any concurrent codec bias transition acquires irq_lock under dapm_mutex
and then waits on dsp_mode_lock for the entire multi-burst 6 MHz SPI
transfer, pinning both locks and stalling rt5677_irq() and card DAPM
transitions.

Similarly, rt5677_set_dsp_vad() holds dapm_mutex while waiting on
dsp_mode_lock, and rt5677_dsp_vad_get() blocks on dsp_mode_lock under
card->controls_rwsem.  In addition, rt5677_prepare_dsp() above holds all
three locks across up to 20 x 500-600 us of RT5677_PWR_DSP_ST polling and
boot-vector I2C writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226152027.1039=
334-1-mauriziocasciano7@gmail.com?part=3D7
