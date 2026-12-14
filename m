Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262636;
	b=L6iMxr7ieFr0fptrs09rJ2HVuJLZ2s1d12i4dhqnZWOzU/YGn3FHIG2NNviOXEo9JEUg
	 tWxzdL1ASFZX6qnONWegUklqq1ACT/iQ9ERCIHzSKpFfs4pSR7P1hSPR/xV78MgHt0f0j
	 DKvtqwwNKat/uwb82fHH40TTH0nsXx6zsBZkWun29rvwLxpvBXihdWolwIN1aj42YVUNK
	 bsIjstcFDuCPuWJER/DpwvZzj51Y+CvogYXbbvbaU4+0NBTsQQQP+aaic/+8sIkMARkw+
	 sVQDvQDASTTsMhWNRg0S4QHksavmID+FDh9MM0I+zifBkeMt/01WdEy7tCRBjiIZbEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262636;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V0w7gWqmdpLFFt19xu3KiLLHDt2L1iJeJajTYCchrjA=;
	b=3vpF9dtZYESdxtwUjR1u98HxW+TrFGqEvWVBNKRCmdtlkoIFb8mXcptBArKCoveI9HEY
	 fRyfCa3tw4ZACmgZjRqo1sx/QUt3k6uMr0EQ6UNorqeJK/MMKHrQJGKBydb1sWp1LCdHC
	 pB2DduNyuN/gbXKfoFJMtbqvYEDGyWVnXJXJYDFiqPwDscfQc6shUoOV/hm4T9iv1VuJ0
	 6ua9FOveuaKIMjXeziwMAIrYudqOoQ/pQ6o8GHAqZaR3LbFSg2x24EtgpclznTdbAy/wl
	 TM3W0aHu7ApYINi3s6/OJdvy53DgMZPCSf33fnHUjVR/92jjK2GLlzxdzPPny5Y1jMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UBpjb90Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0507D606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 15:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UBpjb90Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F5E61F01564;
	Mon, 14 Dec 2026 15:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262635;
	bh=V0w7gWqmdpLFFt19xu3KiLLHDt2L1iJeJajTYCchrjA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UBpjb90ZBGUDGkGww6Scuyku+P//2Zg618wQBmtuO99vSk2dgJ3dXoenwFItvQ3IH
	 ec/VUPd3wOSl2aDzMCVKA/jLXpm8SFx6zKgb0Y15bLNDXqoGVgHsHctVJ7gh8ScgrI
	 Vy43SM/P/fXdwIM7Cp549aLFq6+i9minJkmUiP7oAI1ypPpQplygDgjkdnoYzgyHdV
	 LYG/lUZ8AWu4j7LwnB1eSMRFuw5ij/KuhLoQmiiUHFOiKDIGuHqDPWkAbDlTiA4r6d
	 3LPq0qsxC+V10OlXNybjFPFQICMaecb4JXNSzPzJBnJ0x2Wg/qrV/ISbNxxL31YmyD
	 5aJW9Y3InNA1w==
Message-ID: <sashiko-outbox-268898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/5] gpio: pca953x: Re-check level-triggered lines
 after their handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexey Charkov" <alchark@flipper.net>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261214-pca953x-level-reenable-v4-2-8ad94586bc57@flipper.net>
References: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
 <20261214-pca953x-level-reenable-v4-2-8ad94586bc57@flipper.net>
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
Date: Mon, 14 Dec 2026 15:37:15 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] gpio: pca953x: unbounded IRQ loop stalls free_irq() and starves
  shared peers
- [High] gpio: pca953x: nested rescan loop deadlocks parent
  disable_irq()
- [Medium] gpio: pca953x: lost level IRQ rescans on IRQF_SHARED parent
  IRQ
- [Medium] gpio: pca953x: irq_wake_thread() races with hardirq on
  desc->threads_oneshot
- [Low] gpio: pca953x: unlocked torn bitmap read in
  pca953x_irq_is_level()
- [Low] gpio: pca953x: lockless irqd_irq_disabled() reads in
  pca953x_irq_handler()
--

commit 32c0bb6211493baabc2a9bb0c72ec28b330bc670
Author: Alexey Charkov <alchark@flipper.net>

gpio: pca953x: Re-check level-triggered lines after their handlers

This commit loops in pca953x_irq_handler() to rescan inputs while any
handled level-triggered line remains enabled, stopping if the parent IRQ
is disabled.  It also wakes the IRQ thread from pca953x_restore_context()
after enable_irq() so level-triggered lines that remained active across
suspend are rescanned.

> diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
> index 9fa9e73498449..977dfb4aea204 100644
> --- a/drivers/gpio/gpio-pca953x.c
> +++ b/drivers/gpio/gpio-pca953x.c
> @@ -834,6 +834,12 @@ static void pca953x_irq_unmask(struct irq_data *d)
>  	set_bit(hwirq, chip->irq_mask);
>  }
> =20
> +static bool pca953x_irq_is_level(struct pca953x_chip *chip, irq_hw_numbe=
r_t hwirq)
> +{
> +	return test_bit(hwirq, chip->irq_trig_level_low) ||
> +	       test_bit(hwirq, chip->irq_trig_level_high);
> +}

[Severity: Low]
Can pca953x_irq_is_level() observe a torn state when a line changes level
polarity?

pca953x_irq_set_type() updates chip->irq_trig_level_low and
chip->irq_trig_level_high in two separate assign_bit() calls under
chip->irq_lock, clearing irq_trig_level_low before setting
irq_trig_level_high.  Because pca953x_irq_handler() calls
pca953x_irq_is_level() without chip->irq_lock, a concurrent switch from
IRQ_TYPE_LEVEL_LOW to IRQ_TYPE_LEVEL_HIGH can leave both test_bit() checks
reading zero, skipping the rescan and losing an active level interrupt
until another input changes.

[ ... ]

> @@ -1035,18 +1041,24 @@ static irqreturn_t pca953x_irq_handler(int irq, v=
oid *devid)
>  	struct pca953x_chip *chip =3D devid;
>  	struct gpio_chip *gc =3D &chip->gpio_chip;
>  	DECLARE_BITMAP(pending, MAX_LINE);
> +	bool handled =3D false;
> +	bool rescan;
>  	int level;
>  	bool ret;
> =20
> -	bitmap_zero(pending, MAX_LINE);
> +	/* The chip only interrupts on input changes: rescan while a level stay=
s enabled */
> +	do {
> +		bitmap_zero(pending, MAX_LINE);
> +		rescan =3D false;
> =20
> -	scoped_guard(mutex, &chip->i2c_lock)
> -		ret =3D pca953x_irq_pending(chip, pending);
> -	if (ret) {
> -		ret =3D 0;
> +		scoped_guard(mutex, &chip->i2c_lock)
> +			ret =3D pca953x_irq_pending(chip, pending);
> +		if (!ret)
> +			break;
> =20
>  		for_each_set_bit(level, pending, gc->ngpio) {
>  			int nested_irq =3D irq_find_mapping(gc->irq.domain, level);
> +			struct irq_data *d;
> =20
>  			if (unlikely(nested_irq <=3D 0)) {
>  				dev_warn_ratelimited(gc->parent, "unmapped interrupt %d\n", level);
> @@ -1054,11 +1066,24 @@ static irqreturn_t pca953x_irq_handler(int irq, v=
oid *devid)
>  			}
> =20
>  			handle_nested_irq(nested_irq);
> -			ret =3D 1;
> +			handled =3D true;
> +
> +			if (!pca953x_irq_is_level(chip, level))
> +				continue;
> +
> +			/* Unbinding frees the descriptor under RCU */
> +			guard(rcu)();
> +			d =3D irq_get_irq_data(nested_irq);
> +			if (d && !irqd_irq_disabled(d))
> +				rescan =3D true;
>  		}
> -	}
> =20
> -	return IRQ_RETVAL(ret);
> +		/* disable_irq() waits for this handler: leave the rest to resume */
> +		if (irqd_irq_disabled(irq_get_irq_data(irq)))
> +			break;
> +	} while (rescan);

[Severity: High]
Can this unbounded rescan loop deadlock free_irq() on a shared parent IRQ
and starve sibling devices?

pca953x_irq_setup() requests client->irq with IRQF_ONESHOT | IRQF_SHARED.
When a level-triggered line stays asserted and a sibling sharing
client->irq unbinds, __free_irq() sees pca953x's action still on
desc->action, so it skips irq_shutdown() and leaves IRQD_IRQ_DISABLED
clear:

CPU0 (sibling unbind)              CPU1 (pca953x IRQ thread)
free_irq(client->irq, sibling)     pca953x_irq_handler()
  __free_irq()                       do {
    lock(&desc->request_mutex)         pca953x_irq_pending()
    desc->action !=3D NULL               handle_nested_irq()
    __synchronize_irq(desc)            !irqd_irq_disabled(irq)
      wait(threads_active =3D=3D 0)      } while (rescan)  <-- never returns
      <-- hangs forever

Because irq_thread_fn() only calls irq_finalize_oneshot() after
pca953x_irq_handler() returns, the shared parent IRQ also stays masked in
hardware for the entire loop, starving sibling devices.  In addition,
running the unbounded loop in the SCHED_FIFO IRQ thread continuously
reacquires chip->i2c_lock and the rt_mutex adapter->bus_lock over I2C,
starving normal-priority I2C and GPIO consumers.

[Severity: High]
Does checking irqd_irq_disabled(irq_get_irq_data(irq)) deadlock
disable_irq() on a parent threaded IRQ controller when this expander is
nested?

When a PCA953x expander is nested behind a parent threaded IRQ controller
(such as another PCA953x expander), pca953x_irq_handler() runs inside the
parent's IRQ thread via handle_nested_irq() with irq set to the nested
child IRQ.  If disable_irq() or synchronize_irq() is called on the parent
IRQ, or suspend_device_irqs() skips the nested-thread descriptor and
synchronizes the parent, IRQD_IRQ_DISABLED is set only on the parent
descriptor, so the nested loop never breaks and the parent waits forever.

[Severity: Low]
Are both irqd_irq_disabled() calls in pca953x_irq_handler() data races
against concurrent genirq state updates?

irqd_irq_disabled() does a plain read of d->common->state_use_accessors,
which genirq updates via plain |=3D and &=3D in irqd_set() and irqd_clear()
under desc->lock (for example during disable_irq_nosync() or
irq_set_irq_wake()).  Calling irqd_irq_disabled() without desc->lock on
nested_irq (under RCU only) and on the parent irq triggers KCSAN data
races and reaches into desc->lock-protected genirq state outside an
irq_chip callback.

[ ... ]

> @@ -1416,8 +1441,11 @@ static int pca953x_restore_context(struct pca953x_=
chip *chip)
>  	}
> =20
>  	/* Only once the IRQ thread can read the inputs */
> -	if (chip->client->irq > 0)
> +	if (chip->client->irq > 0) {
>  		enable_irq(chip->client->irq);
> +		/* For levels that stayed active */
> +		irq_wake_thread(chip->client->irq, chip);
> +	}

[Severity: Medium]
Can active level-triggered interrupts be lost on resume when multiple
expanders share client->irq?

If expanders A and B share client->irq and both suspend, desc->depth is 2.
When A resumes first, enable_irq() only decrements desc->depth to 1 and
leaves IRQD_IRQ_DISABLED set, while irq_wake_thread() still wakes A's
thread.  A's handler reads chip->regs->input (clearing its hardware INT#
pin), dispatches an active level line once, sees irqd_irq_disabled() true,
and exits; when B later resumes and drops desc->depth to 0, its
irq_wake_thread() wakes only B, leaving A's active level line stranded
until another input on A changes.

A sibling calling disable_irq() and enable_irq() at runtime on the shared
IRQ can abort A's loop after clearing INT# in the same way.

[Severity: Medium]
Does calling irq_wake_thread() right after enable_irq() race with a
hardirq on desc->threads_oneshot for a shared IRQF_ONESHOT parent IRQ?

Once enable_irq() unmasks client->irq, a hardirq on another CPU drops
desc->lock in handle_irq_event() before calling __irq_wake_thread() for a
sibling action, while irq_wake_thread() acquires desc->lock without
checking IRQD_IRQ_INPROGRESS:

CPU0 (<hardirq>)                   CPU1 (pca953x_restore_context)
handle_irq_event()                 enable_irq(client->irq)
  irqd_set(IRQD_IRQ_INPROGRESS)    irq_wake_thread(client->irq, chip)
  raw_spin_unlock(&desc->lock)       lock(&desc->lock)
  handle_irq_event_percpu()          __irq_wake_thread(desc, pca953x)
    __irq_wake_thread(desc, sib)       desc->threads_oneshot |=3D mask
      desc->threads_oneshot |=3D mask    <-- non-atomic RMW race

If one action's thread_mask bit is lost in the concurrent non-atomic OR,
irq_finalize_oneshot() can see desc->threads_oneshot =3D=3D 0 while the oth=
er
threaded handler is still running and unmask the level-triggered parent
IRQ prematurely, causing an interrupt storm.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-pca953x-le=
vel-reenable-v4-0-8ad94586bc57@flipper.net?part=3D2
