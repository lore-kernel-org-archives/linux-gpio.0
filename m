Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798288012;
	b=uDwsBCBoMoMUBf21q7PKdUbhqkzBu1n8JNenrvDGyxJjeBkWR82eBCqke9ijJWR8te3P
	 fQ2m+nxSCK1Rynes2ro4Sf2YSkhR+1qaRGeujxDPDRWsnnzenamIbJTSlwmJ7ClTf2DVa
	 vPYkBqonwMaqjrZf5n+lQbL3fvCWNYXAKK4FiE/J3SQYfnq+2Y07pVg8ZJBmxXw2C2Qu2
	 a7yoOt5fXm+kWE15QNIF4WcXFcoyC9JwiH5ndPDrCC0fifVrnC3WqND9PVEPqgR5Y1CHM
	 LjnDGqRmvugaJWll7vzwZNbHIvfA58YgXHJM7TK3VBx2dqa2pawEefU0WpYTi01k5Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288012;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4B9GUv2gnhvCe+WwvDXUqUw/MIOdH5SnfZfrrp5E1aA=;
	b=nnklDAimx0RTfjfPOTvToBCTllR49Aw+ihJ4sOncNkIPs45KW/Xpn9OPXYM/pwIBQy9V
	 Qw45Qa6Dx+zFtTrSv+nxw80Ks3JfkInHYeYH1uoGJuvfztMGOvAy9LIeGe19ZOCKBsZog
	 65nyM9u8SmV0G4f8XLSwHVZHmFv2uqrmY2RqD5GF0ygNbk2LccO2xjd74/EE+ndHVaqqr
	 ydjU/Ll/qVzYmqD+upPpQfVNAqYT/Y3v1sDykAKADLESfM4r09GBgZSjs/p4nfWIJynvX
	 /rW+kurbdWVmaCALI6+CE7lgmC0hUazUnhaWwAOituCej9n085abxdEaM+Mq9+tYquw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c3/wduQj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E354E606A31A;
	Sat, 26 Dec 2026 12:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3/wduQj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D9DE1F000D9;
	Sat, 26 Dec 2026 12:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798288011;
	bh=4B9GUv2gnhvCe+WwvDXUqUw/MIOdH5SnfZfrrp5E1aA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c3/wduQjATMVZt5t3KjUbXfGVJGVs0Qs+0gwn5kuqt/M9+MfXMQgf2DhV1yeEUnEl
	 RxY0wLiI2QwKe2OwZ7NWK/E/vGFNA9INjX6a2oHJ9JRwW9UeoF7+DRv9lpGkxL7TUR
	 t+yUVyeRUEQrFwUKFEBs8ow04jPzNdV+ggEjING0nWkaXP4ude4pobcSzHppX5BL2M
	 fWliIceSPIsi77dZAaJLjYZj6VSWqePbOUqsxBTyyJ8iziK/IIi1DCRiRqsiWcniDo
	 BeMPYSlqyXccGZk5YB6nr6S5btCV5y+fQIAww/vRiezDIaAPctb5yHV01QIzS26Br7
	 eVzbO6lRozDpw==
Message-ID: <sashiko-outbox-288936@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 09/11] ASoC: Intel: cht_rt5677: Resolve board GPIOs
 without codec reprobe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226120410.773986-10-mauriziocasciano7@gmail.com>
References: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
 <20261226120410.773986-10-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 12:26:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: rt5677: rt5677_remove() races with rt5677_resume()
  re-queuing work
- [Low] ASoC: rt5677: rt5677_probe() mutates core-internal
  component->suspended
- [Low] ASoC: rt5677: data race on component->suspended in
  rt5677_probe()
--

commit e70fbed0fb9944b7758ed80e53afb7272fbb0755
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe

This commit moves the Yoga Book external amplifier ACPI GPIO mapping into
the RT5677 codec driver, resolves the remaining board GPIOs via a private
software node at link init, and adds rebind recovery and PM serialization
for the codec on Yoga Book systems.

Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.c=
om/

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index eb58205d68193..def30366d717a 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -5259,6 +5264,19 @@ static int rt5677_probe(struct snd_soc_component *=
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
> +
> +		/* This rebind bypasses snd_soc_component_resume(). */
> +		component->suspended =3D 0;
> +	}
> +#endif
> +
>  	if (rt5677->pdata.dmic2_clk_pin =3D=3D RT5677_DMIC_CLK2) {

[Severity: Low]
Should rt5677_probe() write component->suspended directly instead of
handling this in the ASoC core?

Across sound/soc/, component->suspended is owned exclusively by
sound/soc/soc-component.c through snd_soc_component_suspend(),
snd_soc_component_resume(), and snd_soc_component_is_suspended().
Clearing it under if (rt5677->yoga_book) breaks core encapsulation and
also leaves non-Yoga-Book RT5677 boards with stale component->suspended
and cache_restore_pending state on rebind after a suspend-time unbind or
failed resume.

[Severity: Low]
Can writing component->suspended =3D 0 here race with
snd_soc_card_resume_deferred()?

rt5677_resume() drops rt5677->pm_lock before returning, so this plain
bitfield write runs without any lock shared with
snd_soc_card_resume_deferred(), which reads and clears
component->suspended via snd_soc_component_is_suspended() and
snd_soc_component_resume() without holding client_mutex, card->mutex, or
rt5677->pm_lock.  Because snd_soc_card_unbind() does not flush
card->deferred_resume_work, a concurrent rebind and deferred resume
create a data race on component->suspended.

[ ... ]

> @@ -5302,14 +5335,9 @@ static void rt5677_remove(struct snd_soc_component=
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

[Severity: Medium]
Can rt5677_remove() race with rt5677_resume() re-queuing dsp_work or
resume_irq_check?

This patch adds rt5677->pm_lock to serialize component PM with rebind,
but rt5677_remove() does not take pm_lock, cancels dsp_work before
acquiring irq_lock and dsp_mode_lock or clearing rt5677->dsp_vad_en, and
never cancels resume_irq_check.  Because snd_soc_card_unbind() does not
flush card->deferred_resume_work, a concurrent resume can re-queue work
that runs after teardown:

CPU0                              CPU1
rt5677_remove()
  cancel_delayed_work_sync(...)
                                  snd_soc_card_resume_deferred()
                                    rt5677_resume()
                                      lock(pm_lock, irq_lock, dsp_mode_lock)
                                      if (rt5677->dsp_vad_en)
                                        schedule_delayed_work(dsp_work)
                                      schedule_delayed_work(resume_irq_chec=
k)
                                      unlock(...)
  lock(irq_lock, dsp_mode_lock)
  rt5677->dsp_vad_en =3D false
  unlock(...)
snd_soc_component_remove()
  /* frees component->dapm */
                                  rt5677_dsp_work()
                                    rt5677_update_dsp()
                                      snd_soc_dapm_mutex_lock(dapm)
                                        <-- use-after-free / NULL deref

When dsp_work runs after snd_soc_component_remove() frees
component->dapm and clears component->card (or after I2C unbind frees
rt5677_priv), rt5677_update_dsp() dereferences freed or detached state.
Serializing rt5677_remove() with pm_lock and cancelling both dsp_work
and resume_irq_check after clearing rt5677->dsp_vad_en would close this
window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226120410.7739=
86-1-mauriziocasciano7@gmail.com?part=3D9
