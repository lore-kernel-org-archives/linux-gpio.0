Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264569;
	b=as4FKkXoCPjdCjyXVmVVeMn5iIZRjANNX6UR9miikuaMH6mo91o6j37LwvbjVEKiMNCr
	 KT/HXO5t/GIPZawHpwX6a84z88+xBOUQBwzu0MCvLEeJ9c4W4wrqLhLv7pkOQLK+HxQ9G
	 +PVwB+kgGab0U/WVl0kl9vXfGdYROnH/3xZXRcJg6z6GTsUrIC17QtO1vHyFFiEUyjPh/
	 kKm5L24TDGW4937Jicv4l3eYpv580O5MGPthILYPakpnbvfptal+Aiu9dEimln/MvyPNm
	 H3dyaVb7o4UofqyWGLRsS/EV50pJtPGuPssN7DyuCROOnFy7Bt5A7ZRJuaf9hUp2Dug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264569;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nBTRMel739IjNC+fubiB13DueDsCtFatfYVHB+Nuohg=;
	b=LrItofdlKmwKKwTp+ZpKYtyoPRFebtxFjbQfXgre/zZomMS9TUHrw4RO6u9cF19x6mtu
	 bZCMn1EJ02gAQHVVMGUl+aZnJBGoUenwwWfhoB0VkwwpBLuKcgBznxZ3mLvjpUNgsEp2J
	 rPBX+YgJwlhXf2fb63U464TbTFoQ6+HnwboGRFAK1OVNqKcpBpb0pVIy4Hz189WptXz8u
	 xsT3EUKA3USHqrN2orrlOeZ0R4cPbQh42MwjhEHanKo5K0KWQM3X1tIJYL8Ik7+qEOPY3
	 DMqQIVbR6fLJ90sg6QJgXNWV8oJ7fTKaPgh4AE1aUws6wHYD+4p1QF5TwT3ey3O9AfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTEvRIAq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A948F606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 16:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTEvRIAq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A7E11F01567;
	Mon, 14 Dec 2026 16:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264569;
	bh=nBTRMel739IjNC+fubiB13DueDsCtFatfYVHB+Nuohg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QTEvRIAqr09gJ+uGU7dCOZj+HhQ8kbxKwxE5LK8jr3W7iqo6KOKwu0DbxbUwbr18L
	 Gydztt149fvleKRccXfeZTxQpvFU37bBuvqgc8vvr15BMNSrKUrApae1QOUbUEQr/h
	 JAZ16/UEWDw63SzNJ6p7NKtuLyfYZ16DRUxO9l7XF/t7G2vnWnkRVLUbVZ/otFXE6N
	 4lsZOoN4F1ONJKIwTOGeVA/PAQTM0a/8d+jmkeEGNUQuLYjFqZ0y1CpMklbE7NhXW2
	 HyBcprkBppO7lSAQM708f3Ei+ux2I7iJfq1QJ+1heakTNBGPvDFeSoB42Q+CDbpLvj
	 WUfGWmtntSybg==
Message-ID: <sashiko-outbox-268968@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/5] gpio: pca953x: Abort suspend for an active
 level-triggered wakeup line
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexey Charkov" <alchark@flipper.net>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261214-pca953x-level-reenable-v4-4-8ad94586bc57@flipper.net>
References: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
 <20261214-pca953x-level-reenable-v4-4-8ad94586bc57@flipper.net>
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
Date: Mon, 14 Dec 2026 16:09:28 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] gpio: pca953x: missing RCU lock and NULL check in
  pca953x_irq_suspend()
- [Medium] gpio: pca953x: stale chip->irq_stat in pca953x_irq_suspend()
- [Medium] gpio: pca953x: missing irq_mask filter in
  pca953x_irq_suspend()
- [Medium] gpio: pca953x: early IRQ handler exit leaves irq_stat stale
  on suspend
- [Medium] gpio: pca953x: missing irq_lock synchronization in
  pca953x_irq_suspend()
- [Medium] gpio: pca953x: irq_wake_thread() races with
  pca953x_save_context() suspend
- [Medium] gpio: pca953x: pca953x_irq_suspend() misses late-armed level
  wake IRQs
- [Medium] gpio: pca953x: pca953x_suspend() calls pm_system_wakeup()
  during .freeze
--

commit d4a90fa7f96bb657966a2e8f2b0c8327985966a4
Author: Alexey Charkov <alchark@flipper.net>

gpio: pca953x: Abort suspend for an active level-triggered wakeup line

This commit adds pca953x_irq_suspend() to check whether any level-triggered
wakeup line is active in chip->irq_stat during suspend and call
pm_system_wakeup() to abort suspend if so.

> diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
> index a4aa84f93ec97..04f1da2ae10f1 100644
> --- a/drivers/gpio/gpio-pca953x.c
> +++ b/drivers/gpio/gpio-pca953x.c

[ ... ]

> @@ -1171,6 +1172,31 @@ static int pca953x_irq_setup(struct pca953x_chip *=
chip, int irq_base)
>  	return 0;
>  }
> =20
> +/* An active level raises no new interrupt: wake up for it right away */
> +static void pca953x_irq_suspend(struct pca953x_chip *chip)
> +{
> +	struct gpio_chip *gc =3D &chip->gpio_chip;
> +	DECLARE_BITMAP(active, MAX_LINE);
> +	DECLARE_BITMAP(low, MAX_LINE);
> +	int level;
> +
> +	guard(mutex)(&chip->i2c_lock);

[Severity: Medium]
Should pca953x_irq_suspend() also hold chip->irq_lock?

pca953x_irq_set_type() and pca953x_irq_shutdown() update irq_trig_level_low
and irq_trig_level_high under chip->irq_lock without holding chip->i2c_lock,
so reading them here under only chip->i2c_lock is a data race that can
observe torn trigger bitmaps.

In addition, irq_set_irq_wake() increments chip->wakeup_path inside
set_irq_wake_real() before setting IRQD_WAKEUP_STATE under chip->irq_lock,
so pca953x_suspend() can see wakeup_path non-zero and miss IRQD_WAKEUP_STATE
in pca953x_irq_suspend().  Acquiring chip->irq_lock before chip->i2c_lock
matches the existing lock order in pca953x_irq_bus_sync_unlock().

> +
> +	/* As last seen by the handler: a change since then keeps the interrupt=
 asserted */
> +	bitmap_and(active, chip->irq_stat, chip->irq_trig_level_high, gc->ngpio=
);
> +	bitmap_andnot(low, chip->irq_trig_level_low, chip->irq_stat, gc->ngpio);
> +	bitmap_or(active, active, low, gc->ngpio);

[Severity: Medium]
Can chip->irq_stat be stale here?

Because pca953x_suspend() calls pca953x_save_context() first and puts the
regmap into cache-only mode, this check relies solely on cached
chip->irq_stat.  However, pca953x_gpio_get_value() and
pca953x_gpio_get_multiple() read the volatile input register directly over
I2C without updating chip->irq_stat, which clears the expander's hardware
/INT for that 8-bit bank.  If a level-triggered wakeup line activates and
any consumer reads a pin in the same bank before pca953x_irq_handler() runs,
/INT is cleared while chip->irq_stat remains inactive, so the system sleeps
through an active wakeup.

A pin switched from output to input in pca953x_irq_bus_sync_unlock() also
keeps chip->irq_stat at 0 without reg_direction filtering, and on PCA_PCAL
chips lines masked in PCAL953X_INT_MASK never assert /INT or refresh
chip->irq_stat.  Reading the hardware input register before entering
cache-only mode would avoid relying on stale cached state.

[Severity: Medium]
What happens if pca953x_save_context() disables the parent IRQ while the
threaded handler is running?

CPU0 (suspend)                    IRQ thread (pca953x_irq_handler)
pca953x_save_context()            pca953x_irq_pending() -> sets irq_stat
                                  handle_nested_irq() -> clears hw source
  disable_irq(client->irq)
                                  irqd_irq_disabled() -> break <-- no reread
  regcache_cache_only(..., true)
pca953x_irq_suspend()
  reads stale irq_stat            <-- spurious pm_system_wakeup()

When handle_nested_irq() clears the interrupt source in hardware while
disable_irq() is waiting, pca953x_irq_handler() breaks out without running
another pca953x_irq_pending() pass to update chip->irq_stat.
pca953x_irq_suspend() then sees the stale pre-handler active state and
spuriously aborts suspend for an already-cleared interrupt.

[Severity: Medium]
Should active be masked with chip->irq_mask?

If a consumer requests a level-triggered IRQ with IRQF_NO_AUTOEN (or
disables it with IRQ_DISABLE_UNLAZY) and calls enable_irq_wake(), its bit in
chip->irq_mask is 0 while IRQD_WAKEUP_STATE is set.  pca953x_irq_suspend()
will call pm_system_wakeup(), but on resume pca953x_irq_pending() ignores
lines where chip->irq_mask is 0, so the consumer handler never runs to clear
the condition and subsequent suspend attempts abort repeatedly.

Masking active with chip->irq_mask matches pca953x_irq_pending() while still
preserving wakeups for lazily disabled IRQs.

> +
> +	for_each_set_bit(level, active, gc->ngpio) {
> +		int irq =3D irq_find_mapping(gc->irq.domain, level);
> +
> +		if (irq > 0 && irqd_is_wakeup_set(irq_get_irq_data(irq))) {
> +			pm_system_wakeup();
> +			return;
> +		}
> +	}
> +}

[Severity: Medium]
Is irq_get_irq_data() safe to call without RCU protection or a NULL check?

Child irq_desc structures are freed via call_rcu() in irq_desc_free_rcu().
If a consumer concurrently tears down its mapping via irq_dispose_mapping()
between irq_find_mapping() and irqd_is_wakeup_set(), irq_get_irq_data() can
return NULL or a pointer whose descriptor is freed under RCU, causing a NULL
pointer dereference or use-after-free.  pca953x_irq_handler() already wraps
its irq_get_irq_data() call with guard(rcu)() and checks for NULL.

[ ... ]

> @@ -1493,10 +1523,12 @@ static int pca953x_suspend(struct device *dev)
> =20
>  	pca953x_save_context(chip);
> =20
> -	if (atomic_read(&chip->wakeup_path))
> +	if (atomic_read(&chip->wakeup_path)) {
> +		pca953x_irq_suspend(chip);
>  		device_set_wakeup_path(dev);
> -	else
> +	} else {
>  		regulator_disable(chip->regulator);
> +	}
> =20
>  	return 0;
>  }

[Severity: Medium]
Can irq_wake_thread() in pca953x_irq_bus_sync_unlock() race with
pca953x_save_context()?

pca953x_irq_bus_sync_unlock() drops both chip->i2c_lock and chip->irq_lock
before calling irq_wake_thread(), which wakes the threaded handler
unconditionally without checking irqd_irq_disabled():

CPU0 (suspend)                    CPU1 (consumer)
pca953x_save_context()            pca953x_irq_bus_sync_unlock()
  disable_irq(client->irq)          mutex_unlock(&chip->i2c_lock)
                                    mutex_unlock(&chip->irq_lock)
                                    irq_wake_thread(client->irq, chip)
  regcache_cache_only(..., true)
pca953x_irq_suspend()             pca953x_irq_handler()
                                    pca953x_irq_pending()  <-- -EBUSY

Depending on the timing, pca953x_irq_handler() either fails its volatile
regmap reads with -EBUSY and leaves chip->irq_stat stale for
pca953x_irq_suspend(), or runs handle_nested_irq() concurrently with
pca953x_suspend() and regulator_disable().

[Severity: Medium]
Will pca953x_irq_suspend() miss level-triggered wake IRQs armed after
dpm_suspend()?

pca953x_pm_ops uses DEFINE_SIMPLE_DEV_PM_OPS() with no suspend_noirq
callback, so pca953x_irq_suspend() runs only during dpm_suspend().
Consumers using dev_pm_set_wake_irq() or dev_pm_set_dedicated_wake_irq()
(such as I2C clients with wakeup-source) do not call enable_irq_wake() until
dpm_suspend_noirq() -> device_wakeup_arm_wake_irqs().

When pca953x_suspend() runs, irqd_is_wakeup_set() is still false (and
chip->wakeup_path may still be 0), so suspend proceeds and the system sleeps
through an already-active level-triggered wakeup line.

[Severity: Medium]
Can calling pm_system_wakeup() from pca953x_suspend() abort hibernation
restore?

Because pca953x_pm_ops uses DEFINE_SIMPLE_DEV_PM_OPS(), pca953x_suspend() is
also wired to .freeze, which runs during dpm_suspend_start(PMSG_QUIESCE) in
hibernation_restore().  If a level-triggered wakeup line is active in
chip->irq_stat, pm_system_wakeup() causes subsequent pm_wakeup_pending()
checks in device_suspend() to return -EBUSY and abort restoring the
hibernation image.

Separating .freeze from .suspend and .poweroff so pca953x_irq_suspend() does
not run on .freeze avoids aborting hibernation restore.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-pca953x-le=
vel-reenable-v4-0-8ad94586bc57@flipper.net?part=3D4
