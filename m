Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798150115;
	b=NTpkctslge47fvMHUx57n0Sf/owKa3ispE1OCG48M50gFyzOhuzkGnZdyHHzsk/IXTM1
	 AkHIIcZygCDCxUnueU7mMU4lv3+UZvLQws6PU5gmPnjMuC/Et1j2E9zgS0/3+eJgtplzU
	 /sgY5/wrsEdRM3JimzyIJ+QjId6hXJNYKhrBZRHRNSWd+iMkGjwEv8OdiExjzH3qnRVx8
	 h5ihyvTb9e03TL/jA77LpOgSE0gbZPJtNmE7Y7ACAL9XCGpCoZn9FBusuk3lkLsjppSZd
	 XyZR8Sid9N5ovDN/ghrUdQ3zku7iN/tmZSDPGPe0AMvjpkr/1APJsoPeKhtUTnjN3xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798150115;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZLtWTCZLdk6ZWetEgp5ji8CtfK56boRMhx1CTRiA2do=;
	b=SFXaWDBo/lV4Etwy00vdreKztHmaFPMGU+jvY1FpiMJQR6nMBHMqqU2+8vlIuDWnCbHc
	 qPYwNMMU8lHD7cPeHz3F9cuHzjER+0ix04swtCQG9lI9di0ZOFJuzfwRT9hps2MuN0nAr
	 zuMMvVbpAcfLwJAy5ILa7lMSHX0NxbqG0SNXcKLXa/2cGAiSBwDcyMvlCaKHunYqTZwKZ
	 32F/50dYUipVd3rpPnHf/EsIwLWhxrBK57m4vZW+ahVQeCqge7F/8B6gH2aqwSbzzchmg
	 4BxmlJpuj90RyUZGEhE1Hvy/J9hBA1GTW3OuuUdoT3z5a/MxTWLS/dAb2yyr+lACtgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6+2pHWy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240DB606A683;
	Thu, 24 Dec 2026 22:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6+2pHWy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DE8E1F000D9;
	Thu, 24 Dec 2026 22:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798150114;
	bh=ZLtWTCZLdk6ZWetEgp5ji8CtfK56boRMhx1CTRiA2do=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k6+2pHWy1sNC7cCiIUJ99aZllQ1sqaI92Rbb/o7IKWJSxUzUkiKo7MCWUaXg5TXsJ
	 nO3gwa108sOL3QVUj3evFP759rjaUehg2v9K7OX1Fm8ZhPH2DPQ8Mz96EmiPwnwz0k
	 7C+jtFNqSW/hxEF6dGOEZBG/tFni8N6qzb208h8W4eJdIFeVtcaaO+s8nU7yUSm9yL
	 UFA/LSgFhF3Q13GcZkj2lDG6BiFLdifykFiCSQKCblTfnaFXmt9E47C9kx89yVVXOU
	 sCLIyh7qNz4Le5H0IDyiN7b7ZzAd28fPcRd6CWyloJU904gc5Frpe+aRN8HTijPUQt
	 R2mFiZslMkKKw==
Message-ID: <sashiko-outbox-287717@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/7] ASoC: ts3a227e: Recover jack state after failed
 register reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261224213427.405117-2-mauriziocasciano7@gmail.com>
References: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
 <20261224213427.405117-2-mauriziocasciano7@gmail.com>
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
Date: Thu, 24 Dec 2026 22:08:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: ts3a227e: ts3a227e_pause() runs DAPM sync after card
  suspend
- [Low] ASoC: ts3a227e: ts3a227e_card_ready() locks private card->mutex
--

commit 3aa3329a1f0cc9e71c9614361a675feaa10b43a2
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Recover jack state after failed register reads

This commit adds mutex serialization, delayed-work recovery retries, and
ALSA device lifecycle callbacks to the ts3a227e jack detection driver so
that jack state can be recovered after I2C read failures.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index dfd16ac19469f..3dd5a274c248d 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> @@ -166,67 +187,411 @@ static void ts3a227e_jack_report(struct ts3a227e *=
ts3a227e)

[ ... ]

> +static bool ts3a227e_card_ready(struct ts3a227e *ts)
> +{
> +	struct snd_soc_card *card =3D ts->jack->card;
> +
> +	/*
> +	 * Registration runs inside card bind. Wait for its final DAPM sync.
> +	 * Disconnect can take our lock during teardown, so never block here.
> +	 */
> +	if (!ts->bound) {
> +		if (!mutex_trylock(&card->mutex))
> +			return false;
> +		mutex_unlock(&card->mutex);
> +		ts->bound =3D true;
>  	}
> +
> +	return snd_power_get_state(card->snd_card) =3D=3D SNDRV_CTL_POWER_D0;
>  }

[Severity: Low]
Should a codec driver reach directly into card->mutex like this?

card->mutex is an ASoC core-private lock managed in sound/soc/soc-card.c
with dedicated lockdep subclasses.  Probing it is only needed because
ts3a227e_bind_locked() registers a synthetic SNDRV_DEV_JACK device via
snd_device_new() whose dev_register runs under card->mutex.

Other codec jack drivers (such as rt5682) use the public
snd_soc_card_is_instantiated() helper instead.

Also, the wait_card path in ts3a227e_process_events() re-arms key_work
indefinitely every 1280 ms whenever ts3a227e_card_ready() stays false,
such as while the card remains outside SNDRV_CTL_POWER_D0.

[ ... ]

> +static int ts3a227e_pause(struct ts3a227e *ts)
> +{
> +	int ret =3D ts3a227e_stop(ts);
> =20
> -	return IRQ_HANDLED;
> +	/* suspend_pre runs after the card has already entered D3hot. */
> +	if (ts->buttons_held && ts->online && ts->jack) {
> +		ts->buttons_held =3D 0;
> +		ts3a227e_jack_report(ts);
> +	}
> +	if (ret)
> +		ts3a227e_recover(ts, ret);
> +
> +	return ret;
> +}

[Severity: Medium]
Can ts3a227e_pause() run DAPM sync against already-suspended codecs
during system suspend?

Because snd_soc_card_bind() links the sound card as a consumer of each
component, dpm_suspend() runs snd_soc_suspend() before ts3a227e_suspend().
By the time ts3a227e_suspend() calls ts3a227e_pause(), the card is in
D3hot and its components and DAPM widgets are already suspended.

If a headset button is held at suspend, ts3a227e_jack_report() calls
snd_soc_jack_report(), which runs machine jack notifiers and
snd_soc_dapm_sync() instead of only reporting the key release.

With SND_JACK_MICROPHONE still set, board notifiers such as
cht_ti_jack_event() force-enable SHDN and MICBIAS and sync DAPM, issuing
register I/O to already-suspended codecs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224213427.4051=
17-1-mauriziocasciano7@gmail.com?part=3D1
