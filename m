Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798242091;
	b=lTlYmPhNmac1/6ztvgtNQXSiiBPQ23OlIGlV1CCzBDRo3ln83rvPJQTK/tcqFoIXlwF2
	 NhRJtopliicSHP+wP/fYGtqJHivCn3mSyRfbTDN8AzGokyrfLbdPx1IUS2VrlzCEdWuA3
	 bllZNVwfA6v0Yy0dUoUJAp+3S9iDPUk1EU3a0X71wmTORqi+W181R+pj3dwHn5bfNRERB
	 JIYwmVL20wXJfFfDk015GYT72PCjWO3bi9wrkNPsjizwpNbE5AAlZMjA/pKBPiSeEOa4J
	 DCpuXGMR9jAeUnppZ2jopDkdVn+wZIKOgExW0KbKvN/Aalyq0yto9CxX/KZriJr2UIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798242091;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=el2Zl7y5XXSb4MlplxutmxTU5IDGGOHsHMUNHcDSjXc=;
	b=sY8VVWVN5dGMbVHvN9OSk4JjMSbILPlRXzfkwZkmjUW2nH6d+20T0AP9XNwjwsKtwJUm
	 QIxrWSwZ3LULnlrXEscx/anVoguwqj/BWDXS2u8Fu1QDbm5ZDYC+wZeWOoJtTELjfF5bW
	 2oi0G5PTIq51/+kZlR5E4fDjrEWR1082m9NObl3pWGMZgIIV2du5WtQ+OiF8BpohNrGqZ
	 XkEZZWHDvp8lo3KM5FfGFPRC8mmVI1ElLRvJsmsZp7fMSRKIxd5/z1bIoTtd7XigRdm1k
	 1YkPBt7sRe2SckolwQRnayfl6PGfVWU95x7NwhkwIO1ZQeU0xk2qW2POMSWV5T34E3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGwz2fxF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230B6606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 23:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGwz2fxF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E3071F000D9;
	Fri, 25 Dec 2026 23:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798242090;
	bh=el2Zl7y5XXSb4MlplxutmxTU5IDGGOHsHMUNHcDSjXc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QGwz2fxFe9wzm9mR+aEtRROYwF66QM3IYOlEk0Feu6A8nUEiQa37o03l9BTIfnb7Q
	 FwQEt7M+IYxKzbVCFAOEyi+6rlfK8mPeAl8JMT7tyrtxGxoB/syQfed58AB7shAWsB
	 C26EN6Vx2TKje4tezIFb6/p0ET91c3OyYqkJhiX+5ytObS5kZ+ZqkjRPNR7wgLIupZ
	 bnWvIJIj0TLEoazfAG581b/PrmMve8vWXqktO0Hp0MCbVCKxkFkuDEZJxR++WEs+5o
	 cM96vGvc1T1At6kMl2WDcgYpfspNDV3eRius2henXYtlsDgZ/E4O4NqR80EHaWtdTD
	 BXQMbaiOKqTdA==
Message-ID: <sashiko-outbox-288527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] gpio: mvebu: remove the chained bank handlers on
 unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261225232938.746244-3-rosenp@gmail.com>
References: <20261225232938.746244-1-rosenp@gmail.com>
 <20261225232938.746244-3-rosenp@gmail.com>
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
Date: Fri, 25 Dec 2026 23:41:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: mvebu: mask callbacks re-unmask sibling IRQs during
  teardown
- [Medium] gpio: mvebu: missing synchronize_rcu() after chained handler
  removal
--

commit 80b2701db2d79c2c7c5e03efdd8507242af27cf5
Author: Rosen Penev <rosenp@gmail.com>

gpio: mvebu: remove the chained bank handlers on unbind

This commit masks and clears all GPIO interrupts during unbind, waits for
an RCU grace period, and removes the chained bank interrupt handlers
before tearing down the IRQ domain.

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index 93ede44b16d3b..ad6140e69eaa2 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c

[ ... ]

>  static void mvebu_gpio_remove_irq_domain(void *data)
>  {
>  	struct mvebu_gpio_chip *mvchip =3D data;
>  	struct irq_domain *domain =3D mvchip->domain;
> +	struct irq_chip_generic *gc;
> +	unsigned int i;
> =20
>  	if (!domain)
>  		return;
> =20
> +	/*
> +	 * Mask the GPIO interrupts of all CPUs first, and keep them masked
> +	 * even if a handler still running or enable_irq() tries to unmask
> +	 * one. Nothing can raise the bank interrupts after that.
> +	 */
> +	gc =3D irq_get_domain_generic_chip(domain, 0);
> +	scoped_guard(raw_spinlock_irqsave, &gc->lock) {
> +		mvchip->irqs_off =3D true;
> +		mvebu_gpio_mask_irqs(mvchip);
> +	}

[Severity: Medium]
Can mvebu_gpio_edge_irq_mask() and mvebu_gpio_level_irq_mask() re-unmask
sibling GPIO lines in hardware after mvebu_gpio_mask_irqs() clears them?

mvchip->irqs_off is only checked in the unmask callbacks, and
ct->mask_cache_priv is left non-zero when mvebu_gpio_mask_irqs() zeroes
the hardware registers.  Both mask callbacks clear only d->mask from
ct->mask_cache_priv and write the remaining bits back to hardware:

drivers/gpio/gpio-mvebu.c:mvebu_gpio_level_irq_mask() {
    ...
	guard(raw_spinlock)(&gc->lock);
	ct->mask_cache_priv &=3D ~mask;
	mvebu_gpio_write_level_mask(mvchip, ct->mask_cache_priv);
}

When two lines of the same trigger type are enabled, an in-flight
mvebu_gpio_irq_handler() on another CPU calling handle_level_irq() ->
mask_ack_irq() -> mvebu_gpio_level_irq_mask() for one line writes the
other line's bit back to the hardware mask register.  That lets the bank
interrupt fire again after synchronize_rcu(), risking a use-after-free on
mvchip or domain, or an interrupt storm if chained_irq_exit() unmasks the
bank IRQ after handle_bad_irq() is installed.

Similarly, irq_domain_remove_generic_chips() calls irq_set_handler(virq,
NULL) per mapped line, which on MV78200 and Armada XP can leave stale
per-CPU mask bits enabled if the task migrates CPUs between lines.

Checking mvchip->irqs_off in the mask callbacks (or clearing
ct->mask_cache_priv under gc->lock) would prevent writes from re-enabling
sibling lines.

> +	/*
> +	 * Wait for the chained handlers still running on other CPUs before
> +	 * removing them, as chained_irq_exit() may unmask the bank interrupt.
> +	 * synchronize_irq() cannot be used, as chained handlers do not mark
> +	 * the interrupt in progress, but they run with interrupts disabled.
> +	 */
> +	synchronize_rcu();
> +
> +	for (i =3D 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
> +		if (mvchip->bank_irq[i])
> +			irq_set_chained_handler_and_data(mvchip->bank_irq[i],
> +							 NULL, NULL);
> +	}
> +
>  	irq_domain_remove_generic_chips(domain);
>  	irq_domain_remove(domain);
>  }

[Severity: Medium]
Does tearing down the IRQ domain without a synchronize_rcu() after
detaching the chained handlers risk a use-after-free in
mvebu_gpio_irq_handler()?

CPU0                              CPU1
mvebu_gpio_remove_irq_domain()
  mvebu_gpio_mask_irqs()
  synchronize_rcu()
                                  mvebu_gpio_irq_handler()
                                    mvchip =3D irq_desc_get_handler_data()
  irq_set_chained_handler_and_data(..., NULL, NULL)
  irq_domain_remove(domain)
  devm frees mvchip & regs
                                    regmap_read(mvchip->regs, ...)
                                      <-- use-after-free

irq_set_chained_handler_and_data() clears handler_data and installs
handle_bad_irq() without waiting for a handler that has already entered on
another CPU.  A bank interrupt can still enter mvebu_gpio_irq_handler()
after the first synchronize_rcu() if a bank IRQ was already pending in the
parent controller or if a posted MMIO write in mvebu_gpio_mask_irqs() had
not yet reached hardware.

Once CPU1 loads a non-NULL mvchip, CPU0 can destroy domain and let devm
unmap mvchip->regs and free mvchip while CPU1 is still using them.
Calling synchronize_rcu() again after the
irq_set_chained_handler_and_data() loop (and flushing the mask writes with
a readback) would ensure no handler is still running before teardown
continues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225232938.7462=
44-1-rosenp@gmail.com?part=3D2
