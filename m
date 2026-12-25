Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209156;
	b=ZOujcy5+ousGpnM7fahwAEkOPc6TJ2E7xKh2Xo5coXElcxl5PQTfX2F+wzlfdABzG6rM
	 WEHY1/rUcOfaqp9uzMt4nc5DEsfZ4NsR3NFOhShYyLsPYvWzuOonwJR25zeJY3TDDCSDA
	 P7QVhiOd4UEg5k9tvjj5SKkOz0nkNZtemSmq2anb3LYNdcNIuzd+I+gLUXf7zeqvF60Qh
	 PKFt4VsA5q24fCCycyv8fjl7OwEhT0lm+keU/ytKqeYHINDi80cupi085QTk+BAcTqNBY
	 ZrrjDyGSaqst/bvJcYOgmjliZnd8wQKWzrGTnW+9IBZxzYM4Uv5SvxAamm0mMd8O2Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209156;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o3DyopmIoZqa1wxP3v91JKyDvoXKiSjXGIWakb3PJtc=;
	b=V/cH54E12NAyEqFW4Y6awxBU1SrHjpgkc2OsxMYM9w/ZnFUFkAbwck8fidcHkHmUKJzk
	 bBzDEl7NT0E2we3fevFoIrCwxvfAhIdBkUaukiHDQKxh0Sfp2Sw6Ru6UizCrYoxrGsGTl
	 m1hwi1lGYaVEbHJkZao+QELD7TBEhjUT2uscVwK02DnLshy/ZukrD/WNFNgWqe6bUpo3S
	 Mi7MrXBwmT5odNAgVEMguJVFFMOLYHgrkHaE5OEERt3TzHDUU+HW/ehUH6wiqTf4oidVi
	 kj1GBtRSOia90GEMKcSMtnJ30EIMPOYd+Igz6HTiVLfv+735SmXe34dTbOHir3ljkzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QD+bprM6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726CF606A31F;
	Fri, 25 Dec 2026 14:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QD+bprM6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF3521F000D9;
	Fri, 25 Dec 2026 14:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798209156;
	bh=o3DyopmIoZqa1wxP3v91JKyDvoXKiSjXGIWakb3PJtc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QD+bprM6GtiilizkpHYqQJ046CsGd+plMHjfZSR1S9nqq3/qfvSaIYlDIoLWQSpxn
	 GwG3Ln6rCGC3yBwm7Uf2V9miNZ65qmcFPDeXsdOOexO6+CFnE6tt2AaITJoXtp3Azv
	 QoUcV8zCdlI6BtDPRd3dZUGzUReOaKjqnJuvfqY/cSrPZslKSQkwfgqU49NnbV7TL5
	 f39JwGsTHbzg0baeY8B8GyGMjUqZgHda5DGdqcZIKRKosR2zZwk0BdB7zL00AH0R4r
	 HHSH0tojrRE+lee/XLqZh+XpJq4REiUriCOdmYZ/h0hIIpuzAGCHdPNejIjHzB9HVL
	 NpERXY5kJxx/w==
Message-ID: <sashiko-outbox-288315@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 07/10] ASoC: rt5677: Provide a bias path for headset
 buttons
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225140546.445667-8-mauriziocasciano7@gmail.com>
References: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
 <20261225140546.445667-8-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 14:32:35 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] ASoC: rt5677: dsp_work trylock reschedule defeats BIAS_OFF
  flush on suspend
- [High] ASoC: rt5677: rt5677_suspend() resets codec without clearing
  is_dsp_mode
- [High] ASoC: rt5677: self-deadlock between rt5677_dsp_work() and async
  BIAS_OFF
- [Medium] ASoC: rt5677: BIAS_OFF -EIO unbalances runtime PM and skips
  suspend
- [Medium] ASoC: rt5677: rt5677_dsp_work() cancel path clobbers
  dsp_vad_en
- [Medium] ASoC: rt5677: failed RT5677_PWR_DSP1 write poisons regcache
  on resume
--

commit 68b9b15e88ea42f9cd39666201b5fb6428ccf653
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Provide a bias path for headset buttons

This commit adds an optional DAPM headset button bias path on MICBIAS1,
serializes reference settling and physical register checks with DSP mode
transitions, and exports helpers for machine drivers to register, check,
and wait on headset bias.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 4f13f401f506e..9ea6cae44c641 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -912,19 +914,37 @@ static void rt5677_dsp_work(struct work_struct *wor=
k)
>  		 * output if a hotword is detected.
>  		 */
> =20
> -		rt5677_set_vad_source(rt5677);
> -		rt5677_set_dsp_mode(rt5677, true);
> +		/* Do not take the interface from an active button supply. */
> +		/* Bias OFF can flush this work with the DAPM mutex held. */
> +		if (!mutex_trylock(&rt5677->component->card->dapm_mutex)) {
> +			schedule_delayed_work(&rt5677->dsp_work, msecs_to_jiffies(20));
> +			return;
> +		}

[Severity: High]
Can rescheduling dsp_work here defeat flush_delayed_work(&rt5677->dsp_work)
in SND_SOC_BIAS_OFF during system suspend?

snd_soc_suspend() holds card->dapm_mutex across snd_soc_dapm_sync() while
transitioning the codec to SND_SOC_BIAS_OFF.  If dsp_work is queued to
enable VAD (for example during the 1000 ms delay scheduled in
SND_SOC_BIAS_STANDBY), flush_delayed_work() runs rt5677_dsp_work(),
mutex_trylock() fails, and the worker re-arms itself 20 ms later and
returns with is_dsp_mode still false.  BIAS_OFF then skips clearing
dsp_vad_en, rt5677_suspend() skips cache-only mode and hardware reset, and
20 ms later dsp_work wakes up during suspend to power on the DSP without
MCLK and call request_firmware().

Reaching directly into card->dapm_mutex with raw mutex_trylock() also
acquires lockdep subclass 0 (SND_SOC_DAPM_CLASS_ROOT) rather than
SND_SOC_DAPM_CLASS_RUNTIME used by snd_soc_card_dapm_mutex_lock().

> +		ret =3D snd_soc_dapm_sync_unlocked(dapm);
> +		if (ret < 0 || snd_soc_dapm_get_pin_status(dapm, RT5677_HEADSET_BUTTON=
S)) {
> +			snd_soc_dapm_mutex_unlock(dapm);
> +			goto cancel;
> +		}
> +
> +		mutex_lock(&rt5677->dsp_mode_lock);
> +		snd_soc_dapm_mutex_unlock(dapm);
> +		ret =3D rt5677_set_vad_source(rt5677);
> +		if (!ret)
> +			rt5677->is_dsp_mode =3D true;
> +		mutex_unlock(&rt5677->dsp_mode_lock);
> +		if (ret)
> +			goto cancel;

[Severity: Medium]
Can a failed RT5677_PWR_DSP1 write in rt5677_set_vad_source() poison the
regcache and break the next resume?

RT5677_PWR_DSP1 is cached in the rbtree regcache, and _regmap_write()
writes the new value into the cache before map->reg_write() without rolling
it back on I2C failure.  Because is_dsp_mode remains false on error, cancel
skips rt5677_stop_dsp() and leaves RT5677_PWR_DSP set in the cache.  On the
next suspend/resume cycle, regcache_sync() replays RT5677_PWR_DSP1 and
switches the chip into DSP I2C mode mid-sync while is_dsp_mode is false,
corrupting the remaining synced registers and subsequent I2C traffic.

[ ... ]

> +cancel:
> +		rt5677->dsp_vad_en =3D false;
> +		rt5677->dsp_vad_en_request =3D false;

[Severity: Medium]
Can these unlocked writes clobber a concurrent DSP VAD enable request?

CPU0 (rt5677_dsp_work)           CPU1 (rt5677_dsp_vad_put)
snd_soc_dapm_mutex_unlock(dapm)
                                 snd_soc_dapm_mutex_lock(dapm)
                                 rt5677_set_dsp_vad(..., true)
                                   dsp_vad_en_request =3D true
                                   dsp_vad_en =3D true
                                   schedule_delayed_work(&dsp_work, 0)
                                 snd_soc_dapm_mutex_unlock(dapm)
cancel:
  dsp_vad_en =3D false             <-- clobbers accepted request
  dsp_vad_en_request =3D false

rt5677_dsp_vad_put() returns 0 (or rt5677_spi_prepare() succeeds), but the
newly queued dsp_work reads dsp_vad_en as false and silently drops the
enable request.

[ ... ]

> @@ -4689,12 +4917,15 @@ static int rt5677_set_bias_level(struct snd_soc_c=
omponent *component,
>  		break;
> =20
>  	case SND_SOC_BIAS_OFF:
> -		flush_delayed_work(&rt5677->dsp_work);
> +		if (current_work() !=3D &rt5677->dsp_work.work)
> +			flush_delayed_work(&rt5677->dsp_work);

[Severity: High]
Does the current_work() check fail to prevent a self-deadlock when
rt5677_dsp_work() calls snd_soc_dapm_sync_unlocked(dapm)?

system_percpu_wq (dsp_work)       async_wq (dapm_post_sequence_async)
rt5677_dsp_work()
  mutex_trylock(&card->dapm_mutex)
  snd_soc_dapm_sync_unlocked()
    dapm_power_widgets()
      async_schedule_domain(...)
                                  dapm_post_sequence_async()
                                    rt5677_set_bias_level(BIAS_OFF)
                                      current_work() !=3D &dsp_work.work
                                      flush_delayed_work(&dsp_work)
      async_synchronize_full_domain() <-- deadlock

dapm_power_widgets() runs component SND_SOC_BIAS_OFF callbacks on async_wq
under a separate async entry work item while waiting in
async_synchronize_full_domain().  Because current_work() does not match
&rt5677->dsp_work.work on async_wq, flush_delayed_work() still executes and
blocks forever on rt5677_dsp_work() while card->dapm_mutex is held, hanging
subsequent DAPM operations and suspend.

>  		if (rt5677->is_dsp_mode) {
>  			/* Turn off the DSP before suspend */
>  			rt5677->dsp_vad_en =3D false;
>  			schedule_delayed_work(&rt5677->dsp_work, 0);
>  			flush_delayed_work(&rt5677->dsp_work);
> +			if (rt5677->is_dsp_mode)
> +				return -EIO;
>  		}

[Severity: Medium]
Does returning -EIO from SND_SOC_BIAS_OFF unbalance runtime PM and cause
suspend to skip rt5677_suspend()?

When snd_soc_dapm_set_bias_level() gets an error, dapm->bias_level stays at
SND_SOC_BIAS_STANDBY, yet dapm_post_sequence_async() still calls
pm_runtime_put() unconditionally.  The next power-up skips
pm_runtime_get_sync() because bias is already STANDBY, and a later BIAS_OFF
calls pm_runtime_put() a second time.  Because rt5677 does not set
idle_bias_on, snd_soc_suspend() also skips rt5677_suspend() when bias is
left in SND_SOC_BIAS_STANDBY, leaving the codec IRQ enabled and the
reset/power GPIOs unasserted across suspend.

[ ... ]

> @@ -4944,6 +5175,8 @@ static int rt5677_suspend(struct snd_soc_component =
*component)
>  		}
>  	}
> =20
> +	/* Drain bias transactions after disabling the IRQ, before reset. */
> +	guard(mutex)(&rt5677->dsp_mode_lock);
>  	if (!rt5677->dsp_vad_en) {
>  		WRITE_ONCE(rt5677->cache_restore_pending, true);
>  		regcache_cache_only(rt5677->regmap, true);

[Severity: High]
Can rt5677_suspend() hardware-reset the codec back to normal I2C mode while
rt5677->is_dsp_mode remains true?

If rt5677_stop_dsp() fails its retries (or rt5677_set_dsp_vad(component,
false) clears dsp_vad_en shortly before suspend while the idle codec is
already in SND_SOC_BIAS_OFF), this branch asserts pow_ldo2 low and
reset_pin high without clearing is_dsp_mode.  On resume, regcache_sync()
then sends every register write through rt5677_dsp_mode_i2c_write() to a
normal-mode codec, hitting physical address 0x00 (RT5677_RESET) and
0x01/0x03/0x04 on each synced register, corrupting cache restoration and
leaving rt5677_check_headset_bias() stuck returning 1 indefinitely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225140546.4456=
67-1-mauriziocasciano7@gmail.com?part=3D7
