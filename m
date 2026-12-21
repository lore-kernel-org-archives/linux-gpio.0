Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895787;
	b=WZbnRNHzfMeplNZK92Zxmi6lSHliGwiFVtcfEPViFOL66ohoU2YaimFLzHZRceDaOTUW
	 BqZL/s8OWcAQwHKnTFV3yNfw/R9nlMGHb1wSZoi3Q1JxzO4dXIgMRJj62EG9uBJfRMKfg
	 QIv/15L+zAO912QRudYWRBK3/fVVYLQ1IcnhVGCkkFm+CJpJhaeyPt4TQoqjfyaM5dKMw
	 +64Ujsb9gzV9Yl2t3dgogCGwJz/4TfPE3unHJJ9Rb81SN1L/rYCQV765tBbvZZQ4cKmT2
	 SW5pDOZplzPN678J6p9qDvOahVjX9OhqPzZvdNLZ9CC24X45ptSo2lf/Y7d3HXDycaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6/zldXW1y50BJ7L/2gb/uxdfN+JqdBQHgxn6I7BbfR0=;
	b=DGjs4GudqmspP/+phrACokINJPNRyFzPxkZvF7VBdOK1+uTrI7xxGsljIq0Xr957Zkex
	 9odCUgfH/1H6HV4eidBQ9Ra9jnIoXEN6Y+DIsUhlCg9CeYuU9Z/9/4YwonXepPI8Vs636
	 oXLlgbCeHZFSjI2DI7aUzLUVr/8OAUkYWUaAIo8trakvcMN7ObY2PUiujq1faz/fIufWX
	 NCHVpOZOxXqGSP/YCBKkKlMKNkgb5kvqktV++T+ZqTh9AX04qHb9i7BRdwhco7jCS8E0g
	 dqm+RlsvX0gNrMiQjWwtyvBrfA1fc7WSAb38SSQ7kIZBZqCWtQcOhAP9spAsR9svIog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gF52V6mK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EDD606A31A
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 23:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gF52V6mK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D095B1F000D9;
	Mon, 21 Dec 2026 23:29:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895786;
	bh=6/zldXW1y50BJ7L/2gb/uxdfN+JqdBQHgxn6I7BbfR0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gF52V6mKL6/SdumpVWvnwWTK4cJuupATFxdZqKa6goVAx/xtqr1iCL+6uP8dF4d9i
	 TVDZ0qXWr86UKbyTOf2VmxkFyQ1pcIExK5ieHlbKicnA22b/QA0WSJNXu8BVnI6xK4
	 msnp39KX+uuMSvHba0JLBpDibJ5Q2rnPlN/+8Qmdw/x2PLfeJpz9nxlMkmCKxOBDla
	 hcw/mqpKlNdD2PpyfGx5fVg7oG4FO23I/jW3RhIkJ+ayzVHKUX1KyepYoApzhjuoXu
	 0jHIEro24FnHrVHfqxPb5SEDyyWsvHbh9da3Z0oCS9PG2J47xUudo8NmEtil9K2TNX
	 IYwJ2xcb6QdpQ==
Message-ID: <sashiko-outbox-283486@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] gpio: mvebu: remove the chained bank handlers on
 unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261221231734.26516-2-rosenp@gmail.com>
References: <20261221231734.26516-1-rosenp@gmail.com>
 <20261221231734.26516-2-rosenp@gmail.com>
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
Date: Mon, 21 Dec 2026 23:29:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: mvebu: mvebu_gpio_mask_irqs() races with irq_chip
  mask/unmask on unbind
- [Medium] gpio: mvebu: chained_irq_exit() can unmask bank IRQ after
  handler removal
--

commit dd5b96c9d5ab0fc157996208d6d4571c8513e2b4
Author: Rosen Penev <rosenp@gmail.com>

gpio: mvebu: remove the chained bank handlers on unbind

This commit moves the GPIO interrupt masking sequence into a helper and
removes the chained bank interrupt handlers in
mvebu_gpio_remove_irq_domain() before freeing the IRQ domain.

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index cda84338e1eea..a5d65035b5671 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c
> @@ -1235,9 +1235,74 @@ static int mvebu_gpio_probe_syscon(struct platform=
_device *pdev,
>  	return 0;
>  }
> =20
> +/* Mask and clear all GPIO interrupts of the bank. */
> +static void mvebu_gpio_mask_irqs(struct mvebu_gpio_chip *mvchip)
> +{
> +	int cpu;
> +
> +	switch (mvchip->soc_variant) {
> +	case MVEBU_GPIO_SOC_VARIANT_ORION:
> +	case MVEBU_GPIO_SOC_VARIANT_A8K:
> +		regmap_write(mvchip->regs,
> +			     GPIO_EDGE_CAUSE_OFF + mvchip->offset, 0);
> +		regmap_write(mvchip->regs,
> +			     GPIO_EDGE_MASK_OFF + mvchip->offset, 0);
> +		regmap_write(mvchip->regs,
> +			     GPIO_LEVEL_MASK_OFF + mvchip->offset, 0);
> +		break;

[ ... ]

>  static void mvebu_gpio_remove_irq_domain(void *data)
>  {
> -	struct irq_domain *domain =3D data;
> +	struct mvebu_gpio_chip *mvchip =3D data;
> +	struct irq_domain *domain =3D mvchip->domain;
> +	unsigned int i;
> +
> +	/* Make sure no bank interrupt is raised from now on */
> +	mvebu_gpio_mask_irqs(mvchip);

[Severity: Medium]
Can an in-flight interrupt handler or concurrent IRQ consumer rewrite
non-zero mask bits back into hardware after mvebu_gpio_mask_irqs() runs?

mvebu_gpio_mask_irqs() zeroes the hardware mask registers without holding
gc->lock or clearing ct->mask_cache_priv, while the chained handlers and
generic irq_chips are still active.  An in-flight handler on another CPU
can unmask a level interrupt using the stale cache:

CPU0                            CPU1
mvebu_gpio_remove_irq_domain()
                                mvebu_gpio_irq_handler()
                                  handle_level_irq()
  mvebu_gpio_mask_irqs()
                                    cond_unmask_irq()
                                      mvebu_gpio_level_irq_unmask()
                                        write ct->mask_cache_priv
                                          <-- re-enables GPIO IRQ

That leaves GPIO interrupts enabled in hardware after unbind completes.
mvebu_gpio_mask_irqs() also clears GPIO_EDGE_CAUSE_OFF before
GPIO_EDGE_MASK_OFF, leaving a window for an incoming edge to re-latch
cause before it is masked.

Calling mvebu_gpio_mask_irqs() (masking before clearing cause) after
detaching the chained handlers, waiting for synchronize_rcu(), and
removing the generic irq_chips would prevent callbacks from restoring
hardware masks.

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

[Severity: Medium]
Can an in-flight mvebu_gpio_irq_handler() unmask the parent bank IRQ
again after irq_set_chained_handler(..., NULL) has masked it?

On parent interrupt controllers without an irq_eoi callback (such as
Armada 370/XP MPIC, Orion INTC, and Armada 8K ICU-SEI), chained_irq_exit()
unconditionally calls chip->irq_unmask():

CPU0                            CPU1
mvebu_gpio_remove_irq_domain()
                                mvebu_gpio_irq_handler()
                                  chained_irq_enter()
  irq_set_chained_handler(..., NULL)
    mask_ack_irq()
    desc->handle_irq =3D handle_bad_irq
  synchronize_rcu()
                                  chained_irq_exit()
                                    chip->irq_unmask()
                                      <-- parent bank IRQ unmasked

This leaves the parent bank IRQ unmasked in hardware while its handler is
handle_bad_irq(), which never masks the interrupt.  If a bank interrupt
fires afterward (for instance from an active level GPIO), it will trigger
an endless unhandled interrupt storm.

Re-masking the parent bank IRQs after synchronize_rcu() completes would
close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221231734.2651=
6-1-rosenp@gmail.com?part=3D1
