Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984299;
	b=tZ8EO2JIUL61hoKKMbn1TqFpKPQuA+2ku/2t84yn2A3sjdmbb3iBPiDruuTEbBOiJPdQ
	 eGmQcb6h2apVM7CCpkWb17XiyQ8BknJpOjdm0QqDeXu42t5X/uUMxRP26QibjEzHbjJKS
	 T35CYWqExMza1MSlgFG+IzKf6NIrMaADFGwXRK+6ISbfa7XSFLok3tIIOaTokNfqUvxun
	 M++pMLIJknnGCjpZLwdQSTzXv1RMIbQ4QWudxxklS34BmHQL1vC8cky6YcoyNY99QaYdh
	 bHiWxde9WvR+Noh1zncZz2Iq7Q2Y9zIVgCZem0lPASk/aPXY50ai1RpVpgw9JpWy25w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984299;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H4ioUJvpkuzBpAQUIeVqpjpZoJCrVkgrY6mp3sfFFuo=;
	b=e3Re5w9wamo+pio/tjCKkJQmc9O0U8ezd8CImvOyuzCU5DEe+utSbK1gCJADXx+Z1Muw
	 AZdajb1+nGo+4pP7mxN7hEwMq4TJwToAB37RXJcD9/IrrbgmDXcJFZNyFWLcz8nqVbypv
	 F1GDvk20CqLxtDsA/uTNLEwlEgs/oHHM3GdFBg8soonRSzjq+LscbFCkYf2+8TyLQwagR
	 NsDniPfhd3xQq3tR70/2T/IlpYO5HklDVXmAKewh9Nhr09jhQcRMkFTPeOAXVFoevpmZk
	 x2Zs2UxAvvOMMlm2Utwf/+IQ05qHl4Ahg6AzdRd0F3eSCX5E/xdTtruW+4Q3kdz263Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+e9lH+Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3318606A325
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+e9lH+Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BDD81F0093B;
	Fri, 11 Dec 2026 10:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984299;
	bh=H4ioUJvpkuzBpAQUIeVqpjpZoJCrVkgrY6mp3sfFFuo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F+e9lH+ZtdQ6kJk0uSDRJaLiBSvODmPqlW9y/6MtdfMuwuc9/+1upPB1OjwLM+yGH
	 L0XanWpSJ+gTY8yFXn+2ymwvZxuvYCqSg/+TWETnvaIvwCS9KaNEIdVYXBvhFjoWSK
	 m31vFiOgLpzz2sgl38k288GXJ8N+TVUdy++SCkzjzU7hYzAuYQjYT+7GymVYf1v/ZB
	 qX4O272NXv3CEivmKAQrB+iqzbizQ6sqv6eYbVI4TDVPddMm8fBsueZgs22tpXHaHA
	 ITrY7Zd5JKp6p1DnlGKKgRLfoybsPpslfePW9S32iFVRMt4bzK9nKp0St9UwQoQGbU
	 /8ZErlQWp9GWw==
Message-ID: <sashiko-outbox-263074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/6] gpio: pca953x: Re-check level-triggered lines
 after their handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexey Charkov" <alchark@flipper.net>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261211-pca953x-level-reenable-v3-3-5faa8dccbddb@flipper.net>
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
 <20261211-pca953x-level-reenable-v3-3-5faa8dccbddb@flipper.net>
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
Date: Fri, 11 Dec 2026 10:18:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] gpio: pca953x: nested rescan loop deadlocks parent
  disable_irq()
- [High] gpio: pca953x: unbounded IRQ loop starves shared peers and
  stalls free_irq()
- [Medium] gpio: pca953x: lost deferred level IRQ recheck on IRQF_SHARED
  parent IRQ
--

commit 2b5aac06eb4b7b7632595b220907bf21e686dd8f
Author: Alexey Charkov <alchark@flipper.net>

gpio: pca953x: Re-check level-triggered lines after their handlers

This commit loops inside pca953x_irq_handler() to rescan inputs while
handled level-triggered lines remain enabled, stopping when the parent
IRQ is disabled and re-waking the IRQ thread on resume.

> diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
> index ef560a802ecdb..28b3ec2d0061a 100644
> --- a/drivers/gpio/gpio-pca953x.c
> +++ b/drivers/gpio/gpio-pca953x.c

[ ... ]

> @@ -1064,17 +1085,70 @@ static bool pca953x_irq_dispatch(struct pca953x_c=
hip *chip, unsigned long *pendi

[ ... ]

>  static irqreturn_t pca953x_irq_handler(int irq, void *devid)
>  {
>  	struct pca953x_chip *chip =3D devid;
>  	DECLARE_BITMAP(pending, MAX_LINE);
> +	bool handled =3D false;
> +	bool stop;
> +
> +	/* The chip only interrupts on input changes: rescan while levels stay =
active */
> +	do {
> +		bitmap_zero(pending, MAX_LINE);
> +
> +		if (!pca953x_irq_scan(chip, pending))
> +			break;
> =20
> -	bitmap_zero(pending, MAX_LINE);
> +		/* disable_irq() waits for this handler */
> +		stop =3D handled && irqd_irq_disabled(irq_get_irq_data(irq));
> +		if (stop)
> +			pca953x_irq_defer_levels(chip, pending);

[Severity: High]
Can this deadlock disable_irq() on the parent when a PCA953x expander is
nested behind another threaded IRQ controller?

When nested, pca953x_irq_handler() runs synchronously inside the parent's
IRQ thread via handle_nested_irq(), and irq is the child nested IRQ.  If
the parent IRQ is disabled (or suspend_device_irqs() skips the nested
child and synchronizes the parent), IRQD_IRQ_DISABLED is only set on the
parent descriptor, never on the child:

Parent IRQ thread                   Caller / suspend
handle_nested_irq(child_irq)
  pca953x_irq_handler(child_irq)
                                    disable_irq(parent_irq)
                                      IRQD_IRQ_DISABLED set on parent_irq
                                      synchronize_irq(parent_irq) <-- hangs
    irqd_irq_disabled(child_irq)
      -> false, keeps looping

As long as a level-triggered line on the nested expander stays active,
stop stays false and the parent's disable_irq() or suspend hangs
indefinitely.

> =20
> -	if (!pca953x_irq_scan(chip, pending))
> -		return IRQ_NONE;
> +		handled |=3D pca953x_irq_dispatch(chip, pending);
> +	} while (!stop && pca953x_irq_level_enabled(chip, pending));
> =20
> -	return IRQ_RETVAL(pca953x_irq_dispatch(chip, pending));
> +	return IRQ_RETVAL(handled);
>  }

[Severity: High]
Can this unbounded loop hang free_irq() on a sibling sharing client->irq?

pca953x_irq_setup() requests client->irq with IRQF_ONESHOT | IRQF_SHARED.
When a sibling sharing that IRQ calls free_irq(), __free_irq() sees
desc->action is still non-NULL, so it skips irq_shutdown() and never sets
IRQD_IRQ_DISABLED.

__free_irq() then waits in __synchronize_irq() for desc->threads_active
to reach zero while holding desc->request_mutex.  While a level line
stays active, pca953x_irq_handler() never returns, hanging free_irq()
and blocking further request_irq() or free_irq() calls on that IRQ.

Because irq_finalize_oneshot() only unmasks the shared parent IRQ after
pca953x_irq_handler() returns, the loop also starves sibling devices on
the shared line (and sibling lines on a parent expander when nested).

Since irq_thread() runs at SCHED_FIFO priority, a stuck active level line
also polls over I2C continuously under chip->i2c_lock, starving
normal-priority I2C and GPIO users.

[ ... ]

> @@ -1418,6 +1496,9 @@ static int pca953x_restore_context(struct pca953x_c=
hip *chip)
>  	if (chip->client->irq > 0)
>  		enable_irq(chip->client->irq);
> =20
> +	/* Any re-check deferred over suspend */
> +	pca953x_irq_level_recheck(chip);
> +
>  	return 0;
>  }

[Severity: Medium]
Can deferred level-triggered interrupts be lost when client->irq is
shared via IRQF_SHARED?

When expanders A and B share client->irq, both suspend and desc->depth
reaches 2.  If A resumes first, enable_irq() only decrements depth to 1
and leaves IRQD_IRQ_DISABLED set, yet pca953x_irq_level_recheck() wakes
A's IRQ thread right away:

Resume                              Expander A IRQ thread
pca953x_restore_context(A)
  enable_irq(irq) (depth 2 -> 1)
  irq_wake_thread(irq, A)
                                    pass 1: scan + dispatch (handled =3D tr=
ue)
                                    pass 2: scan clears hardware INT pin
                                      irqd_irq_disabled(irq) -> true
                                      defer levels, set A->irq_level_recheck
                                      return
pca953x_restore_context(B)
  enable_irq(irq) (depth 1 -> 0)
  irq_wake_thread(irq, B)           <-- A is never woken again

A's active level line then stalls until an unrelated input on A changes.

The same stall happens outside suspend if any sibling sharing client->irq
calls disable_irq() while pca953x_irq_handler() is rescanning: the scan
clears the hardware INT pin and defers to irq_level_recheck, which never
runs when the sibling calls enable_irq().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-pca953x-le=
vel-reenable-v3-0-5faa8dccbddb@flipper.net?part=3D3
