Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975837;
	b=3o2D/wBqRXhVFH6eBj9DQXR7Px1BTlR+yOBlOuwkN53kWHkUHyXmrBN58PiYbtNjqOEB
	 7WkrG4k0U8WHgObXg6bIVuG+bVm7sa8bR2+0zLOhntPfyPqd4GKTGvRWAZ1J0yyVBndUa
	 OmbgexCMeL4t2kk8VllWgffoLBKvNbFfRAQltu1aN8TXsg8vQbUuTcKNWHJjv9241Yo3/
	 /Fq3KCfL1vo67FKTmJhDFKaF1UmYtQQQZVZh1aFNCkMKfpssbIvjnej/Kpi/jnCjVPK+d
	 1JmXwrg8Qxn9Z9SX7JC/daDCrWS73eO3HJrFNPQKBEb5O2A6C3gKNZq2hBo30gZ2tXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975837;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gGVUWxZJLqItZxe/Y+282Psdyf8e69mJkC0XmYGMDmk=;
	b=UP8l2fKAIhf3cG8nlY10VdHP2X61miearXgIL8rPUz6wDOSvzTEHwe0kvxFHR0YjLW63
	 Dm7se2EVPJ6lyr34b4/YeOlYoGZTb34rDf3cGQ78VPCG138zf9aIAHQMcvp/vUzUPQ0Ui
	 H+ze7YhXZHdjwdmNdTxiPiiB2Unq1a7yyLNzq1uQ0nIpL3JSaTs6CadlxRssLb81xaD2e
	 sNnc1QROpIrINVqnklWKMLVSRnJv1xM/wYBMPdyaHsyJDZ8rxBI6+Mj0OODICIffrbYNL
	 G6ZlLF6R5u13y8m/IXYvCRrFoQjmRAKlC2B8DY9GfD3AkejFSHTtnpXBd69wbWkxQTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2nKPBCa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA9C606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 07:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2nKPBCa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 414B61F0092B;
	Fri, 11 Dec 2026 07:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796975837;
	bh=gGVUWxZJLqItZxe/Y+282Psdyf8e69mJkC0XmYGMDmk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X2nKPBCat9iZexGUZ2RJ98ALRJ9WhaWELtw1fyTpJMWCgbmInvjfz+MQRRReOgE1j
	 axPDeceHE+3d9ZzkLCfjMNKlCwnzcSmXKqXIkHJW/HBB29E2nzS1tlDysfNImW5zIt
	 Msd2qHzK+iyc3SJELQZw8h73D3wkYDT5aGBkZN9D0o4H6JYj/okxs8uZp8PmdFu7ZR
	 8CbgUWmLAcO9vOoZGGFRpl7OFqFQC36YUAvU1CUTWS3YkV/vBfWUZImRwnZsTHJrYG
	 EpSyhdJe5/UqOE78ntiXfmnP7n6jbWKo3AJuznZJl6lD3AAQU6ddjCgYlBvABxPjBB
	 cAmjhLzk53Lhw==
Message-ID: <sashiko-outbox-262827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] gpio: amdptpci: add support for AMD PT PCI
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Szuying Chen" <Chloe_Chen@asmedia.com.tw>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261211073412.5390-1-Chloe_Chen@asmedia.com.tw>
References: <20261211073412.5390-1-Chloe_Chen@asmedia.com.tw>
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
Date: Fri, 11 Dec 2026 07:57:15 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] gpio: amdptpci: pm_runtime calls in direction ops with
  can_sleep false
- [Medium] gpio: amdptpci: broken WAKE_EN and WAKE_STAT handling on
  suspend/resume
- [Medium] gpio: amdptpci: wake trigger mismatch in pt27_irq_set_wake()
  and set_type()
- [Medium] gpio: amdptpci: missing PT27_REG_INT_STAT clear in
  pt27_restore_regs()
- [Medium] gpio: amdptpci: unguarded MMIO in pt27_irq_ack() and mask
  callbacks
- [Medium] gpio: amdptpci: missing runtime PM ref release for active
  lines on unbind
- [Medium] gpio: amdptpci: pt27_gpio_isr() reads INT_STAT once without
  draining on MSI
- [Medium] gpio: amdptpci: missing MMIO readback flush before
  synchronize_irq()
- [Low] gpio: amdptpci: unused wake fields and spurious dev_err() in
  suspend
- [Low] gpio: amdptpci: directly accesses internal chip->gen.lock field
--

commit 7cf04bde9cebe1a4b08165499a158b024d21db72
Author: Szuying Chen <Chloe_Chen@asmedia.com.tw>

gpio: amdptpci: add support for AMD PT PCI controller

This commit adds a new PCI GPIO controller driver for AMD Promontory
platforms using gpio-generic, with interrupt and system wakeup support.

> diff --git a/drivers/gpio/gpio-amdptpci.c b/drivers/gpio/gpio-amdptpci.c
> new file mode 100644
> index 0000000000000..c697c21145b45
> --- /dev/null
> +++ b/drivers/gpio/gpio-amdptpci.c
> @@ -0,0 +1,681 @@

[ ... ]

> +	struct pt27_saved_regs		saved;
> +	u16				wake_mask;
> +	u16				resume_wake_status;
> +	int				irq;
> +};

[Severity: Low]
Are wake_mask and resume_wake_status still needed?  resume_wake_status is
never used anywhere in the driver, and wake_mask is only written in
pt27_irq_set_wake() without ever being read.

Separately, pt27_gpio_suspend() logs via dev_err() before returning 0 when
pm_runtime_status_suspended(dev) is true, even though being
runtime-suspended during system suspend is not an error condition.

[ ... ]

> +static void pt27_restore_regs(struct pt27_gpio *chip)
> +{
> +
> +	iowrite32(0,              chip->base + PT27_REG_INT_EN);
> +	iowrite32(PT27_GPIO_MASK, chip->base + PT27_REG_INT_MASK);
> +
> +	iowrite32(chip->saved.out,       chip->base + PT27_REG_OUT);
> +	iowrite32(chip->saved.dir,       chip->base + PT27_REG_DIR);
> +
> +	iowrite32(chip->saved.int_lvl,   chip->base + PT27_REG_INT_LVL);
> +	iowrite32(chip->saved.int_mode0, chip->base + PT27_REG_INT_MODE0);
> +	iowrite16(chip->saved.int_mode1, chip->base + PT27_REG_INT_MODE1);
> +	iowrite8(chip->saved.int_ctl,    chip->base + PT27_REG_INT_CTL);
> +
> +	iowrite16(chip->saved.wake_lvl,  chip->base + PT27_REG_WAKE_LVL);
> +	iowrite16(chip->saved.wake_mode, chip->base + PT27_REG_WAKE_MODE);
> +	iowrite16(chip->saved.wake_en,   chip->base + PT27_REG_WAKE_EN);
> +
> +	iowrite32(chip->saved.int_en,   chip->base + PT27_REG_INT_EN);
> +	iowrite32(chip->saved.int_mask, chip->base + PT27_REG_INT_MASK);
> +}

[Severity: Medium]
Should pt27_restore_regs() clear PT27_REG_INT_STAT before restoring
PT27_REG_INT_EN and PT27_REG_INT_MASK?

pt27_irq_set_type() writes PT27_REG_INT_STAT after reprogramming
PT27_REG_INT_LVL and PT27_REG_INT_MODE0/1 to clear glitch-latched status.
Neither suspend path clears PT27_REG_INT_STAT either, so restoring the
trigger registers from reset state and immediately unmasking interrupts
can fire spurious or duplicate interrupts on resume.

> +static int pt27_gpio_request(struct gpio_chip *gc, unsigned int offset)
> +{
> +	int   ret;
> +
> +	ret =3D pm_runtime_resume_and_get(gc->parent);
> +	if (ret < 0) {
> +		dev_err(gc->parent, "%s: cannot resume for GPIO%u: %d\n",  __func__, o=
ffset, ret);
> +		return ret;
> +	}
> +	return 0;
> +}
> +
> +static void pt27_gpio_free(struct gpio_chip *gc, unsigned int offset)
> +{
> +	pm_runtime_put_autosuspend(gc->parent);
> +}

[Severity: Medium]
Can unbinding the PCI driver while GPIO lines are still requested leak
runtime PM references on the PCI device?

gpiochip_remove() sets gdev->chip to NULL without calling gc->free() on
lines still held by userspace chardev or kernel consumers, so
pt27_gpio_free() never runs when those descriptors are later closed.
Because struct pci_dev persists across unbind and pm_runtime_reinit()
does not reset dev->power.usage_count while runtime PM is enabled, the
leaked references prevent runtime autosuspend after rebind.

Tracking active lines and releasing any remaining runtime PM references
in a devm action registered before devm_gpiochip_add_data() would avoid
the leak.

[ ... ]

> +static int pt27_dir_in(struct gpio_chip *gc, unsigned int gpio)
> +{
> +	struct pt27_gpio *chip =3D gpiochip_get_data(gc);
> +	int ret;
> +
> +	ret =3D pm_runtime_resume_and_get(chip->dev);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D chip->orig_dir_in(gc, gpio);
> +
> +	pm_runtime_put_autosuspend(chip->dev);
> +	return ret;
> +}
> +
> +static int pt27_get_dir(struct gpio_chip *gc, unsigned int gpio)
> +{
> +	struct pt27_gpio *chip =3D gpiochip_get_data(gc);
> +	int ret;
> +
> +	ret =3D pm_runtime_resume_and_get(chip->dev);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D chip->orig_get_dir(gc, gpio);
> +
> +	pm_runtime_put_autosuspend(chip->dev);
> +	return ret;
> +}

[Severity: High]
Is it safe to call pm_runtime_resume_and_get() and
pm_runtime_put_autosuspend() in pt27_dir_in() and pt27_get_dir() while
gc->can_sleep is false?

Even when the device is already RPM_ACTIVE, __pm_runtime_resume()
unconditionally acquires the non-raw spinlock dev->power.lock, which
sleeps on CONFIG_PREEMPT_RT and triggers lockdep invalid wait context
warnings under CONFIG_PROVE_RAW_LOCK_NESTING.  If the device is
runtime-suspended, resuming it from D3 also sleeps directly.

Because gc->can_sleep is false, hardirq consumers such as ps2-gpio
(via gpiod_set_value() on open-drain lines or gpiod_direction_input())
and gpio-virtuser (via gpiod_get_direction()) can call into these
callbacks in hardirq context.  Either drop the runtime PM wrappers here
and rely on request()/free() and irq_request_resources(), or set
gc->can_sleep =3D true and wrap all register-accessing callbacks
consistently.

> +static void pt27_irq_mask(struct irq_data *d)
> +{
> +	struct gpio_chip *gc   =3D irq_data_get_irq_chip_data(d);
> +	struct pt27_gpio *chip =3D gpiochip_get_data(gc);
> +	irq_hw_number_t   hwirq =3D irqd_to_hwirq(d);
> +	u32 val;
> +
> +	guard(raw_spinlock_irqsave)(&chip->gen.lock);

[Severity: Low]
Can this use guard(gpio_generic_lock_irqsave)(&chip->gen) instead of
reaching directly into chip->gen.lock?  The same pattern appears across
all locking sites in this driver, whereas gpio-generic provides the
gpio_generic_lock_irqsave guard for callers.

[ ... ]

> +static void pt27_irq_unmask(struct irq_data *d)
> +{
> +	struct gpio_chip *gc   =3D irq_data_get_irq_chip_data(d);
> +	struct pt27_gpio *chip =3D gpiochip_get_data(gc);
> +	irq_hw_number_t   hwirq =3D irqd_to_hwirq(d);
> +	u32 val;
> +
> +	gpiochip_enable_irq(gc, hwirq);
> +
> +	guard(raw_spinlock_irqsave)(&chip->gen.lock);
> +	val  =3D ioread32(chip->base + PT27_REG_INT_MASK);
> +	val &=3D ~BIT(hwirq);
> +	iowrite32(val, chip->base + PT27_REG_INT_MASK);
> +}
> +
> +static void pt27_irq_ack(struct irq_data *d)
> +{
> +	struct gpio_chip *gc   =3D irq_data_get_irq_chip_data(d);
> +	struct pt27_gpio *chip =3D gpiochip_get_data(gc);
> +
> +	iowrite32(BIT(irqd_to_hwirq(d)), chip->base + PT27_REG_INT_STAT);
> +}

[Severity: Medium]
Can pt27_irq_ack(), pt27_irq_mask(), and pt27_irq_unmask() perform BAR0
MMIO while the PCI device is still in D3?

When pm_runtime_resume_and_get() fails inside pt27_irq_lock(), the void
callback cannot abort the genirq operation and leaves the device
RPM_SUSPENDED.  Unlike pt27_irq_set_type() and pt27_irq_set_wake(),
these three callbacks do not check pm_runtime_status_suspended(chip->dev).

Initial IRQ mapping via gpiod_to_irq() -> gpiochip_irq_map() ->
irq_set_chip_and_handler(..., handle_bad_irq) reaches pt27_irq_ack()
without pt27_irq_reqres() having run, and chained handler setup/teardown
can reach pt27_irq_unmask() and pt27_irq_mask() the same way.  Accessing
BAR0 in D3 can cause PCIe Unsupported Request/AER errors or read
0xffffffff into PT27_REG_INT_MASK.

Guarding these MMIO accesses with pm_runtime_status_suspended(chip->dev)
and keeping chip->saved.int_mask updated as in pt27_irq_set_type() would
avoid touching BAR0 while suspended.

[ ... ]

> +		} else {
> +			wake_mode &=3D ~BIT(hwirq);
> +			if (trig =3D=3D IRQ_TYPE_EDGE_RISING ||
> +			    trig =3D=3D IRQ_TYPE_EDGE_BOTH)
> +				wake_lvl |=3D BIT(hwirq);
> +			else
> +				wake_lvl &=3D ~BIT(hwirq);
> +		}

[Severity: Medium]
Why does pt27_irq_set_wake() accept IRQ_TYPE_EDGE_BOTH and program the
same bits as IRQ_TYPE_EDGE_RISING?  With only a single polarity bit in
PT27_REG_WAKE_LVL, falling-edge wakeups will be silently dropped instead
of returning an error such as -EINVAL or -EOPNOTSUPP.

In addition, pt27_irq_set_type() never updates PT27_REG_WAKE_LVL or
PT27_REG_WAKE_MODE, so changing a line's trigger type after
enable_irq_wake() leaves the wake hardware programmed with the previous
trigger configuration.

[ ... ]

> +static irqreturn_t pt27_gpio_isr(int irq, void *data)
> +{
> +	struct pt27_gpio *chip =3D data;
> +	irqreturn_t ret =3D IRQ_NONE;
> +	unsigned long pending;
> +
> +	scoped_guard(raw_spinlock_irqsave, &chip->gen.lock) {
> +	    pending =3D  ioread32(chip->base + PT27_REG_INT_STAT) &
> +				  ~ioread32(chip->base + PT27_REG_INT_MASK) &
> +				   ioread32(chip->base + PT27_REG_INT_EN)&
> +				   PT27_GPIO_MASK;
> +	}
> +
> +	while (pending) {
> +		unsigned int hwirq =3D __ffs(pending);
> +
> +		pending &=3D ~BIT(hwirq);
> +		ret =3D IRQ_HANDLED;
> +
> +		if (generic_handle_domain_irq(chip->gen.gc.irq.domain, hwirq)) {

[Severity: Medium]
Can pt27_gpio_isr() miss interrupts or wedge MSI/MSI-X delivery if
another GPIO asserts while an earlier bit is still being handled?

The controller uses a single edge-triggered MSI/MSI-X vector, and
pt27_gpio_isr() reads PT27_REG_INT_STAT only once while pt27_irq_ack()
clears each bit individually during child dispatch.  If a second
unmasked GPIO asserts before the last bit in pending is acknowledged,
the combined unmasked status never returns to zero before the ISR exits,
so hardware that only raises MSI on a 0-to-1 transition will not
re-trigger and all 24 GPIO interrupts could stall until reset or
suspend/resume.

Re-reading PT27_REG_INT_STAT in a loop until no unmasked bits remain (or
toggling PT27_REG_INT_EN before returning) avoids leaving residual
status bits behind.

[ ... ]

> +	scoped_guard(raw_spinlock_irqsave, &chip->gen.lock) {
> +		pt27_save_regs(chip);
> +		iowrite32(0, chip->base + PT27_REG_INT_EN);
> +
> +	}
> +
> +	synchronize_irq(chip->irq);

[Severity: Medium]
Does iowrite32(0, chip->base + PT27_REG_INT_EN) need a BAR0 readback
before synchronize_irq(chip->irq) to flush the posted PCIe write?

On x86, PCI MSI/MSI-X interrupts are only lazily disabled in
suspend_device_irqs(), so the hardware vector remains unmasked during
suspend_noirq.  If an MSI arrives after synchronize_irq() returns
because the posted write has not yet reached the device,
handle_edge_irq() calls mask_ack_irq() and touches MSI-X BAR MMIO or PCI
config space while pci_pm_suspend_noirq_common() is saving state and
transitioning the device to D3hot.

pt27_gpio_runtime_suspend() has the same missing readback flush before
synchronize_irq().

[ ... ]

> +	scoped_guard(raw_spinlock_irqsave, &chip->gen.lock) {
> +		wake_status =3D ioread16(chip->base + PT27_REG_WAKE_STAT) & PT27_WAKE_=
MASK;
> +		if (wake_status)
> +			iowrite16(wake_status, chip->base + PT27_REG_WAKE_STAT);
> +
> +		pt27_restore_regs(chip);
> +	}
> +
> +	if (!wake_status)
> +		return 0;
> +
> +	pm_wakeup_event(dev, 0);
> +
> +	replay =3D wake_status;
> +	for_each_set_bit(hwirq, &replay, PT27_WAKE_GPIOS)
> +		generic_handle_domain_irq_safe(chip->gen.gc.irq.domain, hwirq);

[Severity: Medium]
Are PT27_REG_WAKE_EN and PT27_REG_WAKE_STAT handled properly across
suspend and resume?

There are four related issues here.  First, device_may_wakeup(dev) is
never checked anywhere in the driver, so PT27_REG_WAKE_EN stays armed
across sleep even when wakeup is disabled via sysfs (contradicting the
v5 changelog).

Second, PT27_REG_WAKE_STAT is never cleared in pt27_irq_set_wake(),
pt27_gpio_suspend(), or pt27_gpio_runtime_resume().  Because the WAKE_*
block runs independently of INT_*, transitions before suspend or while
runtime-suspended latch stale status bits that cause immediate spurious
wakeups or false replays on resume.

Third, pt27_gpio_resume() reports pm_wakeup_event() and replays every
bit set in PT27_REG_WAKE_STAT without checking device_may_wakeup(dev) or
masking against enabled wake lines, which can dispatch non-wake or
unconfigured lines.

Fourth, calling generic_handle_domain_irq_safe() in resume_noirq runs
before resume_device_irqs().  For level-triggered wake IRQs,
irq_pm_handle_wakeup() sets IRQS_PENDING, and check_irq_resend() later
clears IRQS_PENDING without resending level IRQs, losing momentary level
wake events because PT27_REG_WAKE_STAT was already cleared.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211073412.5390=
-1-Chloe_Chen@asmedia.com.tw?part=3D1
