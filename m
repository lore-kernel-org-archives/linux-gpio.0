Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162566;
	b=mEUKTtjv3aB+uXkzJl/z2ZrH1B5aTInnnTulMDxn6YseZHc1cL4UO+dZoKgnL3sfOGbd
	 SAvaQ8LfVa/BniPupdD6Fy8CUfg9V74NRB+fcfJ1NVvLQ60GKrpMcpu8i6fCGtc8qTd8u
	 Y5udPoHVdlECGJTQNgDIHCwEf6Z0OsWPQuBG7ngFWldCZQY8SR3UB13dXwvfiPUSO8Gwb
	 h2Qrh3fd1WpnisYXHdR1OS/E1/ZqR98UDGX5/U3SDo4VGQx4xG9YL8io4lOypS0TdlwAQ
	 0XsC/FppfzBT4EyE0dvRcJhq1VTRu4u1dYl4vjIos0KALwiiq9OMFztUv7VvGWlHidg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162566;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lW9QR+uXEwT8qPu13uSKVV/zfyU72aKlmz5P4UVw3u4=;
	b=aRP35itxdZuMEBActYsWbM8oFmqBI4jLDy0BO/YI3fo6iPuezObvshhCE/8rZ47x0ReK
	 IEIVr6s5oeNiluRMGIXmXrMBg7Ai6bEYyQZm1m3F53FYXSy3Gv6USL/EDkZpCUx2kLMNq
	 XnlUJekiNcs7vu2e1jd2ajEtpVmYwtdxcqaygpIMwnhjGFHj9m2GoG/sFIVF92cPfGq32
	 DtuRrTS6aQ7fTGQSanbUvqqSXFekIt0QE1BgPUmA3/x28DoD76nJOr85k04Gd8DTCVoZG
	 6xNSiPwh248eSPYB6daIYHEBU7iREXMzhOHZt01xtyovtu02xs02jz1bMhuDsku1BLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJVEhfOF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 779C3606A31A;
	Fri, 25 Dec 2026 01:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJVEhfOF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2EA81F000D9;
	Fri, 25 Dec 2026 01:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798162566;
	bh=lW9QR+uXEwT8qPu13uSKVV/zfyU72aKlmz5P4UVw3u4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZJVEhfOFJ4ZC7TLuqQgBBiXmX8dMzugtAzbwNv94llPfUUXdLflicu1a4VjBdcwhs
	 D7zTeI51zh103ryTZmatXKF9Gdj4MJvN4RKjpEsgh2kZD0pMl3MTKwdJ/ouVWMtOkq
	 30UEbGX9hif1laUHIm83Cm8a2SGWmZj8SGEkYoiTgRsgs26V82sFKwLSCYVLp96F/W
	 xytm/p27esNePy84und1NNWEANijMhTVVjaqk38in6Xd/sMb/rLq7TNPRK8N7nYGf8
	 DPiduRqtT69j23fItokyVzJAtF7WiDcXMyLgWKInkbmbVup3pGHhqOgRZImuPEANHe
	 4jUbEPUAwKVhQ==
Message-ID: <sashiko-outbox-287819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 03/10] ASoC: ts3a227e: Recover jack state after
 failed register reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225011659.702203-4-mauriziocasciano7@gmail.com>
References: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
 <20261225011659.702203-4-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 01:36:05 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: ts3a227e: ts3a227e_recover() treats -EAGAIN as bounded
  I/O retry
- [Low] ASoC: ts3a227e: ts3a227e_bind_locked() skips button release on
  detach
- [Low] ASoC: ts3a227e: missing retry reset on KP_INTERRUPT error after
  exhaustion
- [Low] ASoC: ts3a227e: ts3a227e_bind_locked() calls snd_jack_set_key()
  if registered
--

commit 87f8bd11645aef39128f19172e9d763b6d7dfcb9
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Recover jack state after failed register reads

This commit adds mutex-serialized jack event handling, delayed I/O error
recovery, and ALSA device lifecycle callbacks to the ts3a227e driver.  It
also checks initial accessory status before registering the component and
defers jack reports until the sound card is bound and in D0.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index dfd16ac19469f..c8966b523c195 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> @@ -166,67 +181,416 @@ static void ts3a227e_jack_report(struct ts3a227e *=
ts3a227e)
>  		if (ts3a227e->buttons_held & (1 << i))
>  			report |=3D ts3a227e_buttons[i];
>  	}
> -	snd_soc_jack_report(ts3a227e->jack, report, TS3A227E_JACK_MASK);
> +	if (report =3D=3D ts3a227e->reported)
> +		return 0;
> +
> +	if (!snd_soc_jack_report_if_active(ts3a227e->jack, report, TS3A227E_JAC=
K_MASK))
> +		return -EAGAIN;

[ ... ]

> +/* No subsequent interrupt is guaranteed after a read-to-clear access. */
> +static void ts3a227e_recover(struct ts3a227e *ts, int err)
>  {
> -	struct ts3a227e *ts3a227e =3D (struct ts3a227e *)data;
> -	struct regmap *regmap =3D ts3a227e->regmap;
> -	unsigned int int_reg, kp_int_reg, acc_reg, i;
> -	struct device *dev =3D ts3a227e->dev;
> +	if (err !=3D -EAGAIN)
> +		dev_err_ratelimited(ts->dev, "jack I/O failed: %d\n", err);
> +	if (!ts->jack || !ts->online || ts->suspended)
> +		return;
> +
> +	ts3a227e_release_buttons(ts);
> +	ts->phase =3D TS3A227E_RETRY;
> +	if (!ts->retry_queued && ts->retries < 3)
> +		ts3a227e_queue(ts, 20 << ts->retries);
> +}

[Severity: Medium]
Can routing -EAGAIN from ts3a227e_jack_report() through ts3a227e_recover()
drop recovery or consume an I/O retry slot?

On the third retry, ts3a227e_process_events() increments ts->retries to 3
before calling ts3a227e_jack_report().  If the card leaves D0 right before
snd_soc_jack_report_if_active(), ts3a227e_recover() schedules no work, so an
aborted suspend leaves KP_ENABLE disabled and the jack state unreported.

When ts->retries < 3, entering TS3A227E_RETRY also charges an I/O retry on
the next worker run if the card returns to D0 first.  Overloading -EAGAIN
further suppresses dev_err_ratelimited() for genuine I2C -EAGAIN errors.
Handling inactive-card reports via TS3A227E_WAIT_CARD would avoid both.

[ ... ]

> +	ret =3D regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
>  	if (ret) {
> -		dev_err(dev, "failed to clear key interrupt ret=3D%d\n", ret);
> -		return IRQ_NONE;
> +		/*
> +		 * A failed read can clear a new interrupt even after all
> +		 * retries for the previous one failed. Allow one more
> +		 * resample at maximum backoff. Repeated level interrupts
> +		 * share that timer and cannot postpone it.
> +		 */
> +		if (!work && ts->retries =3D=3D 3)
> +			ts->retries =3D 2;
> +		return ret;
> +	}
> +
> +	changed =3D events & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT);
> +	*handled =3D changed;
> +	if (changed)
> +		ts->retries =3D 0;
> +
> +	ret =3D regmap_read(ts->regmap, TS3A227E_REG_KP_INTERRUPT, &keys);
> +	if (ret)
> +		return ret;

[Severity: Low]
Should the post-exhaustion retry reset also apply when
TS3A227E_REG_KP_INTERRUPT or a later register access fails?

If retries are exhausted and a new IRQ sees changed =3D=3D false, a failure=
 on
the read-to-clear TS3A227E_REG_KP_INTERRUPT read (or in ts3a227e_read_state=
()
or ts3a227e_update_state()) leaves ts->retries at 3.  ts3a227e_recover() th=
en
schedules no resample even though the latch may have been cleared.

[ ... ]

> +	ts->jack =3D jack;
> +	ts->buttons_held =3D 0;
> +	ts->reported =3D -1;
> +	ts->wait_shift =3D 0;
> +	ts->retries =3D 0;
> +	ret =3D ts3a227e_stop(ts);
> +	if (!jack)
> +		return ret;

[Severity: Low]
Will detaching or replacing a jack here leave held buttons stuck pressed?

With ts3a227e_set_jack() now accepting jack =3D=3D NULL, detaching or rebin=
ding
while ts->online is true clears ts->jack, ts->buttons_held, and ts->reported
and disables KP_ENABLE without calling ts3a227e_release_buttons() on the
previous jack.  Any held button stays pressed in ALSA and the input layer.

> +
> +	ts3a227e_map_keys(jack);

[Severity: Low]
Could ts3a227e_map_keys() run on an already-registered jack here?

On late attachment (ts->card->registered) or re-attachment after detaching,
jack->jack->registered is already true.  Each of the four snd_jack_set_key()
calls then hits WARN_ON(jack->registered) and mutates jack->type and
jack->key[] without updating input_dev keybit capabilities.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225011659.7022=
03-1-mauriziocasciano7@gmail.com?part=3D3
