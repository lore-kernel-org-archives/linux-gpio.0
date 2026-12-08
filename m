Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742335;
	b=3vpnmCfvvaNwC1lTUpsI6cwM+lpvc/Nx3DtptmWKAvYQOX+plBRhH5NUZkUE0gti9epL
	 leV/BzDLXIyIGlfdn3w3ghMGdiPNWGMuszP+4tTdzz1JT6diwYLAvKe5vXlp4mAJeYIa+
	 BkvpFpPc+1eIEqc6R8PUY6fTr6uUwfANdqp9dNIBIz/nzMb393Zu2MQ0WqxDgsrUPSuNV
	 gFzGtt5heyEnfe7WjtkFOXPHp/RF0p+d6YFuxI57IMPDN+VCr7V43OYydyv5vtnKL3c9K
	 Qou0CEDH+4aGDZRAYcQgh6/U8CYGg3o6U6bLDWhJj+JJ2FzEGmZHUxgjU0//d5nPPyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742335;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wXov7oyjTUgh0kLp/KqCKVvOp7NFIBKht6l99Ln5ZJQ=;
	b=m8acByn6fZ0A+PJAmqeon5UBv6+20prczjA2M3Wfw+sZfSwYTocQ8VOtuuWhLM/veKJu
	 LPAm7mYxHzJqs7jcblTlXxlUiLvSxhF+exFV6s9aP428RDH2GEKoPHB1W4k4pTbwgvuCN
	 jjPOkXETqzDc6ThSQXLw7QnLxzihJiW59iUesevzSmxCvH4yhS7HZ68k5Rkw6ssHqDou2
	 8vMtfXJrHnDzUpq4wL3jJdozPtX3IzMmNbhEFqPkNuRZA0iXctbvibkwMZylORBxHDwkT
	 JdtbaVMDKy4TIFhw0OXiuXV95hHj5P1niHT5BHOTkIrojYMZ7dNOwiMLrGR4+plUIyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMHKBzMx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A94606A31D
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 15:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMHKBzMx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F7711F00936;
	Tue,  8 Dec 2026 15:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742334;
	bh=wXov7oyjTUgh0kLp/KqCKVvOp7NFIBKht6l99Ln5ZJQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NMHKBzMxjFqIT+ta3VzgddVRr6VfclnYC/8fE3+uWl2EiktcaKjXtnjrZMbKkyihH
	 TGjkcb+jyEh0I0moJIEIb3sQFmYp4tZ89uAtWlSLOD7zk53A2uaoJs28neQ8m5aTsq
	 H7KgJBnsqbnIUig0hnW58QJNbziX2MDRmcwx4u6LBFxF6WqUtJ9k+pDMVRnokadeXL
	 50Djrou55buk6xuY9qE9SXNZMETD0xj7p/lvGRafWsrNSTDMteII3WlcmY09wcu6Gp
	 mw4Lb/tt2t+5lrbMYD3kzj/DagC/6Gu/TYKYlGs/1p4PaG92NC1Kz7cWcDBGPlwCJc
	 tXzZIwjwpKlPw==
Message-ID: <sashiko-outbox-256836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/9] gpio: mvebu: Clear and synchronise chained IRQ
 handlers on unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-gpio@vger.kernel.org
In-Reply-To: <20261208143729.732005-4-lee@kernel.org>
References: <20261208143729.732005-1-lee@kernel.org>
 <20261208143729.732005-4-lee@kernel.org>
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
Date: Tue, 08 Dec 2026 15:05:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: mvebu: chained_irq_exit() unmasks parent IRQ during
  teardown
- [Medium] gpio: mvebu: stale mask_cache_priv re-enables GPIO IRQs on
  unbind
--

commit f2fd06510f78929331c8970895d3ad5bd58eed44
Author: Lee Jones <lee@kernel.org>

gpio: mvebu: Clear and synchronise chained IRQ handlers on unbind

This commit factors out mvebu_gpio_mask_irqs() and registers a devm cleanup
action to mask GPIO interrupts, detach the chained bank IRQ handlers, wait
for in-flight handlers with synchronize_rcu(), re-mask GPIO interrupts, and
clear handler_data on unbind or probe failure.

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index 8cb240a46a175..5c154b31ce974 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c
> @@ -1182,6 +1182,72 @@ static void mvebu_gpio_remove_irq_domain(void *dat=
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
after irq_set_chained_handler(..., NULL) detaches it?

irq_set_chained_handler(..., NULL) masks the parent IRQ, calls
irq_chip_pm_put(), and installs handle_bad_irq() without waiting for
in-flight chained handlers.  Because chained handlers run without
desc->lock, a handler on another CPU can still reach chained_irq_exit().

On non-FastEOI parent controllers such as Armada XP MPIC (mpic_irq_chip has
no .irq_eoi), chained_irq_exit() unconditionally calls chip->irq_unmask():

CPU0                                CPU1
mvebu_gpio_remove_chained_handlers()
                                    mvebu_gpio_irq_handler()
                                      handle_level_irq()
                                        mvebu_gpio_level_irq_unmask()
  irq_set_chained_handler(..., NULL)
    mask_ack_irq()
    irq_chip_pm_put()
    desc->handle_irq =3D handle_bad_irq
  synchronize_rcu()
                                      chained_irq_exit()
                                        mpic_irq_unmask() <-- re-unmasks
                                    mpic_handle_irq()
                                      handle_bad_irq() <-- spins forever

Because handle_bad_irq() does not mask the parent IRQ, mpic_handle_irq()
keeps re-dispatching the asserted level bank IRQ without exiting hardirq,
starving RCU quiescent states and deadlocking synchronize_rcu().  Even
without an asserted level line, the parent bank IRQ is left unmasked in
hardware while genirq marks it masked and disabled.

> +
> +	/*
> +	 * Re-mask GPIO interrupts in case an in-flight handler unmasked a
> +	 * level interrupt before synchronize_rcu() completed.
> +	 */
> +	mvebu_gpio_mask_irqs(mvchip);

[Severity: Medium]
Can stale bits in ct->mask_cache_priv re-enable GPIO interrupts in hardware
after mvebu_gpio_mask_irqs() clears them?

mvebu_gpio_mask_irqs() zeroes the hardware mask registers without clearing
gc->chip_types[].mask_cache_priv under gc->lock.  Because
mvebu_gpio_remove_chained_handlers() is registered after
mvebu_gpio_remove_irq_domain(), devres teardown runs it while
mvchip->domain and its generic irq_chip callbacks are still active.

synchronize_rcu() only waits for hardirq handlers, so a completing
IRQF_ONESHOT child IRQ thread can still call irq_finalize_oneshot() ->
unmask_threaded_irq() -> mvebu_gpio_{level,edge}_irq_unmask() and write
stale ct->mask_cache_priv bits back to the hardware mask register.

Immediately afterward, mvebu_gpio_remove_irq_domain() ->
irq_remove_generic_chip() masks mapped virqs one at a time via
mvebu_gpio_{level,edge}_irq_mask(), writing the remaining non-zero
ct->mask_cache_priv bits back to smp_processor_id()'s register.

On per-CPU SMP variants (MV78200 and Armada XP), if a child thread ran on
another CPU or the unbinding task migrates CPUs between pins, earlier CPUs
are left with GPIO interrupts enabled in hardware after unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208143729.7320=
05-1-lee@kernel.org?part=3D3
