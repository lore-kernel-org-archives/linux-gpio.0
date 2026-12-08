Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745446;
	b=HfFcObQTCBafCBI4UbTHEFClbMJnHULlVbOvF7mB+jrXnp7JJcbLG8CqS8w1TvJbj59O
	 6u9f83BkUx2A71xwkmruyPJOXiosM4eM7OcaEdOB5Jt1h4dgVWhleLe842/Dt/QEaJkAU
	 ammefsbSJeRMDxcTTzeRDCmpQh2Ung02nyA8zZqVILr9tR0LAGGoZyKNmvsCsyrEOdDTA
	 8mpwdvtqtY4kWwq0dyuNedx6NMyFV3BgNn6fcAzHGdqaQnWJh/xwsC0lt/LMJOhavM2US
	 RMTqzWA0jrfOQ+oq5uLoYDZxD+q4Uuo6n99WQ0DjSdlMsDpiG2lP40aHw0/+Jm0Ly2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745446;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zmu7p/+X5LGczlG/88/tMZS+/Tv9RMwIWbvDH73a9LQ=;
	b=WCNk4BAaugFUda7LM0kJgrPu0PLZskY4n6I96ieatDWlFXdlkw83jN5zg4TW3ijthjDg
	 d8SqPjXVm6EUhPbXv8PnvlzG+d8PRAwGvs3GiI47sZ8M0sV0bJ3B5BQJGkJmBlmvHZJQO
	 UDDRznR4dKp+mB9pq8uLd7JPFZ3G+72bN/d3fsxykd/6DoQcvj9wtLLI79ISS7Z9LvEhV
	 zKGy7IMlK6j2l8RTggdBvSgjOrdTChWSuKU+QT2URAfDdF8SpBZ3+0vrrj2O9j+3OOgrC
	 /E3STmZI1gdMVu+pbhylJeklID8hPKWy3U5vb+Cs9a20cVCnJXs8CY1NypedpFfkhCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcejNE+9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE16A606A31D
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 15:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcejNE+9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620841F00936;
	Tue,  8 Dec 2026 15:57:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745446;
	bh=Zmu7p/+X5LGczlG/88/tMZS+/Tv9RMwIWbvDH73a9LQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mcejNE+9zncpK3zYPYI8sMLQNYx4dqdew5Asn/mjWTT16IydVSyxFd6QzbHpPEd+B
	 SqvfFFzHkEOTUh3bsPKCxXTafisNP1Bd5p3ijKGluS6tr/rAzEVqzJTipEJMp3a9sa
	 Upfs4OJ43x1vTgNUo6SZF4fiEjuuPTpKxXYRYDWmbKwgazDnCAanQqAkF1PgeqhYvw
	 xtKoyjqffRDELp3YZK3lg7OQ5CKEr3LCR3nSYJ8G71/yOVWh1O6UB1kcd30wVxgk74
	 AdsqiZQcfS5gAy7dYPv9J4HZLGglt0ltnCssAt1rp6HoKJoiNazAG5l2nZ6tc5sAPP
	 xmFkSzspJzEcg==
Message-ID: <sashiko-outbox-256962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/11] pinctrl: stm32: Protect irqmux restore with
 irqmux_lock and hwspinlock during resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-gpio@vger.kernel.org
In-Reply-To: <20261208153145.1241156-11-lee@kernel.org>
References: <20261208153145.1241156-1-lee@kernel.org>
 <20261208153145.1241156-11-lee@kernel.org>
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
Date: Tue, 08 Dec 2026 15:57:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pinctrl: stm32: hwlock race in
  stm32_pinctrl_restore_gpio_regs()
--

commit 36542314ec5c002a4e5537b7fb973cdd5cf75d4a
Author: Lee Jones <lee@kernel.org>

pinctrl: stm32: Protect irqmux restore with irqmux_lock and hwspinlock duri=
ng resume

This commit takes pctl->irqmux_lock and pctl->hwlock via
hwspin_lock_timeout_in_atomic() around the irqmux regmap_field_write() in
stm32_pinctrl_restore_gpio_regs().

> diff --git a/drivers/pinctrl/stm32/pinctrl-stm32.c b/drivers/pinctrl/stm3=
2/pinctrl-stm32.c
> index 01c8a646d9a06..897da5fafaf4a 100644
> --- a/drivers/pinctrl/stm32/pinctrl-stm32.c
> +++ b/drivers/pinctrl/stm32/pinctrl-stm32.c
> @@ -2094,9 +2094,27 @@ static int __maybe_unused stm32_pinctrl_restore_gp=
io_regs(
>  			return ret;
>  	}
> =20
> -	if (pin_is_irq)
> +	if (pin_is_irq) {
> +		unsigned long flags;
> +
> +		spin_lock_irqsave(&pctl->irqmux_lock, flags);
> +		if (pctl->hwlock) {
> +			ret =3D hwspin_lock_timeout_in_atomic(pctl->hwlock,
> +							    HWSPNLCK_TIMEOUT_MS);
> +			if (ret) {
> +				dev_err(pctl->dev, "Can't get hwspinlock\n");
> +				spin_unlock_irqrestore(&pctl->irqmux_lock, flags);
> +				return ret;
> +			}
> +		}
> +
>  		regmap_field_write(pctl->irqmux[offset], bank->bank_ioport_nr);
> =20
> +		if (pctl->hwlock)
> +			hwspin_unlock_in_atomic(pctl->hwlock);
> +		spin_unlock_irqrestore(&pctl->irqmux_lock, flags);
> +	}

[Severity: Medium]
Can pctl->hwlock still be unlocked prematurely while
stm32_pinctrl_restore_gpio_regs() is updating pctl->irqmux?

pctl->hwlock is controller-wide and shared with per-bank helpers such as
stm32_pmx_set_mode() and stm32_pconf_set_*(), which take bank->lock instead
of pctl->irqmux_lock before calling hwspin_lock_timeout_in_atomic().

Because HWLOCK_IN_ATOMIC skips hwlock->lock and stm32_hwspinlock_trylock()
uses the same STM32_MUTEX_COREID for every Linux CPU, a second CPU's trylock
succeeds while the first still holds the hardware semaphore.

stm32_pinctrl_resume() runs in dpm_resume_early(), after secondary CPUs and
device interrupts are already re-enabled, so a bank helper can run
concurrently on another CPU:

CPU0                                 CPU1
stm32_pinctrl_restore_gpio_regs()    stm32_pmx_set_mode()
  spin_lock_irqsave(&irqmux_lock)      spin_lock_irqsave(&bank->lock)
  hwspin_lock_timeout_in_atomic()
                                       hwspin_lock_timeout_in_atomic()
                                         <-- same core ID, succeeds
  regmap_field_write(irqmux...)
                                       ...
                                       hwspin_unlock_in_atomic()
                                         <-- drops hwlock early

Whichever CPU finishes first clears the hardware semaphore while the other =
is
still mid-read-modify-write, letting the remote coprocessor acquire it and
corrupt unrelated EXTI irqmux entries or GPIO bank configuration registers.

Serializing all hwspin_lock_timeout_in_atomic(pctl->hwlock, ...) callers on=
 a
single controller-wide spinlock would prevent this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208153145.1241=
156-1-lee@kernel.org?part=3D10
