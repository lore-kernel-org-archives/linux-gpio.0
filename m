Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208594;
	b=bIlPMMrFX+lIYp5HMIXJ4dsdHO/0b14nlUJ9s6CpCcL8JidXkPwLoNqJBfHR/H0bEQlj
	 2I1sZUYPnc+D0OOe96IVp/x3Xmq3tE5vMM5A19Cv8Dc85z26fDJU9o52kHRULx3E3db+p
	 sf1z/HVkGW0AI2aXk3MPDkLNIwABueg3ocKttzDtHnGk7839RsDOla40HcaxG5or6UQel
	 jBKGc2t1PMauIIJd4jW0GyKHtmuN4ltCNWhpONccXmjF3LOcW+3w1O34rt2j3Mv9wpInQ
	 1JhMS5cf0SnFNew9qpd/kW7Kg0ixDXph7C6Uq9PcyBWIi3vWCLd9VrqMVvWseDhHGWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208594;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FHVpPyl4LN3tgPQmwOTE/CXi4KziO8UHr4bHHKafnuU=;
	b=4s5IYDwBbFzLdFIDx5N3yU2/Q821nEUUuhGxniVW870QmttU4MN5xv5Fm9M+jzBV74Om
	 wjpWoHBH2b4q8AtoYS+2IBIQgxkRBa0jqFDKPVx2ryOkBk5xqq8bryyzs4C2lRESMqZiF
	 vMIpdKu9UoDKRKnEbRwPEhXHrvTVmII++OjZh1b5TVFEgZa2HVVPnFFrD1h9LTF1l1QIN
	 Y3jQc9nnK5T4iDjnsYFiMXaol2ZH8QLy8O49ObYXYSf8zZBCbxhDNZAEetcZtHa7b51RR
	 p+y1nTiZw3dSfAnRDCRC+9saaUY5swe19r0Uky3gVdL5a/ylsq02i4lBi1aYDqtunvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3XrxJo8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDDD606A31A;
	Fri, 25 Dec 2026 14:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3XrxJo8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F9761F000D9;
	Fri, 25 Dec 2026 14:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798208593;
	bh=FHVpPyl4LN3tgPQmwOTE/CXi4KziO8UHr4bHHKafnuU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n3XrxJo8VVYWe3pm/LrUbUzkd1wHkmLwQ2r/jJ8MvHs/ol7yvhFB+HpHHFtl7FXh/
	 fptz7O/vyAH1ZvAeiJQ6rKDQshwSoGAyCuYtsDUqkkLsoHJiL9UwnZuNys8PPd7xNk
	 W0tTqfVMsoXnDxXn0vJA2QJEfVbS8rRp5cDTayhQABlsOz1FeF3gOjSrxqQZfo5SMM
	 LdTjT65y/nkHLJf9TXM98Lb3X5GIuVmKuq8cUXgH32QIFdAqOP3xqpe+7jt3/lPXAg
	 XR2jPp2/AI9U1/d+LQu+99IFKtve7ET2MlQFqEw//0TdEAbZD+jCtd4Uo9eLYUN6L+
	 xi35A52UnNDxA==
Message-ID: <sashiko-outbox-288309@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 03/10] ASoC: ts3a227e: Recover jack state after
 failed register reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225140546.445667-4-mauriziocasciano7@gmail.com>
References: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
 <20261225140546.445667-4-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 14:23:13 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: ts3a227e: lost 3-pole headphone removal on
  ts3a227e_disable_keys() error
- [Medium] ASoC: ts3a227e: reported reset to -1 disables removal
  fallback on retry limit
- [Low] ASoC: ts3a227e: ts3a227e_wait_card() drops retry phase and skips
  retry charge
--

commit b550efd15701a87a6a3c2a7693e5c82ea308944b
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Recover jack state after failed register reads

This commit adds serialized jack state recovery with delayed retries,
ALSA device lifecycle hooks, and PM synchronization to the ts3a227e
driver so transient I2C errors do not drop jack events.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index dfd16ac19469f..eacc9da2feac2 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> @@ -150,14 +168,74 @@ static bool ts3a227e_volatile_reg(struct device *de=
v, unsigned int reg)

[ ... ]

> +static void ts3a227e_wait_card(struct ts3a227e *ts)
> +{
> +	ts3a227e_release_buttons(ts);
> +	ts->phase =3D TS3A227E_WAIT_CARD;
> +	if (delayed_work_pending(&ts->key_work))
>  		return;
> =20
> +	ts3a227e_queue(ts, 20 << ts->wait_shift);
> +	if (ts->wait_shift < 6)
> +		ts->wait_shift++;
> +}

[Severity: Low]
Does setting ts->phase to TS3A227E_WAIT_CARD here drop a pending
TS3A227E_RETRY state and skip charging ts->retries once the card returns
to D0?

When ts3a227e_key_work() runs during a retry while the card is not ready,
ts3a227e_process_events() jumps to wait_card before incrementing
ts->retries, and ts3a227e_wait_card() overwrites TS3A227E_RETRY.

When the worker later resumes in D0, the ts->phase =3D=3D TS3A227E_RETRY
check is false, so the resumed I/O attempt is not counted against the
three-retry limit.  That repeats a backoff interval and delays the
retries =3D=3D 3 fallback on each D3hot/D0 cycle.

[ ... ]

> @@ -166,67 +244,382 @@ static void ts3a227e_jack_report(struct ts3a227e *=
ts3a227e)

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
> +	/* Keep bias until keys stop, but never lose a confirmed removal. */
> +	if (ts->retries =3D=3D 3 && !ts->mic_present && ts->reported >=3D 0 &&
> +	    (ts->reported & SND_JACK_MICROPHONE))
> +		ts3a227e_jack_report(ts);
>  }

[Severity: Medium]
Can this fallback drop a confirmed 3-pole headphone removal when retries
are exhausted?

On unplug of a 3-pole headphone, ts3a227e_update_state() calls
ts3a227e_disable_keys() even though key detection was never enabled.  If
that register write fails, it updates ts->plugged to false and returns
before calling ts3a227e_jack_report().

When the three delayed retries also fail, ts3a227e_recover() only reports
if SND_JACK_MICROPHONE is set in ts->reported.  Because a 3-pole headphone
only sets SND_JACK_HEADPHONE and INS_REM_EVENT was already read-to-clear,
the unplug is lost and ALSA keeps reporting the headphone as plugged in.

[ ... ]

> +static void ts3a227e_restart(struct ts3a227e *ts)
> +{
> +	bool handled;
> +	int ret;
> +
> +	if (!ts->online || !ts->jack || ts->suspended)
> +		return;
> +
> +	ts->reported =3D -1;
> +	ts->wait_shift =3D 0;
> +	ts->retries =3D 0;
> +	ret =3D ts3a227e_process_events(ts, true, &handled);
> +	if (ret)
> +		ts3a227e_recover(ts, ret);
> +}

[Severity: Medium]
Does resetting ts->reported to -1 here disable the retry-exhaustion
removal fallback in ts3a227e_recover()?

If a 4-pole headset is unplugged during suspend, ts->jack->status still
holds SND_JACK_HEADPHONE | SND_JACK_MICROPHONE when ts3a227e_resume()
calls ts3a227e_restart() and sets ts->reported to -1 (ts3a227e_bind_locked()
does the same on jack re-attachment).

If ts3a227e_update_state() confirms the removal and ts3a227e_disable_keys()
fails through all three retries, ts3a227e_recover() skips reporting
because ts->reported >=3D 0 is false.  The unplug is then lost, leaving mic
bias active and audio routed to the unplugged jack.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225140546.4456=
67-1-mauriziocasciano7@gmail.com?part=3D3
