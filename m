Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245494;
	b=vG83JDWugaC8Alr6FLZkGrHgKMr4YzIEVIKqAqSEKFB1M+smObG8WmXwjlt8uEEMS4OP
	 aweRP7O94af0e1QipxErYWlcXkJUksAbGWjbzJ8+gKwa58SaJByti+o0xd74cOhVTivMD
	 /RbyH/JM0uhFzP1a0NoCD+GsRb4QpryURPOZWVbAGKsyTBpB9RPmvNttBW72ItKHh8ufc
	 lE3yTd1XG/Dg7iPhiaXvsgUq6qZdW71AUvAlwroH3oRGCH+n+z9oFdKg6eqDPlHcV25jl
	 4PdZ+2/nRw5zk3Uh/Pe33r3M7L8HSqmVW6fExsOXKGorjYDx1AffvcVRDo29tqa4F2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245494;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9I2RoVvvPRR1xpSpbXOKBQ14p7y33XhmwUo29H8mLQc=;
	b=TjPy82s85lNN6rvNWUy/z0p75WrBaRbh41hHLcW/ZwD3Vi+Id5mCrulT8n9eplNfaHD4
	 DaOkiSY75lAntJLjv0Q07O3TXwIzm7tz4O7OYRxyB/DzeIhU69wmylqi3nMci0p0v6n26
	 3E+/hzKTRVZ6y+9iI2K2yBL5DWPAreBcjhDvI2c3Fj+y8sQPMSVVnb9yYT9E3hE0p9n89
	 1Osteb1CU3h7ufe2BJsaZa1lC7wHF9fmEIvMvdhKuxpR23OOIqPa9yZLhGMgCCCL3WKAM
	 AWJuEFYTePa5cJl20lSW68mQSwR7/WRcvjpx4EwP3wnCV8uq9STTrnMI98SGIk3av3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCCVOOjO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25265606A31A;
	Sat, 26 Dec 2026 00:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCCVOOjO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C96661F000D9;
	Sat, 26 Dec 2026 00:38:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798245493;
	bh=9I2RoVvvPRR1xpSpbXOKBQ14p7y33XhmwUo29H8mLQc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iCCVOOjOjUQVY65SQxvjsWzkq0NUeM/LXx4D9SY3s4EzK3kh0IRjGDuxX5vDZUb6w
	 uMgAyqj5aXs5rIDWxgzpqiVS5Ds/Pl82+jKk4oz5lQwf2oynjI4WaOZiVJUDXvuZcP
	 P47FwlRgR4DbKawF5Cl63kxvMFuSnn+2Anq1kP94ju65g5xKg9uvaNznmJ17g8v9Xo
	 JFUcIvnqDM1COSjVfz2dv/XwF84x3vH1kfv2lHbh2aPFBlbtGs3LnF1v/up5u7l4zy
	 6ieJqlN9MfzaFC0bkWjVT/96jPQiGK4jxULH5rDyAX9JEAt886T9aNqqAfbuIXmM/p
	 E11vXHmcyyJAQ==
Message-ID: <sashiko-outbox-288560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 09/10] ASoC: Intel: cht_rt5677: Resolve board GPIOs
 without codec reprobe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226001341.211005-10-mauriziocasciano7@gmail.com>
References: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
 <20261226001341.211005-10-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 00:38:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: rt5677: direct rt5677_resume() in probe leaves
  component->suspended set
- [Medium] ASoC: rt5677: rt5677_resume() omits irq_lock around DSP
  release and cache sync
--

commit 7b3da960306b19a460924ebb21df1e31de552b1c
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe

This commit moves the Yoga Book external speaker ACPI GPIO mapping into
the RT5677 codec driver and resolves the remaining board GPIOs through a
private software node at link initialization.  It also keeps the codec
powered across card rebinds and serializes probe-time resume recovery
with PM.

Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.c=
om/

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 2f8c91ee70978..c06201e094601 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -5258,6 +5263,16 @@ static int rt5677_probe(struct snd_soc_component *=
component)
> =20
>  	rt5677->component =3D component;
> =20
> +#ifdef CONFIG_PM
> +	/* A failed resume must not strand GPIO consumers on the next bind. */
> +	if (rt5677->yoga_book) {
> +		int ret =3D rt5677_resume(component);
> +
> +		if (ret)
> +			return ret;
> +	}
> +#endif
> +
>  	if (rt5677->pdata.dmic2_clk_pin =3D=3D RT5677_DMIC_CLK2) {

[Severity: Medium]
Does calling rt5677_resume() directly from rt5677_probe() leave
component->suspended set?

If the card unbinds before snd_soc_card_resume_deferred() invokes
snd_soc_component_resume() and then rebinds, component->suspended
remains 1 because neither snd_soc_component_remove() nor
snd_soc_component_probe() clears it.  Probe-time recovery then clears
cache_restore_pending and suspend_irq_disabled while ASoC still tracks
the component as suspended.

On the next system suspend, snd_soc_suspend() sees
snd_soc_component_is_suspended() and skips rt5677_suspend(), leaving the
codec powered and its IRQ enabled during sleep.  The following resume
then hits the new early return in rt5677_resume() and skips register
restoration, leaving hardware uninitialized if codec power was lost.

[ ... ]

> @@ -5357,8 +5383,13 @@ static int rt5677_resume(struct snd_soc_component =
*component)
>  	struct rt5677_priv *rt5677 =3D snd_soc_component_get_drvdata(component);
>  	int ret;
> =20
> +	guard(mutex)(&rt5677->pm_lock);
>  	guard(mutex)(&rt5677->dsp_mode_lock);
> -	if (!rt5677->dsp_vad_en || rt5677->cache_restore_pending) {
> +	/* A deferred resume may already have completed the recovery. */
> +	if (!rt5677->cache_restore_pending && !rt5677->suspend_irq_disabled)
> +		return 0;
> +
> +	if (rt5677->cache_restore_pending) {

[Severity: Medium]
Should rt5677_resume() also take rt5677->irq_lock before
rt5677->dsp_mode_lock?

CPU0                              CPU1
rt5677_resume()                   rt5677_irq_bus_lock()
  lock(&pm_lock)                    lock(&irq_lock)
  lock(&dsp_mode_lock)            rt5677_irq_bus_sync_unlock()
  rt5677_release_dsp()              regmap_update_bits(
  /* flips is_dsp_mode */             RT5677_IRQ_CTRL1, ...)  <-- race
                                    unlock(&irq_lock)

Every other caller that invokes rt5677_release_dsp() or switches
regcache_cache_only(), including rt5677_suspend() and rt5677_remove(),
holds irq_lock before dsp_mode_lock.  Because RT5677_IRQ_CTRL1 is
volatile and rt5677_irq_bus_sync_unlock() ignores errors, a concurrent
child jack-detect IRQ mask or unmask can use the wrong transport mode or
silently lose the update during DSP teardown or a resume failure
rollback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226001341.2110=
05-1-mauriziocasciano7@gmail.com?part=3D9
