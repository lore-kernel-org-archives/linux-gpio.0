Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798287933;
	b=ZknzrIjugzwvUvBPjGxgDuEmbVGM02Q17hoIIObSlexv6/ABGV32dorM/1JsCkLMNzjf
	 ZUd45j86J+gKI262TvrT5MJ6wqdccRw3dQe0upaE/WcvG4ZIf+Q7znJwul1Eg7FL9qJEa
	 nu4959iCg2usxsLRVDEYdk8LojPs1aTqM0SXkFGVwQ4DD6X6qOlwomtQVGFKuRMuuYmjD
	 6y8PXfcyRKFLP/XXeDDFtS0AF5JX++TXJis4rkJA5NawsWvmpCGotuSyyrWQja2asu65N
	 W7nYVy9kOS7oegnb8wa9X3+mN6ps94l/lh57goybvvJznq/BrVrzHGsIZ89+GdM6rSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287933;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g8xT2hIzVmTEMck2iOkllYlC2JvIel+ufk8PRe0ioJo=;
	b=ReWCIAPvv4gWPWDI2K6T/7055f/dtqPLvYGTvzgTkHGnMnoNXce++YknJf1F9sUCCfQ/
	 TvdLuWLmxwkQfNaj+wN0xqtKO74sKRQ7GIWwzGfTE0xjniJob40UW4gxmkFgg60iVTjR5
	 iKvuPR7gTrg85Ew1uLuFil81k1A7GSKIzl/hx+srclQqDbHbMv9xzi9uyrGVmCvnOgIBX
	 L8wSFFn7hdTbNLQYCO9Ep7SFA4K08Ry7lU0joJ4BfAgkHZCVcwClgE7H9uudXvDEhKNa+
	 RpUOWBfR4j9XVAHahD86L40QMT2I2Nk+mtqOYm3L0rbPP0Cui8QAak0yXSjvZKW0JMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hThmHBg5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84572606A323;
	Sat, 26 Dec 2026 12:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hThmHBg5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2EB81F000D9;
	Sat, 26 Dec 2026 12:25:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798287933;
	bh=g8xT2hIzVmTEMck2iOkllYlC2JvIel+ufk8PRe0ioJo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hThmHBg5l1uUthtZH8spS8p1ujSdRkyOSI1ss89EUVy9u8bLlL0TGRBUnImKo7EOw
	 jjLQsQS7TYdWAD5+pyVtWANxPQa8eUm4SlYl4h2w9WqZet70PYfgrNrk+DTDLcXL/b
	 ybFKvazwFt5XWHRV48IrEhTkWkdj9ClfOsPvA7UebqosRgdGVp2WhJOkvECqQ22/tf
	 W6edJP94N7YTBWZ+urggjuhX508ZuKoEjCPQmtVepW3l2LW2Ujh6Jvnqjp4g41c8Sp
	 kKpKPWUSZ78CfRrJBSwtAkyl/JfmLS5xO4NI4dmZuZoqGsPr7CXpbNh8VkT8IMes8W
	 VXD3nhOZK3otQ==
Message-ID: <sashiko-outbox-288934@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 07/11] ASoC: rt5677: Provide a bias path for headset
 buttons
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226120410.773986-8-mauriziocasciano7@gmail.com>
References: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
 <20261226120410.773986-8-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 12:25:32 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: rt5677: skipped DSP teardown in rt5677_set_bias_level()
- [Medium] ASoC: rt5677: rt5677_spi_prepare() ignores set_dsp_vad()
  errors
- [Low] ASoC: rt5677: commit message contradicts headset bias DSP
  exclusion
--

commit a3ccc803b4fb96383538286dbc208075dd584dee
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: rt5677: Provide a bias path for headset buttons

This commit adds an optional DAPM path and helper APIs to keep MICBIAS1
powered for a headset button ladder, and reworks RT5677 DSP VAD locking,
state tracking, and bias-level transitions to serialize register access
and keep headset bias mutually exclusive with DSP hotword mode.

> Serialize physical access with DSP mode transitions and defer
> button detection while the DSP owns the register interface.

[Severity: Low]
Does this sentence still match the implementation?

rt5677_check_bias_regs() never checks is_dsp_mode or dsp_state and only
defers when cache_restore_pending is set.  As the later paragraphs state,
headset_bias and DSP VAD are mutually exclusive instead, because
rt5677_set_dsp_vad() returns -EBUSY once headset_bias is registered.  The
comment in rt5677_check_bias_regs() about serializing the RT5677_PWR_ANLG2
update with VAD setup is stale for the same reason.

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 4f13f401f506e..eb58205d68193 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -846,119 +875,255 @@ static int rt5677_parse_and_load_dsp(struct rt567=
7_priv *rt5677, const u8 *buf,

[ ... ]

> +static int rt5677_set_dsp_vad(struct snd_soc_component *component, bool =
on)
>  {
> -	struct device *dev =3D rt5677->component->dev;
> +	struct rt5677_priv *rt5677 =3D snd_soc_component_get_drvdata(component);
> +	struct snd_soc_dapm_context *dapm =3D snd_soc_component_to_dapm(compone=
nt);
>  	int ret;
> =20
> -	/* Load dsp firmware from rt5677_elf_vad file */
> -	const struct firmware *fwp __free(firmware) =3D NULL;
> -	ret =3D request_firmware(&fwp, "rt5677_elf_vad", dev);
> -	if (ret) {
> -		dev_err(dev, "Request rt5677_elf_vad failed %d\n", ret);
> +	if (!IS_ENABLED(CONFIG_SND_SOC_RT5677_SPI))
> +		return on ? -ENXIO : 0;
> +
> +	/* The headset ladder and SPI hotword paths require different BIAS_CUR4=
. */
> +	if (rt5677->headset_bias)
> +		return on ? -EBUSY : 0;
> +
> +	/* Complete outstanding DAPM changes before requesting VAD. */
> +	guard(rt5677_dapm_mutex)(dapm);
> +	if (on) {
> +		ret =3D snd_soc_dapm_sync_unlocked(dapm);
> +		if (ret < 0)
> +			return ret;
> +	}

[Severity: Medium]
Can rt5677_spi_prepare() now silently report success when VAD activation
fails?

With CONFIG_SND_SOC_RT5677_SPI enabled, rt5677_set_dsp_vad(component, true)
can now return -EBUSY when headset_bias is active, or a negative error from
snd_soc_dapm_sync_unlocked().  Its caller in rt5677-spi.c ignores the return
value:

sound/soc/codecs/rt5677-spi.c:rt5677_spi_prepare() {
	...
	rt5677->set_dsp_vad(rt5677_component, true);
	rt5677_dsp->dma_offset =3D 0;
	rt5677_dsp->avail_bytes =3D 0;
	return 0;
}

When set_dsp_vad() fails, dsp_work is never scheduled and DSP VAD stays
inactive while userspace sees PCM prepare succeed.  Should
rt5677_spi_prepare() propagate the error from set_dsp_vad()?

[ ... ]

> @@ -4648,68 +4990,91 @@ static int rt5677_set_bias_level(struct snd_soc_c=
omponent *component,
>  	struct rt5677_priv *rt5677 =3D snd_soc_component_get_drvdata(component);
>  	struct snd_soc_dapm_context *dapm =3D snd_soc_component_to_dapm(compone=
nt);
>  	enum snd_soc_bias_level prev_bias =3D snd_soc_dapm_get_bias_level(dapm);
> +	int ret;

[ ... ]

>  	case SND_SOC_BIAS_PREPARE:
>  		if (prev_bias =3D=3D SND_SOC_BIAS_STANDBY) {
> +			guard(mutex)(&rt5677->irq_lock);
> +			guard(mutex)(&rt5677->dsp_mode_lock);
> +			if (rt5677->cache_restore_pending)
> +				return -EBUSY;
> +			if (rt5677->bias_off_pending) {
> +				ret =3D rt5677_release_dsp(rt5677);
> +				if (ret)
> +					return ret;
> +			}

[ ... ]

>  	case SND_SOC_BIAS_STANDBY:
> -		if (prev_bias =3D=3D SND_SOC_BIAS_OFF &&
> -				rt5677->dsp_vad_en_request) {
> +		if (prev_bias =3D=3D SND_SOC_BIAS_OFF) {
> +			guard(mutex)(&rt5677->irq_lock);
> +			guard(mutex)(&rt5677->dsp_mode_lock);
> +			if (rt5677->bias_off_pending && !rt5677->cache_restore_pending) {
> +				ret =3D rt5677_release_dsp(rt5677);
> +				/* Keep DAPM in STANDBY and retry before power-up. */
> +				if (ret)
> +					dev_err(rt5677->dev, "Bias shutdown retry: %d\n", ret);
> +			}
> +			if (!rt5677->dsp_vad_en_request || rt5677->headset_bias) {
> +				if (rt5677->dsp_state =3D=3D RT5677_DSP_STOPPING)
> +					mod_delayed_work(system_percpu_wq, &rt5677->dsp_work, 0);
> +				break;
> +			}

[Severity: Medium]
Should SND_SOC_BIAS_PREPARE also finish pending DSP teardown when
dsp_state =3D=3D RT5677_DSP_STOPPING?

If a transient I2C error causes rt5677_release_dsp() to fail during DSP
startup unwind or a user-initiated VAD disable, dsp_state remains
RT5677_DSP_STOPPING (potentially with is_dsp_mode still true) while
bias_off_pending is false.

When a stream later transitions OFF -> STANDBY -> PREPARE -> ON under
dapm_mutex, SND_SOC_BIAS_STANDBY only queues dsp_work, which blocks on
dapm_mutex until the transition finishes.  SND_SOC_BIAS_PREPARE only checks
bias_off_pending, so the codec powers up to SND_SOC_BIAS_ON with DSP
teardown unfinished, and the queued dsp_work then tears down DSP and VAD
registers after BIAS_ON is reached.  If DAPM was already in STANDBY,
dsp_work is not queued at all.

Checking both bias_off_pending and dsp_state =3D=3D RT5677_DSP_STOPPING her=
e,
as rt5677_resume() and rt5677_apply_dsp() do, would avoid powering up over
an incomplete DSP shutdown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226120410.7739=
86-1-mauriziocasciano7@gmail.com?part=3D7
