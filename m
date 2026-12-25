Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234979;
	b=tt2YuG9iTVUulgw8qIGpFzV+DnlXfXdhqMmkKuJf6ptH/9mtajdBox6wwDu1kREOQV7D
	 obCsZpMeY/nKN5l0DaNs2i05NDDGWsDQovIkoiGIHXmIO27cQt5Mu+WAwxJgd0LiTMBan
	 RCY1n8e38/aBIbpAQPGI614CzmqtmhodoCUJ+WYM7QA2T9zJRoQuKwk9oqQGyTZ5PRwd7
	 CebLo2ZDHz8WCZSmCBKFuhVVLGo710ZzMcZcFpKdxlBiaR/l6TkYuYurn++oYdCFDol6v
	 tszxgUTXSsci+U9w4G+djWrKKAM6pjr6zF91GmzDtkfOQk0Dec0exMRrXjliT/4piWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234979;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/UX5d4YkMbhfTgSkqmewnVQl7w3izmfLYGyvMphqnmU=;
	b=i6Xg1HCcta0L0xcHgYeJe9yIYBcOReuJxWcDDsrIOIZMYjNu6p2T8pPM31bFz8UVwDGR
	 GPELaT0b3jBpuio/mzBXUkHzf0mqBg9ayJO51vb8NHFcWKfiJT9SV9qbKqdhz98LtiRAo
	 mUY0Izn4utnMuvZWLE43VTyUpjq7TldqRYQkxYe/TXRt3ObcGprpXuz3SGj8/MjvogJOH
	 Xc/nOQlMUHHGeLI4UvUGM+toAQwU0Pxrdit5rhpRbN7QvirC+zs5MYG7Q6T/lCOSCoHu/
	 RsniJRUoDB1Ogcjs+fo2erfJfU9eakTu/Pkvp3jDNbNaHAaFuA89/fBqAbk6oyd+XIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c+ofV/Sl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210FE606A31A;
	Fri, 25 Dec 2026 21:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+ofV/Sl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C78E51F000DA;
	Fri, 25 Dec 2026 21:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798234978;
	bh=/UX5d4YkMbhfTgSkqmewnVQl7w3izmfLYGyvMphqnmU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c+ofV/SlMIwQ+AdNVAIiyxDUC8jK6/xA2uZIKa0t87SHkQrWC8978AfCbBNoykGiM
	 Rd1uIc0tXnIG4MTS8LKzwubyFeALjk7LtHVD9XZUrno4MlM2bSLIYStZuPuoR5Dvvh
	 QzFua4dO/N3GpMDhw+KChsasKS72x5p+Hm39+1pJiIBdav1C4t+DsqhNwCyXZIPgDd
	 Tj/oeWenasguamLtFTUqYCUe4xFOIZN+7xnQDMLsuyVTL45+oafSM7DkgHI5AeC67q
	 ujPlBzf9YVqDUyf1ctsqDnH3cwa/+EN8lBW2gMbd5dlDj3xzgoT06GMrGYRPELDTvA
	 vIKGoZcz5hxPQ==
Message-ID: <sashiko-outbox-288465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 03/10] ASoC: ts3a227e: Recover jack state after
 failed register reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225212705.67862-4-mauriziocasciano7@gmail.com>
References: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
 <20261225212705.67862-4-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 21:42:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: ts3a227e: direct access to internal ALSA registered fields
  and devices
- [Low] ASoC: ts3a227e: overly complex polling state machine in
  ts3a227e_wait_card()
--

commit 3a322a820123a95be27afcd030316b839cec7b22
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Recover jack state after failed register reads

This commit adds serialized I2C error recovery, delayed retries, and ALSA
device lifecycle hooks to the ts3a227e jack detection driver so jack and
button state can be resampled after transient register read failures.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index dfd16ac19469f..e54320cc4cca5 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> @@ -24,6 +28,24 @@ struct ts3a227e {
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
> +	struct snd_card *card;
> +	unsigned int wait_shift;
> +	bool retry_queued;
> +	bool pending_report;
> +	bool resampled;
> +	bool bound;
> +	int reported;
> +	bool online;
> +	struct delayed_work key_work;
>  	unsigned int buttons_held;
>  	int irq;
>  };

[ ... ]

> +static void ts3a227e_wait_card(struct ts3a227e *ts)
> +{
> +	ts3a227e_release_buttons(ts);
> +	ts->pending_report =3D false;
> +	ts->phase =3D TS3A227E_WAIT_CARD;
> +	if (delayed_work_pending(&ts->key_work))
> +		return;
> +
> +	ts3a227e_queue(ts, 20 << ts->wait_shift);
> +	if (ts->wait_shift < 6)
> +		ts->wait_shift++;
> +}

[Severity: Low]
Does this driver need a multi-phase polling state machine with exponential
backoff up to 1280 ms to wait for card bind and D0 resume?

This change adds over 500 lines and more than ten coupled state fields in
struct ts3a227e for a 16-register I2C switch, even though the series already
adds ASoC core helpers and struct snd_soc_card fields used only here.

Notifying jack or aux components directly from ASoC core at card bind,
resume, and disconnect boundaries would remove the polling latency and drop
the TS3A227E_WAIT_CARD, bound, and wait_shift machinery.

[ ... ]

> +static void ts3a227e_map_keys(struct snd_soc_jack *jack)
> +{
> +	/* A late attachment must keep the registered input capabilities. */
> +	if (!jack->jack || jack->jack->registered)
> +		return;

[ ... ]

> +static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack=
 *jack)
> +{
> +	int ret;
> +
> +	lockdep_assert_held(&ts->lock);
> +
> +	if (jack && ts->card && ts->card !=3D jack->card->snd_card)
> +		return -EINVAL;
> +	if (jack && !ts->card) {
> +		ret =3D snd_device_new(jack->card->snd_card, SNDRV_DEV_JACK, ts,
> +				     &ts3a227e_jack_ops);
> +		if (ret)
> +			return ret;
> +		ts->card =3D jack->card->snd_card;
>  	}

[ ... ]

> +static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
> +{
> +	int ret;
> +
> +	scoped_guard(mutex, &ts->lock) {
> +		ret =3D ts3a227e_bind_locked(ts, jack);
> +		if (ret || !jack || ts->online || !ts->card->registered)
> +			return ret;
> +	}
> =20
> -	return IRQ_HANDLED;
> +	/* Late attachment. The registration callback takes ts->lock. */
> +	return snd_device_register(jack->card->snd_card, ts);
>  }

[Severity: Low]
Should this codec driver reach into internal ALSA core fields and manage a
synthetic SNDRV_DEV_JACK device directly?

ts3a227e_map_keys() reads jack->jack->registered (otherwise private to
sound/core/jack.c), while ts3a227e_bind() checks ts->card->registered and
manages its own SNDRV_DEV_JACK entry via snd_device_new(),
snd_device_register(), and snd_device_free() in ts3a227e_component_remove().

Registering a synthetic SNDRV_DEV_JACK entry also couples teardown to
card->devices insertion order: if an online jack is replaced with a newly
created snd_soc_jack on the same card, the new jack is disconnected before
ts3a227e_disconnect() during reverse iteration in snd_device_disconnect_all=
().

Late-attach key mapping safety and card/jack lifecycle hooks would be better
provided by ASoC/ALSA jack core APIs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225212705.6786=
2-1-mauriziocasciano7@gmail.com?part=3D3
