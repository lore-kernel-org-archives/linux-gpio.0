Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798171824;
	b=pEnfBaxTIUcGkbsspMxbxad6TAWK/Ix/7uvgMfsnd4Q7uXApK4xfTdfd0n7L4RoK9dsH
	 HaarIke7kbDWJT+vy5BQ1uvng1p2Sn7DrGwohF+k1tiM6s3s0B6UCSM6hsMOl5Fy6qB39
	 DzWHlsh+OqEdUS/xsIVKEIy57US9S+oml0Q6rQ3D6jBoLxUM6Ydh/M9tFoPTkW+IMswAv
	 tgB/Z1KebiarcXpcGLVCHZo2kMpAlmc/6IJdcpC13yGgdvNfsfZCfwzVOZDd7X+hqTtIx
	 B1XXlOXUeW+/2q4p4G0lo/Pq4IU/QIVMmnF0oUCwJa8+6vHP/itEP6Het7BSgx062RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171824;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dPsZ046sJtkLW/49SNH1ftXCPr9xR0jhJN/rFATHnek=;
	b=cZL4CuGdSJGCWoDspg2exM/XFXZBaUt1ClRFO8A+3OkgQWpHbcE9vb23YsEg8n9cvkkp
	 86HeH5HFPqhdf/Zb/J3RKc4bWEORWkEv3f7F1Ljc9ORqBC7UedglrdL72FlUf9aV3zyFg
	 3+6lIX+qDLhyZ576PG+nW3Ja86pvC/iYtwRuV1rV+WSOGz7zkPJ9VWRjkiZo82LcGpg3j
	 SHl3FyVHtj4dbQvcH7K1vO4aTJ+KmM5qZya4DmurcJa9oRR/t0o0DoNt3nEi3OBpJ4Q/o
	 1r/ADF4DmkhsXJw5GCooR3b9c43j/r0oOKQyMd/Nxk4VX5YfHCes7MQu5LBdbYJmn7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhraQuS+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E122A606A31A;
	Fri, 25 Dec 2026 04:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhraQuS+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6934A1F000D9;
	Fri, 25 Dec 2026 04:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798171823;
	bh=dPsZ046sJtkLW/49SNH1ftXCPr9xR0jhJN/rFATHnek=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fhraQuS+RVpXT06EsVaMpJ0sMni1jEoJvh1sZcXFo7CHH6xKj9fbrNsMIYoFwSifF
	 PFUvS50DC2SgV5z9y2EjXZAs/4NRg/3xtppfdHi2gyJLbElYchnCty6RyKXnL4AwTH
	 Ocyth1XAESqX+42jgn8HviClD/pAtjmRMoGFQ20TVAlDSBDlhYluxGSYBzwoRDNLPl
	 ntpxlEs3gRK8VjUEAcj4MfCMSxF8tqPtaluDtxmrgk5WjQpr+nC7K5jUQ8F+N3GXnC
	 a/OMfSd4+eIS2UGwaU/0IwHh5ibW9pVxz9RfnULtuT07luAgtB2ZLC96fz9b8okaAY
	 J4zJuh1j2eIvQ==
Message-ID: <sashiko-outbox-287879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 03/10] ASoC: ts3a227e: Recover jack state after
 failed register reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225024641.786815-4-mauriziocasciano7@gmail.com>
References: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
 <20261225024641.786815-4-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 04:10:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: ts3a227e: ts3a227e_process_events() leaves retries
  charged on D0 loss
--

commit 76251deb1ed3be8dfe2462dc5dd109b4425c7e96
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Recover jack state after failed register reads

This commit adds serialized retry and card-readiness recovery for
ts3a227e jack and button events after register I/O failures, and ties
jack reporting lifetime to ALSA device callbacks and system PM.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index dfd16ac19469f..44e82ae7c656b 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> @@ -166,67 +244,369 @@ static void ts3a227e_jack_report(struct ts3a227e *=
ts3a227e)

[ ... ]

> +static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool =
*handled)
>  {
> -	bool plugged, mic_present;
> +	unsigned int events, keys, acc, i;
> +	bool changed;
> +	int ret;
> +
> +	/* Do not poll read-to-clear latches while waiting for the card. */
> +	if (work && !ts3a227e_card_ready(ts))
> +		goto wait_card;
> +
> +	/* Waiting for the card must not consume an I/O retry. */
> +	if (work && ts->phase =3D=3D TS3A227E_RETRY) {
> +		if (ts->retries >=3D 3)
> +			return 0;
> +		ts->retries++;
> +	}
> =20
> -	plugged =3D !!(acc_reg & JACK_INSERTED);
> -	mic_present =3D plugged && !!(acc_reg & EITHER_MIC_MASK);
> +	ret =3D regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
> +	if (ret)
> +		return ret;
> +
> +	changed =3D events & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT);
> +	*handled =3D changed;
> +	if (changed)
> +		ts->retries =3D 0;
> +
> +	ret =3D regmap_read(ts->regmap, TS3A227E_REG_KP_INTERRUPT, &keys);
> +	if (ret)
> +		return ret;
> =20
> -	ts3a227e->plugged =3D plugged;
> +	*handled =3D true;
> +	if (!ts->online || !ts->jack)
> +		return 0;
> =20
> -	if (mic_present !=3D ts3a227e->mic_present) {
> -		ts3a227e->mic_present =3D mic_present;
> -		ts3a227e->buttons_held =3D 0;
> -		if (mic_present) {
> -			/* Enable key press detection. */
> -			regmap_update_bits(ts3a227e->regmap,
> -					   TS3A227E_REG_SETTING_2,
> -					   KP_ENABLE, KP_ENABLE);
> -		}
> +	if (!ts3a227e_card_ready(ts))
> +		goto wait_card;

[Severity: Medium]
Should this post-read !ts3a227e_card_ready() path reset ts->retries to 0
before jumping to wait_card?

When ts3a227e_key_work() runs its final retry, it increments ts->retries to
3 before reading the interrupt latches.  If both reads succeed with
changed =3D=3D false and the card leaves SNDRV_CTL_POWER_D0 while they slee=
p,
jumping to wait_card leaves ts->retries exhausted at 3.

If the card returns to D0 without ts3a227e_resume() (for example after an
aborted suspend) and the resample hits an I2C error, ts3a227e_recover()
schedules no retry because ts->retries < 3 is false.  Jack state then stays
stale until the next hardware interrupt or suspend/resume cycle.

Resetting ts->retries =3D 0 here would match the sibling D0-loss path in
ts3a227e_jack_report().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225024641.7868=
15-1-mauriziocasciano7@gmail.com?part=3D3
