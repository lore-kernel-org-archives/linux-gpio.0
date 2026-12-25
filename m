Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798239204;
	b=EEa791YUHVdIFOSLYv54/wacVsoIgPm5BmhJck9hFfWTR55RL38YDVgsioCIAvLGEW+i
	 +s1rSMUNkOwWSLb+YQ8Lity5Vd9OVUgUN4qWEmIK6Pon8HfvKJ1HF/igqUfwfzHF8POur
	 YKFNs46yHuerFCpjVqJ/4ethuBNtGhXgPpzxYhDdTv427sUD8E/RjFNdSI9A6Mmm7+ALd
	 UZ2K2X7Cecq/WqY1TbYU3XJ5XL7X1Y8z0fGTjpoljGv5Yxh0Qp9a9qn31NfJ4NUhQ7SL5
	 RWej42jFJ+z2QNnL4TDUNZEd0Z8D4cuyRZgJa37ilcA4QqMlEyk8dt/RvQbz+OIQcFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798239204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rwaqlP9vCM99I1kDV+IJJxc1889/jdQQ+Xf02vqaHhc=;
	b=cVqEbTdXK3keoCpuSMlYzbZO2TeFWCizUtgMCa3r2Uv63fP5eToeWezegF4QRACl/o+9
	 gBrDJnGc3Axmji8jEaEUZgWB4I6N8dgwSKzWgt6T2f5bUKtNQbxAmMALRm4viIMacEnD3
	 vjBgr6ByDAZ8Pe8MqPl6c3Ku7enPUwvu+Y0jOB9AXExnu16ya/Miws3iJSUPQN+Empbo0
	 3E7d/chCa4NdrBr+7TsKMZbUExRE4uRnP9rDxCEjoICuMAhFCCQLsj89kINWEARzRD65U
	 nHx9xygLzdi3jjgZM9hKxwADuzR2D2rJEbw2F3RwZ7Dwv4Kb07zZvrpYeqSBRkcVNgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1wHL05J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C417D606A31A;
	Fri, 25 Dec 2026 22:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1wHL05J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66F6A1F000DA;
	Fri, 25 Dec 2026 22:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798239204;
	bh=rwaqlP9vCM99I1kDV+IJJxc1889/jdQQ+Xf02vqaHhc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n1wHL05JlZX7yqc4IwHcUi40YBXqsU2ZbjRp8deyWE/Ym2L38MC1foGIHRwiD+Gqk
	 zEwaQq15WLollokZhZ3c1hu6DGPxXvgOJYaTZgz7CJa/Xl8AjU+bHgjFdWZX0wQUcs
	 UM3pO5FHerRoL0/LiVvlkv84XbwoQTcckoTjE+mzju0aBSeHy1YZlwF/nXxhrMbjOT
	 YkTlledSzZKhRI0UuHmrq2hCEZeIQ6rGtPqRfdi4GcN6ShfAIWuHGQ3v9rE2REWYVt
	 wl/phWGH2N6+dUoej/axZobrm5Weqo0DcMxZkBsON0PWZ4SANl0N7ak9IcHPjOPUPn
	 GE9FnwSJenIcQ==
Message-ID: <sashiko-outbox-288505@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 03/10] ASoC: ts3a227e: Recover jack state after
 failed register reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225223707.128843-4-mauriziocasciano7@gmail.com>
References: <20261225223707.128843-1-mauriziocasciano7@gmail.com>
 <20261225223707.128843-4-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 22:53:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: ts3a227e: direct access to internal ALSA registered fields
  and devices
- [Low] ASoC: ts3a227e: complex backoff polling state machine in
  ts3a227e_wait_card()
--

commit b1a165a35767e605c8253e8a1a7a837ea7d28964
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Recover jack state after failed register reads

This commit checks accessory status before publishing the component and
adds serialized delayed-work recovery, button release handling, and ALSA
device lifecycle callbacks to recover jack state after failed register
reads or card power transitions.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index dfd16ac19469f..e54320cc4cca5 100644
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
> +	ts3a227e_queue(ts, 20 << ts->wait_shift);
> +	if (ts->wait_shift < 6)
> +		ts->wait_shift++;
> +}

[Severity: Low]
Can this polling loop and its state machine be replaced with direct
lifecycle notifications from ASoC core?

This patch adds a four-phase state machine across more than ten new fields
in struct ts3a227e, and ts3a227e_wait_card() polls card bind and D0 resume
readiness with exponential backoff up to 1280 ms.

Earlier patches in this series already add snd_soc_card_is_bound(),
snd_soc_jack_report_if_active(), and snd_soc_jack_release_buttons() in ASoC
core solely for this driver.  Notifying jack or aux components directly at
card bind, resume, and disconnect would drop the polling latency and remove
the TS3A227E_WAIT_CARD, bound, and wait_shift state machinery.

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
> +	}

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
> +
> +	/* Late attachment. The registration callback takes ts->lock. */
> +	return snd_device_register(jack->card->snd_card, ts);
> +}

[Severity: Low]
Should this codec driver inspect internal ALSA core fields or register its
own SNDRV_DEV_JACK device on card->snd_card?

ts3a227e_bind() reads ts->card->registered outside ALSA core locking, and
ts3a227e_map_keys() reads jack->jack->registered.  Along with
snd_device_new(), snd_device_register(), and snd_device_free() in
ts3a227e_component_remove(), no other sound/soc/ driver uses these.

Because snd_device_new() appends equal-type SNDRV_DEV_JACK entries in
order and snd_device_disconnect_all() walks card->devices in reverse,
replacing an online jack with a newly created snd_soc_jack on the same
card would disconnect the new jack before ts3a227e_disconnect() runs.

Late-attach key mapping safety and card or jack lifecycle hooks would be
better handled in ASoC or ALSA jack core APIs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225223707.1288=
43-1-mauriziocasciano7@gmail.com?part=3D3
