Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208448;
	b=XQixeZE6k2xdpv6cJ/3T0oE6C/EwkgfmXhBipxtE23573drLLv2la1pajQuSGEEJ+9cc
	 o8tLJ5QknSIVYcyihrgElUycFNB4iNSt0ZWoAgL88ozsfPDAVV+a5d1fIt9hQIqW8vifY
	 fyvxadMuz7dxuxCHo9EANyLsbmA4+69Hvbua40L0oQyACnH1Npz/YeLIRrQuVgULsUz8v
	 aSK+ET/InfrkDDHuMiHdVms7EMxE+J0noNr1ENxWUYn2UFOCav5DCdfPSAqEw1/+ICiJ2
	 dPahMAuDf2PA9lT1BxJ0mIwJCp6pWZQffljtzY9/7/6B5bjnrqv61l936oRmsaniZsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208448;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xRd7/3ukwyCUEOymP66NVFSb9mhU/sJ1ZaU0m/Boaj8=;
	b=EidHaa8HNQ3PKL1CBCY0n1KH1SImTYs13RfnWY0lsPCfzaAcVdeD2M2XdhSXMY5EKfNa
	 CiMF+0K/frlNtGwzLf5c4uyeY6NiQ/37najDLV097vxYtHkbjeKwdBfSPN1YP8G2Le+7G
	 IqJWWAFYCQ17ztFnrNfP/PKVwBMMeOe5uCMuBbfBxNJJ6DAHSbEC13rv+pMfyr1Y+A9iA
	 dpbpZuxM16fkkLw08aR3DGaq+9IZZfD9R12wYlQsg6PdLKYoKlnj9AN83qWb9Z1sJhn9n
	 DjczF/p9ZdevUztWRdYJoiMyFBwys+X/403ZDvMWoHuHD0Xr75GNfbatYjlKVN4eBsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqjk5jVG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4033606A31A;
	Fri, 25 Dec 2026 14:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqjk5jVG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F6F51F000D9;
	Fri, 25 Dec 2026 14:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798208448;
	bh=xRd7/3ukwyCUEOymP66NVFSb9mhU/sJ1ZaU0m/Boaj8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lqjk5jVG7xh5bI9rvdRFMDMAu++CsxLfmuJKNWzI5oCj/ynbWTRA6SWvxVOyd5IMr
	 XRxoQUSwmaahfZxZIQ6rr9Z1mRTAxUENxkZBSM0QySFlparqFC7O0+Xj5QM4QodYqt
	 qR//Ei85/iPLAOIFiLnD9/RbYUUroPlehgF5xWjMCK9u5o9IY+3irOmOQcgH/EGGp6
	 fpqojZiRWKpKEjFZwcm4LzhIEAm4k4BeCnhkz/3QUuZrTMCKt5pxbLl18a33gAYeC/
	 B20mc1IuMGK67Uaxxrl4d4AI+QIU03Yckf6Zsx1DasiRJztDoHOMo9u4AZJvaJlyQc
	 BW3UVMpJ89ejA==
Message-ID: <sashiko-outbox-288304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 05/10] ASoC: ts3a227e: Check microphone bias before
 arming headset keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225140546.445667-6-mauriziocasciano7@gmail.com>
References: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
 <20261225140546.445667-6-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 14:20:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: ts3a227e: ts3a227e_disable_keys() defeats reserved
  settle retry
- [Low] ASoC: ts3a227e: stale settle_retry not cleared on retry budget
  resets
--

commit 305f5610affd6aaf87c410c5056391e778eb83dc
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Check microphone bias before arming headset keys

This commit adds a machine-provided microphone bias readiness check and
settling delay before arming headset button detection in ts3a227e, along
with jack pause/resume helpers and a reserved post-settle retry.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index a738e8c8f501f..a3857db6cbf72 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> @@ -259,13 +267,17 @@ static bool ts3a227e_jack_report(struct ts3a227e *t=
s3a227e)
>  }
> =20
>  /* No subsequent interrupt is guaranteed after a read-to-clear access. */
> -static void ts3a227e_recover(struct ts3a227e *ts, int err)
> +static void ts3a227e_retry(struct ts3a227e *ts)
>  {
> -	dev_err_ratelimited(ts->dev, "jack I/O failed: %d\n", err);
> -	if (!ts->jack || !ts->online || ts->suspended)
> +	if (!ts->jack || !ts->online || ts->paused || ts->suspended)
>  		return;
> =20
>  	ts3a227e_release_buttons(ts);
> +	/* A failed latch read may have acknowledged the final removal. */
> +	if (ts->phase =3D=3D TS3A227E_SETTLING && ts->retries =3D=3D 3 && !ts->=
settle_retry) {
> +		ts->settle_retry =3D true;
> +		ts->retries--;
> +	}
>  	ts->phase =3D TS3A227E_RETRY;
>  	if (!ts->retry_queued && ts->retries < 3)
>  		ts3a227e_queue(ts, 20 << ts->retries);

[Severity: Medium]
Can ts3a227e_disable_keys() defeat this reserved post-settle retry?

When the third retry enters TS3A227E_SETTLING, ts3a227e_update_state()
calls ts3a227e_disable_keys() and sets ts->phase =3D TS3A227E_IDLE before
ts3a227e_arm() and ts3a227e_enable_keys().  Any failure after that enters
ts3a227e_retry() with TS3A227E_IDLE, so no retry is queued.

If that failure is on a read-to-clear TS3A227E_REG_INTERRUPT access in
ts3a227e_enable_keys() after a headset removal, the removal is permanently
lost; otherwise headset button detection stays disabled.

[ ... ]

> @@ -317,8 +336,39 @@ static int ts3a227e_enable_keys(struct ts3a227e *ts)
>  	return 0;
>  }
> =20
> +static int ts3a227e_arm(struct ts3a227e *ts, bool settled)
> +{
> +	int ret;
> +
> +	if (ts->bias) {
> +		ret =3D ts->bias->check(ts->bias->component, !settled);
> +		if (ret > 0) {
> +			/* Only the supplier should restart a bias wait. */
> +			cancel_delayed_work(&ts->key_work);
> +			ts->retry_queued =3D false;
> +			ts->retries =3D 0;
> +			ts->phase =3D TS3A227E_WAIT_BIAS;
> +			return 0;
> +		}

[Severity: Low]
Should ts->settle_retry be cleared here when resetting ts->retries?

When ts3a227e_bias_work() later resumes detection, the hardware interrupt
latch is already clear so ts3a227e_process_events() does not clear
ts->settle_retry.  If that new cycle exhausts its three retries and fails
during settling, the stale flag denies the reserved post-settle retry.

The same omission exists in the other paths that reset ts->retries =3D 0
without going through ts3a227e_restart() (such as ts3a227e_enable_keys() on
resample, ts3a227e_process_events() when the card is not ready, and
ts3a227e_bind_locked()).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225140546.4456=
67-1-mauriziocasciano7@gmail.com?part=3D5
