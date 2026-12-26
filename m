Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245080;
	b=J6L/FxKBAobbSfSv/gf2hORsREcbrv0yfCWMycxtP+Sh92dGSd18xfXicqWT67IoxDGJ
	 MrK5LxuqSxKF+ls2FI8Wm/ntRD8us3/qCJssGfhWIUxb2dtPiT+DXYqYQDiE7BUkbzWvf
	 IFh6Z0GIRLhxoP3MQRT3LvDU0LOfoZoFFmFZq8huVh+NqJLPEKsuHxcqEhbOvH7Bu41el
	 YmDHz4cwanN+vucT86kuJYUWwZIMMbo7osmfj5Bi+0agipBssoRBRL4vaIb9iEUzGJKrU
	 73Vy/g8cvGX89Ah/VuPJAmvEQWVaUpd5HEPtvUYStZHegJzApWkpz6wSrD9YVFMa1ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245080;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B1qi06U0clM0fo2LUzZ8tAU9585XqLu+OoVl3Y0QluY=;
	b=xFSqzOZFylr59O7neXl+s5m37yq5Rq8fYTzR7UG4xO0XuZzis8cxB1bsKOxzZrrmP8d6
	 wQLFRjSLhM+/Yem/+maNRS/zKpuZOPYJOR7lqjzqEOdY+HxfTq5pvPbNeQfoNeprLMraN
	 Lx4f26ttM4xyCMIEn2o60gBjOAUqHrdgToEnGbA90S5jujRw+PxHZak8fn2Yw2D+y4O+4
	 9x5tTa7AcLg08TRAtALaFWwNRAyZ0i3FaeEKAprtfyqMy7Wg9boChVuPpJiO/m9MIHzkV
	 TraX+uMxMuffNzMhA3vXWy5AjzP1I81J92jG665iIodyCo5WaB+M9tnB4r8MdxPTKcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvUqCHzd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A8C606A31A;
	Sat, 26 Dec 2026 00:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvUqCHzd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F6F81F000D9;
	Sat, 26 Dec 2026 00:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798245079;
	bh=B1qi06U0clM0fo2LUzZ8tAU9585XqLu+OoVl3Y0QluY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bvUqCHzdll6tWDNX9gd2r1bkKGvahA65kYIs2YwjzcwZe4LFI7KTdkB+9yrb/dnS5
	 x6+v5L4/ZkGneJjjikvhNmwKC89FeY/6pmG/b/SYF6Yg9qTnx/SZMr7nrZfHI2q8pt
	 Ip0aI7UHoX/Y2pU1u1GQMrTbxHXMMKAXmAQXrGcN5NabpFVyAXpow8odq0wINhvW8O
	 u0bT1wkt0O5IvjLO0RzG417POSfc5J+wzpmBfVnN3sl8X0QN/BBqCIfA3723r6k2R3
	 /QBdOlWWUPviFk3QOhYRf8Oyr327yBg/v7z2y9tuJl5PaRIzRyLz+mmorBJ3S8RYNf
	 W8zBRxiqXHDrg==
Message-ID: <sashiko-outbox-288552@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 03/10] ASoC: ts3a227e: Recover jack state after
 failed register reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226001341.211005-4-mauriziocasciano7@gmail.com>
References: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
 <20261226001341.211005-4-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 00:31:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: ts3a227e: missing KP_INTERRUPT drain in
  ts3a227e_enable_keys()
- [Low] ASoC: ts3a227e: direct access to internal ALSA registered fields
  and devices
- [Low] ASoC: ts3a227e: unbounded backoff polling in
  ts3a227e_wait_card()
--

commit 6c4750590ac4b9d4ab8a8634a48bc47c9e08049a
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Recover jack state after failed register reads

This commit reworks the ts3a227e headset jack driver to serialize IRQ
handling, delayed recovery work, PM, and jack registration under a mutex,
retry failed register reads, and bind jack detection to ALSA device
registration and disconnect callbacks.

> diff --git a/include/sound/core.h b/include/sound/core.h
> index 4cecf04204f40..ffbae18680253 100644
> --- a/include/sound/core.h
> +++ b/include/sound/core.h
> @@ -47,6 +47,7 @@ enum snd_device_type {
>  	SNDRV_DEV_SEQUENCER,
>  	SNDRV_DEV_HWDEP,
>  	SNDRV_DEV_JACK,
> +	SNDRV_DEV_JACK_DETECT,	/* Disconnect detectors before their jacks */
>  	SNDRV_DEV_CONTROL,	/* NOTE: this must be the last one */
>  };

[Severity: Low]
Should a single codec driver add SNDRV_DEV_JACK_DETECT and manage raw ALSA
snd_device objects directly?

In ts3a227e_bind_locked(), ts3a227e_bind(), and ts3a227e_component_remove(),
the driver calls snd_device_new(), snd_device_register(), and
snd_device_free() directly on card->snd_card, and reaches into internal ALSA
fields ts->card->registered and jack->jack->registered (in
ts3a227e_map_keys()).

Because card->devices has no internal locking and these fields are private
to ALSA core, coupling an I2C codec driver to them makes ALSA/ASoC lifecycle
changes fragile. Moving late-attach key mapping and detector disconnect
ordering into ASoC/ALSA jack core helpers would keep these internals
encapsulated.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index dfd16ac19469f..98e2c32faf9de 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> +static void ts3a227e_wait_card(struct ts3a227e *ts)
> +{
> +	ts3a227e_release_buttons(ts);
> +	ts->pending_report =3D false;
> +	ts->phase =3D TS3A227E_WAIT_CARD;
> +	if (delayed_work_pending(&ts->key_work))
> +		return;
> +
> +	/* Neither final bind nor the transition to D0 signals the switch. */
> +	ts3a227e_queue(ts, 20 << ts->wait_shift);
> +	if (ts->wait_shift < 6)
> +		ts->wait_shift++;
> +}

[Severity: Low]
Can ts3a227e_wait_card() avoid unbounded polling with a 1280 ms backoff?

Because snd_soc_resume() defers restoring SNDRV_CTL_POWER_D0 to
card->deferred_resume_work, ts3a227e_resume() -> ts3a227e_restart() enters
ts3a227e_wait_card() on normal system resume (and ts3a227e_register()
similarly polls after 10 ms waiting for bind_complete).

This can add up to 1.28 s of jack detection latency and keeps waking the CPU
every 1.28 s if the card remains out of D0 while the switch is awake, such =
as
after snd_soc_poweroff(). Notifying registered jack detectors from ASoC core
on bind completion and D0 resume would remove the polling loop and its state
tracking.

[ ... ]

> +static int ts3a227e_enable_keys(struct ts3a227e *ts)
> +{
> +	unsigned int events;
> +	int ret;
> +
> +	/* Jack notification and bias checks may sleep across a swap. */
> +	ret =3D regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
> +	if (ret) {
> +		ts3a227e_reserve_retry(ts);
> +		return ret;
> +	}
> +	if (events & (INS_REM_EVENT | DETECTION_COMPLETE_EVENT))
> +		goto resample;
> +
> +	ret =3D regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2,
> +				 KP_ENABLE, KP_ENABLE);
> +	if (ret)
> +		return ret;
> +
> +	/* A replacement may have arrived after we sampled the accessory. */
> +	ret =3D regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
> +	if (ret || (events & (INS_REM_EVENT | DETECTION_COMPLETE_EVENT))) {
> +		int disable =3D ts3a227e_disable_keys(ts);
> +
> +		if (ret) {
> +			ts3a227e_reserve_retry(ts);
> +			return ret;
> +		}
> +		ts3a227e_reset_retries(ts);
> +		if (disable)
> +			return disable;
> +		goto resample;
> +	}
> +
> +	ts->phase =3D TS3A227E_ARMED;
> +	ts3a227e_done(ts);
> +	return 0;

[Severity: Medium]
Can ts3a227e_enable_keys() leave a headset button permanently stuck pressed
if a stale press is still latched in TS3A227E_REG_KP_INTERRUPT?

When the driver leaves TS3A227E_ARMED via ts3a227e_wait_card() or
ts3a227e_recover(), hardware KP_ENABLE remains set. On recovery,
ts3a227e_process_events() reads TS3A227E_REG_KP_INTERRUPT before reading
TS3A227E_REG_ACCESSORY_STATUS and calling ts3a227e_disable_keys().

A button press in that I2C window latches PRESS_MASK(i) and asserts INTB,
and if the button is released while KP_ENABLE is 0 during
ts3a227e_jack_report(), hardware never latches RELEASE_MASK(i).

Because ts3a227e_enable_keys() re-enables KP_ENABLE and sets TS3A227E_ARMED
without draining TS3A227E_REG_KP_INTERRUPT while KP_ENABLE is 0, the pending
INTB fires ts3a227e_interrupt() after ts->lock is dropped and reports the
stale press with no matching release. Reading TS3A227E_REG_KP_INTERRUPT
while KP_ENABLE is disabled before re-arming would clear any stale latch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226001341.2110=
05-1-mauriziocasciano7@gmail.com?part=3D3
