Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798323004;
	b=x+CRFiiatkcrWvYzlRe5M2dSHh6sz711AvsHAhWinQtrtnpud4bU6/+R8pRrnAp33ttZ
	 CCwxeIyz/iV7yo83RpZoUdoC+Cqp6cZOhwe5XaHuVzCF82mR/CI0Z8Balhsb7L2IZiUT9
	 ZcKB6JOPXGuXo84kTKIepEe4Gz97YemAIL8mZJ07MZWzdb1rmsASRlyzKRiLZj9saPrLE
	 tJB2r1n8XwBQfoZO8FhPhFyICVOOVI6kSF9UBA8SzzO+WF36yguJEtYr1ZiWYxrm+mWGK
	 ndARFkv9+bUl2Bl922p8FcSvJkdK8R+sxJKCYDP3qPvjYeYWfTv2T5DUqg37o02Wq+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323004;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y2T3Bp19joY5N7kOdjDzKOFuCXLBsYhT2EMbiVcWueE=;
	b=X65yXEbA/baRzE3X+dj2+NfGYIb2Quu9ovwNP8wC897Y9sBTHIXMr37J6GG+GLfhLyqb
	 fXbtbSWKNO1/KFWTx5xCcsYyuuQWp6VWgwnpHgkRWrEY5t+wTh4zKvegW7En9ZsjnAevc
	 VoeTZl4lr6qQn4UI2PRG6t/Zsvk6qNn6L/QPRU0PUfK0jCjr/bsNn8PX4JFjlvFRVHSDP
	 Ex+p99D65hL/JYcFOasMcJ6wr9RGrqxo67tgIgjl9FnEVUW67sNtpalAvwiV8Q8pF3vCz
	 PcEA5VUtim5MkJgngvp9OoU7RU32z2lXrS4wc75+pPfBVonOOCVsAJmeMupry6Kboag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOM6FpJj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036A0606A31A;
	Sat, 26 Dec 2026 22:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOM6FpJj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B863D1F000D9;
	Sat, 26 Dec 2026 22:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798323003;
	bh=Y2T3Bp19joY5N7kOdjDzKOFuCXLBsYhT2EMbiVcWueE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cOM6FpJj4LXMYj/d9E3HePCV4x5F57jWxENCYfVNC48+ma+T7vM0SAojsR6rkbOa2
	 OhT42WtnomACAOqF4zqnE2myIRJek0U1Ejgcp2DoD9s/GIAlelwu+xBduuy9D2tpSn
	 C3j5k2xzhKLrS/06flsxXHFrjYknz2UMRoSJmbSSCBCwks+8W5GDNvdn6hCB9xWvnG
	 rcwe1g5//dz4Zn4FD+1jTz6lXDruCgiQXNvk+O+iv4JOCMSC19scZMTTAwcg3jHJtP
	 gfTWTfHlmqa85wVmXs+hcxjPDAXejQNSuSwnpo7dAWj7EQWL3yMVIn+GtAuY7tWlXd
	 CdeTXymJGkkbA==
Message-ID: <sashiko-outbox-289270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 04/12] ASoC: ts3a227e: Recover jack state after
 failed register reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226215405.1641970-5-mauriziocasciano7@gmail.com>
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
 <20261226215405.1641970-5-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 22:10:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: ts3a227e: ts3a227e_reconcile() skips update when
  pending_report is set
- [Low] ASoC: ts3a227e: over-complex multi-flag recovery state machine
--

commit 20ce613895b5c3fc5d7a0a2381bb8b399bf58e8c
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Recover jack state after failed register reads

This commit adds mutex serialization, ASoC jack detector callbacks, and a
retry state machine to recover headset jack state and button detection after
failed I2C register reads or suspend/resume transitions.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index dfd16ac19469f..943270ebb871c 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> @@ -24,6 +28,28 @@ struct ts3a227e {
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
> +	/* A dequeued worker may still be waiting for the lock. */
> +	enum {
> +		TS3A227E_RETRY_NONE,
> +		TS3A227E_RETRY_RESERVED,
> +		TS3A227E_RETRY_QUEUED,
> +	} retry;
> +	/* plugged and mic_present hold the sample awaiting key disable. */
> +	bool pending_report;
> +	bool resampled;
> +	int reported;
> +	bool online;
> +	struct delayed_work key_work;
>  	unsigned int buttons_held;
>  	int irq;
>  };

[Severity: Low]
This isn't a bug by itself, but this recovery state machine looks overly
complex for a 16-register I2C switch driver.

Retry accounting is spread across phase, retries, the three-state retry enu=
m,
and resampled, and ts3a227e_queue() couples them with a comment about
settling that is not in this commit.  ts3a227e_update_state() also mutates
plugged and mic_present ahead of reported, tracking it with pending_report.

These cross-flag interactions make state transitions fragile to reason about
and contribute to edge-case bugs like the reconciliation skip below.  Could
recovery be simplified without splitting plugged/mic_present from reported
and without coupling retry reservation across multiple enums and flags?

[ ... ]

> +/* Reconcile a final failed latch read with a non-destructive sample. */
> +static bool ts3a227e_reconcile(struct ts3a227e *ts, unsigned int acc)
> +{
> +	bool plugged =3D acc & JACK_INSERTED;
> +	bool mic =3D plugged && (acc & EITHER_MIC_MASK);
> +	int report =3D plugged ? SND_JACK_HEADPHONE : 0;
> +
> +	if (plugged !=3D ts->plugged || mic !=3D ts->mic_present) {
> +		ts3a227e_reset_retries(ts);
> +		return true;
> +	}
> +
> +	if (mic)
> +		report |=3D SND_JACK_MICROPHONE;
> +	if (ts->reported !=3D report && !ts->pending_report) {
> +		if (mic)
> +			ts3a227e_reserve_retry(ts, false);
> +		return true;
> +	}
> +
> +	if (mic)
> +		ts3a227e_check_replacement(ts);
> +	return false;
> +}

[Severity: Medium]
Can the !ts->pending_report guard here skip ts3a227e_update_state() on the
final reconciliation pass and leave key detection in the wrong state?

If ts3a227e_disable_keys() fails in ts3a227e_update_state(), ts->plugged and
ts->mic_present are updated ahead of ts->reported and ts->pending_report is
set.  If the three retries then fail in ts3a227e_read_latches() without
setting changed, ts3a227e_process_events() jumps to sample: on the final
attempt, reads TS3A227E_REG_ACCESSORY_STATUS, and calls ts3a227e_reconcile(=
).

Because ts->plugged and ts->mic_present already match acc, the first check =
is
false, and !ts->pending_report rejects the ts->reported !=3D report mismatc=
h.
ts3a227e_process_events() then returns latch_err without calling
ts3a227e_update_state().

ts3a227e_recover() then flushes ts->pending_report via ts3a227e_jack_report=
()
without retrying ts3a227e_disable_keys() (leaving KP_ENABLE set on unplug),
without arming keys when a mic is present, and without calling
ts3a227e_done(), leaving ts->phase stuck in TS3A227E_RETRY.

Dropping && !ts->pending_report lets ts3a227e_update_state() run while still
falling back to ts3a227e_recover() if ts3a227e_disable_keys() fails again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226215405.1641=
970-1-mauriziocasciano7@gmail.com?part=3D4
