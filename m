Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817705;
	b=zjRNVeDp1VBw471b6ILCUubmToZXo+1IbJSt0Mzx53ZJ8hNuIufA7Da8DvXdtvdFiDwp
	 PPBHfHtS8XocoLp7kbRvSfbrho2a6kwpq2W+fD3HhFOnqfm4MgEaT5Ri+p3GeOBc9oTmA
	 OY+YA05V8ijDtct/c8SQhoYderVlHsO+Oozc4JMWZ0pKs5ht4O5SV95lxYZMynoouuQJ5
	 R7O7+E089dbOuB9z4kosSv3Xe4iO7wY8/+YRMjCp6fnKakk61IW4Pq+7Sw2aMN9k9Oxre
	 GRNfZmJEHojtKkLTR39T+lYvnegUcOnYOp+KeG57NJwkgva4mYqwRmfIOMnslBTfrZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pU+86ERprSH99AhwrV65gEIDYFHD/gl9Yqv8DM2DFB8=;
	b=WKEUKVKylGCvcuGqLH/tl1U18LOW4voSFBYAbH2Jve0vNcs6lwKjdE+wh4gQBdHbBpjI
	 tKTr6PSKtLeduqK8LgIACOMWeNZSIwwtkboHH84bqynBy1YebnSTyq68dJd72jKB4+pK9
	 072UXpeXDAh10c2GraIKIObL4os2YIvXUee9+3oGBATK2eMvGDTb84Cjw5Y243DHECvMP
	 Keoe5CmWEVpinMT4Ry9bWS41R5QrbSD+3LLgKRWFxOExe2mt56rCMzlJkbA6shWWPmrAj
	 Rxa4b89OPt4Cd59e9ZcdYi5OOv2rSyrmMTV9nO3cRddK1Ipe/hYGUqT3ePouOiRcpkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtZA9rfR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2885606A690
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 12:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtZA9rfR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6DD81F00A06;
	Wed,  9 Dec 2026 12:01:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817704;
	bh=pU+86ERprSH99AhwrV65gEIDYFHD/gl9Yqv8DM2DFB8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KtZA9rfR++7IR5+5lyWX2yfA40TsvcACvLdfYmi5llY1q6e7CygMUftjXe3KTISoO
	 +5LLgLuVsYIjPX8jI/3AeUeKvbtbcjKvNi0ulfdE+FrQT0jEGh8DaBaA6LPHYP1xPV
	 BIyStY5ysJxJPKbPtwhg1Jg2YCsg9rm0/pXMLf7s2hpD7dAKSba6FNwXpcuS7z5OdE
	 9et/CajRxiXF1fHIMHqlw3FwKyH2kR1/Q2uYVrT8fOfid1h/FKOMzlZpFHf6EcTClm
	 9LomyNbY/kxJX8etHgV5kS5nfMEkGPFKfKXLYIiA25WVqfPMHulYGcN7Ys2JH2+TC7
	 HpWw6Pxd36Ctw==
Message-ID: <sashiko-outbox-258656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] gpio: pca953x: Re-check level-triggered lines
 that stay active
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexey Charkov" <alchark@flipper.net>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261209-pca953x-level-reenable-v2-2-cc0431b9484c@flipper.net>
References: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net>
 <20261209-pca953x-level-reenable-v2-2-cc0431b9484c@flipper.net>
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
Date: Wed, 09 Dec 2026 12:01:44 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] gpio: pca953x: TOCTOU race between level recheck and
  disable_irq()
- [Medium] gpio: pca953x: unlocked accesses to irq_level_recheck and
  irq_level_active
- [Medium] gpio: pca953x: stale and unverified irq_level_active aborts
  suspend
- [Medium] gpio: pca953x: irqd_irq_disabled() check breaks IRQF_SHARED
  expanders
- [Medium] gpio: pca953x: unbounded IRQ rescan loop starves IRQF_SHARED
  parent IRQ
- [Medium] gpio: pca953x: deferred irq_level_recheck bypasses suspend
  wakeup abort
- [Medium] gpio: pca953x: unchecked irq_get_irq_data() race in
  pca953x_irq_handler()
- [Low] gpio: pca953x_irq_bus_sync_unlock() wakes IRQ thread while
  holding i2c_lock
--

commit c6ebebfc81b642ac064aa6b52c4a535d5465ffd3
Author: Alexey Charkov <alchark@flipper.net>

gpio: pca953x: Re-check level-triggered lines that stay active

This commit loops in pca953x_irq_handler() to rescan level-triggered lines
that remain active, wakes the IRQ thread when a level-triggered line is
enabled or configured, and tracks lines left active across suspend to abort
wakeup-enabled suspends or re-check them on resume.

> diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
> index 4b75de9843529..6b78559bb1f91 100644
> --- a/drivers/gpio/gpio-pca953x.c
> +++ b/drivers/gpio/gpio-pca953x.c

[ ... ]

> @@ -852,6 +868,21 @@ static int pca953x_irq_set_wake(struct irq_data *d, =
unsigned int on)
>  	return 0;
>  }
> =20
> +/*
> + * The chip only interrupts on input changes: scan for levels already ac=
tive.
> + * Left to resume while the expander's own IRQ is disabled.
> + */
> +static void pca953x_irq_level_recheck(struct pca953x_chip *chip)
> +	__must_hold(&chip->irq_lock)
> +{
> +	if (!chip->irq_level_recheck ||
> +	    irqd_irq_disabled(irq_get_irq_data(chip->client->irq)))
> +		return;
> +
> +	chip->irq_level_recheck =3D false;
> +	irq_wake_thread(chip->client->irq, chip);
> +}

[Severity: Medium]
Can pca953x_irq_level_recheck() wake the IRQ thread after disable_irq() in
pca953x_save_context() has already returned?

pca953x_save_context() calls disable_irq(chip->client->irq) without holding
chip->irq_lock or chip->i2c_lock, and irq_wake_thread() does not check
irqd_irq_disabled():

CPU0                                CPU1
pca953x_irq_bus_sync_unlock()
  pca953x_irq_level_recheck()
    irqd_irq_disabled(...) =3D=3D false
    chip->irq_level_recheck =3D false
                                    pca953x_save_context()
                                      disable_irq(client->irq)
                                        sets IRQD_IRQ_DISABLED
                                        synchronize_irq() returns
                                      mutex_lock(&chip->i2c_lock) (blocks)
    irq_wake_thread(...)  <-- wakes thread after disable_irq()
  unlock i2c_lock, irq_lock
                                      regcache_cache_only(..., true)

Once regcache_cache_only() is enabled (and pca953x_suspend() may disable
chip->regulator), the woken pca953x_irq_handler() fails volatile input reads
with -EBUSY and exits with chip->irq_level_recheck already cleared, losing
the level recheck across suspend/resume.  If the woken thread acquires
chip->i2c_lock first, it drops it before handle_nested_irq() and runs nested
handlers concurrently with suspend.

[ ... ]

> @@ -899,6 +930,8 @@ static void pca953x_irq_bus_sync_unlock(struct irq_da=
ta *d)
>  		pca953x_gpio_direction_input_unlocked(&chip->gpio_chip, level);
> =20
>  out:
> +	pca953x_irq_level_recheck(chip);
> +
>  	mutex_unlock(&chip->irq_lock);
>  }

[Severity: Low]
Is chip->i2c_lock still held when pca953x_irq_level_recheck() wakes the IRQ
thread here?

When a SCHED_NORMAL caller such as fusb302_irq_work() enables a
level-triggered line, irq_wake_thread() wakes the SCHED_FIFO IRQ thread whi=
le
guard(mutex)(&chip->i2c_lock) is still active.  On preemptible kernels, the
IRQ thread preempts the caller only to block immediately on chip->i2c_lock =
in
pca953x_irq_handler(), causing mutex slowpath contention and extra context
switches.

pca953x_irq_level_recheck() does no regmap I/O, so scoping chip->i2c_lock
around the register updates avoids waking the thread while holding the lock
it needs first.

[ ... ]

> @@ -1035,15 +1073,24 @@ static irqreturn_t pca953x_irq_handler(int irq, v=
oid *devid)
>  	struct pca953x_chip *chip =3D devid;
>  	struct gpio_chip *gc =3D &chip->gpio_chip;
>  	DECLARE_BITMAP(pending, MAX_LINE);
> +	DECLARE_BITMAP(active, MAX_LINE);
> +	bool handled =3D false;
>  	int level;
>  	bool ret;
> =20
> -	bitmap_zero(pending, MAX_LINE);
> +	/*
> +	 * The chip only interrupts on input changes: rescan while handled
> +	 * levels stay active and enabled. Stop once the expander's own IRQ is
> +	 * disabled, as disable_irq() waits for this handler.
> +	 */
> +	do {
> +		bitmap_zero(active, MAX_LINE);
> +		bitmap_zero(pending, MAX_LINE);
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
> @@ -1054,11 +1101,23 @@ static irqreturn_t pca953x_irq_handler(int irq, v=
oid *devid)
>  			}
> =20
>  			handle_nested_irq(nested_irq);
> -			ret =3D 1;
> +			handled =3D true;
> +
> +			if ((test_bit(level, chip->irq_trig_level_low) ||
> +			     test_bit(level, chip->irq_trig_level_high)) &&
> +			    !irqd_irq_disabled(irq_get_irq_data(nested_irq)))
> +				__set_bit(level, active);
>  		}

[Severity: Medium]
Can irq_get_irq_data(nested_irq) return NULL or point to a freed irq_desc
here?

handle_nested_irq() calls wake_threads_waitq(desc) before returning, droppi=
ng
desc->threads_active to zero.  Because pca953x_probe() registers
devm_request_threaded_irq() before devm_gpiochip_add_data(), unbinding the
expander (or a consumer calling irq_dispose_mapping()) can dispose of
nested_irq while this handler is still running:

CPU0                                CPU1
pca953x_irq_handler()
  handle_nested_irq(nested_irq)
    wake_threads_waitq(desc)
  test_bit(..., irq_trig_level_*)
                                    gpiochip_irqchip_remove()
                                      irq_dispose_mapping(nested_irq)
                                        delete_irq_desc(nested_irq)
                                        call_rcu(..., delayed_free_desc)
  irq_get_irq_data(nested_irq)
  irqd_irq_disabled(...)  <-- NULL dereference or use-after-free

Wrapping the lookup and irqd_irq_disabled() check in scoped_guard(rcu) and
checking the returned pointer for NULL avoids both the NULL pointer
dereference and the use-after-free.

> +	} while (!bitmap_empty(active, gc->ngpio) &&
> +		 !irqd_irq_disabled(irq_get_irq_data(irq)));

[Severity: Medium]
Can this unbounded rescan loop starve sibling devices sharing client->irq?

pca953x_irq_setup() requests client->irq with IRQF_ONESHOT | IRQF_SHARED, a=
nd
irq_finalize_oneshot() only unmasks the parent IRQ after
pca953x_irq_handler() returns.  While any enabled level-triggered line stays
active across iterations, the loop keeps client->irq masked, starving other
shared handlers and monopolizing the I2C bus from a SCHED_FIFO thread.

This can also stall __free_irq() on a shared IRQ, since __free_irq() skips
irq_shutdown() while another action remains registered, leaving
irqd_irq_disabled() false while __synchronize_irq() waits for this handler.

> +	/* Stopped for suspend: re-check on resume, or wake up for them */
> +	if (!bitmap_empty(active, gc->ngpio)) {
> +		bitmap_copy(chip->irq_level_active, active, gc->ngpio);
> +		chip->irq_level_recheck =3D true;
>  	}

[Severity: Medium]
Are the writes to chip->irq_level_active and chip->irq_level_recheck here
missing chip->irq_lock?

pca953x_irq_enable(), pca953x_irq_set_type(), and pca953x_irq_level_recheck=
()
all access chip->irq_level_recheck under chip->irq_lock, so writing it
unlocked here introduces a data race where a concurrent
pca953x_irq_level_recheck() can overwrite chip->irq_level_recheck back to
false and drop the resume recheck.

pca953x_restore_context() also zeroes chip->irq_level_active and reads
chip->irq_level_recheck unlocked after enable_irq(chip->client->irq) has
re-enabled the handler, racing with concurrent handler runs on both fields.

[Severity: Medium]
Can chip->irq_level_active record already-cleared or stale lines and
spuriously abort suspend in pca953x_suspend_noirq()?

The active bitmap is set right after handle_nested_irq() returns without
re-reading the input register to confirm the line is still asserted.  If
pca953x_save_context() calls disable_irq(client->irq) while
handle_nested_irq() is running, the loop exits and copies that unverified
bitmap into chip->irq_level_active, causing pca953x_suspend_noirq() to call
pm_system_wakeup() even when the handler already cleared the interrupt.

chip->irq_level_active is also never cleared when pca953x_irq_handler()
finishes with active empty (only in pca953x_restore_context()), so a stale
bit from an earlier run or a shared-IRQ disable outside suspend persists
until a later suspend spuriously aborts.

[ ... ]

> @@ -1402,6 +1461,16 @@ static int pca953x_restore_context(struct pca953x_=
chip *chip)
>  	if (ret && chip->client->irq > 0)
>  		disable_irq(chip->client->irq);
> =20
> +#ifdef CONFIG_GPIO_PCA953X_IRQ
> +	bitmap_zero(chip->irq_level_active, MAX_LINE);
> +
> +	/* Lines enabled or left active over suspend; set by the irqchip only */
> +	if (!ret && chip->irq_level_recheck) {
> +		scoped_guard(mutex, &chip->irq_lock)
> +			pca953x_irq_level_recheck(chip);
> +	}
> +#endif

[Severity: Medium]
Does checking irqd_irq_disabled(irq_get_irq_data(chip->client->irq)) inside
pca953x_irq_level_recheck() drop pending rechecks when two expanders share
client->irq?

pca953x_irq_setup() requests client->irq with IRQF_SHARED.  When two expand=
ers
A and B share one parent IRQ, suspending both raises desc->depth to 2; on
resume, B calls enable_irq() first (desc->depth drops from 2 to 1), so
irqd_irq_disabled() is still true and pca953x_irq_level_recheck() returns
without waking B's thread.

When A resumes next and drops desc->depth to 0, A only calls
irq_wake_thread(client->irq, chip_A), leaving B's active level-triggered
lines unhandled until an unrelated line on B changes.

[ ... ]

> @@ -1450,7 +1519,30 @@ static int pca953x_resume(struct device *dev)
>  	return ret;
>  }
> =20
> -static DEFINE_SIMPLE_DEV_PM_OPS(pca953x_pm_ops, pca953x_suspend, pca953x=
_resume);
> +static int pca953x_suspend_noirq(struct device *dev)
> +{
> +#ifdef CONFIG_GPIO_PCA953X_IRQ
> +	struct pca953x_chip *chip =3D dev_get_drvdata(dev);
> +	struct gpio_chip *gc =3D &chip->gpio_chip;
> +	int level;
> +
> +	/* An active level raises no new interrupt: wake up for it right away */
> +	for_each_set_bit(level, chip->irq_level_active, gc->ngpio) {
> +		int irq =3D irq_find_mapping(gc->irq.domain, level);
> +
> +		if (irq > 0 && irqd_is_wakeup_set(irq_get_irq_data(irq))) {
> +			pm_system_wakeup();
> +			break;
> +		}
> +	}
> +#endif
> +	return 0;
> +}

[Severity: Medium]
Will pca953x_suspend_noirq() miss wakeup-enabled level lines whose recheck
was deferred into chip->irq_level_recheck?

If enable_irq() or irq_set_irq_type() runs on an already-asserted wakeup li=
ne
after client->irq has been disabled=E2=80=94for example, when a sibling exp=
ander
sharing client->irq suspends first=E2=80=94pca953x_irq_level_recheck() skip=
s waking
the thread and leaves chip->irq_level_active empty.

Because pca953x_save_context() enters cache-only mode without scanning acti=
ve
level-triggered inputs into chip->irq_level_active, pca953x_suspend_noirq()
finds the bitmap empty and skips pm_system_wakeup(), losing the wakeup event
since the expander stays silent on an unchanged active level.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-pca953x-le=
vel-reenable-v2-0-cc0431b9484c@flipper.net?part=3D2
