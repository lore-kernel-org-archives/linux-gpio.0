Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229170;
	b=XDFaoE8kk9n9nyJRmLpSpuKSBico9tDxEB6MvBdbGWX3Idhj6bGC+N8mrMxF9pd6cpDc
	 DnFSqv+h+PHfu/v1R1650cSx0GwHoLUdfGkTBagFfB+fA+j5OWxpM1KUI/XY9tc0A8JrS
	 6oIxvE5lLMBbT7QMf9PFoqaSefJ6uaaQCzWyBCW5EM/MbWxyjch7gZ8rjjby4R/H4QGUI
	 JL9UkMk/cnwC/YmBiUobyVlufzLhka8QjZ4xgbOoPTVVRMTf1jBvnaRxeT6rKuNOMuonT
	 2Z6Gjo1Z+s+u2GWPbMjdHbejMdyvA90qktvERf5uceytwMm6qya82qoTKjoLrmvCKqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229170;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Me5R37N62sUf+a38d8VwdmQsNbqAC1OT54CkgQjnAsc=;
	b=WGdAaq66iOT636SoXknKvm4fXAG6qpmguNSPXAOxahsGDVwWqGYlo4Gx3wfysNr2y/sw
	 9PLphpYAIWu65uxjRZkY8/eT0FIOcFaqs5brTet79TrBbJNw5T7BppPEiaNQxszlRHm11
	 uzHVUo0O3arTUxu8jf/SGP7VyTt7lPbzqoo2fcVuokM123u7wzGvntNwwrntB0hixe+2r
	 jijgkVQwUZ98bAzl2NeG0Q1Auox+Ht/Dzc9kFud7lVSnK3+PXR+vTUMhtzPzPXba8MH04
	 P/WbPL/e2YEFnSO9S4letIEPEeTfjsQEomT6xifYqR/JatDPj9i+PRMWuGW4c6yLBqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ff6CTps3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 224A3606A31A;
	Fri, 25 Dec 2026 20:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ff6CTps3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8917E1F000D9;
	Fri, 25 Dec 2026 20:06:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798229169;
	bh=Me5R37N62sUf+a38d8VwdmQsNbqAC1OT54CkgQjnAsc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ff6CTps3tP+JYDNBEblcjtEZhqFcqJhTP4KLW56QfCVyTx1PGGu7cTT/uOgoBmr1J
	 w+niwaBioch/cQE2Lp9Qs7Ip6KGzUmDN33Bp9hRsHsw6jYY5vW/NSN1WyLmIxP/ucJ
	 4V9WWPlFze0kn+MQDjw/YpawO9BfpwzRtNJA0PhK272VhXkowRqGi2hF220LaMu+kG
	 Ur+GlbmOHowhm0/Y/dnbT3jbhVxUCYwhnODmRPQHhXSmDPJBB0q7BhlcJI0pbFdxlE
	 ijYBQ5FBQDTnzWwtAXNpASTk+grd2dTUq2wTCmNSQNa24YJUE1Mm0RpoP2vZqFbUHn
	 6GjnvZsExzaxw==
Message-ID: <sashiko-outbox-288425@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 03/10] ASoC: ts3a227e: Recover jack state after
 failed register reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225183728.805928-4-mauriziocasciano7@gmail.com>
References: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
 <20261225183728.805928-4-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 20:06:09 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: ts3a227e: stale pending_report published by
  ts3a227e_recover()
- [Low] ASoC: ts3a227e: overly complex polling state machine in
  ts3a227e_wait_card()
- [Low] ASoC: ts3a227e: direct access to internal ALSA registered fields
--

commit b3ef8aaf09394066aeac27bbb98502c00743e174
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Recover jack state after failed register reads

This patch adds mutex serialization, delayed-work retry and card-readiness
polling, ALSA device lifecycle callbacks, and error recovery for failed
I2C register accesses in the ts3a227e jack driver.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index dfd16ac19469f..8e56a75842551 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> +static void ts3a227e_wait_card(struct ts3a227e *ts)
> +{
> +	ts3a227e_release_buttons(ts);
> +	ts->phase =3D TS3A227E_WAIT_CARD;
> +	if (delayed_work_pending(&ts->key_work))
> +		return;
> +
> +	ts3a227e_queue(ts, 20 << ts->wait_shift);
> +	if (ts->wait_shift < 6)
> +		ts->wait_shift++;
> +}

[Severity: Low]
Can this polling state machine be avoided by notifying jack components
directly from ASoC core at card bind, resume, and disconnect?

Even with the newly exported ASoC helpers (snd_soc_card_is_bound(),
snd_soc_jack_report_if_active(), and snd_soc_jack_release_buttons()), this
driver adds a multi-phase state machine across more than ten state fields
in struct ts3a227e and polls for bind completion and D0 resume with
exponential backoff up to 1280 ms.  Handling those lifecycle transitions
directly in ASoC core would avoid the polling delay and keep the
WAIT_CARD/bound/wait_shift machinery out of an individual codec driver.

[ ... ]

> +/* No subsequent interrupt is guaranteed after a read-to-clear access. */
> +static void ts3a227e_recover(struct ts3a227e *ts, int err)
> +{
> +	dev_err_ratelimited(ts->dev, "jack I/O failed: %d\n", err);
> +	if (!ts->jack || !ts->online || ts->suspended)
> +		return;
> +
> +	ts3a227e_release_buttons(ts);
> +	ts->phase =3D TS3A227E_RETRY;
> +	if (!ts->retry_queued && ts->retries < 3)
> +		ts3a227e_queue(ts, 20 << ts->retries);
> +
> +	/* Preserve bias while retrying, even on the first sample after wake. */
> +	if (ts->retries =3D=3D 3 && ts->pending_report) {
> +		ts->pending_report =3D false;
> +		ts3a227e_jack_report(ts);
> +	}
>  }

[Severity: Medium]
Can ts3a227e_recover() publish a stale pre-suspend jack state because
ts->pending_report is never cleared on suspend, resume, or new accessory
events?

When ts3a227e_disable_keys() fails in ts3a227e_update_state(), the driver
caches ts->plugged and ts->mic_present and sets ts->pending_report =3D true.
Neither ts3a227e_stop() nor ts3a227e_restart() clears ts->pending_report.

If the headset is unplugged during suspend, ts3a227e_restart() resets
ts->reported =3D -1 and ts->retries =3D 0 with ts->pending_report still set.
If post-resume I2C reads then fail through all three retries before
ts3a227e_update_state() runs, ts3a227e_recover() reports the stale state.

That leaves userspace jack state wrong and can enable micbias for an
unplugged headset.  Clearing ts->pending_report in ts3a227e_stop(),
ts3a227e_restart(), and when a new accessory-change event is acknowledged
would avoid publishing an obsolete sample.

[ ... ]

> +static void ts3a227e_map_keys(struct snd_soc_jack *jack)
> +{
> +	/* A late attachment must keep the registered input capabilities. */
> +	if (!jack->jack || jack->jack->registered)
> +		return;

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
Should an ASoC codec driver reach directly into ALSA core's internal
jack->jack->registered and card->registered fields or manage its own
SNDRV_DEV_JACK snd_device?

Nothing else outside sound/core/jack.c reads struct snd_jack::registered,
and nothing else in sound/soc/ reads struct snd_card::registered or calls
snd_device_new()/snd_device_register()/snd_device_free().  Relying on
private ALSA state breaks layering and makes late attachment fragile.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225183728.8059=
28-1-mauriziocasciano7@gmail.com?part=3D3
