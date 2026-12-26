Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798306630;
	b=Yu4A/i8BSMNbTVTzJV3gms8EZQ9u0KLOPLMYyR9ZJQj9t1f4FxaYWwv4+5TmkVj1Ii7C
	 dw959Zmbq/lujmuH1M//MCdNWIhj4yE4CCpSwiLPmUSbXwkAFuakxK4RIjlNlL6fG4TfN
	 llSCRA2B/Dfsc/NMu3rk2eyTdEEFLMHjD1GGaPSogODpP0FFAAexIrqGVXKN/LZEgtwFC
	 FqK1kd9auGYB+/Iwrt817hynLSvtyIXEtmVMaobTPUHgusWFrD2Yc1EDlACBo1OpVcbQS
	 U1iC/3vpkYGjQ2HSjMZMyzyzBkPmoWBoXy5zRDGrM7KjLWopv1TKrSxaRRy/qW72qkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798306630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qzdeqpZXAlzkoGvm4U9T1/Q8hogAtmcFzWYf0hN3Wvo=;
	b=3SvAhtPj2sOQbaRkc/WGuzFaiEHDtFzucSvjaVK2FJl4ISXMTxHiI2IpOqo32fwj+Eyp
	 XFRpk0WMqvp2bWfpFP+M47/GQBanVkHjOIoRoY4b+xbclu2Rryi/MD2P1hhP4sjICKbV4
	 TZ5mpbBDeeirXw8cEdg/XGVVdGyCJK+Cj+g4V7g86Iln7hcGaSbBFZLRIwyl+7lN/p6Y+
	 IC6QVY1QEuT3vnADyDVdA2fjzZjLnQcXUsPNpSpAp0oXSjkT5LL+xkS+FtvSvzpRN/x7U
	 //eWKqcAjvxO0J4NTTC6M4VpiVUm8FNplnJxdYPd1G0ND7PKnUmtP2fpYvAofx5HQTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkPtoe1R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DE8606A31A;
	Sat, 26 Dec 2026 17:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkPtoe1R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EDB51F000D9;
	Sat, 26 Dec 2026 17:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798306630;
	bh=qzdeqpZXAlzkoGvm4U9T1/Q8hogAtmcFzWYf0hN3Wvo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bkPtoe1RKBLnvPMpTpL+aN6YsMJA0QHpn10oEl7r/AasmxU8nWICZwFfgREOxMvaG
	 tqoBl633u/O+qL8pOGNUlrXlhJTQDLyfR0G4UuokQLe5ZIuFwNHHkEt0qAFexpl7lM
	 c38rlJQRV0o7qqhZFFZIlIPscOwTVJQMmrE7ffVb+SIAkl6oDFzFo85jNOJK4TAIm0
	 0U0aVf1gALxOJTJm+0tk9w4Xo5EbYpJhkcDpginjlREWRP0OFKx2bFFStoktHgV2Ip
	 /H0B5MfwFpbUoMrNKzWpf6qAHuv22B655nG0cMBfhaROxmxaPkpSXpY6ZcrqRCdKev
	 jRuUaAbC6Hv9Q==
Message-ID: <sashiko-outbox-289131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 03/11] ASoC: ts3a227e: Recover jack state after
 failed register reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226171717.1271512-4-mauriziocasciano7@gmail.com>
References: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
 <20261226171717.1271512-4-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 17:37:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: ts3a227e: retry-3 fallback compares against unreported
  jack state
- [Low] ASoC: snd_soc_jack_add_detector() kernel-doc omits locking and
  context rules
--

commit d5a1efc87fa26a5d96b158d249dea5aea5834079
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Recover jack state after failed register reads

This patch adds ASoC jack detector lifecycle tracking and rewrites
ts3a227e jack handling to serialize detection with card power state
and retry after failed I2C register reads.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index dfd16ac19469f..0d41e7b8e790b 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> @@ -166,67 +241,405 @@ static void ts3a227e_jack_report(struct ts3a227e *=
ts3a227e)

[ ... ]

> +sample:
> +	if (work || changed || ts->phase =3D=3D TS3A227E_RETRY ||
> +	    ts->phase =3D=3D TS3A227E_WAIT_CARD) {
> +		ret =3D ts3a227e_read_state(ts, TS3A227E_REG_ACCESSORY_STATUS, &acc);
> +		if (!ret && latch_err) {
> +			bool plugged =3D acc & JACK_INSERTED;
> +			bool mic =3D plugged && (acc & EITHER_MIC_MASK);
> +
> +			if (plugged =3D=3D ts->plugged && mic =3D=3D ts->mic_present) {
> +				unsigned int setting;
> +
> +				/* A same-type replacement clears key detection. */
> +				if (mic && !ts->resampled && ts->phase =3D=3D TS3A227E_RETRY &&
> +				    !ts3a227e_read_state(ts, TS3A227E_REG_SETTING_2, &setting) &&
> +				    !(setting & KP_ENABLE))
> +					ts3a227e_reserve_retry(ts);
> +				return latch_err;
> +			}
> +			ts3a227e_reset_retries(ts);
> +		}

[Severity: Medium]
Can this retry-3 fallback drop a pending jack state update when ts->plugged
and ts->mic_present already match the hardware, even though ts->reported
does not?

On resume, ts3a227e_restart() clears ts->pending_report and resets
ts->reported to -1 while keeping the pre-suspend ts->plugged and
ts->mic_present values.

If TS3A227E_REG_INTERRUPT fails through retry 3 while the fallback read of
TS3A227E_REG_ACCESSORY_STATUS succeeds, this check treats the jack as
unchanged and returns latch_err without calling ts3a227e_update_state().

ts3a227e_recover() then sees retries at 3 with pending_report false, so the
ALSA jack state and micbias update are lost until the next plug/unplug or
suspend/resume.  Comparing the live state against ts->reported (treating -1
as changed) would avoid skipping an unreported update.

[ ... ]

> diff --git a/sound/soc/soc-jack.c b/sound/soc/soc-jack.c
> index 78910c6343009..3e9468c7b5562 100644
> --- a/sound/soc/soc-jack.c
> +++ b/sound/soc/soc-jack.c
> @@ -16,6 +17,118 @@

[ ... ]

> +/**
> + * snd_soc_jack_add_detector - Track a jack detector across bind and res=
ume
> + * @jack: Jack to configure
> + * @detector: Zero-initialized storage with ready and stop callbacks
> + * @keys: Nonzero input key codes in descending ALSA button bit order
> + * @count: Number of key codes
> + *
> + * Serialize attachment and removal with card setup and teardown. A dete=
ctor
> + * can be reused for another jack on the same card. Its ready callback r=
uns
> + * asynchronously and must recheck card power before reporting. Stop runs
> + * synchronously before jack disconnect or on failed card setup.
> + *
> + * Return: Zero on success or a negative error code.
> + */
> +int snd_soc_jack_add_detector(struct snd_soc_jack *jack,
> +			      struct snd_soc_jack_detector *detector,
> +			      const unsigned int *keys, size_t count)

[Severity: Low]
Should this kernel-doc document the sleepable context, locking, and
serialization rules for snd_soc_jack_add_detector()?

It allocates with GFP_KERNEL in snd_device_new(), updates card->devices and
detector->card unlocked, and takes card->jack_pm_mutex in
detector_register() when card->registered is true.

Callers therefore need to run in sleepable context, order any detector lock
outside card->jack_pm_mutex (and not call it from a jack notifier), and
serialize against card teardown and snd_soc_jack_remove_detector().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226171717.1271=
512-1-mauriziocasciano7@gmail.com?part=3D3
