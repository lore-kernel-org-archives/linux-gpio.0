Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798314648;
	b=Y67ZkaCQv8F6LFf+vaO/fTpVlRaZqYrGFddDTQfe3KyoavSsZ6Q5LQiJ1hDccfJBf7is
	 juoyvgiKOxkCZRpmU7wDbs8sl3pi3bwWSoGKaV2FEIrn6BZDrnxT7fW+Ien4y71dUvLzC
	 KVgPD9uc3Gh0SEBuvMJ71JcWh1C6emQ5U/23gIxDu2BBhBE44L9lF/mRZC9C7uAJdJvQn
	 HcwqE/7ziOxsNXTTme4FWANXbhk4lKJn7zf6WiNl/l3kx0fVwAK5FEvzi8Qci4zg+ZVpT
	 x/BWPVu0/Z9Vqpc7smrSfJxKF79+/Iq7oERhEc13mrobkjnPvNPD4fqeSj5ljT7WCug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314648;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OHBSZ4RnAtJ/Phg1V0hRD1/VVAO/hJn+pJaXq9HfZ78=;
	b=sNVFbyx32m0AGaFP1YR6BpnlDYHDAdzT9yHroo2OxFWqm15UFwPIMZyWV/nkn50e+cFI
	 fki2bHFtmcdLbLVBzH7DiWFDmU37zZ41Gm1L01mnUQvQv1IyMZvaLveFpSvIQ2Z1lxCV7
	 4Ne9VyGhdEfkpKRSJlA1voo0kJR6J6G6r96mNObF8/XR9cfTmo6eY71SQ/JAjdqwnPmp+
	 irJoeM8f3zy5FVJWb1PbNxOIrwf2FGX0HOPTk3JVaBCDFWf26rYY1sP8z7tgYG7Jqt9Lh
	 WAwMvzgL+7jJuEtpxZYQn/+p6Bsrnb/eoq979UqjakzFgx7KEcS45MEcxLFr5lkMRBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVvD3wcZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8802606A31A;
	Sat, 26 Dec 2026 19:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVvD3wcZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4EB51F000D9;
	Sat, 26 Dec 2026 19:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798314647;
	bh=OHBSZ4RnAtJ/Phg1V0hRD1/VVAO/hJn+pJaXq9HfZ78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eVvD3wcZTzkcl8VT2N9rKhNqVD7mBha/uZuJn/Mi2D76QpdILKCddix1PgzO95cB9
	 wk9mb5n2DeA96/SPZuoAkLUW81R0XuIKYoa/xV5j6BECvxUFeH5b9SbliqlLV5jaeM
	 I4U2lGx0Nyqmw7T/UvkdDbfdfaTIYOrEWwoSFKjr0Cb6W3chOp+y772JO/4J3MYedq
	 BAm6i4PuvGs0NH9i1sTxiH6Zg0JFuBQ3gxhPczWpbGfB4JD9eZBnOrU+0p7HiYzSvS
	 SKCn9mBEMZwmUD2bR4n4TspEdqGVlQuiPnbu+wmm25zMDG1VLwiTBhRBkV151TkQgM
	 XZrIOXtRH/k2Q==
Message-ID: <sashiko-outbox-289220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 03/11] ASoC: ts3a227e: Recover jack state after
 failed register reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226193124.1454905-4-mauriziocasciano7@gmail.com>
References: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
 <20261226193124.1454905-4-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 19:50:47 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: ts3a227e: final retry aborted on KP_INTERRUPT read
  failure
- [Low] ASoC: soc-jack: detector API reaches into snd_jack internals and
  mixes scope
- [Low] ASoC: ts3a227e: over-complex multi-flag recovery state machine
--

commit 8dc6570187f615a9a9b3131ececfcf061026f67b
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Recover jack state after failed register reads

This commit adds an ASoC jack detector lifecycle API and reworks the ts3a22=
7e
driver to serialize jack reporting with card bind, suspend, and delayed I2C
error recovery.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index dfd16ac19469f..a5bf68f3efd30 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> @@ -24,6 +28,22 @@ struct ts3a227e {
>  	struct snd_soc_jack *jack;
>  	bool plugged;
>  	bool mic_present;
> +	struct mutex lock; /* Serializes IRQ, work, PM and jack registration. */
> +	enum {
> +		TS3A227E_IDLE,
> +		TS3A227E_WAIT_CARD,
> +		TS3A227E_ARMED,
> +		TS3A227E_RETRY,
> +	} phase;
> +	unsigned int retries;
> +	bool suspended;
> +	struct snd_soc_jack_detector detector;
> +	bool retry_queued;
> +	bool pending_report;
> +	bool resampled;
> +	int reported;
> +	bool online;
> +	struct delayed_work key_work;
>  	unsigned int buttons_held;
>  	int irq;
>  };

[Severity: Low]
Can this recovery state machine be simplified?

For a 16-register switch, the driver now tracks a four-phase enum alongside
nine new mutable fields (retries, suspended, retry_queued, pending_report,
resampled, reported, online, detector, and key_work), and mutates retries
backwards in both ts3a227e_reserve_retry() and ts3a227e_interrupt().

That coupling spreads deeply nested branching across
ts3a227e_process_events() and makes retry edge cases fragile to maintain.
Resynchronizing ACCESSORY_STATUS and KP_ENABLE with a straightforward retry
counter would cover the same recovery path with fewer interacting flags.

[ ... ]

> +	ret =3D regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
>  	if (ret) {
> -		dev_err(dev, "failed to clear interrupt ret=3D%d\n", ret);
> +		/*
> +		 * A failed read can still acknowledge a change. On the last
> +		 * attempt check the live state without consuming another
> +		 * interrupt or extending retries for an unchanged jack.
> +		 */
> +		if (!work || ts->retries !=3D 3)
> +			return ret;
> +		latch_err =3D ret;
> +		changed =3D true;
> +		keys =3D 0;
> +		goto sample;
> +	}
> +
> +	changed =3D events & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT);
> +	*handled =3D changed;
> +	if (changed) {
> +		ts->pending_report =3D false;
> +		ts3a227e_reset_retries(ts);
> +	}
> +
> +	ret =3D regmap_read(ts->regmap, TS3A227E_REG_KP_INTERRUPT, &keys);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does returning directly here abandon jack recovery on the final retry?

On the third delayed attempt (work =3D=3D true and ts->retries =3D=3D 3), a=
 failed
TS3A227E_REG_INTERRUPT read jumps to sample: to read ACCESSORY_STATUS.  If
TS3A227E_REG_INTERRUPT succeeds with no latched change, ts->retries stays
at 3, and a subsequent TS3A227E_REG_KP_INTERRUPT read failure returns
before sample: even though keys is unused in TS3A227E_RETRY.

ts3a227e_recover() then skips queuing further work because ts->retries < 3
is false, leaving ALSA jack state stale and headset button detection off
until a future physical plug or unplug event.  Jumping to sample: on
work && ts->retries =3D=3D 3 here too would avoid dropping the final recove=
ry.

[ ... ]

> diff --git a/sound/soc/soc-jack.c b/sound/soc/soc-jack.c
> index 78910c6343009..c329e03b5c02a 100644
> --- a/sound/soc/soc-jack.c
> +++ b/sound/soc/soc-jack.c

[ ... ]

> +int snd_soc_jack_add_detector(struct snd_soc_jack *jack,
> +			      struct snd_soc_jack_detector *detector,
> +			      const unsigned int *keys, size_t count)
> +{
> +	struct snd_card *card =3D jack->card->snd_card;
> +	size_t i;
> +	int ret;
> +
> +	if (count > 6 || (count && !keys) || !detector->ready || !detector->sto=
p)
> +		return -EINVAL;
> +	if (detector->card && detector->card !=3D jack->card)
> +		return -EINVAL;
> +
> +	/* Validate the whole map before registering or changing any keys. */
> +	for (i =3D 0; i < count; i++)
> +		if (!keys[i] || keys[i] > KEY_MAX)
> +			return -EINVAL;
> +
> +	if (!detector->card) {
> +		ret =3D snd_device_new(card, SNDRV_DEV_JACK_DETECT, detector, &detecto=
r_ops);
> +		if (ret)
> +			return ret;
> +		detector->card =3D jack->card;
> +		INIT_WORK(&detector->work, detector_work);
> +		if (card->registered) {
> +			ret =3D snd_device_register(card, detector);
> +			if (ret)
> +				return ret;
> +		}
> +	}
> +
> +	/* A late attachment must keep the registered input capabilities. */
> +	if (jack->jack && !jack->jack->registered)
> +		for (i =3D 0; i < count; i++)
> +			snd_jack_set_key(jack->jack, SND_JACK_BTN_0 >> i, keys[i]);
> +	return 0;
> +}

[Severity: Low]
Should snd_soc_jack_add_detector() avoid inspecting jack->jack->registered
directly?

struct snd_jack.registered is otherwise private to sound/core/jack.c, so
reading it from ASoC breaks encapsulation.  A few smaller issues in the
same helper and patch scope:

- The button limit 6 is hardcoded instead of sharing a constant with
  struct snd_jack.key[6].
- If snd_device_register() ever returns an error, snd_device_new() and
  detector->card are left partially initialized instead of rolled back.
- Adding the global SNDRV_DEV_JACK_DETECT device type and exported ASoC
  detector API inside a single-driver ts3a227e fix with 2014/2015 Fixes:
  tags complicates maintenance and stable backports; splitting the core
  infrastructure into its own patch would keep the driver fix self-containe=
d.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226193124.1454=
905-1-mauriziocasciano7@gmail.com?part=3D3
