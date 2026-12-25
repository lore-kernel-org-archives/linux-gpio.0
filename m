Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209167;
	b=XZPkhYnOsAMz8oUPiajaUe7ChqlVy00g6GeX+9vr/M03U13O+XrGyvYVEWoK4fYvdiIO
	 xpHaWkErXICZ3uEyMd9be9jcfLU0JCCz6D3aoCDbOyhNCOr+1S7jGhYjm/58siUAoHTD2
	 X+p2hdVIZFZ2ZE2/WeHzISEXKH/gme7ZGeQOmcD9N8zQ/7hnfGbfxV+l8JHVujUsV+WtV
	 1n0LZOnDzmlmCh97DqzRrXnpq5gWXEHNXGY/zEqlQHNwxJEBYEJCrhlOJDfrG9c7yZwdH
	 hAD5PHb2rokIdfF1BNn9sk3QrSgV1DkpL1LI3hszcma9q5tymx4YHrZSaXS5fE9BpUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209167;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LNW1lCPSjVeNipZvYpG0U0Yk4q+AJ3NFHV7KjzTyAvw=;
	b=5FwkYu5Vn8Z2jnXDDs4e49JOa2WqFt1BV2kXP7yqWARlYXzGrIDn3NEhb6WG96Vm8Vki
	 IHl6efe5HmlTiFUErp2ewfunKW1Ls7xU1D181cTs900m72GIePUfh4XJtDkPvGrzWTYud
	 QLAbGS0Uc0kuqqhFusRONSByg82elQhmkteSPhzX0O+qp8NNm6Q1qx8C0arCqjr5GwcF5
	 5FachnInnAmpOVbpkXnXbRuSQkIqQ4ibFKU4hRBel6SudPQyEekFPswhVRJHRHwHx/jQZ
	 zZL15H+0hKLIq3++fwGPdZyKaPFIs234+fxRWnlr09qpR72v8EabXJ3eC7S4ueAM52g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjEvutms;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B5B606A31A;
	Fri, 25 Dec 2026 14:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjEvutms
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 898BB1F000D9;
	Fri, 25 Dec 2026 14:32:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798209166;
	bh=LNW1lCPSjVeNipZvYpG0U0Yk4q+AJ3NFHV7KjzTyAvw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IjEvutms/759sGJ7J4O7AssxSSp6eWHSZOaFyfss6L2pkmvD5NgXxBy9CLcw7Dj+F
	 33pqsVxrusX9oxaYtC84w6Iqs4Fk2xPl7O4P4OKS7sCmZ4pF7RN3NbfpT5ADUW2Yja
	 KuPIIS6gnw0sdew8OIM40/lJQ7MKVJSgZlfAh+ESat3MxeJtE52oniCB3o480WRs9q
	 BWdVt8vB9Jlr+FXM5TebnCp0fOiCcUxSvignyOR5YEwKvj0stR1i5ve5RjQccdxM3Q
	 KEq7vpiOlCRVH6KgIpir1sy2ufw+iqyHW3w3DjGGUASAj8deotLwbJZ9SzJcPgrHqs
	 H55637MByWTVQ==
Message-ID: <sashiko-outbox-288316@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 09/10] ASoC: Intel: cht_rt5677: Resolve board GPIOs
 without codec reprobe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225140546.445667-10-mauriziocasciano7@gmail.com>
References: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
 <20261225140546.445667-10-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 14:32:46 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ASoC: rt5677: rt5677_remove() leaves dsp_vad_en state stale
  on rebind
- [Medium] ASoC: rt5677: rt5677_probe() fails to restore volatile
  GPIO/IRQ regs
- [Medium] ASoC: rt5677: rt5677_probe() leaves suspend-disabled IRQ
  disabled
- [Medium] ASoC: rt5677: missing lock and IRQ sync in rt5677_remove()
  and rt5677_probe()
- [Medium] ASoC: rt5677: codec powered off without regcache cache-only
  mode
--

commit 65f0077f91fb855a3a12d1117bac1d7e81340740
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe

This commit moves the Yoga Book speaker-enable ACPI GPIO mapping into the
rt5677 codec driver and resolves the remaining board GPIOs from a private
software node at link initialization.  It also adds codec power and
regcache restoration in rt5677_probe() when the ASoC component rebinds
after teardown.

Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.c=
om/

> diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
> index 9ea6cae44c641..ea68ee9beedc3 100644
> --- a/sound/soc/codecs/rt5677.c
> +++ b/sound/soc/codecs/rt5677.c

[ ... ]

> @@ -5125,6 +5126,25 @@ static int rt5677_probe(struct snd_soc_component *=
component)
> =20
>  	rt5677->component =3D component;
> =20
> +	/* Component teardown can leave the I2C device bound but in reset. */
> +	if (rt5677->component_reset) {
> +		int ret;
> +
> +		gpiod_set_value_cansleep(rt5677->pow_ldo2, 1);
> +		gpiod_set_value_cansleep(rt5677->reset_pin, 0);
> +		usleep_range(10000, 11000);
> +		regcache_cache_only(rt5677->regmap, false);
> +		regcache_mark_dirty(rt5677->regmap);
> +		ret =3D regcache_sync(rt5677->regmap);

[Severity: Medium]
Does regcache_sync() fail to restore the volatile GPIO and IRQ registers
wiped by rt5677_remove()?

rt5677_volatile_register() marks RT5677_GPIO_CTRL1, RT5677_IRQ_CTRL1, and
RT5677_GPIO_CTRL2 volatile, so regcache_sync() skips them.  After component
unbind and rebind, one-time I2C probe and IRQ setup in those registers --
GPIO1 IRQ pin muxing, active jack-detect IRQ enables (rt5677->irq_en), and
GPIO5 output direction for RT5677_DMIC_CLK2 -- is lost in hardware.

> +		if (ret) {
> +			gpiod_set_value_cansleep(rt5677->reset_pin, 1);
> +			gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
> +			return ret;
> +		}

[Severity: Medium]
Can powering off the codec without enabling cache-only mode leave live I2C
transfers hitting a powered-off, reset-asserted chip?

If regcache_sync() fails here, this error path asserts reset_pin and
disables pow_ldo2 without restoring regcache_cache_only(rt5677->regmap,
true), regcache_mark_dirty(), and cache_restore_pending =3D true as
rt5677_resume() does.  rt5677_remove() has the same gap when it powers the
codec down while the I2C device stays bound, so gpio_chip callbacks or
rt5677_irq() issue live I2C transfers against an unpowered codec and fail
with I2C errors.

> +		rt5677->component_reset =3D false;
> +		WRITE_ONCE(rt5677->cache_restore_pending, false);
> +	}

[Severity: Medium]
Is rt5677->irq left disabled after rebind if teardown ran while
suspend_irq_disabled was set?

rt5677_suspend() disables rt5677->irq and sets suspend_irq_disabled =3D tru=
e,
which stays set if the card unbinds before deferred resume runs or after
rt5677_resume() fails at regcache_sync().  Bringing the codec back online
here clears component_reset and cache_restore_pending without checking
suspend_irq_disabled or calling enable_irq(rt5677->irq), leaving
jack-detect and hotword interrupts disabled until another suspend/resume
cycle.

[ ... ]

> @@ -5158,6 +5178,8 @@ static void rt5677_remove(struct snd_soc_component =
*component)
>  	cancel_delayed_work_sync(&rt5677->dsp_work);
> =20
>  	regmap_write(rt5677->regmap, RT5677_RESET, 0x10ec);
> +	rt5677->component_reset =3D true;
> +	rt5677->is_dsp_mode =3D false;

[Severity: Medium]
Should rt5677_remove() also clear dsp_vad_en and dsp_vad_en_request when it
resets the codec?

When the codec is idle in SND_SOC_BIAS_OFF with DSP VAD active, card
teardown skips rt5677_set_bias_level(SND_SOC_BIAS_OFF), so rt5677_remove()
wipes the DSP firmware while leaving dsp_vad_en and dsp_vad_en_request
true.  After rebind, rt5677_suspend() sees dsp_vad_en set and skips
powering down the codec across suspend, while rt5677_dsp_vad_get() falsely
reports VAD enabled.

>  	gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
>  	gpiod_set_value_cansleep(rt5677->reset_pin, 1);
>  }

[Severity: Medium]
Are rt5677_remove() and the component_reset path in rt5677_probe() missing
synchronization with rt5677_irq(), resume_irq_check, and rt5677_resume()?

rt5677->gpio_chip, rt5677->irq, and resume_irq_check stay attached to
i2c->dev across component unbind/rebind, and
snd_soc_card_cleanup_resources() does not flush card->deferred_resume_work.
Unlike rt5677_suspend() and rt5677_dsp_work(), neither rt5677_remove() nor
rt5677_probe() cancels resume_irq_check, disables rt5677->irq, or holds
irq_lock and dsp_mode_lock:

CPU0                               CPU1
rt5677_remove()
  regmap_write(..., RT5677_RESET)
  rt5677->is_dsp_mode =3D false      rt5677_irq()
                                     mutex_lock(&rt5677->irq_lock)
  pow_ldo2 =3D 0; reset_pin =3D 1        rt5677_check_hotword()
                                       read is_dsp_mode / I2C <-- race

This causes a data race on is_dsp_mode and concurrent I2C regmap transfers
against a codec that is powered off, held in reset, or in its 10 ms
reset-release window.  rt5677_resume() can also race with rt5677_remove()
and reschedule dsp_work or resume_irq_check during teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225140546.4456=
67-1-mauriziocasciano7@gmail.com?part=3D9
