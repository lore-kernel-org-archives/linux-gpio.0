Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798296030;
	b=JSFGG7GundaYheJUSf43R74XBKpyAh+AVYbtqMbfyyC5pE81yGSiOT06cH4MHi8vi0iD
	 1+nKr9V6vsdSayYxUFEoMa+KqYzh+Xlt1CYKSlEJ+l3IiTkbvJ+xpkIT+Uw18Tw73C1p6
	 7dg+Thwm/cXDTJombX3lvwoHwVxgu7gicFwrMyqxV3yGPAXPMMrIdMRzkOU7QgdCZyS4U
	 pwo3uHc0peWyvJNRpkQNesDEdfDLgiZxBoHJOwVeI/+rJi0Z9a67lTASTnH4uptYEDkHc
	 pDojp3EDag3mj3/jx9mzA+qLRamaU4HKaC9BYtlCkGL+mt3zx+ITHpfN64OtcCyukoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798296030;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+q0aH/BYNV30wetRPku1HNvxzHiIJSlSuQ6B/m9NS1U=;
	b=VoX2NuSM9qu1lKHdon+vuuvq8IE1FiL4rAsQPuoa/DnGACXv/+a9gMySz6GDLP4hGFNJ
	 JTcTJmCo0SBiwMKYAXece2yGFFr7xSuHWLS6cC74M5MAFUrohu5fRXZifbts/On4Obm7K
	 wy/ZPIMaBhzO9X2il9hImu0vWkLp7lpU3cG/D0nwEg0IUEyN9rA6Q88kLHoUyZDuqgHdJ
	 y8P+teD3ue8yJMbv54EqDvq/x6WsY4Zjzs2eKyQDJ1nsT8GePJgohhEertUdlB9z0bXIg
	 GNntbWPrTDPKDU/TartRhRsrkBVftCcJCqNhGD0sQxk8m9ivgKn1qF9w6OdChtVbt5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTMWJczK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9641A606A31A;
	Sat, 26 Dec 2026 14:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTMWJczK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E8E71F000D9;
	Sat, 26 Dec 2026 14:40:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798296030;
	bh=+q0aH/BYNV30wetRPku1HNvxzHiIJSlSuQ6B/m9NS1U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UTMWJczKtgZcStbjsa+QbxbMMHaZKDrYrysK90fcSELzMXvWuung/xoqQg9Vq18S/
	 GJkHyBpKJwlMDZn1MteilPE4Rm3jJvoooOg8EmXz0Cgd+ydXepfwR5smHkQrfKX63h
	 7C6dHwSQlyD9wt9JWEhu4BQxC5LUCKQOyxygQ4/ZD0T3gQEPULfbvrsyd6eilr321W
	 pGwBzWrqgTUjvXjWzWo1e/25NrhuJgFrKugKnLl9o1Tomzo2tg5BdxX1wZbuSTV2c1
	 9OMvPHViN5e34UO71SvD4GGqD0Dkpjh1UJNE1ZnxUqF77eksrPpgAA/Egs40K1li2k
	 BPlHTQMRLZ14w==
Message-ID: <sashiko-outbox-289043@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 09/11] ASoC: Intel: cht_rt5677: Resolve board GPIOs
 without codec reprobe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226141704.961205-10-mauriziocasciano7@gmail.com>
References: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
 <20261226141704.961205-10-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 14:40:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: rt5677: skipped codec power-up on non-Yoga-Book
  component rebind
- [Medium] ASoC: cht_rt5677: cht_rt5677_quiesce() races with
  snd_soc_card_unbind()
--

commit 1a486e3e3bd5c80fe7811008339b7835df87d823
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe

This commit moves the Yoga Book ACPI GPIO mapping into the RT5677 codec
driver, resolves the codec-backed speaker and headphone GPIOs through a
private software node at link init, and adds PM and rebind
synchronization in RT5677 and ASoC core.

Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.c=
om/

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 4afdb6d594934..355b04080e6da 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -5302,14 +5336,9 @@ static void rt5677_remove(struct snd_soc_component=
 *component)
>  			dev_err(rt5677->dev, "DSP shutdown failed: %d\n", ret);
>  	}
> =20
> -	ret =3D regmap_write(rt5677->regmap, RT5677_RESET, 0x10ec);
> -	gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
> -	gpiod_set_value_cansleep(rt5677->reset_pin, 1);
> -	if ((!ret && !rt5677->cache_restore_pending) ||
> -	    rt5677->pow_ldo2 || rt5677->reset_pin) {
> -		rt5677->is_dsp_mode =3D false;
> -		rt5677->dsp_state =3D RT5677_DSP_IDLE;
> -	}
> +	/* The Yoga Book GPIO provider outlives a sound card rebind. */
> +	if (!rt5677->yoga_book)
> +		rt5677_power_off(rt5677);
>  }

[ ... ]

> @@ -5358,10 +5388,15 @@ static int rt5677_resume(struct snd_soc_component=
 *component)
>  	struct rt5677_priv *rt5677 =3D snd_soc_component_get_drvdata(component);
>  	int ret;
> =20
> +	guard(mutex)(&rt5677->pm_lock);
>  	/* Child IRQ mask updates also access the codec during resume. */
>  	guard(mutex)(&rt5677->irq_lock);
>  	guard(mutex)(&rt5677->dsp_mode_lock);
> -	if (!rt5677->dsp_vad_en || rt5677->cache_restore_pending) {
> +	/* A deferred resume may already have completed the recovery. */
> +	if (!rt5677->cache_restore_pending && !rt5677->suspend_irq_disabled)
> +		return 0;
> +
> +	if (rt5677->cache_restore_pending) {
>  		rt5677->pll_src =3D 0;
>  		rt5677->pll_in =3D 0;
>  		rt5677->pll_out =3D 0;

[Severity: Medium]
Does narrowing the power-up guard in rt5677_resume() leave non-Yoga-Book
codecs powered off and held in reset across a sound card rebind?

On non-Yoga-Book boards, rt5677_remove() calls rt5677_power_off(), which
lowers pow_ldo2 and asserts reset_pin without setting
cache_restore_pending or putting regmap into cache-only dirty state.  On
the next card bind without an I2C reprobe, rt5677_probe() calls
rt5677_resume() and then snd_soc_component_mark_resumed().  Because
cache_restore_pending is false, rt5677_resume() now skips re-enabling
pow_ldo2, deasserting reset_pin, and syncing regcache.

As a result, rt5677_probe() writes registers to a powered-off chip held
in reset, and audio remains broken until a full suspend/resume cycle or
I2C reprobe.  Setting cache_restore_pending (and marking regmap
cache-only and dirty) in rt5677_power_off() when pow_ldo2 or reset_pin
is present would let rt5677_resume() bring the codec back up on rebind.

[ ... ]

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 816eb145994be..1c7d6dc950d6c 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -936,8 +936,14 @@ static void snd_soc_remove_device_links(struct snd_s=
oc_card *card)
>  void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse)
>  {
>  	if (snd_soc_card_is_instantiated(card)) {
> -		WRITE_ONCE(card->bind_complete, false);
> -		card->instantiated =3D false;
> +		/* Exclude new resume requests before draining the previous bind. */
> +		scoped_guard(mutex, &card->jack_pm_mutex) {
> +			WRITE_ONCE(card->bind_complete, false);
> +			card->instantiated =3D false;
> +		}
> +#ifdef CONFIG_PM_SLEEP
> +		flush_work(&card->deferred_resume_work);
> +#endif
> =20
>  		snd_soc_remove_device_links(card);

[Severity: Medium]
Can cht_rt5677_quiesce() still race with snd_soc_card_unbind() and
dereference a freed or NULL card->snd_card?

While this patch serializes snd_soc_resume() with snd_soc_card_unbind()
using card->jack_pm_mutex, cht_rt5677_quiesce() (added in commit "ASoC:
Intel: cht_rt5677: Sequence headset keys with codec bias") checks
snd_soc_card_is_instantiated(card) without holding any lock that
excludes component unregistration:

CPU0                                  CPU1
cht_rt5677_suspend()
  cht_rt5677_quiesce()
    snd_soc_card_is_instantiated(card)
                                      snd_soc_component_unregister_unlocked=
()
                                        snd_soc_card_unbind(card, true)
                                          card->instantiated =3D false
                                          snd_soc_card_cleanup_resources()
                                            snd_card_free(card->snd_card)
                                            card->snd_card =3D NULL
    snd_power_wait(card->snd_card)  <-- NULL deref / use-after-free

Because snd_soc_component_unregister_unlocked() unbinds the card under
client_mutex without taking device_lock(card->dev), a concurrent
component unbind during SOF system suspend or poweroff can free and
clear card->snd_card before or during snd_power_wait().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226141704.9612=
05-1-mauriziocasciano7@gmail.com?part=3D9
