Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158166;
	b=o7y+E1ECUgKLrE+oEghlqft+0wfYxTy1q+IoFy+VV0nK0qNaujJUQgVvzhj9c2SyqFwn
	 KT/C4/ulPau9G+psMpGu1F8bvadmzY3WtIykOGMGNPi1xGYX92H0lk9CKGs9b8/0+EOOT
	 9Ie/23Dbad5xgOlFPPegU8yLX1jGyu8LBiG7/m3F9FGPA29/0LznhSxufxMxpDaUuBYNs
	 ZR8NLdtmBjrR9RjRnmlVDeTY0K8RpQvjfM79g+NkHzCCMYDL/Iv1sq0cKY1PiFQYM4dGE
	 f1E0kcr9Fo3Fhq09jZ948JX6wtM493x96FItkXDL/QoDGKafOmrGEGHLFcUee0bAtFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hMaUdlyKtP381a76oADxqIwqfxPjrJAbNx2ceb5pzcg=;
	b=L5i+FykOSSpdISz6zFruplX8IDzIJ+LaRaN7tsVL2Fbx9HyC5KeJYVOh3uccywmCgSzG
	 PiKQPDxj9eAXB7h5WqYqiWeyDVKf6e7oYxIq6OJq2h66XAwFuQkqyX4Dkbf4raKyS9Cao
	 BtriLxDVH5sCGLOTUrDk3YlfORs8zl41RtD0MiJOGZ6YU0ONZ3p4VV7sxWTZbo5N0btaW
	 x7WRS8Nvjg8jzlz0163nV8qB4ImMMW+7HQ1rrv5fUaZcNVpvxtn5Qpsdhesz2zt4NL4Os
	 aXYRQyfdHafjzqDjJADcgudix59GshbRyhK5x7o2F+qIDDtdHqvpDiRVKI0XSjnp0LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsIS6u2v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04BEF606A31A;
	Fri, 25 Dec 2026 00:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsIS6u2v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B52D51F000D9;
	Fri, 25 Dec 2026 00:22:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798158165;
	bh=hMaUdlyKtP381a76oADxqIwqfxPjrJAbNx2ceb5pzcg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HsIS6u2vYqemrBkf4MMwbZUt65+vud8PXjj+jwd8eGErmug6jyFwJ6FM42ZUFXSMW
	 UfGziOp3oA7rfhoI92zzGFl9CJPh/h7B3VH4Lc5NT1E5Wy8Xbvhi7u6dRqhq0NGzGJ
	 jrNaIKau0kahk3wRbTcI0+2N/7Cm8g0deZBxIubU/VkuD7eurKH26YdeEumxrm6ii3
	 blJ5+3IW71p3dASa94T3iPWi1FD8H5LncabA3t8uAVBsr6h1Ilo6kB5S9CCOAglxuu
	 u59uQ/+cxxK+2wm2E9TaNhNEJjJgWbcPpgBHISUuZdL9unNDeto492oQIe9n54UfQ8
	 F/6vwi3ssHazg==
Message-ID: <sashiko-outbox-287781@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 03/10] ASoC: ts3a227e: Recover jack state after
 failed register reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261224235131.607267-4-mauriziocasciano7@gmail.com>
References: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
 <20261224235131.607267-4-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 00:22:45 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: ts3a227e: ts3a227e_key_work() charges retries before
  card ready check
- [Medium] ASoC: ts3a227e: stale latch_failed blocks IRQ retry budget
  replenishment
- [Medium] ASoC: ts3a227e: race between ts3a227e_card_ready() and
  snd_soc_suspend()
--

commit b2d4c46dd9672c9ccca05ccb84995c5685a258e2
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Recover jack state after failed register reads

This commit adds mutex serialization, ALSA device lifecycle callbacks, and
delayed work recovery to the ts3a227e driver so that transient I2C read
failures do not leave jack or button state stale.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index dfd16ac19469f..1cb26feec58c4 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> +static bool ts3a227e_card_ready(struct ts3a227e *ts)
> +{
> +	struct snd_soc_card *card =3D ts->jack->card;
> +
> +	if (!ts->bound) {
> +		if (!snd_soc_card_is_bound(card))
> +			return false;
> +		ts->bound =3D true;
>  	}
> +
> +	return snd_power_get_state(card->snd_card) =3D=3D SNDRV_CTL_POWER_D0;
>  }

[Severity: Medium]
Can ts3a227e_card_ready() race with snd_soc_suspend() and leave codec
widgets powered on during suspend?

Because snd_soc_component_device_link_add() suspends the card before its
components, snd_soc_suspend() runs before ts3a227e_suspend() disables the
IRQ.  ts3a227e_card_ready() only reads card->power_state without locking,
and ts3a227e_process_events() sleeps in I2C I/O before reporting:

CPU0                              CPU1
                                  ts3a227e_interrupt()
                                    ts3a227e_process_events()
                                      ts3a227e_card_ready() =3D=3D true
                                      ts3a227e_read_state()  [sleeps]
snd_soc_suspend()
  snd_power_change_state(...D3hot)
  snd_soc_dapm_sync()
  ... (suspends codecs)
                                      ts3a227e_update_state()
                                        ts3a227e_jack_report()
                                          snd_soc_jack_report()
                                            ...
                                              snd_soc_dapm_sync()
                                                <-- wakes suspended codec

Board notifiers such as cht_ti_jack_event() and rk_jack_event() call
snd_soc_dapm_force_enable_pin(), which bypasses dapm_suspend_check() in
D3hot and writes to an already-suspended codec.

ts3a227e_recover() also checks ts3a227e_card_ready() without card PM
synchronization before calling ts3a227e_jack_report() instead of
snd_soc_jack_release_buttons().

[ ... ]

> +static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool =
*handled)
> +{
> +	unsigned int events, keys, acc, i;
> +	bool changed;
>  	int ret;
> =20
> +	/* Do not poll read-to-clear latches while waiting for the card. */
> +	if (work && !ts3a227e_card_ready(ts))
> +		goto wait_card;
> +
> +	ret =3D regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
>  	if (ret) {
> -		dev_err(dev, "failed to clear key interrupt ret=3D%d\n", ret);
> -		return IRQ_NONE;
> +		/*
> +		 * A failed read can clear an event. Do not replenish retries
> +		 * on each retrigger of the same asserted level interrupt.
> +		 */
> +		if (!work && !ts->latch_failed && ts->retries =3D=3D 3)
> +			ts->retries =3D 0;
> +		ts->latch_failed =3D true;
> +		return ret;
>  	}

[Severity: Medium]
Can a stale ts->latch_failed block retry budget replenishment on a later
hardware interrupt?

ts->latch_failed is set on any failed TS3A227E_REG_INTERRUPT read,
including worker retries, and is only cleared when that read succeeds.  If
recovery exhausts all three retries on that read, ts->retries stays 3 and
ts->latch_failed stays true after INTB has deasserted.

When a later jack event fires ts3a227e_interrupt() and its first
TS3A227E_REG_INTERRUPT read fails transiently, !ts->latch_failed is false,
so ts->retries is not reset and ts3a227e_recover() schedules zero retries.
If that failed read cleared the hardware latch, the new event is lost.

[ ... ]

> +static void ts3a227e_key_work(struct work_struct *work)
> +{
> +	struct ts3a227e *ts =3D container_of(work, struct ts3a227e, key_work.wo=
rk);
> +	bool handled;
> +	int ret;
> +
> +	guard(mutex)(&ts->lock);
> +	/* A newer IRQ can replace a timer while this worker waits for the lock=
. */
> +	if (delayed_work_pending(&ts->key_work))
> +		return;
> +	ts->retry_queued =3D false;
> +	if (!ts->online || !ts->jack || ts->suspended ||
> +	    ts->phase =3D=3D TS3A227E_IDLE || ts->phase =3D=3D TS3A227E_ARMED)
> +		return;
> +
> +	if (ts->phase =3D=3D TS3A227E_RETRY) {
> +		if (ts->retries >=3D 3)
> +			return;
> +		ts->retries++;
> +	}
> +
> +	ret =3D ts3a227e_process_events(ts, true, &handled);
> +	if (ret)
> +		ts3a227e_recover(ts, ret);
> +}

[Severity: Medium]
Does ts3a227e_key_work() charge ts->retries even when no register I/O is
attempted?

If a TS3A227E_RETRY work item runs while the card is not yet bound or has
left SNDRV_CTL_POWER_D0, ts3a227e_key_work() increments ts->retries before
ts3a227e_process_events() checks ts3a227e_card_ready() and jumps to
wait_card without performing any I/O.

When ts->retries is already 2, this consumes the last retry slot.  If the
first real recovery read once the card returns to D0 fails transiently,
ts3a227e_recover() sees ts->retries =3D=3D 3 and schedules no further retri=
es,
leaving jack state stale.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224235131.6072=
67-1-mauriziocasciano7@gmail.com?part=3D3
