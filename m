Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798150183;
	b=TqB7TqpRs7hOCS86w1AHisrpPhlTVATALAIKPnncnA97IhClL1z6kpqAkB1LMAUbDW2w
	 eqERmkCiQLyD3l/x5FZ6tY4iMLO0t5M6jJCGazvZakYyB9/mf4ljzAjhQ/VQSw6x+st3O
	 LiFX77eQzmcumM/xF/pJzGtSEJoPqG908K2tSWnAjsINm8GEutE2mPFh42l/dvz6lf8NY
	 KGNeTzysclusIRTkLabqYVyZL27fy2y1+wzlisiTgciF2wHvtTOiEjstTJrPhFBg4AQrJ
	 SeOGlFYExf8AMv5N1m0dOvPeCPQb/W4CZilLNCFsjdZ7fDA7Yybzu1Uzj208mBQqeeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798150183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U+1Tsk6vqc2CPa/Q8FUNJTuQ0B0ZXiMMgDE33vU8Rzc=;
	b=eYT0z0hQj63rKHTbnMQ/mOzsEJpPraR9mNGkXzIsd7wPFW431vDMlFze8NPK5sVmoOR7
	 RLWp0KgK/nuet+PxxLWJ978NJsJMcz/bRjmBaz+fzXCmILsWu5yBC6H19xjWJxL1Vuicn
	 pVCsyFPtcab8HaDFXzKRKfQ1wVQKunxXZAz32Oklau3XmbhGv59Bes2sz50HHc+VINHa4
	 IJoxNLxuVTZOr7sRxsl+9Gy8F5/LX6jDHT+UmShcKpoOdeHdycvZpZAlJoCz3j0+m47Yi
	 OVqpEs9rcExXBb6N0aOvEP8dFSWKK3+5B+AY1dM9m07WTbZtADvhgrdfeQ9iuRG/4Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GenM9mpu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC9B606A33D;
	Thu, 24 Dec 2026 22:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GenM9mpu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3FCE1F000D9;
	Thu, 24 Dec 2026 22:09:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798150183;
	bh=U+1Tsk6vqc2CPa/Q8FUNJTuQ0B0ZXiMMgDE33vU8Rzc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GenM9mputWtQlbC9LAZPPqnpVmZEygp0Nh7Y2pAULWIvponguHzCuyjk36mdU+WBK
	 Si+B14WC+zKyVw9WAarSmSpOGzCgpCB1ALc2UspjrJ2akr5yoF0K+2Dwy5IsJKWQZO
	 BBk4mMzZbkejUXqI6jFPsXxww0NIJOS/ajMrB+NC2Sl9K8fHLPKUicW+LJw+U5odme
	 H/vBEP0sEemiqQ9qnVo6+BxpP0Ufs9idLYWabzrCWl3ZLfA7zoxZTpd3CmJvdmph5X
	 MEBprVhOvU6Jx4oLgYtRfR68alAyZqE/NTGyuis4InOaFwqAVs9sgyopyAeMdrEFvY
	 B3MlEmabCIpGQ==
Message-ID: <sashiko-outbox-287718@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/7] ASoC: rt5677: Provide a bias path for headset
 buttons
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261224213427.405117-5-mauriziocasciano7@gmail.com>
References: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
 <20261224213427.405117-5-mauriziocasciano7@gmail.com>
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
Date: Thu, 24 Dec 2026 22:09:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: rt5677: rt5677_vref_event() promotes stale cached VREF
  with FV1/FV2
--

commit 3b2fbab683f0ff8e81a75939c546301b7ab6c835
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Provide a bias path for headset buttons

This commit adds an optional DAPM path and helper APIs to keep MICBIAS1
powered for headset button detection when capture is idle, and verifies
the physical bias and VREF state while serializing against DSP mode
transitions.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 847d2f4c23a82..275c996e816ff 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -2730,15 +2732,18 @@ static int rt5677_vref_event(struct snd_soc_dapm_=
widget *w,
>  	struct snd_soc_component *component =3D snd_soc_dapm_to_component(w->da=
pm);
>  	struct snd_soc_dapm_context *dapm =3D snd_soc_component_to_dapm(compone=
nt);
>  	struct rt5677_priv *rt5677 =3D snd_soc_component_get_drvdata(component);
> +	int ret;
> =20
>  	switch (event) {
>  	case SND_SOC_DAPM_POST_PMU:
>  		if (snd_soc_dapm_get_bias_level(dapm) !=3D SND_SOC_BIAS_ON &&
>  			!rt5677->is_vref_slow) {
> -			mdelay(20);
> -			regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG1,
> -				RT5677_PWR_FV1 | RT5677_PWR_FV2,
> -				RT5677_PWR_FV1 | RT5677_PWR_FV2);
> +			usleep_range(20000, 21000);
> +			ret =3D regmap_write_bits(rt5677->regmap, RT5677_PWR_ANLG1,
> +						RT5677_PWR_FV1 | RT5677_PWR_FV2,
> +						RT5677_PWR_FV1 | RT5677_PWR_FV2);
> +			if (ret)
> +				return ret;
>  			rt5677->is_vref_slow =3D true;
>  		}
>  		break;

[Severity: Medium]
Can this regmap_write_bits() turn VREF on directly in slow-charge mode
after a transient I2C write failure in rt5677_set_bias_level()?

RT5677_PWR_ANLG1 is cached, and _regmap_write() updates the cache before
the bus write.  If the SND_SOC_BIAS_PREPARE write in
rt5677_set_bias_level() fails on the bus, its return value is ignored
and RT5677_PWR_VREF1/VREF2 stay set in cache while hardware VREF is off.

When rt5677_vref_event() runs 20 ms later, regmap_write_bits() reads
that stale cached value, ORs in RT5677_PWR_FV1 | RT5677_PWR_FV2, and
writes the combined word to hardware.  If the bus has recovered,
hardware enables VREF straight into slow-charge mode without fast charge.

rt5677_check_headset_bias() then reads RT5677_PWR_ANLG1 via
regmap_physical, sees both ref and fast bits set, and reports the button
bias ready before VREF has settled.  Verifying RT5677_PWR_ANLG1 on
regmap_physical before writing FV1/FV2 would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224213427.4051=
17-1-mauriziocasciano7@gmail.com?part=3D4
