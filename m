Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269395;
	b=b4P84vlfAzfCyL5W+5ric7u5+pscOh56r/iAC6ANS3zqT4nkkMw28NDRqJL267UbiOYq
	 74An57X3TDrghU51UfBH6UNDjiwP7bZ2y8qWuFC3yF7QWvQbNgJ3vN2BByG1GAm2ns+uU
	 K7O/7UweNs6s20gvgOjZY5gR7fsQn7oDnkj93HxEy4M4Iq7bpCN5x/ahh8uPwPp5YXD3K
	 RcCiLZT518+fk+0otGGn1tNUPtve5vqWW/gHsMmbvjqy+rMpwhJD+p3EwdSt3QlZxUndI
	 ezRo1kONjWnJH74GOQljh7a9SXQFHOvJ/mx6YhYd0znDisO7/oz0x/5C1rNQ6t2d7Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269395;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CpfnUqdywmiB/UqW3yn/rmC4atLtK7xgM2qmqaaEYSA=;
	b=fPOb6ywIL8CeJs+y1ukSP4iP0weG/+ORSjpOlXeAaXiwyPQd9qViZDW2rDvewc7Sn6z4
	 t3CXJ514tAe6CMSjrf2D3Q7yt7lo/xPCQlcAWoxN0RT8GAIWjqSB3b4SH4GSAa5pRBTX0
	 9qBgcM/EIeV+ZpBFh31tHileA6jP83AaufLHRTMXycAppmBfMLq7aYUGGUfYevlKiR6Kx
	 C0fOoShTQ9U6X6G8Qx+mFgiU20ZF34GMuyKOGDtQmUR2/1WEsBRwBso0wYZwtaWPy57ae
	 5mvFJJE96KR+x/Sj2BZ4RbMf1xUTU3uZRZXkPXZnQhmn4MPJ+wk1KEeCKe3nawBvqrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kww3Bi0D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245FE606A32D;
	Mon, 14 Dec 2026 17:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kww3Bi0D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 848E91F00936;
	Mon, 14 Dec 2026 17:29:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269394;
	bh=CpfnUqdywmiB/UqW3yn/rmC4atLtK7xgM2qmqaaEYSA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kww3Bi0DfjggU109sxJd8Qvq3hm4IaNpVGAwz/eGIiuQnSdr/JxJii+QAlqup4Gtx
	 +Q06iVDCtZdsXkI9SkA8WTbxUDw+QovymSFyGGbpMfG+fl/GfIBzH9y5tvBz5UQPRH
	 NAUwWx90EtLtbgMgIedMsi2oH+uw6UEHtkeZxTheM3JbnD3HYUd0VsAN/chOzHDroo
	 ZSwKajQi7x/f1iExv6Xo8N+C9KT2khPMNJH4y/+LGuwUlrmnucDYmaBY4p/ecR5cdD
	 XCuDGN4pyTrtdiHE1j1OQHIN+MS0yj13L29+fMcFM2CcDI2nn67wojdwbCU/x0Jrgw
	 KveUoMxyiZntg==
Message-ID: <sashiko-outbox-269155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] gpio: fxl6408: Add interrupt controller support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214170603.121255-6-gianfranco.mariotti94@gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
 <20261214170603.121255-6-gianfranco.mariotti94@gmail.com>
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
Date: Mon, 14 Dec 2026 17:29:54 +0000

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [High] gpio: fxl6408: probe irq_domain ordering causes NULL deref and
  teardown UAF
- [High] gpio: fxl6408: disable_irq() in fxl6408_suspend() breaks wakeup
  and shared IRQ
- [Medium] gpio: fxl6408: lazy disable on nested IRQ leaves hardware
  INT_MASK unmasked
- [Medium] gpio: fxl6408: suspend wake_mask masks disabled
  wakeup-enabled child IRQs
- [Medium] gpio: fxl6408: unserialized and unchecked parent wake calls
  corrupt wake_depth
- [Medium] gpio: fxl6408: fxl6408_resume() error path enables IRQ in
  cache-only mode
- [Medium] gpio: fxl6408: regmap error fallthrough in
  fxl6408_irq_bus_sync_unlock()
- [Medium] gpio: fxl6408: unlocked irq_wake_thread() races with
  fxl6408_suspend()
- [Medium] gpio: fxl6408: PM regcache toggles and sync race with
  irq_bus_sync_unlock()
- [Medium] gpio: fxl6408: fxl6408_resume() enables parent IRQ while
  regmap is cache-only
- [Medium] gpio: fxl6408: unchecked irq_find_mapping() passed to
  handle_nested_irq()
- [Medium] gpio: fxl6408: unbounded loop in fxl6408_irq_thread() doubles
  reads and hangs
- [Low] gpio: fxl6408: fxl6408_resume() mixes scoped_guard() with goto
  unwinding
- [Low] gpio: fxl6408_suspend() calls enable_irq() while holding
  chip->irq_lock
--

commit fc3fb3c14174c6e61e8ecf9980b329a471363bc0
Author: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

gpio: fxl6408: Add interrupt controller support

This commit adds interrupt controller support and suspend/resume IRQ
handling to the FXL6408 I2C GPIO expander driver using an immutable
irq_chip and a linear IRQ domain attached to gpio-regmap.

> diff --git a/drivers/gpio/gpio-fxl6408.c b/drivers/gpio/gpio-fxl6408.c
> index 05fb0a0d1eade..79583c5a40343 100644
> --- a/drivers/gpio/gpio-fxl6408.c
> +++ b/drivers/gpio/gpio-fxl6408.c

[ ... ]

> +	if (type_changed) {
> +		u8 temp_mask =3D chip->irq_mask_cur | type_changed;
> +
> +		if (temp_mask !=3D chip->irq_mask_cur) {
> +			ret =3D regmap_write(chip->regmap, FXL6408_REG_INT_MASK,
> +					   temp_mask);
> +			if (ret)
> +				dev_err(chip->dev,
> +					"failed to mask IRQs for reconfigure: %d\n",
> +					ret);
> +			else
> +				chip->irq_mask_cur =3D temp_mask;
> +		}
> +
> +		ret =3D regmap_write(chip->regmap,
> +				   FXL6408_REG_INPUT_DEFAULT_STATE,
> +				   chip->irq_default_state);
> +		if (ret)
> +			dev_err(chip->dev,
> +				"failed to write INPUT_DEFAULT_STATE: %d\n",
> +				ret);
> +		else
> +			chip->irq_default_state_cur =3D chip->irq_default_state;
> +	}
> +
> +	if (rearm) {
> +		u8 preserve_mask =3D ~chip->irq_mask_cur & ~rearm;
> +
> +		ret =3D regmap_read(chip->regmap, FXL6408_REG_INT_STS, &status);
> +		if (ret)
> +			dev_err(chip->dev, "failed to clear INT_STS: %d\n", ret);
> +		else
> +			chip->irq_pending |=3D status & preserve_mask;
> +	}
> +
> +	chip->irq_pending &=3D ~chip->irq_mask;
> +	wake_thread =3D !!chip->irq_pending;
> +
> +	if (chip->irq_mask !=3D chip->irq_mask_cur) {
> +		ret =3D regmap_write(chip->regmap, FXL6408_REG_INT_MASK,
> +				   chip->irq_mask);
> +		if (ret)
> +			dev_err(chip->dev, "failed to write INT_MASK: %d\n", ret);
> +		else
> +			chip->irq_mask_cur =3D chip->irq_mask;
> +	}

[Severity: Medium]
Can falling through after an intermediate regmap error here break the
reconfigure sequence and desynchronize regcache?

If writing temp_mask, INPUT_DEFAULT_STATE, or reading INT_STS fails on I2C,
the code still proceeds to the later writes, which can update trigger
polarity while unmasked or unmask lines with stale polarity or uncleared
latches.

In addition, _regmap_write() updates REGCACHE_MAPLE before the bus write, so
a failed regmap_write() leaves the cache holding the failed value while
irq_mask_cur or irq_default_state_cur keeps the old one, causing
regcache_sync() on resume to program inconsistent state.

> +	mutex_unlock(&chip->irq_lock);
> +
> +	for (; wake_count < 0; wake_count++)
> +		disable_irq_wake(chip->irq);
> +	for (; wake_count > 0; wake_count--)
> +		enable_irq_wake(chip->irq);

[Severity: Medium]
Can running enable_irq_wake() and disable_irq_wake() outside chip->irq_lock
and ignoring their return values corrupt the parent IRQ's wake_depth?

Two threads toggling wake on a child line can reorder after dropping
chip->irq_lock:

CPU0                              CPU1
fxl6408_irq_bus_sync_unlock()
  wake_count =3D 1
  mutex_unlock(&chip->irq_lock)
                                  fxl6408_irq_bus_sync_unlock()
                                    wake_count =3D -1
                                    mutex_unlock(&chip->irq_lock)
                                    disable_irq_wake(chip->irq)  <-- WARN
  enable_irq_wake(chip->irq)      <-- leaks wake_depth =3D=3D 1

If the parent controller rejects enable_irq_wake(), irq_set_irq_wake()
resets parent wake_depth to 0 while chip->irq_wake stays set, causing
fxl6408_suspend() to mark the wakeup path and a later disable_irq_wake() to
hit the unbalanced wake disable WARN.  Unbinding the driver while
chip->irq_wake is non-zero also leaks the parent's wake_depth.

> +	if (wake_thread)
> +		irq_wake_thread(chip->irq, chip);
> +}

[Severity: Medium]
Can this unlocked irq_wake_thread() race with fxl6408_suspend() and run
fxl6408_irq_thread() while the device is suspended?

irq_wake_thread() wakes the IRQ thread without checking whether the parent
IRQ is disabled:

CPU0                              CPU1
fxl6408_irq_bus_sync_unlock()
  wake_thread =3D !!chip->irq_pending
  mutex_unlock(&chip->irq_lock)
                                  fxl6408_suspend()
                                    disable_irq(chip->irq)
                                    regcache_cache_only(..., true)
  irq_wake_thread(chip->irq, chip)
                                  fxl6408_irq_thread()
                                    regmap_read(INT_STS)  <-- -EBUSY
                                    handle_nested_irq()   <-- while suspend=
ed

fxl6408_irq_thread() then gets -EBUSY reading volatile INT_STS, clears
chip->irq_pending, and dispatches child handlers while the expander is
suspended.

[ ... ]

> +static const struct irq_chip fxl6408_irq_chip =3D {
> +	.irq_bus_lock		=3D fxl6408_irq_bus_lock,
> +	.irq_bus_sync_unlock	=3D fxl6408_irq_bus_sync_unlock,
> +	.irq_mask		=3D fxl6408_irq_mask,
> +	.irq_unmask		=3D fxl6408_irq_unmask,

[Severity: Medium]
Does omitting .irq_disable on this nested IRQ chip leave FXL6408_REG_INT_MA=
SK
unmasked after disable_irq()?

Because fxl6408_irq_map() sets IRQ_NESTED_THREAD without IRQ_DISABLE_UNLAZY,
disable_irq() uses lazy disable and skips fxl6408_irq_mask().  When an edge
arrives on the disabled line, handle_nested_irq() returns without masking
the hardware line, so INT# keeps firing and clearing INT_STS over I2C, and a
later enable_irq() loses the pending edge.  Implementing .irq_disable (or
setting IRQ_DISABLE_UNLAZY) would mask the pin immediately.

[ ... ]

> +static irqreturn_t fxl6408_irq_thread(int irq, void *data)
> +{
> +	struct fxl6408_chip *chip =3D data;
> +	bool handled =3D false;
> +	unsigned long pending;
> +	unsigned int status;
> +	unsigned int bit;
> +	int ret;
> +
> +	for (;;) {
> +		scoped_guard(mutex, &chip->irq_lock) {
> +			ret =3D regmap_read(chip->regmap, FXL6408_REG_INT_STS,
> +					  &status);
> +			if (ret)
> +				status =3D 0;
> +
> +			pending =3D (status | chip->irq_pending) &
> +				  ~chip->irq_mask_cur;
> +			chip->irq_pending =3D 0;
> +		}
> +
> +		if (!pending)
> +			break;

[Severity: Medium]
Does this unbounded loop double I2C traffic on every interrupt and risk
hanging the shared parent IRQ?

Because INT_STS is volatile, every handled interrupt performs a second I2C
read just to observe zero before exiting, holding the IRQF_ONESHOT |
IRQF_SHARED parent IRQ masked twice as long.  If an unmasked input bounces
faster than one I2C and handler cycle, the thread never returns, starving
sibling devices and hanging synchronize_irq() in disable_irq() or free_irq(=
).
A single pass per invocation is sufficient since the level-low parent IRQ or
irq_wake_thread() will re-run the thread when needed.

> +		handled =3D true;
> +		for_each_set_bit(bit, &pending, FXL6408_NGPIO)
> +			handle_nested_irq(irq_find_mapping(chip->irq_domain,
> +							   bit));

[Severity: Medium]
Can irq_find_mapping() return 0 here and cause a NULL pointer dereference in
handle_nested_irq()?

If masking a line fails on I2C (leaving chip->irq_mask_cur unmasked) or a
child mapping is disposed after chip->irq_lock is released,
irq_find_mapping() returns 0.  handle_nested_irq() passes 0 to irq_to_desc()
and locks &desc->lock without a NULL check, which faults on
CONFIG_SPARSE_IRQ architectures with NR_IRQS_LEGACY =3D=3D 0 such as arm64 =
and
riscv.

[ ... ]

> +	if (client->irq > 0) {
> +		ret =3D fxl6408_setup_irq(chip, client->irq);
> +		if (ret)
> +			return ret;
> +
> +		gpio_config.irq_domain =3D chip->irq_domain;
> +	}
> +
> +	chip->gpio =3D devm_gpio_regmap_register(dev, &gpio_config);
> +	if (IS_ERR(chip->gpio))
> +		return PTR_ERR(chip->gpio);
> +
> +	if (chip->irq > 0) {
> +		ret =3D devm_request_threaded_irq(dev, chip->irq, NULL,
> +						fxl6408_irq_thread,
> +						IRQF_ONESHOT | IRQF_SHARED,
> +						dev_name(dev), chip);
> +		if (ret)
> +			return dev_err_probe(dev, ret, "failed to request IRQ\n");
> +	}

[Severity: High]
Does instantiating chip->irq_domain before registering chip->gpio and
requesting the parent IRQ cause a probe-time NULL/ERR_PTR dereference and a
teardown use-after-free?

Because devm_irq_domain_instantiate() runs before devm_gpio_regmap_register=
(),
devres LIFO teardown frees struct gpio_regmap while the externally allocated
chip->irq_domain is still live:

CPU0                              CPU1
devm_gpio_regmap_unregister()
  gpiochip_remove()
  kfree(gpio)
                                  fxl6408_irq_reqres()
                                    gpio_regmap_reqres_irq(chip->gpio, ...)
                                      <-- use-after-free
devm_irq_domain_remove()

During probe, chip->irq_domain is also published while chip->gpio is still
NULL (or ERR_PTR if devm_gpio_regmap_register() fails), so a concurrent
consumer requesting a child IRQ faults in gpiochip_reqres_irq() and can
unmask hardware interrupts before devm_request_threaded_irq() registers the
parent handler.

[ ... ]

> +static int fxl6408_suspend(struct device *dev)
> +{
> +	struct fxl6408_chip *chip =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	if (chip->irq > 0) {
> +		disable_irq(chip->irq);

[Severity: High]
Does calling disable_irq(chip->irq) here break system wakeup and disable a
shared IRQ line for sibling devices?

On parent IRQ controllers that implement .irq_disable without
IRQCHIP_ENABLE_WAKEUP_ON_SUSPEND (such as dwapb_irq_chip), disable_irq()
immediately masks the parent line in hardware and suspend_device_irq() will
not re-enable it, so wakeup interrupts from FXL6408 pins never fire.  Even =
on
lazy-disable parents, a wakeup event arriving before suspend_device_irqs()
gets masked and dropped.  Because chip->irq is requested with IRQF_SHARED,
disable_irq() also silences all sibling devices sharing the line across
suspend.

> +		scoped_guard(mutex, &chip->irq_lock) {
> +			u8 wake_mask =3D chip->irq_mask_cur | ~chip->irq_wake;
> +
> +			ret =3D regmap_write(chip->regmap, FXL6408_REG_INT_MASK,
> +					   wake_mask);

[Severity: Medium]
Does ORing chip->irq_mask_cur into wake_mask prevent disabled wakeup-enabled
child IRQs from waking the system?

Genirq treats IRQ enable/disable state as orthogonal to wakeup state, so a
line requested with IRQF_NO_AUTOEN or disabled with disable_irq() must still
wake the system when enable_irq_wake() is active.  Keeping it masked here
(and filtering against the same wake_mask in fxl6408_resume()) silently
breaks wakeup for those lines.

> +			if (ret) {
> +				enable_irq(chip->irq);
> +				return ret;
> +			}

[Severity: Low]
Can calling enable_irq(chip->irq) inside scoped_guard(mutex, &chip->irq_loc=
k)
trigger a lockdep recursive-locking warning when two FXL6408 expanders are
cascaded?

All instances share the static lockdep class key from devm_mutex_init(), so
chip_bus_lock() acquiring the parent FXL6408's irq_lock while the child's
irq_lock is held collides under lockdep.  Moving the error check and
enable_irq() outside the scoped_guard block avoids nesting the parent bus
lock under chip->irq_lock.

> +			if (chip->irq_wake)
> +				device_set_wakeup_path(dev);
> +		}
> +	}
> +
> +	regcache_cache_only(chip->regmap, true);

[Severity: Medium]
Can toggling regcache_cache_only() outside chip->irq_lock race with
fxl6408_irq_bus_sync_unlock()?

Between releasing chip->irq_lock and calling regcache_cache_only(..., true),
a concurrent fxl6408_irq_bus_sync_unlock() can write chip->irq_mask to
FXL6408_REG_INT_MASK and overwrite wake_mask in hardware.  Similarly,
fxl6408_resume() exits cache-only mode, writes INT_MASK on RST_INT, and runs
regcache_sync() outside chip->irq_lock, allowing concurrent IRQ updates to
be clobbered or non-wake events to be discarded.

[ ... ]

> +	if (chip->irq > 0) {
> +		scoped_guard(mutex, &chip->irq_lock) {
> +			u8 wake_mask =3D chip->irq_mask_cur | ~chip->irq_wake;
> +
> +			ret =3D regmap_read(chip->regmap, FXL6408_REG_INT_STS,
> +					  &status);
> +			if (ret)
> +				goto err_cache_only;

[Severity: Low]
This isn't a bug, but fxl6408_resume() mixes scoped_guard() with
goto err_cache_only unwinding in the same function, which drivers/gpio
maintainers ask patches to avoid.

[ ... ]

> +err_cache_only:
> +	regcache_cache_only(chip->regmap, true);

[Severity: Medium]
Does leaving chip->regmap in cache-only mode on a resume error permanently
break volatile register reads?

The PM core logs resume errors and continues without retrying
fxl6408_resume().  Because FXL6408_REG_INPUT_STATUS and FXL6408_REG_INT_STS
are volatile, _regmap_read() returns -EBUSY while cache_only is true, so all
subsequent GPIO input reads and interrupt status clears fail until another
suspend/resume cycle.

> +	if (chip->irq > 0)
> +		enable_irq(chip->irq);
> +	return ret;
>  }

[Severity: Medium]
Can re-enabling chip->irq here while regmap is cache-only trigger an
unhandled interrupt storm on the shared parent IRQ?

If INT# is still asserted low (from RST_INT or a pending GPIO event),
fxl6408_irq_thread() gets -EBUSY reading volatile INT_STS and returns
IRQ_NONE without clearing the hardware latch, refiring continuously until
spurious IRQ detection disables the shared parent line for all sibling
devices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214170603.1212=
55-1-gianfranco.mariotti94@gmail.com?part=3D5
