Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229114;
	b=4Z8LHaF4GQeNTGAr2IBfgH64XP/6b/2NjOrlGdUNtzDE7HeSuqaOYrJgFhPHCBQBGRBb
	 9wxa+Rj52cdw6MpwU/eZ1zm2Oy8cSax3si2/ThFIlo96BgbPJ1OHTKb9fh67EiM7fVpev
	 4M6gFWvPWKxBS7ZeCoquKV7SKFCWscLEhk+5HKHKKZvYBqJwH+bzyel4DOGR0L4Oswdrd
	 OiPdTBrO2Ds1psX7U8sVcOFGviHUH/NQS2V9knfURFieoE0S855TF4ExMai/Yh66ZClyC
	 ym5HFk+NHzLluMoGrHbHdEdxJ4E89rFh16MyU4HXsoZbauzkuRwa3Is+w5U3cr3YRBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229114;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p3RcCnZBHEAL5dyUff8UN2FL3cJ8JJofwN22hxD4Sg0=;
	b=Tq1EHxLSxL5POpmuLX276T28lZtHSU5t09zLWTkrhKlB+H6NtARqYlhPcCKj2+yzi9Z8
	 zbc4W0MePqG9Vkcaqcainr50y+UJ2uIXV55HZV0yZ9EBVdV9zzy4oGFM9Di+lA3TgZqDi
	 NOcgpVoduSHKLZOO4GxdPQbSMR3i4SyCwwnuxopUYfBobg1d9JpFm3swn6/EKESfS+1Oc
	 QPDQWAHlEh1DcMsMonQMzsgX7jlsn1LzRHqPq4KIqQqHyhid5Shl/Y9oIZcWbEDO4apzm
	 O7SzUd0zJPFuWGCJM4Zn31xSUbX1PT7H2lPYtqJsresDGrxRgNYjGUw2RZIZ1ZAqJIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T4/nUUFb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E820606A31A;
	Fri, 25 Dec 2026 20:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T4/nUUFb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C637D1F000D9;
	Fri, 25 Dec 2026 20:05:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798229114;
	bh=p3RcCnZBHEAL5dyUff8UN2FL3cJ8JJofwN22hxD4Sg0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T4/nUUFbDz2jgjrNHSrRHno7fDRunfCitxirIzfz0gEuZ+O7Y7cQWeod9sl5w0A0A
	 G0MthdpsjqTuA6IX03gQOz4CXJrF1xCJci5vWdTp2hrvBtO9lZ9MQ13pe14Hdjl9Y/
	 Aqw0viyHEiKtDgC5HOmnnMeADt1GvivsM4QeRQu6nYiVprujNG+4izVsZ/DUBmZo0z
	 IB1xFdJ1xMRMcGYRf4mvCiBG1qUEUIT+BcI0ofk1Qt1ToHu0J/hqmhmH/sMv/rNEuB
	 LKVPBWzGwHdI8TlHbdNUCCH1U3jfWRsixjbQOq2YLWcNq/uBpUzGTok1D/G3bhblW3
	 9u+Z/qYZzS7Pw==
Message-ID: <sashiko-outbox-288424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 07/10] ASoC: rt5677: Provide a bias path for headset
 buttons
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225183728.805928-8-mauriziocasciano7@gmail.com>
References: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
 <20261225183728.805928-8-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 20:05:13 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] ASoC: rt5677: ignored BIAS_CUR4 error in
  rt5677_set_bias_level()
- [Medium] ASoC: rt5677: rt5677_suspend() clears DSP state without reset
  GPIOs
- [Medium] ASoC: rt5677: broken DAPM sync ordering in
  rt5677_set_dsp_vad()
- [Medium] ASoC: rt5677: stale DSP state after reset in rt5677_remove()
- [Medium] ASoC: rt5677: unchecked DSP stop failure in BIAS_OFF strands
  state
- [Medium] ASoC: rt5677: missing dsp_mode_lock in BIAS_OFF of
  rt5677_set_bias_level()
- [Medium] ASoC: rt5677: locks held across SPI firmware upload in
  rt5677_update_dsp()
- [Medium] ASoC: rt5677: flush_delayed_work() in rt5677_suspend()
  triggers DSP boot
- [Low] ASoC: rt5677: request_firmware() runs before
  cache_restore_pending check
--

commit 0de946500c8cdefb123606f3ae459c3b8e2d245d
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Provide a bias path for headset buttons

This commit adds an optional DAPM headset button bias path and supply
verification helpers to the RT5677 codec driver.  It also reworks DSP VAD
state transitions, locking, and VREF/bias error handling to keep headset
button bias and DSP mode mutually exclusive.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 4f13f401f506e..4f94ea6ede851 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -854,111 +857,156 @@ static int rt5677_parse_and_load_dsp(struct rt567=
7_priv *rt5677, const u8 *buf,
>  	return ret;
>  }
> =20

[ ... ]

>  static int rt5677_set_dsp_vad(struct snd_soc_component *component, bool =
on)
>  {
>  	struct rt5677_priv *rt5677 =3D snd_soc_component_get_drvdata(component);
> -	rt5677->dsp_vad_en_request =3D on;
> -	rt5677->dsp_vad_en =3D on;
> +	struct snd_soc_dapm_context *dapm =3D snd_soc_component_to_dapm(compone=
nt);
> +	int ret;
> =20
>  	if (!IS_ENABLED(CONFIG_SND_SOC_RT5677_SPI))
> -		return -ENXIO;
> +		return on ? -ENXIO : 0;
> +
> +	/* The headset ladder and SPI hotword paths require different BIAS_CUR4=
. */
> +	if (rt5677->headset_bias)
> +		return on ? -EBUSY : 0;
> =20
> -	schedule_delayed_work(&rt5677->dsp_work, 0);
> +	/* Bias OFF flushes dsp_work, so only the requester may sync DAPM. */
> +	snd_soc_dapm_mutex_lock(dapm);
> +	if (on) {
> +		ret =3D snd_soc_dapm_sync_unlocked(dapm);
> +		if (ret < 0) {
> +			snd_soc_dapm_mutex_unlock(dapm);
> +			return ret;
> +		}
> +	}
> +	scoped_guard(mutex, &rt5677->dsp_mode_lock) {
> +		rt5677->dsp_vad_en_request =3D on;
> +		rt5677->dsp_vad_en =3D on;
> +		mod_delayed_work(system_percpu_wq, &rt5677->dsp_work, 0);
> +	}
> +	snd_soc_dapm_mutex_unlock(dapm);
>  	return 0;
>  }

[Severity: Medium]
Does moving snd_soc_dapm_sync() out of rt5677_set_vad_source() and into
rt5677_set_dsp_vad() allow DSP mode activation to race with DAPM widget
writes?

During hotword stream setup, __soc_pcm_prepare() invokes
rt5677_spi_prepare() -> rt5677_set_dsp_vad(true) before calling
snd_soc_dapm_stream_event(..., SND_SOC_DAPM_STREAM_START):

CPU0 (PCM prepare)                 kworker (dsp_work)
__soc_pcm_prepare()
  rt5677_spi_prepare()
    rt5677_set_dsp_vad(true)
      snd_soc_dapm_sync_unlocked()
      mod_delayed_work(dsp_work)
  snd_soc_dapm_stream_event(START) rt5677_update_dsp()
    <DAPM widget regmap writes>      request_firmware()
                                     rt5677_set_vad_source()
                                       is_dsp_mode =3D true  <-- races

Neither DAPM widget writes nor rt5677_read()/rt5677_write() hold
dsp_mode_lock, so switching into DSP mode can race with in-flight DAPM
register writes and corrupt I2C transfers.  Delayed restarts from
SND_SOC_BIAS_STANDBY and rt5677_resume() also skip rt5677_set_dsp_vad()
entirely, leaving DAPM unsynchronized before entering DSP mode.

[ ... ]

> +static int rt5677_update_dsp(struct rt5677_priv *rt5677, bool *failed)
> +{
> +	const struct firmware *fw __free(firmware) =3D NULL;
> +	bool load;
> +	int ret =3D 0;
> +
> +	/* Firmware lookup can sleep for seconds. Leave jack IRQs unblocked. */
> +	scoped_guard(mutex, &rt5677->dsp_mode_lock)
> +		load =3D rt5677->dsp_vad_en && rt5677->dsp_state !=3D RT5677_DSP_RUNNI=
NG;
> +	if (load)
> +		ret =3D request_firmware(&fw, "rt5677_elf_vad", rt5677->dev);
> +
> +	guard(mutex)(&rt5677->irq_lock);
> +	guard(mutex)(&rt5677->dsp_mode_lock);
> +	if (rt5677->cache_restore_pending)
> +		return -EBUSY;

[Severity: Low]
Should cache_restore_pending be checked inside the initial dsp_mode_lock
snapshot before calling request_firmware()?

Previously rt5677_dsp_work() returned early when cache_restore_pending was
set.  As written, rt5677_update_dsp() can block in request_firmware() for
seconds, delaying any flush_delayed_work() in BIAS_OFF or suspend, only to
discard the loaded firmware and return -EBUSY.

[ ... ]

> +	if (rt5677->dsp_vad_en) {
> +		/* A request arriving after the snapshot queues its own work. */
> +		if (rt5677->dsp_state =3D=3D RT5677_DSP_RUNNING || (!fw && !ret))
> +			return 0;
> +		if (!ret) {
> +			rt5677->dsp_state =3D RT5677_DSP_STOPPING;
> +			ret =3D rt5677_start_dsp(rt5677, fw);
> +		}

[Severity: Medium]
Can holding both irq_lock and dsp_mode_lock across rt5677_start_dsp() stall
jack interrupts and card-wide DAPM operations?

rt5677_start_dsp() polls for DSP boot and uploads the full ELF firmware
through rt5677_parse_and_load_dsp() -> rt5677_spi_write() in synchronous
240-byte SPI bursts at 6 MHz, which takes tens to hundreds of milliseconds.
While both locks remain held, rt5677_irq() blocks on irq_lock, and paths
such as rt5677_set_dsp_vad() and rt5677_set_bias_level() block on
dsp_mode_lock while holding card->dapm_mutex.

[ ... ]

> @@ -4663,23 +4909,25 @@ static int rt5677_set_bias_level(struct snd_soc_c=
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
> -			regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG2,
> -				RT5677_PWR_CORE, RT5677_PWR_CORE);
> -			regmap_update_bits(rt5677->regmap, RT5677_DIG_MISC,
> -				0x1, 0x1);
> +			ret =3D rt5677_start_vref(rt5677);
> +			if (ret)
> +				return ret;
> +			ret =3D regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG2,
> +						 RT5677_PWR_CORE, RT5677_PWR_CORE);
> +			if (ret)
> +				return ret;
> +
> +			return regmap_write_bits(rt5677->regmap, RT5677_DIG_MISC, 0x1, 0x1);
>  		}
>  		break;

[Severity: Medium]
Should the return value of the RT5677_BIAS_CUR4 update be checked here too?

RT5677_PR_BASE + RT5677_BIAS_CUR4 falls inside rt5677_ranges, so
rt5677_volatile_register() marks it uncached.  If that paged I2C update
fails transiently while the subsequent PREPARE writes succeed, DAPM reaches
SND_SOC_BIAS_ON with BIAS_CUR4 still cleared from SND_SOC_BIAS_OFF.
rt5677_check_headset_bias() only verifies RT5677_PWR_ANLG1 and
RT5677_PWR_ANLG2, so it reports ready with the headset ladder bias
misconfigured.

[ ... ]

> @@ -4690,7 +4938,7 @@ static int rt5677_set_bias_level(struct snd_soc_com=
ponent *component,
> =20
>  	case SND_SOC_BIAS_OFF:
>  		flush_delayed_work(&rt5677->dsp_work);
> -		if (rt5677->is_dsp_mode) {
> +		if (rt5677->dsp_state !=3D RT5677_DSP_IDLE) {
>  			/* Turn off the DSP before suspend */
>  			rt5677->dsp_vad_en =3D false;
>  			schedule_delayed_work(&rt5677->dsp_work, 0);

[Severity: Medium]
Does SND_SOC_BIAS_OFF need rt5677->dsp_mode_lock to serialize against
rt5677_suspend() and rt5677_resume()?

Both rt5677_suspend() and rt5677_resume() run without card->dapm_mutex and
rely on dsp_mode_lock.  On platforms using GPIO jack detection,
snd_soc_jack_pm_notifier() queues jack work on PM_POST_SUSPEND that enters
snd_soc_dapm_sync() concurrently with snd_soc_card_resume_deferred():

CPU0 (GPIO jack work)              CPU1 (deferred resume)
snd_soc_dapm_sync()                rt5677_resume()
  rt5677_set_bias_level(BIAS_OFF)    guard(mutex)(&dsp_mode_lock)
    flush_delayed_work(dsp_work)
    dsp_vad_en =3D false  <-- race --> if (rt5677->dsp_vad_en)
    <power-down regmap writes>         schedule_delayed_work(dsp_work)

Without dsp_mode_lock (and a cache_restore_pending check), BIAS_OFF races
on dsp_state and dsp_vad_en and can issue power-down register writes
concurrently with hardware reset and regcache_cache_only(), or leave
dsp_work scheduled to boot while bias is off.

[Severity: Medium]
What happens if dsp_work fails to stop the DSP during SND_SOC_BIAS_OFF?

If rt5677_update_dsp() fails (for example, returning -EBUSY when
cache_restore_pending is set or hitting an I2C error in
rt5677_release_dsp()), rt5677_dsp_work() only logs the error without
retrying and leaves dsp_state in RT5677_DSP_STOPPING (and is_dsp_mode true
if rt5677_stop_dsp() failed).  BIAS_OFF does not verify that dsp_state
reached RT5677_DSP_IDLE after the second flush_delayed_work(), so it powers
down the codec through misrouted DSP-mode writes and leaves dsp_state
stranded in RT5677_DSP_STOPPING until reset or removal.

[ ... ]

> @@ -4925,6 +5171,14 @@ static void rt5677_remove(struct snd_soc_component=
 *component)
>  	struct rt5677_priv *rt5677 =3D snd_soc_component_get_drvdata(component);
> =20
>  	cancel_delayed_work_sync(&rt5677->dsp_work);
> +	rt5677->dsp_vad_en =3D false;
> +	rt5677->dsp_vad_en_request =3D false;
> +	rt5677->headset_bias =3D false;
> +	if (rt5677->dsp_state !=3D RT5677_DSP_IDLE) {
> +		bool failed =3D false;
> +
> +		rt5677_update_dsp(rt5677, &failed);
> +	}
> =20
>  	regmap_write(rt5677->regmap, RT5677_RESET, 0x10ec);
>  	gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);

[Severity: Medium]
If rt5677_update_dsp() fails in rt5677_remove(), can is_dsp_mode and
dsp_state remain stale after the codec is reset and powered down?

rt5677_remove() ignores the return value of rt5677_update_dsp() and never
clears is_dsp_mode or dsp_state.  When is_dsp_mode stays true, the
RT5677_RESET write is misrouted through DSP-mode I2C, and a subsequent
sound card rebind inherits stale DSP state that breaks register I/O and
keeps rt5677_check_headset_bias() returning 1.

In addition, because rt5677_init_irq() registers the threaded IRQ before
devm_snd_soc_register_component(), reverse devres teardown on I2C unbind
frees rt5677->component before freeing i2c->irq.  If rt5677_irq() fires in
that window while is_dsp_mode is still true, an I2C error in
rt5677_dsp_mode_i2c_read_addr() dereferences the freed component->dev
(use-after-free).

[ ... ]

> @@ -4944,6 +5198,9 @@ static int rt5677_suspend(struct snd_soc_component =
*component)
>  		}
>  	}
> =20
> +	flush_delayed_work(&rt5677->dsp_work);
> +	/* Drain bias transactions after disabling the IRQ, before reset. */
> +	guard(mutex)(&rt5677->dsp_mode_lock);

[Severity: Medium]
Can flush_delayed_work(&rt5677->dsp_work) synchronously start the DSP and
call request_firmware() during system suspend?

flush_delayed_work() deletes a pending timer and runs the work item
immediately rather than canceling it.  When the codec is already in
SND_SOC_BIAS_OFF and a delayed dsp_work is pending (such as re-suspending
within 1000 ms of rt5677_resume()), rt5677_suspend() invokes
rt5677_update_dsp() -> request_firmware() after userspace tasks are frozen.

On sysfs fallback this hits WARN_ON(usermodehelper_read_trylock()) and
fails, causing rt5677_update_dsp() to clear dsp_vad_en and
dsp_vad_en_request so wake-on-voice is lost and the codec is powered off.
If the firmware is cached, rt5677_start_dsp() runs synchronously during
suspend without waiting for the 1000 ms MCLK-settle delay.

> @@ -4951,6 +5208,8 @@ static int rt5677_suspend(struct snd_soc_component =
*component)
> =20
>  		gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
>  		gpiod_set_value_cansleep(rt5677->reset_pin, 1);
> +		rt5677->is_dsp_mode =3D false;
> +		rt5677->dsp_state =3D RT5677_DSP_IDLE;
>  	}
> =20
>  	return 0;

[Severity: Medium]
Should is_dsp_mode and dsp_state only be cleared here when at least one of
pow_ldo2 or reset_pin is present?

Both GPIOs are acquired with devm_gpiod_get_optional() in
rt5677_i2c_probe(), so on boards where both are NULL neither call resets or
powers down the codec.  If an earlier rt5677_stop_dsp() failure left the
hardware in DSP mode while dsp_vad_en is false, clearing is_dsp_mode
unconditionally causes rt5677_resume() to send normal-mode I2C writes from
regcache_sync() to a codec still in DSP mode, and because RT5677_PWR_DSP1
is now volatile, cache replay will never clear DSP mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225183728.8059=
28-1-mauriziocasciano7@gmail.com?part=3D7
