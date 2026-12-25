Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798239661;
	b=KGTQy7H3mpvM18g2dd5/Kj+uyYOXn6LYmwEumyOkC21V7YGuftlaPM3WGLVIZtqttZSO
	 x5BpcEN8bv3QL+Je68K9dZ4pN7tePsbrA2anW2orAvUO9cMZ3yFzlFdxhtkoPWJlbjX7s
	 y9pY6ID4WJBTiRtNWjcVuqsF9kLjQqmGB0hGqh1xzDbzfcfISelipVjoLT8qqJqySktfr
	 7xfkrNHuYZOWPxED3T+ejIQHBWNO4YMUn+uy9fbwjsg/RvEQ0wRSYWwQGQC7x9bbRIcx1
	 9LySuj9XQxkqJzd/cZvUTKduh5YKZ66t6qVqdcs77zqUPunpWP0tw27701T54t/ErNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798239661;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cwd7WLRvwbOmQOH3/t8xyO4ELFvZb5g/C7MvR/XvTg0=;
	b=CqqhFD/z4twArdJx4q+XruhgpX2XpjG4AY9nuO3rojpECZ+RcbnPZkX4pAnxSmsLMXZO
	 VC0EW7lOxGjzgtTk1DfhCdbB/SqNoTVRgdaGquhEjujz9hk97mRyykdad/YIPO9h+aAdJ
	 31ioDWxq9n6lFAvHYjgUYLcYydjyyopeDMHloM92jdB0ZHFVgug3GhI3oRt+IsbsB4srB
	 u97g2DwcfOON/JgQUg35jQr8I8Xon70Io1zeqNwdvX6JzhQ4+nYdkFZMVJZfIkqj5Lsxc
	 A1cLt3adQi+ak78KGYlyHmla2wE9EWsco20NFc0Nj522yBv5/kP47MkrZT1ePQ5UKFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHfj6WqI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E9F606A31A;
	Fri, 25 Dec 2026 23:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHfj6WqI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D7461F000D9;
	Fri, 25 Dec 2026 23:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798239660;
	bh=cwd7WLRvwbOmQOH3/t8xyO4ELFvZb5g/C7MvR/XvTg0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bHfj6WqIrlzFUJzhpbX8e/dzlHG0puIU5egnKDNe7i4yj4A5fIG1+23vlNLXoeaPc
	 W1eORTbEBlBw5Yf1zlTxh0VHi0zNXLIqXb02BbGvnzYn6sCJI1bnxFP6bFjxzgA0RV
	 bMIi0rJcnJ2tkm2I1KFDT/uWk4TaKGYYv62hiCp/Rr0kss9L6CZboA1cxm4JEC9bKV
	 3zTH+12gHLFk8l30QL/M68kODW7tbmxqJnmPfABAMPorW2mVxVkDCrp0ZCsjbzhICL
	 oYhV5D/yO7pI/Ai8RS6vyPHNKEh60vyUfubr7j4hBP+k03zgRoavjky5A3nBmz+J73
	 nwCVqy8FkIupQ==
Message-ID: <sashiko-outbox-288513@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 07/10] ASoC: rt5677: Provide a bias path for headset
 buttons
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225223707.128843-8-mauriziocasciano7@gmail.com>
References: <20261225223707.128843-1-mauriziocasciano7@gmail.com>
 <20261225223707.128843-8-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 23:01:00 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: rt5677: BIAS_OFF cancel_delayed_work() races with
  rt5677_apply_dsp()
- [Medium] ASoC: rt5677: rt5677_stop_dsp() collapses DSP CPU halt and
  powerdown writes
- [Medium] ASoC: rt5677: rt5677_set_bias_level() skips bias-off regcache
  on DSP error
- [Low] ASoC: rt5677: unreachable bias_ready notifier under headset_bias
  exclusion
--

commit 8c033b3277488506f12db78a5da143287dcbac37
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Provide a bias path for headset buttons

This commit adds an optional DAPM path and helper APIs for headset button
bias on RT5677, reworks DSP VAD startup and shutdown locking, and
propagates register write errors during bias transitions.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 4f13f401f506e..77af8f4870e8e 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -694,52 +695,70 @@ static int rt5677_dsp_mode_i2c_read(
>  	return ret;
>  }
> =20
> -static void rt5677_set_dsp_mode(struct rt5677_priv *rt5677, bool on)
> +static int rt5677_stop_dsp(struct rt5677_priv *rt5677)
>  {
> -	if (on) {
> -		regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
> -			RT5677_PWR_DSP, RT5677_PWR_DSP);
> -		rt5677->is_dsp_mode =3D true;
> -	} else {
> -		regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
> -			RT5677_PWR_DSP, 0x0);
> -		rt5677->is_dsp_mode =3D false;
> +	int i, ret;
> +
> +	lockdep_assert_held(&rt5677->dsp_mode_lock);
> +
> +	/* Force the write even if a failed transfer updated the cache. */
> +	for (i =3D 0; i < 3; i++) {
> +		ret =3D regmap_write_bits(rt5677->regmap, RT5677_PWR_DSP1,
> +					RT5677_PWR_DSP_CPU | RT5677_PWR_DSP,
> +					RT5677_PWR_DSP_CPU);
> +		if (!ret) {
> +			rt5677->is_dsp_mode =3D false;
> +			return 0;
> +		}
> +		usleep_range(1000, 2000);
>  	}
> +
> +	return ret;
>  }

[Severity: Medium]
Is it safe to clear RT5677_PWR_DSP in the same register write that sets
RT5677_PWR_DSP_CPU?

Previously, rt5677_dsp_work() halted the DSP CPU first by setting
RT5677_PWR_DSP_CPU and only then cleared RT5677_PWR_DSP via
rt5677_set_dsp_mode(rt5677, false).  Collapsing both writes risks
interrupting in-flight firmware register writes or leaving the DSP I2C
bridge in an inconsistent state on RT5677-SPI hardware.  Also, the comment
mentions a cached value even though this patch marks RT5677_PWR_DSP1 as
volatile in rt5677_volatile_register().

[ ... ]

> @@ -854,111 +881,210 @@ static int rt5677_parse_and_load_dsp(struct rt567=
7_priv *rt5677, const u8 *buf,

[ ... ]

> +	/*
> +	 * Keep the transport stable during SPI without blocking unrelated
> +	 * DAPM paths or jack IRQs. Bias OFF can win either lock handoff.
> +	 */
> +	snd_soc_dapm_mutex_unlock(dapm);
> +	scoped_guard(mutex, &rt5677->dsp_mode_lock) {
> +		if (rt5677->dsp_vad_en && !delayed_work_pending(&rt5677->dsp_work))
> +			ret =3D rt5677_parse_and_load_dsp(rt5677, fw->data, fw->size);
> +	}
> +	snd_soc_dapm_mutex_lock(dapm);
> +
> +	guard(mutex)(&rt5677->irq_lock);
> +	guard(mutex)(&rt5677->dsp_mode_lock);
> +	if (!rt5677->dsp_vad_en || delayed_work_pending(&rt5677->dsp_work))
> +		return 0;
> +	if (!ret)
> +		ret =3D regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
> +					 RT5677_PWR_DSP_CPU, 0);

[Severity: Medium]
Can rt5677_apply_dsp() upload firmware over SPI to a powered-off DSP or
unhalt the DSP CPU without loaded firmware when SND_SOC_BIAS_OFF races
across these lock drops?

In rt5677_set_bias_level(), SND_SOC_BIAS_OFF calls
cancel_delayed_work(&rt5677->dsp_work) before acquiring irq_lock and
dsp_mode_lock and clearing dsp_vad_en.  That clears delayed_work_pending()
while dsp_vad_en is still true, and rt5677_apply_dsp() does not recheck
is_dsp_mode, dsp_state, or whether firmware was actually loaded:

CPU0 (kworker)                    CPU1 (DAPM)
rt5677_apply_dsp()
  rt5677_prepare_dsp()
  unlock(dsp_mode_lock, irq_lock,
         dapm_mutex)
                                  BIAS_OFF: rt5677_release_dsp()
                                    is_dsp_mode =3D false
                                    dsp_state =3D RT5677_DSP_IDLE
                                  BIAS_STANDBY:
                                    dsp_vad_en =3D true
                                    mod_delayed_work(&dsp_work, ...)
                                  BIAS_OFF:
                                    cancel_delayed_work(&dsp_work)
                                    /* pending cleared, vad_en true */
  lock(dsp_mode_lock)
  rt5677_parse_and_load_dsp()  <-- SPI upload to powered-off DSP
                                    lock(irq_lock)
                                    lock(dsp_mode_lock) /* stalls */

Similarly, if a new request sets delayed_work_pending() before the SPI step
so rt5677_parse_and_load_dsp() is skipped with ret =3D=3D 0, a concurrent
snd_soc_dapm_shutdown() invoking SND_SOC_BIAS_OFF outside dapm_mutex can
clear delayed_work_pending() before blocking on irq_lock, letting
rt5677_apply_dsp() unhalt the DSP CPU with no firmware loaded and mark
dsp_state as RT5677_DSP_RUNNING.

Moving cancel_delayed_work() under dsp_mode_lock after clearing dsp_vad_en,
checking is_dsp_mode and dsp_state =3D=3D RT5677_DSP_STOPPING before the SPI
upload, and tracking whether firmware was loaded before unhalting the CPU
would close both races.

[ ... ]

> @@ -2731,31 +2852,221 @@ static int rt5677_if2_adc_tdm_event(struct snd_s=
oc_dapm_widget *w,

[ ... ]

> +struct blocking_notifier_head *rt5677_headset_bias_notifier(struct snd_s=
oc_component *component)
> +{
>  	struct rt5677_priv *rt5677 =3D snd_soc_component_get_drvdata(component);
> =20
> +	return &rt5677->bias_ready;
> +}
> +EXPORT_SYMBOL_GPL(rt5677_headset_bias_notifier);
> =20
> +static int rt5677_check_bias_regs(struct rt5677_priv *rt5677,
> +				  struct snd_soc_dapm_context *dapm, bool repair)
> +{

[ ... ]

> +	guard(mutex)(&rt5677->dsp_mode_lock);
> +	if (rt5677->is_dsp_mode || rt5677->dsp_vad_en ||
> +	    rt5677->dsp_state !=3D RT5677_DSP_IDLE)
> +		return 1;

[Severity: Low]
Can bias_ready ever fire, or can rt5677_check_headset_bias() ever return 1?

rt5677_add_headset_bias() sets rt5677->headset_bias for the lifetime of the
card, which causes rt5677_set_dsp_vad() and SND_SOC_BIAS_STANDBY to skip
DSP startup and never queue dsp_work.  Conversely, cards that do not call
rt5677_add_headset_bias() never create the RT5677_HEADSET_BUTTONS pin, so
exporting rt5677_headset_bias_notifier() and handling DSP mode in
rt5677_check_bias_regs() adds dead exported ABI and unreachable code.

[ ... ]

> @@ -4648,53 +4959,77 @@ static int rt5677_set_bias_level(struct snd_soc_c=
omponent *component,

[ ... ]

> -	case SND_SOC_BIAS_OFF:
> -		flush_delayed_work(&rt5677->dsp_work);
> -		if (rt5677->is_dsp_mode) {
> -			/* Turn off the DSP before suspend */
> -			rt5677->dsp_vad_en =3D false;
> -			schedule_delayed_work(&rt5677->dsp_work, 0);
> -			flush_delayed_work(&rt5677->dsp_work);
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
> +			if (ret) {
> +				/* Keep power until suspend or STANDBY retries shutdown. */
> +				dev_err(rt5677->dev, "DSP shutdown deferred: %d\n", ret);
> +				return 0;
> +			}
>  		}
> =20
>  		regmap_update_bits(rt5677->regmap, RT5677_DIG_MISC, 0x1, 0x0);
>  		regmap_write(rt5677->regmap, RT5677_PWR_DIG1, 0x0000);
>  		regmap_write(rt5677->regmap, RT5677_PWR_ANLG1,
>  			2 << RT5677_LDO1_SEL_SFT |
>  			2 << RT5677_LDO2_SEL_SFT);

[Severity: Medium]
Does returning 0 early when rt5677_release_dsp() fails leave active-bias
values in the regcache for RT5677_DIG_MISC, RT5677_PWR_DIG1, and
RT5677_PWR_ANLG1?

Because rt5677_set_bias_level() returns 0, DAPM advances bias_level to
SND_SOC_BIAS_OFF without running the bias-off writes.  On suspend,
rt5677_suspend() marks the cache dirty without clearing those registers, so
rt5677_resume() -> regcache_sync() replays the stale powered-on values onto
hardware while DAPM remains in SND_SOC_BIAS_OFF and volatile
RT5677_PWR_ANLG2 has PWR_CORE off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225223707.1288=
43-1-mauriziocasciano7@gmail.com?part=3D7
