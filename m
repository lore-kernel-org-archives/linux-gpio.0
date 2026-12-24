Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091775;
	b=xLYuwFiITUmH9bSWkwImOQ2vSJAQsDjzUdwv1O/68u6RfxJG7lEkze35eDmfJcSj5E0m
	 82VVWKTG5eWpflVmllis/iOlxa4sffGxIeTALJVpP+Fe+9V3o6AHV62jCz8yCP5+OFhkk
	 9nEvDQd+METlRrgLxB8FQcXe7PMY47keJ4IW3fNis5w3J2T5/rw/laG01O/ttB0Hsmgfw
	 xWK7SO5Dr92X4fWTLggv9eRaOwJtY4NhJJoEVwW40VdrfcorucOEO+hyBruIL8yrsuyfn
	 JfAtrJQ9uC2Gm7gdGAIBfviPrPQ+wt0mk/JqHDjTEcLbh2T+qal2LjJh9wxM6UR78JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091775;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zMXz81giZGRemindt+ll0hu1HTtJp2IXPWZMWPM2Lf8=;
	b=tvFN+i9E2hYwz8HtVAfU+Bo6kGL2gpIGhJveDMc6bXnqMMfqTON5Tv8kTMHlEiPijCuo
	 N8/dnun8t/6TiFkbJH5I9buUff7whRul3TSg6CiwGWWm0aV983Lbx/ej9bFmrPY7dRoOt
	 RtI6su3+LIY7NyBmviy6hTK0sIroQe7ovHYN+1R3DTNkGN6V+PKwrok2Q41k+7r9B/jpu
	 CZCfuxHASqgJhGuDHNVffvEn6l/jx9SFcXLkQiojjTb1NRYA83kQ7oB6FJp0FxQQIUBVV
	 ZwrEYQQTpbi2Ipzvg2BKnvGouhzqYk/cNNQHuptJkkCTpKrMl4nb21DI3R32Y8hTNwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WymNjDnI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A407D606A31F
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 05:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WymNjDnI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AB671F000DC;
	Thu, 24 Dec 2026 05:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798091775;
	bh=zMXz81giZGRemindt+ll0hu1HTtJp2IXPWZMWPM2Lf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WymNjDnIYMnuR7Cd7eusIKtHtzDRVAy4tp86LtGac+1EBkKc2lOvaZ0odCHG/f1G5
	 ipBCse+gkw7xQlCMtRHtdmL897CDpD1B6QLbgBROVgAzNzft7hwL31UYxltvT2aUUX
	 m+e5lGGeAzYAk8+ZeMleoj63bbMTG+Tl/lWM64L+0zELblOgKWos37YeUp9dYBpc0L
	 lzoXe2+tRwtEGH5WE7U5Y3VOFXdWOUbJL3/oSNFTFV8qCI4pXp56wWEMyBc8l8pBEf
	 oYRqCTMo1qgbZ/G8OOmYUYwqt5/kwm6+Yi/cNf+sUTmnqDHj4nHlz6Axw8XOYIlL4G
	 TrRTitUG8E2Sw==
Message-ID: <sashiko-outbox-286906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] gpio: mvebu: remove the chained bank handlers on
 unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261224054311.1173518-2-rosenp@gmail.com>
References: <20261224054311.1173518-1-rosenp@gmail.com>
 <20261224054311.1173518-2-rosenp@gmail.com>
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
Date: Thu, 24 Dec 2026 05:56:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: mvebu: bank IRQ unmask race can deadlock
  synchronize_rcu()
--

commit 00c41fc34c9683ef5912199d22845b505a33fd12
Author: Rosen Penev <rosenp@gmail.com>

gpio: mvebu: remove the chained bank handlers on unbind

This commit detaches the chained bank IRQ handlers and masks the bank GPIO
interrupts inside mvebu_gpio_remove_irq_domain() on unbind, waiting for an
RCU grace period before clearing handler data and removing the IRQ domain.
It also factors the probe mask-and-clear sequence into mvebu_gpio_mask_irqs=
().

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index cda84338e1eea..ada70d2d15fc7 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c

[ ... ]

>  static void mvebu_gpio_remove_irq_domain(void *data)
>  {
> -	struct irq_domain *domain =3D data;
> +	struct mvebu_gpio_chip *mvchip =3D data;
> +	struct irq_domain *domain =3D mvchip->domain;
> +	unsigned int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
> +		if (mvchip->bank_irq[i])
> +			irq_set_chained_handler(mvchip->bank_irq[i], NULL);
> +	}
> +
> +	/*
> +	 * A chained handler may still be running on another CPU, and
> +	 * synchronize_irq() cannot wait for it as chained handlers do not
> +	 * mark the interrupt in progress. They run with interrupts disabled,
> +	 * so wait for an RCU grace period instead.
> +	 */
> +	synchronize_rcu();
> +
> +	/*
> +	 * Mask the GPIO interrupts only now: a handler that was still running
> +	 * may have unmasked a level interrupt from the mask cache, and its
> +	 * chained_irq_exit() may have unmasked the bank interrupt again. With
> +	 * every GPIO interrupt masked, nothing can raise the bank interrupt.
> +	 */
> +	mvebu_gpio_mask_irqs(mvchip);

[Severity: Medium]
Can an in-flight mvebu_gpio_irq_handler() unmask the parent bank IRQ and
deadlock synchronize_rcu() here?

On SMP SoCs whose parent IRQ controller has no irq_eoi callback (such as
Armada 370/XP MPIC), chained_irq_exit() unconditionally calls
chip->irq_unmask().  With handle_bad_irq() already installed and
mvebu_gpio_mask_irqs() deferred, an asserted GPIO line can loop forever:

CPU0                              CPU1
mvebu_gpio_remove_irq_domain()    mvebu_gpio_irq_handler()
  irq_set_chained_handler(..., NULL)
    mask_ack_irq()
    desc->handle_irq =3D handle_bad_irq
  synchronize_rcu()                 chained_irq_exit()
    (waits for CPU1)                  chip->irq_unmask()
                                    mpic_handle_irq()
                                      handle_bad_irq()  <-- spins forever

handle_bad_irq() does not mask the parent IRQ in hardware, so
mpic_handle_irq() keeps re-reading the asserted bank IRQ from
MPIC_CPU_INTACK and CPU1 never reaches an RCU quiescent state.  CPU0 then
blocks forever in synchronize_rcu() before mvebu_gpio_mask_irqs() can run.

Even if no GPIO line is asserted during synchronize_rcu(), the bank IRQ is
never re-masked afterward and stays unmasked in hardware while genirq tracks
it as masked and disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224054311.1173=
518-1-rosenp@gmail.com?part=3D1
