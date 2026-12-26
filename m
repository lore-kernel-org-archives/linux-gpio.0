Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798323234;
	b=4XvHhksUeAggSfM2Sg66Gx68mkCLPlc13Yf97mu95PK8xR2QxE29nOhtu48cO3QbizOc
	 BPCmpk6utxYQXeYkYUqOn/YSmA+UOXGvrWPAr7TPcszXm125MIrNZCdx6/GFn+5f/QETA
	 OmA/zq1r0dRG2Q9eYlEUO3XiMBE5vqQYgC+yzg7MA3V+0FCmQK+QF1kPZDGtFDi+q7RDt
	 2hFb7YHiFhMANRBiMzU2q48+mO0okoBFtF2O3KLpLXfc2BFpD2Or82HS+aTLH2TaHAUDz
	 BeAQvrguyXsoQhY2TYE+08mu76m3W/wWHaBUUcQr5MQNIJK8Iiy4lhJETp86/Ey36KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323234;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nI3vSJF58OamZ8QZDBqaH917Th/R4tVowdKLDD7IHdw=;
	b=wH/TQ6VXoKaPzOlk1N/ohTXJn3A/EeKlpgubB/+HFxLdQrZMabzaOB9lkB4NC/CBZBag
	 Lm3Hgco5tNW+roQn7Ob+YgGRkj4etrMoagr4NT+k5YsnRtx9S5mKA9dUm8l0Dm6n4d5lX
	 KvHwU1b1pJG/JNICIj22wJ1UggFN5J7WTjKmfykaCGCC0HOBE+MgZojqdbCGj8mKu0hTH
	 wb75kZHCCh+jH/nbhvs31+39ST/f3GOz//SWUNQXKjxYmvqr8DJLai+Uut62QL2Yt7K1a
	 qk28Q2CF9rPmyqJm5Zq10/YUWmC+WDIZ/VcOnHZmC2gM+BPaFlYIrU8YfkZ+dqONapA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0xMHZhQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A38606A31A;
	Sat, 26 Dec 2026 22:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0xMHZhQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38BD71F000D9;
	Sat, 26 Dec 2026 22:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798323234;
	bh=nI3vSJF58OamZ8QZDBqaH917Th/R4tVowdKLDD7IHdw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I0xMHZhQC6W/PCkzO6lk+Gbqtt7xykbp21C5Fnhe6O1vFkBVwH4cuMh16U0uMOLdg
	 74FVXJGjybYhZUunlleG+YCKz4r1A1wcIfPLv6vPs9LVKNw+ojsnZ7ov4rHMuub5ZJ
	 jE2wmJI3oLHzYY1337K8vlVIgmtHMXaFHxIjLl//VogKN+/mvvBoXvgsiR1favNvim
	 SxaOSwgpjh8mN8bhWoBOGRkd5TbsPdMplhvPgLq0dG3e4j0ps8WWMg4OxefK1/52ZN
	 Xrhw7AVOHKbHqbLiOyVzfqjOdaCYFhtEfNYVPvdDFXQfAxKJIpFJ/u4eRvOUuTE7bM
	 DoKQbgGeLT7wA==
Message-ID: <sashiko-outbox-289275@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 03/12] ASoC: jack: Track detector lifetime across
 bind and resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226215405.1641970-4-mauriziocasciano7@gmail.com>
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
 <20261226215405.1641970-4-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 22:13:52 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: jack: SNDRV_DEV_BUILD detectors skip disconnect on
  failed card bind
- [Medium] ASoC: jack: snd_soc_jack_add_detector() queues work before
  setting keys
- [Medium] ASoC: jack: unlocked card->devices access on late detector
  add and remove
--

commit a426cd18db1bc1d5e88c5ab9157b8d99dd47695f
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: jack: Track detector lifetime across bind and resume

This commit introduces snd_soc_jack_detector registration and removal
helpers backed by a new SNDRV_DEV_JACK_DETECT ALSA device type.  It
schedules detector ready callbacks asynchronously after card bind and
resume to D0, and disconnects detectors before jacks on teardown.

> diff --git a/sound/soc/soc-jack.c b/sound/soc/soc-jack.c
> index 78910c6343009..b0db695dd2e7e 100644
> --- a/sound/soc/soc-jack.c
> +++ b/sound/soc/soc-jack.c

[ ... ]

> @@ -16,6 +17,130 @@

[ ... ]

> +static int detector_free(struct snd_device *dev)
> +{
> +	struct snd_soc_jack_detector *detector =3D dev->device_data;
> +
> +	/* A failed late add never transferred ownership to the card. */
> +	if (!detector->card)
> +		return 0;
> +
> +	/* Registration may have failed before disconnect was possible. */
> +	detector->card =3D NULL;
> +	return dev->state =3D=3D SNDRV_DEV_BUILD ? detector->stop(detector) : 0;
> +}

[Severity: Medium]
Can an SNDRV_DEV_BUILD detector end up stopping after jack disconnect and
card teardown when snd_soc_card_bind() fails?

Because SNDRV_DEV_JACK_DETECT sorts after SNDRV_DEV_JACK, a failure before
detector_register() runs (for example, partway through
snd_device_register_all() after an earlier jack registered) leaves the
detector in SNDRV_DEV_BUILD.

When snd_soc_card_cleanup_resources() calls snd_card_disconnect_sync(),
__snd_device_disconnect() only disconnects SNDRV_DEV_REGISTERED devices.
Already-registered jacks disconnect and DAPM shutdown, link exit, and
component removal all run before detector_free() calls detector->stop().

If a detector's stop callback touches jack, DAPM, link, or card resources,
that delayed teardown can trigger a use-after-free.

[ ... ]

> +	if (!detector->card) {
> +		ret =3D snd_device_new(card, SNDRV_DEV_JACK_DETECT, detector, &detecto=
r_ops);
> +		if (ret)
> +			return ret;
> +		detector->card =3D jack->card;
> +		INIT_WORK(&detector->work, detector_work);
> +		if (card->registered) {
> +			ret =3D snd_device_register(card, detector);
> +			if (ret) {
> +				/* Do not call stop under the caller's detector lock. */
> +				detector->card =3D NULL;
> +				snd_device_free(card, detector);
> +				return ret;
> +			}
> +		}
> +	}
> +
> +	/* A late attachment must keep the registered input capabilities. */
> +	if (jack->jack && !snd_jack_is_registered(jack->jack))
> +		for (i =3D 0; i < count; i++)
> +			snd_jack_set_key(jack->jack, SND_JACK_BTN_0 >> i, keys[i]);
> +	return 0;
> +}

[Severity: Medium]
Does snd_device_register() race with the snd_jack_set_key() loop below it?

When a new detector attaches to an already-bound card with an unregistered
jack->jack, detector_register() queues detector->work before the button
keys are populated:

CPU0                              kworker
snd_soc_jack_add_detector()
  snd_device_register()
    detector_register()
      queue_work(..., &work)
                                  detector_work()
                                    detector->ready()
  snd_jack_set_key()                  snd_soc_jack_report_if_active()
    jack->type |=3D type                  snd_jack_report()
                                          reads jack->type, jack->key[i]
                                            <-- data race
    jack->key[key] =3D keytype

Because snd_jack_set_key() updates jack->type before jack->key[key]
without locking, the concurrent report can drop button events or report
KEY_RESERVED (0).  Populating the key map before snd_device_register()
would let queue_work() publish the completed keys before ready() runs.

[ ... ]

> +void snd_soc_jack_remove_detector(struct snd_soc_jack_detector *detector)
> +{
> +	if (detector->card)
> +		snd_device_free(detector->card->snd_card, detector);
> +}

[Severity: Medium]
What serializes card->devices and card->registered on the post-bind add
and remove paths?

ALSA's card->devices list has no internal locking, and once card->registered
is true, ASoC has already released its private client_mutex.  Concurrent
late snd_soc_jack_add_detector() or remove calls can corrupt card->devices
or trigger a use-after-free in look_for_dev().

A late add can also race with card teardown because snd_card_disconnect()
clears card->registered only after snd_device_disconnect_all() finishes:

CPU0                              CPU1
snd_soc_card_unbind()             snd_soc_jack_add_detector()
  snd_card_disconnect()             snd_device_new()
    snd_device_disconnect_all()     if (card->registered)
    ...                               snd_device_register()
    card->registered =3D false            <-- registered after disconnect

Separately, snd_soc_jack_remove_detector() checks and dereferences
detector->card without locking or READ_ONCE(), so a concurrent
detector_free() or card teardown clearing detector->card or card->snd_card
can cause a NULL pointer dereference or use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226215405.1641=
970-1-mauriziocasciano7@gmail.com?part=3D3
