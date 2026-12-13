Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181196;
	b=XNW1Ho0behYlpoY6d73O3J1W2896AOxyqG5kPNk7K4ucCDEI0rZ4meKhIGbtlIfa5eJu
	 sGY5JHGJNgt+LG/xiZQ942Fiig4s2+Gxjz7kk8s+3MLsSoaZfek6Y3wnVJ2XAlksp+M3i
	 1vVcFEJ0RMt1/ic7K452e6Ml8dYxci74urod0dz1YimNV9AaP2D0FkAfw4Hucocfu+xQA
	 D+pcMNPCye5nMBLvnLUsFyDTgRAcwU0jF8rl4wES/pxdGQq6j8WORuPd+2oA2NjEQPQ3C
	 o9NynMQ7nAyuZjxINQNNj5hoBpiPjYXhktJ4z8JtwM1BMvds+j6bP+K+LtXIi1MtEww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181196;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1I1itJWCl9E7lpfj/u9q5UqdS0w40W9lqg5hgywz0IM=;
	b=f4dL8pX1fsbOTmphgbJ05kI+8Xa84dt84vgvt9UAPLXFP3KHC9oG/scl0FWYcBcEOu8T
	 SkyDL/BnzKca9cgxFWF37ZhQYS/ss7qtdTi77I2Y72PdnsV1GVnBLbZ4WCuXHMwrq6Fkj
	 aq8Gxjj04ZrenZW4jhmaKiU7mBt/81DbT2nZnvCv+1H4Pxyn+ddYbk3U/252pOJaULW3+
	 wMLPMT/wE6hpw3eN1VxPZcBaV0t5K+Hc2tZ6cyjHAwhB9Yc7rho0hZve73WYgBjm/8lAC
	 W1XQZ05xhqJ6IC/InGlqk00W+gr732Y5tgVbNdx9qPCOe1QzhqD8SnyzAzTJMjlSDGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vj64fdLK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD9B606A31D
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 16:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vj64fdLK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25CFD1F01562;
	Sun, 13 Dec 2026 16:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181196;
	bh=1I1itJWCl9E7lpfj/u9q5UqdS0w40W9lqg5hgywz0IM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Vj64fdLKpXgTNlJuABusMfsIrCqpKge0+b0qo0m+sVrlNyzKyKPntIuWKevVvBqKi
	 ulOr1BK9rtIu1D0WODuL8Sn2Ho7nTaivKpbBMVCUrauxPRdQw0ION+OC05/Sjr/t2y
	 0ILA9Tqcw/WpfJU/+FZbrQ09g6mUf3lnqHhhJgBt0ohZ1Y+xPycFj004AOXJKWHrGv
	 QUDJBjGVZPVZv7Prguf9CElnMTDmAdQRos+Iy5yP4NNmGkszB1st2cttAXjtCZYufz
	 TMcd9kE9dFZJHdmYgeXrABIjyAcJk4a6x+u4CDARvPUNhNZaVAONV2PgTJFdT707dF
	 SiyfzR8BUg4+A==
Message-ID: <sashiko-outbox-267012@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/9] gpio: mvebu: Clear and synchronise chained IRQ
 handlers on unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-gpio@vger.kernel.org
In-Reply-To: <20261213164134.3360665-4-lee@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
 <20261213164134.3360665-4-lee@kernel.org>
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
Date: Sun, 13 Dec 2026 16:59:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: mvebu: chained handler detach races with
  chained_irq_exit()
- [Medium] gpio: mvebu: unlocked mask writes leave stale mask_cache_priv
  on unbind
--

commit 1ee9a9ce0104276e1e94aab3a2deaaac6ab56af7
Author: Lee Jones <lee@kernel.org>

gpio: mvebu: Clear and synchronise chained IRQ handlers on unbind

This commit factors out mvebu_gpio_mask_irqs() and registers a devm cleanup
action to mask GPIO interrupts, detach the chained bank IRQ handlers, wait
for in-flight handlers with synchronize_rcu(), re-mask the GPIO interrupts,
and clear handler_data on unbind or probe error.

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index 4273d0957cd8c..8fed5ba8fe29c 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c
> @@ -1218,6 +1218,72 @@ static void mvebu_gpio_remove_irq_domain(void *dat=
a)

[ ... ]

> +static void mvebu_gpio_remove_chained_handlers(void *data)
> +{
> +	struct mvebu_gpio_chip *mvchip =3D data;
> +
> +	mvebu_gpio_mask_irqs(mvchip);
> +
> +	for (unsigned int i =3D 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
> +		if (mvchip->bank_irq[i] > 0)
> +			irq_set_chained_handler(mvchip->bank_irq[i], NULL);
> +	}
> +
> +	/* Wait for any in-flight hardirq chained handlers to complete. */
> +	synchronize_rcu();

[Severity: Medium]
Can an in-flight mvebu_gpio_irq_handler() re-unmask the parent bank IRQ
after irq_set_chained_handler(..., NULL) masks it?

irq_set_chained_handler(irq, NULL) masks the parent bank IRQ, drops its PM
reference via irq_chip_pm_put(), and installs handle_bad_irq without waiting
for running handlers.  On Armada XP (MPIC) and MV78200 (orion-intc), the
parent irq_chip lacks irq_eoi, so chained_irq_exit() calls chip->irq_unmask=
():

CPU0                                 CPU1
mvebu_gpio_remove_chained_handlers()
                                     mvebu_gpio_irq_handler()
                                       ... (unmasks asserted level line)
  irq_set_chained_handler(..., NULL)
    mask_ack_irq(desc)
    irq_chip_pm_put(...)
    desc->handle_irq =3D handle_bad_irq
  synchronize_rcu()
                                       chained_irq_exit(chip, desc)
                                         chip->irq_unmask(...) <-- unmasked
                                     handle_bad_irq() <-- loops on bank IRQ

Because mvebu_gpio_remove_chained_handlers() never re-masks the parent bank
IRQ after synchronize_rcu() and handle_bad_irq() does not mask it in
hardware, an asserted level line re-enabled by the in-flight handler can
trigger a hardirq storm that stalls synchronize_rcu().

Even without an asserted line, the parent bank IRQ stays unmasked in
hardware out of sync with genirq state.  On FastEOI parent controllers such
as A8K GIC, chip->irq_eoi() also runs after irq_chip_pm_put().

> +
> +	/*
> +	 * Re-mask GPIO interrupts in case an in-flight handler unmasked a
> +	 * level interrupt before synchronize_rcu() completed.
> +	 */
> +	mvebu_gpio_mask_irqs(mvchip);

[Severity: Medium]
Does calling mvebu_gpio_mask_irqs() without gc->lock or clearing
ct->mask_cache_priv allow child IRQ callbacks to re-enable masked GPIO line=
s?

mvebu_gpio_remove_chained_handlers() runs while mvchip->domain and its
irq_chip callbacks are still live.  Each mask/unmask callback updates one
bit in ct->mask_cache_priv under gc->lock and writes the full cache back to
hardware, so irq_remove_generic_chip() re-enables stale lines per pin.

In addition, synchronize_rcu() does not wait for threaded child IRQs or
concurrent enable_irq()/free_irq() callers.  On MV78200 and Armada XP, mask
writes target only the current CPU, so a callback running on another CPU can
leave that CPU's per-CPU mask register unmasked after unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213164134.3360=
665-1-lee@kernel.org?part=3D3
