Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798300343;
	b=b3r0oXCTiu2+qUya75Q5c7kxd1aWvIxgOkL7JtpLGh3b2Z6WPLqTbWKslzentNeWl9iT
	 I8ylBOwKUW5Jt/8QKcJGHPLXKYiaoXr32kMnwIwVXAL1nVlG9cK3NCj9Lmc95pomfwjQY
	 c+28d8tn0GVtUjL7aevFmodPX6b23RUU+I5RmS4mZrk+TTCZFBA0tc0+L596fgMSjmOcY
	 j9A1Ku40RkQhQZk8xGfpwoX0QBkvabBEw3sNpG5riRzf34s/kk+toJioRs5I0pNqQLKkF
	 RSMeGhfokhO6wJSYiGuApChqC+xiAXv3Qx0sOEcmtGQjFXJ+rS9I5c0HCNt9UykJXZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798300343;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g0vtSYrOXt+5V23ovc7FO/dVV3if+CvPkHE9UjfuNnA=;
	b=cr26+uXnGRe3+PGm301+82RMTk3ZI0npBcYrhBw9CSXgxWH29yhFuY5hkpGQ1hBR3ka2
	 iSW/HLbDtUN4WEHvnxx8sYgxrEogVWyXrIyyd7enpW5yf2kYq4eFvWyo8TOs9Bic73COj
	 HF05pcCbVR0scMIZgCvBRrgtZ6jDX24bZOIukTrvtZsPbOXIk66ix1nrwrTlyD+vjAuDI
	 rTl5rxGtrbmb3bIT+HHkjrkBsS2u6Zd/y9tPiDaN1hq/5xH3mLWM8aSa+1/M0cldxx5+H
	 UQK0aAoOkPQLEiyWZILk52cKxUO5qc3eGjGpjHzWCCQvW15TKQo9erIi/5cZw8DFV1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrANhc7z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408A3606A31A;
	Sat, 26 Dec 2026 15:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrANhc7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E33911F000D9;
	Sat, 26 Dec 2026 15:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798300343;
	bh=g0vtSYrOXt+5V23ovc7FO/dVV3if+CvPkHE9UjfuNnA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DrANhc7zI8G2uLUmI20dXN5+AAFx/5gY+b1Dx5M4bI8nYHhrc8hx12UwGVfsglcrV
	 lSK9vVFRnV+NeADykZfzAbaujFd8CYpVSVdGgMIuOoJGccSYqtvZX1qHgNxF4zSaW5
	 3rXtp2THVimcFCcvEaR8bQb33fFBwxvt2/pdw78+P1+QiyUMRKbpPpfVtXJI44K2vu
	 BsaQZXbyG3JTSWXaWgCbSPXl2+4Z5h/rP1vIuvAX/hkE90tw3OtnQDtMvuPZ9LHjtW
	 XhzuBRQv8p08+5BzzZ8GvxzTcFwB3wP6/VbRQ7o2qCXbt+GW8VYRn+IAKics0RGUfd
	 hxJMdrtxhwuBg==
Message-ID: <sashiko-outbox-289078@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 09/11] ASoC: Intel: cht_rt5677: Resolve board GPIOs
 without codec reprobe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261226152027.1039334-10-mauriziocasciano7@gmail.com>
References: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
 <20261226152027.1039334-10-mauriziocasciano7@gmail.com>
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
Date: Sat, 26 Dec 2026 15:52:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: raw pm_unbind_mutex in cht_rt5677_quiesce() leaves core
  PM racing
- [Medium] ASoC: rt5677: missing IRQ disable before power-off in
  rt5677_remove()
- [Medium] ASoC: race between snd_soc_card_bind() and PM callbacks on
  bind/instantiated state
--

commit bd2a638f062c93cd63b97ed104b0c34e735b4a2d
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe

This patch moves Yoga Book ACPI GPIO ownership into rt5677, obtains the
board GPIOs in cht_rt5677 via a private software node, and adds PM and
rebind synchronization across rt5677, cht_rt5677, and the ASoC core.

Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.c=
om/

[ ... ]

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 4afdb6d594934..6a835da702e5b 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -5302,13 +5329,13 @@ static void rt5677_remove(struct snd_soc_componen=
t *component)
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
> +	/* The Yoga Book GPIO provider outlives a sound card rebind. */
> +	if (!rt5677->yoga_book) {
> +		rt5677_power_off(rt5677);
> +		/* The next bind reuses this I2C device and its register cache. */
> +		WRITE_ONCE(rt5677->cache_restore_pending, true);
> +		regcache_cache_only(rt5677->regmap, true);
> +		regcache_mark_dirty(rt5677->regmap);
>  	}
>  }

[Severity: Medium]
Should rt5677_remove() disable rt5677->irq before powering off the codec
and putting regmap into cache-only mode?

rt5677->irq is registered on the I2C device, so it stays enabled across
component removal and rebind.  Unlike rt5677_suspend(), rt5677_remove()
does not call disable_irq(rt5677->irq) or set suspend_irq_disabled before
enabling cache-only mode.

If an interrupt fires while the card is unbound on a non-Yoga Book board,
rt5677_irq() tries to read the volatile RT5677_IRQ_CTRL1 register, fails
with -EBUSY, and returns IRQ_NONE.

[ ... ]

> diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards=
/cht_rt5677.c
> index 9746dcb49e39a..1b173d36cd501 100644
> --- a/sound/soc/intel/boards/cht_rt5677.c
> +++ b/sound/soc/intel/boards/cht_rt5677.c

[ ... ]

> @@ -783,61 +772,45 @@ static int snd_cht_rt5677_probe(struct platform_dev=
ice *pdev)
>  		return dev_err_probe(dev, ret, "registering sound card failed\n");
> =20
>  	return 0;
> -
> -out_put_codec:
> -	put_device(codec_dev);
> -	return ret;
>  }
> =20
> -/* snd_soc_suspend() does not propagate errors from suspend_pre(). */
> -static int cht_rt5677_quiesce(struct device *dev)
> +static int cht_rt5677_quiesce(struct device *dev, bool poweroff)
>  {
>  	struct snd_soc_card *card =3D dev_get_drvdata(dev);
>  	int ret;
> =20
> -	if (!snd_soc_card_is_instantiated(card))
> +	/* Legacy SST already suspends the card in its prepare callback. */
> +	if (!snd_soc_acpi_sof_parent(dev))
> +		return 0;
> +
> +	/* Deferred resume needs jack_pm_mutex to publish D0. */
> +	guard(mutex)(&card->pm_unbind_mutex);
> +	if (!snd_soc_card_is_bound(card))
>  		return 0;
> =20
>  	ret =3D snd_power_wait(card->snd_card);
>  	if (ret)
>  		return ret;
> =20
> -	return cht_rt5677_suspend_pre(card);
> -}
> -
> -static int cht_rt5677_suspend(struct device *dev)
> -{
> -	int ret;
> -
> -	/* Legacy SST already suspends the card in its prepare callback. */
> -	if (!snd_soc_acpi_sof_parent(dev))
> -		return 0;
> -
> -	ret =3D cht_rt5677_quiesce(dev);
> -
> +	/* snd_soc_suspend() does not propagate errors from suspend_pre(). */
> +	ret =3D cht_rt5677_suspend_pre(card);
>  	if (ret)
>  		return ret;
> =20
> -	ret =3D snd_soc_suspend(dev);
> +	ret =3D poweroff ? snd_soc_poweroff(dev) : snd_soc_suspend(dev);
>  	if (ret)
> -		cht_rt5677_resume_post(dev_get_drvdata(dev));
> +		cht_rt5677_resume_post(card);
>  	return ret;
>  }

[Severity: Medium]
Should card->pm_unbind_mutex stay internal to the ASoC core instead of
being acquired directly in cht_rt5677_quiesce()?

Holding card->pm_unbind_mutex here across snd_soc_suspend() and
snd_soc_poweroff() prevents the core PM helpers from locking it
themselves without self-deadlocking this driver.  Meanwhile,
snd_soc_suspend() and snd_soc_poweroff() still check
snd_soc_card_is_instantiated() without holding pm_unbind_mutex.

As a result, other ASoC cards and cht_rt5677 on legacy SST (where
sst_soc_prepare() calls snd_soc_suspend() and snd_soc_poweroff()
directly) can still race with snd_soc_card_unbind() freeing
card->snd_card and tearing down components while PM is running.  Moving
the pm_unbind_mutex serialization into the core PM helpers, or exposing a
core helper with documented lock ordering, would protect all callers.

[ ... ]

> diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
> index 51c70a741ded9..01acc858caf29 100644
> --- a/sound/soc/soc-core.c
> +++ b/sound/soc/soc-core.c
> @@ -552,6 +552,11 @@ int snd_soc_resume(struct device *dev)
>  	if (!snd_soc_card_is_instantiated(card))
>  		return 0;
> =20
> +	/* Pair with unbind before accessing the component list. */
> +	guard(mutex)(&card->jack_pm_mutex);
> +	if (!snd_soc_card_is_instantiated(card))
> +		return 0;
> +
>  	/* activate pins from sleep state */
>  	for_each_card_components(card, component)
>  		if (snd_soc_component_active(component))

[Severity: Medium]
Can snd_soc_resume() and cht_rt5677_quiesce() still race with
snd_soc_card_bind() and snd_soc_card_unbind() on card->instantiated and
card->bind_complete?

The unlocked pre-check of snd_soc_card_is_instantiated(card) above the
guard performs a plain read of the card->instantiated bitfield while
snd_soc_card_unbind() clears it under jack_pm_mutex and
snd_soc_card_bind() sets it unlocked, creating a data race.  Checking
if (!card) before locking jack_pm_mutex avoids the unlocked bitfield
read.

Separately, snd_soc_card_bind() sets card->instantiated and
card->bind_complete without holding pm_unbind_mutex or jack_pm_mutex:

CPU0                              CPU1
snd_soc_card_bind()
  card->instantiated =3D 1
  snd_soc_dapm_sync()
                                  snd_soc_resume()
                                    lock(&card->jack_pm_mutex)
                                    pinctrl_pm_select_default_state()
  pinctrl_pm_select_sleep_state()   <-- pinctrl race mid-bind
                                    schedule_work(&deferred_resume_work)
  smp_store_release(&card->bind_complete, true)

In the same window before bind_complete is set, cht_rt5677_quiesce() can
observe snd_soc_card_is_bound() as false and skip suspend while bind
finishes and wakes jack detectors on a suspending system.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226152027.1039=
334-1-mauriziocasciano7@gmail.com?part=3D9
